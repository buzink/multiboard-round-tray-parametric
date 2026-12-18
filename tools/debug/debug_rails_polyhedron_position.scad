// Debug visualisation: show the rail polyhedron position against the tray.

mounting_system = "rails_lite_multibin";
include <../../archive/round_tray-v6.scad>

// Show the rail polyhedron as translucent red at the same transform used for subtraction.
for (col = [0:rail_cols - 1]) {
    y_off = (col - (rail_cols - 1) / 2) * peg_spacing;
    color([1, 0, 0, 0.6])
        translate([cube_x + cube_depth, y_off, rail_mount_z])
            rotate([90, 0, -90])
                lite_multipoint_rail_negative(1);
}
