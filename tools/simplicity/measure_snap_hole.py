import trimesh, numpy as np, sys
from shapely.geometry import LineString
f, cx, cy, half = sys.argv[1], float(sys.argv[2]), float(sys.argv[3]), float(sys.argv[4])
m=trimesh.load(f)
sub=m.slice_plane([cx-half,0,0],[1,0,0]).slice_plane([cx+half,0,0],[-1,0,0]).slice_plane([0,cy-half,0],[0,1,0]).slice_plane([0,cy+half,0],[0,-1,0])
def hole(z):
    s=sub.section([0,0,1],[0,0,z]); p,T=s.to_2D(to_2D=np.eye(4))
    best=None
    for pc in p.polygons_closed:
        c=pc.centroid
        if abs(c.x-cx)<1.5 and abs(c.y-cy)<1.5 and (best is None or pc.area<best.area): best=pc
    return best
def ray(pc,ang):
    d=np.array([np.cos(np.radians(ang)),np.sin(np.radians(ang))])
    L=LineString([(cx,cy),(cx+d[0]*40,cy+d[1]*40)])
    i=L.intersection(pc.exterior)
    pts=[np.array(g.coords[0]) for g in getattr(i,'geoms',[i])]
    return min(np.linalg.norm(q-[cx,cy]) for q in pts)
angs=[float(a) for a in sys.argv[5].split(",")] if len(sys.argv)>5 else [0,90,180,270,45,135,225,315,22.5]
print("z    "+" ".join(f"{a:>7}" for a in angs)+"   area  nverts")
zs=sorted(set([round(z,2) for z in np.arange(0.02,6.2,0.1)]+[6.18]))
for z in zs:
    pc=hole(z)
    if pc is None: print(z,"none"); continue
    print(f"{z:4.2f} "+" ".join(f"{ray(pc,a):7.3f}" for a in angs)+f" {pc.area:7.1f} {len(pc.exterior.coords)}")
