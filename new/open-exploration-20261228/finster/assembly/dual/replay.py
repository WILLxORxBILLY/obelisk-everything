"""Read edge ledger, reconstruct scalar witnesses and derive prices from Clifford products."""
import sympy as S
import csv
from itertools import combinations
if not __debug__:raise SystemExit(2)
Q=S.Rational
H=S.zeros(5)
B=S.zeros(5)
D=S.zeros(5)
f=S.zeros(5,1)
r=S.zeros(5,1)
a=S.Matrix([12,0,6,18,-36])
with open('edges.csv')as g:rows=list(csv.DictReader(g))
assert len(rows)==10
for (i,j),row in zip(combinations(range(5),2),rows):
 assert int(row['i'])==i+1 and int(row['j'])==j+1
 H[i,j]=H[j,i]=int(row['H'])
 B[i,j]=B[j,i]=int(row['b'])
 D[i,j]=D[j,i]=Q(row['dist2'])
 assert H[i,j]+B[i,j]==int(row['h'])>=0
 for k,s in [(i,'_i'),(j,'_j')]:
    H[k,k]=Q(row['d'+s])
    f[k]=Q(row['f'+s])
    r[k]=Q(row['r'+s])
for row in rows:
 for s in ('i','j'):
    k=int(row[s])-1
    assert [H[k,k],f[k],r[k]]==[Q(row[x+'_'+s])for x in ('d','f','r')]
V=S.ones(5,1)
assert H*V==S.zeros(5,1) and B*V-H.diagonal().T==r
assert all(H.extract([i,j],[i,j]).is_positive_definite for i,j in combinations(range(5),2))
assert all(sum(S.sqrt(H[j,j])for j in range(5)if j!=i)>S.sqrt(H[i,i])for i in range(5))
P=S.eye(5)-V*V.T/5
U=-P*D*P/2
assert U.rank()==2 and U.is_positive_semidefinite
assert all(D[i,j]>=f[i]+f[j] for i,j in combinations(range(5),2))
assert (r.T*f)[0]-S.trace(B*D)/2==Q(125,18)
print('Rank-two squared-distance witness read independently. Dual gap 125/18.')
T=S.Matrix([[1,1,-1,-1,0],[1,-1,1,-1,0],[1,-1,-1,1,0]])/2
for j in range(3):
 # Reconstruct each direction-dependent h from its target quadratic form.
 F=48*S.ones(3)-144*S.eye(3)
 F[j,j]+=420
 W=a*a.T+T.T*F*T
 assert W*V==S.zeros(5,1) and W.diagonal()==H.diagonal()
 assert all(W[i,k]+B[i,k]>=0 for i,k in combinations(range(5),2))
# Ordered cube values l<=m<=r satisfy sum of squared pair differences <=2(r-l)^2.
# Thus the centered squared norm <= 8 max |x|^2 / 3.
assert 3*420>8*144
print('Three reconstructed scalar payments meet every edge constraint.')
X=S.Matrix([[0,1],[1,0]])
Y=S.Matrix([[0,-S.I],[S.I,0]])
Z=S.diag(1,-1)
T=S.kronecker_product
G=[T(U,W) for U,W in [(X,S.eye(2)),(Y,S.eye(2)),(Z,X),(Z,Y),(Z,Z)]]
assert all(G[i]*G[j]+G[j]*G[i]==2*S.eye(4)*int(i==j) for i in range(5)for j in range(5))
s=1+Q(1,10**12)
R=S.sqrt(2)*s
n=1+R**2
def price(i,j):
    L=((S.eye(4)+R*i)*(S.eye(4)+R*j)/n).applyfunc(S.expand)
    mod=[]
    for x,m in L.eigenvals().items():
        mod.extend([S.sqrt(S.simplify(x*S.conjugate(x))).simplify()]*m)
    return S.simplify((215*sum(t*t for t in mod)-45*sum(mod)**2)/1000-Q(47,50)/n**2)
diag=price(G[0],G[0])
cross=price(G[0],G[1])
assert cross==price(G[0],-G[0])
K=(diag-cross)*S.eye(10)+cross*S.ones(10)
assert diag>cross and diag+9*cross>0
M=K.inv()
w=M*S.Matrix([1]*8+[0,0])
w=w/sum(w)
assert (K*w)[9]==0 and min(w)>Q(9,100)
D0=((n-3)*(2*n-7)/n**2)**2
assert D0>Q(1,10**1028)
for i,j in combinations(range(5),2):
   W=S.Matrix([[1,-1,0,0,0,0,0,0,0,0],[0,0,1,-1,0,0,0,0,0,0]]).T/S.sqrt(2)
   c=(w.T*K*w)[0]
   assert 0<c<Q(1,10**10)
   A=H.extract([i,j],[i,j])*Q(25,10**8)
   C=(A-c*S.ones(2))/(diag-cross)
   assert C.det()*(diag-cross)**2>Q(1,10**12)
   L=C.cholesky()
   assert max(C.diagonal())<Q(9,10000)
   F=w*S.ones(1,2)+W*L.T
   assert (F.T*K*F-A).applyfunc(S.simplify)==S.zeros(2)
   assert (K*F)[9,:]==S.zeros(1,2)
print('Three product types from Pauli blocks, ten pairwise Cholesky realizations and one supported probe checked.')
theta=U.diagonal().T-f
m=sum(theta)/5
v=(theta.T*theta)[0]/5-m*m
assert (m,v,max(theta)-m)==(Q(52,225),Q(23749,22500),Q(142,75))
print('Centered distance matrix reproduces the descent constants.')
