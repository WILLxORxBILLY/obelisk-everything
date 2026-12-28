"""Direct action replay from commands.txt. No half-word or construction routine used."""
from pathlib import Path
from collections import Counter
import hashlib, sys

if not __debug__:
    raise RuntimeError('Assertions required')
print('Python',sys.version.split()[0])
src=Path(__file__).with_name('commands.txt').read_bytes()
print('commands.txt',hashlib.sha256(src).hexdigest())
commands=[tuple(map(int,line.split())) for line in src.splitlines()]
assert len(commands)==4096 and all(0<=f<286<=v<294 and 0<=s<512 for f,v,s in commands)
# Compute one full return for each visible start, tracking the zero-rank offset.
# The rank action is XOR translation and the visited positions ignore the rank.
V=range(294)
def step(i,r,f,v,d):
    if i==f: return v,r^d
    if i==v: return f,r^d
    return i,r
def one(i):
    x,r=i,0
    for cmd in commands:
        x,r=step(x,r,*cmd)
    return x,r
pairs=[one(i) for i in V]
assert set(j for j,h in pairs)==set(V)
seen=set()
reps=[]
for i in V:
    if i in seen: continue
    reps.append(i)
    j,delta=i,0
    start=len(seen)
    while j not in seen:
        seen.add(j)
        j,d=pairs[j]
        delta ^= d
    print('Cycle start',i,'length',len(seen)-start,'rank return XOR',delta)
    assert j==i and len(seen)-start==147 and delta==256
assert len(reps)==2
# Invert the packet's rank map. Columns z₀..z₈ then c₀..c₂ are minus sign bits.
def word(i,r):
    v=i-286
    z=r&63
    missing=(v^(z&7)^(z>>3))&7
    return z|(missing<<6)|((r>>6)<<9)
assert set(word(v,r) for v in range(286,294) for r in range(512))==set(range(4096))
for a in reps:
    flat=[0]*286
    curved=[0]*4096
    rawflat=[set() for _ in flat]
    arrivals=Counter()
    i,r=a,0
    for n in range(294):
        if n==147:
            assert (i,r)==(a,256)
        for cmd in commands:
            if i<286:
                flat[i]+=1
                rawflat[i].add(r)
            else:
                curved[word(i,r)]+=1
            old=i
            i,r=step(i,r,*cmd)
            if i>=286 and i!=old:
                arrivals[i,r]+=1
    assert (i,r)==(a,0)
    assert set(flat)=={4096} and set(curved)=={8}
    assert len(arrivals)==4096 and set(arrivals.values())=={1}
    print('Representative',a,'ticks',sum(flat)+sum(curved),'flat visits each',flat[0],
          'signed word visits each',curved[0],'rank arrivals per curved state',1)
    print('Distinct pad ranks per flat, min/max',min(map(len,rawflat)),max(map(len,rawflat)))
print('PASS')
