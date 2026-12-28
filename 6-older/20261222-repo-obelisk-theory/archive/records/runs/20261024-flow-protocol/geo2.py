import os, sys, types, math
SRC = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/blissful-wing-0015ba/package/src"
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.regions as R
from obelisk.geometry import Place
P = [(0.3,1.0),(0.6,0.9),(0.6,2.0),(0.85,0.5)]
A = [10,20,30,50,70,90]
for dr in R.DRAWINGS:
    c = {"overlap_uncovered":0,"covered":0,"apart":0}
    for i in range(4):
        for j in range(i+1,4):
            (h1,r1),(h2,r2)=P[i],P[j]
            for a in A:
                p1=Place(r1,0,h1); t_=math.radians(a); p2=Place(r2*math.cos(t_), r2*math.sin(t_), h2)
                if R.member(p2,p1,dr) or R.member(p1,p2,dr): c["covered"]+=1
                elif len(R.components([p1,p2]))==1: c["overlap_uncovered"]+=1
                else: c["apart"]+=1
    print(dr, c)
