"""Rational weighted-population atlas and exact interpolation identities."""
import json, hashlib, itertools, csv, sys
from fractions import Fraction as F
from pathlib import Path
from math import factorial as fac, isqrt, prod

assert __debug__
def rise(a,k): return prod(a+i for i in range(k))
def binom(a,k): return F(prod(a-i for i in range(k)),fac(k))
for a,u in itertools.product((F(1,2), F(3,2)),[F(1,16), F(1,3), F(1,2), F(4,5), F(1)]):
    d=[F(1)]
    b=u*a
    for n in range(1,33):
        s=a-b
        D=sum(binom(n-s-1,n-j)*binom(n+a-1,j)*(1-u)**j for j in range(n+1))
        d.append(D/u**n/rise(a,n)/rise(b+n-1,n))
        assert sum(d[j]/(fac(n-j)*rise(b+2*j,n-j)) for j in range(n+1))==1/(u**n*fac(n)*rise(a,n))
        assert (d[n]>0 if n>1 and u<1 else d[n]==0)
print('320 exact coefficient identities, including s=1 and the unchanged basis')
src=Path('../../frontier24/rank/grams.json').read_bytes()
G=json.loads(src)
# Work in Q[sqrt2] with pairs (rational,radical).
def mul(a,b):return (a[0]*b[0]+2*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def scale(c,a):return (c*a[0],c*a[1])
def sq(a):return mul(a,a)
def pair(s):return F(s), F(0)
z=[pair(1),(-1,1),(3,-2),(-7,5),pair('1/2'),(F(-1,2),F(1,2))]
d=[0,0,F(1,3),1,F(11,5),F(13,3)]
coef=[]
for j in range(6):
    c=pair(0)
    for i,h in itertools.product(range(6),repeat=2):
        c=add(c,scale(F(d[j]*G[j][i][h],10**7),mul(z[i],z[h])))
    coef.append(c)
R=10**16
def bounds(a):
    p=isqrt(a.numerator*R*R//a.denominator)
    return F(p,R),F(p+1,R)
def enclose(a):
    return sorted(a[0]+u*a[1] for u in bounds(F(2)))
even=add(coef[2],coef[4]);odd=add(coef[3],coef[5])
print('pinned Gram sha256',hashlib.sha256(src).hexdigest())
for name,q in zip(['even','odd'],[even,odd]): print(name,*q)
V=list(itertools.combinations(range(6),2))
sites=[(0,1),(1,2),(0,2),(3,4),(5,6),(7,8),(9,10),(11,13),(12,14)]
assert all(len(set(V[i])&set(V[j]))==1 for i,j in sites)
with open(sys.argv[1] if len(sys.argv)>1 else 'bias.csv','w') as f:
    W=csv.writer(f,lineterminator='\n')
    W.writerow(['d','bias','tail4','b2_lower','b2_upper','beta3','beta5','L_lower','L_upper','prior150_lower','prior150_upper','L_actual','excludes'])
    lo_count=hi_count=extra_count=0
    for k in range(1,91):
        dlt=F(k,1000); mass=1-dlt-F(1,10**4)
        v=[mass/3]*3+[dlt/2]*2+[F(1,10**5)]*10
        assert sum(v)==1 and sorted(v,reverse=True)==v
        # Check matching covariance for nine heptagons.
        h=[0]*15
        for i,j in sites:
            total=v[i] if i<3 else 2*v[i]
            h[i]+=total/2;h[j]+=total/2
        assert h==v
        tail=sum(a*a for a in v[3:])
        assert v[2]**2>tail>v[3]**2
        l,u=((mass+x)**2 for x in bounds(tail))
        Q=sum(t*t for t in v)
        disjoint=sum(v[i]*v[j] for i,j in itertools.product(range(15),repeat=2) if not set(V[i])&set(V[j]))
        for j in range(21):
            b=F(j,20)
            c,e=enclose(add(even,scale(b*b,odd)))
            a,t=enclose(add(even,odd))
            def L(cost,b2):
                return F(47,50)+4*(F(1,125)-cost*(1-b2))
            old_lo,old_hi=L(t,l),L(a,u)
            lo,hi=L(e,l),L(c,u)
            actual=F(7,50)+4*(1+b*b)*Q+F(236,50)*disjoint
            assert lo<hi<actual and old_hi<actual
            assert lo>F(47,50) or hi<F(47,50)
            assert old_lo>F(47,50) or old_hi<F(47,50)
            ex=int(lo>F(47,50));was=int(old_lo>F(47,50))
            assert ex>=was
            lo_count+=was;hi_count+=ex;extra_count+=ex-was
            if k==40 and j==0: assert ex and not was and old_hi<F(".918") and lo>F(".94780")
            if k==40 and j==10: assert lo>F(".94024")
            W.writerow([dlt,b,sum(v[4:]),l,u,b,b,lo,hi,old_lo,old_hi,actual,ex])
print('1890 laws. Prior radial exclusions',lo_count,'marked exclusions',hi_count,'additional',extra_count)
for kind in ['W','D']:
    nodes=(list(set(itertools.permutations((1,0,0,0,0)))|set(itertools.permutations((-1,0,0,0,0)))) if kind=='W'
           else [u for u in itertools.product((-1,1),repeat=5) if prod(u)==1])
    assert len(nodes)==(10 if kind=='W' else 16)
    for j in [1,3,5]:
        moments=[sum(prod(u[i] for i in a) for u in nodes) for a in itertools.combinations_with_replacement(range(5),j)]
        if kind=='D' and j==5:
            assert [x for x in moments if x]==[16]
        else: assert not any(moments)
print('W and D odd signatures, through degree 5')
rho=F(17,20)
g0=pair(0)
for i,k in itertools.product(range(6),repeat=2):
    g0=add(g0,scale(F(G[0][i][k],10**7),mul(z[i],z[k])))
w=[0,0,F(1,3),rho*rho,F(11,5),F(13,3)]
tr=[F(sum(g[i][i] for i in range(6)),10**7) for g in G]
assert enclose(g0)[0]>F('.0657')**2 and tr[0]<F('.41')**2
assert sum(c*t for c,t in zip(w,tr))<F('2.3')**2
assert enclose(add(even,add(scale(rho*rho,coef[3]),coef[5])))[1]<F('.701')**2
assert F('.1533')**2>1-F('.9765')
assert F('.008')+(F('.0657')-F('.00041'))**2-(F('.701')*F('.1533')+F('.0023'))**2>F('.0002')
print('marked RMS perturbation reserve > 1/5000')
