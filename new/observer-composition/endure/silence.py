"""No receiver algebra assumed. Verify the coset and silence tests."""
from bank import *
from tour import Y,record
from pathlib import Path
import json
from itertools import combinations
from collections import Counter
assert len(R)==120 and all(Q[x^y]==Q[x]^Q[y]^B(x,y)for x in V for y in V)
P={(x,y)for x in R for y in R if B(x,y)}
assert len(P)==6720
s={};o=E;done=set()
for t,w in enumerate(Path('positive.txt').read_text().split()):
    for a,b in zip(E,Y):
        if a in o and b in o:s.setdefault((a,b),(t,o.index(a),o.index(b)))
    i,j=map(int,w)
    assert (o[i],o[j]) in P
    done.add((o[i],o[j]));o=step(o,i,j)
assert done==P and len(s)==8
assert list(map(lambda l:tuple(map(int,l.split())),Path('silence.txt').read_text().splitlines()))==sorted(s.values())
print('coverage',len(P),'ordered hits',len(s),'stationary equations')
L={d:{x for x in R if Q[x^d]}for d in V[1:]}
diam=Counter()
for d,A in L.items():
    # Merging x with x+d propagates to y,y+d by using x+y as common actor.
    for x in A:
        one={y for y in A if B(x,y)}
        assert all(Q[x^y] and B(x^d,x^y)for y in one)
        for z in A-one-{x}:assert any(B(z,y) for y in one)
    diam[Q[d],len(A)]+=1
assert all(L[d]&L[d^e]for d,e in combinations(V[1:],2))
print('difference slices',sorted(diam.items()),'connected, all sums witnessed')
def fail(d,x,y):return (B(d,x) and B(d,y))if Q[d] else B(d,x^y)
def verify(panel):
    for x,y in panel:
        assert (x in R and y in R and x!=y and not B(x,y))
        for d in V[1:]:
            alias=any(B(a,b)for a in [x,x^d]for b in [y,y^d] if Q[a] and Q[b])
            assert alias==bool(fail(d,x,y))
def close(d,panel):
    K={0,d};growth=[]
    while True:
        x=next((x for x,y in panel if x not in K and any(fail(k,x,y)for k in K)),None)
        if x is None:return K,growth
        K|={x^v for v in K};growth.append(x)
panel=list(zip(E,Y));verify(panel)
traces=[]
for d in V[1:]:
    K,g=close(d,panel)
    assert len(K)==256
    traces.append(g)
print('all 255 nonzero initial mergers force collapse under eight silences')
for i in range(8):
    assert not any((x>>i)&1 for x,y in panel if x!=E[i])
    assert any((T(x,y)^y)>>i&1 for x,y in P)
# With no prior collapse of a hit, K has to be totally singular.
six=[(4,11),(216,7),(175,64),(92,68),(218,48),(112,157)]
verify(six)
def orth(rows):return [d for d in V if not any(B(d,x) for x in rows)]
ann=orth([x^y for x,y in six])
assert len(ann)==4 and all(Q[t] for t in ann if t)
assert all(any(d and not Q[d] for d in orth([x^y for x,y in t])) for t in combinations(six,5))
print('six silent sum annihilator',ann)
# Choose a maximal singular subspace and compress all positive equations.
K={0}
for x in Z:
    if not any(B(x,y)for y in K):K|={x^y for y in K}
assert len(K)==16 and all(not Q[k] for k in K)
label=[min(x^y for y in K) for x in V]
assert len({label[x]for x in R})==15
assert all(label[x^y]==label[x]^label[y] and label[x^y]!=label[y]for x,y in P)
print('15-value positive model, kernel',sorted(K))
record('evidence/silence.json',json.dumps(dict(panel=panel,six=six,ann=ann,growth=traces,K=sorted(K),
    labels=label,Q=Q,visits=[s[x,y]for x,y in panel]),separators=(',',':'))+'\n')
