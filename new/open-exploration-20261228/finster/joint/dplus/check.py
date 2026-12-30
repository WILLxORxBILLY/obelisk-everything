"""Independent symbolic identities and exact false positives for 22B."""
import sympy as S
from itertools import combinations,product
if not __debug__: raise RuntimeError('Do not disable exact assertions')
u=S.Matrix(S.symbols('u:5',real=True))
z=S.symbols('z:10',real=True)
Z=S.zeros(5)
for (i,j),c in zip(combinations(range(5),2),z):
    Z[i,j]=c
    Z[j,i]=-c
a=u.dot(u)
s=sum(c*c for c in z)
D=[]
for i in range(5):
    l,m,n,p=[j for j in range(5) if j!=i]
    D.append((-1)**i*2*(Z[l,m]*Z[n,p]-Z[l,n]*Z[m,p]+Z[l,p]*Z[m,n]))
D=S.Matrix(D)
M=Z.T*Z
assert (Z*D).expand()==S.zeros(5,1)
assert S.expand((M*M).trace()-2*s*s+D.dot(D))==0
print('Five-dimensional skew matrix null vector and fourth trace checked.')
# Verify the determinant formula by Newton's identity in this Pauli convention.
I=S.eye(2)
X=S.Matrix([[0,1],[1,0]])
Y=S.Matrix([[0,-S.I],[S.I,0]])
Zp=S.diag(1,-1)
K=S.kronecker_product
G=[K(X,I),K(Y,I),K(Zp,X),K(Zp,Y),K(Zp,Zp)]
T=sum((t*g for t,g in zip(u,G)),S.zeros(4))
T+=sum((S.I*t*G[i]*G[j] for (i,j),t in zip(combinations(range(5),2),z)),S.zeros(4))
Q2=(T*T).expand()
assert S.expand((T*Q2).trace()-12*u.dot(D))==0
assert S.expand((Q2*Q2).trace()/4-(a+s)**2-D.dot(D)-4*(a*s-u.dot(M*u)))==0
print('Cubic and fourth Pauli traces for the determinant checked.')
V=[]
for sign in product([-1,1],repeat=5):
    if S.prod(sign)!=1:continue
    v=S.Matrix(sign)/S.sqrt(2)
    x=u.dot(v)
    B=S.Rational(5,2)*s-v.dot(M*v)+v.dot(D)
    V.append((x,B))
def av(j,k):
    return sum(x**j*b**k for x,b in V)/16
def eq(f,g):
    assert S.expand(f-g)==0
eq(av(1,0),0)
eq(av(2,0),a/2)
eq(av(3,0),0)
eq(av(4,0),3*a*a/4-sum(t**4 for t in u)/2)
eq(av(0,1),3*s/2)
eq(av(1,1),u.dot(D)/2)
eq(av(0,2),13*s*s/4-sum(M[i,i]**2 for i in range(5))/2)
eq(2*av(2,1)-3*s*a/2,sum(M[i,i]*u[i]**2 for i in range(5))-u.dot(M*u))
print('All eight joint moment polynomials checked coefficientwise.')
Q=S.Rational
def test(numbers,initial,A,s,g,which):
 X=list(map(Q,numbers))
 a=A+1-s
 L=S.Matrix([[x**i for x in X] for i in range(4)]).inv()*S.Matrix([1,0,a/2,0])
 assert min(L)>0
 E=lambda v:sum(z*t for z,t in zip(L,v))
 B=list(map(Q,initial))
 B.append((3*s/2-E(B))/L[-1])
 assert min(B)>=0 and max(B)<=4*s and E(B)==3*s/2
 assert max(x*x for x in X)<=5*a/2
 y=2*E(x*b for x,b in zip(X,B))
 assert y*y<=a*s*s and 0<=g<=A
 assert A*A+4*y-4*a*s-s*s<=g*g<=A*A+4*y
 C=[max(Q('.21')*g,Q('.14')*(1+x)**2,(1+x)**2-Q('1.29')*A+b,
        Q('.64')*(1+x)**2-Q('.48')*A+Q('.64')*b-Q('.27')*g,
        Q(32,75)*(1+x)**2-Q('.43')*g) for x,b in zip(X,B)]
 assert E(C)<Q(47,50)
 dx=E(x**4 for x in X)-Q('.65')*a*a
 db=E(b*b for b in B)-Q('2.85')*s*s
 if which==1:assert dx>0 and db==0
 else:
    assert dx<0 and db>0 and y<0
    assert (A*A+4*y-g*g)**2<16*s*y*y
 print('control',which,'weights',list(L),'B',B)
 print('mean scalar lower bound',E(C),'fourth excess',dx,'B second excess',db)
test(['-1.6','-1.5','.369','2.37'],[0,0,0],Q(5,4),Q(0),Q(5,4),1)
test(['-2.39','-.96','.83','1.9'],['0','5.06','1.7'],Q(9,2),Q(7,4),Q(9,4),2)
