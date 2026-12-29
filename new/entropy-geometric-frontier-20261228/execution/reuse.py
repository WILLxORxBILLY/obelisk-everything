"""Find an eight-bit policy in the earlier 4000-actor menu.
Compile one earlier active walk for existence. The policy consults no tape at runtime."""
from pathlib import Path
from collections import Counter
import sys
if not __debug__:
    raise RuntimeError("Use assertions")
print("Python",sys.version.split()[0])
W=[tuple(map(int,s.split())) for s in (Path(__file__).parent/'../sweep/optimal/commands.txt').read_text().splitlines()]
A=set(W)
assert len(W)==4096 and len(A)==4000
def apply(i,a):
    f,v,d=a
    if i==f:return v,d
    if i==v:return f,d
    return i,0

x=u=0
walk=[]
used=Counter()
for _ in range(147):
    for a in W:
        y,d=apply(x,a)
        if x!=y:
            walk.append((x,a))
            used[x]+=1
            u^=d
        x=y
assert x==0 and u==256 and len(walk)==4096
assert all(used[i]==256 for i in range(286,294))
assert all(0<used[i]<=256 for i in range(286))
print("Source lap exchange count",len(walk),"distinct actors moved",len(set(a for i,a in walk)))
print("Flat exit extrema",min(used[i] for i in range(286)),max(used[i] for i in range(286)))
# Compile prepared addresses for a local law using only actors from A.
keys=[]
next_slot=Counter()
for i,a in walk:
    if not next_slot[i] and used[i]<256:
        silent=next(b for b in W if i not in b[:2])
        for _ in range(256-used[i]):
            keys.append(((i,next_slot[i]),silent))
            next_slot[i]+=1
    keys.append(((i,next_slot[i]),a))
    next_slot[i]+=1
policy={key:(a,nxt[1]) for (key,a),(nxt,_) in zip(keys,keys[1:]+keys[:1])}
assert len(policy)==len(keys)==75264
assert set(next_slot.values())=={256}
key=(0,0)
seen=set()
curved=Counter()
flat=Counter()
for t in range(2*len(policy)):
    i,k=key
    if t<len(policy):
        assert key not in seen
        seen.add(key)
    if i<286:flat[i]+=1
    else:curved[i,u]+=1
    cmd,c=policy[key]
    assert cmd in A
    j,d=apply(i,cmd)
    key=j,c
    u^=d
    if t==len(policy)-1:assert (key,u)==((0,0),0)
assert (key,u)==((0,0),256)
assert len(curved)==4096 and set(curved.values())=={1}
assert len(flat)==286 and set(flat.values())=={512}
print("Distinct addresses",len(seen),"all 4000 original actors still permitted")
print("Every signed word once, 512 ticks at each flat. PASS")
