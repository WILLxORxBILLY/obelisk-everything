"""Exact direct coordinate controls without character tables."""
import sympy as s
from itertools import permutations
def trial(name,U,blocks,Z,expected):
 n=len(U);t=len(blocks[0]);I=s.eye(n)
 M=s.Matrix([list(x) for x in U])
 M=s.Matrix.hstack(*M.columnspace())
 P=M*(M.T*M).inv()*M.T
 C=[P*z for z in Z]
 scores=[x.trace()/n*2 for x in C]
 assert scores==expected
 assert sum(C,s.zeros(n))==P
 for i,c in enumerate(C):
  assert c*c==c==c.T and c.trace()>0
  for d in C:
   if d!=c:assert c*d==s.zeros(n)
  for b in blocks:
   cut=c.extract(b,b)
   assert cut*cut==scores[i]*cut
 for j in range(9):
  p=[s.Rational(j,8),1-s.Rational(j,8)]
  A=sum((c*s.sqrt(y*n/c.trace()) for c,y in zip(C,p)),s.zeros(n))
  for b in blocks:
   for k in b:
    assert s.simplify(A[:,k].dot(A[:,k])-1)==0
    grade=sum(A[l,k]**2 for l in b)
    assert s.simplify(grade-sum(y*x for y,x in zip(p,scores)))==0
    assert s.simplify(A[k,k]-sum(s.sqrt(y*c.trace()/n) for y,c in zip(p,C)))==0
  # Negative control. A forced fine-label basis cannot fit the coefficient image.
  assert P*A==A and P!=I
 print(name,'rank',P.trace(),'of',n,'component scores',scores,'9 allocations, every input')
I=s.eye(2);X=I[:,[1,0]];Z=s.diag(1,-1);T=(X+Z)/s.sqrt(2)
V=[s.kronecker_product(M,M) for U in [I,T] for J in [I,X,Z,X*Z] for M in [U*J]]
# Invariant and anti-invariant sectors for kernel translation by XZ.
def project(n,perm):
 T=s.eye(n)[:,perm];return [(s.eye(n)+T)/2,(s.eye(n)-T)/2]
trial('real one-bit bank',V,[range(4),range(4,8)],project(8,[x^3 for x in range(8)]),[s.Rational(1,2),1])
G=list(permutations(range(3)))
V=[s.eye(3)[:,list(h)] for h in G]
trial('S3 nonnormal point stabilizer',V,[range(i,i+2) for i in (0,2,4)],project(6,[x^1 for x in range(6)]),[1,s.Rational(2,3)])
