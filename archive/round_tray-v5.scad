// Round Tray - Parametric
// Adjust the variables below to customize the tray


/* [Tray] */

// Inner diameter in mm
inner_diameter   = 150;

// Total height in mm
height           = 80;

// Wall thickness in mm
wall_thickness   = 3;

// Bottom thickness in mm
bottom_thickness = 3;

/* [Mounting system] */

// Centre-to-centre distance between pegs or rails in mm
peg_spacing      = 25;

// Mounting system
mounting_system = "push_fit_multiboard"; // [pegs_round:Round pegs, pegs_multiboard:Multiboard pegs, push_fit_multiboard:Push-fit Multiboard, bolt_lock_multiboard:Bolt-lock Multiboard, rails_lite_multibin:Multibin Lite rails, screws:Screws]

// Screw hole diameter in mm when mounting system is screws
screw_width = 6;

// Screw head diameter in mm when mounting system is screws
screw_head_width = 15;

// Maximise number of multiboard press-fit/bolt-lock fittings
maximize_multiboard_fittings = false;

/* [Notch] */

// Enable or disable the front notch
notch_enabled  = false;

// Width of the U-shaped front notch in mm
notch_width    = 20;

// Extend the notch as a bottom slot to the tray centre
extend_notch = true;

// Depth of the extended bottom notch measured from the front outer wall in mm
extended_notch_depth = 20;

/* [Bottom] */

// Choose your preferred bottom type
bottom_type = "solid"; // [solid:Solid,honeycomb:Honeycomb,perforated:Perforated,multiboard:Multiboard]

// Hole diameter for the perforated bottom type (mm)
perforated_hole_diameter = 6;

// Width of the ring of solid material at the outer edge of the bottom (mm)
perforated_wall_width = 3.6;

/* [Magnets] */

// Number of round magnets in the bottom (0 = none)
magnets        = 0;

// Magnet diameter in mm
magnet_width   = 6;

// Magnet thickness in mm
magnet_height  = 2;

// Magnet pocket orientation
magnet_mounting = "top"; // [bottom:Bottom, top:Top, enclosed:Enclosed]

/* [Hidden] */

// Peg parameters (for round pegs obased mounting systems)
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
cube_height    = max((mounting_system == "screws") ? 50 : 35, height);  // cube height: total height with a minimum of 40 mm for screws, otherwise 35 mm
magnet_cav_d   = magnet_width  + 0.4;  // cavity diameter (+0.2 mm on each side)
magnet_cav_h   = magnet_height + 0.2;  // cavity depth (+0.1 mm on each face)
effective_magnets = (bottom_type == "solid") ? magnets : 0;
magnet_min_bottom = (effective_magnets == 0) ? 0 :
                    (magnet_mounting == "enclosed") ? magnet_cav_h + 0.4 :
                    /* top / bottom */                magnet_cav_h + 0.2;
bottom_thickness_safe = (effective_magnets > 0) ? max(bottom_thickness, magnet_min_bottom) : bottom_thickness;
inner_height   = height - bottom_thickness_safe;
extended_notch_max_depth = inner_diameter + wall_thickness;
extended_notch_depth_safe = min(max(extended_notch_depth, notch_width / 2), extended_notch_max_depth);
bottom_pattern_ring_width = 3.6;
honeycomb_wall_width = 3.6;
honeycomb_flat_size = 20;
honeycomb_hole_radius = honeycomb_flat_size / sqrt(3);
honeycomb_pitch_radius = (honeycomb_flat_size + honeycomb_wall_width) / sqrt(3);
honeycomb_x_pitch = 1.5 * honeycomb_pitch_radius;
honeycomb_y_pitch = sqrt(3) * honeycomb_pitch_radius;
honeycomb_fill_radius = inner_radius - bottom_pattern_ring_width - honeycomb_hole_radius;
honeycomb_cols = max(0, ceil(honeycomb_fill_radius / honeycomb_x_pitch) + 1);
honeycomb_rows = max(0, ceil(honeycomb_fill_radius / honeycomb_y_pitch) + 1);
perforated_hole_radius = perforated_hole_diameter / 2;
perforated_x_pitch = perforated_hole_diameter + perforated_wall_width;
perforated_y_pitch = sqrt(3) * perforated_x_pitch / 2;
perforated_fill_radius = inner_radius - bottom_pattern_ring_width - perforated_hole_radius;
perforated_cols = max(0, ceil(perforated_fill_radius / perforated_x_pitch) + 1);
perforated_rows = max(0, ceil(perforated_fill_radius / perforated_y_pitch) + 1);
multiboard_layer_thickness = 0.2;
multiboard_height = 6.4;
multiboard_default_fn = 32;
multiboard_cell_size = 25;
multiboard_side_l = multiboard_cell_size / (1 + 2 * cos(45));
multiboard_size_l_offset = (multiboard_cell_size - multiboard_side_l) / 2;
multiboard_multihole_thick_height = 2.4;
multiboard_multihole_thick_size = 21.4;
multiboard_multihole_thin_size = 23.4;
multiboard_multihole_thick_side_l = multiboard_multihole_thick_size / (1 + 2 * cos(45));
multiboard_multihole_thick_bound_circle_d = multiboard_multihole_thick_side_l / sin(22.5);
multiboard_multihole_thin_side_l = multiboard_multihole_thin_size / (1 + 2 * cos(45));
multiboard_multihole_thin_bound_circle_d = multiboard_multihole_thin_side_l / sin(22.5);
multiboard_multihole_base_fn = 8;
multiboard_multihole_thread_d1 = 22.6;
multiboard_multihole_thread_d2 = multiboard_multihole_thick_size;
multiboard_multihole_thread_h1 = 0.5;
multiboard_multihole_thread_h2 = 1.583;
multiboard_multihole_thread_pitch = 2.5;
multiboard_peg_hole_thick_height = 2.9;
multiboard_peg_hole_thick_size = 6;
multiboard_peg_hole_thin_size = 7.5;
multiboard_peg_hole_thread_pitch = 3;
multiboard_peg_hole_thread_d1 = 7;
multiboard_peg_hole_thread_d2 = multiboard_peg_hole_thick_size;
multiboard_peg_hole_thread_h1 = 0.77;
multiboard_peg_hole_thread_h2 = multiboard_peg_hole_thread_pitch - 0.5;
multiboard_layer_separation = abs(-multiboard_height % multiboard_layer_thickness) + multiboard_layer_thickness;
multiboard_stack_height = multiboard_height + multiboard_layer_separation;
multiboard_hole_max_radius = max(multiboard_multihole_thin_bound_circle_d / 2, multiboard_peg_hole_thin_size / 2);
multiboard_fill_radius = inner_radius - bottom_pattern_ring_width;
multiboard_grid_extent = multiboard_fill_radius + multiboard_cell_size + multiboard_size_l_offset;
multiboard_cols = max(0, ceil(multiboard_grid_extent / multiboard_cell_size) + 1);
multiboard_rows = max(0, ceil(multiboard_grid_extent / multiboard_cell_size) + 1);
peg_like_mount_d = (mounting_system == "screws") ? screw_width : peg_d_base;
rail_back_width = 17;  // widest rail cavity width at the back wall
rail_side_clearance = 2; // minimum clearance between rail cavity and cube side wall
cube_width     = max(diameter / 2, (mounting_system == "rails_lite_multibin") ? rail_back_width + 2 * rail_side_clearance : peg_like_mount_d + 2);  // half the diameter, minimum mount width + side clearances
cube_depth     = max(diameter / 10, wall_thickness * 2); // tenth of the diameter, minimum 10 mm
peg_cols       = floor(cube_width / (peg_spacing + 2 * peg_like_mount_d + 2)) + 1; // number of vertical peg columns
rail_cols      = floor((cube_width - rail_back_width - 2 * rail_side_clearance) / peg_spacing) + 1; // number of rail columns with side clearance at the back wall
push_fit_diameter = 13.5;
multiboard_fitting_spacing_limited = !maximize_multiboard_fittings && peg_spacing == 25;
push_fit_base_cols = max(0, floor((cube_width - push_fit_diameter) / peg_spacing) + 1);
push_fit_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - push_fit_diameter) / peg_spacing) + 1);
push_fit_spacing_x = (multiboard_fitting_spacing_limited && mounting_system == "push_fit_multiboard" && push_fit_base_cols >= 3) ? 50 : peg_spacing;
push_fit_spacing_z = (multiboard_fitting_spacing_limited && mounting_system == "push_fit_multiboard" && push_fit_base_rows >= 3) ? 50 : peg_spacing;
push_fit_cols = max(0, floor((cube_width - push_fit_diameter) / push_fit_spacing_x) + 1);
push_fit_rows = max(0, floor(((cube_height - bottom_thickness_safe) - push_fit_diameter) / push_fit_spacing_z) + 1);
push_fit_row_start_z = bottom_thickness_safe + push_fit_diameter / 2 + max(0, (cube_height - bottom_thickness_safe - push_fit_diameter - (push_fit_rows - 1) * push_fit_spacing_z) / 2);
bolt_lock_span_x = 8.3;
bolt_lock_span_y = 15.5;
bolt_lock_span_z = 15.5;
bolt_lock_center_x = bolt_lock_span_x / 2;
bolt_lock_center_y = 0;
bolt_lock_center_z = 0;
bolt_lock_diameter = max(bolt_lock_span_x, bolt_lock_span_y);
bolt_lock_base_cols = max(0, floor((cube_width - bolt_lock_diameter) / peg_spacing) + 1);
bolt_lock_base_rows = max(0, floor(((cube_height - bottom_thickness_safe) - bolt_lock_span_z) / peg_spacing) + 1);
bolt_lock_spacing_x = (multiboard_fitting_spacing_limited && mounting_system == "bolt_lock_multiboard" && bolt_lock_base_cols >= 3) ? 50 : peg_spacing;
bolt_lock_spacing_z = (multiboard_fitting_spacing_limited && mounting_system == "bolt_lock_multiboard" && bolt_lock_base_rows >= 3) ? 50 : peg_spacing;
bolt_lock_cols = max(0, floor((cube_width - bolt_lock_diameter) / bolt_lock_spacing_x) + 1);
bolt_lock_rows = max(0, floor(((cube_height - bottom_thickness_safe) - bolt_lock_span_z) / bolt_lock_spacing_z) + 1);
bolt_lock_row_start_z = bottom_thickness_safe + bolt_lock_span_z / 2 + max(0, (cube_height - bottom_thickness_safe - bolt_lock_span_z - (bolt_lock_rows - 1) * bolt_lock_spacing_z) / 2);
screw_hole_width = screw_width + 0.2;
screw_head_hole_width = screw_head_width + 0.2;
screw_head_opening_relief = 20.6;
screw_row_offset = 2;
screw_top_row_z = cube_height - screw_row_offset - screw_head_hole_width / 2;
screw_bottom_row_z = screw_top_row_z - peg_spacing;
screw_two_rows_fit = (cube_height - bottom_thickness_safe) >= (screw_head_hole_width + peg_spacing + 2 * screw_row_offset);
screw_row_count = screw_two_rows_fit ? 2 : 1;

// X offset so the cube's two front corners lie exactly on the inner wall
cube_x = sqrt(inner_radius * inner_radius - (cube_width / 2) * (cube_width / 2));
screw_head_slot_depth = 2;

module front_notch_negative() {
    corner_radius = min(wall_thickness, notch_width / 4, (height - bottom_thickness_safe) / 2);

    difference() {
        union() {
            translate([-outer_radius - 0.01, -notch_width / 2, bottom_thickness_safe])
                cube([outer_radius + 0.02, notch_width, height - bottom_thickness_safe + 0.02]);

            translate([-outer_radius - 0.01, -notch_width / 2 - corner_radius, height - corner_radius + 0.01])
                cube([outer_radius + 0.02, corner_radius, corner_radius]);

            translate([-outer_radius - 0.01, notch_width / 2, height - corner_radius + 0.01])
                cube([outer_radius + 0.02, corner_radius, corner_radius]);
        }

        for (y_pos = [-notch_width / 2 - corner_radius, notch_width / 2 + corner_radius])
            translate([-outer_radius - 0.01, y_pos, height - corner_radius + 0.01])
                rotate([0, 90, 0])
                    cylinder(h = outer_radius + 0.02, r = corner_radius, $fn = 48);
    }
}

module extended_notch_bottom_negative() {
    slot_radius = notch_width / 2;
    slot_end_x = -outer_radius + extended_notch_depth_safe;
    slot_center_x = slot_end_x - slot_radius;

    translate([-outer_radius - 0.01, -notch_width / 2, -0.01])
        cube([extended_notch_depth_safe - slot_radius + 0.01, notch_width, bottom_thickness_safe + 0.02]);

    translate([slot_center_x, 0, -0.01])
        cylinder(h = bottom_thickness_safe + 0.02, r = slot_radius, $fn = 64);
}

module extended_notch_bottom_keepout_negative() {
    keepout_radius = notch_width / 2 + bottom_pattern_ring_width;
    slot_end_x = -outer_radius + extended_notch_depth_safe;
    slot_center_x = slot_end_x - notch_width / 2;

    translate([-outer_radius - 0.01, -keepout_radius, -0.01])
        cube([slot_center_x + outer_radius + 0.01, 2 * keepout_radius, bottom_thickness_safe + 0.02]);

    translate([slot_center_x, 0, -0.01])
        cylinder(h = bottom_thickness_safe + 0.02, r = keepout_radius, $fn = 64);
}

module screw_hole_negative(z_pos) {
    translate([cube_x - 0.01, 0, z_pos])
        rotate([0, 90, 0])
            cylinder(h = outer_radius - cube_x + cube_depth + 0.02, d = screw_hole_width, $fn = 48);
}

module screw_head_negative(y_pos, z_pos) {
    inner_wall_x = sqrt(inner_radius * inner_radius - y_pos * y_pos);

    translate([inner_wall_x - 0.01, 0, z_pos])
        rotate([0, 90, 0])
            translate([0, 0, -screw_head_opening_relief])
                cylinder(h = screw_head_opening_relief + screw_head_slot_depth + 0.02, d = screw_head_hole_width, $fn = 48);
}

module honeycomb_bottom_negative() {
    if (honeycomb_fill_radius > 0)
        difference() {
            translate([0, 0, -0.01])
                linear_extrude(height = bottom_thickness_safe + 0.02, convexity = 10)
                    intersection() {
                        circle(r = honeycomb_fill_radius + honeycomb_hole_radius, $fn = 128);

                        union() {
                            for (col = [-honeycomb_cols:honeycomb_cols])
                                for (row = [-honeycomb_rows:honeycomb_rows])
                                    let(
                                        x_pos = col * honeycomb_x_pitch,
                                        y_pos = row * honeycomb_y_pitch + (abs(col) % 2) * honeycomb_y_pitch / 2
                                    )
                                        translate([x_pos, y_pos])
                                            circle(r = honeycomb_hole_radius, $fn = 6);
                        }
                    }

            if (notch_enabled && extend_notch)
                extended_notch_bottom_keepout_negative();
        }
}

module perforated_bottom_negative() {
    if (perforated_fill_radius > 0)
        translate([0, 0, -0.01])
            linear_extrude(height = bottom_thickness_safe + 0.02, convexity = 10)
                union() {
                    keepout_radius = notch_width / 2 + bottom_pattern_ring_width + perforated_hole_radius;
                    slot_end_x = -outer_radius + extended_notch_depth_safe;
                    slot_center_x = slot_end_x - notch_width / 2;
                    keepout_rect_end_x = slot_center_x;

                    for (col = [-perforated_cols:perforated_cols])
                        for (row = [-perforated_rows:perforated_rows])
                            let(
                                x_pos = col * perforated_x_pitch,
                                y_pos = row * perforated_y_pitch + (abs(col) % 2) * perforated_y_pitch / 2,
                                inside_outer_limit = x_pos * x_pos + y_pos * y_pos <= perforated_fill_radius * perforated_fill_radius,
                                inside_keepout_rect = notch_enabled && extend_notch && x_pos <= keepout_rect_end_x && abs(y_pos) <= keepout_radius,
                                inside_keepout_cap = notch_enabled && extend_notch && (x_pos - slot_center_x) * (x_pos - slot_center_x) + y_pos * y_pos <= keepout_radius * keepout_radius
                            )
                                if (inside_outer_limit && !(inside_keepout_rect || inside_keepout_cap))
                                    translate([x_pos, y_pos])
                                        circle(r = perforated_hole_radius, $fn = 48);
                }
}

function multiboard_limit_point_number(point, profile_points_count) =
    point >= profile_points_count ? point - profile_points_count : point;

function multiboard_spiral_segment_points(profile_points, angle_offset, z_offset) =
    [for (p = profile_points)
        [
            p[0] * cos(angle_offset),
            p[0] * sin(angle_offset),
            p[1] + z_offset
        ]
    ];

function multiboard_spiral_points(profile_points, spiral_len, spiral_loop_pitch) =
    [for (i = [0:round($fn * spiral_len / spiral_loop_pitch)])
        each multiboard_spiral_segment_points(
            profile_points,
            i * 360.0 / $fn,
            i * spiral_loop_pitch / $fn)
    ];

function multiboard_spiral_segment_paths(profile_points_count, segment_number) =
    [each [for (point = [0:profile_points_count - 1])
        [
            segment_number * profile_points_count + multiboard_limit_point_number(point + 1, profile_points_count),
            segment_number * profile_points_count + multiboard_limit_point_number(point + 1, profile_points_count) + profile_points_count,
            segment_number * profile_points_count + multiboard_limit_point_number(point, profile_points_count) + profile_points_count,
            segment_number * profile_points_count + multiboard_limit_point_number(point, profile_points_count)
        ]
    ]];

function multiboard_spiral_paths(profile_points_count, spiral_len, spiral_loop_pitch) =
    [for (i = [0:round($fn * spiral_len / spiral_loop_pitch) - 1])
        each multiboard_spiral_segment_paths(profile_points_count, i)
    ];

module multiboard_trapz_thread(d1, d2, h1, h2, thread_len, pitch) {
    thread_profile = [
        [d1 / 2, -h1 / 2],
        [d1 / 2, h1 / 2],
        [d2 / 2, h2 / 2],
        [d2 / 2, -h2 / 2]
    ];
    points = multiboard_spiral_points(thread_profile, thread_len, pitch);
    faces = [
        [each [3:-1:0]],
        each multiboard_spiral_paths(4, thread_len, pitch),
        [each [len(points) - 4:len(points) - 1]]
    ];

    polyhedron(points = points, faces = faces);
}

module multiboard_tapered_hole_base(outer_offset, inner_offset, thick_height) {
    rotate_extrude()
        polygon([
            [0, -multiboard_layer_separation],
            [outer_offset, -multiboard_layer_separation],
            [outer_offset, 0],
            [inner_offset, (multiboard_height - thick_height) / 2],
            [inner_offset, (multiboard_height + thick_height) / 2],
            [outer_offset, multiboard_height],
            [outer_offset, multiboard_stack_height],
            [0, multiboard_stack_height]
        ]);
}

module multiboard_multihole_base() {
    $fn = multiboard_multihole_base_fn;
    rotate(22.5, [0, 0, 1])
        multiboard_tapered_hole_base(
            multiboard_multihole_thin_bound_circle_d / 2,
            multiboard_multihole_thick_bound_circle_d / 2,
            multiboard_multihole_thick_height);
}

module multiboard_multihole_threads() {
    translate([0, 0, -multiboard_multihole_thread_h2 / 2])
        multiboard_trapz_thread(
            multiboard_multihole_thread_d1,
            multiboard_multihole_thread_d2,
            multiboard_multihole_thread_h1,
            multiboard_multihole_thread_h2,
            thread_len = multiboard_height + multiboard_multihole_thread_h2,
            pitch = multiboard_multihole_thread_pitch);
}

module multiboard_multihole() {
    $fn = multiboard_default_fn;
    multiboard_multihole_base();
    if (!$preview)
        rotate(-170, [0, 0, 1])
            multiboard_multihole_threads();
}

module multiboard_peg_hole_base() {
    multiboard_tapered_hole_base(
        multiboard_peg_hole_thin_size / 2,
        multiboard_peg_hole_thick_size / 2,
        multiboard_peg_hole_thick_height);
}

module multiboard_peg_hole_threads() {
    intersection() {
        translate([0, 0, multiboard_stack_height / 2])
            cube([multiboard_cell_size, multiboard_cell_size, multiboard_stack_height], center = true);

        translate([0, 0, -multiboard_peg_hole_thread_h2 / 2])
            multiboard_trapz_thread(
                multiboard_peg_hole_thread_d1,
                multiboard_peg_hole_thread_d2,
                multiboard_peg_hole_thread_h1,
                multiboard_peg_hole_thread_h2,
                thread_len = multiboard_height + multiboard_peg_hole_thread_h2,
                pitch = multiboard_peg_hole_thread_pitch);
    }
}

module multiboard_peg_hole() {
    $fn = multiboard_default_fn;
    rotate(-129, [0, 0, 1]) {
        multiboard_peg_hole_base();
        if (!$preview)
            multiboard_peg_hole_threads();
    }
}

module multiboard_cell_base_positive(with_peg_hole) {
    $fn = multiboard_default_fn;
    base_points = [
        [multiboard_cell_size - multiboard_size_l_offset, multiboard_cell_size],
        [multiboard_size_l_offset, multiboard_cell_size],
        [0, multiboard_cell_size - multiboard_size_l_offset],
        [0, multiboard_size_l_offset],
        [multiboard_size_l_offset, 0],
        [multiboard_cell_size - multiboard_size_l_offset, 0],
        [multiboard_cell_size, multiboard_size_l_offset],
        [multiboard_cell_size, multiboard_cell_size - multiboard_size_l_offset]
    ];
    points = with_peg_hole
        ? [
            each base_points,
            [multiboard_cell_size + multiboard_size_l_offset, multiboard_cell_size],
            [multiboard_cell_size, multiboard_cell_size + multiboard_size_l_offset]
        ]
        : base_points;

    linear_extrude(height = bottom_thickness_safe + 0.02)
        polygon(points);
}

module multiboard_bottom_positive() {
    if (multiboard_fill_radius > 0)
        intersection() {
            translate([0, 0, -0.01])
                cylinder(h = bottom_thickness_safe + 0.02, r = multiboard_fill_radius, $fn = 128);

            union() {
                for (col = [-multiboard_cols:multiboard_cols])
                    for (row = [-multiboard_rows:multiboard_rows])
                        translate([col * multiboard_cell_size - multiboard_cell_size / 2, row * multiboard_cell_size - multiboard_cell_size / 2, -0.01])
                            multiboard_cell_base_positive(true);
            }
        }
}

module multiboard_bottom_open_negative() {
    if (multiboard_fill_radius > 0)
        difference() {
            difference() {
                translate([0, 0, -0.01])
                    cylinder(h = bottom_thickness_safe + 0.02, r = multiboard_fill_radius, $fn = 128);

                multiboard_bottom_positive();
            }

            if (notch_enabled && extend_notch)
                extended_notch_bottom_keepout_negative();
        }
}

module multiboard_bottom_holes_negative() {
    if (multiboard_fill_radius > 0)
        difference() {
            intersection() {
                translate([0, 0, -0.01])
                    cylinder(h = bottom_thickness_safe + 0.02, r = multiboard_fill_radius, $fn = 128);

                union() {
                    for (col = [-multiboard_cols:multiboard_cols])
                        for (row = [-multiboard_rows:multiboard_rows])
                            translate([col * multiboard_cell_size, row * multiboard_cell_size, -0.01])
                                multiboard_multihole();

                    for (col = [-multiboard_cols:multiboard_cols])
                        for (row = [-multiboard_rows:multiboard_rows])
                            translate([(col + 0.5) * multiboard_cell_size, (row + 0.5) * multiboard_cell_size, -0.01])
                                multiboard_peg_hole();
                }
            }

            if (notch_enabled && extend_notch)
                extended_notch_bottom_keepout_negative();
        }
}

// --- Lite Multibin rail cut modules ---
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

// --- Multiboard peg module (from mb-pegs.scad-v2.scad) ---
// Bounding box: X [1.022, 11.705], Y [0.775, 6.575], Z [0.000, 34.950]
module multiboard_object1(scale) {polyhedron(
 points=[[7.911507606506348,4.374627590179443,32.69775390625],[7.911507606506348,2.9746339321136475,32.69775390625],[10.300423622131348,2.9746339321136475,34.6383056640625],
[7.911507606506348,4.374627590179443,32.69775390625],[10.300423622131348,2.9746339321136475,34.6383056640625],[10.300423622131348,4.374627590179443,34.6383056640625],
[1.9989088773727417,5.774636745452881,26.779541015625],[1.9989088773727417,6.574624538421631,28.1795654296875],[6.781380653381348,6.574609279632568,28.179443359375],
[1.9989088773727417,5.774636745452881,26.779541015625],[6.781380653381348,6.574609279632568,28.179443359375],[2.581184148788452,5.774636745452881,26.779541015625],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.9989088773727417,5.774636745452881,30.9794921875],[6.781380653381348,5.774636745452881,30.9794921875],
[1.9989088773727417,6.574624538421631,29.5794677734375],[6.781380653381348,5.774636745452881,30.9794921875],[6.781380653381348,6.574624538421631,29.5794677734375],
[10.151253700256348,4.374627590179443,28.7171630859375],[10.153695106506348,5.774636745452881,29.5191650390625],[10.299447059631348,5.774636745452881,29.6375732421875],
[10.151253700256348,4.374627590179443,28.7171630859375],[10.299447059631348,5.774636745452881,29.6375732421875],[10.300423622131348,4.374627590179443,28.83837890625],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.9989088773727417,6.574624538421631,29.5794677734375],[6.781380653381348,6.574624538421631,29.5794677734375],
[1.9989088773727417,6.574624538421631,28.1795654296875],[6.781380653381348,6.574624538421631,29.5794677734375],[6.781380653381348,6.574609279632568,28.179443359375],
[1.9989088773727417,1.57462477684021,30.9794921875],[1.9989088773727417,0.77463698387146,29.5794677734375],[6.781380653381348,0.77463698387146,29.5794677734375],
[1.9989088773727417,1.57462477684021,30.9794921875],[6.781380653381348,0.77463698387146,29.5794677734375],[6.781380653381348,1.57462477684021,30.9794921875],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.9989088773727417,0.77463698387146,28.1795654296875],[6.781380653381348,0.7746522426605225,28.179443359375],
[1.9989088773727417,0.77463698387146,29.5794677734375],[6.781380653381348,0.7746522426605225,28.179443359375],[6.781380653381348,0.77463698387146,29.5794677734375],
[10.151253700256348,2.9746339321136475,28.7171630859375],[10.151253700256348,4.374627590179443,28.7171630859375],[10.300423622131348,4.374627590179443,28.83837890625],
[10.151253700256348,2.9746339321136475,28.7171630859375],[10.300423622131348,4.374627590179443,28.83837890625],[10.300423622131348,2.9746339321136475,28.83837890625],
[11.705208778381348,0.77463698387146,32.1795654296875],[6.781380653381348,0.7746522426605225,28.179443359375],[10.153695106506348,1.57462477684021,29.5191650390625],
[10.153695106506348,1.57462477684021,29.5191650390625],[10.299447059631348,1.57462477684021,29.6375732421875],[10.468880653381348,1.568795919418335,29.785400390625],
[10.468880653381348,1.568795919418335,29.785400390625],[10.635872840881348,1.5513856410980225,29.9515380859375],[10.797982215881348,1.5226380825042725,30.1334228515625],
[10.797982215881348,1.5226380825042725,30.1334228515625],[10.952767372131348,1.4829957485198975,30.32861328125],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.231575965881348,1.3734376430511475,30.7469482421875],[11.351693153381348,1.305124044418335,30.9639892578125],
[11.351693153381348,1.305124044418335,30.9639892578125],[11.456185340881348,1.2290894985198975,31.18212890625],[11.544075965881348,1.1464173793792725,31.3980712890625],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.613656044006348,1.0583131313323975,31.60888671875],[11.664193153381348,0.9660890102386475,31.811279296875],
[11.664193153381348,0.9660890102386475,31.811279296875],[11.694954872131348,0.8710572719573975,32.00244140625],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,0.77463698387146,32.1795654296875],[10.153695106506348,1.57462477684021,29.5191650390625],[10.468880653381348,1.568795919418335,29.785400390625],
[10.468880653381348,1.568795919418335,29.785400390625],[10.797982215881348,1.5226380825042725,30.1334228515625],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.351693153381348,1.305124044418335,30.9639892578125],[11.544075965881348,1.1464173793792725,31.3980712890625],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.664193153381348,0.9660890102386475,31.811279296875],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,0.77463698387146,32.1795654296875],[10.468880653381348,1.568795919418335,29.785400390625],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.544075965881348,1.1464173793792725,31.3980712890625],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,4.374627590179443,31.8887939453125],[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,2.9746339321136475,32.1795654296875],
[11.705208778381348,4.374627590179443,31.8887939453125],[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,2.9746339321136475,31.8887939453125],
[10.300423622131348,2.9746339321136475,34.6383056640625],[7.911507606506348,2.9746339321136475,32.69775390625],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.781380653381348,1.7102296352386475,31.0570068359375],[6.781380653381348,1.57462477684021,30.9794921875],[10.299447059631348,1.57462477684021,33.8375244140625],
[6.781380653381348,1.7102296352386475,31.0570068359375],[10.299447059631348,1.57462477684021,33.8375244140625],[10.300423622131348,2.9746339321136475,34.6383056640625],
[1.9989088773727417,1.57462477684021,26.779541015625],[1.9989088773727417,2.9746339321136475,25.9794921875],[2.581184148788452,2.9746339321136475,25.9794921875],
[1.9989088773727417,1.57462477684021,26.779541015625],[2.581184148788452,2.9746339321136475,25.9794921875],[2.581184148788452,1.57462477684021,26.779541015625],
[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,2.9746339321136475,33.5794677734375],[11.705208778381348,0.77463698387146,33.5794677734375],
[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,0.77463698387146,33.5794677734375],[11.705208778381348,0.77463698387146,32.1795654296875],
[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,6.574624538421631,33.5794677734375],[11.705208778381348,4.374627590179443,33.5794677734375],
[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,4.374627590179443,32.1795654296875],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.0219019651412964,6.574620723724365,28.642780303955078],[1.0219019651412964,6.574620723724365,29.084060668945312],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.9989088773727417,6.574624538421631,28.1795654296875],[1.0219019651412964,6.574620723724365,29.11625099182129],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.11625099182129],
[1.9989088773727417,1.57462477684021,5.979491233825684],[1.9989088773727417,0.77463698387146,4.579466819763184],[2.138068914413452,0.77463698387146,4.579466819763184],
[1.9989088773727417,1.57462477684021,5.979491233825684],[2.138068914413452,0.77463698387146,4.579466819763184],[2.138068914413452,1.57462477684021,5.979491233825684],
[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,2.9746339321136475,33.5794677734375],
[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,2.9746339321136475,33.5794677734375],[11.705208778381348,2.9746339321136475,32.1795654296875],
[11.705208778381348,2.9746339321136475,33.5794677734375],[11.705208778381348,2.9746339321136475,33.8702392578125],[11.705208778381348,0.77463698387146,33.5794677734375],
[7.498909950256348,2.9746339321136475,0.2294912338256836],[7.498909950256348,4.374627590179443,0.2294912338256836],[9.499154090881348,4.374627590179443,1.32958984375],
[7.498909950256348,2.9746339321136475,0.2294912338256836],[9.499154090881348,4.374627590179443,1.32958984375],[9.498909950256348,2.9746339321136475,1.32958984375],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.9989088773727417,5.774636745452881,5.979491233825684],[2.138068914413452,5.774636745452881,5.979491233825684],
[1.9989088773727417,6.574624538421631,4.579466819763184],[2.138068914413452,5.774636745452881,5.979491233825684],[2.138068914413452,6.574624538421631,4.579466819763184],
[7.498909950256348,0.77463698387146,3.8294668197631836],[3.841193914413452,0.77463698387146,4.345580101013184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.998908758163452,0.77463698387146,3.7186269760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],[5.248909950256348,0.77463698387146,2.8045644760131836],
[2.998908758163452,0.77463698387146,3.7186269760131836],[5.248909950256348,0.77463698387146,2.8045644760131836],[7.498909950256348,0.77463698387146,3.8294668197631836],
[2.138068914413452,0.77463698387146,4.579466819763184],[1.9989088773727417,0.77463698387146,4.579466819763184],[1.9989088773727417,0.77463698387146,3.1795644760131836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],[2.998908758163452,0.77463698387146,3.7186269760131836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[2.998908758163452,0.77463698387146,3.7186269760131836],[2.138068914413452,0.77463698387146,4.579466819763184],
[7.498909950256348,4.374627590179443,0.2294912338256836],[7.498909950256348,5.774636745452881,1.029541015625],[9.499154090881348,4.374627590179443,1.32958984375],
[7.498909950256348,6.574624538421631,3.8294668197631836],[7.498909950256348,5.774636745452881,5.229491233825684],[9.498909950256348,4.374627590179443,4.929564476013184],
[7.498909950256348,1.57462477684021,1.029541015625],[9.498909950256348,2.9746339321136475,1.32958984375],[7.498909950256348,0.77463698387146,2.0670156478881836],
[1.9989088773727417,0.77463698387146,4.579466819763184],[1.0219019651412964,0.7746407985687256,4.116250991821289],[1.0219019651412964,0.7746407985687256,3.6749706268310547],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.9989088773727417,0.77463698387146,4.579466819763184],[1.0219019651412964,0.7746407985687256,3.642780303955078],
[1.9989088773727417,0.77463698387146,4.579466819763184],[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.642780303955078],
[1.9989088773727417,2.9746339321136475,25.9794921875],[1.9989088773727417,4.374627590179443,25.9794921875],[2.581184148788452,4.374627590179443,25.9794921875],
[1.9989088773727417,2.9746339321136475,25.9794921875],[2.581184148788452,4.374627590179443,25.9794921875],[2.581184148788452,2.9746339321136475,25.9794921875],
[1.9989088773727417,4.374627590179443,25.9794921875],[1.9989088773727417,5.774636745452881,26.779541015625],[2.581184148788452,5.774636745452881,26.779541015625],
[1.9989088773727417,4.374627590179443,25.9794921875],[2.581184148788452,5.774636745452881,26.779541015625],[2.581184148788452,4.374627590179443,25.9794921875],
[1.9989088773727417,4.374627590179443,6.779540061950684],[1.9989088773727417,2.9746339321136475,6.779540061950684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[1.9989088773727417,4.374627590179443,6.779540061950684],[2.138068914413452,2.9746339321136475,6.779540061950684],[2.138068914413452,4.374627590179443,6.779540061950684],
[1.9989088773727417,5.774636745452881,5.979491233825684],[1.9989088773727417,4.374627590179443,6.779540061950684],[2.138068914413452,4.374627590179443,6.779540061950684],
[1.9989088773727417,5.774636745452881,5.979491233825684],[2.138068914413452,4.374627590179443,6.779540061950684],[2.138068914413452,5.774636745452881,5.979491233825684],
[10.299447059631348,5.774636745452881,33.8375244140625],[6.781380653381348,5.774636745452881,30.9794921875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.781380653381348,5.639031887054443,31.0570068359375],[7.911507606506348,4.374627590179443,32.69775390625],[10.300423622131348,4.374627590179443,34.6383056640625],
[6.781380653381348,5.639031887054443,31.0570068359375],[10.300423622131348,4.374627590179443,34.6383056640625],[10.299447059631348,5.774636745452881,33.8375244140625],
[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,4.374627590179443,32.1795654296875],[11.705208778381348,4.374627590179443,31.8887939453125],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.0219019651412964,0.7746407985687256,29.11625099182129],[1.0219019651412964,0.7746407985687256,28.674970626831055],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.9989088773727417,0.77463698387146,29.5794677734375],[1.0219019651412964,0.7746407985687256,28.642780303955078],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.0219019651412964,0.7746407985687256,28.674970626831055],[1.0219019651412964,0.7746407985687256,28.642780303955078],
[6.781380653381348,5.774636745452881,30.9794921875],[1.9989088773727417,5.774636745452881,30.9794921875],[1.9989088773727417,4.374627590179443,31.779541015625],
[1.9989088773727417,4.374627590179443,31.779541015625],[5.325081825256348,4.374627590179443,31.779541015625],[6.781380653381348,5.639031887054443,31.0570068359375],
[1.9989088773727417,4.374627590179443,31.779541015625],[6.781380653381348,5.639031887054443,31.0570068359375],[6.781380653381348,5.774636745452881,30.9794921875],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.9989088773727417,1.57462477684021,26.779541015625],[2.581184148788452,1.57462477684021,26.779541015625],
[1.9989088773727417,0.77463698387146,28.1795654296875],[2.581184148788452,1.57462477684021,26.779541015625],[6.781380653381348,0.7746522426605225,28.179443359375],
[6.781380653381348,6.574609279632568,28.179443359375],[6.781380653381348,6.574624538421631,29.5794677734375],[11.705208778381348,6.574624538421631,33.5794677734375],
[6.781380653381348,6.574609279632568,28.179443359375],[11.705208778381348,6.574624538421631,33.5794677734375],[11.705208778381348,6.574624538421631,32.1795654296875],
[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.0219019651412964,6.574620723724365,3.642780303955078],[1.0219019651412964,6.574620723724365,4.0840606689453125],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.0219019651412964,6.574620723724365,4.116250991821289],
[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.0219019651412964,6.574620723724365,4.0840606689453125],[1.0219019651412964,6.574620723724365,4.116250991821289],
[1.9989088773727417,6.574624538421631,28.1795654296875],[1.8783034086227417,6.574624538421631,28.170166015625],[1.0219019651412964,6.574620723724365,28.642780303955078],
[1.8783034086227417,6.574624538421631,28.170166015625],[1.0219019651412964,6.574620723724365,28.641040802001953],[1.0219019651412964,6.574620723724365,28.642780303955078],
[1.8783034086227417,6.574624538421631,28.170166015625],[1.7596510648727417,6.574624538421631,28.142333984375],[1.0219019651412964,6.574620723724365,28.641040802001953],
[1.7596510648727417,6.574624538421631,28.142333984375],[1.0219019651412964,6.574620723724365,28.638229370117188],[1.0219019651412964,6.574620723724365,28.641040802001953],
[1.7596510648727417,6.574624538421631,28.142333984375],[1.6444166898727417,6.574624538421631,28.096435546875],[1.0219019651412964,6.574620723724365,28.638229370117188],
[1.6444166898727417,6.574624538421631,28.096435546875],[1.0219019651412964,6.574620723724365,28.633840560913086],[1.0219019651412964,6.574620723724365,28.638229370117188],
[1.6444166898727417,6.574624538421631,28.096435546875],[1.5340651273727417,6.574624538421631,28.032958984375],[1.0219019651412964,6.574620723724365,28.633840560913086],
[1.5340651273727417,6.574624538421631,28.032958984375],[1.0219019651412964,6.574620723724365,28.62702178955078],[1.0219019651412964,6.574620723724365,28.633840560913086],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.574620723724365,27.164161682128906],[1.0219019651412964,6.574620723724365,27.508390426635742],
[1.0638502836227417,6.574624538421631,27.35400390625],[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.574620723724365,28.193531036376953],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.574620723724365,27.508390426635742],[1.0219019651412964,6.574620723724365,28.193531036376953],
[1.5340651273727417,6.574624538421631,28.032958984375],[1.4307936429977417,6.574624538421631,27.953125],[1.0219019651412964,6.574620723724365,28.62702178955078],
[1.4307936429977417,6.574624538421631,27.953125],[1.0219019651412964,6.574620723724365,28.616390228271484],[1.0219019651412964,6.574620723724365,28.62702178955078],
[1.4307936429977417,6.574624538421631,27.953125],[1.3358229398727417,6.574624538421631,27.8577880859375],[1.0219019651412964,6.574620723724365,28.616390228271484],
[1.3358229398727417,6.574624538421631,27.8577880859375],[1.0219019651412964,6.574620723724365,28.5993709564209],[1.0219019651412964,6.574620723724365,28.616390228271484],
[1.1134108304977417,6.574624538421631,27.494873046875],[1.0638502836227417,6.574624538421631,27.35400390625],[1.0219019651412964,6.574620723724365,28.420989990234375],
[1.0638502836227417,6.574624538421631,27.35400390625],[1.0219019651412964,6.574620723724365,28.193531036376953],[1.0219019651412964,6.574620723724365,28.420989990234375],
[1.1759108304977417,6.574624538421631,27.626953125],[1.1134108304977417,6.574624538421631,27.494873046875],[1.0219019651412964,6.574620723724365,28.520309448242188],
[1.1134108304977417,6.574624538421631,27.494873046875],[1.0219019651412964,6.574620723724365,28.420989990234375],[1.0219019651412964,6.574620723724365,28.520309448242188],
[1.3358229398727417,6.574624538421631,27.8577880859375],[1.2503737211227417,6.574624538421631,27.7486572265625],[1.0219019651412964,6.574620723724365,28.5993709564209],
[1.2503737211227417,6.574624538421631,27.7486572265625],[1.0219019651412964,6.574620723724365,28.57093048095703],[1.0219019651412964,6.574620723724365,28.5993709564209],
[1.2503737211227417,6.574624538421631,27.7486572265625],[1.1759108304977417,6.574624538421631,27.626953125],[1.0219019651412964,6.574620723724365,28.57093048095703],
[1.1759108304977417,6.574624538421631,27.626953125],[1.0219019651412964,6.574620723724365,28.520309448242188],[1.0219019651412964,6.574620723724365,28.57093048095703],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0219019651412964,6.574620723724365,30.54676055908203],[1.0219019651412964,6.574620723724365,30.594871520996094],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.0219019651412964,6.574620723724365,29.11625099182129],[1.0219019651412964,6.574620723724365,29.579471588134766],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.9989088773727417,6.574624538421631,29.5794677734375],[1.0219019651412964,6.574620723724365,29.584579467773438],
[1.9989088773727417,6.574624538421631,29.5794677734375],[1.0219019651412964,6.574620723724365,29.579471588134766],[1.0219019651412964,6.574620723724365,29.584579467773438],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0638502836227417,6.574624538421631,30.405029296875],[1.0219019651412964,6.574620723724365,30.54676055908203],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.0219019651412964,6.574620723724365,30.37251091003418],[1.0219019651412964,6.574620723724365,30.54676055908203],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.1134108304977417,6.574624538421631,30.26416015625],[1.0219019651412964,6.574620723724365,30.37251091003418],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.0219019651412964,6.574620723724365,30.20794105529785],[1.0219019651412964,6.574620723724365,30.37251091003418],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.8783034086227417,6.574624538421631,29.5888671875],[1.0219019651412964,6.574620723724365,29.60110092163086],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.0219019651412964,6.574620723724365,29.584579467773438],[1.0219019651412964,6.574620723724365,29.60110092163086],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.7596510648727417,6.574624538421631,29.61669921875],[1.0219019651412964,6.574620723724365,29.63115119934082],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.0219019651412964,6.574620723724365,29.60110092163086],[1.0219019651412964,6.574620723724365,29.63115119934082],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.1759108304977417,6.574624538421631,30.132080078125],[1.0219019651412964,6.574620723724365,30.20794105529785],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.0219019651412964,6.574620723724365,30.059770584106445],[1.0219019651412964,6.574620723724365,30.20794105529785],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.2503737211227417,6.574624538421631,30.0103759765625],[1.0219019651412964,6.574620723724365,30.059770584106445],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.0219019651412964,6.574620723724365,29.931711196899414],[1.0219019651412964,6.574620723724365,30.059770584106445],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.6444166898727417,6.574624538421631,29.66259765625],[1.0219019651412964,6.574620723724365,29.677160263061523],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.0219019651412964,6.574620723724365,29.63115119934082],[1.0219019651412964,6.574620723724365,29.677160263061523],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.5340651273727417,6.574624538421631,29.72607421875],[1.0219019651412964,6.574620723724365,29.741241455078125],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.0219019651412964,6.574620723724365,29.677160263061523],[1.0219019651412964,6.574620723724365,29.741241455078125],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.3358229398727417,6.574624538421631,29.9012451171875],[1.0219019651412964,6.574620723724365,29.931711196899414],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.0219019651412964,6.574620723724365,29.82569122314453],[1.0219019651412964,6.574620723724365,29.931711196899414],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.4307936429977417,6.574624538421631,29.805908203125],[1.0219019651412964,6.574620723724365,29.82569122314453],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.0219019651412964,6.574620723724365,29.741241455078125],[1.0219019651412964,6.574620723724365,29.82569122314453],
[1.9989088773727417,0.77463698387146,29.5794677734375],[1.8783034086227417,0.77463698387146,29.5888671875],[1.0219019651412964,0.7746407985687256,29.11625099182129],
[1.8783034086227417,0.77463698387146,29.5888671875],[1.0219019651412964,0.7746407985687256,29.117990493774414],[1.0219019651412964,0.7746407985687256,29.11625099182129],
[1.8783034086227417,0.77463698387146,29.5888671875],[1.7596510648727417,0.77463698387146,29.61669921875],[1.0219019651412964,0.7746407985687256,29.117990493774414],
[1.7596510648727417,0.77463698387146,29.61669921875],[1.0219019651412964,0.7746407985687256,29.120800018310547],[1.0219019651412964,0.7746407985687256,29.117990493774414],
[1.7596510648727417,0.77463698387146,29.61669921875],[1.6444166898727417,0.77463698387146,29.66259765625],[1.0219019651412964,0.7746407985687256,29.120800018310547],
[1.6444166898727417,0.77463698387146,29.66259765625],[1.0219019651412964,0.7746407985687256,29.12519073486328],[1.0219019651412964,0.7746407985687256,29.120800018310547],
[1.6444166898727417,0.77463698387146,29.66259765625],[1.5340651273727417,0.77463698387146,29.72607421875],[1.0219019651412964,0.7746407985687256,29.12519073486328],
[1.5340651273727417,0.77463698387146,29.72607421875],[1.0219019651412964,0.7746407985687256,29.13201141357422],[1.0219019651412964,0.7746407985687256,29.12519073486328],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.7746407985687256,30.594871520996094],[1.0219019651412964,0.7746407985687256,30.250640869140625],
[1.0638502836227417,0.77463698387146,30.405029296875],[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.7746407985687256,29.565500259399414],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.7746407985687256,30.250640869140625],[1.0219019651412964,0.7746407985687256,29.565500259399414],
[1.5340651273727417,0.77463698387146,29.72607421875],[1.4307936429977417,0.77463698387146,29.805908203125],[1.0219019651412964,0.7746407985687256,29.13201141357422],
[1.4307936429977417,0.77463698387146,29.805908203125],[1.0219019651412964,0.7746407985687256,29.142641067504883],[1.0219019651412964,0.7746407985687256,29.13201141357422],
[1.4307936429977417,0.77463698387146,29.805908203125],[1.3358229398727417,0.77463698387146,29.9012451171875],[1.0219019651412964,0.7746407985687256,29.142641067504883],
[1.3358229398727417,0.77463698387146,29.9012451171875],[1.0219019651412964,0.7746407985687256,29.15966033935547],[1.0219019651412964,0.7746407985687256,29.142641067504883],
[1.1134108304977417,0.77463698387146,30.26416015625],[1.0638502836227417,0.77463698387146,30.405029296875],[1.0219019651412964,0.7746407985687256,29.33803939819336],
[1.0638502836227417,0.77463698387146,30.405029296875],[1.0219019651412964,0.7746407985687256,29.565500259399414],[1.0219019651412964,0.7746407985687256,29.33803939819336],
[1.1759108304977417,0.77463698387146,30.132080078125],[1.1134108304977417,0.77463698387146,30.26416015625],[1.0219019651412964,0.7746407985687256,29.238719940185547],
[1.1134108304977417,0.77463698387146,30.26416015625],[1.0219019651412964,0.7746407985687256,29.33803939819336],[1.0219019651412964,0.7746407985687256,29.238719940185547],
[1.3358229398727417,0.77463698387146,29.9012451171875],[1.2503737211227417,0.77463698387146,30.0103759765625],[1.0219019651412964,0.7746407985687256,29.15966033935547],
[1.2503737211227417,0.77463698387146,30.0103759765625],[1.0219019651412964,0.7746407985687256,29.188100814819336],[1.0219019651412964,0.7746407985687256,29.15966033935547],
[1.2503737211227417,0.77463698387146,30.0103759765625],[1.1759108304977417,0.77463698387146,30.132080078125],[1.0219019651412964,0.7746407985687256,29.188100814819336],
[1.1759108304977417,0.77463698387146,30.132080078125],[1.0219019651412964,0.7746407985687256,29.238719940185547],[1.0219019651412964,0.7746407985687256,29.188100814819336],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0219019651412964,0.7746407985687256,27.212270736694336],[1.0219019651412964,0.7746407985687256,27.164161682128906],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.0219019651412964,0.7746407985687256,28.642780303955078],[1.0219019651412964,0.7746407985687256,28.179561614990234],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.9989088773727417,0.77463698387146,28.1795654296875],[1.0219019651412964,0.7746407985687256,28.174449920654297],
[1.9989088773727417,0.77463698387146,28.1795654296875],[1.0219019651412964,0.7746407985687256,28.179561614990234],[1.0219019651412964,0.7746407985687256,28.174449920654297],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0638502836227417,0.77463698387146,27.35400390625],[1.0219019651412964,0.7746407985687256,27.212270736694336],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.0219019651412964,0.7746407985687256,27.386520385742188],[1.0219019651412964,0.7746407985687256,27.212270736694336],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.1134108304977417,0.77463698387146,27.494873046875],[1.0219019651412964,0.7746407985687256,27.386520385742188],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.0219019651412964,0.7746407985687256,27.551090240478516],[1.0219019651412964,0.7746407985687256,27.386520385742188],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.8783034086227417,0.77463698387146,28.170166015625],[1.0219019651412964,0.7746407985687256,28.157930374145508],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.0219019651412964,0.7746407985687256,28.174449920654297],[1.0219019651412964,0.7746407985687256,28.157930374145508],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.7596510648727417,0.77463698387146,28.142333984375],[1.0219019651412964,0.7746407985687256,28.127880096435547],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.0219019651412964,0.7746407985687256,28.157930374145508],[1.0219019651412964,0.7746407985687256,28.127880096435547],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.1759108304977417,0.77463698387146,27.626953125],[1.0219019651412964,0.7746407985687256,27.551090240478516],
[1.1759108304977417,0.77463698387146,27.626953125],[1.0219019651412964,0.7746407985687256,27.699260711669922],[1.0219019651412964,0.7746407985687256,27.551090240478516],
[1.1759108304977417,0.77463698387146,27.626953125],[1.2503737211227417,0.77463698387146,27.7486572265625],[1.0219019651412964,0.7746407985687256,27.699260711669922],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.0219019651412964,0.7746407985687256,27.827320098876953],[1.0219019651412964,0.7746407985687256,27.699260711669922],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.6444166898727417,0.77463698387146,28.096435546875],[1.0219019651412964,0.7746407985687256,28.081871032714844],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.0219019651412964,0.7746407985687256,28.127880096435547],[1.0219019651412964,0.7746407985687256,28.081871032714844],
[1.4307936429977417,0.77463698387146,27.953125],[1.5340651273727417,0.77463698387146,28.032958984375],[1.0219019651412964,0.7746407985687256,28.017791748046875],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.0219019651412964,0.7746407985687256,28.081871032714844],[1.0219019651412964,0.7746407985687256,28.017791748046875],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.3358229398727417,0.77463698387146,27.8577880859375],[1.0219019651412964,0.7746407985687256,27.827320098876953],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.0219019651412964,0.7746407985687256,27.93334197998047],[1.0219019651412964,0.7746407985687256,27.827320098876953],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.4307936429977417,0.77463698387146,27.953125],[1.0219019651412964,0.7746407985687256,27.93334197998047],
[1.4307936429977417,0.77463698387146,27.953125],[1.0219019651412964,0.7746407985687256,28.017791748046875],[1.0219019651412964,0.7746407985687256,27.93334197998047],
[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.0219019651412964,6.574620723724365,3.642780303955078],
[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.0219019651412964,6.574620723724365,3.641040802001953],[1.0219019651412964,6.574620723724365,3.642780303955078],
[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.0219019651412964,6.574620723724365,3.641040802001953],
[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.0219019651412964,6.574620723724365,3.638230323791504],[1.0219019651412964,6.574620723724365,3.641040802001953],
[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.0219019651412964,6.574620723724365,3.638230323791504],
[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.0219019651412964,6.574620723724365,3.633840560913086],[1.0219019651412964,6.574620723724365,3.638230323791504],
[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.0219019651412964,6.574620723724365,3.633840560913086],
[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.0219019651412964,6.574620723724365,3.627020835876465],[1.0219019651412964,6.574620723724365,3.633840560913086],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.574620723724365,2.16416072845459],[1.0219019651412964,6.574620723724365,2.508390426635742],
[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.574620723724365,3.193531036376953],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.574620723724365,2.508390426635742],[1.0219019651412964,6.574620723724365,3.193531036376953],
[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.0219019651412964,6.574620723724365,3.627020835876465],
[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.0219019651412964,6.574620723724365,3.616391181945801],[1.0219019651412964,6.574620723724365,3.627020835876465],
[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.0219019651412964,6.574620723724365,3.616391181945801],
[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.0219019651412964,6.574620723724365,3.5993709564208984],[1.0219019651412964,6.574620723724365,3.616391181945801],
[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0219019651412964,6.574620723724365,3.4209909439086914],
[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0219019651412964,6.574620723724365,3.193531036376953],[1.0219019651412964,6.574620723724365,3.4209909439086914],
[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.0219019651412964,6.574620723724365,3.520310401916504],
[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.0219019651412964,6.574620723724365,3.4209909439086914],[1.0219019651412964,6.574620723724365,3.520310401916504],
[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.0219019651412964,6.574620723724365,3.5993709564208984],
[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.0219019651412964,6.574620723724365,3.5709304809570312],[1.0219019651412964,6.574620723724365,3.5993709564208984],
[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.0219019651412964,6.574620723724365,3.5709304809570312],
[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.0219019651412964,6.574620723724365,3.520310401916504],[1.0219019651412964,6.574620723724365,3.5709304809570312],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0219019651412964,6.574620723724365,5.546760559082031],[1.0219019651412964,6.574620723724365,5.594870567321777],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.0219019651412964,6.574620723724365,4.116250991821289],[1.0219019651412964,6.574620723724365,4.579470634460449],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.9989088773727417,6.574624538421631,4.579466819763184],[1.0219019651412964,6.574620723724365,4.584580421447754],
[1.9989088773727417,6.574624538421631,4.579466819763184],[1.0219019651412964,6.574620723724365,4.579470634460449],[1.0219019651412964,6.574620723724365,4.584580421447754],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0638502836227417,6.574624538421631,5.405028343200684],[1.0219019651412964,6.574620723724365,5.546760559082031],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.0219019651412964,6.574620723724365,5.37251091003418],[1.0219019651412964,6.574620723724365,5.546760559082031],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.1134108304977417,6.574624538421631,5.264159202575684],[1.0219019651412964,6.574620723724365,5.37251091003418],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.0219019651412964,6.574620723724365,5.207941055297852],[1.0219019651412964,6.574620723724365,5.37251091003418],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.8783034086227417,6.574624538421631,4.588866233825684],[1.0219019651412964,6.574620723724365,4.601100921630859],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.0219019651412964,6.574620723724365,4.584580421447754],[1.0219019651412964,6.574620723724365,4.601100921630859],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.7596510648727417,6.574624538421631,4.616698265075684],[1.0219019651412964,6.574620723724365,4.63115119934082],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.0219019651412964,6.574620723724365,4.601100921630859],[1.0219019651412964,6.574620723724365,4.63115119934082],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.1759108304977417,6.574624538421631,5.132079124450684],[1.0219019651412964,6.574620723724365,5.207941055297852],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.0219019651412964,6.574620723724365,5.059770584106445],[1.0219019651412964,6.574620723724365,5.207941055297852],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.2503737211227417,6.574624538421631,5.010375022888184],[1.0219019651412964,6.574620723724365,5.059770584106445],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.0219019651412964,6.574620723724365,4.931711196899414],[1.0219019651412964,6.574620723724365,5.059770584106445],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.6444166898727417,6.574624538421631,4.662596702575684],[1.0219019651412964,6.574620723724365,4.677160263061523],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.0219019651412964,6.574620723724365,4.63115119934082],[1.0219019651412964,6.574620723724365,4.677160263061523],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.5340651273727417,6.574624538421631,4.726073265075684],[1.0219019651412964,6.574620723724365,4.741240501403809],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.0219019651412964,6.574620723724365,4.677160263061523],[1.0219019651412964,6.574620723724365,4.741240501403809],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.3358229398727417,6.574624538421631,4.901244163513184],[1.0219019651412964,6.574620723724365,4.931711196899414],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.0219019651412964,6.574620723724365,4.825690269470215],[1.0219019651412964,6.574620723724365,4.931711196899414],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.4307936429977417,6.574624538421631,4.805907249450684],[1.0219019651412964,6.574620723724365,4.825690269470215],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.0219019651412964,6.574620723724365,4.741240501403809],[1.0219019651412964,6.574620723724365,4.825690269470215],
[1.9989088773727417,0.77463698387146,4.579466819763184],[1.8783034086227417,0.77463698387146,4.588866233825684],[1.0219019651412964,0.7746407985687256,4.116250991821289],
[1.8783034086227417,0.77463698387146,4.588866233825684],[1.0219019651412964,0.7746407985687256,4.117990493774414],[1.0219019651412964,0.7746407985687256,4.116250991821289],
[1.8783034086227417,0.77463698387146,4.588866233825684],[1.7596510648727417,0.77463698387146,4.616698265075684],[1.0219019651412964,0.7746407985687256,4.117990493774414],
[1.7596510648727417,0.77463698387146,4.616698265075684],[1.0219019651412964,0.7746407985687256,4.120800971984863],[1.0219019651412964,0.7746407985687256,4.117990493774414],
[1.7596510648727417,0.77463698387146,4.616698265075684],[1.6444166898727417,0.77463698387146,4.662596702575684],[1.0219019651412964,0.7746407985687256,4.120800971984863],
[1.6444166898727417,0.77463698387146,4.662596702575684],[1.0219019651412964,0.7746407985687256,4.125190734863281],[1.0219019651412964,0.7746407985687256,4.120800971984863],
[1.6444166898727417,0.77463698387146,4.662596702575684],[1.5340651273727417,0.77463698387146,4.726073265075684],[1.0219019651412964,0.7746407985687256,4.125190734863281],
[1.5340651273727417,0.77463698387146,4.726073265075684],[1.0219019651412964,0.7746407985687256,4.132010459899902],[1.0219019651412964,0.7746407985687256,4.125190734863281],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.7746407985687256,5.594870567321777],[1.0219019651412964,0.7746407985687256,5.250640869140625],
[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.7746407985687256,4.565500259399414],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.7746407985687256,5.250640869140625],[1.0219019651412964,0.7746407985687256,4.565500259399414],
[1.5340651273727417,0.77463698387146,4.726073265075684],[1.4307936429977417,0.77463698387146,4.805907249450684],[1.0219019651412964,0.7746407985687256,4.132010459899902],
[1.4307936429977417,0.77463698387146,4.805907249450684],[1.0219019651412964,0.7746407985687256,4.142641067504883],[1.0219019651412964,0.7746407985687256,4.132010459899902],
[1.4307936429977417,0.77463698387146,4.805907249450684],[1.3358229398727417,0.77463698387146,4.901244163513184],[1.0219019651412964,0.7746407985687256,4.142641067504883],
[1.3358229398727417,0.77463698387146,4.901244163513184],[1.0219019651412964,0.7746407985687256,4.159660339355469],[1.0219019651412964,0.7746407985687256,4.142641067504883],
[1.1134108304977417,0.77463698387146,5.264159202575684],[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0219019651412964,0.7746407985687256,4.338040351867676],
[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0219019651412964,0.7746407985687256,4.565500259399414],[1.0219019651412964,0.7746407985687256,4.338040351867676],
[1.1759108304977417,0.77463698387146,5.132079124450684],[1.1134108304977417,0.77463698387146,5.264159202575684],[1.0219019651412964,0.7746407985687256,4.238720893859863],
[1.1134108304977417,0.77463698387146,5.264159202575684],[1.0219019651412964,0.7746407985687256,4.338040351867676],[1.0219019651412964,0.7746407985687256,4.238720893859863],
[1.3358229398727417,0.77463698387146,4.901244163513184],[1.2503737211227417,0.77463698387146,5.010375022888184],[1.0219019651412964,0.7746407985687256,4.159660339355469],
[1.2503737211227417,0.77463698387146,5.010375022888184],[1.0219019651412964,0.7746407985687256,4.188100814819336],[1.0219019651412964,0.7746407985687256,4.159660339355469],
[1.2503737211227417,0.77463698387146,5.010375022888184],[1.1759108304977417,0.77463698387146,5.132079124450684],[1.0219019651412964,0.7746407985687256,4.188100814819336],
[1.1759108304977417,0.77463698387146,5.132079124450684],[1.0219019651412964,0.7746407985687256,4.238720893859863],[1.0219019651412964,0.7746407985687256,4.188100814819336],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0219019651412964,0.7746407985687256,2.212270736694336],[1.0219019651412964,0.7746407985687256,2.16416072845459],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.0219019651412964,0.7746407985687256,3.642780303955078],[1.0219019651412964,0.7746407985687256,3.179560661315918],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.0219019651412964,0.7746407985687256,3.1744508743286133],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.0219019651412964,0.7746407985687256,3.179560661315918],[1.0219019651412964,0.7746407985687256,3.1744508743286133],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.0219019651412964,0.7746407985687256,2.212270736694336],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.0219019651412964,0.7746407985687256,2.3865203857421875],[1.0219019651412964,0.7746407985687256,2.212270736694336],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.0219019651412964,0.7746407985687256,2.3865203857421875],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.0219019651412964,0.7746407985687256,2.551091194152832],[1.0219019651412964,0.7746407985687256,2.3865203857421875],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.0219019651412964,0.7746407985687256,3.157930374145508],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.0219019651412964,0.7746407985687256,3.1744508743286133],[1.0219019651412964,0.7746407985687256,3.157930374145508],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.0219019651412964,0.7746407985687256,3.1278810501098633],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.0219019651412964,0.7746407985687256,3.157930374145508],[1.0219019651412964,0.7746407985687256,3.1278810501098633],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.0219019651412964,0.7746407985687256,2.551091194152832],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.0219019651412964,0.7746407985687256,2.699260711669922],[1.0219019651412964,0.7746407985687256,2.551091194152832],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.0219019651412964,0.7746407985687256,2.699260711669922],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.0219019651412964,0.7746407985687256,2.8273210525512695],[1.0219019651412964,0.7746407985687256,2.699260711669922],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.0219019651412964,0.7746407985687256,3.0818710327148438],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.0219019651412964,0.7746407985687256,3.1278810501098633],[1.0219019651412964,0.7746407985687256,3.0818710327148438],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.0219019651412964,0.7746407985687256,3.0177907943725586],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.0219019651412964,0.7746407985687256,3.0818710327148438],[1.0219019651412964,0.7746407985687256,3.0177907943725586],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.0219019651412964,0.7746407985687256,2.8273210525512695],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.0219019651412964,0.7746407985687256,2.9333410263061523],[1.0219019651412964,0.7746407985687256,2.8273210525512695],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.0219019651412964,0.7746407985687256,2.9333410263061523],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.0219019651412964,0.7746407985687256,3.0177907943725586],[1.0219019651412964,0.7746407985687256,2.9333410263061523],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0219019651412964,5.384181022644043,25.56821060180664],[1.0219019651412964,5.7746405601501465,25.787460327148438],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0219019651412964,5.384181022644043,25.56821060180664],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0219019651412964,4.374630928039551,25],[1.0219019651412964,5.384181022644043,25.56821060180664],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0279616117477417,5.774636745452881,25.828857421875],[1.0638502836227417,5.774636745452881,25.9730224609375],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0638502836227417,5.774636745452881,25.9730224609375],[1.0638502836227417,4.374627590179443,25.18310546875],
[1.0638502836227417,4.374627590179443,25.18310546875],[1.0638502836227417,5.774636745452881,25.9730224609375],[1.1134108304977417,5.774636745452881,26.110595703125],
[1.0638502836227417,4.374627590179443,25.18310546875],[1.1134108304977417,5.774636745452881,26.110595703125],[1.1134108304977417,4.374627590179443,25.3189697265625],
[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1134108304977417,5.774636745452881,26.110595703125],[1.1759108304977417,5.774636745452881,26.23974609375],
[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1759108304977417,5.774636745452881,26.23974609375],[1.1759108304977417,4.374627590179443,25.446533203125],
[1.1759108304977417,4.374627590179443,25.446533203125],[1.1759108304977417,5.774636745452881,26.23974609375],[1.2503737211227417,5.774636745452881,26.3585205078125],
[1.1759108304977417,4.374627590179443,25.446533203125],[1.2503737211227417,5.774636745452881,26.3585205078125],[1.2503737211227417,4.374627590179443,25.5638427734375],
[1.2503737211227417,4.374627590179443,25.5638427734375],[1.2503737211227417,5.774636745452881,26.3585205078125],[1.3358229398727417,5.774636745452881,26.4652099609375],
[1.2503737211227417,4.374627590179443,25.5638427734375],[1.3358229398727417,5.774636745452881,26.4652099609375],[1.3358229398727417,4.374627590179443,25.669189453125],
[1.3358229398727417,4.374627590179443,25.669189453125],[1.3358229398727417,5.774636745452881,26.4652099609375],[1.4307936429977417,5.774636745452881,26.558349609375],
[1.3358229398727417,4.374627590179443,25.669189453125],[1.4307936429977417,5.774636745452881,26.558349609375],[1.4307936429977417,4.374627590179443,25.7611083984375],
[1.4307936429977417,4.374627590179443,25.7611083984375],[1.4307936429977417,5.774636745452881,26.558349609375],[1.5340651273727417,5.774636745452881,26.6363525390625],
[1.4307936429977417,4.374627590179443,25.7611083984375],[1.5340651273727417,5.774636745452881,26.6363525390625],[1.5340651273727417,4.374627590179443,25.838134765625],
[1.5340651273727417,4.374627590179443,25.838134765625],[1.5340651273727417,5.774636745452881,26.6363525390625],[1.6444166898727417,5.774636745452881,26.6983642578125],
[1.5340651273727417,4.374627590179443,25.838134765625],[1.6444166898727417,5.774636745452881,26.6983642578125],[1.6444166898727417,4.374627590179443,25.8992919921875],
[1.6444166898727417,4.374627590179443,25.8992919921875],[1.6444166898727417,5.774636745452881,26.6983642578125],[1.7596510648727417,5.774636745452881,26.7431640625],
[1.6444166898727417,4.374627590179443,25.8992919921875],[1.7596510648727417,5.774636745452881,26.7431640625],[1.7596510648727417,4.374627590179443,25.943603515625],
[1.7596510648727417,4.374627590179443,25.943603515625],[1.7596510648727417,5.774636745452881,26.7431640625],[1.8783034086227417,5.774636745452881,26.7703857421875],
[1.7596510648727417,4.374627590179443,25.943603515625],[1.8783034086227417,5.774636745452881,26.7703857421875],[1.8783034086227417,4.374627590179443,25.970458984375],
[1.8783034086227417,4.374627590179443,25.970458984375],[1.8783034086227417,5.774636745452881,26.7703857421875],[1.9989088773727417,5.774636745452881,26.779541015625],
[1.8783034086227417,4.374627590179443,25.970458984375],[1.9989088773727417,5.774636745452881,26.779541015625],[1.9989088773727417,4.374627590179443,25.9794921875],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0219019651412964,5.997750759124756,31.588329315185547],[1.0219019651412964,5.7746405601501465,31.97157096862793],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0279616117477417,6.574624538421631,30.552490234375],[1.0219019651412964,5.997750759124756,31.588329315185547],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0219019651412964,6.574620723724365,30.594871520996094],[1.0219019651412964,5.997750759124756,31.588329315185547],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0279616117477417,5.774636745452881,31.93017578125],[1.0638502836227417,5.774636745452881,31.7860107421875],
[1.0279616117477417,6.574624538421631,30.552490234375],[1.0638502836227417,5.774636745452881,31.7860107421875],[1.0638502836227417,6.574624538421631,30.405029296875],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.0638502836227417,5.774636745452881,31.7860107421875],[1.1134108304977417,5.774636745452881,31.6484375],
[1.0638502836227417,6.574624538421631,30.405029296875],[1.1134108304977417,5.774636745452881,31.6484375],[1.1134108304977417,6.574624538421631,30.26416015625],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.1134108304977417,5.774636745452881,31.6484375],[1.1759108304977417,5.774636745452881,31.519287109375],
[1.1134108304977417,6.574624538421631,30.26416015625],[1.1759108304977417,5.774636745452881,31.519287109375],[1.1759108304977417,6.574624538421631,30.132080078125],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.1759108304977417,5.774636745452881,31.519287109375],[1.2503737211227417,5.774636745452881,31.4005126953125],
[1.1759108304977417,6.574624538421631,30.132080078125],[1.2503737211227417,5.774636745452881,31.4005126953125],[1.2503737211227417,6.574624538421631,30.0103759765625],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.2503737211227417,5.774636745452881,31.4005126953125],[1.3358229398727417,5.774636745452881,31.2938232421875],
[1.2503737211227417,6.574624538421631,30.0103759765625],[1.3358229398727417,5.774636745452881,31.2938232421875],[1.3358229398727417,6.574624538421631,29.9012451171875],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.3358229398727417,5.774636745452881,31.2938232421875],[1.4307936429977417,5.774636745452881,31.20068359375],
[1.3358229398727417,6.574624538421631,29.9012451171875],[1.4307936429977417,5.774636745452881,31.20068359375],[1.4307936429977417,6.574624538421631,29.805908203125],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.4307936429977417,5.774636745452881,31.20068359375],[1.5340651273727417,5.774636745452881,31.1226806640625],
[1.4307936429977417,6.574624538421631,29.805908203125],[1.5340651273727417,5.774636745452881,31.1226806640625],[1.5340651273727417,6.574624538421631,29.72607421875],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.5340651273727417,5.774636745452881,31.1226806640625],[1.6444166898727417,5.774636745452881,31.0606689453125],
[1.5340651273727417,6.574624538421631,29.72607421875],[1.6444166898727417,5.774636745452881,31.0606689453125],[1.6444166898727417,6.574624538421631,29.66259765625],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.6444166898727417,5.774636745452881,31.0606689453125],[1.7596510648727417,5.774636745452881,31.015869140625],
[1.6444166898727417,6.574624538421631,29.66259765625],[1.7596510648727417,5.774636745452881,31.015869140625],[1.7596510648727417,6.574624538421631,29.61669921875],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.7596510648727417,5.774636745452881,31.015869140625],[1.8783034086227417,5.774636745452881,30.9886474609375],
[1.7596510648727417,6.574624538421631,29.61669921875],[1.8783034086227417,5.774636745452881,30.9886474609375],[1.8783034086227417,6.574624538421631,29.5888671875],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.8783034086227417,5.774636745452881,30.9886474609375],[1.9989088773727417,5.774636745452881,30.9794921875],
[1.8783034086227417,6.574624538421631,29.5888671875],[1.9989088773727417,5.774636745452881,30.9794921875],[1.9989088773727417,6.574624538421631,29.5794677734375],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0219019651412964,1.9650808572769165,32.190818786621094],[1.0219019651412964,1.5746209621429443,31.97157096862793],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0219019651412964,1.9650808572769165,32.190818786621094],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0219019651412964,2.974630832672119,32.759029388427734],[1.0219019651412964,1.9650808572769165,32.190818786621094],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0279616117477417,1.57462477684021,31.93017578125],[1.0638502836227417,1.57462477684021,31.7860107421875],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0638502836227417,1.57462477684021,31.7860107421875],[1.0638502836227417,2.9746339321136475,32.575927734375],
[1.0638502836227417,2.9746339321136475,32.575927734375],[1.0638502836227417,1.57462477684021,31.7860107421875],[1.1134108304977417,1.57462477684021,31.6484375],
[1.0638502836227417,2.9746339321136475,32.575927734375],[1.1134108304977417,1.57462477684021,31.6484375],[1.1134108304977417,2.9746339321136475,32.4400634765625],
[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1134108304977417,1.57462477684021,31.6484375],[1.1759108304977417,1.57462477684021,31.519287109375],
[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1759108304977417,1.57462477684021,31.519287109375],[1.1759108304977417,2.9746339321136475,32.3125],
[1.1759108304977417,2.9746339321136475,32.3125],[1.1759108304977417,1.57462477684021,31.519287109375],[1.2503737211227417,1.57462477684021,31.4005126953125],
[1.1759108304977417,2.9746339321136475,32.3125],[1.2503737211227417,1.57462477684021,31.4005126953125],[1.2503737211227417,2.9746339321136475,32.1951904296875],
[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.2503737211227417,1.57462477684021,31.4005126953125],[1.3358229398727417,1.57462477684021,31.2938232421875],
[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.3358229398727417,1.57462477684021,31.2938232421875],[1.3358229398727417,2.9746339321136475,32.08984375],
[1.3358229398727417,2.9746339321136475,32.08984375],[1.3358229398727417,1.57462477684021,31.2938232421875],[1.4307936429977417,1.57462477684021,31.20068359375],
[1.3358229398727417,2.9746339321136475,32.08984375],[1.4307936429977417,1.57462477684021,31.20068359375],[1.4307936429977417,2.9746339321136475,31.9979248046875],
[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.4307936429977417,1.57462477684021,31.20068359375],[1.5340651273727417,1.57462477684021,31.1226806640625],
[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.5340651273727417,1.57462477684021,31.1226806640625],[1.5340651273727417,2.9746339321136475,31.9208984375],
[1.5340651273727417,2.9746339321136475,31.9208984375],[1.5340651273727417,1.57462477684021,31.1226806640625],[1.6444166898727417,1.57462477684021,31.0606689453125],
[1.5340651273727417,2.9746339321136475,31.9208984375],[1.6444166898727417,1.57462477684021,31.0606689453125],[1.6444166898727417,2.9746339321136475,31.8597412109375],
[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.6444166898727417,1.57462477684021,31.0606689453125],[1.7596510648727417,1.57462477684021,31.015869140625],
[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.7596510648727417,1.57462477684021,31.015869140625],[1.7596510648727417,2.9746339321136475,31.8154296875],
[1.7596510648727417,2.9746339321136475,31.8154296875],[1.7596510648727417,1.57462477684021,31.015869140625],[1.8783034086227417,1.57462477684021,30.9886474609375],
[1.7596510648727417,2.9746339321136475,31.8154296875],[1.8783034086227417,1.57462477684021,30.9886474609375],[1.8783034086227417,2.9746339321136475,31.78857421875],
[1.8783034086227417,2.9746339321136475,31.78857421875],[1.8783034086227417,1.57462477684021,30.9886474609375],[1.9989088773727417,1.57462477684021,30.9794921875],
[1.8783034086227417,2.9746339321136475,31.78857421875],[1.9989088773727417,1.57462477684021,30.9794921875],[1.9989088773727417,2.9746339321136475,31.779541015625],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0219019651412964,1.351510763168335,26.170700073242188],[1.0219019651412964,1.5746209621429443,25.787460327148438],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0279616117477417,0.77463698387146,27.20654296875],[1.0219019651412964,1.351510763168335,26.170700073242188],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0219019651412964,0.7746407985687256,27.164161682128906],[1.0219019651412964,1.351510763168335,26.170700073242188],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0279616117477417,1.57462477684021,25.828857421875],[1.0638502836227417,1.57462477684021,25.9730224609375],
[1.0279616117477417,0.77463698387146,27.20654296875],[1.0638502836227417,1.57462477684021,25.9730224609375],[1.0638502836227417,0.77463698387146,27.35400390625],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.0638502836227417,1.57462477684021,25.9730224609375],[1.1134108304977417,1.57462477684021,26.110595703125],
[1.0638502836227417,0.77463698387146,27.35400390625],[1.1134108304977417,1.57462477684021,26.110595703125],[1.1134108304977417,0.77463698387146,27.494873046875],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.1134108304977417,1.57462477684021,26.110595703125],[1.1759108304977417,1.57462477684021,26.23974609375],
[1.1134108304977417,0.77463698387146,27.494873046875],[1.1759108304977417,1.57462477684021,26.23974609375],[1.1759108304977417,0.77463698387146,27.626953125],
[1.1759108304977417,0.77463698387146,27.626953125],[1.1759108304977417,1.57462477684021,26.23974609375],[1.2503737211227417,1.57462477684021,26.3585205078125],
[1.1759108304977417,0.77463698387146,27.626953125],[1.2503737211227417,1.57462477684021,26.3585205078125],[1.2503737211227417,0.77463698387146,27.7486572265625],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.2503737211227417,1.57462477684021,26.3585205078125],[1.3358229398727417,1.57462477684021,26.4652099609375],
[1.2503737211227417,0.77463698387146,27.7486572265625],[1.3358229398727417,1.57462477684021,26.4652099609375],[1.3358229398727417,0.77463698387146,27.8577880859375],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.3358229398727417,1.57462477684021,26.4652099609375],[1.4307936429977417,1.57462477684021,26.558349609375],
[1.3358229398727417,0.77463698387146,27.8577880859375],[1.4307936429977417,1.57462477684021,26.558349609375],[1.4307936429977417,0.77463698387146,27.953125],
[1.4307936429977417,0.77463698387146,27.953125],[1.4307936429977417,1.57462477684021,26.558349609375],[1.5340651273727417,1.57462477684021,26.6363525390625],
[1.4307936429977417,0.77463698387146,27.953125],[1.5340651273727417,1.57462477684021,26.6363525390625],[1.5340651273727417,0.77463698387146,28.032958984375],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.5340651273727417,1.57462477684021,26.6363525390625],[1.6444166898727417,1.57462477684021,26.6983642578125],
[1.5340651273727417,0.77463698387146,28.032958984375],[1.6444166898727417,1.57462477684021,26.6983642578125],[1.6444166898727417,0.77463698387146,28.096435546875],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.6444166898727417,1.57462477684021,26.6983642578125],[1.7596510648727417,1.57462477684021,26.7431640625],
[1.6444166898727417,0.77463698387146,28.096435546875],[1.7596510648727417,1.57462477684021,26.7431640625],[1.7596510648727417,0.77463698387146,28.142333984375],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.7596510648727417,1.57462477684021,26.7431640625],[1.8783034086227417,1.57462477684021,26.7703857421875],
[1.7596510648727417,0.77463698387146,28.142333984375],[1.8783034086227417,1.57462477684021,26.7703857421875],[1.8783034086227417,0.77463698387146,28.170166015625],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.8783034086227417,1.57462477684021,26.7703857421875],[1.9989088773727417,1.57462477684021,26.779541015625],
[1.8783034086227417,0.77463698387146,28.170166015625],[1.9989088773727417,1.57462477684021,26.779541015625],[1.9989088773727417,0.77463698387146,28.1795654296875],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0219019651412964,6.351510524749756,26.780921936035156],[1.0219019651412964,6.574620723724365,27.164161682128906],
[1.0279616117477417,6.574624538421631,27.20654296875],[1.0279616117477417,5.774636745452881,25.828857421875],[1.0219019651412964,6.351510524749756,26.780921936035156],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0219019651412964,5.7746405601501465,25.787460327148438],[1.0219019651412964,6.351510524749756,26.780921936035156],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0279616117477417,6.574624538421631,27.20654296875],[1.0638502836227417,6.574624538421631,27.35400390625],
[1.0279616117477417,5.774636745452881,25.828857421875],[1.0638502836227417,6.574624538421631,27.35400390625],[1.0638502836227417,5.774636745452881,25.9730224609375],
[1.0638502836227417,5.774636745452881,25.9730224609375],[1.0638502836227417,6.574624538421631,27.35400390625],[1.1134108304977417,6.574624538421631,27.494873046875],
[1.0638502836227417,5.774636745452881,25.9730224609375],[1.1134108304977417,6.574624538421631,27.494873046875],[1.1134108304977417,5.774636745452881,26.110595703125],
[1.1134108304977417,5.774636745452881,26.110595703125],[1.1134108304977417,6.574624538421631,27.494873046875],[1.1759108304977417,6.574624538421631,27.626953125],
[1.1134108304977417,5.774636745452881,26.110595703125],[1.1759108304977417,6.574624538421631,27.626953125],[1.1759108304977417,5.774636745452881,26.23974609375],
[1.1759108304977417,5.774636745452881,26.23974609375],[1.1759108304977417,6.574624538421631,27.626953125],[1.2503737211227417,6.574624538421631,27.7486572265625],
[1.1759108304977417,5.774636745452881,26.23974609375],[1.2503737211227417,6.574624538421631,27.7486572265625],[1.2503737211227417,5.774636745452881,26.3585205078125],
[1.2503737211227417,5.774636745452881,26.3585205078125],[1.2503737211227417,6.574624538421631,27.7486572265625],[1.3358229398727417,6.574624538421631,27.8577880859375],
[1.2503737211227417,5.774636745452881,26.3585205078125],[1.3358229398727417,6.574624538421631,27.8577880859375],[1.3358229398727417,5.774636745452881,26.4652099609375],
[1.3358229398727417,5.774636745452881,26.4652099609375],[1.3358229398727417,6.574624538421631,27.8577880859375],[1.4307936429977417,6.574624538421631,27.953125],
[1.3358229398727417,5.774636745452881,26.4652099609375],[1.4307936429977417,6.574624538421631,27.953125],[1.4307936429977417,5.774636745452881,26.558349609375],
[1.4307936429977417,5.774636745452881,26.558349609375],[1.4307936429977417,6.574624538421631,27.953125],[1.5340651273727417,6.574624538421631,28.032958984375],
[1.4307936429977417,5.774636745452881,26.558349609375],[1.5340651273727417,6.574624538421631,28.032958984375],[1.5340651273727417,5.774636745452881,26.6363525390625],
[1.5340651273727417,5.774636745452881,26.6363525390625],[1.5340651273727417,6.574624538421631,28.032958984375],[1.6444166898727417,6.574624538421631,28.096435546875],
[1.5340651273727417,5.774636745452881,26.6363525390625],[1.6444166898727417,6.574624538421631,28.096435546875],[1.6444166898727417,5.774636745452881,26.6983642578125],
[1.6444166898727417,5.774636745452881,26.6983642578125],[1.6444166898727417,6.574624538421631,28.096435546875],[1.7596510648727417,6.574624538421631,28.142333984375],
[1.6444166898727417,5.774636745452881,26.6983642578125],[1.7596510648727417,6.574624538421631,28.142333984375],[1.7596510648727417,5.774636745452881,26.7431640625],
[1.7596510648727417,5.774636745452881,26.7431640625],[1.7596510648727417,6.574624538421631,28.142333984375],[1.8783034086227417,6.574624538421631,28.170166015625],
[1.7596510648727417,5.774636745452881,26.7431640625],[1.8783034086227417,6.574624538421631,28.170166015625],[1.8783034086227417,5.774636745452881,26.7703857421875],
[1.8783034086227417,5.774636745452881,26.7703857421875],[1.8783034086227417,6.574624538421631,28.170166015625],[1.9989088773727417,6.574624538421631,28.1795654296875],
[1.8783034086227417,5.774636745452881,26.7703857421875],[1.9989088773727417,6.574624538421631,28.1795654296875],[1.9989088773727417,5.774636745452881,26.779541015625],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0219019651412964,0.997750997543335,30.978111267089844],[1.0219019651412964,0.7746407985687256,30.594871520996094],
[1.0279616117477417,0.77463698387146,30.552490234375],[1.0279616117477417,1.57462477684021,31.93017578125],[1.0219019651412964,0.997750997543335,30.978111267089844],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0219019651412964,1.5746209621429443,31.97157096862793],[1.0219019651412964,0.997750997543335,30.978111267089844],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0279616117477417,0.77463698387146,30.552490234375],[1.0638502836227417,0.77463698387146,30.405029296875],
[1.0279616117477417,1.57462477684021,31.93017578125],[1.0638502836227417,0.77463698387146,30.405029296875],[1.0638502836227417,1.57462477684021,31.7860107421875],
[1.0638502836227417,1.57462477684021,31.7860107421875],[1.0638502836227417,0.77463698387146,30.405029296875],[1.1134108304977417,0.77463698387146,30.26416015625],
[1.0638502836227417,1.57462477684021,31.7860107421875],[1.1134108304977417,0.77463698387146,30.26416015625],[1.1134108304977417,1.57462477684021,31.6484375],
[1.1134108304977417,1.57462477684021,31.6484375],[1.1134108304977417,0.77463698387146,30.26416015625],[1.1759108304977417,0.77463698387146,30.132080078125],
[1.1134108304977417,1.57462477684021,31.6484375],[1.1759108304977417,0.77463698387146,30.132080078125],[1.1759108304977417,1.57462477684021,31.519287109375],
[1.1759108304977417,1.57462477684021,31.519287109375],[1.1759108304977417,0.77463698387146,30.132080078125],[1.2503737211227417,0.77463698387146,30.0103759765625],
[1.1759108304977417,1.57462477684021,31.519287109375],[1.2503737211227417,0.77463698387146,30.0103759765625],[1.2503737211227417,1.57462477684021,31.4005126953125],
[1.2503737211227417,1.57462477684021,31.4005126953125],[1.2503737211227417,0.77463698387146,30.0103759765625],[1.3358229398727417,0.77463698387146,29.9012451171875],
[1.2503737211227417,1.57462477684021,31.4005126953125],[1.3358229398727417,0.77463698387146,29.9012451171875],[1.3358229398727417,1.57462477684021,31.2938232421875],
[1.3358229398727417,1.57462477684021,31.2938232421875],[1.3358229398727417,0.77463698387146,29.9012451171875],[1.4307936429977417,0.77463698387146,29.805908203125],
[1.3358229398727417,1.57462477684021,31.2938232421875],[1.4307936429977417,0.77463698387146,29.805908203125],[1.4307936429977417,1.57462477684021,31.20068359375],
[1.4307936429977417,1.57462477684021,31.20068359375],[1.4307936429977417,0.77463698387146,29.805908203125],[1.5340651273727417,0.77463698387146,29.72607421875],
[1.4307936429977417,1.57462477684021,31.20068359375],[1.5340651273727417,0.77463698387146,29.72607421875],[1.5340651273727417,1.57462477684021,31.1226806640625],
[1.5340651273727417,1.57462477684021,31.1226806640625],[1.5340651273727417,0.77463698387146,29.72607421875],[1.6444166898727417,0.77463698387146,29.66259765625],
[1.5340651273727417,1.57462477684021,31.1226806640625],[1.6444166898727417,0.77463698387146,29.66259765625],[1.6444166898727417,1.57462477684021,31.0606689453125],
[1.6444166898727417,1.57462477684021,31.0606689453125],[1.6444166898727417,0.77463698387146,29.66259765625],[1.7596510648727417,0.77463698387146,29.61669921875],
[1.6444166898727417,1.57462477684021,31.0606689453125],[1.7596510648727417,0.77463698387146,29.61669921875],[1.7596510648727417,1.57462477684021,31.015869140625],
[1.7596510648727417,1.57462477684021,31.015869140625],[1.7596510648727417,0.77463698387146,29.61669921875],[1.8783034086227417,0.77463698387146,29.5888671875],
[1.7596510648727417,1.57462477684021,31.015869140625],[1.8783034086227417,0.77463698387146,29.5888671875],[1.8783034086227417,1.57462477684021,30.9886474609375],
[1.8783034086227417,1.57462477684021,30.9886474609375],[1.8783034086227417,0.77463698387146,29.5888671875],[1.9989088773727417,0.77463698387146,29.5794677734375],
[1.8783034086227417,1.57462477684021,30.9886474609375],[1.9989088773727417,0.77463698387146,29.5794677734375],[1.9989088773727417,1.57462477684021,30.9794921875],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0219019651412964,2.5841808319091797,25.219249725341797],[1.0219019651412964,2.974630832672119,25],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0279616117477417,1.57462477684021,25.828857421875],[1.0219019651412964,2.5841808319091797,25.219249725341797],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0219019651412964,1.5746209621429443,25.787460327148438],[1.0219019651412964,2.5841808319091797,25.219249725341797],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0638502836227417,2.9746339321136475,25.18310546875],
[1.0279616117477417,1.57462477684021,25.828857421875],[1.0638502836227417,2.9746339321136475,25.18310546875],[1.0638502836227417,1.57462477684021,25.9730224609375],
[1.0638502836227417,1.57462477684021,25.9730224609375],[1.0638502836227417,2.9746339321136475,25.18310546875],[1.1134108304977417,2.9746339321136475,25.3189697265625],
[1.0638502836227417,1.57462477684021,25.9730224609375],[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1134108304977417,1.57462477684021,26.110595703125],
[1.1134108304977417,1.57462477684021,26.110595703125],[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1759108304977417,2.9746339321136475,25.446533203125],
[1.1134108304977417,1.57462477684021,26.110595703125],[1.1759108304977417,2.9746339321136475,25.446533203125],[1.1759108304977417,1.57462477684021,26.23974609375],
[1.1759108304977417,1.57462477684021,26.23974609375],[1.1759108304977417,2.9746339321136475,25.446533203125],[1.2503737211227417,2.9746339321136475,25.5638427734375],
[1.1759108304977417,1.57462477684021,26.23974609375],[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.2503737211227417,1.57462477684021,26.3585205078125],
[1.2503737211227417,1.57462477684021,26.3585205078125],[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.3358229398727417,2.9746339321136475,25.669189453125],
[1.2503737211227417,1.57462477684021,26.3585205078125],[1.3358229398727417,2.9746339321136475,25.669189453125],[1.3358229398727417,1.57462477684021,26.4652099609375],
[1.3358229398727417,1.57462477684021,26.4652099609375],[1.3358229398727417,2.9746339321136475,25.669189453125],[1.4307936429977417,2.9746339321136475,25.7611083984375],
[1.3358229398727417,1.57462477684021,26.4652099609375],[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.4307936429977417,1.57462477684021,26.558349609375],
[1.4307936429977417,1.57462477684021,26.558349609375],[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.5340651273727417,2.9746339321136475,25.838134765625],
[1.4307936429977417,1.57462477684021,26.558349609375],[1.5340651273727417,2.9746339321136475,25.838134765625],[1.5340651273727417,1.57462477684021,26.6363525390625],
[1.5340651273727417,1.57462477684021,26.6363525390625],[1.5340651273727417,2.9746339321136475,25.838134765625],[1.6444166898727417,2.9746339321136475,25.8992919921875],
[1.5340651273727417,1.57462477684021,26.6363525390625],[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.6444166898727417,1.57462477684021,26.6983642578125],
[1.6444166898727417,1.57462477684021,26.6983642578125],[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.7596510648727417,2.9746339321136475,25.943603515625],
[1.6444166898727417,1.57462477684021,26.6983642578125],[1.7596510648727417,2.9746339321136475,25.943603515625],[1.7596510648727417,1.57462477684021,26.7431640625],
[1.7596510648727417,1.57462477684021,26.7431640625],[1.7596510648727417,2.9746339321136475,25.943603515625],[1.8783034086227417,2.9746339321136475,25.970458984375],
[1.7596510648727417,1.57462477684021,26.7431640625],[1.8783034086227417,2.9746339321136475,25.970458984375],[1.8783034086227417,1.57462477684021,26.7703857421875],
[1.8783034086227417,1.57462477684021,26.7703857421875],[1.8783034086227417,2.9746339321136475,25.970458984375],[1.9989088773727417,2.9746339321136475,25.9794921875],
[1.8783034086227417,1.57462477684021,26.7703857421875],[1.9989088773727417,2.9746339321136475,25.9794921875],[1.9989088773727417,1.57462477684021,26.779541015625],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0219019651412964,3.9841809272766113,25],[1.0219019651412964,4.374630928039551,25],
[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0219019651412964,3.9841809272766113,25],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0219019651412964,2.974630832672119,25],[1.0219019651412964,3.9841809272766113,25],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0279616117477417,4.374627590179443,25.0408935546875],[1.0638502836227417,4.374627590179443,25.18310546875],
[1.0279616117477417,2.9746339321136475,25.0408935546875],[1.0638502836227417,4.374627590179443,25.18310546875],[1.0638502836227417,2.9746339321136475,25.18310546875],
[1.0638502836227417,2.9746339321136475,25.18310546875],[1.0638502836227417,4.374627590179443,25.18310546875],[1.1134108304977417,4.374627590179443,25.3189697265625],
[1.0638502836227417,2.9746339321136475,25.18310546875],[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1134108304977417,2.9746339321136475,25.3189697265625],
[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1134108304977417,4.374627590179443,25.3189697265625],[1.1759108304977417,4.374627590179443,25.446533203125],
[1.1134108304977417,2.9746339321136475,25.3189697265625],[1.1759108304977417,4.374627590179443,25.446533203125],[1.1759108304977417,2.9746339321136475,25.446533203125],
[1.1759108304977417,2.9746339321136475,25.446533203125],[1.1759108304977417,4.374627590179443,25.446533203125],[1.2503737211227417,4.374627590179443,25.5638427734375],
[1.1759108304977417,2.9746339321136475,25.446533203125],[1.2503737211227417,4.374627590179443,25.5638427734375],[1.2503737211227417,2.9746339321136475,25.5638427734375],
[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.2503737211227417,4.374627590179443,25.5638427734375],[1.3358229398727417,4.374627590179443,25.669189453125],
[1.2503737211227417,2.9746339321136475,25.5638427734375],[1.3358229398727417,4.374627590179443,25.669189453125],[1.3358229398727417,2.9746339321136475,25.669189453125],
[1.3358229398727417,2.9746339321136475,25.669189453125],[1.3358229398727417,4.374627590179443,25.669189453125],[1.4307936429977417,4.374627590179443,25.7611083984375],
[1.3358229398727417,2.9746339321136475,25.669189453125],[1.4307936429977417,4.374627590179443,25.7611083984375],[1.4307936429977417,2.9746339321136475,25.7611083984375],
[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.4307936429977417,4.374627590179443,25.7611083984375],[1.5340651273727417,4.374627590179443,25.838134765625],
[1.4307936429977417,2.9746339321136475,25.7611083984375],[1.5340651273727417,4.374627590179443,25.838134765625],[1.5340651273727417,2.9746339321136475,25.838134765625],
[1.5340651273727417,2.9746339321136475,25.838134765625],[1.5340651273727417,4.374627590179443,25.838134765625],[1.6444166898727417,4.374627590179443,25.8992919921875],
[1.5340651273727417,2.9746339321136475,25.838134765625],[1.6444166898727417,4.374627590179443,25.8992919921875],[1.6444166898727417,2.9746339321136475,25.8992919921875],
[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.6444166898727417,4.374627590179443,25.8992919921875],[1.7596510648727417,4.374627590179443,25.943603515625],
[1.6444166898727417,2.9746339321136475,25.8992919921875],[1.7596510648727417,4.374627590179443,25.943603515625],[1.7596510648727417,2.9746339321136475,25.943603515625],
[1.7596510648727417,2.9746339321136475,25.943603515625],[1.7596510648727417,4.374627590179443,25.943603515625],[1.8783034086227417,4.374627590179443,25.970458984375],
[1.7596510648727417,2.9746339321136475,25.943603515625],[1.8783034086227417,4.374627590179443,25.970458984375],[1.8783034086227417,2.9746339321136475,25.970458984375],
[1.8783034086227417,2.9746339321136475,25.970458984375],[1.8783034086227417,4.374627590179443,25.970458984375],[1.9989088773727417,4.374627590179443,25.9794921875],
[1.8783034086227417,2.9746339321136475,25.970458984375],[1.9989088773727417,4.374627590179443,25.9794921875],[1.9989088773727417,2.9746339321136475,25.9794921875],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0219019651412964,4.76508092880249,32.53977966308594],[1.0219019651412964,4.374630928039551,32.759029388427734],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0279616117477417,5.774636745452881,31.93017578125],[1.0219019651412964,4.76508092880249,32.53977966308594],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0219019651412964,5.7746405601501465,31.97157096862793],[1.0219019651412964,4.76508092880249,32.53977966308594],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0638502836227417,4.374627590179443,32.575927734375],
[1.0279616117477417,5.774636745452881,31.93017578125],[1.0638502836227417,4.374627590179443,32.575927734375],[1.0638502836227417,5.774636745452881,31.7860107421875],
[1.0638502836227417,5.774636745452881,31.7860107421875],[1.0638502836227417,4.374627590179443,32.575927734375],[1.1134108304977417,4.374627590179443,32.4400634765625],
[1.0638502836227417,5.774636745452881,31.7860107421875],[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1134108304977417,5.774636745452881,31.6484375],
[1.1134108304977417,5.774636745452881,31.6484375],[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1759108304977417,4.374627590179443,32.3125],
[1.1134108304977417,5.774636745452881,31.6484375],[1.1759108304977417,4.374627590179443,32.3125],[1.1759108304977417,5.774636745452881,31.519287109375],
[1.1759108304977417,5.774636745452881,31.519287109375],[1.1759108304977417,4.374627590179443,32.3125],[1.2503737211227417,4.374627590179443,32.1951904296875],
[1.1759108304977417,5.774636745452881,31.519287109375],[1.2503737211227417,4.374627590179443,32.1951904296875],[1.2503737211227417,5.774636745452881,31.4005126953125],
[1.2503737211227417,5.774636745452881,31.4005126953125],[1.2503737211227417,4.374627590179443,32.1951904296875],[1.3358229398727417,4.374627590179443,32.08984375],
[1.2503737211227417,5.774636745452881,31.4005126953125],[1.3358229398727417,4.374627590179443,32.08984375],[1.3358229398727417,5.774636745452881,31.2938232421875],
[1.3358229398727417,5.774636745452881,31.2938232421875],[1.3358229398727417,4.374627590179443,32.08984375],[1.4307936429977417,4.374627590179443,31.9979248046875],
[1.3358229398727417,5.774636745452881,31.2938232421875],[1.4307936429977417,4.374627590179443,31.9979248046875],[1.4307936429977417,5.774636745452881,31.20068359375],
[1.4307936429977417,5.774636745452881,31.20068359375],[1.4307936429977417,4.374627590179443,31.9979248046875],[1.5340651273727417,4.374627590179443,31.9208984375],
[1.4307936429977417,5.774636745452881,31.20068359375],[1.5340651273727417,4.374627590179443,31.9208984375],[1.5340651273727417,5.774636745452881,31.1226806640625],
[1.5340651273727417,5.774636745452881,31.1226806640625],[1.5340651273727417,4.374627590179443,31.9208984375],[1.6444166898727417,4.374627590179443,31.8597412109375],
[1.5340651273727417,5.774636745452881,31.1226806640625],[1.6444166898727417,4.374627590179443,31.8597412109375],[1.6444166898727417,5.774636745452881,31.0606689453125],
[1.6444166898727417,5.774636745452881,31.0606689453125],[1.6444166898727417,4.374627590179443,31.8597412109375],[1.7596510648727417,4.374627590179443,31.8154296875],
[1.6444166898727417,5.774636745452881,31.0606689453125],[1.7596510648727417,4.374627590179443,31.8154296875],[1.7596510648727417,5.774636745452881,31.015869140625],
[1.7596510648727417,5.774636745452881,31.015869140625],[1.7596510648727417,4.374627590179443,31.8154296875],[1.8783034086227417,4.374627590179443,31.78857421875],
[1.7596510648727417,5.774636745452881,31.015869140625],[1.8783034086227417,4.374627590179443,31.78857421875],[1.8783034086227417,5.774636745452881,30.9886474609375],
[1.8783034086227417,5.774636745452881,30.9886474609375],[1.8783034086227417,4.374627590179443,31.78857421875],[1.9989088773727417,4.374627590179443,31.779541015625],
[1.8783034086227417,5.774636745452881,30.9886474609375],[1.9989088773727417,4.374627590179443,31.779541015625],[1.9989088773727417,5.774636745452881,30.9794921875],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0219019651412964,3.3650808334350586,32.759029388427734],[1.0219019651412964,2.974630832672119,32.759029388427734],
[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0219019651412964,3.3650808334350586,32.759029388427734],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0219019651412964,4.374630928039551,32.759029388427734],[1.0219019651412964,3.3650808334350586,32.759029388427734],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0279616117477417,2.9746339321136475,32.7181396484375],[1.0638502836227417,2.9746339321136475,32.575927734375],
[1.0279616117477417,4.374627590179443,32.7181396484375],[1.0638502836227417,2.9746339321136475,32.575927734375],[1.0638502836227417,4.374627590179443,32.575927734375],
[1.0638502836227417,4.374627590179443,32.575927734375],[1.0638502836227417,2.9746339321136475,32.575927734375],[1.1134108304977417,2.9746339321136475,32.4400634765625],
[1.0638502836227417,4.374627590179443,32.575927734375],[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1134108304977417,4.374627590179443,32.4400634765625],
[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1134108304977417,2.9746339321136475,32.4400634765625],[1.1759108304977417,2.9746339321136475,32.3125],
[1.1134108304977417,4.374627590179443,32.4400634765625],[1.1759108304977417,2.9746339321136475,32.3125],[1.1759108304977417,4.374627590179443,32.3125],
[1.1759108304977417,4.374627590179443,32.3125],[1.1759108304977417,2.9746339321136475,32.3125],[1.2503737211227417,2.9746339321136475,32.1951904296875],
[1.1759108304977417,4.374627590179443,32.3125],[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.2503737211227417,4.374627590179443,32.1951904296875],
[1.2503737211227417,4.374627590179443,32.1951904296875],[1.2503737211227417,2.9746339321136475,32.1951904296875],[1.3358229398727417,2.9746339321136475,32.08984375],
[1.2503737211227417,4.374627590179443,32.1951904296875],[1.3358229398727417,2.9746339321136475,32.08984375],[1.3358229398727417,4.374627590179443,32.08984375],
[1.3358229398727417,4.374627590179443,32.08984375],[1.3358229398727417,2.9746339321136475,32.08984375],[1.4307936429977417,2.9746339321136475,31.9979248046875],
[1.3358229398727417,4.374627590179443,32.08984375],[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.4307936429977417,4.374627590179443,31.9979248046875],
[1.4307936429977417,4.374627590179443,31.9979248046875],[1.4307936429977417,2.9746339321136475,31.9979248046875],[1.5340651273727417,2.9746339321136475,31.9208984375],
[1.4307936429977417,4.374627590179443,31.9979248046875],[1.5340651273727417,2.9746339321136475,31.9208984375],[1.5340651273727417,4.374627590179443,31.9208984375],
[1.5340651273727417,4.374627590179443,31.9208984375],[1.5340651273727417,2.9746339321136475,31.9208984375],[1.6444166898727417,2.9746339321136475,31.8597412109375],
[1.5340651273727417,4.374627590179443,31.9208984375],[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.6444166898727417,4.374627590179443,31.8597412109375],
[1.6444166898727417,4.374627590179443,31.8597412109375],[1.6444166898727417,2.9746339321136475,31.8597412109375],[1.7596510648727417,2.9746339321136475,31.8154296875],
[1.6444166898727417,4.374627590179443,31.8597412109375],[1.7596510648727417,2.9746339321136475,31.8154296875],[1.7596510648727417,4.374627590179443,31.8154296875],
[1.7596510648727417,4.374627590179443,31.8154296875],[1.7596510648727417,2.9746339321136475,31.8154296875],[1.8783034086227417,2.9746339321136475,31.78857421875],
[1.7596510648727417,4.374627590179443,31.8154296875],[1.8783034086227417,2.9746339321136475,31.78857421875],[1.8783034086227417,4.374627590179443,31.78857421875],
[1.8783034086227417,4.374627590179443,31.78857421875],[1.8783034086227417,2.9746339321136475,31.78857421875],[1.9989088773727417,2.9746339321136475,31.779541015625],
[1.8783034086227417,4.374627590179443,31.78857421875],[1.9989088773727417,2.9746339321136475,31.779541015625],[1.9989088773727417,4.374627590179443,31.779541015625],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0219019651412964,5.384181022644043,0.5682106018066406],[1.0219019651412964,5.7746405601501465,0.7874603271484375],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0219019651412964,5.384181022644043,0.5682106018066406],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],[1.0219019651412964,5.384181022644043,0.5682106018066406],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0279616117477417,5.774636745452881,0.828857421875],[1.0638502836227417,5.774636745452881,0.9730224609375],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0638502836227417,5.774636745452881,0.9730224609375],[1.0638502836227417,4.374627590179443,0.1831045150756836],
[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.0638502836227417,5.774636745452881,0.9730224609375],[1.1134108304977417,5.774636745452881,1.110595703125],
[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.1134108304977417,5.774636745452881,1.110595703125],[1.1134108304977417,4.374627590179443,0.3189687728881836],
[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1134108304977417,5.774636745452881,1.110595703125],[1.1759108304977417,5.774636745452881,1.23974609375],
[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1759108304977417,5.774636745452881,1.23974609375],[1.1759108304977417,4.374627590179443,0.4465322494506836],
[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.1759108304977417,5.774636745452881,1.23974609375],[1.2503737211227417,5.774636745452881,1.3585205078125],
[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.2503737211227417,5.774636745452881,1.3585205078125],[1.2503737211227417,4.374627590179443,0.5638427734375],
[1.2503737211227417,4.374627590179443,0.5638427734375],[1.2503737211227417,5.774636745452881,1.3585205078125],[1.3358229398727417,5.774636745452881,1.4652099609375],
[1.2503737211227417,4.374627590179443,0.5638427734375],[1.3358229398727417,5.774636745452881,1.4652099609375],[1.3358229398727417,4.374627590179443,0.669189453125],
[1.3358229398727417,4.374627590179443,0.669189453125],[1.3358229398727417,5.774636745452881,1.4652099609375],[1.4307936429977417,5.774636745452881,1.5583486557006836],
[1.3358229398727417,4.374627590179443,0.669189453125],[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.4307936429977417,4.374627590179443,0.7611083984375],
[1.4307936429977417,4.374627590179443,0.7611083984375],[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.5340651273727417,5.774636745452881,1.6363515853881836],
[1.4307936429977417,4.374627590179443,0.7611083984375],[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.5340651273727417,4.374627590179443,0.838134765625],
[1.5340651273727417,4.374627590179443,0.838134765625],[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.6444166898727417,5.774636745452881,1.6983633041381836],
[1.5340651273727417,4.374627590179443,0.838134765625],[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.6444166898727417,4.374627590179443,0.8992919921875],
[1.6444166898727417,4.374627590179443,0.8992919921875],[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.7596510648727417,5.774636745452881,1.7431631088256836],
[1.6444166898727417,4.374627590179443,0.8992919921875],[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.7596510648727417,4.374627590179443,0.943603515625],
[1.7596510648727417,4.374627590179443,0.943603515625],[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.8783034086227417,5.774636745452881,1.7703847885131836],
[1.7596510648727417,4.374627590179443,0.943603515625],[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.8783034086227417,4.374627590179443,0.970458984375],
[1.8783034086227417,4.374627590179443,0.970458984375],[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.9989088773727417,5.774636745452881,1.7795400619506836],
[1.8783034086227417,4.374627590179443,0.970458984375],[1.9989088773727417,5.774636745452881,1.7795400619506836],[1.9989088773727417,4.374627590179443,0.9794921875],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0219019651412964,5.997750759124756,6.588330268859863],[1.0219019651412964,5.7746405601501465,6.97157096862793],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0219019651412964,5.997750759124756,6.588330268859863],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0219019651412964,6.574620723724365,5.594870567321777],[1.0219019651412964,5.997750759124756,6.588330268859863],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0638502836227417,5.774636745452881,6.786009788513184],
[1.0279616117477417,6.574624538421631,5.552489280700684],[1.0638502836227417,5.774636745452881,6.786009788513184],[1.0638502836227417,6.574624538421631,5.405028343200684],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.0638502836227417,5.774636745452881,6.786009788513184],[1.1134108304977417,5.774636745452881,6.648436546325684],
[1.0638502836227417,6.574624538421631,5.405028343200684],[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1134108304977417,6.574624538421631,5.264159202575684],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1759108304977417,5.774636745452881,6.519286155700684],
[1.1134108304977417,6.574624538421631,5.264159202575684],[1.1759108304977417,5.774636745452881,6.519286155700684],[1.1759108304977417,6.574624538421631,5.132079124450684],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.1759108304977417,5.774636745452881,6.519286155700684],[1.2503737211227417,5.774636745452881,6.400511741638184],
[1.1759108304977417,6.574624538421631,5.132079124450684],[1.2503737211227417,5.774636745452881,6.400511741638184],[1.2503737211227417,6.574624538421631,5.010375022888184],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.2503737211227417,5.774636745452881,6.400511741638184],[1.3358229398727417,5.774636745452881,6.293822288513184],
[1.2503737211227417,6.574624538421631,5.010375022888184],[1.3358229398727417,5.774636745452881,6.293822288513184],[1.3358229398727417,6.574624538421631,4.901244163513184],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.3358229398727417,5.774636745452881,6.293822288513184],[1.4307936429977417,5.774636745452881,6.200682640075684],
[1.3358229398727417,6.574624538421631,4.901244163513184],[1.4307936429977417,5.774636745452881,6.200682640075684],[1.4307936429977417,6.574624538421631,4.805907249450684],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.4307936429977417,5.774636745452881,6.200682640075684],[1.5340651273727417,5.774636745452881,6.122679710388184],
[1.4307936429977417,6.574624538421631,4.805907249450684],[1.5340651273727417,5.774636745452881,6.122679710388184],[1.5340651273727417,6.574624538421631,4.726073265075684],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.5340651273727417,5.774636745452881,6.122679710388184],[1.6444166898727417,5.774636745452881,6.060667991638184],
[1.5340651273727417,6.574624538421631,4.726073265075684],[1.6444166898727417,5.774636745452881,6.060667991638184],[1.6444166898727417,6.574624538421631,4.662596702575684],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.6444166898727417,5.774636745452881,6.060667991638184],[1.7596510648727417,5.774636745452881,6.015868186950684],
[1.6444166898727417,6.574624538421631,4.662596702575684],[1.7596510648727417,5.774636745452881,6.015868186950684],[1.7596510648727417,6.574624538421631,4.616698265075684],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.7596510648727417,5.774636745452881,6.015868186950684],[1.8783034086227417,5.774636745452881,5.988646507263184],
[1.7596510648727417,6.574624538421631,4.616698265075684],[1.8783034086227417,5.774636745452881,5.988646507263184],[1.8783034086227417,6.574624538421631,4.588866233825684],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.8783034086227417,5.774636745452881,5.988646507263184],[1.9989088773727417,5.774636745452881,5.979491233825684],
[1.8783034086227417,6.574624538421631,4.588866233825684],[1.9989088773727417,5.774636745452881,5.979491233825684],[1.9989088773727417,6.574624538421631,4.579466819763184],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0219019651412964,1.9650808572769165,7.190820693969727],[1.0219019651412964,1.5746209621429443,6.97157096862793],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0219019651412964,1.9650808572769165,7.190820693969727],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0219019651412964,2.974630832672119,7.759030342102051],[1.0219019651412964,1.9650808572769165,7.190820693969727],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0638502836227417,1.57462477684021,6.786009788513184],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0638502836227417,1.57462477684021,6.786009788513184],[1.0638502836227417,2.9746339321136475,7.575926780700684],
[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.0638502836227417,1.57462477684021,6.786009788513184],[1.1134108304977417,1.57462477684021,6.648436546325684],
[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1134108304977417,2.9746339321136475,7.440062522888184],
[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1759108304977417,1.57462477684021,6.519286155700684],
[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1759108304977417,1.57462477684021,6.519286155700684],[1.1759108304977417,2.9746339321136475,7.312499046325684],
[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.1759108304977417,1.57462477684021,6.519286155700684],[1.2503737211227417,1.57462477684021,6.400511741638184],
[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.2503737211227417,1.57462477684021,6.400511741638184],[1.2503737211227417,2.9746339321136475,7.195189476013184],
[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.2503737211227417,1.57462477684021,6.400511741638184],[1.3358229398727417,1.57462477684021,6.293822288513184],
[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.3358229398727417,1.57462477684021,6.293822288513184],[1.3358229398727417,2.9746339321136475,7.089842796325684],
[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.3358229398727417,1.57462477684021,6.293822288513184],[1.4307936429977417,1.57462477684021,6.200682640075684],
[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.4307936429977417,1.57462477684021,6.200682640075684],[1.4307936429977417,2.9746339321136475,6.997923851013184],
[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.4307936429977417,1.57462477684021,6.200682640075684],[1.5340651273727417,1.57462477684021,6.122679710388184],
[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.5340651273727417,1.57462477684021,6.122679710388184],[1.5340651273727417,2.9746339321136475,6.920897483825684],
[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.5340651273727417,1.57462477684021,6.122679710388184],[1.6444166898727417,1.57462477684021,6.060667991638184],
[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.6444166898727417,1.57462477684021,6.060667991638184],[1.6444166898727417,2.9746339321136475,6.859740257263184],
[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.6444166898727417,1.57462477684021,6.060667991638184],[1.7596510648727417,1.57462477684021,6.015868186950684],
[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.7596510648727417,1.57462477684021,6.015868186950684],[1.7596510648727417,2.9746339321136475,6.815428733825684],
[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.7596510648727417,1.57462477684021,6.015868186950684],[1.8783034086227417,1.57462477684021,5.988646507263184],
[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.8783034086227417,1.57462477684021,5.988646507263184],[1.8783034086227417,2.9746339321136475,6.788573265075684],
[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.8783034086227417,1.57462477684021,5.988646507263184],[1.9989088773727417,1.57462477684021,5.979491233825684],
[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.9989088773727417,1.57462477684021,5.979491233825684],[1.9989088773727417,2.9746339321136475,6.779540061950684],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0219019651412964,1.351510763168335,1.1707000732421875],[1.0219019651412964,1.5746209621429443,0.7874603271484375],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0219019651412964,1.351510763168335,1.1707000732421875],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0219019651412964,0.7746407985687256,2.16416072845459],[1.0219019651412964,1.351510763168335,1.1707000732421875],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0279616117477417,1.57462477684021,0.828857421875],[1.0638502836227417,1.57462477684021,0.9730224609375],
[1.0279616117477417,0.77463698387146,2.2065420150756836],[1.0638502836227417,1.57462477684021,0.9730224609375],[1.0638502836227417,0.77463698387146,2.3540029525756836],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.0638502836227417,1.57462477684021,0.9730224609375],[1.1134108304977417,1.57462477684021,1.110595703125],
[1.0638502836227417,0.77463698387146,2.3540029525756836],[1.1134108304977417,1.57462477684021,1.110595703125],[1.1134108304977417,0.77463698387146,2.4948720932006836],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.1134108304977417,1.57462477684021,1.110595703125],[1.1759108304977417,1.57462477684021,1.23974609375],
[1.1134108304977417,0.77463698387146,2.4948720932006836],[1.1759108304977417,1.57462477684021,1.23974609375],[1.1759108304977417,0.77463698387146,2.6269521713256836],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.1759108304977417,1.57462477684021,1.23974609375],[1.2503737211227417,1.57462477684021,1.3585205078125],
[1.1759108304977417,0.77463698387146,2.6269521713256836],[1.2503737211227417,1.57462477684021,1.3585205078125],[1.2503737211227417,0.77463698387146,2.7486562728881836],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.2503737211227417,1.57462477684021,1.3585205078125],[1.3358229398727417,1.57462477684021,1.4652099609375],
[1.2503737211227417,0.77463698387146,2.7486562728881836],[1.3358229398727417,1.57462477684021,1.4652099609375],[1.3358229398727417,0.77463698387146,2.8577871322631836],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.3358229398727417,1.57462477684021,1.4652099609375],[1.4307936429977417,1.57462477684021,1.5583486557006836],
[1.3358229398727417,0.77463698387146,2.8577871322631836],[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.4307936429977417,0.77463698387146,2.9531240463256836],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.5340651273727417,1.57462477684021,1.6363515853881836],
[1.4307936429977417,0.77463698387146,2.9531240463256836],[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.5340651273727417,0.77463698387146,3.0329580307006836],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.6444166898727417,1.57462477684021,1.6983633041381836],
[1.5340651273727417,0.77463698387146,3.0329580307006836],[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.6444166898727417,0.77463698387146,3.0964345932006836],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.7596510648727417,1.57462477684021,1.7431631088256836],
[1.6444166898727417,0.77463698387146,3.0964345932006836],[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.7596510648727417,0.77463698387146,3.1423330307006836],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.8783034086227417,1.57462477684021,1.7703847885131836],
[1.7596510648727417,0.77463698387146,3.1423330307006836],[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.8783034086227417,0.77463698387146,3.1701650619506836],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.9989088773727417,1.57462477684021,1.7795400619506836],
[1.8783034086227417,0.77463698387146,3.1701650619506836],[1.9989088773727417,1.57462477684021,1.7795400619506836],[1.9989088773727417,0.77463698387146,3.1795644760131836],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0219019651412964,6.351510524749756,1.7809209823608398],[1.0219019651412964,6.574620723724365,2.16416072845459],
[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0279616117477417,5.774636745452881,0.828857421875],[1.0219019651412964,6.351510524749756,1.7809209823608398],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0219019651412964,5.7746405601501465,0.7874603271484375],[1.0219019651412964,6.351510524749756,1.7809209823608398],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0279616117477417,6.574624538421631,2.2065420150756836],[1.0638502836227417,6.574624538421631,2.3540029525756836],
[1.0279616117477417,5.774636745452881,0.828857421875],[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.0638502836227417,5.774636745452881,0.9730224609375],
[1.0638502836227417,5.774636745452881,0.9730224609375],[1.0638502836227417,6.574624538421631,2.3540029525756836],[1.1134108304977417,6.574624538421631,2.4948720932006836],
[1.0638502836227417,5.774636745452881,0.9730224609375],[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.1134108304977417,5.774636745452881,1.110595703125],
[1.1134108304977417,5.774636745452881,1.110595703125],[1.1134108304977417,6.574624538421631,2.4948720932006836],[1.1759108304977417,6.574624538421631,2.6269521713256836],
[1.1134108304977417,5.774636745452881,1.110595703125],[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.1759108304977417,5.774636745452881,1.23974609375],
[1.1759108304977417,5.774636745452881,1.23974609375],[1.1759108304977417,6.574624538421631,2.6269521713256836],[1.2503737211227417,6.574624538421631,2.7486562728881836],
[1.1759108304977417,5.774636745452881,1.23974609375],[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.2503737211227417,5.774636745452881,1.3585205078125],
[1.2503737211227417,5.774636745452881,1.3585205078125],[1.2503737211227417,6.574624538421631,2.7486562728881836],[1.3358229398727417,6.574624538421631,2.8577871322631836],
[1.2503737211227417,5.774636745452881,1.3585205078125],[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.3358229398727417,5.774636745452881,1.4652099609375],
[1.3358229398727417,5.774636745452881,1.4652099609375],[1.3358229398727417,6.574624538421631,2.8577871322631836],[1.4307936429977417,6.574624538421631,2.9531240463256836],
[1.3358229398727417,5.774636745452881,1.4652099609375],[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.4307936429977417,5.774636745452881,1.5583486557006836],
[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.4307936429977417,6.574624538421631,2.9531240463256836],[1.5340651273727417,6.574624538421631,3.0329580307006836],
[1.4307936429977417,5.774636745452881,1.5583486557006836],[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.5340651273727417,5.774636745452881,1.6363515853881836],
[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.5340651273727417,6.574624538421631,3.0329580307006836],[1.6444166898727417,6.574624538421631,3.0964345932006836],
[1.5340651273727417,5.774636745452881,1.6363515853881836],[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.6444166898727417,5.774636745452881,1.6983633041381836],
[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.6444166898727417,6.574624538421631,3.0964345932006836],[1.7596510648727417,6.574624538421631,3.1423330307006836],
[1.6444166898727417,5.774636745452881,1.6983633041381836],[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.7596510648727417,5.774636745452881,1.7431631088256836],
[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.7596510648727417,6.574624538421631,3.1423330307006836],[1.8783034086227417,6.574624538421631,3.1701650619506836],
[1.7596510648727417,5.774636745452881,1.7431631088256836],[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.8783034086227417,5.774636745452881,1.7703847885131836],
[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.8783034086227417,6.574624538421631,3.1701650619506836],[1.9989088773727417,6.574624538421631,3.1795644760131836],
[1.8783034086227417,5.774636745452881,1.7703847885131836],[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.9989088773727417,5.774636745452881,1.7795400619506836],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0219019651412964,0.997750997543335,5.978110313415527],[1.0219019651412964,0.7746407985687256,5.594870567321777],
[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0219019651412964,0.997750997543335,5.978110313415527],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0219019651412964,1.5746209621429443,6.97157096862793],[1.0219019651412964,0.997750997543335,5.978110313415527],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0279616117477417,0.77463698387146,5.552489280700684],[1.0638502836227417,0.77463698387146,5.405028343200684],
[1.0279616117477417,1.57462477684021,6.930174827575684],[1.0638502836227417,0.77463698387146,5.405028343200684],[1.0638502836227417,1.57462477684021,6.786009788513184],
[1.0638502836227417,1.57462477684021,6.786009788513184],[1.0638502836227417,0.77463698387146,5.405028343200684],[1.1134108304977417,0.77463698387146,5.264159202575684],
[1.0638502836227417,1.57462477684021,6.786009788513184],[1.1134108304977417,0.77463698387146,5.264159202575684],[1.1134108304977417,1.57462477684021,6.648436546325684],
[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1134108304977417,0.77463698387146,5.264159202575684],[1.1759108304977417,0.77463698387146,5.132079124450684],
[1.1134108304977417,1.57462477684021,6.648436546325684],[1.1759108304977417,0.77463698387146,5.132079124450684],[1.1759108304977417,1.57462477684021,6.519286155700684],
[1.1759108304977417,1.57462477684021,6.519286155700684],[1.1759108304977417,0.77463698387146,5.132079124450684],[1.2503737211227417,0.77463698387146,5.010375022888184],
[1.1759108304977417,1.57462477684021,6.519286155700684],[1.2503737211227417,0.77463698387146,5.010375022888184],[1.2503737211227417,1.57462477684021,6.400511741638184],
[1.2503737211227417,1.57462477684021,6.400511741638184],[1.2503737211227417,0.77463698387146,5.010375022888184],[1.3358229398727417,0.77463698387146,4.901244163513184],
[1.2503737211227417,1.57462477684021,6.400511741638184],[1.3358229398727417,0.77463698387146,4.901244163513184],[1.3358229398727417,1.57462477684021,6.293822288513184],
[1.3358229398727417,1.57462477684021,6.293822288513184],[1.3358229398727417,0.77463698387146,4.901244163513184],[1.4307936429977417,0.77463698387146,4.805907249450684],
[1.3358229398727417,1.57462477684021,6.293822288513184],[1.4307936429977417,0.77463698387146,4.805907249450684],[1.4307936429977417,1.57462477684021,6.200682640075684],
[1.4307936429977417,1.57462477684021,6.200682640075684],[1.4307936429977417,0.77463698387146,4.805907249450684],[1.5340651273727417,0.77463698387146,4.726073265075684],
[1.4307936429977417,1.57462477684021,6.200682640075684],[1.5340651273727417,0.77463698387146,4.726073265075684],[1.5340651273727417,1.57462477684021,6.122679710388184],
[1.5340651273727417,1.57462477684021,6.122679710388184],[1.5340651273727417,0.77463698387146,4.726073265075684],[1.6444166898727417,0.77463698387146,4.662596702575684],
[1.5340651273727417,1.57462477684021,6.122679710388184],[1.6444166898727417,0.77463698387146,4.662596702575684],[1.6444166898727417,1.57462477684021,6.060667991638184],
[1.6444166898727417,1.57462477684021,6.060667991638184],[1.6444166898727417,0.77463698387146,4.662596702575684],[1.7596510648727417,0.77463698387146,4.616698265075684],
[1.6444166898727417,1.57462477684021,6.060667991638184],[1.7596510648727417,0.77463698387146,4.616698265075684],[1.7596510648727417,1.57462477684021,6.015868186950684],
[1.7596510648727417,1.57462477684021,6.015868186950684],[1.7596510648727417,0.77463698387146,4.616698265075684],[1.8783034086227417,0.77463698387146,4.588866233825684],
[1.7596510648727417,1.57462477684021,6.015868186950684],[1.8783034086227417,0.77463698387146,4.588866233825684],[1.8783034086227417,1.57462477684021,5.988646507263184],
[1.8783034086227417,1.57462477684021,5.988646507263184],[1.8783034086227417,0.77463698387146,4.588866233825684],[1.9989088773727417,0.77463698387146,4.579466819763184],
[1.8783034086227417,1.57462477684021,5.988646507263184],[1.9989088773727417,0.77463698387146,4.579466819763184],[1.9989088773727417,1.57462477684021,5.979491233825684],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0219019651412964,2.5841808319091797,0.21924877166748047],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0279616117477417,1.57462477684021,0.828857421875],[1.0219019651412964,2.5841808319091797,0.21924877166748047],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0219019651412964,1.5746209621429443,0.7874603271484375],[1.0219019651412964,2.5841808319091797,0.21924877166748047],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0638502836227417,2.9746339321136475,0.1831045150756836],
[1.0279616117477417,1.57462477684021,0.828857421875],[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.0638502836227417,1.57462477684021,0.9730224609375],
[1.0638502836227417,1.57462477684021,0.9730224609375],[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.1134108304977417,2.9746339321136475,0.3189687728881836],
[1.0638502836227417,1.57462477684021,0.9730224609375],[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1134108304977417,1.57462477684021,1.110595703125],
[1.1134108304977417,1.57462477684021,1.110595703125],[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1759108304977417,2.9746339321136475,0.4465322494506836],
[1.1134108304977417,1.57462477684021,1.110595703125],[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.1759108304977417,1.57462477684021,1.23974609375],
[1.1759108304977417,1.57462477684021,1.23974609375],[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.2503737211227417,2.9746339321136475,0.5638427734375],
[1.1759108304977417,1.57462477684021,1.23974609375],[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.2503737211227417,1.57462477684021,1.3585205078125],
[1.2503737211227417,1.57462477684021,1.3585205078125],[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.3358229398727417,2.9746339321136475,0.669189453125],
[1.2503737211227417,1.57462477684021,1.3585205078125],[1.3358229398727417,2.9746339321136475,0.669189453125],[1.3358229398727417,1.57462477684021,1.4652099609375],
[1.3358229398727417,1.57462477684021,1.4652099609375],[1.3358229398727417,2.9746339321136475,0.669189453125],[1.4307936429977417,2.9746339321136475,0.7611083984375],
[1.3358229398727417,1.57462477684021,1.4652099609375],[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.4307936429977417,1.57462477684021,1.5583486557006836],
[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.5340651273727417,2.9746339321136475,0.838134765625],
[1.4307936429977417,1.57462477684021,1.5583486557006836],[1.5340651273727417,2.9746339321136475,0.838134765625],[1.5340651273727417,1.57462477684021,1.6363515853881836],
[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.5340651273727417,2.9746339321136475,0.838134765625],[1.6444166898727417,2.9746339321136475,0.8992919921875],
[1.5340651273727417,1.57462477684021,1.6363515853881836],[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.6444166898727417,1.57462477684021,1.6983633041381836],
[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.7596510648727417,2.9746339321136475,0.943603515625],
[1.6444166898727417,1.57462477684021,1.6983633041381836],[1.7596510648727417,2.9746339321136475,0.943603515625],[1.7596510648727417,1.57462477684021,1.7431631088256836],
[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.7596510648727417,2.9746339321136475,0.943603515625],[1.8783034086227417,2.9746339321136475,0.970458984375],
[1.7596510648727417,1.57462477684021,1.7431631088256836],[1.8783034086227417,2.9746339321136475,0.970458984375],[1.8783034086227417,1.57462477684021,1.7703847885131836],
[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.8783034086227417,2.9746339321136475,0.970458984375],[1.9989088773727417,2.9746339321136475,0.9794921875],
[1.8783034086227417,1.57462477684021,1.7703847885131836],[1.9989088773727417,2.9746339321136475,0.9794921875],[1.9989088773727417,1.57462477684021,1.7795400619506836],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],
[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0279616117477417,4.374627590179443,0.040892601013183594],[1.0638502836227417,4.374627590179443,0.1831045150756836],
[1.0279616117477417,2.9746339321136475,0.040892601013183594],[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.0638502836227417,2.9746339321136475,0.1831045150756836],
[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.0638502836227417,4.374627590179443,0.1831045150756836],[1.1134108304977417,4.374627590179443,0.3189687728881836],
[1.0638502836227417,2.9746339321136475,0.1831045150756836],[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1134108304977417,2.9746339321136475,0.3189687728881836],
[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1134108304977417,4.374627590179443,0.3189687728881836],[1.1759108304977417,4.374627590179443,0.4465322494506836],
[1.1134108304977417,2.9746339321136475,0.3189687728881836],[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.1759108304977417,2.9746339321136475,0.4465322494506836],
[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.1759108304977417,4.374627590179443,0.4465322494506836],[1.2503737211227417,4.374627590179443,0.5638427734375],
[1.1759108304977417,2.9746339321136475,0.4465322494506836],[1.2503737211227417,4.374627590179443,0.5638427734375],[1.2503737211227417,2.9746339321136475,0.5638427734375],
[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.2503737211227417,4.374627590179443,0.5638427734375],[1.3358229398727417,4.374627590179443,0.669189453125],
[1.2503737211227417,2.9746339321136475,0.5638427734375],[1.3358229398727417,4.374627590179443,0.669189453125],[1.3358229398727417,2.9746339321136475,0.669189453125],
[1.3358229398727417,2.9746339321136475,0.669189453125],[1.3358229398727417,4.374627590179443,0.669189453125],[1.4307936429977417,4.374627590179443,0.7611083984375],
[1.3358229398727417,2.9746339321136475,0.669189453125],[1.4307936429977417,4.374627590179443,0.7611083984375],[1.4307936429977417,2.9746339321136475,0.7611083984375],
[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.4307936429977417,4.374627590179443,0.7611083984375],[1.5340651273727417,4.374627590179443,0.838134765625],
[1.4307936429977417,2.9746339321136475,0.7611083984375],[1.5340651273727417,4.374627590179443,0.838134765625],[1.5340651273727417,2.9746339321136475,0.838134765625],
[1.5340651273727417,2.9746339321136475,0.838134765625],[1.5340651273727417,4.374627590179443,0.838134765625],[1.6444166898727417,4.374627590179443,0.8992919921875],
[1.5340651273727417,2.9746339321136475,0.838134765625],[1.6444166898727417,4.374627590179443,0.8992919921875],[1.6444166898727417,2.9746339321136475,0.8992919921875],
[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.6444166898727417,4.374627590179443,0.8992919921875],[1.7596510648727417,4.374627590179443,0.943603515625],
[1.6444166898727417,2.9746339321136475,0.8992919921875],[1.7596510648727417,4.374627590179443,0.943603515625],[1.7596510648727417,2.9746339321136475,0.943603515625],
[1.7596510648727417,2.9746339321136475,0.943603515625],[1.7596510648727417,4.374627590179443,0.943603515625],[1.8783034086227417,4.374627590179443,0.970458984375],
[1.7596510648727417,2.9746339321136475,0.943603515625],[1.8783034086227417,4.374627590179443,0.970458984375],[1.8783034086227417,2.9746339321136475,0.970458984375],
[1.8783034086227417,2.9746339321136475,0.970458984375],[1.8783034086227417,4.374627590179443,0.970458984375],[1.9989088773727417,4.374627590179443,0.9794921875],
[1.8783034086227417,2.9746339321136475,0.970458984375],[1.9989088773727417,4.374627590179443,0.9794921875],[1.9989088773727417,2.9746339321136475,0.9794921875],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0219019651412964,4.76508092880249,7.539780616760254],[1.0219019651412964,4.374630928039551,7.759030342102051],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0219019651412964,4.76508092880249,7.539780616760254],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0219019651412964,5.7746405601501465,6.97157096862793],[1.0219019651412964,4.76508092880249,7.539780616760254],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0638502836227417,4.374627590179443,7.575926780700684],
[1.0279616117477417,5.774636745452881,6.930174827575684],[1.0638502836227417,4.374627590179443,7.575926780700684],[1.0638502836227417,5.774636745452881,6.786009788513184],
[1.0638502836227417,5.774636745452881,6.786009788513184],[1.0638502836227417,4.374627590179443,7.575926780700684],[1.1134108304977417,4.374627590179443,7.440062522888184],
[1.0638502836227417,5.774636745452881,6.786009788513184],[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1134108304977417,5.774636745452881,6.648436546325684],
[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1759108304977417,4.374627590179443,7.312499046325684],
[1.1134108304977417,5.774636745452881,6.648436546325684],[1.1759108304977417,4.374627590179443,7.312499046325684],[1.1759108304977417,5.774636745452881,6.519286155700684],
[1.1759108304977417,5.774636745452881,6.519286155700684],[1.1759108304977417,4.374627590179443,7.312499046325684],[1.2503737211227417,4.374627590179443,7.195189476013184],
[1.1759108304977417,5.774636745452881,6.519286155700684],[1.2503737211227417,4.374627590179443,7.195189476013184],[1.2503737211227417,5.774636745452881,6.400511741638184],
[1.2503737211227417,5.774636745452881,6.400511741638184],[1.2503737211227417,4.374627590179443,7.195189476013184],[1.3358229398727417,4.374627590179443,7.089842796325684],
[1.2503737211227417,5.774636745452881,6.400511741638184],[1.3358229398727417,4.374627590179443,7.089842796325684],[1.3358229398727417,5.774636745452881,6.293822288513184],
[1.3358229398727417,5.774636745452881,6.293822288513184],[1.3358229398727417,4.374627590179443,7.089842796325684],[1.4307936429977417,4.374627590179443,6.997923851013184],
[1.3358229398727417,5.774636745452881,6.293822288513184],[1.4307936429977417,4.374627590179443,6.997923851013184],[1.4307936429977417,5.774636745452881,6.200682640075684],
[1.4307936429977417,5.774636745452881,6.200682640075684],[1.4307936429977417,4.374627590179443,6.997923851013184],[1.5340651273727417,4.374627590179443,6.920897483825684],
[1.4307936429977417,5.774636745452881,6.200682640075684],[1.5340651273727417,4.374627590179443,6.920897483825684],[1.5340651273727417,5.774636745452881,6.122679710388184],
[1.5340651273727417,5.774636745452881,6.122679710388184],[1.5340651273727417,4.374627590179443,6.920897483825684],[1.6444166898727417,4.374627590179443,6.859740257263184],
[1.5340651273727417,5.774636745452881,6.122679710388184],[1.6444166898727417,4.374627590179443,6.859740257263184],[1.6444166898727417,5.774636745452881,6.060667991638184],
[1.6444166898727417,5.774636745452881,6.060667991638184],[1.6444166898727417,4.374627590179443,6.859740257263184],[1.7596510648727417,4.374627590179443,6.815428733825684],
[1.6444166898727417,5.774636745452881,6.060667991638184],[1.7596510648727417,4.374627590179443,6.815428733825684],[1.7596510648727417,5.774636745452881,6.015868186950684],
[1.7596510648727417,5.774636745452881,6.015868186950684],[1.7596510648727417,4.374627590179443,6.815428733825684],[1.8783034086227417,4.374627590179443,6.788573265075684],
[1.7596510648727417,5.774636745452881,6.015868186950684],[1.8783034086227417,4.374627590179443,6.788573265075684],[1.8783034086227417,5.774636745452881,5.988646507263184],
[1.8783034086227417,5.774636745452881,5.988646507263184],[1.8783034086227417,4.374627590179443,6.788573265075684],[1.9989088773727417,4.374627590179443,6.779540061950684],
[1.8783034086227417,5.774636745452881,5.988646507263184],[1.9989088773727417,4.374627590179443,6.779540061950684],[1.9989088773727417,5.774636745452881,5.979491233825684],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0219019651412964,3.3650808334350586,7.759030342102051],[1.0219019651412964,2.974630832672119,7.759030342102051],
[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0219019651412964,3.3650808334350586,7.759030342102051],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0219019651412964,4.374630928039551,7.759030342102051],[1.0219019651412964,3.3650808334350586,7.759030342102051],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0279616117477417,2.9746339321136475,7.718138694763184],[1.0638502836227417,2.9746339321136475,7.575926780700684],
[1.0279616117477417,4.374627590179443,7.718138694763184],[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.0638502836227417,4.374627590179443,7.575926780700684],
[1.0638502836227417,4.374627590179443,7.575926780700684],[1.0638502836227417,2.9746339321136475,7.575926780700684],[1.1134108304977417,2.9746339321136475,7.440062522888184],
[1.0638502836227417,4.374627590179443,7.575926780700684],[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1134108304977417,4.374627590179443,7.440062522888184],
[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1134108304977417,2.9746339321136475,7.440062522888184],[1.1759108304977417,2.9746339321136475,7.312499046325684],
[1.1134108304977417,4.374627590179443,7.440062522888184],[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.1759108304977417,4.374627590179443,7.312499046325684],
[1.1759108304977417,4.374627590179443,7.312499046325684],[1.1759108304977417,2.9746339321136475,7.312499046325684],[1.2503737211227417,2.9746339321136475,7.195189476013184],
[1.1759108304977417,4.374627590179443,7.312499046325684],[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.2503737211227417,4.374627590179443,7.195189476013184],
[1.2503737211227417,4.374627590179443,7.195189476013184],[1.2503737211227417,2.9746339321136475,7.195189476013184],[1.3358229398727417,2.9746339321136475,7.089842796325684],
[1.2503737211227417,4.374627590179443,7.195189476013184],[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.3358229398727417,4.374627590179443,7.089842796325684],
[1.3358229398727417,4.374627590179443,7.089842796325684],[1.3358229398727417,2.9746339321136475,7.089842796325684],[1.4307936429977417,2.9746339321136475,6.997923851013184],
[1.3358229398727417,4.374627590179443,7.089842796325684],[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.4307936429977417,4.374627590179443,6.997923851013184],
[1.4307936429977417,4.374627590179443,6.997923851013184],[1.4307936429977417,2.9746339321136475,6.997923851013184],[1.5340651273727417,2.9746339321136475,6.920897483825684],
[1.4307936429977417,4.374627590179443,6.997923851013184],[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.5340651273727417,4.374627590179443,6.920897483825684],
[1.5340651273727417,4.374627590179443,6.920897483825684],[1.5340651273727417,2.9746339321136475,6.920897483825684],[1.6444166898727417,2.9746339321136475,6.859740257263184],
[1.5340651273727417,4.374627590179443,6.920897483825684],[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.6444166898727417,4.374627590179443,6.859740257263184],
[1.6444166898727417,4.374627590179443,6.859740257263184],[1.6444166898727417,2.9746339321136475,6.859740257263184],[1.7596510648727417,2.9746339321136475,6.815428733825684],
[1.6444166898727417,4.374627590179443,6.859740257263184],[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.7596510648727417,4.374627590179443,6.815428733825684],
[1.7596510648727417,4.374627590179443,6.815428733825684],[1.7596510648727417,2.9746339321136475,6.815428733825684],[1.8783034086227417,2.9746339321136475,6.788573265075684],
[1.7596510648727417,4.374627590179443,6.815428733825684],[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.8783034086227417,4.374627590179443,6.788573265075684],
[1.8783034086227417,4.374627590179443,6.788573265075684],[1.8783034086227417,2.9746339321136475,6.788573265075684],[1.9989088773727417,2.9746339321136475,6.779540061950684],
[1.8783034086227417,4.374627590179443,6.788573265075684],[1.9989088773727417,2.9746339321136475,6.779540061950684],[1.9989088773727417,4.374627590179443,6.779540061950684],
[10.299447059631348,1.57462477684021,33.8375244140625],[6.781380653381348,1.57462477684021,30.9794921875],[6.781380653381348,0.77463698387146,29.5794677734375],
[6.781380653381348,0.77463698387146,29.5794677734375],[11.705208778381348,0.77463698387146,33.5794677734375],[11.694954872131348,0.8710572719573975,33.739990234375],
[11.694954872131348,0.8710572719573975,33.739990234375],[11.664193153381348,0.9660890102386475,33.88134765625],[11.613656044006348,1.0583131313323975,34.001708984375],
[11.613656044006348,1.0583131313323975,34.001708984375],[11.544075965881348,1.14640212059021,34.099365234375],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.456185340881348,1.2290894985198975,34.172607421875],[11.351693153381348,1.305124044418335,34.220703125],[11.231575965881348,1.3734376430511475,34.24267578125],
[11.231575965881348,1.3734376430511475,34.24267578125],[11.098031044006348,1.43302321434021,34.2384033203125],[10.952767372131348,1.4829957485198975,34.2078857421875],
[10.952767372131348,1.4829957485198975,34.2078857421875],[10.797982215881348,1.5226380825042725,34.1514892578125],[10.635872840881348,1.5513856410980225,34.0701904296875],
[10.635872840881348,1.5513856410980225,34.0701904296875],[10.468880653381348,1.568795919418335,33.9649658203125],[10.299447059631348,1.57462477684021,33.8375244140625],
[10.299447059631348,1.57462477684021,33.8375244140625],[6.781380653381348,0.77463698387146,29.5794677734375],[11.694954872131348,0.8710572719573975,33.739990234375],
[11.694954872131348,0.8710572719573975,33.739990234375],[11.613656044006348,1.0583131313323975,34.001708984375],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.456185340881348,1.2290894985198975,34.172607421875],[11.231575965881348,1.3734376430511475,34.24267578125],[10.952767372131348,1.4829957485198975,34.2078857421875],
[10.952767372131348,1.4829957485198975,34.2078857421875],[10.635872840881348,1.5513856410980225,34.0701904296875],[10.299447059631348,1.57462477684021,33.8375244140625],
[10.299447059631348,1.57462477684021,33.8375244140625],[11.694954872131348,0.8710572719573975,33.739990234375],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.456185340881348,1.2290894985198975,34.172607421875],[10.952767372131348,1.4829957485198975,34.2078857421875],[10.299447059631348,1.57462477684021,33.8375244140625],
[6.781380653381348,0.77463698387146,29.5794677734375],[6.781380653381348,0.7746522426605225,28.179443359375],[11.705208778381348,0.77463698387146,32.1795654296875],
[6.781380653381348,0.77463698387146,29.5794677734375],[11.705208778381348,0.77463698387146,32.1795654296875],[11.705208778381348,0.77463698387146,33.5794677734375],
[1.9989088773727417,4.374627590179443,31.779541015625],[1.9989088773727417,2.9746339321136475,31.779541015625],[5.325081825256348,2.9746339321136475,31.779541015625],
[1.9989088773727417,4.374627590179443,31.779541015625],[5.325081825256348,2.9746339321136475,31.779541015625],[5.325081825256348,4.374627590179443,31.779541015625],
[10.153695106506348,1.57462477684021,29.5191650390625],[10.151253700256348,2.9746339321136475,28.7171630859375],[10.300423622131348,2.9746339321136475,28.83837890625],
[10.153695106506348,1.57462477684021,29.5191650390625],[10.300423622131348,2.9746339321136475,28.83837890625],[10.299447059631348,1.57462477684021,29.6375732421875],
[5.325081825256348,2.9746339321136475,31.779541015625],[1.9989088773727417,2.9746339321136475,31.779541015625],[1.9989088773727417,1.57462477684021,30.9794921875],
[1.9989088773727417,1.57462477684021,30.9794921875],[6.781380653381348,1.57462477684021,30.9794921875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[1.9989088773727417,1.57462477684021,30.9794921875],[6.781380653381348,1.7102296352386475,31.0570068359375],[5.325081825256348,2.9746339321136475,31.779541015625],
[11.705208778381348,6.574624538421631,33.5794677734375],[6.781380653381348,6.574624538421631,29.5794677734375],[6.781380653381348,5.774636745452881,30.9794921875],
[6.781380653381348,5.774636745452881,30.9794921875],[10.299447059631348,5.774636745452881,33.8375244140625],[10.468880653381348,5.780465602874756,33.9649658203125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.635872840881348,5.797875881195068,34.0701904296875],[10.797982215881348,5.826623439788818,34.1514892578125],
[10.797982215881348,5.826623439788818,34.1514892578125],[10.952767372131348,5.866265773773193,34.2078857421875],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.231575965881348,5.975823879241943,34.24267578125],[11.351693153381348,6.044137477874756,34.220703125],
[11.351693153381348,6.044137477874756,34.220703125],[11.456185340881348,6.120187282562256,34.172607421875],[11.544075965881348,6.202859401702881,34.099365234375],
[11.544075965881348,6.202859401702881,34.099365234375],[11.613656044006348,6.290948390960693,34.001708984375],[11.664193153381348,6.383172512054443,33.88134765625],
[11.664193153381348,6.383172512054443,33.88134765625],[11.694954872131348,6.478204250335693,33.739990234375],[11.705208778381348,6.574624538421631,33.5794677734375],
[11.705208778381348,6.574624538421631,33.5794677734375],[6.781380653381348,5.774636745452881,30.9794921875],[10.468880653381348,5.780465602874756,33.9649658203125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.797982215881348,5.826623439788818,34.1514892578125],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.351693153381348,6.044137477874756,34.220703125],[11.544075965881348,6.202859401702881,34.099365234375],
[11.544075965881348,6.202859401702881,34.099365234375],[11.664193153381348,6.383172512054443,33.88134765625],[11.705208778381348,6.574624538421631,33.5794677734375],
[11.705208778381348,6.574624538421631,33.5794677734375],[10.468880653381348,5.780465602874756,33.9649658203125],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.544075965881348,6.202859401702881,34.099365234375],[11.705208778381348,6.574624538421631,33.5794677734375],
[11.705208778381348,2.9746339321136475,31.8887939453125],[11.705208778381348,2.9746339321136475,32.1795654296875],[11.705208778381348,0.77463698387146,32.1795654296875],
[7.911507606506348,2.9746339321136475,32.69775390625],[7.764779090881348,2.9746339321136475,32.5870361328125],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.764779090881348,2.9746339321136475,32.5870361328125],[7.598763465881348,2.9746339321136475,32.47802734375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.598763465881348,2.9746339321136475,32.47802734375],[7.416146278381348,2.9746339321136475,32.3721923828125],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.416146278381348,2.9746339321136475,32.3721923828125],[7.219613075256348,2.9746339321136475,32.27099609375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.219613075256348,2.9746339321136475,32.27099609375],[7.011849403381348,2.9746339321136475,32.1761474609375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[7.011849403381348,2.9746339321136475,32.1761474609375],[6.795784950256348,2.9746339321136475,32.0888671875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.795784950256348,2.9746339321136475,32.0888671875],[6.575081825256348,2.9746339321136475,32.010498046875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.575081825256348,2.9746339321136475,32.010498046875],[6.352425575256348,2.9746339321136475,31.9420166015625],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.352425575256348,2.9746339321136475,31.9420166015625],[6.131234169006348,2.9746339321136475,31.8846435546875],[6.781380653381348,1.7102296352386475,31.0570068359375],
[6.131234169006348,2.9746339321136475,31.8846435546875],[5.914925575256348,2.9746339321136475,31.8392333984375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.914925575256348,2.9746339321136475,31.8392333984375],[5.706429481506348,2.9746339321136475,31.80615234375],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.706429481506348,2.9746339321136475,31.80615234375],[5.508675575256348,2.9746339321136475,31.7862548828125],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.508675575256348,2.9746339321136475,31.7862548828125],[5.325081825256348,2.9746339321136475,31.779541015625],[6.781380653381348,1.7102296352386475,31.0570068359375],
[5.325081825256348,4.374627590179443,31.779541015625],[5.508675575256348,4.374627590179443,31.7862548828125],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.508675575256348,4.374627590179443,31.7862548828125],[5.706429481506348,4.374627590179443,31.80615234375],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.706429481506348,4.374627590179443,31.80615234375],[5.914925575256348,4.374627590179443,31.8392333984375],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.914925575256348,4.374627590179443,31.8392333984375],[6.131234169006348,4.374627590179443,31.8846435546875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.131234169006348,4.374627590179443,31.8846435546875],[6.352425575256348,4.374627590179443,31.9420166015625],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.352425575256348,4.374627590179443,31.9420166015625],[6.575081825256348,4.374627590179443,32.010498046875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.575081825256348,4.374627590179443,32.010498046875],[6.795784950256348,4.374627590179443,32.0888671875],[6.781380653381348,5.639031887054443,31.0570068359375],
[6.795784950256348,4.374627590179443,32.0888671875],[7.011849403381348,4.374627590179443,32.1761474609375],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.011849403381348,4.374627590179443,32.1761474609375],[7.219613075256348,4.374627590179443,32.27099609375],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.219613075256348,4.374627590179443,32.27099609375],[7.416146278381348,4.374627590179443,32.3721923828125],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.416146278381348,4.374627590179443,32.3721923828125],[7.598763465881348,4.374627590179443,32.47802734375],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.598763465881348,4.374627590179443,32.47802734375],[7.764779090881348,4.374627590179443,32.5870361328125],[6.781380653381348,5.639031887054443,31.0570068359375],
[7.764779090881348,4.374627590179443,32.5870361328125],[7.911507606506348,4.374627590179443,32.69775390625],[6.781380653381348,5.639031887054443,31.0570068359375],
[5.325081825256348,4.374627590179443,31.779541015625],[5.325081825256348,2.9746339321136475,31.779541015625],[5.508675575256348,2.9746339321136475,31.7862548828125],
[5.325081825256348,4.374627590179443,31.779541015625],[5.508675575256348,2.9746339321136475,31.7862548828125],[5.508675575256348,4.374627590179443,31.7862548828125],
[5.508675575256348,4.374627590179443,31.7862548828125],[5.508675575256348,2.9746339321136475,31.7862548828125],[5.706429481506348,2.9746339321136475,31.80615234375],
[5.508675575256348,4.374627590179443,31.7862548828125],[5.706429481506348,2.9746339321136475,31.80615234375],[5.706429481506348,4.374627590179443,31.80615234375],
[5.706429481506348,4.374627590179443,31.80615234375],[5.706429481506348,2.9746339321136475,31.80615234375],[5.914925575256348,2.9746339321136475,31.8392333984375],
[5.706429481506348,4.374627590179443,31.80615234375],[5.914925575256348,2.9746339321136475,31.8392333984375],[5.914925575256348,4.374627590179443,31.8392333984375],
[5.914925575256348,4.374627590179443,31.8392333984375],[5.914925575256348,2.9746339321136475,31.8392333984375],[6.131234169006348,2.9746339321136475,31.8846435546875],
[5.914925575256348,4.374627590179443,31.8392333984375],[6.131234169006348,2.9746339321136475,31.8846435546875],[6.131234169006348,4.374627590179443,31.8846435546875],
[6.131234169006348,4.374627590179443,31.8846435546875],[6.131234169006348,2.9746339321136475,31.8846435546875],[6.352425575256348,2.9746339321136475,31.9420166015625],
[6.131234169006348,4.374627590179443,31.8846435546875],[6.352425575256348,2.9746339321136475,31.9420166015625],[6.352425575256348,4.374627590179443,31.9420166015625],
[6.352425575256348,4.374627590179443,31.9420166015625],[6.352425575256348,2.9746339321136475,31.9420166015625],[6.575081825256348,2.9746339321136475,32.010498046875],
[6.352425575256348,4.374627590179443,31.9420166015625],[6.575081825256348,2.9746339321136475,32.010498046875],[6.575081825256348,4.374627590179443,32.010498046875],
[6.575081825256348,4.374627590179443,32.010498046875],[6.575081825256348,2.9746339321136475,32.010498046875],[6.795784950256348,2.9746339321136475,32.0888671875],
[6.575081825256348,4.374627590179443,32.010498046875],[6.795784950256348,2.9746339321136475,32.0888671875],[6.795784950256348,4.374627590179443,32.0888671875],
[6.795784950256348,4.374627590179443,32.0888671875],[6.795784950256348,2.9746339321136475,32.0888671875],[7.011849403381348,2.9746339321136475,32.1761474609375],
[6.795784950256348,4.374627590179443,32.0888671875],[7.011849403381348,2.9746339321136475,32.1761474609375],[7.011849403381348,4.374627590179443,32.1761474609375],
[7.011849403381348,4.374627590179443,32.1761474609375],[7.011849403381348,2.9746339321136475,32.1761474609375],[7.219613075256348,2.9746339321136475,32.27099609375],
[7.011849403381348,4.374627590179443,32.1761474609375],[7.219613075256348,2.9746339321136475,32.27099609375],[7.219613075256348,4.374627590179443,32.27099609375],
[7.219613075256348,4.374627590179443,32.27099609375],[7.219613075256348,2.9746339321136475,32.27099609375],[7.416146278381348,2.9746339321136475,32.3721923828125],
[7.219613075256348,4.374627590179443,32.27099609375],[7.416146278381348,2.9746339321136475,32.3721923828125],[7.416146278381348,4.374627590179443,32.3721923828125],
[7.416146278381348,4.374627590179443,32.3721923828125],[7.416146278381348,2.9746339321136475,32.3721923828125],[7.598763465881348,2.9746339321136475,32.47802734375],
[7.416146278381348,4.374627590179443,32.3721923828125],[7.598763465881348,2.9746339321136475,32.47802734375],[7.598763465881348,4.374627590179443,32.47802734375],
[7.598763465881348,4.374627590179443,32.47802734375],[7.598763465881348,2.9746339321136475,32.47802734375],[7.764779090881348,2.9746339321136475,32.5870361328125],
[7.598763465881348,4.374627590179443,32.47802734375],[7.764779090881348,2.9746339321136475,32.5870361328125],[7.764779090881348,4.374627590179443,32.5870361328125],
[7.764779090881348,4.374627590179443,32.5870361328125],[7.764779090881348,2.9746339321136475,32.5870361328125],[7.911507606506348,2.9746339321136475,32.69775390625],
[7.764779090881348,4.374627590179443,32.5870361328125],[7.911507606506348,2.9746339321136475,32.69775390625],[7.911507606506348,4.374627590179443,32.69775390625],
[11.705208778381348,6.574624538421631,33.5794677734375],[11.705208778381348,4.374627590179443,33.8702392578125],[11.705208778381348,4.374627590179443,33.5794677734375],
[10.300423622131348,4.374627590179443,34.6383056640625],[10.300423622131348,2.9746339321136475,34.6383056640625],[10.469613075256348,2.9746339321136475,34.761962890625],
[10.300423622131348,4.374627590179443,34.6383056640625],[10.469613075256348,2.9746339321136475,34.761962890625],[10.469613075256348,4.374627590179443,34.761962890625],
[10.469613075256348,4.374627590179443,34.761962890625],[10.469613075256348,2.9746339321136475,34.761962890625],[10.636605262756348,2.9746339321136475,34.85595703125],
[10.469613075256348,4.374627590179443,34.761962890625],[10.636605262756348,2.9746339321136475,34.85595703125],[10.636605262756348,4.374627590179443,34.85595703125],
[10.636605262756348,4.374627590179443,34.85595703125],[10.636605262756348,2.9746339321136475,34.85595703125],[10.798470497131348,2.9746339321136475,34.9189453125],
[10.636605262756348,4.374627590179443,34.85595703125],[10.798470497131348,2.9746339321136475,34.9189453125],[10.798470497131348,4.374627590179443,34.9189453125],
[10.798470497131348,4.374627590179443,34.9189453125],[10.798470497131348,2.9746339321136475,34.9189453125],[10.953255653381348,2.9746339321136475,34.949951171875],
[10.798470497131348,4.374627590179443,34.9189453125],[10.953255653381348,2.9746339321136475,34.949951171875],[10.953255653381348,4.374627590179443,34.949951171875],
[10.953255653381348,4.374627590179443,34.949951171875],[10.953255653381348,2.9746339321136475,34.949951171875],[11.098275184631348,2.9746339321136475,34.9486083984375],
[10.953255653381348,4.374627590179443,34.949951171875],[11.098275184631348,2.9746339321136475,34.9486083984375],[11.098275184631348,4.374627590179443,34.9486083984375],
[11.098275184631348,4.374627590179443,34.9486083984375],[11.098275184631348,2.9746339321136475,34.9486083984375],[11.231820106506348,2.9746339321136475,34.9149169921875],
[11.098275184631348,4.374627590179443,34.9486083984375],[11.231820106506348,2.9746339321136475,34.9149169921875],[11.231820106506348,4.374627590179443,34.9149169921875],
[11.231820106506348,4.374627590179443,34.9149169921875],[11.231820106506348,2.9746339321136475,34.9149169921875],[11.351937294006348,2.9746339321136475,34.849365234375],
[11.231820106506348,4.374627590179443,34.9149169921875],[11.351937294006348,2.9746339321136475,34.849365234375],[11.351937294006348,4.374627590179443,34.849365234375],
[11.351937294006348,4.374627590179443,34.849365234375],[11.351937294006348,2.9746339321136475,34.849365234375],[11.456429481506348,2.9746339321136475,34.7528076171875],
[11.351937294006348,4.374627590179443,34.849365234375],[11.456429481506348,2.9746339321136475,34.7528076171875],[11.456429481506348,4.374627590179443,34.7528076171875],
[11.456429481506348,4.374627590179443,34.7528076171875],[11.456429481506348,2.9746339321136475,34.7528076171875],[11.544320106506348,2.9746339321136475,34.6268310546875],
[11.456429481506348,4.374627590179443,34.7528076171875],[11.544320106506348,2.9746339321136475,34.6268310546875],[11.544320106506348,4.374627590179443,34.6268310546875],
[11.544320106506348,4.374627590179443,34.6268310546875],[11.544320106506348,2.9746339321136475,34.6268310546875],[11.613900184631348,2.9746339321136475,34.47314453125],
[11.544320106506348,4.374627590179443,34.6268310546875],[11.613900184631348,2.9746339321136475,34.47314453125],[11.613900184631348,4.374627590179443,34.47314453125],
[11.613900184631348,4.374627590179443,34.47314453125],[11.613900184631348,2.9746339321136475,34.47314453125],[11.664193153381348,2.9746339321136475,34.2940673828125],
[11.613900184631348,4.374627590179443,34.47314453125],[11.664193153381348,2.9746339321136475,34.2940673828125],[11.664193153381348,4.374627590179443,34.2940673828125],
[11.664193153381348,4.374627590179443,34.2940673828125],[11.664193153381348,2.9746339321136475,34.2940673828125],[11.694954872131348,2.9746339321136475,34.092041015625],
[11.664193153381348,4.374627590179443,34.2940673828125],[11.694954872131348,2.9746339321136475,34.092041015625],[11.694954872131348,4.374627590179443,34.092041015625],
[11.694954872131348,4.374627590179443,34.092041015625],[11.694954872131348,2.9746339321136475,34.092041015625],[11.705208778381348,2.9746339321136475,33.8702392578125],
[11.694954872131348,4.374627590179443,34.092041015625],[11.705208778381348,2.9746339321136475,33.8702392578125],[11.705208778381348,4.374627590179443,33.8702392578125],
[10.299447059631348,5.774636745452881,33.8375244140625],[10.300423622131348,4.374627590179443,34.6383056640625],[10.469613075256348,4.374627590179443,34.761962890625],
[10.299447059631348,5.774636745452881,33.8375244140625],[10.469613075256348,4.374627590179443,34.761962890625],[10.468880653381348,5.780465602874756,33.9649658203125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.469613075256348,4.374627590179443,34.761962890625],[10.636605262756348,4.374627590179443,34.85595703125],
[10.468880653381348,5.780465602874756,33.9649658203125],[10.636605262756348,4.374627590179443,34.85595703125],[10.635872840881348,5.797875881195068,34.0701904296875],
[10.635872840881348,5.797875881195068,34.0701904296875],[10.636605262756348,4.374627590179443,34.85595703125],[10.798470497131348,4.374627590179443,34.9189453125],
[10.635872840881348,5.797875881195068,34.0701904296875],[10.798470497131348,4.374627590179443,34.9189453125],[10.797982215881348,5.826623439788818,34.1514892578125],
[10.797982215881348,5.826623439788818,34.1514892578125],[10.798470497131348,4.374627590179443,34.9189453125],[10.953255653381348,4.374627590179443,34.949951171875],
[10.797982215881348,5.826623439788818,34.1514892578125],[10.953255653381348,4.374627590179443,34.949951171875],[10.952767372131348,5.866265773773193,34.2078857421875],
[10.952767372131348,5.866265773773193,34.2078857421875],[10.953255653381348,4.374627590179443,34.949951171875],[11.098275184631348,4.374627590179443,34.9486083984375],
[10.952767372131348,5.866265773773193,34.2078857421875],[11.098275184631348,4.374627590179443,34.9486083984375],[11.098031044006348,5.916238307952881,34.2384033203125],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.098275184631348,4.374627590179443,34.9486083984375],[11.231820106506348,4.374627590179443,34.9149169921875],
[11.098031044006348,5.916238307952881,34.2384033203125],[11.231820106506348,4.374627590179443,34.9149169921875],[11.231575965881348,5.975823879241943,34.24267578125],
[11.231575965881348,5.975823879241943,34.24267578125],[11.231820106506348,4.374627590179443,34.9149169921875],[11.351937294006348,4.374627590179443,34.849365234375],
[11.231575965881348,5.975823879241943,34.24267578125],[11.351937294006348,4.374627590179443,34.849365234375],[11.351693153381348,6.044137477874756,34.220703125],
[11.351693153381348,6.044137477874756,34.220703125],[11.351937294006348,4.374627590179443,34.849365234375],[11.456429481506348,4.374627590179443,34.7528076171875],
[11.351693153381348,6.044137477874756,34.220703125],[11.456429481506348,4.374627590179443,34.7528076171875],[11.456185340881348,6.120187282562256,34.172607421875],
[11.456185340881348,6.120187282562256,34.172607421875],[11.456429481506348,4.374627590179443,34.7528076171875],[11.544320106506348,4.374627590179443,34.6268310546875],
[11.456185340881348,6.120187282562256,34.172607421875],[11.544320106506348,4.374627590179443,34.6268310546875],[11.544075965881348,6.202859401702881,34.099365234375],
[11.544075965881348,6.202859401702881,34.099365234375],[11.544320106506348,4.374627590179443,34.6268310546875],[11.613900184631348,4.374627590179443,34.47314453125],
[11.544075965881348,6.202859401702881,34.099365234375],[11.613900184631348,4.374627590179443,34.47314453125],[11.613656044006348,6.290948390960693,34.001708984375],
[11.613656044006348,6.290948390960693,34.001708984375],[11.613900184631348,4.374627590179443,34.47314453125],[11.664193153381348,4.374627590179443,34.2940673828125],
[11.613656044006348,6.290948390960693,34.001708984375],[11.664193153381348,4.374627590179443,34.2940673828125],[11.664193153381348,6.383172512054443,33.88134765625],
[11.664193153381348,6.383172512054443,33.88134765625],[11.664193153381348,4.374627590179443,34.2940673828125],[11.694954872131348,4.374627590179443,34.092041015625],
[11.664193153381348,6.383172512054443,33.88134765625],[11.694954872131348,4.374627590179443,34.092041015625],[11.694954872131348,6.478204250335693,33.739990234375],
[11.694954872131348,6.478204250335693,33.739990234375],[11.694954872131348,4.374627590179443,34.092041015625],[11.705208778381348,4.374627590179443,33.8702392578125],
[11.694954872131348,6.478204250335693,33.739990234375],[11.705208778381348,4.374627590179443,33.8702392578125],[11.705208778381348,6.574624538421631,33.5794677734375],
[10.300423622131348,4.374627590179443,28.83837890625],[10.299447059631348,5.774636745452881,29.6375732421875],[10.468880653381348,5.780465602874756,29.785400390625],
[10.300423622131348,4.374627590179443,28.83837890625],[10.468880653381348,5.780465602874756,29.785400390625],[10.469613075256348,4.374627590179443,28.9898681640625],
[10.469613075256348,4.374627590179443,28.9898681640625],[10.468880653381348,5.780465602874756,29.785400390625],[10.635872840881348,5.797875881195068,29.9515380859375],
[10.469613075256348,4.374627590179443,28.9898681640625],[10.635872840881348,5.797875881195068,29.9515380859375],[10.636605262756348,4.374627590179443,29.1668701171875],
[10.636605262756348,4.374627590179443,29.1668701171875],[10.635872840881348,5.797875881195068,29.9515380859375],[10.797982215881348,5.826623439788818,30.1334228515625],
[10.636605262756348,4.374627590179443,29.1668701171875],[10.797982215881348,5.826623439788818,30.1334228515625],[10.798470497131348,4.374627590179443,29.3670654296875],
[10.798470497131348,4.374627590179443,29.3670654296875],[10.797982215881348,5.826623439788818,30.1334228515625],[10.952767372131348,5.866265773773193,30.32861328125],
[10.798470497131348,4.374627590179443,29.3670654296875],[10.952767372131348,5.866265773773193,30.32861328125],[10.953255653381348,4.374627590179443,29.58740234375],
[10.953255653381348,4.374627590179443,29.58740234375],[10.952767372131348,5.866265773773193,30.32861328125],[11.098031044006348,5.916238307952881,30.5340576171875],
[10.953255653381348,4.374627590179443,29.58740234375],[11.098031044006348,5.916238307952881,30.5340576171875],[11.098275184631348,4.374627590179443,29.8245849609375],
[11.098275184631348,4.374627590179443,29.8245849609375],[11.098031044006348,5.916238307952881,30.5340576171875],[11.231575965881348,5.975823879241943,30.7469482421875],
[11.098275184631348,4.374627590179443,29.8245849609375],[11.231575965881348,5.975823879241943,30.7469482421875],[11.231820106506348,4.374627590179443,30.0751953125],
[11.231820106506348,4.374627590179443,30.0751953125],[11.231575965881348,5.975823879241943,30.7469482421875],[11.351693153381348,6.044137477874756,30.9639892578125],
[11.231820106506348,4.374627590179443,30.0751953125],[11.351693153381348,6.044137477874756,30.9639892578125],[11.351937294006348,4.374627590179443,30.335693359375],
[11.351937294006348,4.374627590179443,30.335693359375],[11.351693153381348,6.044137477874756,30.9639892578125],[11.456185340881348,6.120172023773193,31.18212890625],
[11.351937294006348,4.374627590179443,30.335693359375],[11.456185340881348,6.120172023773193,31.18212890625],[11.456429481506348,4.374627590179443,30.6021728515625],
[11.456429481506348,4.374627590179443,30.6021728515625],[11.456185340881348,6.120172023773193,31.18212890625],[11.544075965881348,6.202844142913818,31.3980712890625],
[11.456429481506348,4.374627590179443,30.6021728515625],[11.544075965881348,6.202844142913818,31.3980712890625],[11.544320106506348,4.374627590179443,30.8707275390625],
[11.544320106506348,4.374627590179443,30.8707275390625],[11.544075965881348,6.202844142913818,31.3980712890625],[11.613656044006348,6.290948390960693,31.60888671875],
[11.544320106506348,4.374627590179443,30.8707275390625],[11.613656044006348,6.290948390960693,31.60888671875],[11.613900184631348,4.374627590179443,31.1375732421875],
[11.613900184631348,4.374627590179443,31.1375732421875],[11.613656044006348,6.290948390960693,31.60888671875],[11.664193153381348,6.383172512054443,31.811279296875],
[11.613900184631348,4.374627590179443,31.1375732421875],[11.664193153381348,6.383172512054443,31.811279296875],[11.664193153381348,4.374627590179443,31.398681640625],
[11.664193153381348,4.374627590179443,31.398681640625],[11.664193153381348,6.383172512054443,31.811279296875],[11.694954872131348,6.478204250335693,32.00244140625],
[11.664193153381348,4.374627590179443,31.398681640625],[11.694954872131348,6.478204250335693,32.00244140625],[11.694954872131348,4.374627590179443,31.6502685546875],
[11.694954872131348,4.374627590179443,31.6502685546875],[11.694954872131348,6.478204250335693,32.00244140625],[11.705208778381348,6.574624538421631,32.1795654296875],
[11.694954872131348,4.374627590179443,31.6502685546875],[11.705208778381348,6.574624538421631,32.1795654296875],[11.705208778381348,4.374627590179443,31.8887939453125],
[10.300423622131348,2.9746339321136475,34.6383056640625],[10.299447059631348,1.57462477684021,33.8375244140625],[10.468880653381348,1.568795919418335,33.9649658203125],
[10.300423622131348,2.9746339321136475,34.6383056640625],[10.468880653381348,1.568795919418335,33.9649658203125],[10.469613075256348,2.9746339321136475,34.761962890625],
[10.469613075256348,2.9746339321136475,34.761962890625],[10.468880653381348,1.568795919418335,33.9649658203125],[10.635872840881348,1.5513856410980225,34.0701904296875],
[10.469613075256348,2.9746339321136475,34.761962890625],[10.635872840881348,1.5513856410980225,34.0701904296875],[10.636605262756348,2.9746339321136475,34.85595703125],
[10.636605262756348,2.9746339321136475,34.85595703125],[10.635872840881348,1.5513856410980225,34.0701904296875],[10.797982215881348,1.5226380825042725,34.1514892578125],
[10.636605262756348,2.9746339321136475,34.85595703125],[10.797982215881348,1.5226380825042725,34.1514892578125],[10.798470497131348,2.9746339321136475,34.9189453125],
[10.798470497131348,2.9746339321136475,34.9189453125],[10.797982215881348,1.5226380825042725,34.1514892578125],[10.952767372131348,1.4829957485198975,34.2078857421875],
[10.798470497131348,2.9746339321136475,34.9189453125],[10.952767372131348,1.4829957485198975,34.2078857421875],[10.953255653381348,2.9746339321136475,34.949951171875],
[10.953255653381348,2.9746339321136475,34.949951171875],[10.952767372131348,1.4829957485198975,34.2078857421875],[11.098031044006348,1.43302321434021,34.2384033203125],
[10.953255653381348,2.9746339321136475,34.949951171875],[11.098031044006348,1.43302321434021,34.2384033203125],[11.098275184631348,2.9746339321136475,34.9486083984375],
[11.098275184631348,2.9746339321136475,34.9486083984375],[11.098031044006348,1.43302321434021,34.2384033203125],[11.231575965881348,1.3734376430511475,34.24267578125],
[11.098275184631348,2.9746339321136475,34.9486083984375],[11.231575965881348,1.3734376430511475,34.24267578125],[11.231820106506348,2.9746339321136475,34.9149169921875],
[11.231820106506348,2.9746339321136475,34.9149169921875],[11.231575965881348,1.3734376430511475,34.24267578125],[11.351693153381348,1.305124044418335,34.220703125],
[11.231820106506348,2.9746339321136475,34.9149169921875],[11.351693153381348,1.305124044418335,34.220703125],[11.351937294006348,2.9746339321136475,34.849365234375],
[11.351937294006348,2.9746339321136475,34.849365234375],[11.351693153381348,1.305124044418335,34.220703125],[11.456185340881348,1.2290894985198975,34.172607421875],
[11.351937294006348,2.9746339321136475,34.849365234375],[11.456185340881348,1.2290894985198975,34.172607421875],[11.456429481506348,2.9746339321136475,34.7528076171875],
[11.456429481506348,2.9746339321136475,34.7528076171875],[11.456185340881348,1.2290894985198975,34.172607421875],[11.544075965881348,1.14640212059021,34.099365234375],
[11.456429481506348,2.9746339321136475,34.7528076171875],[11.544075965881348,1.14640212059021,34.099365234375],[11.544320106506348,2.9746339321136475,34.6268310546875],
[11.544320106506348,2.9746339321136475,34.6268310546875],[11.544075965881348,1.14640212059021,34.099365234375],[11.613656044006348,1.0583131313323975,34.001708984375],
[11.544320106506348,2.9746339321136475,34.6268310546875],[11.613656044006348,1.0583131313323975,34.001708984375],[11.613900184631348,2.9746339321136475,34.47314453125],
[11.613900184631348,2.9746339321136475,34.47314453125],[11.613656044006348,1.0583131313323975,34.001708984375],[11.664193153381348,0.9660890102386475,33.88134765625],
[11.613900184631348,2.9746339321136475,34.47314453125],[11.664193153381348,0.9660890102386475,33.88134765625],[11.664193153381348,2.9746339321136475,34.2940673828125],
[11.664193153381348,2.9746339321136475,34.2940673828125],[11.664193153381348,0.9660890102386475,33.88134765625],[11.694954872131348,0.8710572719573975,33.739990234375],
[11.664193153381348,2.9746339321136475,34.2940673828125],[11.694954872131348,0.8710572719573975,33.739990234375],[11.694954872131348,2.9746339321136475,34.092041015625],
[11.694954872131348,2.9746339321136475,34.092041015625],[11.694954872131348,0.8710572719573975,33.739990234375],[11.705208778381348,0.77463698387146,33.5794677734375],
[11.694954872131348,2.9746339321136475,34.092041015625],[11.705208778381348,0.77463698387146,33.5794677734375],[11.705208778381348,2.9746339321136475,33.8702392578125],
[10.299447059631348,1.57462477684021,29.6375732421875],[10.300423622131348,2.9746339321136475,28.83837890625],[10.469613075256348,2.9746339321136475,28.9898681640625],
[10.299447059631348,1.57462477684021,29.6375732421875],[10.469613075256348,2.9746339321136475,28.9898681640625],[10.468880653381348,1.568795919418335,29.785400390625],
[10.468880653381348,1.568795919418335,29.785400390625],[10.469613075256348,2.9746339321136475,28.9898681640625],[10.636605262756348,2.9746339321136475,29.1668701171875],
[10.468880653381348,1.568795919418335,29.785400390625],[10.636605262756348,2.9746339321136475,29.1668701171875],[10.635872840881348,1.5513856410980225,29.9515380859375],
[10.635872840881348,1.5513856410980225,29.9515380859375],[10.636605262756348,2.9746339321136475,29.1668701171875],[10.798470497131348,2.9746339321136475,29.3670654296875],
[10.635872840881348,1.5513856410980225,29.9515380859375],[10.798470497131348,2.9746339321136475,29.3670654296875],[10.797982215881348,1.5226380825042725,30.1334228515625],
[10.797982215881348,1.5226380825042725,30.1334228515625],[10.798470497131348,2.9746339321136475,29.3670654296875],[10.953255653381348,2.9746339321136475,29.58740234375],
[10.797982215881348,1.5226380825042725,30.1334228515625],[10.953255653381348,2.9746339321136475,29.58740234375],[10.952767372131348,1.4829957485198975,30.32861328125],
[10.952767372131348,1.4829957485198975,30.32861328125],[10.953255653381348,2.9746339321136475,29.58740234375],[11.098275184631348,2.9746339321136475,29.8245849609375],
[10.952767372131348,1.4829957485198975,30.32861328125],[11.098275184631348,2.9746339321136475,29.8245849609375],[11.098031044006348,1.43302321434021,30.5340576171875],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.098275184631348,2.9746339321136475,29.8245849609375],[11.231820106506348,2.9746339321136475,30.0751953125],
[11.098031044006348,1.43302321434021,30.5340576171875],[11.231820106506348,2.9746339321136475,30.0751953125],[11.231575965881348,1.3734376430511475,30.7469482421875],
[11.231575965881348,1.3734376430511475,30.7469482421875],[11.231820106506348,2.9746339321136475,30.0751953125],[11.351937294006348,2.9746339321136475,30.335693359375],
[11.231575965881348,1.3734376430511475,30.7469482421875],[11.351937294006348,2.9746339321136475,30.335693359375],[11.351693153381348,1.305124044418335,30.9639892578125],
[11.351693153381348,1.305124044418335,30.9639892578125],[11.351937294006348,2.9746339321136475,30.335693359375],[11.456429481506348,2.9746339321136475,30.6021728515625],
[11.351693153381348,1.305124044418335,30.9639892578125],[11.456429481506348,2.9746339321136475,30.6021728515625],[11.456185340881348,1.2290894985198975,31.18212890625],
[11.456185340881348,1.2290894985198975,31.18212890625],[11.456429481506348,2.9746339321136475,30.6021728515625],[11.544320106506348,2.9746339321136475,30.8707275390625],
[11.456185340881348,1.2290894985198975,31.18212890625],[11.544320106506348,2.9746339321136475,30.8707275390625],[11.544075965881348,1.1464173793792725,31.3980712890625],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.544320106506348,2.9746339321136475,30.8707275390625],[11.613900184631348,2.9746339321136475,31.1375732421875],
[11.544075965881348,1.1464173793792725,31.3980712890625],[11.613900184631348,2.9746339321136475,31.1375732421875],[11.613656044006348,1.0583131313323975,31.60888671875],
[11.613656044006348,1.0583131313323975,31.60888671875],[11.613900184631348,2.9746339321136475,31.1375732421875],[11.664193153381348,2.9746339321136475,31.398681640625],
[11.613656044006348,1.0583131313323975,31.60888671875],[11.664193153381348,2.9746339321136475,31.398681640625],[11.664193153381348,0.9660890102386475,31.811279296875],
[11.664193153381348,0.9660890102386475,31.811279296875],[11.664193153381348,2.9746339321136475,31.398681640625],[11.694954872131348,2.9746339321136475,31.6502685546875],
[11.664193153381348,0.9660890102386475,31.811279296875],[11.694954872131348,2.9746339321136475,31.6502685546875],[11.694954872131348,0.8710572719573975,32.00244140625],
[11.694954872131348,0.8710572719573975,32.00244140625],[11.694954872131348,2.9746339321136475,31.6502685546875],[11.705208778381348,2.9746339321136475,31.8887939453125],
[11.694954872131348,0.8710572719573975,32.00244140625],[11.705208778381348,2.9746339321136475,31.8887939453125],[11.705208778381348,0.77463698387146,32.1795654296875],
[10.300423622131348,2.9746339321136475,28.83837890625],[10.300423622131348,4.374627590179443,28.83837890625],[10.469613075256348,4.374627590179443,28.9898681640625],
[10.300423622131348,2.9746339321136475,28.83837890625],[10.469613075256348,4.374627590179443,28.9898681640625],[10.469613075256348,2.9746339321136475,28.9898681640625],
[10.469613075256348,2.9746339321136475,28.9898681640625],[10.469613075256348,4.374627590179443,28.9898681640625],[10.636605262756348,4.374627590179443,29.1668701171875],
[10.469613075256348,2.9746339321136475,28.9898681640625],[10.636605262756348,4.374627590179443,29.1668701171875],[10.636605262756348,2.9746339321136475,29.1668701171875],
[10.636605262756348,2.9746339321136475,29.1668701171875],[10.636605262756348,4.374627590179443,29.1668701171875],[10.798470497131348,4.374627590179443,29.3670654296875],
[10.636605262756348,2.9746339321136475,29.1668701171875],[10.798470497131348,4.374627590179443,29.3670654296875],[10.798470497131348,2.9746339321136475,29.3670654296875],
[10.798470497131348,2.9746339321136475,29.3670654296875],[10.798470497131348,4.374627590179443,29.3670654296875],[10.953255653381348,4.374627590179443,29.58740234375],
[10.798470497131348,2.9746339321136475,29.3670654296875],[10.953255653381348,4.374627590179443,29.58740234375],[10.953255653381348,2.9746339321136475,29.58740234375],
[10.953255653381348,2.9746339321136475,29.58740234375],[10.953255653381348,4.374627590179443,29.58740234375],[11.098275184631348,4.374627590179443,29.8245849609375],
[10.953255653381348,2.9746339321136475,29.58740234375],[11.098275184631348,4.374627590179443,29.8245849609375],[11.098275184631348,2.9746339321136475,29.8245849609375],
[11.098275184631348,2.9746339321136475,29.8245849609375],[11.098275184631348,4.374627590179443,29.8245849609375],[11.231820106506348,4.374627590179443,30.0751953125],
[11.098275184631348,2.9746339321136475,29.8245849609375],[11.231820106506348,4.374627590179443,30.0751953125],[11.231820106506348,2.9746339321136475,30.0751953125],
[11.231820106506348,2.9746339321136475,30.0751953125],[11.231820106506348,4.374627590179443,30.0751953125],[11.351937294006348,4.374627590179443,30.335693359375],
[11.231820106506348,2.9746339321136475,30.0751953125],[11.351937294006348,4.374627590179443,30.335693359375],[11.351937294006348,2.9746339321136475,30.335693359375],
[11.351937294006348,2.9746339321136475,30.335693359375],[11.351937294006348,4.374627590179443,30.335693359375],[11.456429481506348,4.374627590179443,30.6021728515625],
[11.351937294006348,2.9746339321136475,30.335693359375],[11.456429481506348,4.374627590179443,30.6021728515625],[11.456429481506348,2.9746339321136475,30.6021728515625],
[11.456429481506348,2.9746339321136475,30.6021728515625],[11.456429481506348,4.374627590179443,30.6021728515625],[11.544320106506348,4.374627590179443,30.8707275390625],
[11.456429481506348,2.9746339321136475,30.6021728515625],[11.544320106506348,4.374627590179443,30.8707275390625],[11.544320106506348,2.9746339321136475,30.8707275390625],
[11.544320106506348,2.9746339321136475,30.8707275390625],[11.544320106506348,4.374627590179443,30.8707275390625],[11.613900184631348,4.374627590179443,31.1375732421875],
[11.544320106506348,2.9746339321136475,30.8707275390625],[11.613900184631348,4.374627590179443,31.1375732421875],[11.613900184631348,2.9746339321136475,31.1375732421875],
[11.613900184631348,2.9746339321136475,31.1375732421875],[11.613900184631348,4.374627590179443,31.1375732421875],[11.664193153381348,4.374627590179443,31.398681640625],
[11.613900184631348,2.9746339321136475,31.1375732421875],[11.664193153381348,4.374627590179443,31.398681640625],[11.664193153381348,2.9746339321136475,31.398681640625],
[11.664193153381348,2.9746339321136475,31.398681640625],[11.664193153381348,4.374627590179443,31.398681640625],[11.694954872131348,4.374627590179443,31.6502685546875],
[11.664193153381348,2.9746339321136475,31.398681640625],[11.694954872131348,4.374627590179443,31.6502685546875],[11.694954872131348,2.9746339321136475,31.6502685546875],
[11.694954872131348,2.9746339321136475,31.6502685546875],[11.694954872131348,4.374627590179443,31.6502685546875],[11.705208778381348,4.374627590179443,31.8887939453125],
[11.694954872131348,2.9746339321136475,31.6502685546875],[11.705208778381348,4.374627590179443,31.8887939453125],[11.705208778381348,2.9746339321136475,31.8887939453125],
[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,4.374627590179443,33.8702392578125],[11.705208778381348,2.9746339321136475,33.8702392578125],
[11.705208778381348,4.374627590179443,33.5794677734375],[11.705208778381348,2.9746339321136475,33.8702392578125],[11.705208778381348,2.9746339321136475,33.5794677734375],
[5.248909950256348,6.574624538421631,2.8045644760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.998908758163452,6.574624538421631,3.7186269760131836],[3.841193914413452,6.574624538421631,4.345580101013184],[7.498909950256348,6.574624538421631,3.8294668197631836],
[2.998908758163452,6.574624538421631,3.7186269760131836],[7.498909950256348,6.574624538421631,3.8294668197631836],[5.248909950256348,6.574624538421631,2.8045644760131836],
[3.840705633163452,5.774636745452881,5.745726585388184],[3.839973211288452,4.374627590179443,6.545897483825684],[7.498909950256348,4.374627590179443,6.029540061950684],
[3.840705633163452,5.774636745452881,5.745726585388184],[7.498909950256348,4.374627590179443,6.029540061950684],[7.498909950256348,5.774636745452881,5.229491233825684],
[1.9989088773727417,2.9746339321136475,0.9794921875],[1.9989088773727417,4.374627590179443,0.9794921875],[2.998908758163452,4.374627590179443,0.9794921875],
[1.9989088773727417,2.9746339321136475,0.9794921875],[2.998908758163452,4.374627590179443,0.9794921875],[2.998908758163452,2.9746339321136475,0.9794921875],
[1.9989088773727417,1.57462477684021,1.7795400619506836],[1.9989088773727417,2.9746339321136475,0.9794921875],[2.998908758163452,2.9746339321136475,0.9794921875],
[1.9989088773727417,1.57462477684021,1.7795400619506836],[2.998908758163452,2.9746339321136475,0.9794921875],[2.998908758163452,1.57462477684021,1.7795400619506836],
[3.839973211288452,4.374627590179443,6.545897483825684],[3.839973211288452,2.9746339321136475,6.545897483825684],[7.498909950256348,2.9746339321136475,6.029540061950684],
[3.839973211288452,4.374627590179443,6.545897483825684],[7.498909950256348,2.9746339321136475,6.029540061950684],[7.498909950256348,4.374627590179443,6.029540061950684],
[3.840705633163452,1.57462477684021,5.745726585388184],[3.841193914413452,0.77463698387146,4.345580101013184],[7.498909950256348,0.77463698387146,3.8294668197631836],
[3.840705633163452,1.57462477684021,5.745726585388184],[7.498909950256348,0.77463698387146,3.8294668197631836],[7.498909950256348,1.57462477684021,5.229491233825684],
[3.841193914413452,6.574624538421631,4.345580101013184],[3.840705633163452,5.774636745452881,5.745726585388184],[7.498909950256348,5.774636745452881,5.229491233825684],
[3.841193914413452,6.574624538421631,4.345580101013184],[7.498909950256348,5.774636745452881,5.229491233825684],[7.498909950256348,6.574624538421631,3.8294668197631836],
[1.9989088773727417,5.774636745452881,1.7795400619506836],[1.9989088773727417,6.574624538421631,3.1795644760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],
[1.9989088773727417,5.774636745452881,1.7795400619506836],[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,5.774636745452881,1.7795400619506836],
[2.998908758163452,6.574624538421631,3.1795644760131836],[1.9989088773727417,6.574624538421631,3.1795644760131836],[1.9989088773727417,6.574624538421631,4.579466819763184],
[1.9989088773727417,6.574624538421631,4.579466819763184],[2.138068914413452,6.574624538421631,4.579466819763184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[1.9989088773727417,6.574624538421631,4.579466819763184],[2.998908758163452,6.574624538421631,3.7186269760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[1.9989088773727417,1.57462477684021,1.7795400619506836],[2.998908758163452,1.57462477684021,1.7795400619506836],
[1.9989088773727417,0.77463698387146,3.1795644760131836],[2.998908758163452,1.57462477684021,1.7795400619506836],[2.998908758163452,0.77463698387146,3.1795644760131836],
[1.9989088773727417,4.374627590179443,0.9794921875],[1.9989088773727417,5.774636745452881,1.7795400619506836],[2.998908758163452,5.774636745452881,1.7795400619506836],
[1.9989088773727417,4.374627590179443,0.9794921875],[2.998908758163452,5.774636745452881,1.7795400619506836],[2.998908758163452,4.374627590179443,0.9794921875],
[3.839973211288452,2.9746339321136475,6.545897483825684],[3.840705633163452,1.57462477684021,5.745726585388184],[7.498909950256348,1.57462477684021,5.229491233825684],
[3.839973211288452,2.9746339321136475,6.545897483825684],[7.498909950256348,1.57462477684021,5.229491233825684],[7.498909950256348,2.9746339321136475,6.029540061950684],
[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],[2.998908758163452,1.57462477684021,1.7795400619506836],
[2.998908758163452,6.574624538421631,3.1795644760131836],[2.998908758163452,1.57462477684021,1.7795400619506836],[2.998908758163452,5.774636745452881,1.7795400619506836],
[2.998908758163452,5.774636745452881,1.7795400619506836],[2.998908758163452,1.57462477684021,1.7795400619506836],[2.998908758163452,2.9746339321136475,0.9794921875],
[2.998908758163452,5.774636745452881,1.7795400619506836],[2.998908758163452,2.9746339321136475,0.9794921875],[2.998908758163452,4.374627590179443,0.9794921875],
[9.499154090881348,4.374627590179443,1.32958984375],[9.498909950256348,4.374627590179443,4.929564476013184],[9.498909950256348,2.9746339321136475,4.929564476013184],
[9.499154090881348,4.374627590179443,1.32958984375],[9.498909950256348,2.9746339321136475,4.929564476013184],[9.498909950256348,2.9746339321136475,1.32958984375],
[7.498909950256348,4.374627590179443,0.2294912338256836],[7.498909950256348,2.9746339321136475,0.2294912338256836],[5.225716590881348,3.03482985496521,2.8045644760131836],
[7.498909950256348,4.374627590179443,0.2294912338256836],[5.225716590881348,3.03482985496521,2.8045644760131836],[5.225716590881348,4.314568996429443,2.8045644760131836],
[7.498909950256348,5.774636745452881,1.029541015625],[7.498909950256348,4.374627590179443,0.2294912338256836],[5.225716590881348,4.314568996429443,2.8045644760131836],
[7.498909950256348,1.57462477684021,1.029541015625],[5.248909950256348,0.77463698387146,2.8045644760131836],[5.225716590881348,3.03482985496521,2.8045644760131836],
[5.225716590881348,3.03482985496521,2.8045644760131836],[5.248909950256348,0.77463698387146,2.8045644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],
[2.998908758163452,0.77463698387146,3.1795644760131836],[2.998908758163452,6.574624538421631,3.1795644760131836],[5.248909950256348,6.574624538421631,2.8045644760131836],
[5.225716590881348,4.314568996429443,2.8045644760131836],[5.225716590881348,3.03482985496521,2.8045644760131836],[2.998908758163452,0.77463698387146,3.1795644760131836],
[2.998908758163452,0.77463698387146,3.1795644760131836],[5.248909950256348,6.574624538421631,2.8045644760131836],[5.225716590881348,4.314568996429443,2.8045644760131836],
[7.498909950256348,6.574624538421631,2.0670156478881836],[5.248909950256348,6.574624538421631,2.8045644760131836],[7.498909950256348,6.574624538421631,3.8294668197631836],
[7.498909950256348,6.574624538421631,3.8294668197631836],[9.498909950256348,4.374627590179443,4.929564476013184],[9.499154090881348,4.374627590179443,1.32958984375],
[7.498909950256348,6.574624538421631,3.8294668197631836],[9.499154090881348,4.374627590179443,1.32958984375],[7.498909950256348,6.574624538421631,2.0670156478881836],
[7.498909950256348,5.774636745452881,5.229491233825684],[7.498909950256348,4.374627590179443,6.029540061950684],[9.498909950256348,4.374627590179443,4.929564476013184],
[7.498909950256348,1.57462477684021,1.029541015625],[7.498909950256348,2.9746339321136475,0.2294912338256836],[9.498909950256348,2.9746339321136475,1.32958984375],
[7.498909950256348,5.774636745452881,1.029541015625],[5.248909950256348,6.574624538421631,2.8045644760131836],[7.498909950256348,6.574624538421631,2.0670156478881836],
[7.498909950256348,2.9746339321136475,6.029540061950684],[7.498909950256348,1.57462477684021,5.229491233825684],[9.498909950256348,2.9746339321136475,4.929564476013184],
[7.498909950256348,4.374627590179443,6.029540061950684],[7.498909950256348,2.9746339321136475,6.029540061950684],[9.498909950256348,2.9746339321136475,4.929564476013184],
[7.498909950256348,4.374627590179443,6.029540061950684],[9.498909950256348,2.9746339321136475,4.929564476013184],[9.498909950256348,4.374627590179443,4.929564476013184],
[7.498909950256348,0.77463698387146,3.8294668197631836],[5.248909950256348,0.77463698387146,2.8045644760131836],[7.498909950256348,0.77463698387146,2.0670156478881836],
[7.498909950256348,1.57462477684021,5.229491233825684],[7.498909950256348,0.77463698387146,3.8294668197631836],[9.498909950256348,2.9746339321136475,4.929564476013184],
[3.841193914413452,0.77463698387146,4.345580101013184],[3.733283758163452,0.77463698387146,4.373778343200684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.733283758163452,0.77463698387146,4.373778343200684],[3.614631414413452,0.77463698387146,4.401610374450684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.614631414413452,0.77463698387146,4.401610374450684],[3.486457586288452,0.77463698387146,4.428587913513184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.486457586288452,0.77463698387146,4.428587913513184],[3.351203680038452,0.77463698387146,4.454344749450684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.351203680038452,0.77463698387146,4.454344749450684],[3.210334539413452,0.77463698387146,4.478514671325684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.210334539413452,0.77463698387146,4.478514671325684],[3.066047430038452,0.77463698387146,4.500731468200684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[3.066047430038452,0.77463698387146,4.500731468200684],[2.920783758163452,0.77463698387146,4.520628929138184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.920783758163452,0.77463698387146,4.520628929138184],[2.776252508163452,0.77463698387146,4.538084983825684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.776252508163452,0.77463698387146,4.538084983825684],[2.634650945663452,0.77463698387146,4.552733421325684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.634650945663452,0.77463698387146,4.552733421325684],[2.497932195663452,0.77463698387146,4.564330101013184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.497932195663452,0.77463698387146,4.564330101013184],[2.368537664413452,0.77463698387146,4.572752952575684],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.368537664413452,0.77463698387146,4.572752952575684],[2.247932195663452,0.77463698387146,4.577757835388184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.247932195663452,0.77463698387146,4.577757835388184],[2.138068914413452,0.77463698387146,4.579466819763184],[2.998908758163452,0.77463698387146,3.7186269760131836],
[2.138068914413452,6.574624538421631,4.579466819763184],[2.247932195663452,6.574624538421631,4.577757835388184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.247932195663452,6.574624538421631,4.577757835388184],[2.368537664413452,6.574624538421631,4.572752952575684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.368537664413452,6.574624538421631,4.572752952575684],[2.497932195663452,6.574624538421631,4.564330101013184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.497932195663452,6.574624538421631,4.564330101013184],[2.634650945663452,6.574624538421631,4.552733421325684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.634650945663452,6.574624538421631,4.552733421325684],[2.776252508163452,6.574624538421631,4.538084983825684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.776252508163452,6.574624538421631,4.538084983825684],[2.920783758163452,6.574624538421631,4.520628929138184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[2.920783758163452,6.574624538421631,4.520628929138184],[3.066047430038452,6.574624538421631,4.500731468200684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.066047430038452,6.574624538421631,4.500731468200684],[3.210334539413452,6.574624538421631,4.478514671325684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.210334539413452,6.574624538421631,4.478514671325684],[3.351203680038452,6.574624538421631,4.454344749450684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.351203680038452,6.574624538421631,4.454344749450684],[3.486457586288452,6.574624538421631,4.428587913513184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.486457586288452,6.574624538421631,4.428587913513184],[3.614631414413452,6.574624538421631,4.401610374450684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.614631414413452,6.574624538421631,4.401610374450684],[3.733283758163452,6.574624538421631,4.373778343200684],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.733283758163452,6.574624538421631,4.373778343200684],[3.841193914413452,6.574624538421631,4.345580101013184],[2.998908758163452,6.574624538421631,3.7186269760131836],
[3.839973211288452,2.9746339321136475,6.545897483825684],[3.839973211288452,4.374627590179443,6.545897483825684],[3.732307195663452,4.374627590179443,6.574095726013184],
[3.839973211288452,2.9746339321136475,6.545897483825684],[3.732307195663452,4.374627590179443,6.574095726013184],[3.732307195663452,2.9746339321136475,6.574095726013184],
[3.732307195663452,2.9746339321136475,6.574095726013184],[3.732307195663452,4.374627590179443,6.574095726013184],[3.613654851913452,4.374627590179443,6.601805686950684],
[3.732307195663452,2.9746339321136475,6.574095726013184],[3.613654851913452,4.374627590179443,6.601805686950684],[3.613654851913452,2.9746339321136475,6.601805686950684],
[3.613654851913452,2.9746339321136475,6.601805686950684],[3.613654851913452,4.374627590179443,6.601805686950684],[3.485725164413452,4.374627590179443,6.628783226013184],
[3.613654851913452,2.9746339321136475,6.601805686950684],[3.485725164413452,4.374627590179443,6.628783226013184],[3.485725164413452,2.9746339321136475,6.628783226013184],
[3.485725164413452,2.9746339321136475,6.628783226013184],[3.485725164413452,4.374627590179443,6.628783226013184],[3.350471258163452,4.374627590179443,6.654417991638184],
[3.485725164413452,2.9746339321136475,6.628783226013184],[3.350471258163452,4.374627590179443,6.654417991638184],[3.350471258163452,2.9746339321136475,6.654417991638184],
[3.350471258163452,2.9746339321136475,6.654417991638184],[3.350471258163452,4.374627590179443,6.654417991638184],[3.209846258163452,4.374627590179443,6.678587913513184],
[3.350471258163452,2.9746339321136475,6.654417991638184],[3.209846258163452,4.374627590179443,6.678587913513184],[3.209846258163452,2.9746339321136475,6.678587913513184],
[3.209846258163452,2.9746339321136475,6.678587913513184],[3.209846258163452,4.374627590179443,6.678587913513184],[3.065803289413452,4.374627590179443,6.700804710388184],
[3.209846258163452,2.9746339321136475,6.678587913513184],[3.065803289413452,4.374627590179443,6.700804710388184],[3.065803289413452,2.9746339321136475,6.700804710388184],
[3.065803289413452,2.9746339321136475,6.700804710388184],[3.065803289413452,4.374627590179443,6.700804710388184],[2.920539617538452,4.374627590179443,6.720702171325684],
[3.065803289413452,2.9746339321136475,6.700804710388184],[2.920539617538452,4.374627590179443,6.720702171325684],[2.920539617538452,2.9746339321136475,6.720702171325684],
[2.920539617538452,2.9746339321136475,6.720702171325684],[2.920539617538452,4.374627590179443,6.720702171325684],[2.776008367538452,4.374627590179443,6.738158226013184],
[2.920539617538452,2.9746339321136475,6.720702171325684],[2.776008367538452,4.374627590179443,6.738158226013184],[2.776008367538452,2.9746339321136475,6.738158226013184],
[2.776008367538452,2.9746339321136475,6.738158226013184],[2.776008367538452,4.374627590179443,6.738158226013184],[2.634406805038452,4.374627590179443,6.752806663513184],
[2.776008367538452,2.9746339321136475,6.738158226013184],[2.634406805038452,4.374627590179443,6.752806663513184],[2.634406805038452,2.9746339321136475,6.752806663513184],
[2.634406805038452,2.9746339321136475,6.752806663513184],[2.634406805038452,4.374627590179443,6.752806663513184],[2.497932195663452,4.374627590179443,6.764281272888184],
[2.634406805038452,2.9746339321136475,6.752806663513184],[2.497932195663452,4.374627590179443,6.764281272888184],[2.497932195663452,2.9746339321136475,6.764281272888184],
[2.497932195663452,2.9746339321136475,6.764281272888184],[2.497932195663452,4.374627590179443,6.764281272888184],[2.368537664413452,4.374627590179443,6.772704124450684],
[2.497932195663452,2.9746339321136475,6.764281272888184],[2.368537664413452,4.374627590179443,6.772704124450684],[2.368537664413452,2.9746339321136475,6.772704124450684],
[2.368537664413452,2.9746339321136475,6.772704124450684],[2.368537664413452,4.374627590179443,6.772704124450684],[2.247932195663452,4.374627590179443,6.777831077575684],
[2.368537664413452,2.9746339321136475,6.772704124450684],[2.247932195663452,4.374627590179443,6.777831077575684],[2.247932195663452,2.9746339321136475,6.777831077575684],
[2.247932195663452,2.9746339321136475,6.777831077575684],[2.247932195663452,4.374627590179443,6.777831077575684],[2.138068914413452,4.374627590179443,6.779540061950684],
[2.247932195663452,2.9746339321136475,6.777831077575684],[2.138068914413452,4.374627590179443,6.779540061950684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[3.839973211288452,4.374627590179443,6.545897483825684],[3.840705633163452,5.774636745452881,5.745726585388184],[3.733039617538452,5.774636745452881,5.773924827575684],
[3.839973211288452,4.374627590179443,6.545897483825684],[3.733039617538452,5.774636745452881,5.773924827575684],[3.732307195663452,4.374627590179443,6.574095726013184],
[3.732307195663452,4.374627590179443,6.574095726013184],[3.733039617538452,5.774636745452881,5.773924827575684],[3.614143133163452,5.774636745452881,5.801634788513184],
[3.732307195663452,4.374627590179443,6.574095726013184],[3.614143133163452,5.774636745452881,5.801634788513184],[3.613654851913452,4.374627590179443,6.601805686950684],
[3.613654851913452,4.374627590179443,6.601805686950684],[3.614143133163452,5.774636745452881,5.801634788513184],[3.486213445663452,5.774636745452881,5.828612327575684],
[3.613654851913452,4.374627590179443,6.601805686950684],[3.486213445663452,5.774636745452881,5.828612327575684],[3.485725164413452,4.374627590179443,6.628783226013184],
[3.485725164413452,4.374627590179443,6.628783226013184],[3.486213445663452,5.774636745452881,5.828612327575684],[3.350959539413452,5.774636745452881,5.854369163513184],
[3.485725164413452,4.374627590179443,6.628783226013184],[3.350959539413452,5.774636745452881,5.854369163513184],[3.350471258163452,4.374627590179443,6.654417991638184],
[3.350471258163452,4.374627590179443,6.654417991638184],[3.350959539413452,5.774636745452881,5.854369163513184],[3.210090398788452,5.774636745452881,5.878539085388184],
[3.350471258163452,4.374627590179443,6.654417991638184],[3.210090398788452,5.774636745452881,5.878539085388184],[3.209846258163452,4.374627590179443,6.678587913513184],
[3.209846258163452,4.374627590179443,6.678587913513184],[3.210090398788452,5.774636745452881,5.878539085388184],[3.066047430038452,5.774636745452881,5.900755882263184],
[3.209846258163452,4.374627590179443,6.678587913513184],[3.066047430038452,5.774636745452881,5.900755882263184],[3.065803289413452,4.374627590179443,6.700804710388184],
[3.065803289413452,4.374627590179443,6.700804710388184],[3.066047430038452,5.774636745452881,5.900755882263184],[2.920539617538452,5.774636745452881,5.920653343200684],
[3.065803289413452,4.374627590179443,6.700804710388184],[2.920539617538452,5.774636745452881,5.920653343200684],[2.920539617538452,4.374627590179443,6.720702171325684],
[2.920539617538452,4.374627590179443,6.720702171325684],[2.920539617538452,5.774636745452881,5.920653343200684],[2.776008367538452,5.774636745452881,5.938109397888184],
[2.920539617538452,4.374627590179443,6.720702171325684],[2.776008367538452,5.774636745452881,5.938109397888184],[2.776008367538452,4.374627590179443,6.738158226013184],
[2.776008367538452,4.374627590179443,6.738158226013184],[2.776008367538452,5.774636745452881,5.938109397888184],[2.634406805038452,5.774636745452881,5.952757835388184],
[2.776008367538452,4.374627590179443,6.738158226013184],[2.634406805038452,5.774636745452881,5.952757835388184],[2.634406805038452,4.374627590179443,6.752806663513184],
[2.634406805038452,4.374627590179443,6.752806663513184],[2.634406805038452,5.774636745452881,5.952757835388184],[2.497932195663452,5.774636745452881,5.964354515075684],
[2.634406805038452,4.374627590179443,6.752806663513184],[2.497932195663452,5.774636745452881,5.964354515075684],[2.497932195663452,4.374627590179443,6.764281272888184],
[2.497932195663452,4.374627590179443,6.764281272888184],[2.497932195663452,5.774636745452881,5.964354515075684],[2.368537664413452,5.774636745452881,5.972777366638184],
[2.497932195663452,4.374627590179443,6.764281272888184],[2.368537664413452,5.774636745452881,5.972777366638184],[2.368537664413452,4.374627590179443,6.772704124450684],
[2.368537664413452,4.374627590179443,6.772704124450684],[2.368537664413452,5.774636745452881,5.972777366638184],[2.247932195663452,5.774636745452881,5.977782249450684],
[2.368537664413452,4.374627590179443,6.772704124450684],[2.247932195663452,5.774636745452881,5.977782249450684],[2.247932195663452,4.374627590179443,6.777831077575684],
[2.247932195663452,4.374627590179443,6.777831077575684],[2.247932195663452,5.774636745452881,5.977782249450684],[2.138068914413452,5.774636745452881,5.979491233825684],
[2.247932195663452,4.374627590179443,6.777831077575684],[2.138068914413452,5.774636745452881,5.979491233825684],[2.138068914413452,4.374627590179443,6.779540061950684],
[3.841193914413452,0.77463698387146,4.345580101013184],[3.840705633163452,1.57462477684021,5.745726585388184],[3.733039617538452,1.57462477684021,5.773924827575684],
[3.841193914413452,0.77463698387146,4.345580101013184],[3.733039617538452,1.57462477684021,5.773924827575684],[3.733283758163452,0.77463698387146,4.373778343200684],
[3.733283758163452,0.77463698387146,4.373778343200684],[3.733039617538452,1.57462477684021,5.773924827575684],[3.614143133163452,1.57462477684021,5.801634788513184],
[3.733283758163452,0.77463698387146,4.373778343200684],[3.614143133163452,1.57462477684021,5.801634788513184],[3.614631414413452,0.77463698387146,4.401610374450684],
[3.614631414413452,0.77463698387146,4.401610374450684],[3.614143133163452,1.57462477684021,5.801634788513184],[3.486213445663452,1.57462477684021,5.828612327575684],
[3.614631414413452,0.77463698387146,4.401610374450684],[3.486213445663452,1.57462477684021,5.828612327575684],[3.486457586288452,0.77463698387146,4.428587913513184],
[3.486457586288452,0.77463698387146,4.428587913513184],[3.486213445663452,1.57462477684021,5.828612327575684],[3.350959539413452,1.57462477684021,5.854369163513184],
[3.486457586288452,0.77463698387146,4.428587913513184],[3.350959539413452,1.57462477684021,5.854369163513184],[3.351203680038452,0.77463698387146,4.454344749450684],
[3.351203680038452,0.77463698387146,4.454344749450684],[3.350959539413452,1.57462477684021,5.854369163513184],[3.210090398788452,1.57462477684021,5.878539085388184],
[3.351203680038452,0.77463698387146,4.454344749450684],[3.210090398788452,1.57462477684021,5.878539085388184],[3.210334539413452,0.77463698387146,4.478514671325684],
[3.210334539413452,0.77463698387146,4.478514671325684],[3.210090398788452,1.57462477684021,5.878539085388184],[3.066047430038452,1.57462477684021,5.900755882263184],
[3.210334539413452,0.77463698387146,4.478514671325684],[3.066047430038452,1.57462477684021,5.900755882263184],[3.066047430038452,0.77463698387146,4.500731468200684],
[3.066047430038452,0.77463698387146,4.500731468200684],[3.066047430038452,1.57462477684021,5.900755882263184],[2.920539617538452,1.57462477684021,5.920653343200684],
[3.066047430038452,0.77463698387146,4.500731468200684],[2.920539617538452,1.57462477684021,5.920653343200684],[2.920783758163452,0.77463698387146,4.520628929138184],
[2.920783758163452,0.77463698387146,4.520628929138184],[2.920539617538452,1.57462477684021,5.920653343200684],[2.776008367538452,1.57462477684021,5.938109397888184],
[2.920783758163452,0.77463698387146,4.520628929138184],[2.776008367538452,1.57462477684021,5.938109397888184],[2.776252508163452,0.77463698387146,4.538084983825684],
[2.776252508163452,0.77463698387146,4.538084983825684],[2.776008367538452,1.57462477684021,5.938109397888184],[2.634406805038452,1.57462477684021,5.952757835388184],
[2.776252508163452,0.77463698387146,4.538084983825684],[2.634406805038452,1.57462477684021,5.952757835388184],[2.634650945663452,0.77463698387146,4.552733421325684],
[2.634650945663452,0.77463698387146,4.552733421325684],[2.634406805038452,1.57462477684021,5.952757835388184],[2.497932195663452,1.57462477684021,5.964354515075684],
[2.634650945663452,0.77463698387146,4.552733421325684],[2.497932195663452,1.57462477684021,5.964354515075684],[2.497932195663452,0.77463698387146,4.564330101013184],
[2.497932195663452,0.77463698387146,4.564330101013184],[2.497932195663452,1.57462477684021,5.964354515075684],[2.368537664413452,1.57462477684021,5.972777366638184],
[2.497932195663452,0.77463698387146,4.564330101013184],[2.368537664413452,1.57462477684021,5.972777366638184],[2.368537664413452,0.77463698387146,4.572752952575684],
[2.368537664413452,0.77463698387146,4.572752952575684],[2.368537664413452,1.57462477684021,5.972777366638184],[2.247932195663452,1.57462477684021,5.977782249450684],
[2.368537664413452,0.77463698387146,4.572752952575684],[2.247932195663452,1.57462477684021,5.977782249450684],[2.247932195663452,0.77463698387146,4.577757835388184],
[2.247932195663452,0.77463698387146,4.577757835388184],[2.247932195663452,1.57462477684021,5.977782249450684],[2.138068914413452,1.57462477684021,5.979491233825684],
[2.247932195663452,0.77463698387146,4.577757835388184],[2.138068914413452,1.57462477684021,5.979491233825684],[2.138068914413452,0.77463698387146,4.579466819763184],
[3.840705633163452,5.774636745452881,5.745726585388184],[3.841193914413452,6.574624538421631,4.345580101013184],[3.733283758163452,6.574624538421631,4.373778343200684],
[3.840705633163452,5.774636745452881,5.745726585388184],[3.733283758163452,6.574624538421631,4.373778343200684],[3.733039617538452,5.774636745452881,5.773924827575684],
[3.733039617538452,5.774636745452881,5.773924827575684],[3.733283758163452,6.574624538421631,4.373778343200684],[3.614631414413452,6.574624538421631,4.401610374450684],
[3.733039617538452,5.774636745452881,5.773924827575684],[3.614631414413452,6.574624538421631,4.401610374450684],[3.614143133163452,5.774636745452881,5.801634788513184],
[3.614143133163452,5.774636745452881,5.801634788513184],[3.614631414413452,6.574624538421631,4.401610374450684],[3.486457586288452,6.574624538421631,4.428587913513184],
[3.614143133163452,5.774636745452881,5.801634788513184],[3.486457586288452,6.574624538421631,4.428587913513184],[3.486213445663452,5.774636745452881,5.828612327575684],
[3.486213445663452,5.774636745452881,5.828612327575684],[3.486457586288452,6.574624538421631,4.428587913513184],[3.351203680038452,6.574624538421631,4.454344749450684],
[3.486213445663452,5.774636745452881,5.828612327575684],[3.351203680038452,6.574624538421631,4.454344749450684],[3.350959539413452,5.774636745452881,5.854369163513184],
[3.350959539413452,5.774636745452881,5.854369163513184],[3.351203680038452,6.574624538421631,4.454344749450684],[3.210334539413452,6.574624538421631,4.478514671325684],
[3.350959539413452,5.774636745452881,5.854369163513184],[3.210334539413452,6.574624538421631,4.478514671325684],[3.210090398788452,5.774636745452881,5.878539085388184],
[3.210090398788452,5.774636745452881,5.878539085388184],[3.210334539413452,6.574624538421631,4.478514671325684],[3.066047430038452,6.574624538421631,4.500731468200684],
[3.210090398788452,5.774636745452881,5.878539085388184],[3.066047430038452,6.574624538421631,4.500731468200684],[3.066047430038452,5.774636745452881,5.900755882263184],
[3.066047430038452,5.774636745452881,5.900755882263184],[3.066047430038452,6.574624538421631,4.500731468200684],[2.920783758163452,6.574624538421631,4.520628929138184],
[3.066047430038452,5.774636745452881,5.900755882263184],[2.920783758163452,6.574624538421631,4.520628929138184],[2.920539617538452,5.774636745452881,5.920653343200684],
[2.920539617538452,5.774636745452881,5.920653343200684],[2.920783758163452,6.574624538421631,4.520628929138184],[2.776252508163452,6.574624538421631,4.538084983825684],
[2.920539617538452,5.774636745452881,5.920653343200684],[2.776252508163452,6.574624538421631,4.538084983825684],[2.776008367538452,5.774636745452881,5.938109397888184],
[2.776008367538452,5.774636745452881,5.938109397888184],[2.776252508163452,6.574624538421631,4.538084983825684],[2.634650945663452,6.574624538421631,4.552733421325684],
[2.776008367538452,5.774636745452881,5.938109397888184],[2.634650945663452,6.574624538421631,4.552733421325684],[2.634406805038452,5.774636745452881,5.952757835388184],
[2.634406805038452,5.774636745452881,5.952757835388184],[2.634650945663452,6.574624538421631,4.552733421325684],[2.497932195663452,6.574624538421631,4.564330101013184],
[2.634406805038452,5.774636745452881,5.952757835388184],[2.497932195663452,6.574624538421631,4.564330101013184],[2.497932195663452,5.774636745452881,5.964354515075684],
[2.497932195663452,5.774636745452881,5.964354515075684],[2.497932195663452,6.574624538421631,4.564330101013184],[2.368537664413452,6.574624538421631,4.572752952575684],
[2.497932195663452,5.774636745452881,5.964354515075684],[2.368537664413452,6.574624538421631,4.572752952575684],[2.368537664413452,5.774636745452881,5.972777366638184],
[2.368537664413452,5.774636745452881,5.972777366638184],[2.368537664413452,6.574624538421631,4.572752952575684],[2.247932195663452,6.574624538421631,4.577757835388184],
[2.368537664413452,5.774636745452881,5.972777366638184],[2.247932195663452,6.574624538421631,4.577757835388184],[2.247932195663452,5.774636745452881,5.977782249450684],
[2.247932195663452,5.774636745452881,5.977782249450684],[2.247932195663452,6.574624538421631,4.577757835388184],[2.138068914413452,6.574624538421631,4.579466819763184],
[2.247932195663452,5.774636745452881,5.977782249450684],[2.138068914413452,6.574624538421631,4.579466819763184],[2.138068914413452,5.774636745452881,5.979491233825684],
[3.840705633163452,1.57462477684021,5.745726585388184],[3.839973211288452,2.9746339321136475,6.545897483825684],[3.732307195663452,2.9746339321136475,6.574095726013184],
[3.840705633163452,1.57462477684021,5.745726585388184],[3.732307195663452,2.9746339321136475,6.574095726013184],[3.733039617538452,1.57462477684021,5.773924827575684],
[3.733039617538452,1.57462477684021,5.773924827575684],[3.732307195663452,2.9746339321136475,6.574095726013184],[3.613654851913452,2.9746339321136475,6.601805686950684],
[3.733039617538452,1.57462477684021,5.773924827575684],[3.613654851913452,2.9746339321136475,6.601805686950684],[3.614143133163452,1.57462477684021,5.801634788513184],
[3.614143133163452,1.57462477684021,5.801634788513184],[3.613654851913452,2.9746339321136475,6.601805686950684],[3.485725164413452,2.9746339321136475,6.628783226013184],
[3.614143133163452,1.57462477684021,5.801634788513184],[3.485725164413452,2.9746339321136475,6.628783226013184],[3.486213445663452,1.57462477684021,5.828612327575684],
[3.486213445663452,1.57462477684021,5.828612327575684],[3.485725164413452,2.9746339321136475,6.628783226013184],[3.350471258163452,2.9746339321136475,6.654417991638184],
[3.486213445663452,1.57462477684021,5.828612327575684],[3.350471258163452,2.9746339321136475,6.654417991638184],[3.350959539413452,1.57462477684021,5.854369163513184],
[3.350959539413452,1.57462477684021,5.854369163513184],[3.350471258163452,2.9746339321136475,6.654417991638184],[3.209846258163452,2.9746339321136475,6.678587913513184],
[3.350959539413452,1.57462477684021,5.854369163513184],[3.209846258163452,2.9746339321136475,6.678587913513184],[3.210090398788452,1.57462477684021,5.878539085388184],
[3.210090398788452,1.57462477684021,5.878539085388184],[3.209846258163452,2.9746339321136475,6.678587913513184],[3.065803289413452,2.9746339321136475,6.700804710388184],
[3.210090398788452,1.57462477684021,5.878539085388184],[3.065803289413452,2.9746339321136475,6.700804710388184],[3.066047430038452,1.57462477684021,5.900755882263184],
[3.066047430038452,1.57462477684021,5.900755882263184],[3.065803289413452,2.9746339321136475,6.700804710388184],[2.920539617538452,2.9746339321136475,6.720702171325684],
[3.066047430038452,1.57462477684021,5.900755882263184],[2.920539617538452,2.9746339321136475,6.720702171325684],[2.920539617538452,1.57462477684021,5.920653343200684],
[2.920539617538452,1.57462477684021,5.920653343200684],[2.920539617538452,2.9746339321136475,6.720702171325684],[2.776008367538452,2.9746339321136475,6.738158226013184],
[2.920539617538452,1.57462477684021,5.920653343200684],[2.776008367538452,2.9746339321136475,6.738158226013184],[2.776008367538452,1.57462477684021,5.938109397888184],
[2.776008367538452,1.57462477684021,5.938109397888184],[2.776008367538452,2.9746339321136475,6.738158226013184],[2.634406805038452,2.9746339321136475,6.752806663513184],
[2.776008367538452,1.57462477684021,5.938109397888184],[2.634406805038452,2.9746339321136475,6.752806663513184],[2.634406805038452,1.57462477684021,5.952757835388184],
[2.634406805038452,1.57462477684021,5.952757835388184],[2.634406805038452,2.9746339321136475,6.752806663513184],[2.497932195663452,2.9746339321136475,6.764281272888184],
[2.634406805038452,1.57462477684021,5.952757835388184],[2.497932195663452,2.9746339321136475,6.764281272888184],[2.497932195663452,1.57462477684021,5.964354515075684],
[2.497932195663452,1.57462477684021,5.964354515075684],[2.497932195663452,2.9746339321136475,6.764281272888184],[2.368537664413452,2.9746339321136475,6.772704124450684],
[2.497932195663452,1.57462477684021,5.964354515075684],[2.368537664413452,2.9746339321136475,6.772704124450684],[2.368537664413452,1.57462477684021,5.972777366638184],
[2.368537664413452,1.57462477684021,5.972777366638184],[2.368537664413452,2.9746339321136475,6.772704124450684],[2.247932195663452,2.9746339321136475,6.777831077575684],
[2.368537664413452,1.57462477684021,5.972777366638184],[2.247932195663452,2.9746339321136475,6.777831077575684],[2.247932195663452,1.57462477684021,5.977782249450684],
[2.247932195663452,1.57462477684021,5.977782249450684],[2.247932195663452,2.9746339321136475,6.777831077575684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[2.247932195663452,1.57462477684021,5.977782249450684],[2.138068914413452,2.9746339321136475,6.779540061950684],[2.138068914413452,1.57462477684021,5.979491233825684],
[1.9989088773727417,2.9746339321136475,6.779540061950684],[1.9989088773727417,1.57462477684021,5.979491233825684],[2.138068914413452,1.57462477684021,5.979491233825684],
[1.9989088773727417,2.9746339321136475,6.779540061950684],[2.138068914413452,1.57462477684021,5.979491233825684],[2.138068914413452,2.9746339321136475,6.779540061950684],
[10.153695106506348,5.774636745452881,29.5191650390625],[9.843636512756348,5.774636745452881,29.2803955078125],[6.781380653381348,6.574609279632568,28.179443359375],
[9.843636512756348,5.774636745452881,29.2803955078125],[9.504281044006348,5.774636745452881,29.0433349609375],[6.781380653381348,6.574609279632568,28.179443359375],
[9.504281044006348,5.774636745452881,29.0433349609375],[9.137581825256348,5.774636745452881,28.81005859375],[6.781380653381348,6.574609279632568,28.179443359375],
[9.137581825256348,5.774636745452881,28.81005859375],[8.746956825256348,5.774636745452881,28.5821533203125],[6.781380653381348,6.574609279632568,28.179443359375],
[8.746956825256348,5.774636745452881,28.5821533203125],[8.334847450256348,5.774636745452881,28.361328125],[6.781380653381348,6.574609279632568,28.179443359375],
[8.334847450256348,5.774636745452881,28.361328125],[7.904671669006348,5.774636745452881,28.1492919921875],[6.781380653381348,6.574609279632568,28.179443359375],
[7.904671669006348,5.774636745452881,28.1492919921875],[7.459847450256348,5.774636745452881,27.94775390625],[6.781380653381348,6.574609279632568,28.179443359375],
[7.459847450256348,5.774636745452881,27.94775390625],[7.003304481506348,5.774636745452881,27.7581787109375],[6.781380653381348,6.574609279632568,28.179443359375],
[7.003304481506348,5.774636745452881,27.7581787109375],[6.538949012756348,5.774636745452881,27.5819091796875],[6.781380653381348,6.574609279632568,28.179443359375],
[6.538949012756348,5.774636745452881,27.5819091796875],[6.069954872131348,5.774636745452881,27.42041015625],[6.781380653381348,6.574609279632568,28.179443359375],
[6.069954872131348,5.774636745452881,27.42041015625],[5.600228309631348,5.774636745452881,27.2750244140625],[6.781380653381348,6.574609279632568,28.179443359375],
[5.600228309631348,5.774636745452881,27.2750244140625],[5.133187294006348,5.774636745452881,27.1466064453125],[6.781380653381348,6.574609279632568,28.179443359375],
[5.133187294006348,5.774636745452881,27.1466064453125],[4.672249794006348,5.774636745452881,27.0362548828125],[6.781380653381348,6.574609279632568,28.179443359375],
[4.672249794006348,5.774636745452881,27.0362548828125],[4.221077919006348,5.774636745452881,26.9447021484375],[6.781380653381348,6.574609279632568,28.179443359375],
[4.221077919006348,5.774636745452881,26.9447021484375],[3.783332586288452,5.774636745452881,26.8729248046875],[6.781380653381348,6.574609279632568,28.179443359375],
[3.783332586288452,5.774636745452881,26.8729248046875],[3.361945867538452,5.774636745452881,26.8211669921875],[6.781380653381348,6.574609279632568,28.179443359375],
[3.361945867538452,5.774636745452881,26.8211669921875],[2.960090398788452,5.774636745452881,26.7899169921875],[6.781380653381348,6.574609279632568,28.179443359375],
[2.960090398788452,5.774636745452881,26.7899169921875],[2.581184148788452,5.774636745452881,26.779541015625],[6.781380653381348,6.574609279632568,28.179443359375],
[2.581184148788452,1.57462477684021,26.779541015625],[2.960090398788452,1.57462477684021,26.7899169921875],[6.781380653381348,0.7746522426605225,28.179443359375],
[2.960090398788452,1.57462477684021,26.7899169921875],[3.361945867538452,1.57462477684021,26.8211669921875],[6.781380653381348,0.7746522426605225,28.179443359375],
[3.361945867538452,1.57462477684021,26.8211669921875],[3.783332586288452,1.57462477684021,26.8729248046875],[6.781380653381348,0.7746522426605225,28.179443359375],
[3.783332586288452,1.57462477684021,26.8729248046875],[4.221077919006348,1.57462477684021,26.9447021484375],[6.781380653381348,0.7746522426605225,28.179443359375],
[4.221077919006348,1.57462477684021,26.9447021484375],[4.672249794006348,1.57462477684021,27.0362548828125],[6.781380653381348,0.7746522426605225,28.179443359375],
[4.672249794006348,1.57462477684021,27.0362548828125],[5.133187294006348,1.57462477684021,27.1466064453125],[6.781380653381348,0.7746522426605225,28.179443359375],
[5.133187294006348,1.57462477684021,27.1466064453125],[5.600228309631348,1.57462477684021,27.2750244140625],[6.781380653381348,0.7746522426605225,28.179443359375],
[5.600228309631348,1.57462477684021,27.2750244140625],[6.069954872131348,1.57462477684021,27.42041015625],[6.781380653381348,0.7746522426605225,28.179443359375],
[6.069954872131348,1.57462477684021,27.42041015625],[6.538949012756348,1.57462477684021,27.5819091796875],[6.781380653381348,0.7746522426605225,28.179443359375],
[6.538949012756348,1.57462477684021,27.5819091796875],[7.003304481506348,1.57462477684021,27.7581787109375],[6.781380653381348,0.7746522426605225,28.179443359375],
[7.003304481506348,1.57462477684021,27.7581787109375],[7.459847450256348,1.57462477684021,27.94775390625],[6.781380653381348,0.7746522426605225,28.179443359375],
[7.459847450256348,1.57462477684021,27.94775390625],[7.904671669006348,1.57462477684021,28.1492919921875],[6.781380653381348,0.7746522426605225,28.179443359375],
[7.904671669006348,1.57462477684021,28.1492919921875],[8.334847450256348,1.57462477684021,28.361328125],[6.781380653381348,0.7746522426605225,28.179443359375],
[8.334847450256348,1.57462477684021,28.361328125],[8.746956825256348,1.57462477684021,28.5821533203125],[6.781380653381348,0.7746522426605225,28.179443359375],
[8.746956825256348,1.57462477684021,28.5821533203125],[9.137581825256348,1.57462477684021,28.81005859375],[6.781380653381348,0.7746522426605225,28.179443359375],
[9.137581825256348,1.57462477684021,28.81005859375],[9.504281044006348,1.57462477684021,29.0433349609375],[6.781380653381348,0.7746522426605225,28.179443359375],
[9.504281044006348,1.57462477684021,29.0433349609375],[9.843636512756348,1.57462477684021,29.2803955078125],[6.781380653381348,0.7746522426605225,28.179443359375],
[9.843636512756348,1.57462477684021,29.2803955078125],[10.153695106506348,1.57462477684021,29.5191650390625],[6.781380653381348,0.7746522426605225,28.179443359375],
[2.581184148788452,4.374627590179443,25.9794921875],[2.581184148788452,5.774636745452881,26.779541015625],[2.960090398788452,5.774636745452881,26.7899169921875],
[2.581184148788452,4.374627590179443,25.9794921875],[2.960090398788452,5.774636745452881,26.7899169921875],[2.960090398788452,4.374627590179443,25.989990234375],
[2.960090398788452,4.374627590179443,25.989990234375],[2.960090398788452,5.774636745452881,26.7899169921875],[3.361945867538452,5.774636745452881,26.8211669921875],
[2.960090398788452,4.374627590179443,25.989990234375],[3.361945867538452,5.774636745452881,26.8211669921875],[3.361701726913452,4.374627590179443,26.0211181640625],
[3.361701726913452,4.374627590179443,26.0211181640625],[3.361945867538452,5.774636745452881,26.8211669921875],[3.783332586288452,5.774636745452881,26.8729248046875],
[3.361701726913452,4.374627590179443,26.0211181640625],[3.783332586288452,5.774636745452881,26.8729248046875],[3.783088445663452,4.374627590179443,26.07275390625],
[3.783088445663452,4.374627590179443,26.07275390625],[3.783332586288452,5.774636745452881,26.8729248046875],[4.221077919006348,5.774636745452881,26.9447021484375],
[3.783088445663452,4.374627590179443,26.07275390625],[4.221077919006348,5.774636745452881,26.9447021484375],[4.221077919006348,4.374627590179443,26.1446533203125],
[4.221077919006348,4.374627590179443,26.1446533203125],[4.221077919006348,5.774636745452881,26.9447021484375],[4.672249794006348,5.774636745452881,27.0362548828125],
[4.221077919006348,4.374627590179443,26.1446533203125],[4.672249794006348,5.774636745452881,27.0362548828125],[4.672005653381348,4.374627590179443,26.2359619140625],
[4.672005653381348,4.374627590179443,26.2359619140625],[4.672249794006348,5.774636745452881,27.0362548828125],[5.133187294006348,5.774636745452881,27.1466064453125],
[4.672005653381348,4.374627590179443,26.2359619140625],[5.133187294006348,5.774636745452881,27.1466064453125],[5.132699012756348,4.374627590179443,26.3463134765625],
[5.132699012756348,4.374627590179443,26.3463134765625],[5.133187294006348,5.774636745452881,27.1466064453125],[5.600228309631348,5.774636745452881,27.2750244140625],
[5.132699012756348,4.374627590179443,26.3463134765625],[5.600228309631348,5.774636745452881,27.2750244140625],[5.599740028381348,4.374627590179443,26.474609375],
[5.599740028381348,4.374627590179443,26.474609375],[5.600228309631348,5.774636745452881,27.2750244140625],[6.069954872131348,5.774636745452881,27.42041015625],
[5.599740028381348,4.374627590179443,26.474609375],[6.069954872131348,5.774636745452881,27.42041015625],[6.069466590881348,4.374627590179443,26.6199951171875],
[6.069466590881348,4.374627590179443,26.6199951171875],[6.069954872131348,5.774636745452881,27.42041015625],[6.538949012756348,5.774636745452881,27.5819091796875],
[6.069466590881348,4.374627590179443,26.6199951171875],[6.538949012756348,5.774636745452881,27.5819091796875],[6.538216590881348,4.374627590179443,26.7813720703125],
[6.538216590881348,4.374627590179443,26.7813720703125],[6.538949012756348,5.774636745452881,27.5819091796875],[7.003304481506348,5.774636745452881,27.7581787109375],
[6.538216590881348,4.374627590179443,26.7813720703125],[7.003304481506348,5.774636745452881,27.7581787109375],[7.002572059631348,4.374627590179443,26.9573974609375],
[7.002572059631348,4.374627590179443,26.9573974609375],[7.003304481506348,5.774636745452881,27.7581787109375],[7.459847450256348,5.774636745452881,27.94775390625],
[7.002572059631348,4.374627590179443,26.9573974609375],[7.459847450256348,5.774636745452881,27.94775390625],[7.458870887756348,4.374627590179443,27.14697265625],
[7.458870887756348,4.374627590179443,27.14697265625],[7.459847450256348,5.774636745452881,27.94775390625],[7.904671669006348,5.774636745452881,28.1492919921875],
[7.458870887756348,4.374627590179443,27.14697265625],[7.904671669006348,5.774636745452881,28.1492919921875],[7.903695106506348,4.374627590179443,27.348388671875],
[7.903695106506348,4.374627590179443,27.348388671875],[7.904671669006348,5.774636745452881,28.1492919921875],[8.334847450256348,5.774636745452881,28.361328125],
[7.903695106506348,4.374627590179443,27.348388671875],[8.334847450256348,5.774636745452881,28.361328125],[8.333626747131348,4.374627590179443,27.5601806640625],
[8.333626747131348,4.374627590179443,27.5601806640625],[8.334847450256348,5.774636745452881,28.361328125],[8.746956825256348,5.774636745452881,28.5821533203125],
[8.333626747131348,4.374627590179443,27.5601806640625],[8.746956825256348,5.774636745452881,28.5821533203125],[8.745247840881348,4.374627590179443,27.7808837890625],
[8.745247840881348,4.374627590179443,27.7808837890625],[8.746956825256348,5.774636745452881,28.5821533203125],[9.137581825256348,5.774636745452881,28.81005859375],
[8.745247840881348,4.374627590179443,27.7808837890625],[9.137581825256348,5.774636745452881,28.81005859375],[9.135872840881348,4.374627590179443,28.0086669921875],
[9.135872840881348,4.374627590179443,28.0086669921875],[9.137581825256348,5.774636745452881,28.81005859375],[9.504281044006348,5.774636745452881,29.0433349609375],
[9.135872840881348,4.374627590179443,28.0086669921875],[9.504281044006348,5.774636745452881,29.0433349609375],[9.502327919006348,4.374627590179443,28.2418212890625],
[9.502327919006348,4.374627590179443,28.2418212890625],[9.504281044006348,5.774636745452881,29.0433349609375],[9.843636512756348,5.774636745452881,29.2803955078125],
[9.502327919006348,4.374627590179443,28.2418212890625],[9.843636512756348,5.774636745452881,29.2803955078125],[9.841439247131348,4.374627590179443,28.478515625],
[9.841439247131348,4.374627590179443,28.478515625],[9.843636512756348,5.774636745452881,29.2803955078125],[10.153695106506348,5.774636745452881,29.5191650390625],
[9.841439247131348,4.374627590179443,28.478515625],[10.153695106506348,5.774636745452881,29.5191650390625],[10.151253700256348,4.374627590179443,28.7171630859375],
[2.581184148788452,1.57462477684021,26.779541015625],[2.581184148788452,2.9746339321136475,25.9794921875],[2.960090398788452,2.9746339321136475,25.989990234375],
[2.581184148788452,1.57462477684021,26.779541015625],[2.960090398788452,2.9746339321136475,25.989990234375],[2.960090398788452,1.57462477684021,26.7899169921875],
[2.960090398788452,1.57462477684021,26.7899169921875],[2.960090398788452,2.9746339321136475,25.989990234375],[3.361701726913452,2.9746339321136475,26.0211181640625],
[2.960090398788452,1.57462477684021,26.7899169921875],[3.361701726913452,2.9746339321136475,26.0211181640625],[3.361945867538452,1.57462477684021,26.8211669921875],
[3.361945867538452,1.57462477684021,26.8211669921875],[3.361701726913452,2.9746339321136475,26.0211181640625],[3.783088445663452,2.9746339321136475,26.07275390625],
[3.361945867538452,1.57462477684021,26.8211669921875],[3.783088445663452,2.9746339321136475,26.07275390625],[3.783332586288452,1.57462477684021,26.8729248046875],
[3.783332586288452,1.57462477684021,26.8729248046875],[3.783088445663452,2.9746339321136475,26.07275390625],[4.221077919006348,2.9746339321136475,26.1446533203125],
[3.783332586288452,1.57462477684021,26.8729248046875],[4.221077919006348,2.9746339321136475,26.1446533203125],[4.221077919006348,1.57462477684021,26.9447021484375],
[4.221077919006348,1.57462477684021,26.9447021484375],[4.221077919006348,2.9746339321136475,26.1446533203125],[4.672005653381348,2.9746339321136475,26.2359619140625],
[4.221077919006348,1.57462477684021,26.9447021484375],[4.672005653381348,2.9746339321136475,26.2359619140625],[4.672249794006348,1.57462477684021,27.0362548828125],
[4.672249794006348,1.57462477684021,27.0362548828125],[4.672005653381348,2.9746339321136475,26.2359619140625],[5.132699012756348,2.9746339321136475,26.3463134765625],
[4.672249794006348,1.57462477684021,27.0362548828125],[5.132699012756348,2.9746339321136475,26.3463134765625],[5.133187294006348,1.57462477684021,27.1466064453125],
[5.133187294006348,1.57462477684021,27.1466064453125],[5.132699012756348,2.9746339321136475,26.3463134765625],[5.599740028381348,2.9746339321136475,26.474609375],
[5.133187294006348,1.57462477684021,27.1466064453125],[5.599740028381348,2.9746339321136475,26.474609375],[5.600228309631348,1.57462477684021,27.2750244140625],
[5.600228309631348,1.57462477684021,27.2750244140625],[5.599740028381348,2.9746339321136475,26.474609375],[6.069466590881348,2.9746339321136475,26.6199951171875],
[5.600228309631348,1.57462477684021,27.2750244140625],[6.069466590881348,2.9746339321136475,26.6199951171875],[6.069954872131348,1.57462477684021,27.42041015625],
[6.069954872131348,1.57462477684021,27.42041015625],[6.069466590881348,2.9746339321136475,26.6199951171875],[6.538216590881348,2.9746339321136475,26.7813720703125],
[6.069954872131348,1.57462477684021,27.42041015625],[6.538216590881348,2.9746339321136475,26.7813720703125],[6.538949012756348,1.57462477684021,27.5819091796875],
[6.538949012756348,1.57462477684021,27.5819091796875],[6.538216590881348,2.9746339321136475,26.7813720703125],[7.002572059631348,2.9746339321136475,26.9573974609375],
[6.538949012756348,1.57462477684021,27.5819091796875],[7.002572059631348,2.9746339321136475,26.9573974609375],[7.003304481506348,1.57462477684021,27.7581787109375],
[7.003304481506348,1.57462477684021,27.7581787109375],[7.002572059631348,2.9746339321136475,26.9573974609375],[7.458870887756348,2.9746339321136475,27.14697265625],
[7.003304481506348,1.57462477684021,27.7581787109375],[7.458870887756348,2.9746339321136475,27.14697265625],[7.459847450256348,1.57462477684021,27.94775390625],
[7.459847450256348,1.57462477684021,27.94775390625],[7.458870887756348,2.9746339321136475,27.14697265625],[7.903695106506348,2.9746339321136475,27.348388671875],
[7.459847450256348,1.57462477684021,27.94775390625],[7.903695106506348,2.9746339321136475,27.348388671875],[7.904671669006348,1.57462477684021,28.1492919921875],
[7.904671669006348,1.57462477684021,28.1492919921875],[7.903695106506348,2.9746339321136475,27.348388671875],[8.333626747131348,2.9746339321136475,27.5601806640625],
[7.904671669006348,1.57462477684021,28.1492919921875],[8.333626747131348,2.9746339321136475,27.5601806640625],[8.334847450256348,1.57462477684021,28.361328125],
[8.334847450256348,1.57462477684021,28.361328125],[8.333626747131348,2.9746339321136475,27.5601806640625],[8.745247840881348,2.9746339321136475,27.7808837890625],
[8.334847450256348,1.57462477684021,28.361328125],[8.745247840881348,2.9746339321136475,27.7808837890625],[8.746956825256348,1.57462477684021,28.5821533203125],
[8.746956825256348,1.57462477684021,28.5821533203125],[8.745247840881348,2.9746339321136475,27.7808837890625],[9.135872840881348,2.9746339321136475,28.0086669921875],
[8.746956825256348,1.57462477684021,28.5821533203125],[9.135872840881348,2.9746339321136475,28.0086669921875],[9.137581825256348,1.57462477684021,28.81005859375],
[9.137581825256348,1.57462477684021,28.81005859375],[9.135872840881348,2.9746339321136475,28.0086669921875],[9.502327919006348,2.9746339321136475,28.2418212890625],
[9.137581825256348,1.57462477684021,28.81005859375],[9.502327919006348,2.9746339321136475,28.2418212890625],[9.504281044006348,1.57462477684021,29.0433349609375],
[9.504281044006348,1.57462477684021,29.0433349609375],[9.502327919006348,2.9746339321136475,28.2418212890625],[9.841439247131348,2.9746339321136475,28.478515625],
[9.504281044006348,1.57462477684021,29.0433349609375],[9.841439247131348,2.9746339321136475,28.478515625],[9.843636512756348,1.57462477684021,29.2803955078125],
[9.843636512756348,1.57462477684021,29.2803955078125],[9.841439247131348,2.9746339321136475,28.478515625],[10.151253700256348,2.9746339321136475,28.7171630859375],
[9.843636512756348,1.57462477684021,29.2803955078125],[10.151253700256348,2.9746339321136475,28.7171630859375],[10.153695106506348,1.57462477684021,29.5191650390625],
[2.581184148788452,2.9746339321136475,25.9794921875],[2.581184148788452,4.374627590179443,25.9794921875],[2.960090398788452,4.374627590179443,25.989990234375],
[2.581184148788452,2.9746339321136475,25.9794921875],[2.960090398788452,4.374627590179443,25.989990234375],[2.960090398788452,2.9746339321136475,25.989990234375],
[2.960090398788452,2.9746339321136475,25.989990234375],[2.960090398788452,4.374627590179443,25.989990234375],[3.361701726913452,4.374627590179443,26.0211181640625],
[2.960090398788452,2.9746339321136475,25.989990234375],[3.361701726913452,4.374627590179443,26.0211181640625],[3.361701726913452,2.9746339321136475,26.0211181640625],
[3.361701726913452,2.9746339321136475,26.0211181640625],[3.361701726913452,4.374627590179443,26.0211181640625],[3.783088445663452,4.374627590179443,26.07275390625],
[3.361701726913452,2.9746339321136475,26.0211181640625],[3.783088445663452,4.374627590179443,26.07275390625],[3.783088445663452,2.9746339321136475,26.07275390625],
[3.783088445663452,2.9746339321136475,26.07275390625],[3.783088445663452,4.374627590179443,26.07275390625],[4.221077919006348,4.374627590179443,26.1446533203125],
[3.783088445663452,2.9746339321136475,26.07275390625],[4.221077919006348,4.374627590179443,26.1446533203125],[4.221077919006348,2.9746339321136475,26.1446533203125],
[4.221077919006348,2.9746339321136475,26.1446533203125],[4.221077919006348,4.374627590179443,26.1446533203125],[4.672005653381348,4.374627590179443,26.2359619140625],
[4.221077919006348,2.9746339321136475,26.1446533203125],[4.672005653381348,4.374627590179443,26.2359619140625],[4.672005653381348,2.9746339321136475,26.2359619140625],
[4.672005653381348,2.9746339321136475,26.2359619140625],[4.672005653381348,4.374627590179443,26.2359619140625],[5.132699012756348,4.374627590179443,26.3463134765625],
[4.672005653381348,2.9746339321136475,26.2359619140625],[5.132699012756348,4.374627590179443,26.3463134765625],[5.132699012756348,2.9746339321136475,26.3463134765625],
[5.132699012756348,2.9746339321136475,26.3463134765625],[5.132699012756348,4.374627590179443,26.3463134765625],[5.599740028381348,4.374627590179443,26.474609375],
[5.132699012756348,2.9746339321136475,26.3463134765625],[5.599740028381348,4.374627590179443,26.474609375],[5.599740028381348,2.9746339321136475,26.474609375],
[5.599740028381348,2.9746339321136475,26.474609375],[5.599740028381348,4.374627590179443,26.474609375],[6.069466590881348,4.374627590179443,26.6199951171875],
[5.599740028381348,2.9746339321136475,26.474609375],[6.069466590881348,4.374627590179443,26.6199951171875],[6.069466590881348,2.9746339321136475,26.6199951171875],
[6.069466590881348,2.9746339321136475,26.6199951171875],[6.069466590881348,4.374627590179443,26.6199951171875],[6.538216590881348,4.374627590179443,26.7813720703125],
[6.069466590881348,2.9746339321136475,26.6199951171875],[6.538216590881348,4.374627590179443,26.7813720703125],[6.538216590881348,2.9746339321136475,26.7813720703125],
[6.538216590881348,2.9746339321136475,26.7813720703125],[6.538216590881348,4.374627590179443,26.7813720703125],[7.002572059631348,4.374627590179443,26.9573974609375],
[6.538216590881348,2.9746339321136475,26.7813720703125],[7.002572059631348,4.374627590179443,26.9573974609375],[7.002572059631348,2.9746339321136475,26.9573974609375],
[7.002572059631348,2.9746339321136475,26.9573974609375],[7.002572059631348,4.374627590179443,26.9573974609375],[7.458870887756348,4.374627590179443,27.14697265625],
[7.002572059631348,2.9746339321136475,26.9573974609375],[7.458870887756348,4.374627590179443,27.14697265625],[7.458870887756348,2.9746339321136475,27.14697265625],
[7.458870887756348,2.9746339321136475,27.14697265625],[7.458870887756348,4.374627590179443,27.14697265625],[7.903695106506348,4.374627590179443,27.348388671875],
[7.458870887756348,2.9746339321136475,27.14697265625],[7.903695106506348,4.374627590179443,27.348388671875],[7.903695106506348,2.9746339321136475,27.348388671875],
[7.903695106506348,2.9746339321136475,27.348388671875],[7.903695106506348,4.374627590179443,27.348388671875],[8.333626747131348,4.374627590179443,27.5601806640625],
[7.903695106506348,2.9746339321136475,27.348388671875],[8.333626747131348,4.374627590179443,27.5601806640625],[8.333626747131348,2.9746339321136475,27.5601806640625],
[8.333626747131348,2.9746339321136475,27.5601806640625],[8.333626747131348,4.374627590179443,27.5601806640625],[8.745247840881348,4.374627590179443,27.7808837890625],
[8.333626747131348,2.9746339321136475,27.5601806640625],[8.745247840881348,4.374627590179443,27.7808837890625],[8.745247840881348,2.9746339321136475,27.7808837890625],
[8.745247840881348,2.9746339321136475,27.7808837890625],[8.745247840881348,4.374627590179443,27.7808837890625],[9.135872840881348,4.374627590179443,28.0086669921875],
[8.745247840881348,2.9746339321136475,27.7808837890625],[9.135872840881348,4.374627590179443,28.0086669921875],[9.135872840881348,2.9746339321136475,28.0086669921875],
[9.135872840881348,2.9746339321136475,28.0086669921875],[9.135872840881348,4.374627590179443,28.0086669921875],[9.502327919006348,4.374627590179443,28.2418212890625],
[9.135872840881348,2.9746339321136475,28.0086669921875],[9.502327919006348,4.374627590179443,28.2418212890625],[9.502327919006348,2.9746339321136475,28.2418212890625],
[9.502327919006348,2.9746339321136475,28.2418212890625],[9.502327919006348,4.374627590179443,28.2418212890625],[9.841439247131348,4.374627590179443,28.478515625],
[9.502327919006348,2.9746339321136475,28.2418212890625],[9.841439247131348,4.374627590179443,28.478515625],[9.841439247131348,2.9746339321136475,28.478515625],
[9.841439247131348,2.9746339321136475,28.478515625],[9.841439247131348,4.374627590179443,28.478515625],[10.151253700256348,4.374627590179443,28.7171630859375],
[9.841439247131348,2.9746339321136475,28.478515625],[10.151253700256348,4.374627590179443,28.7171630859375],[10.151253700256348,2.9746339321136475,28.7171630859375],
[10.299447059631348,5.774636745452881,29.6375732421875],[10.153695106506348,5.774636745452881,29.5191650390625],[6.781380653381348,6.574609279632568,28.179443359375],
[6.781380653381348,6.574609279632568,28.179443359375],[11.705208778381348,6.574624538421631,32.1795654296875],[11.694954872131348,6.478204250335693,32.00244140625],
[11.694954872131348,6.478204250335693,32.00244140625],[11.664193153381348,6.383172512054443,31.811279296875],[11.613656044006348,6.290948390960693,31.60888671875],
[11.613656044006348,6.290948390960693,31.60888671875],[11.544075965881348,6.202844142913818,31.3980712890625],[11.456185340881348,6.120172023773193,31.18212890625],
[11.456185340881348,6.120172023773193,31.18212890625],[11.351693153381348,6.044137477874756,30.9639892578125],[11.231575965881348,5.975823879241943,30.7469482421875],
[11.231575965881348,5.975823879241943,30.7469482421875],[11.098031044006348,5.916238307952881,30.5340576171875],[10.952767372131348,5.866265773773193,30.32861328125],
[10.952767372131348,5.866265773773193,30.32861328125],[10.797982215881348,5.826623439788818,30.1334228515625],[10.635872840881348,5.797875881195068,29.9515380859375],
[10.635872840881348,5.797875881195068,29.9515380859375],[10.468880653381348,5.780465602874756,29.785400390625],[10.299447059631348,5.774636745452881,29.6375732421875],
[10.299447059631348,5.774636745452881,29.6375732421875],[6.781380653381348,6.574609279632568,28.179443359375],[11.694954872131348,6.478204250335693,32.00244140625],
[11.694954872131348,6.478204250335693,32.00244140625],[11.613656044006348,6.290948390960693,31.60888671875],[11.456185340881348,6.120172023773193,31.18212890625],
[11.456185340881348,6.120172023773193,31.18212890625],[11.231575965881348,5.975823879241943,30.7469482421875],[10.952767372131348,5.866265773773193,30.32861328125],
[10.952767372131348,5.866265773773193,30.32861328125],[10.635872840881348,5.797875881195068,29.9515380859375],[10.299447059631348,5.774636745452881,29.6375732421875],
[10.299447059631348,5.774636745452881,29.6375732421875],[11.694954872131348,6.478204250335693,32.00244140625],[11.456185340881348,6.120172023773193,31.18212890625],
[11.456185340881348,6.120172023773193,31.18212890625],[10.952767372131348,5.866265773773193,30.32861328125],[10.299447059631348,5.774636745452881,29.6375732421875],
[5.248909950256348,0.77463698387146,2.8045644760131836],[7.498909950256348,1.57462477684021,1.029541015625],[7.498909950256348,0.77463698387146,2.0670156478881836],
[9.499154090881348,4.374627590179443,1.32958984375],[7.498909950256348,5.774636745452881,1.029541015625],[7.498909950256348,6.574624538421631,2.0670156478881836],
[7.498909950256348,2.9746339321136475,0.2294912338256836],[7.498909950256348,1.57462477684021,1.029541015625],[5.225716590881348,3.03482985496521,2.8045644760131836],
[5.248909950256348,6.574624538421631,2.8045644760131836],[7.498909950256348,5.774636745452881,1.029541015625],[5.225716590881348,4.314568996429443,2.8045644760131836],
[9.498909950256348,2.9746339321136475,4.929564476013184],[7.498909950256348,0.77463698387146,3.8294668197631836],[7.498909950256348,0.77463698387146,2.0670156478881836],
[9.498909950256348,2.9746339321136475,4.929564476013184],[7.498909950256348,0.77463698387146,2.0670156478881836],[9.498909950256348,2.9746339321136475,1.32958984375],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.642780303955078],[1.0219019651412964,6.574620723724365,28.641040802001953],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.641040802001953],[1.0219019651412964,6.574620723724365,28.638229370117188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.638229370117188],[1.0219019651412964,6.574620723724365,28.633840560913086],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.633840560913086],[1.0219019651412964,6.574620723724365,28.62702178955078],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.62702178955078],[1.0219019651412964,6.574620723724365,28.616390228271484],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.616390228271484],[1.0219019651412964,6.574620723724365,28.5993709564209],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.5993709564209],[1.0219019651412964,6.574620723724365,28.57093048095703],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.57093048095703],[1.0219019651412964,6.574620723724365,28.520309448242188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.520309448242188],[1.0219019651412964,6.574620723724365,28.420989990234375],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.420989990234375],[1.0219019651412964,6.574620723724365,28.193531036376953],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,28.193531036376953],[1.0219019651412964,6.574620723724365,27.508390426635742],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,27.508390426635742],[1.0219019651412964,6.574620723724365,27.164161682128906],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,27.164161682128906],[1.0219019651412964,6.351510524749756,26.780921936035156],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.351510524749756,26.780921936035156],[1.0219019651412964,5.7746405601501465,25.787460327148438],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.7746405601501465,25.787460327148438],[1.0219019651412964,5.384181022644043,25.56821060180664],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.384181022644043,25.56821060180664],[1.0219019651412964,4.374630928039551,25],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,4.374630928039551,25],[1.0219019651412964,3.9841809272766113,25],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,3.9841809272766113,25],[1.0219019651412964,2.974630832672119,25],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,2.974630832672119,25],[1.0219019651412964,2.5841808319091797,25.219249725341797],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,2.5841808319091797,25.219249725341797],[1.0219019651412964,1.5746209621429443,25.787460327148438],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.5746209621429443,25.787460327148438],[1.0219019651412964,1.351510763168335,26.170700073242188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.351510763168335,26.170700073242188],[1.0219019651412964,0.7746407985687256,27.164161682128906],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.164161682128906],[1.0219019651412964,0.7746407985687256,27.212270736694336],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.212270736694336],[1.0219019651412964,0.7746407985687256,27.386520385742188],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.386520385742188],[1.0219019651412964,0.7746407985687256,27.551090240478516],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.551090240478516],[1.0219019651412964,0.7746407985687256,27.699260711669922],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.699260711669922],[1.0219019651412964,0.7746407985687256,27.827320098876953],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.827320098876953],[1.0219019651412964,0.7746407985687256,27.93334197998047],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,27.93334197998047],[1.0219019651412964,0.7746407985687256,28.017791748046875],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.017791748046875],[1.0219019651412964,0.7746407985687256,28.081871032714844],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.081871032714844],[1.0219019651412964,0.7746407985687256,28.127880096435547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.127880096435547],[1.0219019651412964,0.7746407985687256,28.157930374145508],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.157930374145508],[1.0219019651412964,0.7746407985687256,28.174449920654297],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.174449920654297],[1.0219019651412964,0.7746407985687256,28.179561614990234],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.179561614990234],[1.0219019651412964,0.7746407985687256,28.642780303955078],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.642780303955078],[1.0219019651412964,0.7746407985687256,28.674970626831055],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,28.674970626831055],[1.0219019651412964,0.7746407985687256,29.11625099182129],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.11625099182129],[1.0219019651412964,0.7746407985687256,29.117990493774414],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.117990493774414],[1.0219019651412964,0.7746407985687256,29.120800018310547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.120800018310547],[1.0219019651412964,0.7746407985687256,29.12519073486328],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.12519073486328],[1.0219019651412964,0.7746407985687256,29.13201141357422],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.13201141357422],[1.0219019651412964,0.7746407985687256,29.142641067504883],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.142641067504883],[1.0219019651412964,0.7746407985687256,29.15966033935547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.15966033935547],[1.0219019651412964,0.7746407985687256,29.188100814819336],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.188100814819336],[1.0219019651412964,0.7746407985687256,29.238719940185547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.238719940185547],[1.0219019651412964,0.7746407985687256,29.33803939819336],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.33803939819336],[1.0219019651412964,0.7746407985687256,29.565500259399414],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,29.565500259399414],[1.0219019651412964,0.7746407985687256,30.250640869140625],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,30.250640869140625],[1.0219019651412964,0.7746407985687256,30.594871520996094],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.7746407985687256,30.594871520996094],[1.0219019651412964,0.997750997543335,30.978111267089844],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,0.997750997543335,30.978111267089844],[1.0219019651412964,1.5746209621429443,31.97157096862793],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.5746209621429443,31.97157096862793],[1.0219019651412964,1.9650808572769165,32.190818786621094],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,1.9650808572769165,32.190818786621094],[1.0219019651412964,2.974630832672119,32.759029388427734],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,2.974630832672119,32.759029388427734],[1.0219019651412964,3.3650808334350586,32.759029388427734],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,3.3650808334350586,32.759029388427734],[1.0219019651412964,4.374630928039551,32.759029388427734],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,4.374630928039551,32.759029388427734],[1.0219019651412964,4.76508092880249,32.53977966308594],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,4.76508092880249,32.53977966308594],[1.0219019651412964,5.7746405601501465,31.97157096862793],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.7746405601501465,31.97157096862793],[1.0219019651412964,5.997750759124756,31.588329315185547],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,5.997750759124756,31.588329315185547],[1.0219019651412964,6.574620723724365,30.594871520996094],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.594871520996094],[1.0219019651412964,6.574620723724365,30.54676055908203],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.54676055908203],[1.0219019651412964,6.574620723724365,30.37251091003418],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.37251091003418],[1.0219019651412964,6.574620723724365,30.20794105529785],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.20794105529785],[1.0219019651412964,6.574620723724365,30.059770584106445],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,30.059770584106445],[1.0219019651412964,6.574620723724365,29.931711196899414],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.931711196899414],[1.0219019651412964,6.574620723724365,29.82569122314453],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.82569122314453],[1.0219019651412964,6.574620723724365,29.741241455078125],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.741241455078125],[1.0219019651412964,6.574620723724365,29.677160263061523],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.677160263061523],[1.0219019651412964,6.574620723724365,29.63115119934082],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.63115119934082],[1.0219019651412964,6.574620723724365,29.60110092163086],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.60110092163086],[1.0219019651412964,6.574620723724365,29.584579467773438],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.584579467773438],[1.0219019651412964,6.574620723724365,29.579471588134766],
[1.0219019651412964,6.574620723724365,29.084060668945312],[1.0219019651412964,6.574620723724365,29.579471588134766],[1.0219019651412964,6.574620723724365,29.11625099182129],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.116250991821289],[1.0219019651412964,0.7746407985687256,4.117990493774414],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.117990493774414],[1.0219019651412964,0.7746407985687256,4.120800971984863],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.120800971984863],[1.0219019651412964,0.7746407985687256,4.125190734863281],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.125190734863281],[1.0219019651412964,0.7746407985687256,4.132010459899902],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.132010459899902],[1.0219019651412964,0.7746407985687256,4.142641067504883],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.142641067504883],[1.0219019651412964,0.7746407985687256,4.159660339355469],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.159660339355469],[1.0219019651412964,0.7746407985687256,4.188100814819336],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.188100814819336],[1.0219019651412964,0.7746407985687256,4.238720893859863],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.238720893859863],[1.0219019651412964,0.7746407985687256,4.338040351867676],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.338040351867676],[1.0219019651412964,0.7746407985687256,4.565500259399414],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,4.565500259399414],[1.0219019651412964,0.7746407985687256,5.250640869140625],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,5.250640869140625],[1.0219019651412964,0.7746407985687256,5.594870567321777],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,5.594870567321777],[1.0219019651412964,0.997750997543335,5.978110313415527],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.997750997543335,5.978110313415527],[1.0219019651412964,1.5746209621429443,6.97157096862793],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.5746209621429443,6.97157096862793],[1.0219019651412964,1.9650808572769165,7.190820693969727],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.9650808572769165,7.190820693969727],[1.0219019651412964,2.974630832672119,7.759030342102051],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,2.974630832672119,7.759030342102051],[1.0219019651412964,3.3650808334350586,7.759030342102051],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,3.3650808334350586,7.759030342102051],[1.0219019651412964,4.374630928039551,7.759030342102051],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,4.374630928039551,7.759030342102051],[1.0219019651412964,4.76508092880249,7.539780616760254],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,4.76508092880249,7.539780616760254],[1.0219019651412964,5.7746405601501465,6.97157096862793],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.7746405601501465,6.97157096862793],[1.0219019651412964,5.997750759124756,6.588330268859863],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.997750759124756,6.588330268859863],[1.0219019651412964,6.574620723724365,5.594870567321777],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.594870567321777],[1.0219019651412964,6.574620723724365,5.546760559082031],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.546760559082031],[1.0219019651412964,6.574620723724365,5.37251091003418],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.37251091003418],[1.0219019651412964,6.574620723724365,5.207941055297852],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.207941055297852],[1.0219019651412964,6.574620723724365,5.059770584106445],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,5.059770584106445],[1.0219019651412964,6.574620723724365,4.931711196899414],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.931711196899414],[1.0219019651412964,6.574620723724365,4.825690269470215],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.825690269470215],[1.0219019651412964,6.574620723724365,4.741240501403809],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.741240501403809],[1.0219019651412964,6.574620723724365,4.677160263061523],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.677160263061523],[1.0219019651412964,6.574620723724365,4.63115119934082],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.63115119934082],[1.0219019651412964,6.574620723724365,4.601100921630859],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.601100921630859],[1.0219019651412964,6.574620723724365,4.584580421447754],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.584580421447754],[1.0219019651412964,6.574620723724365,4.579470634460449],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.579470634460449],[1.0219019651412964,6.574620723724365,4.116250991821289],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.116250991821289],[1.0219019651412964,6.574620723724365,4.0840606689453125],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,4.0840606689453125],[1.0219019651412964,6.574620723724365,3.642780303955078],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.642780303955078],[1.0219019651412964,6.574620723724365,3.641040802001953],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.641040802001953],[1.0219019651412964,6.574620723724365,3.638230323791504],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.638230323791504],[1.0219019651412964,6.574620723724365,3.633840560913086],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.633840560913086],[1.0219019651412964,6.574620723724365,3.627020835876465],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.627020835876465],[1.0219019651412964,6.574620723724365,3.616391181945801],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.616391181945801],[1.0219019651412964,6.574620723724365,3.5993709564208984],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.5993709564208984],[1.0219019651412964,6.574620723724365,3.5709304809570312],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.5709304809570312],[1.0219019651412964,6.574620723724365,3.520310401916504],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.520310401916504],[1.0219019651412964,6.574620723724365,3.4209909439086914],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.4209909439086914],[1.0219019651412964,6.574620723724365,3.193531036376953],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,3.193531036376953],[1.0219019651412964,6.574620723724365,2.508390426635742],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,2.508390426635742],[1.0219019651412964,6.574620723724365,2.16416072845459],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.574620723724365,2.16416072845459],[1.0219019651412964,6.351510524749756,1.7809209823608398],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,6.351510524749756,1.7809209823608398],[1.0219019651412964,5.7746405601501465,0.7874603271484375],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.7746405601501465,0.7874603271484375],[1.0219019651412964,5.384181022644043,0.5682106018066406],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,5.384181022644043,0.5682106018066406],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,4.374630928039551,-9.5367431640625e-7],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,3.9841809272766113,-9.5367431640625e-7],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,2.974630832672119,-9.5367431640625e-7],[1.0219019651412964,2.5841808319091797,0.21924877166748047],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,2.5841808319091797,0.21924877166748047],[1.0219019651412964,1.5746209621429443,0.7874603271484375],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.5746209621429443,0.7874603271484375],[1.0219019651412964,1.351510763168335,1.1707000732421875],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,1.351510763168335,1.1707000732421875],[1.0219019651412964,0.7746407985687256,2.16416072845459],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.16416072845459],[1.0219019651412964,0.7746407985687256,2.212270736694336],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.212270736694336],[1.0219019651412964,0.7746407985687256,2.3865203857421875],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.3865203857421875],[1.0219019651412964,0.7746407985687256,2.551091194152832],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.551091194152832],[1.0219019651412964,0.7746407985687256,2.699260711669922],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.699260711669922],[1.0219019651412964,0.7746407985687256,2.8273210525512695],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.8273210525512695],[1.0219019651412964,0.7746407985687256,2.9333410263061523],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,2.9333410263061523],[1.0219019651412964,0.7746407985687256,3.0177907943725586],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.0177907943725586],[1.0219019651412964,0.7746407985687256,3.0818710327148438],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.0818710327148438],[1.0219019651412964,0.7746407985687256,3.1278810501098633],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.1278810501098633],[1.0219019651412964,0.7746407985687256,3.157930374145508],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.157930374145508],[1.0219019651412964,0.7746407985687256,3.1744508743286133],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.1744508743286133],[1.0219019651412964,0.7746407985687256,3.179560661315918],
[1.0219019651412964,0.7746407985687256,3.6749706268310547],[1.0219019651412964,0.7746407985687256,3.179560661315918],[1.0219019651412964,0.7746407985687256,3.642780303955078] ],
faces=[[0,1,2],[3,4,5],[6,7,8],
[9,10,11],[12,13,14],[15,16,17],
[18,19,20],[21,22,23],[24,25,26],
[27,28,29],[30,31,32],[33,34,35],
[36,37,38],[39,40,41],[42,43,44],
[45,46,47],[48,49,50],[51,52,53],
[54,55,56],[57,58,59],[60,61,62],
[63,64,65],[66,67,68],[69,70,71],
[72,73,74],[75,76,77],[78,79,80],
[81,82,83],[84,85,86],[87,88,89],
[90,91,92],[93,94,95],[96,97,98],
[99,100,101],[102,103,104],[105,106,107],
[108,109,110],[111,112,113],[114,115,116],
[117,118,119],[120,121,122],[123,124,125],
[126,127,128],[129,130,131],[132,133,134],
[135,136,137],[138,139,140],[141,142,143],
[144,145,146],[147,148,149],[150,151,152],
[153,154,155],[156,157,158],[159,160,161],
[162,163,164],[165,166,167],[168,169,170],
[171,172,173],[174,175,176],[177,178,179],
[180,181,182],[183,184,185],[186,187,188],
[189,190,191],[192,193,194],[195,196,197],
[198,199,200],[201,202,203],[204,205,206],
[207,208,209],[210,211,212],[213,214,215],
[216,217,218],[219,220,221],[222,223,224],
[225,226,227],[228,229,230],[231,232,233],
[234,235,236],[237,238,239],[240,241,242],
[243,244,245],[246,247,248],[249,250,251],
[252,253,254],[255,256,257],[258,259,260],
[261,262,263],[264,265,266],[267,268,269],
[270,271,272],[273,274,275],[276,277,278],
[279,280,281],[282,283,284],[285,286,287],
[288,289,290],[291,292,293],[294,295,296],
[297,298,299],[300,301,302],[303,304,305],
[306,307,308],[309,310,311],[312,313,314],
[315,316,317],[318,319,320],[321,322,323],
[324,325,326],[327,328,329],[330,331,332],
[333,334,335],[336,337,338],[339,340,341],
[342,343,344],[345,346,347],[348,349,350],
[351,352,353],[354,355,356],[357,358,359],
[360,361,362],[363,364,365],[366,367,368],
[369,370,371],[372,373,374],[375,376,377],
[378,379,380],[381,382,383],[384,385,386],
[387,388,389],[390,391,392],[393,394,395],
[396,397,398],[399,400,401],[402,403,404],
[405,406,407],[408,409,410],[411,412,413],
[414,415,416],[417,418,419],[420,421,422],
[423,424,425],[426,427,428],[429,430,431],
[432,433,434],[435,436,437],[438,439,440],
[441,442,443],[444,445,446],[447,448,449],
[450,451,452],[453,454,455],[456,457,458],
[459,460,461],[462,463,464],[465,466,467],
[468,469,470],[471,472,473],[474,475,476],
[477,478,479],[480,481,482],[483,484,485],
[486,487,488],[489,490,491],[492,493,494],
[495,496,497],[498,499,500],[501,502,503],
[504,505,506],[507,508,509],[510,511,512],
[513,514,515],[516,517,518],[519,520,521],
[522,523,524],[525,526,527],[528,529,530],
[531,532,533],[534,535,536],[537,538,539],
[540,541,542],[543,544,545],[546,547,548],
[549,550,551],[552,553,554],[555,556,557],
[558,559,560],[561,562,563],[564,565,566],
[567,568,569],[570,571,572],[573,574,575],
[576,577,578],[579,580,581],[582,583,584],
[585,586,587],[588,589,590],[591,592,593],
[594,595,596],[597,598,599],[600,601,602],
[603,604,605],[606,607,608],[609,610,611],
[612,613,614],[615,616,617],[618,619,620],
[621,622,623],[624,625,626],[627,628,629],
[630,631,632],[633,634,635],[636,637,638],
[639,640,641],[642,643,644],[645,646,647],
[648,649,650],[651,652,653],[654,655,656],
[657,658,659],[660,661,662],[663,664,665],
[666,667,668],[669,670,671],[672,673,674],
[675,676,677],[678,679,680],[681,682,683],
[684,685,686],[687,688,689],[690,691,692],
[693,694,695],[696,697,698],[699,700,701],
[702,703,704],[705,706,707],[708,709,710],
[711,712,713],[714,715,716],[717,718,719],
[720,721,722],[723,724,725],[726,727,728],
[729,730,731],[732,733,734],[735,736,737],
[738,739,740],[741,742,743],[744,745,746],
[747,748,749],[750,751,752],[753,754,755],
[756,757,758],[759,760,761],[762,763,764],
[765,766,767],[768,769,770],[771,772,773],
[774,775,776],[777,778,779],[780,781,782],
[783,784,785],[786,787,788],[789,790,791],
[792,793,794],[795,796,797],[798,799,800],
[801,802,803],[804,805,806],[807,808,809],
[810,811,812],[813,814,815],[816,817,818],
[819,820,821],[822,823,824],[825,826,827],
[828,829,830],[831,832,833],[834,835,836],
[837,838,839],[840,841,842],[843,844,845],
[846,847,848],[849,850,851],[852,853,854],
[855,856,857],[858,859,860],[861,862,863],
[864,865,866],[867,868,869],[870,871,872],
[873,874,875],[876,877,878],[879,880,881],
[882,883,884],[885,886,887],[888,889,890],
[891,892,893],[894,895,896],[897,898,899],
[900,901,902],[903,904,905],[906,907,908],
[909,910,911],[912,913,914],[915,916,917],
[918,919,920],[921,922,923],[924,925,926],
[927,928,929],[930,931,932],[933,934,935],
[936,937,938],[939,940,941],[942,943,944],
[945,946,947],[948,949,950],[951,952,953],
[954,955,956],[957,958,959],[960,961,962],
[963,964,965],[966,967,968],[969,970,971],
[972,973,974],[975,976,977],[978,979,980],
[981,982,983],[984,985,986],[987,988,989],
[990,991,992],[993,994,995],[996,997,998],
[999,1000,1001],[1002,1003,1004],[1005,1006,1007],
[1008,1009,1010],[1011,1012,1013],[1014,1015,1016],
[1017,1018,1019],[1020,1021,1022],[1023,1024,1025],
[1026,1027,1028],[1029,1030,1031],[1032,1033,1034],
[1035,1036,1037],[1038,1039,1040],[1041,1042,1043],
[1044,1045,1046],[1047,1048,1049],[1050,1051,1052],
[1053,1054,1055],[1056,1057,1058],[1059,1060,1061],
[1062,1063,1064],[1065,1066,1067],[1068,1069,1070],
[1071,1072,1073],[1074,1075,1076],[1077,1078,1079],
[1080,1081,1082],[1083,1084,1085],[1086,1087,1088],
[1089,1090,1091],[1092,1093,1094],[1095,1096,1097],
[1098,1099,1100],[1101,1102,1103],[1104,1105,1106],
[1107,1108,1109],[1110,1111,1112],[1113,1114,1115],
[1116,1117,1118],[1119,1120,1121],[1122,1123,1124],
[1125,1126,1127],[1128,1129,1130],[1131,1132,1133],
[1134,1135,1136],[1137,1138,1139],[1140,1141,1142],
[1143,1144,1145],[1146,1147,1148],[1149,1150,1151],
[1152,1153,1154],[1155,1156,1157],[1158,1159,1160],
[1161,1162,1163],[1164,1165,1166],[1167,1168,1169],
[1170,1171,1172],[1173,1174,1175],[1176,1177,1178],
[1179,1180,1181],[1182,1183,1184],[1185,1186,1187],
[1188,1189,1190],[1191,1192,1193],[1194,1195,1196],
[1197,1198,1199],[1200,1201,1202],[1203,1204,1205],
[1206,1207,1208],[1209,1210,1211],[1212,1213,1214],
[1215,1216,1217],[1218,1219,1220],[1221,1222,1223],
[1224,1225,1226],[1227,1228,1229],[1230,1231,1232],
[1233,1234,1235],[1236,1237,1238],[1239,1240,1241],
[1242,1243,1244],[1245,1246,1247],[1248,1249,1250],
[1251,1252,1253],[1254,1255,1256],[1257,1258,1259],
[1260,1261,1262],[1263,1264,1265],[1266,1267,1268],
[1269,1270,1271],[1272,1273,1274],[1275,1276,1277],
[1278,1279,1280],[1281,1282,1283],[1284,1285,1286],
[1287,1288,1289],[1290,1291,1292],[1293,1294,1295],
[1296,1297,1298],[1299,1300,1301],[1302,1303,1304],
[1305,1306,1307],[1308,1309,1310],[1311,1312,1313],
[1314,1315,1316],[1317,1318,1319],[1320,1321,1322],
[1323,1324,1325],[1326,1327,1328],[1329,1330,1331],
[1332,1333,1334],[1335,1336,1337],[1338,1339,1340],
[1341,1342,1343],[1344,1345,1346],[1347,1348,1349],
[1350,1351,1352],[1353,1354,1355],[1356,1357,1358],
[1359,1360,1361],[1362,1363,1364],[1365,1366,1367],
[1368,1369,1370],[1371,1372,1373],[1374,1375,1376],
[1377,1378,1379],[1380,1381,1382],[1383,1384,1385],
[1386,1387,1388],[1389,1390,1391],[1392,1393,1394],
[1395,1396,1397],[1398,1399,1400],[1401,1402,1403],
[1404,1405,1406],[1407,1408,1409],[1410,1411,1412],
[1413,1414,1415],[1416,1417,1418],[1419,1420,1421],
[1422,1423,1424],[1425,1426,1427],[1428,1429,1430],
[1431,1432,1433],[1434,1435,1436],[1437,1438,1439],
[1440,1441,1442],[1443,1444,1445],[1446,1447,1448],
[1449,1450,1451],[1452,1453,1454],[1455,1456,1457],
[1458,1459,1460],[1461,1462,1463],[1464,1465,1466],
[1467,1468,1469],[1470,1471,1472],[1473,1474,1475],
[1476,1477,1478],[1479,1480,1481],[1482,1483,1484],
[1485,1486,1487],[1488,1489,1490],[1491,1492,1493],
[1494,1495,1496],[1497,1498,1499],[1500,1501,1502],
[1503,1504,1505],[1506,1507,1508],[1509,1510,1511],
[1512,1513,1514],[1515,1516,1517],[1518,1519,1520],
[1521,1522,1523],[1524,1525,1526],[1527,1528,1529],
[1530,1531,1532],[1533,1534,1535],[1536,1537,1538],
[1539,1540,1541],[1542,1543,1544],[1545,1546,1547],
[1548,1549,1550],[1551,1552,1553],[1554,1555,1556],
[1557,1558,1559],[1560,1561,1562],[1563,1564,1565],
[1566,1567,1568],[1569,1570,1571],[1572,1573,1574],
[1575,1576,1577],[1578,1579,1580],[1581,1582,1583],
[1584,1585,1586],[1587,1588,1589],[1590,1591,1592],
[1593,1594,1595],[1596,1597,1598],[1599,1600,1601],
[1602,1603,1604],[1605,1606,1607],[1608,1609,1610],
[1611,1612,1613],[1614,1615,1616],[1617,1618,1619],
[1620,1621,1622],[1623,1624,1625],[1626,1627,1628],
[1629,1630,1631],[1632,1633,1634],[1635,1636,1637],
[1638,1639,1640],[1641,1642,1643],[1644,1645,1646],
[1647,1648,1649],[1650,1651,1652],[1653,1654,1655],
[1656,1657,1658],[1659,1660,1661],[1662,1663,1664],
[1665,1666,1667],[1668,1669,1670],[1671,1672,1673],
[1674,1675,1676],[1677,1678,1679],[1680,1681,1682],
[1683,1684,1685],[1686,1687,1688],[1689,1690,1691],
[1692,1693,1694],[1695,1696,1697],[1698,1699,1700],
[1701,1702,1703],[1704,1705,1706],[1707,1708,1709],
[1710,1711,1712],[1713,1714,1715],[1716,1717,1718],
[1719,1720,1721],[1722,1723,1724],[1725,1726,1727],
[1728,1729,1730],[1731,1732,1733],[1734,1735,1736],
[1737,1738,1739],[1740,1741,1742],[1743,1744,1745],
[1746,1747,1748],[1749,1750,1751],[1752,1753,1754],
[1755,1756,1757],[1758,1759,1760],[1761,1762,1763],
[1764,1765,1766],[1767,1768,1769],[1770,1771,1772],
[1773,1774,1775],[1776,1777,1778],[1779,1780,1781],
[1782,1783,1784],[1785,1786,1787],[1788,1789,1790],
[1791,1792,1793],[1794,1795,1796],[1797,1798,1799],
[1800,1801,1802],[1803,1804,1805],[1806,1807,1808],
[1809,1810,1811],[1812,1813,1814],[1815,1816,1817],
[1818,1819,1820],[1821,1822,1823],[1824,1825,1826],
[1827,1828,1829],[1830,1831,1832],[1833,1834,1835],
[1836,1837,1838],[1839,1840,1841],[1842,1843,1844],
[1845,1846,1847],[1848,1849,1850],[1851,1852,1853],
[1854,1855,1856],[1857,1858,1859],[1860,1861,1862],
[1863,1864,1865],[1866,1867,1868],[1869,1870,1871],
[1872,1873,1874],[1875,1876,1877],[1878,1879,1880],
[1881,1882,1883],[1884,1885,1886],[1887,1888,1889],
[1890,1891,1892],[1893,1894,1895],[1896,1897,1898],
[1899,1900,1901],[1902,1903,1904],[1905,1906,1907],
[1908,1909,1910],[1911,1912,1913],[1914,1915,1916],
[1917,1918,1919],[1920,1921,1922],[1923,1924,1925],
[1926,1927,1928],[1929,1930,1931],[1932,1933,1934],
[1935,1936,1937],[1938,1939,1940],[1941,1942,1943],
[1944,1945,1946],[1947,1948,1949],[1950,1951,1952],
[1953,1954,1955],[1956,1957,1958],[1959,1960,1961],
[1962,1963,1964],[1965,1966,1967],[1968,1969,1970],
[1971,1972,1973],[1974,1975,1976],[1977,1978,1979],
[1980,1981,1982],[1983,1984,1985],[1986,1987,1988],
[1989,1990,1991],[1992,1993,1994],[1995,1996,1997],
[1998,1999,2000],[2001,2002,2003],[2004,2005,2006],
[2007,2008,2009],[2010,2011,2012],[2013,2014,2015],
[2016,2017,2018],[2019,2020,2021],[2022,2023,2024],
[2025,2026,2027],[2028,2029,2030],[2031,2032,2033],
[2034,2035,2036],[2037,2038,2039],[2040,2041,2042],
[2043,2044,2045],[2046,2047,2048],[2049,2050,2051],
[2052,2053,2054],[2055,2056,2057],[2058,2059,2060],
[2061,2062,2063],[2064,2065,2066],[2067,2068,2069],
[2070,2071,2072],[2073,2074,2075],[2076,2077,2078],
[2079,2080,2081],[2082,2083,2084],[2085,2086,2087],
[2088,2089,2090],[2091,2092,2093],[2094,2095,2096],
[2097,2098,2099],[2100,2101,2102],[2103,2104,2105],
[2106,2107,2108],[2109,2110,2111],[2112,2113,2114],
[2115,2116,2117],[2118,2119,2120],[2121,2122,2123],
[2124,2125,2126],[2127,2128,2129],[2130,2131,2132],
[2133,2134,2135],[2136,2137,2138],[2139,2140,2141],
[2142,2143,2144],[2145,2146,2147],[2148,2149,2150],
[2151,2152,2153],[2154,2155,2156],[2157,2158,2159],
[2160,2161,2162],[2163,2164,2165],[2166,2167,2168],
[2169,2170,2171],[2172,2173,2174],[2175,2176,2177],
[2178,2179,2180],[2181,2182,2183],[2184,2185,2186],
[2187,2188,2189],[2190,2191,2192],[2193,2194,2195],
[2196,2197,2198],[2199,2200,2201],[2202,2203,2204],
[2205,2206,2207],[2208,2209,2210],[2211,2212,2213],
[2214,2215,2216],[2217,2218,2219],[2220,2221,2222],
[2223,2224,2225],[2226,2227,2228],[2229,2230,2231],
[2232,2233,2234],[2235,2236,2237],[2238,2239,2240],
[2241,2242,2243],[2244,2245,2246],[2247,2248,2249],
[2250,2251,2252],[2253,2254,2255],[2256,2257,2258],
[2259,2260,2261],[2262,2263,2264],[2265,2266,2267],
[2268,2269,2270],[2271,2272,2273],[2274,2275,2276],
[2277,2278,2279],[2280,2281,2282],[2283,2284,2285],
[2286,2287,2288],[2289,2290,2291],[2292,2293,2294],
[2295,2296,2297],[2298,2299,2300],[2301,2302,2303],
[2304,2305,2306],[2307,2308,2309],[2310,2311,2312],
[2313,2314,2315],[2316,2317,2318],[2319,2320,2321],
[2322,2323,2324],[2325,2326,2327],[2328,2329,2330],
[2331,2332,2333],[2334,2335,2336],[2337,2338,2339],
[2340,2341,2342],[2343,2344,2345],[2346,2347,2348],
[2349,2350,2351],[2352,2353,2354],[2355,2356,2357],
[2358,2359,2360],[2361,2362,2363],[2364,2365,2366],
[2367,2368,2369],[2370,2371,2372],[2373,2374,2375],
[2376,2377,2378],[2379,2380,2381],[2382,2383,2384],
[2385,2386,2387],[2388,2389,2390],[2391,2392,2393],
[2394,2395,2396],[2397,2398,2399],[2400,2401,2402],
[2403,2404,2405],[2406,2407,2408],[2409,2410,2411],
[2412,2413,2414],[2415,2416,2417],[2418,2419,2420],
[2421,2422,2423],[2424,2425,2426],[2427,2428,2429],
[2430,2431,2432],[2433,2434,2435],[2436,2437,2438],
[2439,2440,2441],[2442,2443,2444],[2445,2446,2447],
[2448,2449,2450],[2451,2452,2453],[2454,2455,2456],
[2457,2458,2459],[2460,2461,2462],[2463,2464,2465],
[2466,2467,2468],[2469,2470,2471],[2472,2473,2474],
[2475,2476,2477],[2478,2479,2480],[2481,2482,2483],
[2484,2485,2486],[2487,2488,2489],[2490,2491,2492],
[2493,2494,2495],[2496,2497,2498],[2499,2500,2501],
[2502,2503,2504],[2505,2506,2507],[2508,2509,2510],
[2511,2512,2513],[2514,2515,2516],[2517,2518,2519],
[2520,2521,2522],[2523,2524,2525],[2526,2527,2528],
[2529,2530,2531],[2532,2533,2534],[2535,2536,2537],
[2538,2539,2540],[2541,2542,2543],[2544,2545,2546],
[2547,2548,2549],[2550,2551,2552],[2553,2554,2555],
[2556,2557,2558],[2559,2560,2561],[2562,2563,2564],
[2565,2566,2567],[2568,2569,2570],[2571,2572,2573],
[2574,2575,2576],[2577,2578,2579],[2580,2581,2582],
[2583,2584,2585],[2586,2587,2588],[2589,2590,2591],
[2592,2593,2594],[2595,2596,2597],[2598,2599,2600],
[2601,2602,2603],[2604,2605,2606],[2607,2608,2609],
[2610,2611,2612],[2613,2614,2615],[2616,2617,2618],
[2619,2620,2621],[2622,2623,2624],[2625,2626,2627],
[2628,2629,2630],[2631,2632,2633],[2634,2635,2636],
[2637,2638,2639],[2640,2641,2642],[2643,2644,2645],
[2646,2647,2648],[2649,2650,2651],[2652,2653,2654],
[2655,2656,2657],[2658,2659,2660],[2661,2662,2663],
[2664,2665,2666],[2667,2668,2669],[2670,2671,2672],
[2673,2674,2675],[2676,2677,2678],[2679,2680,2681],
[2682,2683,2684],[2685,2686,2687],[2688,2689,2690],
[2691,2692,2693],[2694,2695,2696],[2697,2698,2699],
[2700,2701,2702],[2703,2704,2705],[2706,2707,2708],
[2709,2710,2711],[2712,2713,2714],[2715,2716,2717],
[2718,2719,2720],[2721,2722,2723],[2724,2725,2726],
[2727,2728,2729],[2730,2731,2732],[2733,2734,2735],
[2736,2737,2738],[2739,2740,2741],[2742,2743,2744],
[2745,2746,2747],[2748,2749,2750],[2751,2752,2753],
[2754,2755,2756],[2757,2758,2759],[2760,2761,2762],
[2763,2764,2765],[2766,2767,2768],[2769,2770,2771],
[2772,2773,2774],[2775,2776,2777],[2778,2779,2780],
[2781,2782,2783],[2784,2785,2786],[2787,2788,2789],
[2790,2791,2792],[2793,2794,2795],[2796,2797,2798],
[2799,2800,2801],[2802,2803,2804],[2805,2806,2807],
[2808,2809,2810],[2811,2812,2813],[2814,2815,2816],
[2817,2818,2819],[2820,2821,2822],[2823,2824,2825],
[2826,2827,2828],[2829,2830,2831],[2832,2833,2834],
[2835,2836,2837],[2838,2839,2840],[2841,2842,2843],
[2844,2845,2846],[2847,2848,2849],[2850,2851,2852],
[2853,2854,2855],[2856,2857,2858],[2859,2860,2861],
[2862,2863,2864],[2865,2866,2867],[2868,2869,2870],
[2871,2872,2873],[2874,2875,2876],[2877,2878,2879],
[2880,2881,2882],[2883,2884,2885],[2886,2887,2888],
[2889,2890,2891],[2892,2893,2894],[2895,2896,2897],
[2898,2899,2900],[2901,2902,2903],[2904,2905,2906],
[2907,2908,2909],[2910,2911,2912],[2913,2914,2915],
[2916,2917,2918],[2919,2920,2921],[2922,2923,2924],
[2925,2926,2927],[2928,2929,2930],[2931,2932,2933],
[2934,2935,2936],[2937,2938,2939],[2940,2941,2942],
[2943,2944,2945],[2946,2947,2948],[2949,2950,2951],
[2952,2953,2954],[2955,2956,2957],[2958,2959,2960],
[2961,2962,2963],[2964,2965,2966],[2967,2968,2969],
[2970,2971,2972],[2973,2974,2975],[2976,2977,2978],
[2979,2980,2981],[2982,2983,2984],[2985,2986,2987],
[2988,2989,2990],[2991,2992,2993],[2994,2995,2996],
[2997,2998,2999],[3000,3001,3002],[3003,3004,3005],
[3006,3007,3008],[3009,3010,3011],[3012,3013,3014],
[3015,3016,3017],[3018,3019,3020],[3021,3022,3023],
[3024,3025,3026],[3027,3028,3029],[3030,3031,3032],
[3033,3034,3035],[3036,3037,3038],[3039,3040,3041],
[3042,3043,3044],[3045,3046,3047],[3048,3049,3050],
[3051,3052,3053],[3054,3055,3056],[3057,3058,3059],
[3060,3061,3062],[3063,3064,3065],[3066,3067,3068],
[3069,3070,3071],[3072,3073,3074],[3075,3076,3077],
[3078,3079,3080],[3081,3082,3083],[3084,3085,3086],
[3087,3088,3089],[3090,3091,3092],[3093,3094,3095],
[3096,3097,3098],[3099,3100,3101],[3102,3103,3104],
[3105,3106,3107],[3108,3109,3110],[3111,3112,3113],
[3114,3115,3116],[3117,3118,3119],[3120,3121,3122],
[3123,3124,3125],[3126,3127,3128],[3129,3130,3131],
[3132,3133,3134],[3135,3136,3137],[3138,3139,3140],
[3141,3142,3143],[3144,3145,3146],[3147,3148,3149],
[3150,3151,3152],[3153,3154,3155],[3156,3157,3158],
[3159,3160,3161],[3162,3163,3164],[3165,3166,3167],
[3168,3169,3170],[3171,3172,3173],[3174,3175,3176],
[3177,3178,3179],[3180,3181,3182],[3183,3184,3185],
[3186,3187,3188],[3189,3190,3191],[3192,3193,3194],
[3195,3196,3197],[3198,3199,3200],[3201,3202,3203],
[3204,3205,3206],[3207,3208,3209],[3210,3211,3212],
[3213,3214,3215],[3216,3217,3218],[3219,3220,3221],
[3222,3223,3224],[3225,3226,3227],[3228,3229,3230],
[3231,3232,3233],[3234,3235,3236],[3237,3238,3239],
[3240,3241,3242],[3243,3244,3245],[3246,3247,3248],
[3249,3250,3251],[3252,3253,3254],[3255,3256,3257],
[3258,3259,3260],[3261,3262,3263],[3264,3265,3266],
[3267,3268,3269],[3270,3271,3272],[3273,3274,3275],
[3276,3277,3278],[3279,3280,3281],[3282,3283,3284],
[3285,3286,3287],[3288,3289,3290],[3291,3292,3293],
[3294,3295,3296],[3297,3298,3299],[3300,3301,3302],
[3303,3304,3305],[3306,3307,3308],[3309,3310,3311],
[3312,3313,3314],[3315,3316,3317],[3318,3319,3320],
[3321,3322,3323],[3324,3325,3326],[3327,3328,3329],
[3330,3331,3332],[3333,3334,3335],[3336,3337,3338],
[3339,3340,3341],[3342,3343,3344],[3345,3346,3347],
[3348,3349,3350],[3351,3352,3353],[3354,3355,3356],
[3357,3358,3359],[3360,3361,3362],[3363,3364,3365],
[3366,3367,3368],[3369,3370,3371],[3372,3373,3374],
[3375,3376,3377],[3378,3379,3380],[3381,3382,3383],
[3384,3385,3386],[3387,3388,3389],[3390,3391,3392],
[3393,3394,3395],[3396,3397,3398],[3399,3400,3401],
[3402,3403,3404],[3405,3406,3407],[3408,3409,3410],
[3411,3412,3413],[3414,3415,3416],[3417,3418,3419],
[3420,3421,3422],[3423,3424,3425],[3426,3427,3428],
[3429,3430,3431],[3432,3433,3434],[3435,3436,3437],
[3438,3439,3440],[3441,3442,3443],[3444,3445,3446],
[3447,3448,3449],[3450,3451,3452],[3453,3454,3455],
[3456,3457,3458],[3459,3460,3461],[3462,3463,3464],
[3465,3466,3467],[3468,3469,3470],[3471,3472,3473],
[3474,3475,3476],[3477,3478,3479],[3480,3481,3482],
[3483,3484,3485],[3486,3487,3488],[3489,3490,3491],
[3492,3493,3494],[3495,3496,3497],[3498,3499,3500],
[3501,3502,3503],[3504,3505,3506],[3507,3508,3509],
[3510,3511,3512],[3513,3514,3515],[3516,3517,3518],
[3519,3520,3521],[3522,3523,3524],[3525,3526,3527],
[3528,3529,3530],[3531,3532,3533],[3534,3535,3536],
[3537,3538,3539],[3540,3541,3542],[3543,3544,3545],
[3546,3547,3548],[3549,3550,3551],[3552,3553,3554],
[3555,3556,3557],[3558,3559,3560],[3561,3562,3563],
[3564,3565,3566],[3567,3568,3569],[3570,3571,3572],
[3573,3574,3575],[3576,3577,3578],[3579,3580,3581],
[3582,3583,3584],[3585,3586,3587],[3588,3589,3590],
[3591,3592,3593],[3594,3595,3596],[3597,3598,3599],
[3600,3601,3602],[3603,3604,3605],[3606,3607,3608],
[3609,3610,3611],[3612,3613,3614],[3615,3616,3617],
[3618,3619,3620],[3621,3622,3623],[3624,3625,3626],
[3627,3628,3629],[3630,3631,3632],[3633,3634,3635],
[3636,3637,3638],[3639,3640,3641],[3642,3643,3644],
[3645,3646,3647],[3648,3649,3650],[3651,3652,3653],
[3654,3655,3656],[3657,3658,3659],[3660,3661,3662],
[3663,3664,3665],[3666,3667,3668],[3669,3670,3671],
[3672,3673,3674],[3675,3676,3677],[3678,3679,3680],
[3681,3682,3683],[3684,3685,3686],[3687,3688,3689],
[3690,3691,3692],[3693,3694,3695],[3696,3697,3698],
[3699,3700,3701],[3702,3703,3704],[3705,3706,3707],
[3708,3709,3710],[3711,3712,3713],[3714,3715,3716],
[3717,3718,3719],[3720,3721,3722],[3723,3724,3725],
[3726,3727,3728],[3729,3730,3731],[3732,3733,3734],
[3735,3736,3737],[3738,3739,3740],[3741,3742,3743],
[3744,3745,3746],[3747,3748,3749],[3750,3751,3752],
[3753,3754,3755],[3756,3757,3758],[3759,3760,3761],
[3762,3763,3764],[3765,3766,3767],[3768,3769,3770],
[3771,3772,3773],[3774,3775,3776],[3777,3778,3779],
[3780,3781,3782],[3783,3784,3785],[3786,3787,3788],
[3789,3790,3791],[3792,3793,3794],[3795,3796,3797],
[3798,3799,3800],[3801,3802,3803],[3804,3805,3806],
[3807,3808,3809],[3810,3811,3812],[3813,3814,3815],
[3816,3817,3818],[3819,3820,3821],[3822,3823,3824],
[3825,3826,3827],[3828,3829,3830],[3831,3832,3833],
[3834,3835,3836],[3837,3838,3839],[3840,3841,3842],
[3843,3844,3845],[3846,3847,3848],[3849,3850,3851],
[3852,3853,3854],[3855,3856,3857],[3858,3859,3860],
[3861,3862,3863],[3864,3865,3866],[3867,3868,3869],
[3870,3871,3872],[3873,3874,3875],[3876,3877,3878],
[3879,3880,3881],[3882,3883,3884],[3885,3886,3887],
[3888,3889,3890],[3891,3892,3893],[3894,3895,3896],
[3897,3898,3899],[3900,3901,3902],[3903,3904,3905],
[3906,3907,3908],[3909,3910,3911],[3912,3913,3914],
[3915,3916,3917],[3918,3919,3920],[3921,3922,3923],
[3924,3925,3926],[3927,3928,3929],[3930,3931,3932],
[3933,3934,3935],[3936,3937,3938],[3939,3940,3941],
[3942,3943,3944],[3945,3946,3947],[3948,3949,3950],
[3951,3952,3953],[3954,3955,3956],[3957,3958,3959],
[3960,3961,3962],[3963,3964,3965],[3966,3967,3968],
[3969,3970,3971],[3972,3973,3974],[3975,3976,3977],
[3978,3979,3980],[3981,3982,3983],[3984,3985,3986],
[3987,3988,3989],[3990,3991,3992],[3993,3994,3995],
[3996,3997,3998],[3999,4000,4001],[4002,4003,4004],
[4005,4006,4007],[4008,4009,4010],[4011,4012,4013],
[4014,4015,4016],[4017,4018,4019],[4020,4021,4022],
[4023,4024,4025],[4026,4027,4028],[4029,4030,4031],
[4032,4033,4034],[4035,4036,4037],[4038,4039,4040],
[4041,4042,4043],[4044,4045,4046],[4047,4048,4049],
[4050,4051,4052],[4053,4054,4055],[4056,4057,4058],
[4059,4060,4061],[4062,4063,4064],[4065,4066,4067],
[4068,4069,4070],[4071,4072,4073],[4074,4075,4076],
[4077,4078,4079],[4080,4081,4082],[4083,4084,4085],
[4086,4087,4088],[4089,4090,4091],[4092,4093,4094],
[4095,4096,4097],[4098,4099,4100],[4101,4102,4103],
[4104,4105,4106],[4107,4108,4109],[4110,4111,4112],
[4113,4114,4115],[4116,4117,4118],[4119,4120,4121],
[4122,4123,4124],[4125,4126,4127],[4128,4129,4130],
[4131,4132,4133],[4134,4135,4136],[4137,4138,4139],
[4140,4141,4142],[4143,4144,4145],[4146,4147,4148],
[4149,4150,4151],[4152,4153,4154],[4155,4156,4157],
[4158,4159,4160],[4161,4162,4163],[4164,4165,4166],
[4167,4168,4169],[4170,4171,4172],[4173,4174,4175],
[4176,4177,4178],[4179,4180,4181],[4182,4183,4184],
[4185,4186,4187],[4188,4189,4190],[4191,4192,4193],
[4194,4195,4196],[4197,4198,4199],[4200,4201,4202],
[4203,4204,4205],[4206,4207,4208],[4209,4210,4211],
[4212,4213,4214],[4215,4216,4217],[4218,4219,4220],
[4221,4222,4223],[4224,4225,4226],[4227,4228,4229],
[4230,4231,4232],[4233,4234,4235],[4236,4237,4238],
[4239,4240,4241],[4242,4243,4244],[4245,4246,4247],
[4248,4249,4250],[4251,4252,4253],[4254,4255,4256],
[4257,4258,4259],[4260,4261,4262],[4263,4264,4265],
[4266,4267,4268],[4269,4270,4271],[4272,4273,4274],
[4275,4276,4277],[4278,4279,4280],[4281,4282,4283],
[4284,4285,4286],[4287,4288,4289],[4290,4291,4292],
[4293,4294,4295],[4296,4297,4298],[4299,4300,4301],
[4302,4303,4304],[4305,4306,4307],[4308,4309,4310],
[4311,4312,4313],[4314,4315,4316],[4317,4318,4319],
[4320,4321,4322],[4323,4324,4325],[4326,4327,4328],
[4329,4330,4331],[4332,4333,4334],[4335,4336,4337],
[4338,4339,4340],[4341,4342,4343],[4344,4345,4346],
[4347,4348,4349],[4350,4351,4352],[4353,4354,4355],
[4356,4357,4358],[4359,4360,4361],[4362,4363,4364],
[4365,4366,4367],[4368,4369,4370],[4371,4372,4373],
[4374,4375,4376],[4377,4378,4379],[4380,4381,4382],
[4383,4384,4385],[4386,4387,4388],[4389,4390,4391],
[4392,4393,4394],[4395,4396,4397],[4398,4399,4400],
[4401,4402,4403],[4404,4405,4406],[4407,4408,4409],
[4410,4411,4412],[4413,4414,4415],[4416,4417,4418],
[4419,4420,4421],[4422,4423,4424],[4425,4426,4427],
[4428,4429,4430],[4431,4432,4433],[4434,4435,4436],
[4437,4438,4439],[4440,4441,4442],[4443,4444,4445],
[4446,4447,4448],[4449,4450,4451],[4452,4453,4454],
[4455,4456,4457],[4458,4459,4460],[4461,4462,4463],
[4464,4465,4466],[4467,4468,4469],[4470,4471,4472],
[4473,4474,4475],[4476,4477,4478],[4479,4480,4481],
[4482,4483,4484],[4485,4486,4487],[4488,4489,4490],
[4491,4492,4493],[4494,4495,4496],[4497,4498,4499],
[4500,4501,4502],[4503,4504,4505],[4506,4507,4508],
[4509,4510,4511],[4512,4513,4514],[4515,4516,4517],
[4518,4519,4520],[4521,4522,4523],[4524,4525,4526],
[4527,4528,4529],[4530,4531,4532],[4533,4534,4535],
[4536,4537,4538],[4539,4540,4541],[4542,4543,4544],
[4545,4546,4547],[4548,4549,4550],[4551,4552,4553],
[4554,4555,4556],[4557,4558,4559],[4560,4561,4562],
[4563,4564,4565],[4566,4567,4568],[4569,4570,4571],
[4572,4573,4574],[4575,4576,4577],[4578,4579,4580],
[4581,4582,4583],[4584,4585,4586],[4587,4588,4589],
[4590,4591,4592],[4593,4594,4595],[4596,4597,4598],
[4599,4600,4601],[4602,4603,4604],[4605,4606,4607],
[4608,4609,4610],[4611,4612,4613],[4614,4615,4616],
[4617,4618,4619],[4620,4621,4622],[4623,4624,4625],
[4626,4627,4628],[4629,4630,4631]]);}

function multiboard_object1Min() = [1.022, 0.775, -0.000];
function multiboard_object1Max() = [11.705, 6.575, 34.950];

module push_fit_object1(scale) {polyhedron(
 points=[[0.4267949163913727,-3.0107696056365967,8.300000190734863],[2.9881601843457606e-16,-3.75,8.300000190734863],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[0.6000000238418579,-2.910769462585449,8.399999618530273],[2.9881601843457606e-16,-3.75,8.300000190734863],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],
[-0.4267949163913727,-3.0107696056365967,8.300000190734863],[0.4267949163913727,-3.0107696056365967,8.300000190734863],[-0.6000000238418579,-2.910769462585449,8.399999618530273],
[-0.6000000238418579,-2.910769462585449,8.399999618530273],[0.4267949163913727,-3.0107696056365967,8.300000190734863],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[2.9881601843457606e-16,-3.75,8.300000190734863],[-0.4267949163913727,-3.0107696056365967,8.300000190734863],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],
[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[-0.4267949163913727,-3.0107696056365967,8.300000190734863],[-0.6000000238418579,-2.910769462585449,8.399999618530273],
[2.9881601843457606e-16,-3.75,8.300000190734863],[0.4267949163913727,-3.0107696056365967,8.300000190734863],[-0.4267949163913727,-3.0107696056365967,8.300000190734863],
[0.699999988079071,-4.449999809265137,8.300000190734863],[0.699999988079071,-4.650000095367432,8.300000190734863],[0.800000011920929,-4.349999904632568,8.399999618530273],
[0.800000011920929,-4.349999904632568,8.399999618530273],[0.699999988079071,-4.650000095367432,8.300000190734863],[0.800000011920929,-4.75,8.399999618530273],
[-0.699999988079071,-4.449999809265137,8.300000190734863],[0.699999988079071,-4.449999809265137,8.300000190734863],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[-0.800000011920929,-4.349999904632568,8.399999618530273],[0.699999988079071,-4.449999809265137,8.300000190734863],[0.800000011920929,-4.349999904632568,8.399999618530273],
[-0.699999988079071,-4.650000095367432,8.300000190734863],[-0.699999988079071,-4.449999809265137,8.300000190734863],[-0.800000011920929,-4.75,8.399999618530273],
[-0.800000011920929,-4.75,8.399999618530273],[-0.699999988079071,-4.449999809265137,8.300000190734863],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[0.699999988079071,-4.650000095367432,8.300000190734863],[-0.699999988079071,-4.650000095367432,8.300000190734863],[0.800000011920929,-4.75,8.399999618530273],
[0.800000011920929,-4.75,8.399999618530273],[-0.699999988079071,-4.650000095367432,8.300000190734863],[-0.800000011920929,-4.75,8.399999618530273],
[0.699999988079071,-4.449999809265137,8.300000190734863],[-0.699999988079071,-4.449999809265137,8.300000190734863],[0.699999988079071,-4.650000095367432,8.300000190734863],
[0.699999988079071,-4.650000095367432,8.300000190734863],[-0.699999988079071,-4.449999809265137,8.300000190734863],[-0.699999988079071,-4.650000095367432,8.300000190734863],
[-6.6099324226379395,2.598330497741699,7.900299072265625],[-6.099999904632568,2.3767027854919434,8.399999618530273],[-2.7380051612854004,6.4702582359313965,7.900299072265625],
[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-6.099999904632568,2.3767027854919434,8.399999618530273],[-2.526702642440796,5.949999809265137,8.399999618530273],
[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-2.526702642440796,5.949999809265137,8.399999618530273],[-2.737846612930298,6.4702534675598145,7.900410175323486],
[-6.610133171081543,2.598139762878418,7.900102615356445],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.6099324226379395,2.598330497741699,7.900299072265625],
[-6.6099324226379395,2.598330497741699,7.900299072265625],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.099999904632568,2.3767027854919434,8.399999618530273],
[-6.099999904632568,2.3767027854919434,8.399999618530273],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[-6.099999904632568,-2.6767027378082275,8.399999618530273],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-2.7380075454711914,-6.75,7.900000095367432],
[-6.099999904632568,-2.6767027378082275,8.399999618530273],[-2.7380075454711914,-6.75,7.900000095367432],[-2.526702642440796,-6.25,8.399999618530273],
[-2.7380075454711914,-6.75,7.900000095367432],[2.7380075454711914,-6.75,7.900008678436279],[-2.526702642440796,-6.25,8.399999618530273],
[-2.526702642440796,-6.25,8.399999618530273],[2.7380075454711914,-6.75,7.900008678436279],[2.526702642440796,-6.25,8.399999618530273],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.099999904632568,2.3767027854919434,8.399999618530273],
[6.099999904632568,2.3767027854919434,8.399999618530273],[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.6099324226379395,2.598330497741699,7.900299072265625],
[6.6099324226379395,2.598330497741699,7.900299072265625],[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.610133171081543,2.598139762878418,7.900102615356445],
[2.526702642440796,-6.25,8.399999618530273],[2.7380075454711914,-6.75,7.900008678436279],[6.099999904632568,-2.6767027378082275,8.399999618530273],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[2.7380075454711914,-6.75,7.900008678436279],[6.610135078430176,-2.8778727054595947,7.900008678436279],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[6.610135078430176,-2.8778727054595947,7.900008678436279],[6.610133171081543,-2.8777408599853516,7.900102615356445],
[2.737846612930298,6.4702534675598145,7.900410175323486],[2.526702642440796,5.949999809265137,8.399999618530273],[2.7380051612854004,6.4702582359313965,7.900299072265625],
[2.7380051612854004,6.4702582359313965,7.900299072265625],[2.526702642440796,5.949999809265137,8.399999618530273],[6.099999904632568,2.3767027854919434,8.399999618530273],
[2.7380051612854004,6.4702582359313965,7.900299072265625],[6.099999904632568,2.3767027854919434,8.399999618530273],[6.6099324226379395,2.598330497741699,7.900299072265625],
[-2.526702642440796,5.949999809265137,8.399999618530273],[2.526702642440796,5.949999809265137,8.399999618530273],[-2.737846612930298,6.4702534675598145,7.900410175323486],
[-2.737846612930298,6.4702534675598145,7.900410175323486],[2.526702642440796,5.949999809265137,8.399999618530273],[2.737846612930298,6.4702534675598145,7.900410175323486],
[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.75,-2.7959415912628174,1],
[-6.75,-2.7959415912628174,1],[-6.610133171081543,-2.8777408599853516,7.900102615356445],[-6.610133171081543,2.598139762878418,7.900102615356445],
[-6.75,-2.7959415912628174,1],[-6.610133171081543,2.598139762878418,7.900102615356445],[-6.75,2.7959415912628174,1],
[-6.610133171081543,2.598139762878418,7.900102615356445],[-6.6099324226379395,2.598330497741699,7.900299072265625],[-6.75,2.7959415912628174,1],
[-6.75,2.7959415912628174,1],[-6.6099324226379395,2.598330497741699,7.900299072265625],[-2.7380051612854004,6.4702582359313965,7.900299072265625],
[-6.75,2.7959415912628174,1],[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-2.7959415912628174,6.75,1],
[-2.7380051612854004,6.4702582359313965,7.900299072265625],[-2.737846612930298,6.4702534675598145,7.900410175323486],[-2.7959415912628174,6.75,1],
[-2.7959415912628174,6.75,1],[-2.737846612930298,6.4702534675598145,7.900410175323486],[2.737846612930298,6.4702534675598145,7.900410175323486],
[-2.7959415912628174,6.75,1],[2.737846612930298,6.4702534675598145,7.900410175323486],[2.7959415912628174,6.75,1],
[2.7959415912628174,6.75,1],[2.737846612930298,6.4702534675598145,7.900410175323486],[2.7380051612854004,6.4702582359313965,7.900299072265625],
[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[0.6000000238418579,-2.910769462585449,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[6.099999904632568,-2.6767027378082275,8.399999618530273],
[0.6000000238418579,-2.910769462585449,8.399999618530273],[6.099999904632568,-2.6767027378082275,8.399999618530273],[6.099999904632568,2.3767027854919434,8.399999618530273],
[0.800000011920929,-4.349999904632568,8.399999618530273],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[-0.800000011920929,-4.349999904632568,8.399999618530273],[6.938893903907228e-17,-3.950000047683716,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],
[-0.800000011920929,-4.349999904632568,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[-6.099999904632568,-2.6767027378082275,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[-6.099999904632568,2.3767027854919434,8.399999618530273],
[-6.099999904632568,2.3767027854919434,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[-2.526702642440796,5.949999809265137,8.399999618530273],
[-2.526702642440796,5.949999809265137,8.399999618530273],[-0.6000000238418579,-2.910769462585449,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],
[-2.526702642440796,5.949999809265137,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],[2.526702642440796,5.949999809265137,8.399999618530273],
[2.526702642440796,5.949999809265137,8.399999618530273],[0.6000000238418579,-2.910769462585449,8.399999618530273],[6.099999904632568,2.3767027854919434,8.399999618530273],
[6.099999904632568,-2.6767027378082275,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[2.526702642440796,-6.25,8.399999618530273],
[2.526702642440796,-6.25,8.399999618530273],[0.800000011920929,-4.349999904632568,8.399999618530273],[0.800000011920929,-4.75,8.399999618530273],
[2.526702642440796,-6.25,8.399999618530273],[0.800000011920929,-4.75,8.399999618530273],[-0.800000011920929,-4.75,8.399999618530273],
[2.526702642440796,-6.25,8.399999618530273],[-0.800000011920929,-4.75,8.399999618530273],[-2.526702642440796,-6.25,8.399999618530273],
[-2.526702642440796,-6.25,8.399999618530273],[-0.800000011920929,-4.75,8.399999618530273],[-0.800000011920929,-4.349999904632568,8.399999618530273],
[-2.526702642440796,-6.25,8.399999618530273],[-0.800000011920929,-4.349999904632568,8.399999618530273],[-6.099999904632568,-2.6767027378082275,8.399999618530273],
[2.7380075454711914,-6.75,7.900008678436279],[2.7959415912628174,-6.75,1],[6.610135078430176,-2.8778727054595947,7.900008678436279],
[6.610135078430176,-2.8778727054595947,7.900008678436279],[2.7959415912628174,-6.75,1],[6.75,-2.7959415912628174,1],
[-2.7380075454711914,-6.75,7.900000095367432],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-2.7959415912628174,-6.75,1],
[-2.7959415912628174,-6.75,1],[-6.610135078430176,-2.8778727054595947,7.900008678436279],[-6.75,-2.7959415912628174,1],
[6.610133171081543,2.598139762878418,7.900102615356445],[6.75,2.7959415912628174,1],[6.6099324226379395,2.598330497741699,7.900299072265625],
[6.6099324226379395,2.598330497741699,7.900299072265625],[6.75,2.7959415912628174,1],[2.7380051612854004,6.4702582359313965,7.900299072265625],
[2.7380051612854004,6.4702582359313965,7.900299072265625],[6.75,2.7959415912628174,1],[2.7959415912628174,6.75,1],
[6.610135078430176,-2.8778727054595947,7.900008678436279],[6.75,-2.7959415912628174,1],[6.610133171081543,-2.8777408599853516,7.900102615356445],
[6.610133171081543,-2.8777408599853516,7.900102615356445],[6.75,-2.7959415912628174,1],[6.610133171081543,2.598139762878418,7.900102615356445],
[6.610133171081543,2.598139762878418,7.900102615356445],[6.75,-2.7959415912628174,1],[6.75,2.7959415912628174,1],
[2.7959415912628174,-6.75,0],[6.75,-2.7959415912628174,0],[2.7959415912628174,-6.75,1],
[2.7959415912628174,-6.75,1],[6.75,-2.7959415912628174,0],[6.75,-2.7959415912628174,1],
[2.7380075454711914,-6.75,7.900008678436279],[-2.7380075454711914,-6.75,7.900000095367432],[2.7959415912628174,-6.75,1],
[2.7959415912628174,-6.75,1],[-2.7380075454711914,-6.75,7.900000095367432],[-2.7959415912628174,-6.75,1],
[2.7959415912628174,-6.75,1],[-2.7959415912628174,-6.75,1],[2.7959415912628174,-6.75,0],
[2.7959415912628174,-6.75,0],[-2.7959415912628174,-6.75,1],[-2.7959415912628174,-6.75,0],
[-6.75,-2.7959415912628174,0],[-2.7959415912628174,-6.75,0],[-6.75,-2.7959415912628174,1],
[-6.75,-2.7959415912628174,1],[-2.7959415912628174,-6.75,0],[-2.7959415912628174,-6.75,1],
[-6.75,2.7959415912628174,0],[-6.75,-2.7959415912628174,0],[-6.75,2.7959415912628174,1],
[-6.75,2.7959415912628174,1],[-6.75,-2.7959415912628174,0],[-6.75,-2.7959415912628174,1],
[-2.7959415912628174,6.75,0],[-6.75,2.7959415912628174,0],[-2.7959415912628174,6.75,1],
[-2.7959415912628174,6.75,1],[-6.75,2.7959415912628174,0],[-6.75,2.7959415912628174,1],
[2.7959415912628174,6.75,0],[-2.7959415912628174,6.75,0],[2.7959415912628174,6.75,1],
[2.7959415912628174,6.75,1],[-2.7959415912628174,6.75,0],[-2.7959415912628174,6.75,1],
[6.75,2.7959415912628174,0],[2.7959415912628174,6.75,0],[6.75,2.7959415912628174,1],
[6.75,2.7959415912628174,1],[2.7959415912628174,6.75,0],[2.7959415912628174,6.75,1],
[6.75,-2.7959415912628174,0],[6.75,2.7959415912628174,0],[6.75,-2.7959415912628174,1],
[6.75,-2.7959415912628174,1],[6.75,2.7959415912628174,0],[6.75,2.7959415912628174,1],
[6.75,-2.7959415912628174,0],[-6.75,-2.7959415912628174,0],[6.75,2.7959415912628174,0],
[6.75,2.7959415912628174,0],[-6.75,-2.7959415912628174,0],[-6.75,2.7959415912628174,0],
[6.75,2.7959415912628174,0],[-6.75,2.7959415912628174,0],[2.7959415912628174,6.75,0],
[2.7959415912628174,6.75,0],[-6.75,2.7959415912628174,0],[-2.7959415912628174,6.75,0],
[2.7959415912628174,-6.75,0],[-2.7959415912628174,-6.75,0],[6.75,-2.7959415912628174,0],
[6.75,-2.7959415912628174,0],[-2.7959415912628174,-6.75,0],[-6.75,-2.7959415912628174,0] ],
 faces=[[0,1,2],[3,4,5],[6,7,8],
[9,10,11],[12,13,14],[15,16,17],
[18,19,20],[21,22,23],[24,25,26],
[27,28,29],[30,31,32],[33,34,35],
[36,37,38],[39,40,41],[42,43,44],
[45,46,47],[48,49,50],[51,52,53],
[54,55,56],[57,58,59],[60,61,62],
[63,64,65],[66,67,68],[69,70,71],
[72,73,74],[75,76,77],[78,79,80],
[81,82,83],[84,85,86],[87,88,89],
[90,91,92],[93,94,95],[96,97,98],
[99,100,101],[102,103,104],[105,106,107],
[108,109,110],[111,112,113],[114,115,116],
[117,118,119],[120,121,122],[123,124,125],
[126,127,128],[129,130,131],[132,133,134],
[135,136,137],[138,139,140],[141,142,143],
[144,145,146],[147,148,149],[150,151,152],
[153,154,155],[156,157,158],[159,160,161],
[162,163,164],[165,166,167],[168,169,170],
[171,172,173],[174,175,176],[177,178,179],
[180,181,182],[183,184,185],[186,187,188],
[189,190,191],[192,193,194],[195,196,197],
[198,199,200],[201,202,203],[204,205,206],
[207,208,209],[210,211,212],[213,214,215],
[216,217,218],[219,220,221],[222,223,224],
[225,226,227],[228,229,230],[231,232,233],
[234,235,236],[237,238,239],[240,241,242],
[243,244,245],[246,247,248],[249,250,251],
[252,253,254],[255,256,257],[258,259,260],
[261,262,263],[264,265,266],[267,268,269],
[270,271,272],[273,274,275],[276,277,278],
[279,280,281],[282,283,284],[285,286,287],
[288,289,290],[291,292,293],[294,295,296],
[297,298,299]]);}

function push_fit_object1Min() = [-6.750, -6.750, 0.000];
function push_fit_object1Max() = [6.750, 6.750, 8.400];

// --- Hex-packing sort helper (quicksort by first element) ---
function _hex_sort(lst) =
    len(lst) <= 1 ? lst :
    let(
        pivot = lst[floor(len(lst) / 2)][0],
        less  = [for (x = lst) if (x[0] <  pivot) x],
        equal = [for (x = lst) if (x[0] == pivot) x],
        more  = [for (x = lst) if (x[0] >  pivot) x]
    )
    concat(_hex_sort(less), equal, _hex_sort(more));

// --- Tray (wall at cube position cut flush with cube's outer face) ---
difference() {
    // Outer shell
    cylinder(h = height, d = diameter, $fn = 128);

    // Inner cavity
    translate([0, 0, bottom_thickness_safe])
        cylinder(h = inner_height + 0.01, d = inner_diameter, $fn = 128);

    // Remove the tray wall that sticks out beyond the cube's outer face
    translate([cube_x + cube_depth, -cube_width / 2, -0.01])
        cube([outer_radius - cube_x - cube_depth + 1, cube_width, height + 0.02]);

    // Optional U-shaped opening in the front wall (opposite side from cube)
    if (notch_enabled)
        front_notch_negative();

    // Optional bottom slot extension from the notch to the tray centre
    if (notch_enabled && extend_notch)
        extended_notch_bottom_negative();

    if (bottom_type == "honeycomb")
        honeycomb_bottom_negative();
    else if (bottom_type == "perforated")
        perforated_bottom_negative();
    else if (bottom_type == "multiboard")
        multiboard_bottom_open_negative();

    if (bottom_type == "multiboard")
        multiboard_bottom_holes_negative();

    // Magnet cavities in the bottom – hexagonal packing
    if (effective_magnets > 0) {
        magnet_z = (magnet_mounting == "top")      ? bottom_thickness_safe - magnet_cav_h :
                   (magnet_mounting == "enclosed") ? (bottom_thickness_safe - magnet_cav_h) / 2 :
                   /* bottom */                      0;
        if (effective_magnets == 1) {
            // single magnet always centred
            translate([0, 0, magnet_z])
                cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
        } else if (effective_magnets == 2 || effective_magnets == 3) {
            // optimal angular placement: evenly spaced on a ring at half max_r
            _max_r = inner_radius - magnet_cav_d / 2;
            _ring_r = _max_r / 2;
            for (i = [0 : effective_magnets - 1])
                translate([_ring_r * cos(i * 360 / effective_magnets), _ring_r * sin(i * 360 / effective_magnets), magnet_z])
                    cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
        } else {
            // hexagonal packing: generate grid, filter to circle, sort by radius, take first N
            _max_r = inner_radius - magnet_cav_d / 2;
            // half the ideal even-spread step, floored at magnet_cav_d + 1 to prevent overlap
            _step = max(magnet_cav_d + 1, _max_r * sqrt(2 * PI / (sqrt(3) * effective_magnets)) / 1.5);
            _hdx  = _step;
            _hdy  = _step * sqrt(3) / 2;
            _ext  = ceil(_max_r / min(_hdx, _hdy)) + 1;
            _candidates = [
                for (row = [-_ext : _ext], col = [-_ext : _ext])
                let(
                    x = col * _hdx + (abs(row) % 2 == 1 ? _hdx / 2 : 0),
                    y = row * _hdy,
                    r = sqrt(x * x + y * y)
                )
                if (r <= _max_r) [r, x, y]
            ];
            _sorted = _hex_sort(_candidates);
            for (i = [0 : min(effective_magnets, len(_sorted)) - 1])
                translate([_sorted[i][1], _sorted[i][2], magnet_z])
                    cylinder(h = magnet_cav_h, d = magnet_cav_d, $fn = 64);
        }
    }

    if (mounting_system == "rails_lite_multibin") {
        for (col = [0:rail_cols - 1]) {
            y_off = (col - (rail_cols - 1) / 2) * peg_spacing;
            translate([cube_x + cube_depth, y_off, 0])
                rail_slot_negative();
        }

        for (col = [0:rail_cols - 1]) {
            y_off = (col - (rail_cols - 1) / 2) * peg_spacing;
            translate([cube_x + cube_depth, y_off, 0])
                back_wall_rect_negative();
        }
    } else if (mounting_system == "screws") {
        for (col = [0:peg_cols - 1]) {
            y_off = (col - (peg_cols - 1) / 2) * peg_spacing;
            translate([0, y_off, 0]) {
                for (row = [0:screw_row_count - 1]) {
                    z_pos = screw_top_row_z - row * peg_spacing;
                    screw_hole_negative(z_pos);
                    screw_head_negative(y_off, z_pos);
                }
            }
        }
    }
}

// --- Cube (part inside inner cavity removed) ---
difference() {
    difference() {
        translate([cube_x, -cube_width / 2, 0])
            cube([cube_depth, cube_width, cube_height]);

        // Subtract the inner cavity so only the wall-thickness portion remains
        cylinder(h = cube_height + 0.01, d = inner_diameter, $fn = 128);
    }

    if (mounting_system == "rails_lite_multibin") {
        for (col = [0:rail_cols - 1]) {
            y_off = (col - (rail_cols - 1) / 2) * peg_spacing;
            translate([cube_x + cube_depth, y_off, 0])
                rail_slot_negative();
        }

        for (col = [0:rail_cols - 1]) {
            y_off = (col - (rail_cols - 1) / 2) * peg_spacing;
            translate([cube_x + cube_depth, y_off, 0])
                back_wall_rect_negative();
        }
    } else if (mounting_system == "screws") {
        for (col = [0:peg_cols - 1]) {
            y_off = (col - (peg_cols - 1) / 2) * peg_spacing;
            translate([0, y_off, 0]) {
                for (row = [0:screw_row_count - 1]) {
                    z_pos = screw_top_row_z - row * peg_spacing;
                    screw_hole_negative(z_pos);
                    screw_head_negative(y_off, z_pos);
                }
            }
        }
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

// --- Pegs on the back face of the cube ---
if (mounting_system == "pegs_round") {
    // top J-hook peg row anchored to the top of the cube
    // top peg Z = cube_height - peg_d_base/2 - peg_offset
    // bottom peg Z = top peg Z - peg_spacing
    for (col = [0:peg_cols - 1]) {
        y_off = (col - (peg_cols - 1) / 2) * peg_spacing;
        difference() {
            translate([cube_x + cube_depth, y_off, cube_height - peg_d_base / 2 - peg_offset - peg_spacing])
                rotate([0, 90, 0])
                    cylinder(h = peg_length, d1 = peg_d_base, d2 = peg_d_tip, $fn = 32);
            cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
        }
    }
    // top J-hook peg row
    for (col = [0:peg_cols - 1]) {
        y_off = (col - (peg_cols - 1) / 2) * peg_spacing;
        difference() {
            translate([cube_x + cube_depth, y_off, cube_height - peg_d_base / 2 - peg_offset])
                j_hook();
            cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
        }
    }
} else if (mounting_system == "pegs_multiboard") {
    // one multiboard peg per column; anchored to the top of the cube
    // peg object bounding box Z [0.000, 34.950], so Z offset = cube_height - 34.950
    for (col = [0:peg_cols - 1]) {
        y_off = (col - (peg_cols - 1) / 2) * peg_spacing;
        difference() {
            translate([cube_x + cube_depth - 1, y_off + 9.664 - 13.4, cube_height - 34.950])
                multiboard_object1(1);
            cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
        }
    }
} else if (mounting_system == "push_fit_multiboard") {
    // push-fit pieces tiled on the cube wall using their 13.5 mm footprint
    for (col = [0:push_fit_cols - 1]) {
        y_off = (col - (push_fit_cols - 1) / 2) * push_fit_spacing_x;
        for (row = [0:push_fit_rows - 1]) {
            z_off = push_fit_row_start_z + row * push_fit_spacing_z;
            difference() {
                translate([cube_x + cube_depth - 1, y_off, z_off])
                    rotate([90, 0, 0])
                        rotate([0, 90, 0])
                            push_fit_object1(1);
                cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
            }
        }
    }
} else if (mounting_system == "bolt_lock_multiboard") {
    // bolt-lock nubs tiled on the cube wall using the same spacing logic as push-fit
    for (col = [0:bolt_lock_cols - 1]) {
        y_off = (col - (bolt_lock_cols - 1) / 2) * bolt_lock_spacing_x;
        for (row = [0:bolt_lock_rows - 1]) {
            z_off = bolt_lock_row_start_z + row * bolt_lock_spacing_z;
            difference() {
                translate([cube_x + cube_depth + bolt_lock_span_x / 2, y_off, z_off])
                    rotate([0, 180, 0])
                        translate([-bolt_lock_center_x, -bolt_lock_center_y, -bolt_lock_center_z])
                            bolt_lock_object1(1);
                cylinder(h = cube_height + 1, d = inner_diameter, $fn = 128);
            }
        }
    }
}


module bolt_lock_octagon_2d(flat_d) {
    circle(r = flat_d / (2 * cos(22.5)), $fn = 8);
}

module bolt_lock_object1(scale) {
    // Procedural approximation of bolt-lock fitting
    // Simplified geometry with main features
    scale([scale, scale, scale]) {
        difference() {
            // Main body with features
            union() {
                // Main octagonal cylinder
                rotate([90, 0, 0])
                    linear_extrude(height = 15.5, center = false, convexity = 8)
                        bolt_lock_octagon_2d(13.2);
                
                // Top extended shroud
                translate([0, 12.5, 5.5])
                    cube([8, 4, 9], center = true);
                
                // Bottom click nubs
                translate([0, 7.5, -1.2])
                    cube([5.5, 3.5, 2], center = true);
                translate([0, 11.5, -1.2])
                    cube([5.5, 3.5, 2], center = true);
                
                // Central key
                translate([0, 10, -0.5])
                    cube([2.8, 3, 1.2], center = true);
            }
            
            // Conical bore (main feature)
            rotate([90, 0, 0]) {
                union() {
                    // Entry cone
                    cylinder(h = 6.5, r1 = 6.3, r2 = 5, $fn = 64);
                    
                    // Main bore
                    translate([0, 0, 6.3])
                        cylinder(h = 8.5, r = 4.9, $fn = 64);
                    
                    // Exit relief
                    translate([0, 0, 14.8])
                        cylinder(h = 1.2, r1 = 4.9, r2 = 3.5, $fn = 64);
                }
            }
        }
    }
}

function bolt_lock_object1Min() = [-4.0, 4.75, -1.15];
function bolt_lock_object1Max() = [4.3, 20.25, 14.35];
