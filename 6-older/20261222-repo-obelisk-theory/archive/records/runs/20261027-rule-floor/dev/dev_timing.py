import sys, time, math
ROOT="/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
sys.path.insert(0, ROOT+"/records/runs/20261024-ident-protocol")
import lik
from obelisk.flow import FlowSetting
from obelisk.worlds import flow_world
for d in lik.DRAWINGS:
    t=time.process_time()
    for s in range(900000, 900040):
        w=flow_world.generate_flow_world(seed=s, n_cells=1, n_records=2, interval=0.25, setting=FlowSetting(drawing=d))
    a=time.process_time()-t
    t=time.process_time()
    for s in range(900000, 900040):
        w2=flow_world.generate_flow_world(seed=s, n_cells=1, n_records=2, interval=0.25, setting=FlowSetting(drawing=d), scale=1.0)
    b=time.process_time()-t
    print(d, "per world default %.1f ms, scale=1 %.1f ms"%(a/40*1e3, b/40*1e3))
model=lik.Model(lik.SectorCache.load(ROOT+"/records/runs/20261027-ident-test-v5/work/sector_cache.json"))
# finite-difference smoothness of the end map
def end_rh(r,h,d):
    r,h,l=lik.onto_domain(r,h)
    if l: return r,h
    p,_,_=lik.flow(model,r,h,d,"gradient",max_time=0.25); return p[-1][1],p[-1][2]
G=[((1.0 - h) + dep, h) for h in (0.1, 0.3, 0.5, 0.7, 0.9) for dep in (0.05, 0.2, 0.5, 1.0, 2.0)]
for g in (0,5,9,12,24):
    r,h=G[g]
    for d in lik.DRAWINGS:
        row=[]
        for dl in (1e-2,3e-3,1e-3,3e-4,1e-4,3e-5):
            lik._MEMO.clear()
            a=end_rh(r+dl,h,d); b=end_rh(r-dl,h,d); c=end_rh(r,h+dl,d); e=end_rh(r,h-dl,d)
            J=[(a[0]-b[0])/(2*dl),(c[0]-e[0])/(2*dl),(a[1]-b[1])/(2*dl),(c[1]-e[1])/(2*dl)]
            row.append("δ=%g:"%dl+",".join("%.4f"%x for x in J))
        print(g,d," | ".join(row))
t=time.process_time()
for i in range(200):
    lik._MEMO.clear()
    for d in lik.DRAWINGS: lik.predict_end(model,(G[9][0]+0.001*i,0.0,G[9][1]),d,0.25)
print("plug 3 predictions G9 %.2f ms"%((time.process_time()-t)/200*1e3))
