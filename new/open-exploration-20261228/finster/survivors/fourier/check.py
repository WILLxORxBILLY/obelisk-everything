"""Exact Pauli calculation. Output the 16 mean blocks and centered block."""
import itertools as it, csv
import sympy as S
if not __debug__:raise RuntimeError
I=S.I;R=S.Rational
A=S.eye(2);P=S.Matrix([[0,1],[1,0]]);Q=S.Matrix([[0,-I],[I,0]]);Z=S.diag(1,-1)
G=[S.kronecker_product(u,v)for u,v in [(P,A),(Q,A),(Z,P),(Z,Q),(Z,Z)]]
one=S.eye(4)
def frame(s):
 g=[v*i for v,i in zip(G,s)]
 return one+sum(g,S.zeros(4))/S.sqrt(2),[I*(g[i]*g[j]-g[i]*g[4]+g[j]*g[4])for i,j in it.combinations(range(4),2)]
X,E=frame([1]*5)
def M(f):return S.Matrix(6,6,lambda i,j:S.re(S.trace(f(i,j)).expand())/4)
L=M(lambda i,j:E[i]*E[j]);D=M(lambda i,j:E[i]*E[j]*(X-one))
assert L.det()>0
T=7*L-4*D
A=S.zeros(6);edges=[]
for s in it.product([-1,1],repeat=5):
 if sum(s)!=1:continue
 Y,F=frame(s)
 A+=M(lambda i,j:E[i]*Y*E[j]*Y)
 B=2*M(lambda i,j:E[i]*F[j]*X*Y)
 assert B==B.T
 edges.append((s,B))
theta=R('.9')
noise=R('1.72')*(R('3.5')*L+2*D)-R('2.1')*T+theta*(A+5*T)
base=R('13.02')*L+R('10.32')*D-R('2.1')*T+theta*(A+5*T)
def block(U):
 return base+theta*sum((B*S.prod(s[j]for j in U) for s,B in edges),S.zeros(6))
groups=[('noise',noise)]+[('c'+''.join(map(str,u)),block(u))for k in range(3)for u in it.combinations(range(5),k)]
z=S.Symbol('z')
with open('blocks.csv','w')as f:
 w=csv.writer(f,lineterminator='\n');w.writerow(['mode','row','column','constant','sqrt2'])
 for name,h in groups:
  assert h==h.T
  for i in range(6):
   for j in range(i,6):
    a,b=h[i,j].expand().as_coeff_Add()
    b=(b/S.sqrt(2)).expand()
    assert a.is_Rational and b.is_Rational
    w.writerow([name,i,j,a,b])
  C=(L.inv()*h).applyfunc(S.expand)
  U=S.eye(6); terms=[1];
  for k in range(1,7):
   U=(C*U).applyfunc(S.expand)
   c=-S.trace(U)/k; terms.append(c); U+=c*S.eye(6)
  assert U==S.zeros(6)
  p=S.Poly.from_list(terms,gens=z)
  q=S.Poly(p.as_expr().subs(z,z+R('6.24')).expand(),z)
  assert all(v*(-1)**k>=0 for k,v in enumerate(q.all_coeffs()))
  print(name,S.factor(p.as_expr()),'tight' if q.eval(0)==0 else 'strict')
print('17 quadratic blocks, lower coefficient 156/25')
