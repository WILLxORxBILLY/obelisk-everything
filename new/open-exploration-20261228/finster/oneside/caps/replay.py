"""An independent reader in Q[e]/(e^3), no symbolic dependencies."""
import csv
from fractions import Fraction as F
from math import isqrt
from itertools import product
if not __debug__:raise SystemExit(2)
class J(tuple):
    def __new__(cls,b=0,c=0,d=0):
        if isinstance(b,J):return b
        return tuple.__new__(cls,(F(b),F(c),F(d)))
    def __add__(s,t):return J(*(x+y for x,y in zip(s,J(t))))
    __radd__=__add__
    def __neg__(s):return J(*(-x for x in s))
    def __sub__(s,t):return s+-J(t)
    def __rsub__(s,t):return -s+t
    def __mul__(s,t):
        a,b,c=J(t)
        return J(a*s[0],a*s[1]+b*s[0],a*s[2]+b*s[1]+c*s[0])
    __rmul__=__mul__
    def __truediv__(s,t):
        a,b,c=J(t)
        return s*J(1/a,-b/a**2,b*b/a**3-c/a**2)
    def sqrt(s):
        a,b,c=s
        d=F(isqrt(a.numerator),isqrt(a.denominator))
        assert d*d==a
        f=b/(2*d)
        return J(d,f,(c-f*f)/(2*d))
def harmonics(m):
    p=[J(1),m]
    for n in range(1,10):p.append(((2*n+3)*m*p[-1]-n*p[-2])/(n+3))
    return p
def basis(m):
    p=harmonics(m)
    return [p[1],p[2]*4/5,p[3]*4/7,p[7]]
from math import comb
def bound(x):
    return sum(comb(5,k)*x**(10-2*k)*(1-x*x)**k*F(comb(2*k,k),4**k*(k+1)) for k in range(6))
z=10*bound(F(1,5))+5*bound(F(3,5))
assert z==F(1744763,1953125)<1
p,q=harmonics(J(F(1,5))),harmonics(J(F(-3,5)))
for n in range(10):
    v=1+10*p[n][0]+5*q[n][0]
    assert (v==0 if n in (1,2,3,7) else v>0)
print('Degree tail',z,'and all low degree sums verified')
e=J(0,1)
U=F(2,5)
data=[tuple(map(F,r[1:]))for r in list(csv.reader(open('contacts.csv')))[1:]]
assert data==[(1,1,F(-71,50),0),(10,F(-1,50),F(-4,5),F(1,2)),(5,F(-4,25),F(7,10),F(43,100))]
def calc(index,A,B,r,t,v,far=None):
    x=e*A
    y=e*B
    T=(1-5*x/4).sqrt()
    Y=(1-5*y/4).sqrt()
    q=(1+5*x/6).sqrt()*(1+5*y/6).sqrt()*3/5
    l=q-U*T*Y
    d=[J(1),l,F(-3,5)+F(43,100)*(x+y)][index] if far is None else far
    p=d-l if index==0 else J(0)
    g=(d+q+U*T*Y)*p
    def L(X,Y,m):
        b=X*(F(5,3)+e*(t*m+v))
        w=U*b*Y-d
        return w*w/(1+U*b*b)+U*Y*Y-1
    cap=(L(T,Y,A)*L(Y,T,B)).sqrt() if index==2 else J(0)
    G=F(1,10)-F(23,100)*(x+y)+x*y/5
    return g-G,(1+r*x)*(1+r*y)*(cap-p)/5,basis(d)
def contact(h):
    k=F(25,9)-F(1144,75)*h
    c=[F(1187,1050)-F(150124,21875)*h,F(317,144)-F(190333,15000)*h,F(281,144)-F(36047,3000)*h,h]
    def checkrow(i,far=None):
        g,a,p=calc(i,int(far is None),int(far is None),0,0,0,far)
        return k*g+a-sum(x*y for x,y in zip(c,p))
    rows=[checkrow(i)for i in range(3)]
    assert all(x[0]==0 for x in rows)
    assert sum(z[0]*x[1] for z,x in zip(data,rows))==0
    assert checkrow(2,F(-3,5)+e)[1]==0
    return k,c
for h in [0,1]:contact(h)
print('Contact equations passed at both affine basis values')
def weighted(r,t,v):
    G=cap=angle=J()
    T=[[J() for i in range(3)]for j in range(4)]
    for i,(mass,rho,mu,_) in enumerate(data):
        for A,B in product((-1,1),repeat=2):
            wt=mass*(1+rho*A*B+mu*e*(A+B))/4
            g,a,p=calc(i,A,B,r,t,v)
            G+=wt*g
            cap+=wt*a
            angle+=wt*A*g
            for j,b in enumerate(p):
                for k,y in enumerate([1,A,A*B]):T[j][k]+=wt*b*y
    assert G[:2]==cap[:2]==angle[:2]==(0,0)
    out=[]
    for a,b,c in T:
        assert a[:2]==(0,0) and b[0]==0 and c[0]>0
        out.append((a[2]-b[1]*b[1]/c[0])/2)
    return G[2]/2,cap[2]/2,out
for r,t,v in product((0,1,2),repeat=3):
    G,P,M=weighted(F(r),F(t),F(v))
    for h in [0,1]:
        k,c=contact(h)
        assert k*G+P-sum(x*y for x,y in zip(M,c))==-F(64390169139383,55094490000000)-F(109130408545301,14622906250000)*h-F(58,625)*(r+F(491,290))**2-F(81,2375)*((t-F(1327,600))**2+v*v)
print('PASS 54 interpolation tests by all twelve signed contacts')
