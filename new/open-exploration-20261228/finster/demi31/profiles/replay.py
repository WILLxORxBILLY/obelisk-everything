"""Independent reconstruction from the published weighted subsets.

No import of check, native, SciPy, or vertex-permutation orbits.
"""
from fractions import Fraction as R
from itertools import combinations
from pathlib import Path
import json

assert __debug__
p=json.loads(Path('stencil.json').read_text())
codes={sum(1<<r for r,b in enumerate(s) if b<0):s
        for i in range(16)
        for s in [tuple(1-2*((i>>r)&1) for r in range(4))+(1-2*(i.bit_count()%2),)]}
v=list(codes)
blocks=[(frozenset(b),R(c)) for b,c in p['blocks']]
assert len(set(b for b,c in blocks))==len(blocks)
assert all(len(b)<=7 and b<=set(v) and c>0 for b,c in blocks)
for i in v: assert sum(c for b,c in blocks if i in b)==1
E={(i,j):(R(a),R(t),R(m)) for i,j,a,t,m in p['edges']}
dot=lambda x,y:sum(R(i*j,2) for i,j in zip(x,y))
assert set(E)=={(i,j) for i in v for j in v if i<j and dot(codes[i],codes[j])==R(1,2)}
x={int(i):list(map(R,h)) for i,h in p['velocity_coefficients'].items()}
vel={i:tuple(-r*s for r,s in zip(x[i],codes[i])) for i in v}
target=R(67,150)
for (i,j),(a,t,m) in E.items():
    assert 0<t<=a<=1 and a==sum(c for b,c in blocks if {i,j}<=b)
    assert m>=0 and m*(a-t)==0
    assert m==sum(dot(codes[u],vel[w])-dot(codes[u],vel[u]) for u,w in [(i,j),(j,i)])
for i in v:
    for r in range(5):
        assert sum((t-target)*(codes[j][r]+codes[k][r]-2*codes[i][r])
                   for (j,k),(_,t,_) in E.items() if i in (j,k))==0
minimum=R(p['threshold'])
assert minimum==R(4541,27275)==E[0,3][0]
assert sum(m for a,t,m in E.values())==4788
fees={i:[256,172,59,R(59,2)][(i//4).bit_count()] for i in v}
assert sum(fees.values())==1957
# Independent integer subset recurrence. Adding i contributes the row with previous endpoints.
cost=[0]*65536
def m(i,j):return E.get(tuple(sorted((i,j))),(0,0,0))[2] -1091*({i,j}=={0,3})
for b in range(1,65536):
    if b.bit_count()>7: continue
    q=(b & -b).bit_length()-1
    old=b^(1<<q)
    cost[b]=cost[old]-fees[v[q]]+sum(m(v[q],i) for k,i in enumerate(v) if old>>k&1)
    assert cost[b]<=0
print('Independent recurrence and all 80 weighted equilibrium equations passed.')
def direct(h):
    # Vectors use sqrt(2) units. These are exact Clifford-star iid prices.
    weights={i:R(1,16)+h*[5,-2,R(1,4),R(1,4)][(i//4).bit_count()] for i in v}
    assert min(weights.values())>0 and sum(weights.values())==1
    y={i:[u+h*z for u,z in zip(codes[i],vel[i])] for i in v}
    g={i:dot(y[i],y[i])-1 for i in v}
    assert min(g.values())>0
    full=partial=0
    for i in v:
        for j in v:
            floor=g[i]*g[j]
            F=max(0,(1+dot(y[i],y[j]))**2-floor)
            covered=sum(c for b,c in blocks if i in b and j in b)
            mass=weights[i]*weights[j]
            full+=mass*(R(7,50)*floor+F)
            partial+=mass*(R(7,50)*floor+covered*F)
    return full-R(47,50),partial-R(47,50)
assert direct(0)==(0,0)
for k in [6,9,12,24]:
    h=R(1,10**k)
    full,partial=direct(h)
    assert 60*h<full<100*h and -1000*h*h<partial<-900*h*h
    print(f'h=10^-{k}: full gap/h in (60,100), retained trial gap/h^2 in (-1000,-900)')
# Opposite control. A single frozen coordinate cover has the same mean load as
# the fully symmetric 7-block orbit, but inward motion in that coordinate is invisible.
for k in [5,10]:
    a=R(5,2)-R(1,10**k)
    assert R(7,50)*(a-1)**2+a/4<R(47,50)
print('Frozen-coordinate mean-load false positive checked.')
