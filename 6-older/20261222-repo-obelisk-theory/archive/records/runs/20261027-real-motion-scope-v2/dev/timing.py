# timing only, noise-free records (sigma 0), tracker #64 planning; no blurred record scored
import sys, time, math, random, os
W="/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
sys.path.insert(0, W+"/records/runs/20261027-real-motion-scope")
import timescale_check as T
lik=T.lik
from obelisk.flow import FlowSetting
from obelisk.worlds.flow_world import generate_flow_world
T._init(W+"/records/runs/20261027-ident-test-v5/work/sector_cache.json")
t0=time.process_time()
worlds=[]
for i in range(20):
    c=2.0**random.Random(f"timing64|{i}").uniform(-1,1)
    for d in T.D:
        w=generate_flow_world(seed=7_000_000+i,n_cells=1,n_records=4,interval=T.DT*c,setting=FlowSetting(drawing=d))
        worlds.append([(p.x,p.y,p.height) for p in (cf.cells()[0].place() for cf in w.configurations)])
t1=time.process_time()
print("gen per world (4 records) ms", 1000*(t1-t0)/len(worlds))
n=0
for recs in worlds:
    for x in T.D:
        for w in range(3):
            pl,_=T.places_at(recs[w],x)
            rd=lik.route_distance(T._M,recs[w],recs[w+1],x,0.01)
            n+=1
    lik._MEMO.clear()
t2=time.process_time()
print("score per (window,hyp) ms", 1000*(t2-t1)/n)
