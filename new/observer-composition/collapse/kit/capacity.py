"""Exact live recipient alphabet. Prove upper bounds with actual rank-four turns."""
from pulse import turn,actor,shortest,perm,mul,I,pair,inv,comm,pins,walk
from register import controls
from functools import lru_cache
from pathlib import Path
import json

open_star='353x353x5x58'
star=[15,14,13,8]
D=mul(pair(1,2),pair(0,3))
V={mul(pair(1,3),pair(0,2)),mul(pair(0,1),pair(2,3)),D}
C=perm('x5x5',1)
assert perm('x5x5',0)==I and {comm(d,C) for d in V}==V
assert all(sorted(turn(a,x) for x in star)==sorted(star) for a in [1,2,3,5])
assert all(walk(n,t,open_star)==star[t] for n in range(2) for t in [1,2])
@lru_cache(None)
def one():
    # Branch pair on the anchored star. Diagonal S3 plus localized 3-cycles.
    M={(I,I):''}
    Q=list(M)
    for a,b in Q:
        for t in '35x':
            g=(mul(a,perm(t,0)),mul(b,perm(t,1)))
            if g not in M:M[g]=M[a,b]+t;Q.append(g)
    return {v:M[I,v] for v in V}
def isolate(k,d):
    if k==1:return one()[d]
    y=pins[k-1]
    r=isolate(k-1,next(a for a in V if comm(a,C)==d))
    c=y+'5'+y+'5'
    return r+c+r[::-1]+c[::-1]
def narrow(k):
    return open_star+isolate(k,D)+open_star[::-1]
def test(k,w):
    z=[1,2]*(1<<k)
    used=[2]
    for a in w:
        z=[turn(actor(a,i//2),p) for i,p in enumerate(z)]
        used.append(len(set(z)))
    assert z==[1,2]*((1<<k)-1)+[2,1]
    return used
if __name__=='__main__':
    rows=[]
    for k,b in [(1,3),(2,4),(2,5),(2,6)]:
        w=shortest(k,b)
        v=test(k,w)
        assert max(v)==b and test(k,w[::-1])==v[::-1]
        rows.append(dict(k=k,bound=b,word=w,counts=v))
    assert [len(r['word']) for r in rows]==[14,23,19,17]
    controls(rows[1]['word'],'Narrow.obl')
    sample=[]
    for k in range(1,9):
        w=narrow(k)
        v=test(k,w)
        assert max(v)<=4 and test(k,w[::-1])==v[::-1]
        sample.append(len(w))
    print('Minimum turns at peak 3 for x, at peaks 4,5,6 for xy',[(r['word'],len(r['word'])) for r in rows])
    print('Four-value star construction through eight controls',sample)
    Path('capacity.json').write_text(json.dumps(dict(rows=rows,starLengths=sample),indent=2)+'\n')
