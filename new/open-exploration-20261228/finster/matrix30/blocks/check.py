from fractions import Fraction as F
from itertools import combinations
import sympy as s
assert __debug__
t,z,r,n,d=s.symbols('t z r n d',positive=True)
val=t*t+z*(1-r*t)**2/d
opt=r*z/(d+r*r*z)
assert s.cancel(val.subs(t,opt)-z/(d+r*r*z))==0
assert s.cancel(val-val.subs(t,opt)-(1+z*r*r/d)*(t-opt)**2)==0
for N,D,G in [(10,8,1),(16,10,F(3,2))]:
    assert F(D,N)+F(7,50)*G*G==F(47,50)
for k in [1,2,3]:
    count=0;mx=0
    for E in combinations(range(20),k):
        b=sum(8 if i//2==j//2 else 1 for i in E for j in E if i!=j)
        assert b<=k*8
        count+=1;mx=max(mx,b)
    print('order',k,'subsets',count,'upper off-diagonal sum',mx)
chunks=[(4*i,4*i+1,(4*i+6)%20,(4*i+7)%20) for i in range(5)]
assert sorted(sum(map(list,chunks),[]))==list(range(20))
assert all(i//4!=j//4 for i,_,j,_ in chunks)
L=s.symbols('L',positive=True)
T=s.Matrix([[8+12*L,8,d,d],[8,8+12*L,d,d],[d,d,8+12*L,8],[d,d,8,8+12*L]])
assert T.eigenvals()=={12*L:2,12*L+16+2*d:1,12*L+16-2*d:1}
assert F(18,100)>F(24,100)/100
assert F(24,100)>F(14,100)/10000
print('five panels, spectrum, reciprocal optimum and signs PASS')
# Negative control for fixed-floor exactness, a scalar matrix only.
C=s.Matrix([[1,2],[2,5]])
v=s.Matrix([1,0])
assert (v.T*C.inv()*v)[0]==5 and (C-s.Rational(1,4)*v*v.T).det()<0
print('rank-one PSD threshold control PASS')
