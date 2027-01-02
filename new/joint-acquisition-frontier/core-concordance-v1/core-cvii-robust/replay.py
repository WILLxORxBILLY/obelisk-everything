import itertools as it
from fractions import Fraction
import numpy as np
from scipy.linalg import expm
basis=[4,8,13,14,16,32]
def B(x,y):return sum((((x>>(2*i))&1)*((y>>(2*i+1))&1))^(((x>>(2*i+1))&1)*((y>>(2*i))&1)) for i in range(3))&1
def Q(x):return (sum(((x>>(2*i))&1)*((x>>(2*i+1))&1) for i in range(3))^(x&3).bit_count())&1
def eta(x,y):return (sum(((x>>(2*i))&1)*((y>>(2*i+1))&1) for i in range(3))^(x&y&3).bit_count())&1
L=set()
for x,y in it.combinations(basis[:4],2):
 u,v=16,32
 grid=[[x,u,x^u],[v,y,y^v],[x^v,y^u,x^y^u^v]]
 for M in (grid,[list(reversed(row[:2]))+row[2:] for row in grid]):
  # Column swap preserves rows and rearranges the same six equations.
  rows={tuple(sorted(r)) for r in M}|{tuple(sorted(c)) for c in zip(*M)}
  assert len(rows)==6 and sum(eta(a,b) for a,b,c in rows)%2==1
  assert all(not Q(a) and not Q(b) and not Q(c) and not B(a,b) for a,b,c in rows)
  L|=rows
for x,y in it.combinations(basis,2):
 if not B(x,y):L.add(tuple(sorted((x,y,x^y))))
V=sorted(set(it.chain.from_iterable(L)))
assert len(V)==len(L)==20
def moment(p):
 e=[(i,j,2+4*B(p[i],p[j])) for i in range(6) for j in range(i)]
 return Fraction(sum(c for _,_,c in e)**2+3*sum(c*c for _,_,c in e)+2*sum(c*d for (i,j,c),(k,l,d) in it.combinations(e,2) if i==k or j==l),16)
M=moment(basis)
assert M==Fraction(663,2) and min(map(moment,it.permutations(basis)))==M
def cost(x,y):
 return sum((2+4*B(basis[i],basis[j])) for i in range(6) for j in range(i) if x>>i&1 and y>>j&1)
assert Fraction(sum(cost(x,y)**2 for x,y in it.product(range(64),repeat=2)),4096)==M
print("exact: 20 variables, 20 equations, all 720 basis orders, 4096 ordered products; E(cost^2) =",M)
print("row threshold =",1/np.sqrt(663))
# Build exact complex signed section, then arbitrary small independent rotations.
I=np.eye(2,dtype=complex); X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex)
# eta(x,y) counts x_even y_odd and odd squares; ordered Z^odd X^even per plane.
def J(x):
 a=np.array([[1]],complex)
 for i in range(3):
  e=(x>>(2*i))&1;o=(x>>(2*i+1))&1
  m=np.linalg.matrix_power(Z,o)@np.linalg.matrix_power(X,e)
  if i==0:m*=1j**(e+o)
  a=np.kron(a,m)
 return a
for a,b in it.product(range(64),repeat=2):
 assert np.allclose(J(a)@J(b),(-1)**eta(a,b)*J(a^b))
I8=np.eye(8)
norm=lambda x:np.linalg.norm(x,2)
assert max(norm(J(a)@J(b)@J(c)-(-1)**eta(a,b)*I8) for a,b,c in L)<1e-12
rng=np.random.default_rng(2749)
for t in (.0001,.001,.003):
 U={}
 for a in V:
  R=rng.normal(size=(8,8))+1j*rng.normal(size=(8,8));R=R-R.conj().T
  R=expm(t*R/norm(R))
  U[a]=R@J(a)@R.conj().T
 e=max(norm(U[a]@U[b]@U[c]-(-1)**eta(a,b)*I8) for a,b,c in L)
 assert all(norm(U[a]@U[b]-(-1)**B(a,b)*U[b]@U[a]) <= (2+4*B(a,b))*e+1e-10 for a,b in it.combinations(basis,2))
 print("numerical perturbation control",t,"row error",e)
