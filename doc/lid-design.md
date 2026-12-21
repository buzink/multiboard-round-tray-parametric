# Lid for the round bin: design

`round_tray-v9.scad` has an optional lid in the **Lid** section of the Customizer, off by default. It is a port of the lid in the rectangular bin repo (`multiboard-bin-parametric`, `docs/lid-design.md`), which holds the full reasoning: a friction fit with a `lid_clearance` parameter, a lid that renders next to the bin upside down, a hollow skirt of four 0.4 mm lines, a 0.25 mm default clearance, an optional grip tab and a skirt that is open at the back on low bins. The settings and their defaults are the same in both repos.

## Terms

- **lid**: the optional separate part that closes the bin from above. *Avoid:* cover, cap, "deksel" in code.
- **top plate**: the flat part of the lid that rests on the rim and follows the bin's outer outline.
- **skirt**: the ring under the top plate that goes into the bin and holds the lid in place.
- **raised back**: the part of the back block that rises above the rim on low bins (`cube_height > height`).
- **lid clearance**: the gap per side between the skirt and the inner wall, and between the top plate and the raised back.

## What differs from the rectangular bin

- **Top plate outline:** the round wall cut flush with the back block, plus the back block (`shell_outline_2d()`). On low bins the plate leaves the raised back free: the back block's footprint outside the cavity (`raised_back_2d()`) is cut out, grown by `lid_clearance`. So the plate still covers the wall beside the back block, and its back edge follows the inner wall's curve in front of the raised back.
- **Skirt:** a ring along the inner circle with the cavity's own `$fn` (128), so the facets line up. On low bins it stops `lid_skirt_depth` before `cube_x`, the point where the back block meets the inner wall, so the lid can hinge against the raised back like on the rectangular bin.
- **Grip tab:** on the front of the round edge (opposite the back block, where the notch is too), at most 15 mm wide. It reaches back past the curved edge so it joins the plate along its whole width.
- **Placement:** always beside the bin on the +y side, 5 mm apart. A round bin is about as deep as it is wide, the back block and the mounting hardware stick out at the back and the notch is at the front, so the side is the only free direction. On very small bins the back block can be wider than the bin; `bin_half_width` covers that.

## Testing

`tools/check_fittings.py` part 3 renders five lid cases (low, low without tab, low with screws, tall, small) and checks the plate and skirt sizes, that the plate keeps `lid_clearance` from the raised back and still reaches it, that the skirt is open at the back on low bins, and that the lid lies beside the bin without touching it.

## Risks

- **Fit varies by printer and material.** Confirm the default clearance with a test print before mentioning the lid in the MakerWorld listings.
- **Less grip on low bins**, because the skirt is open at the back. Lower `lid_clearance` if those lids are too loose.
