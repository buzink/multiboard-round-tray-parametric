import trimesh, numpy as np, sys
f, cx, cy, half = sys.argv[1], float(sys.argv[2]), float(sys.argv[3]), float(sys.argv[4])
zs=[float(z) for z in sys.argv[5].split(",")]
m=trimesh.load(f)
sub=m.slice_plane([cx-half,0,0],[1,0,0]).slice_plane([cx+half,0,0],[-1,0,0]).slice_plane([0,cy-half,0],[0,1,0]).slice_plane([0,cy+half,0],[0,-1,0])
for z in zs:
    s=sub.section([0,0,1],[0,0,z]); p,T=s.to_2D(to_2D=np.eye(4))
    best=None
    for pc in p.polygons_closed:
        c=pc.centroid
        if abs(c.x-cx)<1.5 and abs(c.y-cy)<1.5 and (best is None or pc.area<best.area): best=pc
    pts=np.array(best.simplify(0.005).exterior.coords)-[cx,cy]
    # keep first quadrant 0..90 deg
    a=np.degrees(np.arctan2(pts[:,1],pts[:,0]))
    q=pts[(a>=-0.5)&(a<=90.5)]
    q=q[np.argsort(np.arctan2(q[:,1],q[:,0]))]
    print(f"z={z}: {len(pts)} pts; quadrant:", " ".join(f"({x:.3f},{y:.3f})" for x,y in q))
