"""Vertical sections (x=0 and y=0 planes) and horizontal sections of snap STLs."""
import trimesh, numpy as np, sys, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
files=sys.argv[1:-1]; out=sys.argv[-1]
fig,axs=plt.subplots(len(files),3,figsize=(18,5*len(files)),squeeze=False)
for row,f in zip(axs,files):
    m=trimesh.load(f)
    for ax,(n,lab,k) in zip(row[:2],[([1,0,0],"plane x=0 (horizontal axis: y)",1),([0,1,0],"plane y=0 (horizontal axis: x)",0)]):
        s=m.section(n,[0,0,m.bounds[:,2].mean()])
        for e in s.discrete: ax.plot(e[:,k],e[:,2],'k-',lw=0.8)
        ax.set_aspect('equal'); ax.grid(True,lw=0.3); ax.set_title(f.split('/')[-1]+": "+lab,fontsize=8)
        ax.set_xticks(np.arange(np.floor(m.bounds[0,k]),np.ceil(m.bounds[1,k])+1,1)); ax.tick_params(labelsize=5)
    ax=row[2]
    for z,c in [(0.1,'r'),(1.5,'b'),(3.0,'g'),(5.0,'m')]:
        s=m.section([0,0,1],[0,0,z])
        if s is None: continue
        for e in s.discrete: ax.plot(e[:,0],e[:,1],c+'-',lw=0.7)
    ax.set_aspect('equal'); ax.grid(True,lw=0.3); ax.set_title("z=0.1 r, 1.5 b, 3.0 g, 5.0 m",fontsize=8)
plt.tight_layout(); plt.savefig(out,dpi=110)
