// Round Tray - Parametric
// Adjust the variables below to customize the tray

inner_diameter   = 120;   // inner diameter in mm
wall_thickness   = 3;    // wall thickness in mm
bottom_thickness = 3;    // bottom thickness in mm
height           = 35;   // total height in mm
notch_enabled  = false;  // set to false to disable the front notch
notch_width    = 40;    // width of the U-shaped front notch (mm)
peg_spacing      = 25;  // center-to-center distance between pegs (mm)
cube_height = 35;  // cube height in mm
peg_length       = 8;   // length of the bottom pegs (mm)
hook_peg_length  = 6;   // length of the long leg of the top J-hook pegs (mm)
peg_d_base       = 6;   // peg diameter at the base (mm)
peg_d_tip      = 5;   // peg diameter at the tip (mm)
peg_offset     = 1;   // extra clearance above cube bottom for bottom peg row (mm)
hook_d         = 6;   // tube diameter of J-hook (mm)
hook_bend_r    = 4;   // inner bend radius of the J-hook (mm)
hook_tip_h     = 3.5; // height of the short upward leg of the J (mm)
hook_angle     = 45; // sweep angle of the J bend in degrees (90 = right angle, <90 = wider)

// --- Derived values ---
diameter       = inner_diameter + 2 * wall_thickness;
inner_radius   = inner_diameter / 2;
outer_radius   = diameter / 2;
inner_height   = height - bottom_thickness;
cube_width     = max(diameter / 2, peg_d_base + 2);  // half the diameter, minimum peg_d_base + 2 mm
cube_depth     = max(diameter / 10, wall_thickness * 2); // tenth of the diameter, minimum 10 mm
peg_cols       = floor(cube_width / (peg_spacing + 2 * peg_d_base + 2)) + 1; // number of vertical peg columns

// X offset so the cube's two front corners lie exactly on the inner wall
cube_x = sqrt(inner_radius * inner_radius - (cube_width / 2) * (cube_width / 2));

// --- Tray (wall at cube position cut flush with cube's outer face) ---
difference() {
    // Outer shell
    cylinder(h = height, d = diameter, $fn = 128);

    // Inner cavity
    translate([0, 0, bottom_thickness])
        cylinder(h = inner_height + 0.01, d = inner_diameter, $fn = 128);

    // Remove the tray wall that sticks out beyond the cube's outer face
    translate([cube_x + cube_depth, -cube_width / 2, -0.01])
        cube([outer_radius - cube_x - cube_depth + 1, cube_width, height + 0.02]);

    // Optional U-shaped opening in the front wall (opposite side from cube)
    if (notch_enabled)
        translate([-outer_radius - 0.01, -notch_width / 2, bottom_thickness])
            cube([outer_radius + 0.02, notch_width, height - bottom_thickness + 0.02]);
}

// --- Cube (part inside inner cavity removed) ---
difference() {
    translate([cube_x, -cube_width / 2, 0])
        cube([cube_depth, cube_width, cube_height]);

    // Subtract the inner cavity so only the wall-thickness portion remains
    cylinder(h = cube_height + 0.01, d = inner_diameter, $fn = 128);
}

// --- Pegs on the back face of the cube (pointing outward in +X) ---
// bottom peg row Z = peg_d_base/2 + peg_offset so pegs stay fully inside the cube height
for (col = [0:peg_cols - 1]) {
    y_off = (col - (peg_cols - 1) / 2) * peg_spacing;
    difference() {
        translate([cube_x + cube_depth, y_off, peg_d_base / 2 + peg_offset])
            rotate([0, 90, 0])
                cylinder(h = peg_length, d1 = peg_d_base, d2 = peg_d_tip, $fn = 32);
        cylinder(h = height + 1, d = inner_diameter, $fn = 128);
    }
}

// --- J-hook module ---
// Tapered from hook_d (base) to peg_d_tip (tip), interpolated by cumulative path length.
// Helper: diameter at cumulative distance s along total path
function jhook_d(s, total) = hook_d + (peg_d_tip - hook_d) * s / total;

module j_hook() {
    R          = hook_bend_r;
    A          = hook_angle;
    arc_len    = R * A * PI / 180;
    path_total = hook_peg_length + arc_len + hook_tip_h;

    // Long horizontal leg
    hull() {
        sphere(d = jhook_d(0, path_total), $fn = 32);
        translate([hook_peg_length, 0, 0])
            sphere(d = jhook_d(hook_peg_length, path_total), $fn = 32);
    }
    // Bend: 10 pairwise hull segments, diameter interpolated by arc length
    for (i = [0:9]) {
        let(
            a1 = A * i / 10,
            a2 = A * (i + 1) / 10,
            s1 = hook_peg_length + R * a1 * PI / 180,
            s2 = hook_peg_length + R * a2 * PI / 180
        ) hull() {
            translate([hook_peg_length + R * sin(a1), 0, R * (1 - cos(a1))])
                sphere(d = jhook_d(s1, path_total), $fn = 32);
            translate([hook_peg_length + R * sin(a2), 0, R * (1 - cos(a2))])
                sphere(d = jhook_d(s2, path_total), $fn = 32);
        }
    }
    // Short leg: tangent direction at arc exit, tapers to peg_d_tip at tip
    let(
        arc_x   = hook_peg_length + R * sin(A),
        arc_z   = R * (1 - cos(A)),
        s_start = hook_peg_length + arc_len
    ) hull() {
        translate([arc_x, 0, arc_z])
            sphere(d = jhook_d(s_start, path_total), $fn = 32);
        translate([arc_x + hook_tip_h * cos(A), 0, arc_z + hook_tip_h * sin(A)])
            sphere(d = peg_d_tip, $fn = 32);
    }
}

// --- Top J-hook pegs ---
for (col = [0:peg_cols - 1]) {
    y_off = (col - (peg_cols - 1) / 2) * peg_spacing;
    difference() {
        translate([cube_x + cube_depth, y_off, peg_d_base / 2 + peg_offset + peg_spacing])
            j_hook();
        cylinder(h = height + 1, d = inner_diameter, $fn = 128);
    }
}

