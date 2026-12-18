// Test: subtract a simple hand-written polyhedron from a cube.
// If this works, difference() with polyhedrons is fine.

// Known-good polyhedron prism using documented OpenSCAD face winding.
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

difference() {
    cube([120, 120, 120]);

    // Oversize and offset a little to avoid coincident faces/edges.
    translate([-1, -1, -1])
        scale([1.03, 1.03, 1.03])
            render(convexity = 10)
                cutter_poly();
}
