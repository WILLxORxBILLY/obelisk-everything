"""Exact positive-table tests and false survivors."""
from fractions import Fraction as F
from itertools import product
import sympy as s
from pathlib import Path
import sys
assert __debug__
R=s.Rational
r=F(3,20)
assert F('1.59')**2>F('2.5') and F('1.63')**2<F(8,3)
assert (2-2*F('1.59')/3)**2>F('3.5')*(2*r)**2*2*(1+F(1,9))
assert 2*r*r*36<(F('1.63')-2*r)**2
assert F('1.65')**2>F('2.72') and r*r/(2*700*F('1.65'))>F(1,104000)
print('3/20 cap, d>1/3, sine<1/6 and 1/104000 floor PASS')
def solve(A):
    n=A.rows
    assert all(A[:i,:i].det(method='domain-ge')>0 for i in range(1,n+1))
    a=A.inv()
    y=a*s.ones(n,1)
    e=1/sum(y)
    q=e*y
    G=a-q*q.T/e
    T=sum(G[i,i]/q[i] for i in range(n))
    assert G*s.ones(n,1)==s.zeros(n,1)
    assert e**2*T==e**2*sum(a[i,i]/q[i] for i in range(n))-e
    return e,min(q),T
lines=['carrier,n,e,q_min,e2T,one_minus_e']
for m in (10,16,20):
    h=R(-1,m-1) if m!=20 else -R(19,581)
    for n in range(2,m+(m==20)):
        e,q,T=solve((1-h)*s.eye(n)+h*s.ones(n))
        assert e==(1+(n-1)*h)/n and e<q==R(1,n)
        assert e**2*T<1-e and T*(e-h)**2==1-e
        lines.append(f'{m},{n},{e},{q},{e**2*T},{1-e}')
f=Path('stair.csv')
txt='\n'.join(lines)+'\n'
if '--write' in sys.argv:f.write_text(txt)
assert f.read_text()==txt
signs=[s.Matrix(z) for z in product((1,-1),repeat=6) if sum(z)==0]
assert len(signs)==20
for u in signs:
    for v in signs:
        m=u.dot(v)/6
        price=R(14,100)*4+max(0,(1+3*m)**2-4)
        assert price==R(14,25)+12*int(u==v)
        assert (price-R(47,50))/(12+R(14,25)-R(47,50))==(1 if u==v else -R(19,581))
print('20-site and all sublists have positive actual excess. All 17..20 pass the positive table screen.')
a=R(5,2)+R(1,10**24)
g=(R(47,50)-R(7,50)*(a-1)**2)/(4*a)
u=[((1+a*m)**2-(a-1)**2)/(4*a) for m in (R(81,85),*[R(33,85)]*3,R(21,85))]
v=sum(u)
w=sum(x*x for x in u)
assert w<1<v and 0<1/(16+(v-1)**2/(1-w))<g<R(1,16)
print('Report 141 old 17-site positive survivor rejected by exact inertia PASS')
A=s.Matrix([[1,-R(1,3),-R(1,3)],[-R(1,3),1,R(999,1000)],[-R(1,3),R(999,1000),1]])
e,q,T=solve(A)
assert 0<e<R(1,3) and q>0 and e**2*T>1-e
print('Abstract almost repeated vector violates inverse trace',e,q,e**2*T)
