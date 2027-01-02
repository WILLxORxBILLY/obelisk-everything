import sympy as S
from itertools import combinations
I=S.I
X=S.Matrix([[0,1],[1,0]])
Y=S.Matrix([[0,-I],[I,0]])
Zp=S.diag(1,-1); Id=S.eye(2)
def maj(n):
 out=[]
 for p in range(n):
  for A in [X,Y]:
   z=S.Matrix([[1]])
   for j in range(n):z=S.kronecker_product(z,Zp if j<p else A if j==p else Id)
   out.append(z)
 return out
def pf(A):
 if A.rows==0:return S.Integer(1)
 return S.expand(sum((-1)**(j+1)*A[0,j]*pf(A.extract([i for i in range(1,A.rows) if i!=j],[i for i in range(1,A.rows) if i!=j])) for j in range(1,A.rows)))
def rho(G):
 n=G.rows//2; M=maj(n); d=2**n; r=S.eye(d)
 for size in range(2,2*n+1,2):
  for idx in combinations(range(2*n),size):
   f=pf(G.extract(idx,idx))
   if f==0:continue
   w=S.eye(d)
   for j in idx:w=w*M[j]
   r+=(-I)**(size//2)*f*w
 return r/d
def tr2(m):return S.expand(S.trace(m*m))
def realign(R,da,db):return S.Matrix(da*da,db*db,lambda i,j:R[(i//da)*db+j//db,(i%da)*db+j%db])
c,s=S.symbols('c s',real=True)
T=S.Matrix([[0,c,0,-s],[c,0,s,0],[0,s,0,c],[-s,0,c,0]])
G=S.zeros(8);G[:4,4:]=T;G[4:,:4]=-T
p=[0,4,1,5,2,6,3,7];G=G.extract(p,p)
red=lambda f:S.rem(S.expand(f),s*s+c*c-1,s)
assert all(red(x)==0 for x in T*T-S.eye(4))
ra=rho(G.extract([0,1],[0,1])); rb=rho(G.extract([2,3,4,5],[2,3,4,5])); rc=rho(G.extract([6,7],[6,7]))
rab=rho(G.extract(list(range(6)),list(range(6))))
R=realign(rab,2,4)
E=[red(tr2(r)) for r in [ra,rb,rc,rab]]
M=(R*R.H).applyfunc(red)
print('RRH=',M)
z=red(S.trace(M*M))
print('purities',E,'Z',S.factor(z))
print('ratio',S.factor(z/(E[0]*E[1]*E[2])))
for v in [(1,0),(0,1),(S.Rational(3,5),S.Rational(4,5)),(S.sqrt(2)/2,S.sqrt(2)/2)]:
 print(v,'ratio',S.simplify((z/(E[0]*E[1]*E[2])).subs(dict(zip([c,s],v)))))
