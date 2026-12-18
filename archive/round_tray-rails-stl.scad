// Round Tray - Parametric
// Adjust the variables below to customize the tray

inner_diameter   = 120;   // inner diameter in mm
wall_thickness   = 3;    // wall thickness in mm
bottom_thickness = 3;    // bottom thickness in mm
height           = 35;   // total height in mm
notch_enabled  = false;  // set to false to disable the front notch
notch_width    = 40;    // width of the U-shaped front notch (mm)
rail_slot_spacing  = 25;  // center-to-center distance between rail slots (mm)
rail_slot_diameter = 17;  // diameter of each rail slot (mm)
cube_height = 35;  // cube height in mm

// --- Derived values ---
diameter       = inner_diameter + 2 * wall_thickness;
inner_radius   = inner_diameter / 2;
outer_radius   = diameter / 2;
inner_height   = height - bottom_thickness;
cube_width     = max(diameter / 2, rail_slot_diameter + 2);  // half the diameter, minimum slot diameter + 2 mm
cube_depth     = max(diameter / 10, 10); // tenth of the diameter, minimum 10 mm
slot_cols      = floor((cube_width - rail_slot_diameter) / rail_slot_spacing) + 1; // number of rail slot columns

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

    // Remove tray wall material inside rail slots
    for (col = [0:slot_cols - 1]) {
        y_off = (col - (slot_cols - 1) / 2) * rail_slot_spacing;
        translate([cube_x + cube_depth, y_off, cube_height - 10])
            rotate([90, 0, -90])
                import("Lite Multipoint Rail - Negative.stl");
    }
}

// --- Cube (part inside inner cavity removed, rail slots subtracted) ---
difference() {
    translate([cube_x, -cube_width / 2, 0])
        cube([cube_depth, cube_width, cube_height]);

    // Subtract the inner cavity so only the wall-thickness portion remains
    cylinder(h = cube_height + 0.01, d = inner_diameter, $fn = 128);

    // Subtract rail slot negatives from back face of cube, 10 mm from the top
    for (col = [0:slot_cols - 1]) {
        y_off = (col - (slot_cols - 1) / 2) * rail_slot_spacing;
        translate([cube_x + cube_depth, y_off, cube_height - 10])
            rotate([90, 0, -90])
                import("Lite Multipoint Rail - Negative.stl");
    }
}


