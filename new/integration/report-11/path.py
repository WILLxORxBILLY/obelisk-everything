"""Exact certificate of the four-center breakpoint. Integer input and rational sign tests only."""
import json,sys
from pathlib import Path
from math import comb
from fractions import Fraction as Q
from flint import fmpq_poly as Poly, fmpq
import sympy as s

def write(name,data):
    file=Path('certificates')/name
    txt=json.dumps(data,indent=1)+'\n'
    if '--write' in sys.argv:file.write_text(txt)
    assert txt==file.read_text()
def read(key):
    return Poly([fmpq(i) for i in json.loads(Path('certificates/coords.json').read_text())[key]])
G,X,K=map(read,['G','x','k'])
B=Poly([0,1])
b,x,k=s.symbols('b x k')
g=s.Poly.from_list([int(t) for t in reversed(G.coeffs())],gens=b)
lo,hi=fmpq(80089909,10**8),fmpq(80089910,10**8)
assert g.count_roots(s.Rational(str(lo)),s.Rational(str(hi)))==1
for _ in range(280):
    mid=(lo+hi)/2
    if G(mid)*G(lo)>0:lo=mid
    else:hi=mid
assert G(lo)*G(hi)<0
def bounds(a):
    # All powers monotone on our isolated positive interval.
    a=a%G
    return (sum(min(c*lo**i,c*hi**i) for i,c in enumerate(a.coeffs())),
            sum(max(c*lo**i,c*hi**i) for i,c in enumerate(a.coeffs())))
def pos(a):
    if isinstance(a,(int,fmpq)):return a>0
    return bounds(a)[0]>0
def inv(a):
    v,u,_=a.xgcd(G)
    assert v==Poly([1])
    return u%G
def box(a,digits=24):
    ll,hh=bounds(a)
    z=int((ll*10**digits).floor())
    assert z< hh*10**digits<z+1 and ll>0
    return [str(z),str(z+1),digits]
def ev(f):
    return sum(fmpq(str(c))*X**i*K**j*B**l for (i,j,l),c in s.Poly(f,x,k,b).terms())%G
def coeff(f):
    return [ev(t) for t in s.Poly(f,x).all_coeffs()[::-1]]
def bern(name,coefs,parts=1):
    m=len(coefs)-1
    mm=None
    for j in range(parts):
        step=fmpq(276,1000*parts);left=j*step
        # substitute x=left+step*u, then convert powers of u to the Bernstein basis
        v=[sum(coefs[h]*(comb(h,i)*left**(h-i)*step**i) for h in range(i,m+1)) for i in range(m+1)]
        z=[sum(v[h]*fmpq(comb(i,h),comb(m,h)) for h in range(i+1))%G for i in range(m+1)]
        lower=min(bounds(t)[0] for t in z)
        assert lower>0,(name,j,lower)
        mm=lower if mm is None else min(mm,lower)
    val=int((mm*10**12).floor())
    assert val>0
    return [name,m,parts,val]
def verify():
    factors={}
    for prime,want in [(47,[20]),(67,[1,19]),(19,[1,1,2,5,11])]:
        f=s.Poly(g.as_expr(),b,modulus=prime)
        assert f.degree()==20 and f.gcd(f.diff()).degree()==0
        factors[prime]=sorted(a.degree() for a,_ in f.factor_list()[1])
        assert factors[prime]==want
    print('Galois cycle types',factors)
    p=b*b;q=1-p;t=2*p-1;u=1-b
    W=q-t-x*x; A=b-q-u*x; C=b-q
    H=A-2*W*(x+u)*k+C*W*k**2
    F=s.expand(H**2-4*W*k**2*(q-W)*(t+W*(1+u*k/2)**2))
    # independent discriminant reconstruction in Z[b,x]
    disc=s.discriminant(F,k)
    rest=256*t*A**2*(t+x*x)**2*W**6
    D,rem=s.div(disc,s.expand(rest),b,x)
    assert rem==0 and s.degree(D,x)==10
    assert ev(D)==ev(D.diff(x))==0
    assert ev(F)==ev(F.diff(k))==ev(F.diff(x))==0
    # Divide out the squared contact in Q[b]/G.
    a=coeff(D)
    for _ in range(2):
        c=a[-1];out=[c]
        for v in a[-2:0:-1]:
            c=(v+c*X)%G
            out.append(c)
        assert (a[0]+c*X)%G==0
        a=out[::-1]
    A4=s.cancel(F.coeff(k,4)/W**2)
    A2=s.cancel(F.coeff(k,2)/W)
    checks=[bern('D/(x-X)^2',a,4)]
    for name,v in [('A-3/8',8*A-3),('C-2/5',5*C-2),('a4-9/50',50*A4-9),('a2+1/10',10*A2+1),('-a2',-A2)]:
        checks.append(bern(name,coeff(v),8))
    print('Positive Bernstein checks',checks)
    assert pos(X) and pos(K) and pos(ev(W)) and pos(ev(H)) and pos(ev(t))
    assert pos(ev(276**2-1000**2*(q-t)))
    # Construct z,h via the maximizing Cauchy direction.
    # z = c*sqrt(W)*L, h=sqrt(t)*L.
    L2=ev(q-W)*inv(ev(t+W*(1+u*k/2)**2))%G
    z2=L2*ev(W*(1+u*k/2)**2)%G
    h2=L2*ev(t)%G
    assert (z2+h2-ev(q-W))%G==0
    assert all(pos(v) for v in [z2,h2,L2,X*X*z2-ev(W)**2,1-X*X-z2-2*ev(W)])
    # central pair Gram off-diagonal magnitude sqrt(W)(X+z)+sqrt(t)h
    # bound its two terms by 1/8 and 3/10.
    assert pos(1-64*2*ev(W)*(X*X+z2)) and pos(9-100*ev(t)*h2)
    assert pos(40*ev(p)-17)
    cuts={key:box(val) for key,val in [('b',B),('p',B*B),('X',X),('k',K),('w',ev(W)),('z2',z2),('h2',h2),('XZdetSquareSlack',X*X*z2-ev(W)**2)]}
    print('Isolated bias and squared bias',cuts['b'],cuts['p'])
    write('path.json',dict(cycles=factors,positiveTrillionths=checks,boxes=cuts))
    return cuts
if __name__=='__main__':verify()
