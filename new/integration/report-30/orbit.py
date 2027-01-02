"""Identify the optimal tables with a native signed orbit and certify the compressed spectrum."""
import sys,io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from operators import *
import sympy as sp
from functools import reduce
from operator import xor
from itertools import combinations,permutations
f0=int('6910b08288e01000a4484420868b8234c908865927c48c421ad8a04004140000',16)
axes=[x for x in V if not q[x] and x]
def bits(s):return sum(1<<x for x in s)
def errors(t):return sum((t>>x^t>>y^t>>z^r)&1 for x,y,z,r in S['lines'])
assert errors(f0)==315 and not f0&~bits(axes)
def span(X):
    r=[0]
    for a in X:r+=[v^a for v in r]
    return r
characters=span([bits(x for x in axes if B(i,x))for i in E])
assert len(set(characters))==256
def canon(t):return min(a^t for a in characters)
def orbit(menu):
    table={a:[(x,1<<f(a,x),int(sg(a,x)<0))for x in axes]for a in menu}
    def act(a,t):return sum(j for x,j,u in table[a]if (t>>x^u)&1)
    seed=canon(f0)
    dist={seed:0};queue=deque([seed])
    while queue:
        x=queue.popleft()
        for a in menu:
            t=act(a,x)
            assert act(a,t)==x^bits(y for y in axes if B(a,y))
            y=canon(t)
            if y not in dist:
                dist[y]=dist[x]+1
                queue.append(y)
    return dist
local=[x^y for u in [D['L'],D['R']]for x,y in combinations(u,2)]
d1=orbit(E);d2=orbit(local)
assert len(d2)==len(d1)==240 and set(d1)==set(d2)
assert len(span(local[:4]+local[10:14]))==256
mon=lambda t:sum((-1)**(t>>x&1)*G[x]for x in axes)
for a in d1:
    R=mon(a)+3*I
    assert errors(a)==315 and np.array_equal(R@R,48*R) and R.trace()==48
defects=[]
for k in [0,1,2,4,8,16,32,64,100,135]:
    a=f0^bits(axes[:k]);R=mon(a)+3*I
    assert (R@R).trace()==48**2 and 48**3-(R@R@R).trace()==192*(errors(a)-315)
    defects.append([k,errors(a)])
R=(mon(f0)+3*I).astype(np.int64)
ch=[sum((-1)**B(x,y)for y in H)for x in V]
M={c:sum(G[t]@R@G[t].T for t in V if ch[t]==c) for c in sorted(set(ch))}
eq=np.array_equal
assert eq(sum(M.values()),768*I) and eq(M[100],R)
m=M[20];a=m@R;Z=0*R
assert eq(m@a,96*a) and int(a.trace())==2560
assert eq(M[-20]@a,Z) and eq(M[-20]@R,Z) and eq(M[-4]@R,Z)
assert eq(M[-4]@a,384*a-8*R@a)
assert sp.Matrix(m).eigenvals()=={0:7,16:4,80:4,96:1}
# Check thresholds and all character spectra by Bell vectors, flattened rowwise.
O=sum(np.kron(G[x],G[x]) for x in H)
bell=G.reshape(256,-1)
assert eq(O@bell.T,bell.T*np.array(ch))
assert eq(sum(c*M[c]for c in M),256*sum((-1)**(f0>>x&1)*G[x] for x in H))
# Sign-orbit response for one hidden-grade future under every eight-letter extension.
seen=set([H[0]]);todo=deque(seen)
while todo:
    x=todo.popleft()
    for a in E:
        y=f(a,x)
        if y not in seen:seen.add(y);todo.append(y)
assert seen==set(axes)
print(json.dumps(dict(peer=hex(f0),original=dict(Counter(d1.values())),local=dict(Counter(d2.values())),
   coefficients={c:np.array(v).tolist()for c,v in M.items()},spectrum=Counter(ch),
   tests=defects,vertices=len(seen),frames=len(d1)*len(characters)),sort_keys=True,separators=(',',':')))
