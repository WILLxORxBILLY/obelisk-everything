"""Exact source audit. Run python3 -B audit.py, optionally with --git.
No source in the test is consulted for its expected matrix outputs."""
import sys,hashlib,subprocess
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from fractions import Fraction as Q
from math import comb
from functools import reduce
from operator import mul
if not __debug__:raise SystemExit('Enable Python assertions')
base=Path(__file__).resolve().parent
if '--git'in sys.argv:
    for row in (base/'pins.tsv').read_text().splitlines():
        key,h,r,f=row.split('\t')
        assert hashlib.sha256(subprocess.check_output(['git','show',r+':'+f],cwd=base)).hexdigest()==h,key

# A Bell chart with interleaved (x0,z0,x1,z1). Exponents use the sign-only real X^x Z^z.
def components(q):
    return ((q&1)|((q>>1)&2), ((q>>1)&1)|((q>>2)&2))
def amp(psi,q,same):
    x,z=components(q)
    a=b=0
    for i,(u,v) in enumerate(psi):
        s,t=psi[i^x]
        if not same:t=-t
        sign=(-1)**((i&z).bit_count())
        a+=sign*(u*s-v*t)
        b+=sign*(u*t+v*s)
    return Q(a*a+b*b,len(psi)*sum(u*u+v*v for u,v in psi)**2)
def bell():
    m=[15,14,4,8]
    psi=[(1,0),(2,0),(2,0),(0,3)]
    quad=lambda q:sum((q>>i&1)*((k&q).bit_count())for i,k in enumerate(m))%2
    for same in [True,False]:
        p=[amp(psi,q,same)for q in range(16)]
        assert sum(p)==1
        supp=[i for i,x in enumerate(p) if x]
        print('identical' if same else 'conjugate','support',supp,'II',p[0],'M values',sorted(set(map(quad,supp))))
        if same:
            assert all(quad(i)==1 for i in supp)
            for i in supp:
                x,z=components(i)
                assert (x&z).bit_count()%2==0
        else:
            assert p[0]==Q(1,4) and max(p[1:])==Q(1,9)
            assert 2*sum(p[i]for i in [0,3,13,14])==1
    ii=[(1,0),(0,1)]
    assert [amp(ii,q,True) for q in range(4)]==[0,Q(1,2),Q(1,2),0]
    assert [amp(ii,q,False)for q in range(4)]==[Q(1,2),0,0,Q(1,2)]
bell()

def dot(u,v):return sum(x*y for x,y in zip(u,v))
def add(u,v):return tuple(x+y for x,y in zip(u,v))
def rank(rows):
    # Exact elimination over Q.
    pivots={}
    for row in rows:
        a=list(map(Q,row))
        for i in range(len(a)):
            if not a[i]: continue
            if i not in pivots:
                pivots[i]=[v/a[i]for v in a]
                break
            a=[x-a[i]*z for x,z in zip(a,pivots[i])]
    return len(pivots)

def cell():
    signs=(-1,1)
    axes=[tuple(s*int(i==j)for i in range(4))for s in signs for j in range(4)]
    cell=axes+[tuple(Q(s,2)for s in r)for r in product(signs,repeat=4)]
    assert rank([(1,*v)for v in cell])==5
    # Generate all two-state mixture constraints.
    sums={};eqs=[]
    for i,j in combinations_with_replacement(range(24),2):
        s=add(cell[i],cell[j])
        if s in sums:
            u,v=sums[s];r=[0]*24
            for k,dx in [(i,1),(j,1),(u,-1),(v,-1)]:r[k]+=dx
            eqs.append(r)
        else:sums[s]=(i,j)
    assert rank(eqs)==19
    polar=[v for v in product((-1,0,1),repeat=4)if dot(v,v)==2]
    assert all(sum(abs(dot(w,v))for v in cell)==12 for w in polar)
    W=[v for v in polar if bool(v[0])==bool(v[1])]
    assert len(W)==8
    obs=lambda v,w:(1+dot(v,w))*Q(1,2)
    assert {obs(n,w)for w in W for n in cell}=={0,Q(1,2),1}
    for v in cell:
        a,b=next((a,b) for a,b in combinations(W,2)if add(a,b)==add(v,v))
        probs=[(1+dot(v,w))*Q(1,8)for w in W]
        assert min(probs)>=0 and sum(probs)==1
        for n in cell:
            assert (obs(n,a)+obs(n,b))/2==obs(n,v)
            assert sum(p*obs(n,w)for p,w in zip(probs,W))==obs(n,v)*Q(1,2)+Q(1,4)
    # The four positive coordinate responses fix a candidate deterministic vector.
    assert not any(all(abs(dot(v,w))==1 for v in cell)for w in product(signs,repeat=4))
    print('24-cell mixtures rank 19, affine model 8 states, polar support mean 1/2, no deterministic assignment.')

def hidden():
    # Anticommuting XX,YX,ZX,IY in first-slot-low order. All signed words distinct modulo phase.
    gamma=[1+4,3+4,2+4,12]
    def mul(a,b): return a^b
    def B(a,b):
        x,z=components(a);y,t=components(b)
        return ((x&t).bit_count()+(y&z).bit_count())%2
    W=[reduce(mul,[v for i,v in enumerate(gamma)if j>>i&1],0)for j in range(16)]
    assert len(set(W))==16 and all(B(a,b)for a,b in combinations(gamma,2))
    signs=[[(-1)**B(a,v)for v in W]for a in range(16)]
    assert len(set(tuple(row[1<<i]for i in range(4))for row in signs))==16
    K=[[sum((-1)**k*comb(r,k)*comb(4-r,j-k) for k in range(j+1))for j in range(5)]for r in range(5)]
    assert K==[[1,4,6,4,1],[1,2,0,-2,-1],[1,0,-2,0,1],[1,-2,0,2,-1],[1,-4,6,-4,1]]
    rays=[(0,0,0,0,1),(1,0,0,0,4),(7,1,-1,1,17),(5,1,-1,-1,11),(2,1,0,-1,3),(1,1,1,1,1)]
    lower=[(0,0,1),(4,-1,11),(3,-1,4),(8,-3,7),(2,-1,1)]
    for idx,(p,a,b,c,d)in enumerate(rays):
        co=[Q(i,d)for i in (d,p,a,b,c)]
        weights=[dot(row,[co[i.bit_count()]for i in range(16)])/16 for row in signs]
        assert min(weights)>=0 and sum(weights)==1
        assert all(dot(weights,col)==co[i.bit_count()]for i,col in enumerate(zip(*signs)))
        hh=max(map(abs,co[2:]))
        assert hh==max((k*co[1]+l)/m for k,l,m in lower)
        for k,l,m in lower[max(0,idx-1):min(len(lower),idx+1)]:
            assert hh==(k*co[1]+l)/m
        print('retention',co[1], 'hidden leakage',hh,'degree 2,3,4',*[str(c)for c in co[2:]])
    # More directly, each combination cancels down to the advertised absolute-value bound.
    for coeff,(k,l,m)in zip([(0,0,0,0,1),(0,0,0,1,1),(0,0,0,2,1),(0,0,1,2,1)],lower[1:]):
        a,b,*c=[dot(coeff,row)for row in zip(*K)]
        assert a*k==-b*-l and sum(map(abs,c))*k==-b*m
    print('Exact CP extension envelope and four supporting inequalities checked.')
cell()
hidden()
