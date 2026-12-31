"""Independent integer controls for 33. No table probability, solver or float in the exchange check."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product,combinations,combinations_with_replacement
from math import comb
from pathlib import Path
import json,sys
if not __debug__:raise RuntimeError("enable assertions")

def plus(x,y):return tuple(a+b for a,b in zip(x,y,strict=True))
def neg(x):return tuple(-a for a in x)
def sub(x,y):return plus(x,neg(y))
def norm(x):return sum(t*t for t in x)
def unit(i,d):return tuple(int(i==j) for j in range(d))
def H(x,y):return plus(x,y),sub(x,y)
def pool(rows):return Counter(max(x,neg(x)) for x in rows if any(x))
def mix(X):return pool(H(*X[:2])+H(*X[2:]))
def trial(X,Y):
    assert mix(X)==mix(Y)
    assert gram(X)==gram(Y)
def gram(X):
    return tuple(sum(x[i]*x[j] for x in X) for i,j in combinations_with_replacement(range(len(X[0])),2))
def triple(x,y,z):
    L=[plus(plus(x,y),z),x,y,z]
    R=[plus(x,y),plus(x,z),plus(y,z),tuple(0 for _ in x)]
    trial(L,R)
    return L,R
def parity(X):
    a=Counter(tuple(k%2 for k in row) for row in X)
    return {x for x,n in a.items() if n%2 and sum(x)>2}
def ledger(x):
    """Formal expansion and certificate [x]=quadratic normal form + sum of actual exchanges."""
    d=len(x)
    v=[unit(i,d) if t>0 else neg(unit(i,d)) for i,t in enumerate(x) for _ in range(abs(t))]
    m=Counter()
    def spend(a,b,c):
        L,R=triple(a,b,c)
        m.update(pool(L));m.subtract(pool(R))
    for n in range(2,len(v)):
        a=v[0]
        for b in v[1:n]:
            spend(a,b,v[n]);a=plus(a,b)
    for a,b in combinations(v,2):
        if a==b or ((1 in a)!=(1 in b) and a!=neg(b)):
            if 1 in b:a,b=b,a
            # T(b,-b,a)= -B(b,a)-B(-b,a)
            L,R=triple(b,neg(b),a)
            m.update(pool(R));m.subtract(pool(L))
    rhs=Counter({unit(i,d):t*t for i,t in enumerate(x)})
    for i,j in combinations(range(d),2):
        a,b=unit(i,d),unit(j,d)
        rhs[plus(a,b)]+=x[i]*x[j];rhs[a]-=x[i]*x[j];rhs[b]-=x[i]*x[j]
    m.update(rhs)
    assert m==pool([x]),(x,m)

dat={}
for d in range(1,9):
    basis=[unit(i,d) for i in range(d)]
    defects=[x for x in product(range(2),repeat=d) if sum(x)>=3]
    for x in defects:
        # Isolate an individual parity obstruction by unit-coordinate normal form.
        letters=[a for a,t in zip(basis,x) if t]
        L=[x]+letters*(len(letters)-2)
        R=[plus(a,b) for a,b in combinations(letters,2)]
        assert gram(L)==gram(R) and parity(L)^parity(R)=={x}
    k=d+comb(d,2)
    assert k+len(defects)==2**d-1
    dat[str(d)]=[k,len(defects)]
for x,y,z in product(product((-1,0,1),repeat=3),repeat=3):
    triple(x,y,z)
    assert not parity(H(x,y)+ (x,x,y,y))
for x in product(range(-2,3),repeat=4):ledger(x)
print("19683 exact four-tag collisions and pair parity controls. 625 signed integer ledgers passed.")
print("Gram rank and independent leftover binary counts at dimensions 1..8",list(dat.values()))
E=[unit(i,3) for i in range(3)]
L,R=triple(*E)
assert parity(L)!=parity(R) and gram(L)==(2,1,1,2,1,2)
def rows(*x):return [(i,)for i in x]
trial(rows(3,1,0,0),rows(2,2,1,1))
trial(rows(2,0,0,0),rows(1,1,1,1))
assert gram(rows(3))==gram(rows(*([1]*9)))
print('Parity witness',L,R,'common output',list(mix(L).elements()))
print('No direct exchange mod 3. One common unit suffices: (3,1) ~ (2,2,1,1) ~ ten units.')

def cliff(x,y):
    # e_i wedge + contraction
    out=[0]*len(y)
    for i,v in enumerate(x):
        for k,w in enumerate(y):
            out[k^(1<<i)]+=v*w*(-1)**((k% (1<<i)).bit_count())
    return out
for F in product(range(-2,3),repeat=3):
    if not norm(F):continue
    for x in product(range(-2,3),repeat=3):
        y=[0]*8
        for i,t in enumerate(x):y[1<<i]=t
        z=cliff(F,y)
        assert norm(z)==norm(F)*norm(x) and z[0]==sum(a*b for a,b in zip(x,F))
        assert cliff(F,z)==[norm(F)*t for t in y]
        l=z[0];s=norm(F)
        for b in (Q(0),Q(2,5),Q(1)):
            q=lambda w: b*norm(w)+(1-b)*Q(sum(a*c for a,c in zip(F,w))**2,s)
            assert s*s*q(x)-s*l*l==q([s*a-l*c for a,c in zip(x,F)])
            assert sum(q(a) for a in E)==1+2*b
print('15500 integral readouts, double application and 46500 residuals with three budgets passed.')
def p(X,k):
    a,b=map(lambda z:sum(abs(i)**k for i in z), zip(*X))
    return Q(a,a+b)
contr=[]
for k in (1,2,3,4):
    a,b=p(((1,1),(1,0)),k),p(H((1,1),(1,0)),k)
    assert (a==b)==(k==2)
    contr.append([k,str(a),str(b)])
for x,y in product(product(range(-3,4),repeat=2),repeat=2):
    if any(x+y):assert p((x,y),2)==p(H(x,y),2)
print("Hidden mixer power controls",contr)

rig=json.loads(Path('../capture/rig.json').read_text())
pack=[]
for n,rec in enumerate(rig["series"]):
    counts=Counter(zip(rig["sign"],rec["bits"]))
    assert counts==Counter({(i,j):n if i!=j else 256-n for i,j in product(range(2),repeat=2)})
    q=1-Q(n,128)
    leak=(1-q*q)/2
    assert leak==Q(n*(256-n),32768)
    pack.append([n,str(q),str(leak),str(8*leak/147)])
assert pack[18]==[18,'55/64','1071/8192','51/7168']
data={'dimensions':dat,'collision':[L,R],'powers':contr,'packet_fields':['errors_per_orientation','correlation','loss_active','area_over_pi'],'packet':pack}
src=Path('exchange.json')
if '--build' in sys.argv:src.write_text(json.dumps(data,indent=1)+'\n')
assert json.loads(json.dumps(data))==json.loads(src.read_text())
print("Independent conditional matrices all 129 sites",pack[18])

# Sharp receipt, fixed reference. Rational returned components with basis
# loss and sign reversals. Distinct answer sectors are orthogonal.
for ns in ((1,1,1,1),(238,18,18,238),(2,1,1,0)):
    w=[Q(v,sum(ns)) for v in ns]
    for Y in product((0,1),repeat=4):
        a=[sum(v for v,i in zip(w,Y)if i==j)for j in (0,1)]
        low=1-sum(v*v for v in a)
        assert low==(1-(a[0]-a[1])**2)/2
        for e in ((1,1,1,1),(1,-1,1,-1),(Q(3,5),Q(4,5),0,-1)):
            loss=1-sum(sum(v*t for v,i,t in zip(w,Y,e)if i==j)**2 for j in (0,1))
            basis=sum(a[y]*v*(1-t*t) for v,y,t in zip(w,Y,e))
            extra=sum(w[h]*w[k]*(e[h]-e[k])**2 for h,k in combinations(range(4),2) if Y[h]==Y[k])
            assert loss==low+basis+extra>=low
            if e==(1,1,1,1):assert loss==low
assert Q(8,294)*Q(1,2)==Q(2,147)
assert Q(8,294)*Q(1071,8192)==Q(51,14336)
print('144 sharp receipt decompositions and both counted operator minima passed.')
