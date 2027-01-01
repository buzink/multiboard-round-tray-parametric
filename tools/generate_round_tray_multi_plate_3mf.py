#!/usr/bin/env python3
"""Generate multi-plate 3MF files from round_tray-v9.scad.

Each plate contains exactly one object. The script renders each object variant via
OpenSCAD to an intermediate 3MF, extracts the mesh, and assembles a combined 3MF
with Bambu-style `Metadata/model_settings.config` plate assignments.
"""

from __future__ import annotations

import argparse
import copy
import html
import json
import math
import subprocess
import sys
import tempfile
import zipfile
from dataclasses import dataclass
from datetime import datetime
from pathlib import Path
import xml.etree.ElementTree as ET

from opengrid_support import add_support_blockers

try:
    from PIL import Image, ImageDraw, ImageFont

    PIL_AVAILABLE = True
except ImportError:
    Image = None  # type: ignore[assignment]
    ImageDraw = None  # type: ignore[assignment]
    ImageFont = None  # type: ignore[assignment]
    PIL_AVAILABLE = False


PROJECT_ROOT = Path(__file__).resolve().parent.parent

CORE_NS = "http://schemas.microsoft.com/3dmanufacturing/core/2015/02"


ET.register_namespace("", CORE_NS)


ONE_BY_ONE_PNG = (
    b"\x89PNG\r\n\x1a\n"
    b"\x00\x00\x00\rIHDR"
    b"\x00\x00\x00\x01\x00\x00\x00\x01\x08\x06\x00\x00\x00\x1f\x15\xc4\x89"
    b"\x00\x00\x00\x0cIDATx\x9cc```\xf8\xcf\xc0\x00\x00\x03\x01\x01\x00\xc9\xfe\x92\xef"
    b"\x00\x00\x00\x00IEND\xaeB`\x82"
)


PROJECT_TEMPLATE_ALIASES = {
    "default": "example_bambu_smf_file_two_plates-A1.3mf",
    "a1": "example_bambu_smf_file_two_plates-A1.3mf",
    "a1_mini": "example_bambu_smf_file_two_plates-A1_mini.3mf",
    "none": "",
}


@dataclass
class Job:
    output: Path
    mounting_method: str
    inner_height: float
    notch_width: float
    inner_diameters: list[float]
    notch_widths: list[float] | None = None
    project_template_alias: str | None = None
    multiboard_generation: str = "simplicity"


@dataclass
class RenderedObject:
    element: ET.Element
    face_count: int
    bbox: tuple[float, float, float, float, float, float]


@dataclass
class RenderedPreview:
    plate: bytes
    plate_small: bytes
    plate_no_light: bytes
    top: bytes
    pick: bytes


def _norm_mounting_method(method: str) -> str:
    aliases = {
        "multibin rails": "rails_lite_multibin",
        "multibin_rails": "rails_lite_multibin",
        "rails_lite_multibin": "rails_lite_multibin",
        "round pegs": "pegs_round",
        "pegs_round": "pegs_round",
        "multiboard pegs": "pegs_multiboard",
        "pegs_multiboard": "pegs_multiboard",
        "push_fit_multiboard": "push_fit_multiboard",
        "multiboard snaps": "snaps_multiboard",
        "snaps_multiboard": "snaps_multiboard",
        "skadis hooks": "hooks_skadis",
        "hooks_skadis": "hooks_skadis",
        "opengrid snap": "opengrid_snap",
        "opengrid_snap": "opengrid_snap",
        "multiconnect": "multiconnect",
        "screws": "screws",
    }
    key = method.strip().lower()
    if key not in aliases:
        valid = ", ".join(sorted(set(aliases.values())))
        raise ValueError(f"Unsupported mounting_method '{method}'. Valid values: {valid}")
    return aliases[key]


# Mounting methods whose geometry depends on the MultiBoard plate generation.
MULTIBOARD_GENERATIONS = ("simplicity", "original")
GENERATION_DEPENDENT_METHODS = {"pegs_multiboard", "snaps_multiboard", "push_fit_multiboard"}
ORIGINAL_ONLY_METHODS = {"push_fit_multiboard"}


def _generations_for_method(method: str) -> list[str]:
    """Generations to export for a mounting method in batch mode."""
    method = _norm_mounting_method(method)
    if method in ORIGINAL_ONLY_METHODS:
        return ["original"]
    if method in GENERATION_DEPENDENT_METHODS:
        return list(MULTIBOARD_GENERATIONS)
    return ["simplicity"]  # the generation does not change these methods


def _job_generation(job: Job) -> str:
    method = _norm_mounting_method(job.mounting_method)
    if method in ORIGINAL_ONLY_METHODS:
        return "original"
    generation = job.multiboard_generation.strip().lower()
    if generation not in MULTIBOARD_GENERATIONS:
        raise ValueError(f"Unsupported multiboard_generation '{job.multiboard_generation}'. Valid values: simplicity, original")
    return generation


def _method_file_tag(method: str, generation: str) -> str:
    method = _norm_mounting_method(method)
    return f"{method}-{generation}" if method in GENERATION_DEPENDENT_METHODS else method


def _float_text(value: float) -> str:
    text = f"{value:.6f}".rstrip("0").rstrip(".")
    return text if text else "0"


def _one_decimal_text(value: float) -> str:
    return f"{value:.1f}"


def _model_name(inner_diameter: float, inner_height: float, notch_width: float) -> str:
    model_name = f"round_tray_d{_float_text(inner_diameter)}_h{_float_text(inner_height)}"
    if notch_width > 0:
        model_name += f"_notch{_one_decimal_text(notch_width)}"
    else:
        model_name += "_nonotch"
    return model_name


def _job_notch_widths(job: Job) -> list[float]:
    if job.notch_widths is not None:
        if len(job.notch_widths) != len(job.inner_diameters):
            raise ValueError("notch_widths must match inner_diameters length")
        return job.notch_widths
    return [job.notch_width] * len(job.inner_diameters)


def _mounting_method_label(method: str, generation: str | None = None) -> str:
    labels = {
        "rails_lite_multibin": "MultiBoard rails",
        "pegs_round": "Round Pegs",
        "pegs_multiboard": "MultiBoard Pegs",
        "push_fit_multiboard": "MultiBoard Push-Fit",
        "snaps_multiboard": "MultiBoard Snaps",
        "hooks_skadis": "IKEA Skadis Hooks",
        "opengrid_snap": "OpenGrid Snaps",
        "multiconnect": "MultiConnect slots",
        "screws": "Screws",
    }
    method = _norm_mounting_method(method)
    label = labels[method]
    if generation and method in GENERATION_DEPENDENT_METHODS:
        label += " (Simplicity)" if generation == "simplicity" else " (Original)"
    return label


def _has_notch(job: Job) -> bool:
    return any(width > 0 for width in _job_notch_widths(job))


def _diameter_range_text(job: Job) -> tuple[str, str, int, int]:
    min_d = int(math.floor(min(job.inner_diameters)))
    max_d = int(math.floor(max(job.inner_diameters)))

    stem = job.output.stem.lower()
    if "_small" in stem:
        size_label = "Small"
    elif "_medium" in stem:
        size_label = "Medium"
    else:
        size_label = "Bin"

    compact = f"{min_d}-{max_d}"
    verbose = f"{size_label} bin diameters from {min_d} to {max_d}mm"
    return compact, verbose, min_d, max_d


def _title_and_description(job: Job) -> tuple[str, str]:
    generation = _job_generation(job)
    mounting_label = _mounting_method_label(job.mounting_method, generation)
    notch_label = "Notch" if _has_notch(job) else "No notch"
    height_text = _float_text(job.inner_height)
    size_compact, size_verbose, _, _ = _diameter_range_text(job)

    title = f"{mounting_label}, {notch_label}, Height {height_text}mm, Sizes {size_compact}"

    description_lines = [
        "Round bin v9",
        mounting_label,
    ]
    if _norm_mounting_method(job.mounting_method) in GENERATION_DEPENDENT_METHODS:
        description_lines.append(
            "For MultiBoard Simplicity plates (Dec 2026+)" if generation == "simplicity" else "For original MultiBoard plates"
        )
    description_lines += [
        "Notch" if _has_notch(job) else "No notch",
        f"Height {height_text}mm",
        size_verbose,
    ]
    description = "\n".join(description_lines)
    return title, description


def _html_output_path(job: Job, export_format: str) -> Path:
    if export_format in {"3mf", "html-only"}:
        return job.output.parent / f"{job.output.name}.html"
    return job.output.parent / f"{job.output.stem}.html"


def _social_image_output_path(html_path: Path) -> Path:
    return html_path.with_name(f"{html_path.stem}__mw.jpeg")


def _load_social_font(size: int, *, bold: bool = False):
    if not PIL_AVAILABLE:
        raise RuntimeError("Pillow is required to render social images")

    font_candidates = [
        "/System/Library/Fonts/Supplemental/Arial Bold.ttf" if bold else "/System/Library/Fonts/Supplemental/Arial.ttf",
        "/System/Library/Fonts/Supplemental/Helvetica.ttc",
        "/Library/Fonts/Arial.ttf",
    ]
    for candidate in font_candidates:
        path = Path(candidate)
        if path.exists():
            try:
                return ImageFont.truetype(str(path), size=size)
            except OSError:
                continue
    return ImageFont.load_default()


def _wrap_text_line(draw, text: str, font, max_width: int) -> list[str]:
    words = text.split()
    if not words:
        return [""]

    lines: list[str] = []
    current = words[0]
    for word in words[1:]:
        trial = f"{current} {word}"
        trial_width = draw.textbbox((0, 0), trial, font=font)[2]
        if trial_width <= max_width:
            current = trial
        else:
            lines.append(current)
            current = word
    lines.append(current)
    return lines


def _title_overlay_lines(title: str) -> list[str]:
    return [part.strip() for part in title.split(",") if part.strip()]


def _write_job_social_image(source_image_path: Path, output_image_path: Path, title: str) -> None:
    if not PIL_AVAILABLE:
        raise RuntimeError(
            "Pillow is required to render social images. Install with: python3 -m pip install Pillow"
        )

    with Image.open(source_image_path) as src:
        base = src.convert("RGB")

    width, height = base.size
    pad = max(24, int(width * 0.04))
    gradient_height = max(220, int(height * 0.44))

    overlay = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    overlay_draw = ImageDraw.Draw(overlay)
    for i in range(gradient_height):
        alpha = int(225 * ((i + 1) / gradient_height) ** 1.5)
        y = height - gradient_height + i
        overlay_draw.line([(0, y), (width, y)], fill=(0, 0, 0, alpha), width=1)

    composed = Image.alpha_composite(base.convert("RGBA"), overlay)
    draw = ImageDraw.Draw(composed)

    title_font = _load_social_font(max(24, int(width * 0.048)), bold=True)
    badge_font = _load_social_font(max(14, int(width * 0.022)), bold=True)

    badge_text = "ROUND BIN V9"
    badge_bbox = draw.textbbox((0, 0), badge_text, font=badge_font)
    badge_w = (badge_bbox[2] - badge_bbox[0]) + 20
    badge_h = (badge_bbox[3] - badge_bbox[1]) + 14
    badge_x = pad
    badge_y = pad
    draw.rounded_rectangle(
        [(badge_x, badge_y), (badge_x + badge_w, badge_y + badge_h)],
        radius=max(8, int(width * 0.01)),
        fill=(255, 255, 255, 230),
    )
    draw.text((badge_x + 10, badge_y + 7), badge_text, font=badge_font, fill=(20, 20, 20, 255))

    text_width = width - (2 * pad)
    overlay_lines = _title_overlay_lines(title)
    wrapped_lines: list[str] = []
    for line in overlay_lines:
        wrapped_lines.extend(_wrap_text_line(draw, line, title_font, text_width))

    line_gap = max(6, int(height * 0.01))
    line_heights = [draw.textbbox((0, 0), line, font=title_font)[3] for line in wrapped_lines]
    total_text_height = sum(line_heights) + line_gap * max(0, len(wrapped_lines) - 1)
    text_y = height - gradient_height + max(24, int(height * 0.04))

    max_text_bottom = height - pad
    if text_y + total_text_height > max_text_bottom:
        text_y = max(height - total_text_height - pad, height - gradient_height + 10)

    stroke = max(1, int(width * 0.002))
    for line, line_height in zip(wrapped_lines, line_heights):
        draw.text(
            (pad, text_y),
            line,
            font=title_font,
            fill=(255, 255, 255, 255),
            stroke_width=stroke,
            stroke_fill=(0, 0, 0, 200),
        )
        text_y += line_height + line_gap

    output_image_path.parent.mkdir(parents=True, exist_ok=True)
    composed.convert("RGB").save(
        output_image_path,
        format="JPEG",
        quality=92,
        optimize=True,
        progressive=True,
    )


PROFILE_RENDER_VIEWS = (-70, 110)  # camera z-rotation: front (notch side), back (connectors)
PROFILE_RENDER_BACKGROUND = (255, 255, 229)  # OpenSCAD Cornfield background


# Connector and board named on the profile images, per mounting method and generation.
PROFILE_CONNECTOR_TEXT = {
    ("snaps_multiboard", "simplicity"): "MultiBoard snaps for MultiBoard Simplicity",
    ("pegs_multiboard", "simplicity"): "PegClicks for MultiBoard Simplicity",
    ("snaps_multiboard", "original"): "MultiBoard snaps for original MultiBoard plates",
    ("pegs_multiboard", "original"): "MultiBoard pegs for original MultiBoard plates",
    ("push_fit_multiboard", "original"): "Push-fit for original MultiBoard plates",
    ("opengrid_snap", None): "openGrid snaps for openGrid boards",
    ("hooks_skadis", None): "SKÅDIS hooks for IKEA SKÅDIS pegboards",
    ("pegs_round", None): "Round pegs for regular pegboards",
    ("rails_lite_multibin", None): "Multibin Lite rails for MultiBoard",
    ("multiconnect", None): "Multiconnect slots for Multiconnect rails",
    ("screws", None): "Screw mounting for any wall or board",
}


def _profile_connector_text(job: Job) -> str:
    method = _norm_mounting_method(job.mounting_method)
    generation = _job_generation(job) if method in GENERATION_DEPENDENT_METHODS else None
    return PROFILE_CONNECTOR_TEXT[(method, generation)]


def _render_profile_image(scad_path: Path, job: Job, output_png: Path) -> None:
    """Render a front and a back view of a typical tray of the job, side by side."""
    diameters = sorted(job.inner_diameters)
    diameter = diameters[len(diameters) // 2]
    notch_width = _job_notch_widths(job)[job.inner_diameters.index(diameter)]
    view_w, view_h = 800, 900
    canvas = Image.new("RGB", (2 * view_w, 1200), PROFILE_RENDER_BACKGROUND)
    for idx, rot_z in enumerate(PROFILE_RENDER_VIEWS):
        view_png = output_png.with_name(f"{output_png.stem}_{idx}.png")
        cmd = [
            "openscad", "-o", str(view_png), "--render", "--autocenter", "--viewall",
            "--colorscheme=Cornfield", f"--camera=0,0,0,62,0,{rot_z},0", f"--imgsize={view_w},{view_h}",
            "-D", f'mounting_system="{job.mounting_method}"',
            "-D", f'multiboard_generation="{_job_generation(job)}"',
            "-D", f"inner_height={_float_text(job.inner_height)}",
            "-D", f"inner_diameter={_float_text(diameter)}",
            "-D", f"notch_width={_float_text(notch_width)}",
            "-D", f"notch_enabled={'true' if notch_width > 0 else 'false'}",
            str(scad_path),
        ]
        subprocess.run(cmd, check=True, capture_output=True)
        with Image.open(view_png) as view:
            canvas.paste(view.convert("RGB").crop((0, 60, view_w, view_h - 40)), (idx * view_w, 20))
        view_png.unlink()

    _, _, min_d, max_d = _diameter_range_text(job)
    printer = "A1 mini and larger" if max_d <= 141 else "A1 and larger"
    lines = [
        (f"{'Notch' if _has_notch(job) else 'No notch'}, height {_float_text(job.inner_height)} mm", 72, True),
        (f"Inner diameters {min_d} to {max_d} mm, one size per plate", 46, False),
        (f"{_profile_connector_text(job)}, {printer}", 40, False),
    ]
    draw = ImageDraw.Draw(canvas)
    panel_top = 860
    draw.rectangle([(0, panel_top), canvas.size], fill=(34, 34, 34))
    y = panel_top + 50
    for text, size, bold in lines:
        font = _load_social_font(size, bold=bold)
        draw.text((70, y), text, font=font, fill=(255, 255, 255) if bold else (215, 215, 215))
        y += int(size * 1.45)
    canvas.save(output_png)


def _write_job_html(job: Job, export_format: str, render_scad: Path | None = None) -> Path:
    html_path = _html_output_path(job, export_format)
    title, description = _title_and_description(job)
    html_path.parent.mkdir(parents=True, exist_ok=True)
    html_doc = (
        "<!DOCTYPE html>\n"
        "<html lang=\"en\">\n"
        "<head>\n"
        "  <meta charset=\"utf-8\">\n"
        f"  <title>{html.escape(title)}</title>\n"
        "</head>\n"
        "<body>\n"
        f"  <h1>{html.escape(title)}</h1>\n"
        f"  <p>{html.escape(description).replace(chr(10), '<br>')}</p>\n"
    )

    mount_system_normalized = _norm_mounting_method(job.mounting_method)
    method_tag = _method_file_tag(mount_system_normalized, _job_generation(job))
    image_candidates = [f"_{method_tag}.jpeg", f"_{mount_system_normalized}.jpeg"]
    if _has_notch(job):
        image_candidates.insert(0, f"_{method_tag}-notch.jpeg")
    source_image_path = next(
        (PROJECT_ROOT / "images" / name for name in image_candidates if (PROJECT_ROOT / "images" / name).exists()),
        PROJECT_ROOT / "images" / image_candidates[-1],
    )

    if render_scad is not None:
        social_image_path = _social_image_output_path(html_path)
        render_png = html_path.with_name(f"{html_path.stem}__render.png")
        _render_profile_image(render_scad, job, render_png)
        with Image.open(render_png) as im:
            im.convert("RGB").save(social_image_path, format="JPEG", quality=92, optimize=True)
        render_png.unlink()
        html_doc += f"  <img src=\"{social_image_path.name}\" alt=\"{mount_system_normalized} preview\">\n"
    elif source_image_path.exists():
        social_image_path = _social_image_output_path(html_path)
        _write_job_social_image(source_image_path, social_image_path, title)
        html_doc += f"  <img src=\"{social_image_path.name}\" alt=\"{mount_system_normalized} preview\">\n"

    html_doc += (
        "</body>\n"
        "</html>\n"
    )
    html_path.write_text(html_doc, encoding="utf-8")
    return html_path


def plate_columns(plate_count: int) -> int:
    if not 1 <= plate_count <= 36:
        raise ValueError("plate_count must be between 1 and 36")
    return math.ceil(math.sqrt(plate_count))


def _render_variant_3mf(
    scad_path: Path,
    output_3mf: Path,
    mounting_method: str,
    inner_height: float,
    inner_diameter: float,
    notch_width: float,
    multiboard_generation: str,
) -> None:
    notch_enabled = notch_width > 0
    extended_notch_depth = notch_width / 2 if notch_width > 0 else 0
    cmd = [
        "openscad",
        "-o",
        str(output_3mf),
        "-D",
        f'mounting_system="{mounting_method}"',
        "-D",
        f'multiboard_generation="{multiboard_generation}"',
        "-D",
        f"inner_height={_float_text(inner_height)}",
        "-D",
        f"inner_diameter={_float_text(inner_diameter)}",
        "-D",
        f"notch_width={_float_text(notch_width)}",
        "-D",
        f"notch_enabled={'true' if notch_enabled else 'false'}",
        "-D",
        "extend_notch=false",
        "-D",
        "extended_notch=false",
        "-D",
        f"extended_notch_depth={_float_text(extended_notch_depth)}",
        str(scad_path),
    ]
    subprocess.run(cmd, check=True)


def _render_variant_stl(
    scad_path: Path,
    output_stl: Path,
    mounting_method: str,
    inner_height: float,
    inner_diameter: float,
    notch_width: float,
    multiboard_generation: str,
) -> None:
    notch_enabled = notch_width > 0
    extended_notch_depth = notch_width / 2 if notch_width > 0 else 0
    cmd = [
        "openscad",
        "-o",
        str(output_stl),
        "-D",
        f'mounting_system="{mounting_method}"',
        "-D",
        f'multiboard_generation="{multiboard_generation}"',
        "-D",
        f"inner_height={_float_text(inner_height)}",
        "-D",
        f"inner_diameter={_float_text(inner_diameter)}",
        "-D",
        f"notch_width={_float_text(notch_width)}",
        "-D",
        f"notch_enabled={'true' if notch_enabled else 'false'}",
        "-D",
        "extend_notch=false",
        "-D",
        "extended_notch=false",
        "-D",
        f"extended_notch_depth={_float_text(extended_notch_depth)}",
        str(scad_path),
    ]
    subprocess.run(cmd, check=True)


def _render_variant_png(
    scad_path: Path,
    output_png: Path,
    mounting_method: str,
    inner_height: float,
    inner_diameter: float,
    notch_width: float,
    multiboard_generation: str,
    img_width: int,
    img_height: int,
    camera_distance: float,
) -> None:
    notch_enabled = notch_width > 0
    extended_notch_depth = notch_width / 2 if notch_width > 0 else 0
    cmd = [
        "openscad",
        "-o",
        str(output_png),
        "--render",
        "--autocenter",
        "--camera",
        f"0,0,0,55,0,25,{_float_text(camera_distance)}",
        "--imgsize",
        f"{img_width},{img_height}",
        "-D",
        f'mounting_system="{mounting_method}"',
        "-D",
        f'multiboard_generation="{multiboard_generation}"',
        "-D",
        f"inner_height={_float_text(inner_height)}",
        "-D",
        f"inner_diameter={_float_text(inner_diameter)}",
        "-D",
        f"notch_width={_float_text(notch_width)}",
        "-D",
        f"notch_enabled={'true' if notch_enabled else 'false'}",
        "-D",
        "extend_notch=false",
        "-D",
        "extended_notch=false",
        "-D",
        f"extended_notch_depth={_float_text(extended_notch_depth)}",
        str(scad_path),
    ]
    subprocess.run(cmd, check=True)


def _extract_single_object(three_mf_path: Path) -> RenderedObject:
    with zipfile.ZipFile(three_mf_path, "r") as zf:
        model_xml = zf.read("3D/3dmodel.model")

    root = ET.fromstring(model_xml)
    resources = root.find(f"{{{CORE_NS}}}resources")
    if resources is None:
        raise ValueError(f"3MF is missing resources: {three_mf_path}")

    obj = resources.find(f"{{{CORE_NS}}}object")
    if obj is None:
        raise ValueError(f"3MF does not contain an object: {three_mf_path}")

    mesh = obj.find(f"{{{CORE_NS}}}mesh")
    if mesh is None:
        raise ValueError(f"3MF object has no mesh: {three_mf_path}")

    triangles = mesh.find(f"{{{CORE_NS}}}triangles")
    face_count = len(list(triangles)) if triangles is not None else 0

    vertices = mesh.find(f"{{{CORE_NS}}}vertices")
    if vertices is None:
        raise ValueError(f"3MF object has no vertices: {three_mf_path}")

    x_vals: list[float] = []
    y_vals: list[float] = []
    z_vals: list[float] = []
    
    # Apply Z-offset correction: shift geometry down by 17.5mm so build transform positions it correctly on bed
    # This matches Bambu Studio's behavior when it re-saves the file
    z_offset = -17.5
    for vert in vertices.findall(f"{{{CORE_NS}}}vertex"):
        x_val = float(vert.get("x", "0"))
        y_val = float(vert.get("y", "0"))
        z_val = float(vert.get("z", "0")) + z_offset
        
        x_vals.append(x_val)
        y_vals.append(y_val)
        z_vals.append(z_val)
        
        vert.set("x", _float_text(x_val))
        vert.set("y", _float_text(y_val))
        vert.set("z", _float_text(z_val))

    if not x_vals:
        raise ValueError(f"3MF object has no vertex data: {three_mf_path}")

    bbox = (min(x_vals), min(y_vals), min(z_vals), max(x_vals), max(y_vals), max(z_vals))
    return RenderedObject(copy.deepcopy(obj), face_count, bbox)


def _build_root_model_xml(object_ids: list[int], part_ids: list[int], x_offsets: list[float], y_offsets: list[float]) -> bytes:
    ns_bambu = "{http://schemas.bambulab.com/package/2021}"
    ns_p = "{http://schemas.microsoft.com/3dmanufacturing/production/2015/06}"

    model = ET.Element(
        f"{{{CORE_NS}}}model",
        {
            "unit": "millimeter",
            "{http://www.w3.org/XML/1998/namespace}lang": "en-US",
            "xmlns:BambuStudio": "http://schemas.bambulab.com/package/2021",
            "xmlns:p": "http://schemas.microsoft.com/3dmanufacturing/production/2015/06",
            "requiredextensions": "p",
        },
    )

    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Application"}).text = "BambuStudio-02.06.00.51"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "BambuStudio:3mfVersion"}).text = "1"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Copyright"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "CreationDate"}).text = datetime.now().strftime("%Y-%m-%d")
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Description"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Designer"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "DesignerCover"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "DesignerUserId"}).text = "2084519564"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "License"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ModificationDate"}).text = datetime.now().strftime("%Y-%m-%d")
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Origin"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ProfileCover"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ProfileDescription"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "ProfileTitle"}).text = ""
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Thumbnail_Middle"}).text = "/Metadata/plate_1.png"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Thumbnail_Small"}).text = "/Metadata/plate_1_small.png"
    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "Title"}).text = "round bin multi plate"

    resources = ET.SubElement(model, f"{{{CORE_NS}}}resources")
    build = ET.SubElement(model, f"{{{CORE_NS}}}build", {"p:UUID": "2c7c17d8-22b5-4d84-8835-1976022ea369"})

    for obj_idx, (obj_id, part_id) in enumerate(zip(object_ids, part_ids), start=1):
        obj_uuid = f"{obj_idx:08d}"
        obj = ET.SubElement(
            resources,
            f"{{{CORE_NS}}}object",
            {
                "id": str(obj_id),
                "p:UUID": f"{obj_uuid}-61cb-4c03-9d28-80fed5dfa1dc",
                "type": "model",
            },
        )
        components = ET.SubElement(obj, f"{{{CORE_NS}}}components")
        ET.SubElement(
            components,
            f"{{{CORE_NS}}}component",
            {
                "p:path": f"/3D/Objects/object_{obj_idx}.model",
                "objectid": str(part_id),
                "p:UUID": f"{obj_idx:04d}0000-b206-40ff-9872-83e8017abed1",
                "transform": "1 0 0 0 1 0 0 0 1 0 0 0",
            },
        )

        x_off = _float_text(x_offsets[obj_idx - 1])
        y_off = _float_text(y_offsets[obj_idx - 1])
        ET.SubElement(
            build,
            f"{{{CORE_NS}}}item",
            {
                "objectid": str(obj_id),
                "p:UUID": f"{obj_id:08d}-b1ec-4553-aec9-835e5b724bb4",
                "transform": f"1 0 0 0 1 0 0 0 1 {x_off} {y_off} 17.5",
                "printable": "1",
            },
        )

    return ET.tostring(model, encoding="utf-8", xml_declaration=True)


def _build_model_settings_config(
    job: Job,
    rendered_objects: list[RenderedObject],
    object_ids: list[int],
    part_ids: list[int],
    x_offsets: list[float],
    y_offsets: list[float],
) -> bytes:
    lines: list[str] = []
    model_names: list[str] = []
    job_notch_widths = _job_notch_widths(job)
    lines.append('<?xml version="1.0" encoding="UTF-8"?>')
    lines.append("<config>")

    # First, add all objects
    for idx, (diameter, notch_width, rendered, obj_id, part_id) in enumerate(
        zip(job.inner_diameters, job_notch_widths, rendered_objects, object_ids, part_ids), start=1
    ):
        model_name = _model_name(diameter, job.inner_height, notch_width) + ".stl"
        model_names.append(model_name)
        lines.extend(
            [
                f'  <object id="{obj_id}">',
                f'    <metadata key="name" value="{model_name}"/>',
                '    <metadata key="extruder" value="1"/>',
                f'    <metadata face_count="{rendered.face_count}"/>',
                f'    <part id="{part_id}" subtype="normal_part">',
                f'      <metadata key="name" value="{model_name}"/>',
                '      <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>',
                f'      <metadata key="source_file" value="{model_name}"/>',
                '      <metadata key="source_object_id" value="0"/>',
                '      <metadata key="source_volume_id" value="0"/>',
                f'      <metadata key="source_offset_x" value="{_float_text(x_offsets[idx - 1])}"/>',
                '      <metadata key="source_offset_y" value="0"/>',
                '      <metadata key="source_offset_z" value="0"/>',
                f'      <mesh_stat face_count="{rendered.face_count}" edges_fixed="0" degenerate_facets="0" facets_removed="0" facets_reversed="0" backwards_edges="0"/>',
                "    </part>",
                "  </object>",
            ]
        )

    # Then add all plates
    for idx, obj_id in enumerate(object_ids, start=1):
        identify_id = 80 + idx + idx
        plate_name = model_names[idx - 1].removesuffix(".stl")
        plate_name = plate_name.removeprefix("round_tray_").replace("_", " ")
        lines.extend(
            [
                "  <plate>",
                f'    <metadata key="plater_id" value="{idx}"/>',
                f'    <metadata key="plater_name" value="{plate_name}"/>',
                '    <metadata key="locked" value="false"/>',
                '    <metadata key="filament_map_mode" value="Auto For Flush"/>',
                f'    <metadata key="thumbnail_file" value="Metadata/plate_{idx}.png"/>',
                f'    <metadata key="thumbnail_no_light_file" value="Metadata/plate_no_light_{idx}.png"/>',
                f'    <metadata key="top_file" value="Metadata/top_{idx}.png"/>',
                f'    <metadata key="pick_file" value="Metadata/pick_{idx}.png"/>',
                "    <model_instance>",
                f'      <metadata key="object_id" value="{obj_id}"/>',
                '      <metadata key="instance_id" value="0"/>',
                f'      <metadata key="identify_id" value="{identify_id}"/>',
                "    </model_instance>",
                "  </plate>",
            ]
        )

    lines.append("  <assemble>")
    for idx, (obj_id, x_off, y_off) in enumerate(zip(object_ids, x_offsets, y_offsets), start=1):
        lines.append(
            f'   <assemble_item object_id="{obj_id}" instance_id="0" transform="1 0 0 0 1 0 0 0 1 {_float_text(x_off)} {_float_text(y_off)} 0" offset="0 0 0" />'
        )
    lines.append("  </assemble>")
    lines.append("</config>")
    lines.append("")
    return "\n".join(lines).encode("utf-8")

def _content_types_xml() -> bytes:
    return (
        "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
        "<Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\">\n"
        " <Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/>\n"
        " <Default Extension=\"model\" ContentType=\"application/vnd.ms-package.3dmanufacturing-3dmodel+xml\"/>\n"
        " <Default Extension=\"png\" ContentType=\"image/png\"/>\n"
        " <Default Extension=\"gcode\" ContentType=\"text/x.gcode\"/>\n"
        "</Types>\n"
    ).encode("utf-8")


def _rels_xml() -> bytes:
    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
        ' <Relationship Target="/3D/3dmodel.model" Id="rel-1" '
        'Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n'
        ' <Relationship Target="/Metadata/plate_1.png" Id="rel-2" '
        'Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/thumbnail"/>\n'
        ' <Relationship Target="/Metadata/plate_1.png" Id="rel-4" '
        'Type="http://schemas.bambulab.com/package/2021/cover-thumbnail-middle"/>\n'
        ' <Relationship Target="/Metadata/plate_1_small.png" Id="rel-5" '
        'Type="http://schemas.bambulab.com/package/2021/cover-thumbnail-small"/>\n'
        "</Relationships>\n"
    ).encode("utf-8")


def _slice_info_config() -> bytes:
    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        "<config>\n"
        "  <header>\n"
        '    <header_item key="X-BBL-Client-Type" value="slicer"/>\n'
        '    <header_item key="X-BBL-Client-Version" value="02.06.00.51"/>\n'
        "  </header>\n"
        "</config>\n"
    ).encode("utf-8")


def _project_settings_config(template_path: Path | None) -> bytes:
    if template_path is not None and template_path.exists():
        try:
            with zipfile.ZipFile(template_path, "r") as zf:
                return zf.read("Metadata/project_settings.config")
        except Exception:
            raise ValueError(f"Failed to read Metadata/project_settings.config from template: {template_path}")

    # Fallback when no local template is available.
    payload = {
        "print_settings_id": "",
        "filament_settings_id": [""],
        "printer_settings_id": "",
        "from": "User",
    }
    return json.dumps(payload, separators=(",", ":")).encode("utf-8")


# The snaps start in the air, so these mounting methods print with support. openGrid uses the slicer's default
# type; MultiBoard snaps use normal support like the test print that fitted (2026-12-31). Support everywhere, not from
# the build plate only: with two rows the lower snap would keep the support away from the upper one.
SUPPORT_SETTINGS = {
    "opengrid_snap": {"support_type": "tree(auto)", "support_on_build_plate_only": "0"},
    "snaps_multiboard": {"support_type": "normal(auto)", "support_on_build_plate_only": "0"},
}


def _with_support(config: bytes, mounting_method: str) -> bytes:
    """Turn on support in the project settings, for the mounting methods that need it."""
    if mounting_method not in SUPPORT_SETTINGS:
        return config
    settings = json.loads(config.decode("utf-8"))
    chosen = {"enable_support": "1", "support_style": "default", **SUPPORT_SETTINGS[mounting_method]}
    different = {key for key, value in chosen.items() if settings.get(key) != value}
    settings.update(chosen)
    changed = settings.get("different_settings_to_system")
    if changed:  # the slicer lists every setting that differs from its preset here
        changed[0] = ";".join(sorted({*filter(None, changed[0].split(";")), "enable_support", *different}))
    return json.dumps(settings, indent=4, ensure_ascii=False).encode("utf-8")


def _plate_layout_from_template(template_path: Path | None) -> tuple[float, float, float, float]:
    # Fallback values matching the previous behaviour (A1 mini-like bed).
    fallback = (90.0, 90.0, 216.0, 216.0)
    if template_path is None or not template_path.exists():
        return fallback

    try:
        with zipfile.ZipFile(template_path, "r") as zf:
            raw_config = zf.read("Metadata/project_settings.config")
        settings = json.loads(raw_config.decode("utf-8"))

        printable_area = settings.get("printable_area")
        if not isinstance(printable_area, list) or len(printable_area) < 4:
            return fallback

        x_vals: list[float] = []
        y_vals: list[float] = []
        for point in printable_area:
            if not isinstance(point, str) or "x" not in point:
                return fallback
            x_text, y_text = point.split("x", 1)
            x_vals.append(float(x_text))
            y_vals.append(float(y_text))

        width = max(x_vals) - min(x_vals)
        depth = max(y_vals) - min(y_vals)
        if width <= 0 or depth <= 0:
            return fallback

        # Bambu's multi-plate gallery uses ~120% bed-size spacing between plate centres.
        return (width / 2.0, depth / 2.0, width * 1.2, depth * 1.2)
    except Exception:
        return fallback


def _cut_information_xml(object_count: int) -> bytes:
    lines = ['<?xml version="1.0" encoding="utf-8"?>', "<objects>"]
    for obj_id in range(1, object_count + 1):
        lines.extend(
            [
                f' <object id="{obj_id}">',
                '  <cut_id id="0" check_sum="1" connectors_cnt="0"/>',
                " </object>",
            ]
        )
    lines.append("</objects>")
    return "\n".join(lines).encode("utf-8")


def _filament_sequence_json(plate_count: int) -> bytes:
    payload = {}
    for idx in range(1, plate_count + 1):
        payload[f"plate_{idx}"] = {
            "nozzle_sequence": [],
            "optimal_assignment": [],
            "sequence": [],
        }
    return json.dumps(payload, separators=(",", ":")).encode("utf-8")


def _object_rels_xml(object_count: int) -> bytes:
    lines = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">',
    ]
    for idx in range(1, object_count + 1):
        lines.append(
            f' <Relationship Target="/3D/Objects/object_{idx}.model" Id="rel-{idx}" '
            f'Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>'
        )
    lines.append("</Relationships>")
    lines.append("")
    return "\n".join(lines).encode("utf-8")


def _object_model_xml(rendered: RenderedObject, part_id: int, object_index: int) -> bytes:
    ns_bambu = "{http://schemas.bambulab.com/package/2021}"
    ns_p = "{http://schemas.microsoft.com/3dmanufacturing/production/2015/06}"

    model = ET.Element(
        f"{{{CORE_NS}}}model",
        {
            "unit": "millimeter",
            "{http://www.w3.org/XML/1998/namespace}lang": "en-US",
            "xmlns:BambuStudio": "http://schemas.bambulab.com/package/2021",
            "xmlns:p": "http://schemas.microsoft.com/3dmanufacturing/production/2015/06",
            "requiredextensions": "p",
        },
    )

    ET.SubElement(model, f"{{{CORE_NS}}}metadata", {"name": "BambuStudio:3mfVersion"}).text = "1"

    resources = ET.SubElement(model, f"{{{CORE_NS}}}resources")

    obj = ET.SubElement(
        resources,
        f"{{{CORE_NS}}}object",
        {
            "id": str(part_id),
            "p:UUID": f"{object_index:04d}0000-81cb-4c03-9d28-80fed5dfa1dc",
            "type": "model",
        },
    )

    mesh_elem = ET.SubElement(obj, f"{{{CORE_NS}}}mesh")
    source_mesh = rendered.element.find(f"{{{CORE_NS}}}mesh")
    if source_mesh is not None:
        for child in source_mesh:
            mesh_elem.append(copy.deepcopy(child))

    return ET.tostring(model, encoding="utf-8", xml_declaration=True)


def _build_plate_json(model_name: str, identify_id: int, bbox: tuple[float, float, float, float], area: float) -> bytes:
    plate_payload = {
        "bbox_all": [bbox[0], bbox[1], bbox[2], bbox[3]],
        "bbox_objects": [
            {
                "area": area,
                "bbox": [bbox[0], bbox[1], bbox[2], bbox[3]],
                "id": identify_id,
                "layer_height": 0.2,
                "name": model_name,
            }
        ],
        "bed_type": "textured_plate",
        "filament_colors": [],
        "filament_ids": [],
        "first_extruder": 0,
        "first_layer_time": 0,
        "is_seq_print": False,
        "nozzle_diameter": 0.4,
        "version": 2,
    }
    return json.dumps(plate_payload, separators=(",", ":")).encode("utf-8")


def _write_combined_3mf(
    job: Job,
    rendered_objects: list[RenderedObject],
    project_template: Path | None,
    rendered_previews: list[RenderedPreview] | None = None,
) -> None:
    job.output.parent.mkdir(parents=True, exist_ok=True)

    num_objects = len(job.inner_diameters)
    object_ids = [2 * (i + 1) for i in range(num_objects)]
    part_ids = [2 * i + 1 for i in range(num_objects)]

    # Grid layout: square-ish layout based on number of plates.
    cols_per_row = plate_columns(num_objects)
    centre_x, centre_y, spacing_x, spacing_y = _plate_layout_from_template(project_template)
    
    # Object offsets: rows go from high to low (top to bottom)
    obj_x_offsets: list[float] = []
    obj_y_offsets: list[float] = []
    
    # Plate offsets: rows go from low to high (bottom to top)
    plate_x_offsets: list[float] = []
    plate_y_offsets: list[float] = []
    
    total_rows = (num_objects - 1) // cols_per_row + 1
    object_y_shift = -(total_rows - 1) * spacing_y

    for idx in range(num_objects):
        col = idx % cols_per_row
        obj_row = (num_objects - 1) // cols_per_row - (idx // cols_per_row)
        plate_row = idx // cols_per_row
        
        obj_x_offsets.append(centre_x + col * spacing_x)
        # Keep object row order but translate the whole object grid downward
        # so row 1 starts at the same Y position as plate row 1.
        obj_y_offsets.append(centre_y + obj_row * spacing_y + object_y_shift)
        
        plate_x_offsets.append(centre_x + col * spacing_x)
        plate_y_offsets.append(centre_y + plate_row * spacing_y)

    opengrid = job.mounting_method == "opengrid_snap"
    with zipfile.ZipFile(job.output, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        zf.writestr("[Content_Types].xml", _content_types_xml())
        zf.writestr("_rels/.rels", _rels_xml())
        zf.writestr("3D/_rels/3dmodel.model.rels", _object_rels_xml(num_objects))
        zf.writestr("3D/3dmodel.model", _build_root_model_xml(object_ids, part_ids, obj_x_offsets, obj_y_offsets))
        zf.writestr("Metadata/model_settings.config", _build_model_settings_config(job, rendered_objects, object_ids, part_ids, plate_x_offsets, plate_y_offsets))
        project_settings = _project_settings_config(project_template)
        project_settings = _with_support(project_settings, job.mounting_method)
        zf.writestr("Metadata/project_settings.config", project_settings)
        zf.writestr("Metadata/cut_information.xml", _cut_information_xml(num_objects))
        zf.writestr("Metadata/slice_info.config", _slice_info_config())
        zf.writestr("Metadata/filament_sequence.json", _filament_sequence_json(num_objects))

        for idx, (rendered, part_id) in enumerate(zip(rendered_objects, part_ids), start=1):
            zf.writestr(f"3D/Objects/object_{idx}.model", _object_model_xml(rendered, part_id, idx))

        for idx in range(1, num_objects + 1):
            if rendered_previews is not None:
                preview = rendered_previews[idx - 1]
                zf.writestr(f"Metadata/plate_{idx}.png", preview.plate)
                zf.writestr(f"Metadata/plate_{idx}_small.png", preview.plate_small)
                zf.writestr(f"Metadata/plate_no_light_{idx}.png", preview.plate_no_light)
                zf.writestr(f"Metadata/top_{idx}.png", preview.top)
                zf.writestr(f"Metadata/pick_{idx}.png", preview.pick)
            else:
                zf.writestr(f"Metadata/plate_{idx}.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/plate_{idx}_small.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/plate_no_light_{idx}.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/top_{idx}.png", ONE_BY_ONE_PNG)
                zf.writestr(f"Metadata/pick_{idx}.png", ONE_BY_ONE_PNG)

    if opengrid:
        add_support_blockers(job.output)


def _run_job(scad_path: Path, job: Job, project_template: Path | None, render_thumbnails: bool = False) -> None:
    mounting_method = _norm_mounting_method(job.mounting_method)

    if not job.inner_diameters:
        raise ValueError("Each job must include at least one inner_diameter")
    if len(job.inner_diameters) > 36:
        raise ValueError("Each job supports a maximum of 36 plates")

    notch_widths = _job_notch_widths(job)
    # Use one shared camera so thumbnail scale varies with each plate geometry.
    camera_distance = max(220.0, max(job.inner_diameters) * 2.4)

    with tempfile.TemporaryDirectory(prefix="roundtray_3mf_") as tmp:
        tmp_dir = Path(tmp)
        rendered_objects: list[RenderedObject] = []
        rendered_previews: list[RenderedPreview] | None = [] if render_thumbnails else None

        for idx, (diameter, notch_width) in enumerate(zip(job.inner_diameters, notch_widths), start=1):
            rendered_3mf = tmp_dir / f"plate_{idx}.3mf"
            preview_large = tmp_dir / f"plate_{idx}.png"
            preview_small = tmp_dir / f"plate_{idx}_small.png"
            _render_variant_3mf(
                scad_path=scad_path,
                output_3mf=rendered_3mf,
                mounting_method=mounting_method,
                multiboard_generation=_job_generation(job),
                inner_height=job.inner_height,
                inner_diameter=diameter,
                notch_width=notch_width,
            )

            rendered_objects.append(_extract_single_object(rendered_3mf))
            if render_thumbnails:
                _render_variant_png(
                    scad_path=scad_path,
                    output_png=preview_large,
                    mounting_method=mounting_method,
                    multiboard_generation=_job_generation(job),
                    inner_height=job.inner_height,
                    inner_diameter=diameter,
                    notch_width=notch_width,
                    img_width=1024,
                    img_height=1024,
                    camera_distance=camera_distance,
                )
                _render_variant_png(
                    scad_path=scad_path,
                    output_png=preview_small,
                    mounting_method=mounting_method,
                    multiboard_generation=_job_generation(job),
                    inner_height=job.inner_height,
                    inner_diameter=diameter,
                    notch_width=notch_width,
                    img_width=512,
                    img_height=512,
                    camera_distance=camera_distance,
                )

                large_png = preview_large.read_bytes()
                small_png = preview_small.read_bytes()
                rendered_previews.append(
                    RenderedPreview(
                        plate=large_png,
                        plate_small=small_png,
                        plate_no_light=large_png,
                        top=small_png,
                        pick=small_png,
                    )
                )

    _write_combined_3mf(job, rendered_objects, project_template, rendered_previews)


def _run_job_stl_folder(scad_path: Path, job: Job) -> int:
    mounting_method = _norm_mounting_method(job.mounting_method)

    if not job.inner_diameters:
        raise ValueError("Each job must include at least one inner_diameter")
    if len(job.inner_diameters) > 36:
        raise ValueError("Each job supports a maximum of 36 plates")

    notch_widths = _job_notch_widths(job)
    output_dir = job.output.parent / job.output.stem
    output_dir.mkdir(parents=True, exist_ok=True)

    for diameter, notch_width in zip(job.inner_diameters, notch_widths):
        stl_name = _model_name(diameter, job.inner_height, notch_width) + ".stl"
        _render_variant_stl(
            scad_path=scad_path,
            output_stl=output_dir / stl_name,
            mounting_method=mounting_method,
            multiboard_generation=_job_generation(job),
            inner_height=job.inner_height,
            inner_diameter=diameter,
            notch_width=notch_width,
        )

    return len(job.inner_diameters)


def _resolve_project_template(selected_alias: str, template_file: str | None) -> Path | None:
    if template_file:
        template_path = Path(template_file)
        if not template_path.exists():
            raise FileNotFoundError(f"Project template file not found: {template_path}")
        return template_path

    if selected_alias == "none":
        return None

    template_name = PROJECT_TEMPLATE_ALIASES[selected_alias]
    template_path = PROJECT_ROOT / "templates" / template_name
    if not template_path.exists():
        raise FileNotFoundError(f"Project template not found for alias '{selected_alias}': {template_path}")
    return template_path


def _parse_jobs(args: argparse.Namespace) -> list[Job]:
    if args.jobs_file:
        data = json.loads(Path(args.jobs_file).read_text(encoding="utf-8"))
        raw_jobs = data.get("jobs", [])
        if not isinstance(raw_jobs, list) or not raw_jobs:
            raise ValueError("jobs file must contain a non-empty 'jobs' array")

        jobs: list[Job] = []
        for item in raw_jobs:
            jobs.append(
                Job(
                    output=Path(item["output"]),
                    mounting_method=str(item["mounting_method"]),
                    inner_height=float(item["inner_height"]),
                    notch_width=float(item["notch_width"]),
                    inner_diameters=[float(v) for v in item["inner_diameters"]],
                    notch_widths=[float(v) for v in item["notch_widths"]] if "notch_widths" in item else None,
                    multiboard_generation=str(item.get("multiboard_generation", "simplicity")),
                )
            )
        return jobs

    diameters = [float(v) for v in args.inner_diameter]
    return [
        Job(
            output=Path(args.output),
            mounting_method=args.mounting_method,
            inner_height=float(args.inner_height),
            notch_width=float(args.notch_width),
            inner_diameters=diameters,
            multiboard_generation=args.multiboard_generation,
        )
    ]


def _generate_batch_jobs(
    export_dir: Path, single_method: str | None = None, single_generation: str | None = None
) -> list[Job]:
    """Generate all combination jobs: all mounting methods × heights × notches × diameters."""
    all_methods = [
        "rails_lite_multibin",
        "pegs_round",
        "pegs_multiboard",
        "push_fit_multiboard",
        "snaps_multiboard",
        "hooks_skadis",
        "opengrid_snap",
        "multiconnect",
        "screws",
    ]
    
    methods = [single_method] if single_method else all_methods
    heights = [3, 20, 40, 100]
    notch_widths = [0]
    
    # Diameters from 11 to 201 in 10mm steps
    diameters = [11 + i * 10 for i in range(20)]
    small_diameters = [d for d in diameters if d <= 141]
    medium_diameters = [d for d in diameters if d > 141]
    
    jobs: list[Job] = []
    combos = [(m, g) for m in methods for g in _generations_for_method(m)]
    if single_generation:
        combos = [(m, g) for m, g in combos if g == single_generation]
    for method, generation in combos:
        tag = _method_file_tag(method, generation)
        for height in heights:
            for notch in notch_widths:
                if small_diameters:
                    small_filename = f"round_tray-v9-{tag}-h{int(height)}_small.3mf"
                    jobs.append(
                        Job(
                            output=export_dir / small_filename,
                            mounting_method=method,
                            multiboard_generation=generation,
                            inner_height=float(height),
                            notch_width=float(notch),
                            inner_diameters=small_diameters,
                            project_template_alias="a1_mini",
                        )
                    )

                    small_notch_filename = f"round_tray-v9-{tag}-h{int(height)}-notch_small.3mf"
                    jobs.append(
                        Job(
                            output=export_dir / small_notch_filename,
                            mounting_method=method,
                            multiboard_generation=generation,
                            inner_height=float(height),
                            notch_width=float(notch),
                            inner_diameters=small_diameters,
                            notch_widths=[d / 3.0 for d in small_diameters],
                            project_template_alias="a1_mini",
                        )
                    )

                if medium_diameters:
                    medium_filename = f"round_tray-v9-{tag}-h{int(height)}_medium.3mf"
                    jobs.append(
                        Job(
                            output=export_dir / medium_filename,
                            mounting_method=method,
                            multiboard_generation=generation,
                            inner_height=float(height),
                            notch_width=float(notch),
                            inner_diameters=medium_diameters,
                            project_template_alias="a1",
                        )
                    )

                    medium_notch_filename = f"round_tray-v9-{tag}-h{int(height)}-notch_medium.3mf"
                    jobs.append(
                        Job(
                            output=export_dir / medium_notch_filename,
                            mounting_method=method,
                            multiboard_generation=generation,
                            inner_height=float(height),
                            notch_width=float(notch),
                            inner_diameters=medium_diameters,
                            notch_widths=[d / 3.0 for d in medium_diameters],
                            project_template_alias="a1",
                        )
                    )
    
    return jobs


def _build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--scad", default=str(PROJECT_ROOT / "round_tray-v9.scad"), help="Path to round_tray-v9.scad")
    
    # Batch mode
    parser.add_argument("--batch", action="store_true", help="Generate all mounting methods, heights, and diameters")
    parser.add_argument("--dryrun", action="store_true", help="Show what would be generated without rendering (requires --batch)")
    parser.add_argument(
        "--export-format",
        choices=["3mf", "stl-folders", "html-only"],
        default="3mf",
        help="Output mode: 3mf files (default), individual STL files in per-variant folders, or html-only metadata files",
    )
    parser.add_argument("--single-method", help="Batch mode: generate only one mounting method (for testing)")
    parser.add_argument(
        "--single-generation",
        choices=list(MULTIBOARD_GENERATIONS),
        help="Batch mode: generate only one MultiBoard plate generation (for a per-connector listing)",
    )
    parser.add_argument(
        "--profile-renders",
        metavar="SCAD",
        help="Make each profile image from renders of this SCAD (front and back view, name and sizes below) instead of a photo from images/",
    )
    parser.add_argument(
        "--project-template",
        choices=sorted(PROJECT_TEMPLATE_ALIASES.keys()),
        default="a1_mini",
        help="Project settings template alias: default, a1, a1_mini, or none (fallback config)",
    )
    parser.add_argument(
        "--project-template-file",
        help="Path to a 3MF file to use as project settings template (overrides --project-template)",
    )
    parser.add_argument(
        "--render-thumbnails",
        action="store_true",
        default=True,
        help="Render and embed custom preview thumbnails (default: enabled)",
    )
    parser.add_argument(
        "--no-render-thumbnails",
        dest="render_thumbnails",
        action="store_false",
        help="Disable thumbnail rendering and write placeholder thumbnails",
    )
    
    # Legacy single-job mode
    parser.add_argument("--jobs-file", help="JSON file containing a 'jobs' array for batch generation")
    parser.add_argument("--output", help="Output 3MF path (single-job mode)")
    parser.add_argument("--mounting-method", help="Mounting method value (single-job mode)")
    parser.add_argument("--inner-height", type=float, help="Inner height in mm (single-job mode)")
    parser.add_argument(
        "--multiboard-generation",
        choices=list(MULTIBOARD_GENERATIONS),
        default="simplicity",
        help="MultiBoard plate generation for snaps and pegs (single-job mode; push-fit is always original)",
    )
    parser.add_argument("--notch-width", type=float, help="Notch width in mm; 0 disables notch (single-job mode)")
    parser.add_argument(
        "--inner-diameter",
        action="append",
        default=[],
        help="Inner diameter in mm. Repeat for one object per plate (single-job mode)",
    )
    return parser


def main() -> int:
    parser = _build_arg_parser()
    args = parser.parse_args()
    
    scad_path = Path(args.scad)
    if not scad_path.exists():
        raise FileNotFoundError(f"SCAD file not found: {scad_path}")

    project_template = _resolve_project_template(args.project_template, args.project_template_file)
    profile_render_scad = Path(args.profile_renders) if args.profile_renders else None
    
    # Batch mode
    if args.batch:
        export_dir = PROJECT_ROOT / ("export/3mf" if args.export_format in {"3mf", "html-only"} else "export/stl")
        export_dir.mkdir(parents=True, exist_ok=True)
        jobs = _generate_batch_jobs(export_dir, args.single_method, args.single_generation)

        if args.export_format == "3mf" and not args.render_thumbnails:
            print(
                "Warning: generating 3MF with --no-render-thumbnails writes placeholder thumbnails. "
                "MakerWorld may reject these files.",
                file=sys.stderr,
            )
        
        if args.dryrun:
            if args.export_format == "3mf":
                print(f"Dry-run: Would generate {len(jobs)} 3MF files:")
            elif args.export_format == "stl-folders":
                print(f"Dry-run: Would generate {len(jobs)} STL folders:")
            else:
                print(f"Dry-run: Would generate {len(jobs)} HTML files:")
            for job in jobs:
                if args.export_format == "3mf":
                    print(f"  {job.output.name} ({len(job.inner_diameters)} plates)")
                elif args.export_format == "stl-folders":
                    print(f"  {job.output.stem}/ ({len(job.inner_diameters)} stl files)")
                else:
                    print(f"  {_html_output_path(job, args.export_format).name}")
            return 0
        
        if args.export_format == "3mf":
            print(f"Generating {len(jobs)} 3MF files...")
        elif args.export_format == "stl-folders":
            print(f"Generating {len(jobs)} STL folders...")
        else:
            print(f"Generating {len(jobs)} HTML files...")
        for idx, job in enumerate(jobs, start=1):
            if args.export_format == "3mf":
                batch_template = project_template
                if job.project_template_alias is not None:
                    batch_template = _resolve_project_template(job.project_template_alias, None)
                _run_job(scad_path, job, batch_template, render_thumbnails=args.render_thumbnails)
                html_path = _write_job_html(job, args.export_format, profile_render_scad)
                print(f"[{idx}/{len(jobs)}] Generated {job.output.name} with {len(job.inner_diameters)} plate(s)")
                print(f"[{idx}/{len(jobs)}] Wrote {html_path.name}")
            elif args.export_format == "stl-folders":
                stl_count = _run_job_stl_folder(scad_path, job)
                html_path = _write_job_html(job, args.export_format, profile_render_scad)
                print(f"[{idx}/{len(jobs)}] Generated {job.output.stem}/ with {stl_count} STL file(s)")
                print(f"[{idx}/{len(jobs)}] Wrote {html_path.name}")
            else:
                html_path = _write_job_html(job, args.export_format, profile_render_scad)
                print(f"[{idx}/{len(jobs)}] Wrote {html_path.name}")
        return 0
    
    # Legacy single-job mode
    if not args.jobs_file:
        missing = []
        if not args.output:
            missing.append("--output")
        if not args.mounting_method:
            missing.append("--mounting-method")
        if args.inner_height is None:
            missing.append("--inner-height")
        if args.notch_width is None:
            missing.append("--notch-width")
        if not args.inner_diameter:
            missing.append("--inner-diameter")

        if missing:
            parser.error(
                "Single-job mode requires --output --mounting-method --inner-height --notch-width and at least one --inner-diameter"
            )

    jobs = _parse_jobs(args)
    if args.export_format == "3mf" and not args.render_thumbnails:
        print(
            "Warning: generating 3MF with --no-render-thumbnails writes placeholder thumbnails. "
            "MakerWorld may reject these files.",
            file=sys.stderr,
        )

    for job in jobs:
        if args.export_format == "3mf":
            _run_job(scad_path, job, project_template, render_thumbnails=args.render_thumbnails)
            html_path = _write_job_html(job, args.export_format)
            print(f"Generated {job.output} with {len(job.inner_diameters)} plate(s)")
            print(f"Wrote {html_path}")
        elif args.export_format == "stl-folders":
            stl_count = _run_job_stl_folder(scad_path, job)
            html_path = _write_job_html(job, args.export_format)
            print(f"Generated {job.output.parent / job.output.stem}/ with {stl_count} STL file(s)")
            print(f"Wrote {html_path}")
        else:
            html_path = _write_job_html(job, args.export_format)
            print(f"Wrote {html_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
