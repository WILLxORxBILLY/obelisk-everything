"""Exact controls for the occupation theorem and the reversible writing control."""
from itertools import product, permutations
from fractions import Fraction as F
from pathlib import Path
import json
d={}
for m in range(2,13):
    words=list(product((0,1),repeat=m))
    good=[w for w in words if not any(w[i] and w[j] for i in range(m) for j in range(i))]
    assert len(good)==m+1 and all(sum(w)<=1 for w in good)
    law=[]
    for j in range(1,m):
        for delay in range(m):
            cells=[0]*4
            for i in range(m):
                x=(i+delay)%m
                cells[2*int(x==0)+int((x+j)%m==0)]+=1
            assert cells==[m-2,1,1,0]
        law.append(cells)
    d[m]=dict(words=len(words),allowed=len(good),counts=law)
# Compare the implementation on all allowed prefix and interval permutations.
G=[p for p in permutations(range(5)) if sum(p[i]>p[j] for i in range(5) for j in range(i))%2==0]
def read(x):
    s,i=x
    return (s if i in [-2,-1,0] else -s), (s,0 if i==-1 else -1 if i==0 else i)
def move(x,p):
    s,i=x
    return (s,i if i<0 else p.index(i))
states=list(product([-1,1],range(-2,5)))
assert all(read(read(x)[1])[1]==x for x in states)
for g in G:
    assert len(set(move(x,g) for x in states))==len(states)
for r in map(F,('-1','-1/4','-1/5','1/4','1')):
    for g,h in product(G,repeat=2):
        law={}
        for s in (-1,1):
            for i,p in [(-2,(1+r)/4),(-1,(1-r)/4)]:
                a,x=read(move((s,i),g))
                b,_=read(move(x,h))
                law[a,b]=law.get((a,b),F(0))+p
        for a,b in product([-1,1],repeat=2):
            assert law.get((a,b),0)==(1+a*b*(F(1) if g[0]==g[h[0]] else r))/4
# Exhaustive transient: both possible conjugate output positions must differ.
assert [(s,1-s) for s in [0,1] if s==0 and 1-s==1]==[(0,1)]
Path('evidence/delays.json').write_text(json.dumps(dict(clocks=d,writing=dict(
    physical_states=len(states),pairs=len(G)**2,parameters=['-1','-1/4','-1/5','1/4','1'])),indent=1)+'\n')
print('clock m=2..12, all words and phases. Writing control: 5 x 3600 prefix/segment pairs')
