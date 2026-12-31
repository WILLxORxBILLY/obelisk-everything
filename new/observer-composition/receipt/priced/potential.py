"""Produce compact witness bounds for Lean. Python's optimizer is outside the kernel."""
from itertools import permutations
from heapq import *
from prices import write
ps=list(permutations(range(4)))
def go(p,a):
    v=list(p);v[a],v[a+1]=v[a+1],v[a]
    return tuple(v)
def add(m,p):return m | ((1<<p[0])>>1)
def finish(g,p):
    return [True,p==ps[0],p[-1]==3,min(p[2:])==2][g]
def pack(z,k):return sum(v<<(k*i) for i,v in enumerate(z))
def costs(g,k):
    rev={(p,m):[] for p in ps for m in range(8)}
    for p,m in rev:
        for a in range(3):
            v=go(p,a)
            rev[v,add(m,v)].append(((p,m),int(a>=k)))
    Q=[(0,(p,7)) for p in ps if finish(g,p)]
    heapify(Q);D={}
    while Q:
        c,z=heappop(Q)
        if z in D:continue
        D[z]=c
        for v,b in rev[z]:heappush(Q,(b+c,v))
    assert len(D)==192 and max(D.values())<16
    return pack([D[z] for z in rev],4)
def data():
    a=[costs(i,j) for i in range(4) for j in range(3)]
    assert [x%16 for x in a]==[6,3,1,12,6,2,9,5,2,10,5,1]
    return dict(basis=pack([j for p in ps for j in p],2),
                swap=pack([ps.index(go(p,j)) for p in ps for j in range(3)],5),
                labels='\n'.join('  | '+str(i)+' => '+str(q) for i,q in enumerate(a)))
if __name__=='__main__':
    from pathlib import Path
    s=Path('Path.in').read_text()
    for k,q in data().items():s=s.replace('@'+k+'@',str(q))
    write('Path.lean',s)
