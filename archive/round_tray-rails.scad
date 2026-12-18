// Round Tray - Parametric
// Adjust the variables below to customize the tray

inner_diameter   = 78;   // inner diameter in mm
wall_thickness   = 3;    // wall thickness in mm
bottom_thickness = 3;    // bottom thickness in mm
height           = 20;   // total height in mm
notch_enabled  = false;  // set to false to disable the front notch
notch_width    = 40;    // width of the U-shaped front notch (mm)
peg_spacing  = 25;  // center-to-center distance between rail slots (mm)

// --- Derived values ---
diameter       = inner_diameter + 2 * wall_thickness;
inner_radius   = inner_diameter / 2;
outer_radius   = diameter / 2;
inner_height   = height - bottom_thickness;
cube_height    = max(35, height);  // cube height: total height with a minimum of 35 mm
rail_back_width = 17;  // widest rail cavity width at the back wall
rail_side_clearance = 2; // minimum clearance between rail cavity and cube side wall
cube_width     = max(diameter / 2, rail_back_width + 2 * rail_side_clearance);  // half the diameter, minimum back-wall width + side clearances
cube_depth     = max(diameter / 10, 10); // tenth of the diameter, minimum 10 mm
slot_cols      = floor((cube_width - rail_back_width - 2 * rail_side_clearance) / peg_spacing ) + 1; // number of rail slot columns with side clearance at the back wall

// X offset so the cube's two front corners lie exactly on the inner wall
cube_x = sqrt(inner_radius * inner_radius - (cube_width / 2) * (cube_width / 2));

// --- Rail slot negative module ---
// Octagonal pocket in the cube's back wall.
module rail_slot_negative() {
    slot_depth = 2.2;
    top_offset = 5.5; // MultiBin standard offset is 5.5mm
    outer_straight_depth = 0.4;
    inner_straight_depth = 0.3;
    slope_depth = slot_depth - outer_straight_depth - inner_straight_depth;
    octagon_side = 5.779;
    octagon_diameter = octagon_side / sin(180 / 8);
    octagon_apothem = octagon_side / (2 * tan(180 / 8));
    taper_scale = (octagon_apothem + slope_depth) / octagon_apothem;
    slot_center_z = cube_height - top_offset - octagon_apothem;

    translate([0, 0, slot_center_z])
        rotate([0, -90, 0])
            rotate([0, 0, 22.5])
                union() {
                    linear_extrude(height = outer_straight_depth, convexity = 10)
                        circle(d = octagon_diameter, $fn = 8);

                    translate([0, 0, outer_straight_depth])
                        linear_extrude(height = slope_depth, scale = taper_scale, convexity = 10)
                            circle(d = octagon_diameter, $fn = 8);

                    translate([0, 0, outer_straight_depth + slope_depth])
                        linear_extrude(height = inner_straight_depth, convexity = 10)
                            scale(taper_scale)
                                circle(d = octagon_diameter, $fn = 8);
                }
}

module back_wall_rect_negative() {
    slot_depth = 2.2;
    top_offset = 5.5; // MultiBin standard offset is 5.5mm
    outer_straight_depth = 0.4;
    inner_straight_depth = 0.3;
    slope_depth = slot_depth - outer_straight_depth - inner_straight_depth;
    rect_width = 14;
    octagon_side = 5.779;
    octagon_apothem = octagon_side / (2 * tan(180 / 8));
    slot_center_z = cube_height - top_offset - octagon_apothem;
    rect_height = slot_center_z;
    rect_scale = [
        (rect_height + 2 * slope_depth) / rect_height,
        (rect_width + 2 * slope_depth) / rect_width
    ];

    translate([0, 0, 0])
        rotate([0, -90, 0])
            union() {
                linear_extrude(height = outer_straight_depth, convexity = 10)
                    translate([0, -rect_width / 2])
                        square([rect_height, rect_width]);

                translate([0, 0, outer_straight_depth])
                    linear_extrude(height = slope_depth, scale = rect_scale, convexity = 10)
                        translate([0, -rect_width / 2])
                            square([rect_height, rect_width]);

                translate([0, 0, outer_straight_depth + slope_depth])
                    linear_extrude(height = inner_straight_depth, convexity = 10)
                        scale(rect_scale)
                            translate([0, -rect_width / 2])
                                square([rect_height, rect_width]);
            }
}
// --- End rail slot module ---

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
        y_off = (col - (slot_cols - 1) / 2) * peg_spacing ;
        translate([cube_x + cube_depth, y_off, 0])
            rail_slot_negative();
    }

    for (col = [0:slot_cols - 1]) {
        y_off = (col - (slot_cols - 1) / 2) * peg_spacing ;
        translate([cube_x + cube_depth, y_off, 0])
            back_wall_rect_negative();
    }
}

// --- Cube (part inside inner cavity removed, rail slots subtracted) ---
difference() {
    translate([cube_x, -cube_width / 2, 0])
        cube([cube_depth, cube_width, cube_height]);

    // Subtract the inner cavity so only the wall-thickness portion remains
    cylinder(h = cube_height + 0.01, d = inner_diameter, $fn = 128);

    // Subtract rail slot negatives from back face of cube
    for (col = [0:slot_cols - 1]) {
        y_off = (col - (slot_cols - 1) / 2) * peg_spacing ;
        translate([cube_x + cube_depth, y_off, 0])
            rail_slot_negative();
    }

    for (col = [0:slot_cols - 1]) {
        y_off = (col - (slot_cols - 1) / 2) * peg_spacing ;
        translate([cube_x + cube_depth, y_off, 0])
            back_wall_rect_negative();
    }
}


