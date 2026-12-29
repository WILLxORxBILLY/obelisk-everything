"""One projected lap suffices. Determine the period of every tested support."""
from pathlib import Path
from runpy import run_path
from collections import Counter
import sys
if not __debug__: raise RuntimeError("Enable assertions")
r=run_path(str(Path(__file__).resolve().parents[2]/'execution'/'ring.py'))
L=294*256
Z=set(range(7))
masks=[(v,Z) for v in range(286,294)]+[(286,(Z-{0})|{i}) for i in range(7,286)]+[(286,(Z-{i})|{7}) for i in range(1,7)]
assert len(masks)==293

def report(visible):
    assert len(visible)==L and Counter(visible)==Counter({i:256 for i in range(294)})
    pos={v:[j for j,i in enumerate(visible) if i==v] for v in range(286,294)}
    periods=Counter()
    wins=[]
    for n,(v,S) in enumerate(masks):
        T=S|{v}
        E=bytes(i in T for i in visible)
        p=(E+E).index(E,1)
        classes=len({t%p for t in pos[v]})
        periods[p,classes]+=1
        if classes==1:wins.append(n)
    print('counts by (projected period, report values)',sorted(periods.items()))
    print('passing indices',wins)
    return wins,periods

def sharp():
    # Each entry is (flat block length, 256 flat names).
    slots=[(1,[i]*256) for i in [0,1,2,7]]
    slots+=[(4,[3+t//64 for t in range(256)]),(256,list(range(8,264))),
            (21,[264+min(t//12,21) for t in range(256)]),
            (1,[264+min(t//4,21) for t in range(256)])]
    z=[]
    for t in range(256):
        for j,(n,flat) in enumerate(slots):
            z.append((286+j,t))
            z.extend([(flat[t],t)]*n)
    menu=set()
    for (i,u),(j,v) in zip(z,z[1:]+[(286,256)]):
        if i==j:assert i<286 and u==v
        else:
            cmd=(min(i,j),max(i,j),u^v)
            assert r['press'](i,u,cmd)==(j,v)
            menu.add(cmd)
    assert all(any(f!=i for f,v,d in menu) for i in range(286))
    assert {u for i,u in z if i==286}==set(range(256))
    assert {(i,u^h) for i,u in z if i>=286 for h in (0,256)}=={
        (i,u) for i in range(286,294) for u in range(512)}
    return [i for i,u in z]

print('Python',sys.version.split()[0])
_,tour=r['verify'](False)
wins,periods=report([i for i,k,u,c in tour])
assert not wins and periods==Counter({(L,256):293})
wins,_=report(sharp())
assert wins==list(range(9))+[287,288]
print('PASS')
