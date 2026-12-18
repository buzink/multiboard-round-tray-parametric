import sys

with open("generate_round_tray_multi_plate_3mf.py", "r") as f:
    content = f.read()

start_marker = "def _build_model_settings_config("
end_marker = "def _content_types_xml()"

start_idx = content.find(start_marker)
end_idx = content.find(end_marker)

if start_idx != -1 and end_idx != -1:
    new_func = """def _build_model_settings_config(
    job: Job,
    rendered_objects: list[RenderedObject],
    object_ids: list[int],
    part_ids: list[int],
    x_offsets: list[float],
) -> bytes:
    lines: list[str] = []
    lines.append('<?xml version="1.0" encoding="UTF-8"?>')
    lines.append("<config>")

    # First, add all objects
    for idx, (diameter, rendered, obj_id, part_id) in enumerate(
        zip(job.inner_diameters, rendered_objects, object_ids, part_ids), start=1
    ):
        model_name = f"round_tray_d{_float_text(diameter)}_h{_float_text(job.inner_height)}_n{_float_text(job.notch_width)}.stl"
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
        lines.extend(
            [
                "  <plate>",
                f'    <metadata key="plater_id" value="{idx}"/>',
                f'    <metadata key="plater_name" value="plate{idx}"/>',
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
    for idx, (obj_id, x_off) in enumerate(zip(object_ids, x_offsets), start=1):
        lines.append(
            f'   <assemble_item object_id="{obj_id}" instance_id="0" transform="1 0 0 0 1 0 0 0 1 {_float_text(x_off)} 0 0" offset="0 0 0" />'
        )
    lines.append("  </assemble>")
    lines.append("</config>")
    lines.append("")
    return "\\n".join(lines).encode("utf-8")

"""
    new_content = content[:start_idx] + new_func + content[end_idx:]
    with open("generate_round_tray_multi_plate_3mf.py", "w") as f:
        f.write(new_content)
    print("Successfully patched generate_round_tray_multi_plate_3mf.py")
else:
    print("Could not find start or end markers")
    sys.exit(1)
