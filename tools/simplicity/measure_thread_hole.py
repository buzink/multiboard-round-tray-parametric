import trimesh, numpy as np, sys
from shapely.geometry import Point
f, cx, cy, half = sys.argv[1], float(sys.argv[2]), float(sys.argv[3]), float(sys.argv[4])
m=trimesh.load(f)
sub=m.slice_plane([cx-half,0,0],[1,0,0]).slice_plane([cx+half,0,0],[-1,0,0]).slice_plane([0,cy-half,0],[0,1,0]).slice_plane([0,cy+half,0],[0,-1,0])
print(" z    rmin   rmax   centroid-offset")
for z in sorted(set([round(z,2) for z in np.arange(0.02,6.2,0.2)]+[6.18])):
    s=sub.section([0,0,1],[0,0,z]); p,T=s.to_2D(to_2D=np.eye(4))
    best=None
    for pc in p.polygons_closed:
        c=pc.centroid
        if abs(c.x-cx)<1.5 and abs(c.y-cy)<1.5 and (best is None or pc.area<best.area): best=pc
    r=np.linalg.norm(np.array(best.exterior.coords)-[cx,cy],axis=1)
    c=best.centroid
    print(f"{z:4.2f} {r.min()*2:6.3f} {r.max()*2:6.3f}  ({c.x-cx:+.2f},{c.y-cy:+.2f})  (diameters)")
