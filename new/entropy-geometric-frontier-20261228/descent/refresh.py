"""Exact checks for the signed orbit and labelled history comparison."""
from fractions import Fraction as Q
from math import comb, prod
from itertools import product
from pathlib import Path
import os, sys, json
os.chdir(Path(__file__).resolve().parent)
if not __debug__: raise RuntimeError("Enable assertions")

def det(rows):
    a=[list(map(Q,r)) for r in rows]
    v=Q(1)
    for i in range(len(a)):
        k=next((j for j in range(i,len(a)) if a[j][i]),None)
        if k is None:return 0
        if k!=i:a[i],a[k],v=a[k],a[i],-v
        v*=a[i][i]
        for j in range(i+1,len(a)):
            m=a[j][i]/a[i][i]
            a[j]=[y-m*x for x,y in zip(a[i],a[j],strict=True)]
    return v

def orbit(mixed):
    d,U=Q(6,7),Q(4,147)
    p=Q(1+d,2)-sum(a for a,b in mixed)
    n=Q(1-d,2)-sum(b for a,b in mixed)
    masses={1:p,-1:n}
    for a,b in mixed:masses[(a-b)/(a+b)]=a+b
    assert min(masses.values())>0 and sum(masses.values())==1
    E=lambda f:sum(w*f(m) for m,w in masses.items())
    assert E(lambda m:m)==d and E(lambda m:1-m*m)==U
    assert E(lambda m:m*(1-m*m))==(d*U if len(masses)>3 or 0 not in masses else 0)
    R=2+2*len(mixed)
    def cheb(x,k):
        a,b=1,x
        for _ in range(k):a,b=b,2*x*b-a
        return a
    c=[E(lambda m:cheb(m,i)) for i in range(R+1)]
    gram=[[c[abs(i-j)] for j in range(R+1)] for i in range(R+1)]
    assert det([row[:R] for row in gram[:R]])>0 and det(gram)==0
    peak=max(map(abs,c[1:]))
    assert (peak==1)==(0 in masses)
    W=E(lambda m:m*m*(1-m*m))
    assert 8*W==1-c[4] and c[2]==1-2*U
    assert peak==(1 if W==0 else Q(139,147))
    return dict(W=W,a=W/U,b=1-W/(1-U),R=R,mass={str(x):y for x,y in masses.items()},cosines=c,peak=peak)
obs={'original':orbit([(Q(2,147),Q(2,147))])}
for r in json.load(open('native.json'))['repairs']:
    H=r['H']
    obs['H'+str(H)]=orbit([(Q(a,150528*H),Q(b,150528*H)) for a,b in r['masses'].values()])
for k,v in obs.items():print(k,'rank',v['R'],'peak',v['peak'])

assert obs["H1"]["a"]==Q(6,7)**2+Q(3,4165)
assert obs["H13"]["a"]==Q(6,7)**2
for j in range(1001):
    U=Q(4,147)
    a=(1-U)*j/1000
    b=1-a*U/(1-U)
    for law in [[(a,U/(1-a)),(1,1-U/(1-a))],[(b,(1-U)/b),(0,1-(1-U)/b)]]:
        assert all(w>=0 for v,w in law) and sum(w for v,w in law)==1
        assert sum((1-v)*w for v,w in law)==U
        assert sum(v*(1-v)*w for v,w in law)==a*U
        assert sum((2*(2*v-1)**2-1)*w for v,w in law)==1-8*a*U
print('2002 sharp fourth-turn endpoint laws at counted defect')
x,y,z=Q(3,8),Q(-1,8),Q(5,8)
def panel(j,a,b):
    s={x**i*y**k*z**(l+2*r) for i in range(j+1) for k in range(j+1-i)
       for l in range(a+1) for r in range(b+1)}
    assert len(s)==comb(j+2,2)*(a+2*b+1 if a else b+1)
    assert all(-8*t in s for t in s if t<0)
    return s
budgets=[]
for h in range(13):
    S=[panel(j,h-j-2*b,b) for j in range(h+1) for b in range((h-j)//2+1)]
    u=set.union(*S)
    assert len(u)==comb(h+3,3)
    peak=max(map(len,S))
    assert peak==max(comb(j+2,2)*(h-j+1) for j in range(h+1))
    budgets.append(dict(histories=h,union=len(u),fixed=peak))
    if h==2:two=sorted(u)
assert len(two)==10 and len(panel(2,1,0))==12 and len(panel(1,0,1))==6
print('Schedules',budgets[:5])
def F(t):
    return sum(s**t/prod(s-v for v in two if s!=v) for s in two)
assert all(F(t)==0 for t in range(9)) and F(9)==1 and all(F(t)>0 for t in range(10,40))
w=[Q(1)]
for s in two:w=[a-s*b for a,b in zip([0]+w,w+[0])]
assert len(w)==11 and w[-1]==1
p=[Q(1,10000)]*10+[Q(0)]
base=[0,2,3]
A=[[s**i for i in base] for s in (Q(1),x,y)]
v=[k-sum(a*s**i for i,a in enumerate(p)) for s,k in zip((Q(1),x,y),(1,Q(3,28),Q(1,28)))]
for j,i in enumerate(base):
    p[i]+=det([[v[k] if l==j else a for l,a in enumerate(row)] for k,row in enumerate(A)])/det(A)
q=[a+b/10**6 for a,b in zip(p,w,strict=True)]
assert min(p[:10])>0 and min(q)>0 and sum(p)==sum(q)==1
gf=lambda r,t:sum(a*t**i for i,a in enumerate(r))
assert all(gf(p,s)==gf(q,s) for s in two) and gf(p,x)==Q(3,28) and gf(p,y)==Q(1,28)
assert gf(p,z**3)!=gf(q,z**3)
print('Exact selectors agree on all two-history nodes, differ at z^3 by',abs(gf(p,z**3)-gf(q,z**3)))
D=json.load(open('atlas/levels.json'))['design']
C=json.load(open('peers.json'))['cycles']
def factor(rows):
    n=len(rows[0])
    return sum(abs(sum(Q(p)*prod(r[i] for i in u) for p,r in zip(D['polarity'],rows,strict=True)))
               for u in product(range(n),repeat=3))/(2*n**3)
L=[[sum(x*(-1)**((i&s).bit_count()) for x,s in zip(row,D['masks'],strict=True))
    for i in range(8)] for row in D['z']]
tables=factor([[2*x-1 for x in row] for row in C])
assert tables==Q(6,25)
packet=factor(L)
print('Whole-table TV',tables,'three active words TV divided by c^3',packet)
data=json.dumps(dict(packet=packet,tables=tables,orbit=obs,budgets=budgets,two=two,selectors=[p,q]),indent=2,default=str)+'\n'
target=Path('refresh.json')
if '--build' in sys.argv:target.write_text(data)
assert target.read_text()==data
print('PASS')
