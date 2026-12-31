"""Direct homogeneous expansion on each listed interval. No generator imports."""
from fractions import Fraction as F
import csv
from sympy import symbols,Poly
if not __debug__: raise SystemExit('enable assertions')
x,y,z=symbols('x y z')
def intervals(address):
    for j in range(3):
        a,b=0,1
        for bit in address[j::3]:
            a,b=(2*a,a+b) if bit=='0' else (a+b,2*b)
        yield a,b,2**len(address[j::3])
def compare(addr):
    ((a,b,c),(d,e,f),(g,h,k))=intervals(addr)
    # Positive substitutions. Express p,q,u,v in units of 1/D, then multiply to clear.
    X=a+b*x;Y=d+e*y;Z=g+h*z
    I=c*(1+x); R=f*(1+y); A=k*(1+z)
    D=I*R*A**2
    p=4*X*Z**2*R; q=4*X*(A-Z)**2*R
    u=4*(I-X)*Y*A**2;v=4*(I-X)*(R-Y)*A**2
    U=5*p+8*u;V=5*q+8*v
    # Work in the integer polynomial ring for speed.
    P,Q,L,M,N=(Poly(j,x,y,z) for j in (p,q,u,v,D))
    H=5*P+8*L;K=5*Q+8*M
    T=(105*(P**2+Q**2)+50*(L**2+M**2)-198*N**2)*H*K+1000*(P**2*L*K+Q**2*M*H)
    assert min(T.coeffs())>0 and all(i<=k for i,k in zip(T.degree_list(),(4,4,8)))
paths=[s for s,m in csv.reader(open('blocks.csv'))]
assert len(paths)==28 and sum(F(1,2**len(p)) for p in paths)==1
for a in paths:
    assert set(a)<=set('01') and sum(b.startswith(a) for b in paths)==1
    compare(a)
print('PASS directly substituted 28 blocks and proved exact dyadic cover')
