// Diagnostic scene for subtraction verification.
// Left: full result. Right: cutaway result to expose interior.

module cutter_poly() {
    polyhedron(
        points = [
            [0,   0,   0],
            [70,  0,   0],
            [70,  70,  0],
            [0,   70,  0],
            [0,   0,   160],
            [70,  0,   160],
            [70,  70,  160],
            [0,   70,  160]
        ],
        convexity = 10,
        faces = [
            [0,1,2,3],
            [4,5,1,0],
            [7,6,5,4],
            [5,6,2,1],
            [6,7,3,2],
            [7,4,0,3]
        ]
    );
}

module result_model() {
    difference() {
        cube([120, 120, 120]);
        translate([-1, -1, -1])
            scale([1.03, 1.03, 1.03])
                render(convexity = 10)
                    cutter_poly();
    }
}

module section_cutaway() {
    intersection() {
        result_model();
        // Keep only half in Y to expose the tunnel walls.
        translate([0, 0, 0])
            cube([120, 60, 120]);
    }
}

// Left: full model
translate([-80, 0, 0])
    color([0.80, 0.70, 0.15])
        result_model();

// Right: cutaway model
translate([80, 0, 0])
    color([0.80, 0.70, 0.15])
        section_cutaway();

// Ghost cutter to verify placement
translate([-80, 0, 0])
    color([1.0, 0.0, 0.0, 0.25])
        translate([-1, -1, -1])
            scale([1.03, 1.03, 1.03])
                cutter_poly();
