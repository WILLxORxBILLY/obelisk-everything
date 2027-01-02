"""Standalone exact reader for the sharp 80-frame threshold. Python standard library only."""
from fractions import Fraction as Q
from itertools import product,combinations,combinations_with_replacement
from math import gcd,prod
from pathlib import Path
from functools import cache
import csv,sys
if not __debug__: raise RuntimeError("Run without Python optimization")
I=range(5);J=range(80)
F=[x for x in product([0,1,-1],repeat=5) if sum(map(abs,x))==3]
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def mul(X,Y):
    cols=list(zip(*Y))
    return [[dot(x,y) for y in cols]for x in X]
assert len(F)==80 and mul(zip(*F),F)==[[48*int(i==j) for j in I]for i in I]
def dist(x,y):
    return sum(abs(a+b-c-d)+abs(a-b-c+d)for i,j in combinations(I,2)
               for a,b,c,d in [(x[i],x[j],y[i],y[j])])//2
D=[[dist(x,y)for y in F]for x in F]
assert all(sum(row)==972 and max(row)==18 and row.count(18)==1 and row[F.index(tuple(-z for z in F[i]))]==18 for i,row in enumerate(D))
assert mul(D,F)==[[-120*x for x in row]for row in F]
if Path("../../advance25/transport.csv").exists():
    assert D==[list(map(int,row[1:]))for row in list(csv.reader(open('../../advance25/transport.csv')))[1:]]
G=mul(F,list(zip(*F)));M=[[int(i==j)for i in J]for j in J]
W=[[x+2*y for x,y in zip(z,g)]for z,g in zip(D,G)]
a=[0,8,12,20]
for z in a:M=mul(M,[[D[i][j]+z*(i==j) for j in J]for i in J])
for i,j in product(J,J):
    assert 240*M[i][j]==3*prod(972+z for z in a)+5*G[i][j]*prod(z-120 for z in a)
print('All 6400 distances and spectral polynomial entries passed')
# Largest root bracket and rational formula for the supporting intercept
def P(x):return x**4-62*x**3+808*x**2-3168*x+2432
L=Q(458633304888224475460171718909828,10**31);U=L+Q(1,10**31)
assert 45<L<U<46 and P(L)<0<P(U)
def red(X):
    # integer polynomial modulo P, ascending coefficients
    z=list(X)+[0]*4
    for i in range(len(z)-1,3,-1):
        for a,h in enumerate([2432,-3168,808,-62]):z[i-4+a]-=h*z[i]
    return tuple(z[:4])
def times(x,y):
    a=[0]*7
    for i,j in product(range(4),repeat=2):a[i+j]+=x[i]*y[j]
    return red(a)
def iv(x):
    return (sum(v*(L if v>=0 else U)**k for k,v in enumerate(x)),sum(v*(U if v>=0 else L)**k for k,v in enumerate(x)))
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def smul(k,x):return tuple(k*u for u in x)
def action(X,y):
    return [tuple(dot(x,b) for b in zip(*y))for x in X]
Z0=(0,)*4;ONE=(1,0,0,0);ROOT=(0,1,0,0)
T=5080144
t=(16*3662610,16*63553,16*5910,-2553)
assert times(t,(2432,-560,28,0))==smul(T,(28224,-6160,268,1))
tl,tu=(a/T for a in iv(t)); assert L+972-80*tu>0
target=Q(134,15)
cl,cu=(tl-target)/U,(tu-target)/L
assert Q('0.05350600249250')<cl<cu<Q('0.05350600249251')
print('Sharp c* strictly in (0.05350600249250, 0.05350600249251)')
# The exact plateau witness Z has 28 rows of five degree <=3 polynomials divided by V.
A=[i for i in J if sum(F[i][:4])>0];assert len(A)==28
with open('plate.txt') as f:
    V=int(f.readline());assert V>0
    Z=[[Z0]*5 for _ in J]
    for i in A:
        Z[i]=list(zip(*[list(map(int,f.readline().split())) for _ in range(4)]))
        assert len(Z[i])==5
    assert not f.read()
C=[];B=[];mom=[]
for j in I:
    z=[v[j] for v in Z]
    totals=tuple(map(sum,zip(*z)))
    mom.append(totals)
    h=action(list(zip(*F)),z)
    for i in I:
        if i!=4 or j!=4:assert h[i]==smul(V*int(i==j),ONE)
        else:assert iv(h[i])[1]<V
    b=action(W,z)
    r=[sub(smul(T,sub(add(v,times(ROOT,w)),smul(2*F[i][j]*V,ONE))),times(totals,t)) for i,(v,w) in enumerate(zip(b,z))]
    assert all(r[i]==Z0 for i in A)
    B.append(r);C.append(h)
assert len(set(mom[:4]))==1 and iv(mom[0])[0]>0
B=list(zip(*B))
print('Exact plateau equalities and strict unused-axis sign passed')
# Store outward lower bounds on the coefficients of the dual remainder.
Bmin=[[iv(b)[0]for b in B[i]] for i in J if i not in A]
@cache
def plate(x):return min(dot(v,x) for v in Bmin)/sum(x)/T/V
Y={};HY={};ee=10**13
minside=Q(100)
for line in open('dual.txt'):
    v=tuple(map(int,line.split()));x=v[:5];y=v[5:]
    assert len(y)==80 and x not in Y and min(y)>=0 and sum(x)>0
    Y[x]=y
    m=[dot(z,y)for z in W];HY[x]=m
    minside=min(minside,min(Q(a,ee)+L*Q(u,ee)-tu*Q(sum(y),ee)-Q(2*dot(z,x),sum(x)) for a,u,z in zip(m,y,F)))
assert minside>0
print('Dual ray witnesses',len(Y),'all 80 components per ray exceed',int(minside*10**16),'/ 10^16')
@cache
def polar(x,y):
    return Q(2*dot(x,y),sum(x)*sum(y))-(dot(Y[x],HY[y])+U*dot(Y[x],Y[y])-tl*sum(Y[x])*sum(Y[y]))/ee**2
# Each split replaces either incident ray by the same positive combination.
R=[tuple(int(i<=j) for i in I) for j in I]
stack=[(R,0)];depth=0;normal=ex=0;lo=Q(100);pl=Q(100);use=set()
with open(sys.argv[1] if len(sys.argv)>1 else 'tree.txt') as f:
    while stack:
        R,d=stack.pop();depth=max(depth,d)
        assert d<=40
        tag,*data=f.readline().split()
        if tag=='N' and not data:
            normal+=1
            use.update(R)
            lo=min(lo,min(polar(x,y) for x,y in combinations_with_replacement(R,2)))
        elif tag=='P' and not data:
            ex+=1
            pl=min(pl,min(plate(x) for x in R))
        else:
            assert tag=='S'
            i,j=map(int,data);assert 0<=i<j<5
            x,y=R[i],R[j]
            z=[sum(y)*u+sum(x)*v for u,v in zip(x,y)]
            h=gcd(*z);assert h>0
            for k in [j,i]:
                T1=R.copy();T1[k]=tuple(u//h for u in z)
                stack.append((T1,d+1))
    assert not f.read()
assert use==set(Y) and lo>0 and pl>0
print('Cone leaves',normal,ex,'depth',depth,'minimum normalized polar >',int(lo*10**10),'/ 10^10, plateau off-support >',int(pl*10**10),'/ 10^10')
# Explicit plateau continuum and iid witnesses.
def weights(u):
    x=[1,1,1,u,0]
    z=[tuple(map(sum,zip(*(smul(r,v) for r,v in zip(x,row))))) for row in Z]
    assert all(iv(z[i])[0]>0 for i in A)
    b=tuple(map(sum,zip(*z)))
    c=tuple(map(sum,zip(*(times(v,v)for v in z))))
    m,n=iv(c);a,b=iv(b);assert min(m,a)>0
    return m/b**2,n/a**2
a,b=weights(Q(61,100));i,j=weights(1)
assert j<cl<cu<a
print('Plateau crosses c* between u=61/100 and u=1')
# Uniform and sparse maximum witnesses. Remove a K5 and decompose its complement.
X=[]
for f in F:
    pos=[i for i,u in enumerate(f)if u==1];neg=[i for i,u in enumerate(f)if u==-1]
    X.append(int(len(pos)==3)+3*int(len(neg)==2 and len(pos)==1 and (sum(neg)-2*pos[0])%5==0))
assert sum(X)==40 and X.count(1)==X.count(3)==10 and sum(u*u for u in X)==100
for row in D:assert dot(row,X)==486
for i,j in combinations(I,2):
    for a,b in product((1,-1),repeat=2):
        assert sum(u for f,u in zip(F,X) if f[i]==a and f[j]==b)==3
print('Exact signed pair marginals of 20-site maximum checked')
def dec(x,upper=False):
    h=10**12
    z=-int((-x*h)//1) if upper else int((x*h)//1)
    return f'{z//h}.{z%h:012d}'
lines=['family,parameter,c_lower,c_upper,D_lower,D_upper']
def row(name,u,c,b=None):
    if b is None:b=c
    k,l=(tl-U*b,tu-L*c) if name=='flat' else (Q(243,20),)*2 if name=='maximum' else (18*(1-c),)*2
    assert 0<=b-c<Q(1,10**18) and 0<=l-k<Q(1,10**18)
    lines.append(','.join([name,dec(u),dec(c),dec(b,True),dec(k),dec(l,True)]))
for i in range(101):
    u=Q(i,100)
    row('maximum',u,Q(1,80)+u*u/20)
    u=(1+u)/2
    row('opposite',u,u*u+(1-u)**2)
for i in range(61,101):
    u=Q(i,100)
    row('flat',u,*weights(u))
out='\n'.join(lines)+'\n'
if len(sys.argv)>2:Path(sys.argv[2]).write_text(out)
else:assert Path('frontier.csv').read_text()==out
print('Outward rational chart rows',len(lines)-1)
