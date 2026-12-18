// Debug scene for cube_with_rail_negative.scad
// Uses the embedded rail module and shows full + cutaway views.

use <cube_with_rail_negative.scad>

module rail_cut_target() {
    difference() {
        cube([120, 120, 120]);
        // Match the transform used in cube_with_rail_negative.scad
        // Shift down 1 mm to avoid coplanar ambiguity at Z=0.
        translate([60, 60 - (-250.0 + 8.498) / 2, -1])
            object1(1);
    }
}

module cutaway_model() {
    intersection() {
        rail_cut_target();
        cube([120, 60, 120]);
    }
}

// Left: full model
translate([-80, 0, 0])
    color([0.80, 0.70, 0.15])
        rail_cut_target();

// Right: cutaway
translate([80, 0, 0])
    color([0.80, 0.70, 0.15])
        cutaway_model();

// Ghost rail for placement inspection
translate([-80, 0, 0])
    color([1.0, 0.0, 0.0, 0.25])
        translate([60, 60 - (-250.0 + 8.498) / 2, -1])
            object1(1);
