import os, sys, types, time, math
SRC = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/blissful-wing-0015ba/package/src"
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.flow as F, obelisk.regions as R
from obelisk.geometry import Place
H = [round(0.05*k,2) for k in range(1,20)]; Dp = [0.005,0.02,0.05,0.1,0.2,0.5,1,2,4]
s_big = sum(1 for h in H for d in Dp if math.hypot(1-h+d, 1-h) > math.sqrt(2))
print("start grid", len(H)*len(Dp), "sector s>sqrt2:", s_big)
t=time.time(); bad=0
for h in H:
    for d in Dp:
        r=1-h+d
        for dr in R.DRAWINGS:
            g = F.gradient([F.FlowCell("x", r, 0.0, h)], F.FlowSetting(drawing=dr))[0]
            if not (g[0] > 0 and g[2] > 0): bad+=1
print("direction smoke: violations", bad, f"{time.time()-t:.1f} s")
P = [(0.3,1.0),(0.6,0.9),(0.6,2.0),(0.85,0.5)]
A = [20,50,90]
cls = {}
for dr in R.DRAWINGS:
    c = {"overlap_uncovered":0,"covered":0,"apart":0}
    for i,(h1,r1) in enumerate(P):
        for j,(h2,r2) in enumerate(P):
            if i==j: continue
            for a in A:
                p1=Place(r1,0,h1); t_=math.radians(a); p2=Place(r2*math.cos(t_), r2*math.sin(t_), h2)
                if R.member(p2,p1,dr) or R.member(p1,p2,dr): c["covered"]+=1
                elif len(R.components([p1,p2]))==1: c["overlap_uncovered"]+=1
                else: c["apart"]+=1
    cls[dr]=c
print("attraction grid", cls)
for (h1,r1,h2,r2,a) in [(0.45,1.4,0.45,1.4,40),(0.45,1.4,0.45,1.4,90),(0.75,1.0,0.6,1.3,40),(0.75,1.0,0.75,1.0,90)]:
    p1=Place(r1,0,h1); t_=math.radians(a); p2=Place(r2*math.cos(t_), r2*math.sin(t_), h2)
    print("descent start", (h1,r1,h2,r2,a), "groups", R.components([p1,p2]), {dr:(R.member(p2,p1,dr),R.member(p1,p2,dr)) for dr in R.DRAWINGS}, "hw", round(math.degrees(R.wedge_half_width(p1)),1), round(math.degrees(R.wedge_half_width(p2)),1))
o, p = Place(3,0,0.9), Place(2,0,0.6)
print("tucked:", {dr: R.member(p,o,dr) for dr in R.DRAWINGS})
t=time.time(); g=F.gradient([F.FlowCell("a",1.4,0,0.45),F.FlowCell("b",1.4*math.cos(math.radians(40)),1.4*math.sin(math.radians(40)),0.45)],F.FlowSetting(drawing="tent",max_step=0.01)); print("2-cell tent gradient", f"{time.time()-t:.2f} s")
