"""Split read/commit semantics for a single lane with one outstanding grant per owner."""
import runpy
from functools import lru_cache
d=runpy.run_path('lanes.py');edges=d['edges']
# Steps that mutate no grade and yield no productive authorization are erased.
# Pending is a bit mask since each role has one possible nontrivial destination.
def moves(x,r,h):
    g,z,f,b=x
    for name,_ in edges((g,z,f),r,h):
        k=1<<'GZF'.index(name)
        if not b&k:yield 0,(g,z,f,b|k)
    if b&1:yield 1,((g+1)%4,z,f,b^1)
    if b&2:yield 1,(g,z^1,f,b^2)
    if b&4:yield 1,(g,z,(f+1)%4,b^4)
Z=(0,0,0,0)
def reach(start,r,h):
    S=set(start);q=list(S)
    while q:
        x=q.pop()
        for _,y in moves(x,r,h):
            if y not in S:S.add(y);q.append(y)
    return S
def bound(start,h,early):
    seen=set()
    @lru_cache(None)
    def go(x,r):
        assert (x,r)not in seen # cached after returning, active before
        seen.add((x,r))
        cand=[c+go(y,r)for c,y in moves(x,r,h)]
        if r and (early or x[2]==2):cand.append(go(x,0))
        if not cand:assert not r and x==Z
        return max(cand,default=0)
    return max(go(x,1)for x in start),len(seen)
for h in (0,1):
    b,n=bound([Z],h,True)
    print('unselected hot',h,'max writes',b,'states',n)
    assert b==4+6*h
# recurrent start may have a pending return from minus
rest={Z,(3,0,0,0),(3,0,0,1)}
on=reach(rest,1,1)
ready={x for x in on if x[2]==2}
assert ready
for x in ready:
    for g,z,f,b in reach([x],1,1):assert z and f==2 and not b&2
off=reach(ready,0,1)
assert {x for x in off if x[2]==0}==rest
assert bound(rest,1,False)[0]==11
print('hot lane',len(on),'on states',len(ready),'ready',len(off),'off states, release invariant PASS')
# Negative control: repeated use of one authorization undoes the acquisition.
assert d['turn'](9,d['turn'](9,8))==8
print('replayed grant cancels the hit')
# Reach an obsolete launch even after losing arbitration
assert (1,0,0,0) in reach([(0,0,0,1)],0,1)
print('late losing launch possible, drains to zero')
