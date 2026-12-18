"""Outer profile of a snap: distance from center to the outside along given angles, per z."""
import trimesh, numpy as np, sys
from shapely.geometry import LineString
from shapely.ops import unary_union
f=sys.argv[1]; angs=[float(a) for a in (sys.argv[2] if len(sys.argv)>2 else "0,90,180,270,45,135,225,315").split(",")]
step=float(sys.argv[3]) if len(sys.argv)>3 else 0.1
m=trimesh.load(f); z0,z1=m.bounds[0,2],m.bounds[1,2]
print("z     "+" ".join(f"{a:>7}" for a in angs)+"    area  holes")
for z in np.arange(z0+0.02,z1,step).tolist()+[z1-0.02]:
    s=m.section([0,0,1],[0,0,z])
    if s is None: continue
    p,_=s.to_2D(to_2D=np.eye(4))
    U=unary_union(p.polygons_full)
    out=[]
    for a in angs:
        d=np.array([np.cos(np.radians(a)),np.sin(np.radians(a))])
        i=LineString([(0,0),tuple(d*40)]).intersection(U)
        out.append(max((np.hypot(*c) for g in getattr(i,'geoms',[i]) for c in g.coords), default=0))
    nh=sum(len(q.interiors) for q in getattr(U,'geoms',[U]))
    print(f"{z:5.2f} "+" ".join(f"{v:7.3f}" for v in out)+f" {U.area:7.1f} {nh}")
