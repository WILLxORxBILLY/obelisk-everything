"""Direct Hermitian matrix replay independent of check.py."""
from sympy import Matrix,eye,diag,I,zeros,Rational as R,sqrt,symbols,simplify,prod,expand,Poly
import csv
from itertools import combinations
if not __debug__:raise RuntimeError('Assertions required')
t=symbols('t')
ix=list(combinations(range(4),2))
def data(A):
 x=A.charpoly(t).all_coeffs()
 return [-x[1],x[2],-x[3],x[4]]
def F(A):
 t,e,h,_=data(A)
 return t+e-h/3
U=Matrix([[1,0,1,0],[0,1,0,1],[-1,0,1,0],[0,-1,0,1]])/sqrt(2)
X=diag(3,3,-1,-1)
Y=diag(4,2,-1,-1)
V=U*Y*U.H
assert F(X*Y)==75 and F(X*V)==15
assert F(U*X*U.H*V)==75 and F(U*X*U.H*Y)==15
assert data(X*Y)==[20,109,162,72]
assert U.H*U==eye(4)
W=Matrix(6,6,lambda i,k: U.extract(ix[i],ix[k]).det())
bell=Matrix([1,0,0,0,0,1])/sqrt(2)
assert W*bell==bell
J=Matrix([[int(i==5-j)*[1,-1,1,1,-1,1][i] for j in range(6)] for i in range(6)])
assert J*bell==bell and (bell.T*J*bell)[0]==1
Z=bell*bell.H
assert Z*Z==Z and Z*J*Z==Z and Z.rank()==1
print("Bell density, rotation, two 75 point tests and simultaneous sharp 45 verified.")
with open("controls.csv") as g:rows={v['point']:v for v in csv.DictReader(g)}
r=rows['convex_hull']
pol=Poly((t**2-R(239,20)*t+R(23,2))*(t**2-R(141,20)*t+R(144,23)),t)
assert pol.all_coeffs()==[1,-19,R(r['e2']),-R(r['e3']),72]
for l,h in [(1,R(21,20)),(R(21,20),R(11,10)),(6,R(61,10)),(10,11)]:
 assert pol.count_roots(l,h)==1
u,v,w=symbols('u v w')
test=Matrix([[1-u,w],[w,1-v]])
D=diag(5,3)
# Trace and cubic directly from Y=diag(4,2,-1,-1).
a=(test*D).trace()
E=(test*diag(15,3)).trace()
tt=4*(a-2)-4
e3=12*((test*diag(10,12)).trace()-16)-9*Y.adjugate().trace()
M2=16*((test*D-eye(2))**2).trace()-8*(E+2)+(Y**2).trace()
for k in ('convex_hull','true_minimum'):
 r=rows[k];ps={u:R(r['alpha']),v:R(r['beta']),w:sqrt(R(r['gamma']))}
 assert [z.subs(ps).expand() for z in (tt,e3,M2)]==[19,R(r['e3']),361-2*R(r['e2'])]
z=Matrix([sqrt(19),0,1,0])/sqrt(20)
P=z*z.H+diag(0,1,0,0)
assert P*P==P and data((4*P-eye(4))*Y)==[19,102,156,72]
print("Strong false roots isolated independently. Fixed-trace optimizer matrix exact.")
# Rational complex, non-coordinate, singular and nonsingular tests.
for k in range(1,5):
 a=R(1-k*k,1+k*k)
 b=R(2*k,1+k*k)
 H=Matrix(4,4,lambda i,j:I**(i*j)/2)*Matrix([[a,0,-b,0],[0,1,0,0],[b,0,a,0],[0,0,0,1]])
 assert (H*H.H-eye(4)).applyfunc(simplify)==zeros(4)
 L=H[:,:2]
 w=Matrix([L.extract(pair,(0,1)).det().simplify() for pair in ix])
 assert (w.T*J*w)[0].expand()==0 and (w.H*w)[0].expand()==1
 for b in (0,1):
    X0=(2+2*b)*L*L.H-b*eye(4)
    for yy in ([4,3,-1,-2],[4,2,-2,0]):
        v=sum((w[j]*w[j].conjugate()).expand()*prod(t-y*(2+b if h in pair else -b) for h,y in enumerate(yy)) for j,pair in enumerate(ix))
        f=(X0*diag(*yy)).applyfunc(simplify).charpoly(t).as_expr()
        assert expand(f-v)==0
print("16 independent full characteristic tests, including rank loss and complex rotations.")
