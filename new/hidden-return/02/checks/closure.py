"""Finite countermodels and spectral controls on exact supplied laws."""
from process import kernel,init,step,R,states,tv
from fractions import Fraction as Q
from itertools import product
from collections import Counter
from gates import bit,move
def words(persistent):
    return [(k,k^a,k^a^(a if persistent else b)) for k,a,b in product(range(2),repeat=3)]
for i in (0,1):
    assert Counter(r[i:i+2] for r in words(True))==Counter(r[i:i+2] for r in words(False))
assert [sum(x==z for x,_,z in words(mode)) for mode in [True,False]]==[8,4]

def signal(a,j):
    return sum(v for x,v in enumerate(a) if bit(j,x>>1) and x&1)
for rho in R:
    K=kernel(rho)
    assert step(init(Q(0)),K)==init(Q(0))
    assert any(K[i][j] and not K[j][i] for i in states for j in states)
    for x in range(3):
        d=[Q((1 if i//2==x else -1 if i//2==3 else 0)*(1-2*(i%2))) for i in states]
        a=d
        for _ in range(3): a=step(a,K)
        assert a==[v*rho**3 for v in d]
    for c in [Q(-1),Q(-1,2),Q(0),Q(1,2),Q(1)]:
        a=init(c)
        def read(r):return (signal(r,0),signal(r,1))
        assert read(a)==(Q(1,4),Q(1,4))
        assert signal(step(a,K),1)==(1+c*rho)/4
        assert signal(step(a,kernel(rho,True)),1)==Q(1,4)
        for i in range(3):a=step(a,K)
        assert read(a)==(Q(1,4),Q(1,4))
        assert signal(step(a,K),1)==(1+c*rho**4)/4
    # Blind success flags, arrivals and pulse effects have separate semantics.
    for k,u in product(range(2),repeat=2):
        out=Counter()
        for m,b in product(range(2),repeat=2):
            x=k^u
            D=m&(x^b)
            y=x^D
            out[y]+=(1-rho if m else rho)/2
            assert (y^D^u)==k and (not m or y==b)
        assert out[k^u]==(1+rho)/2
print('adjacent-pair collision, cubic propagation, lagged response and pathwise undo passed')

from itertools import combinations
from gates import write
def max_triple(n):
    best=Q(0)
    # Extremal columns in each of the three pair-coordinate rows.
    for edges in product(combinations(range(n),2),repeat=3):
        H=Q(0)
        for k in range(n):
            x,y,z=[Q(int(i==k)-int(j==k),2) for i,j in edges]
            a=[-x-y-z,-x+y+z,x-y+z,x+y-z]
            H+=sum(map(abs,a))/4
        if H>best:best,example=H,edges
    return {'stops':n,'three':best,'edges':str(example),
            'four_to_six':Q(3,2) if n==2 else Q(7,4) if n==3 else 2,
            'seven':min(2,Q(n,2))}
triple=[max_triple(n) for n in range(2,7)]
assert [r['three'] for r in triple]==[Q(3,2),Q(7,4),Q(9,4),Q(5,2),3]
write('static',triple)
print('three-setting optima for 2, 3, 4, 5, 6+ stops:',*[r['three'] for r in triple])
