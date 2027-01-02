"""Rational ledger with independent Lean endpoint controls."""
from fractions import Fraction as F
assert __debug__
l=F('.143')
r=F(1,6)-l
for s in [F('.085'),F('.55')]:
    assert s/2-3*s*s/4>l*F('.508')**2
assert F('.5')-3*l>(F('.75')+3*l*l)*F('.085')
assert F('.30')>F('.25')+l*F('.508')**2
cut=[0,F('.808'),F('.916'),F('.952'),F(1)]
eps=F('.00001')
assert F('1.03')+6*eps<F('.508')*(F('2.03')-eps**2)
assert 8*F('1.75')*F('3.03')+F('2.03')*eps+eps**3+2*r*6*(F('2.06')+6*eps)<44
print("Angular reserve, projected mass, perturbation budget PASS")
for a,i,j in zip(map(F,['.0741','.1469','.1604','.1695']),cut,cut[1:]):
    w=F('.36')-a
    b=w+2*a*a/(F('.36')+2*a)
    c=2*a-2*a*a/(F('.36')+2*a)
    e=b-c
    B=max(b,(w*w+e*e)/(2*e));C=B-e
    assert B>=b>c>0 and C>=0 and B-C==b-c and B*B-C*C>=w*w
    def val(x,t):
        return (F('.5')-a)*(2+(1+x)**2/2-x*x-2*r*(x*t)**2)-x*x*(B*(1+t*t)-2*C*t)
    bound=min(val(x,t) for x in [F('.59'),F('1.03')] for t in [i,j])
    print("slice",i,j,"alpha",a,"B",B,"C",C,"min",bound)
    assert bound>F('.941')
print("Four concave slices and all endpoints PASS")

x=F('.59')
assert 1+(1+x)**2/4-(r+F('.5')+F('.72'))*x*x>F('.941')
# Five-dimensional Clifford matrix verification via polarization on monomial pairs.
from itertools import combinations, product
import sympy as S
I=S.eye(2)
X=S.Matrix([[0,1],[1,0]])
Y=S.Matrix([[0,-S.I],[S.I,0]])
Z=S.diag(1,-1)
G=[S.kronecker_product(Z,b) for b in (X,Y,Z)]+[S.kronecker_product(b,I) for b in (X,Y)]
e=list(combinations(range(5),2))
def skew(p):
    a=S.zeros(5)
    a[p]=1
    a[p[::-1]]=-1
    return a
def ext(a,b):
    z=[0]*5
    i=a+b
    if len(set(i))==4:
        z[next(iter(set(range(5))-set(i)))]=(-1)**sum(j>k for j,k in combinations(i,2))
    return S.Matrix(z)
def tau(A):return S.trace(A)/4
T=[S.I*G[i]*G[j] for i,j in e]
L=[skew(i) for i in e]
def Wedge(i,j):return ext(e[i],e[j])
def gram(i,j):return (L[i]*L[j].T+L[j]*L[i].T)/2
def dotted(i,j):return int(i==j)
pairs=[(i,j) for i in range(10) for j in range(i+1)]
B=[(T[i]*T[j]+T[j]*T[i])/2 for i,j in pairs]
K=[gram(i,j) for i,j in pairs]
W=[Wedge(i,j) for i,j in pairs]
for o,(i,j) in enumerate(pairs):
    for p,(u,v) in enumerate(pairs):
        assert tau(B[o]*B[p])==dotted(i,j)*dotted(u,v)+W[o].dot(W[p])
        assert (Wedge(i,u).dot(Wedge(j,v))+Wedge(i,v).dot(Wedge(j,u)))/S.Integer(2)==(
            dotted(i,j)*dotted(u,v)-S.trace(K[o]*K[p])+
            (dotted(i,u)*dotted(j,v)+dotted(i,v)*dotted(j,u))/S.Integer(2))
print("Clifford and exterior polarization identities 3025 + 3025 PASS")
P=S.eye(4)+T[0]
N=S.eye(4)-T[0]
assert P*N==S.zeros(4)
for A in [P,N]:
    for s in product((1,-1),repeat=5):
        if sum(s)%4!=1:continue
        D=S.eye(4)+sum((j*g for j,g in zip(s,G)),S.zeros(4))/S.sqrt(2)
        assert tau(D*A)==1
        assert (tau((D*A)**2)).expand()==5
print("Disjoint sharp singleton obstruction, 32 actual rows PASS")
