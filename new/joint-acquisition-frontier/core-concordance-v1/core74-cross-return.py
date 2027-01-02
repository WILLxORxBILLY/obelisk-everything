import sympy as S
from itertools import combinations
Q=S.Rational
# Real covariance Γ of a pure Gaussian state: orthogonal skew matrix.
u=S.ones(3,1)
U=S.eye(3)-Q(2,3)*u*u.T
G0=S.zeros(6)
G0[:3,3:]=U
G0[3:,:3]=-U.T
p=[0,3,1,4,2,5]
G=G0.extract(p,p)
assert G.T==-G and G*G.T==S.eye(6)
blocks=[[0,1],[2,3],[4,5]]
T=S.I*G
assert T.H==T and T*T==S.eye(6)
fro=lambda A:S.simplify(S.trace(A.H*A))
sigma=0; cross=0
for k in range(3):
 ij=[i for i in range(3) if i!=k]
 F=T.extract(blocks[ij[0]],blocks[k])*T.extract(blocks[k],blocks[ij[1]])
 sigma+=fro(F)
 rem=blocks[ij[0]]+blocks[ij[1]]
 D=T.extract(rem,blocks[k])*T.extract(blocks[k],rem)
 assert D[:2,2:]==F
 cross+=fro(D[:2,2:])+fro(D[2:,:2])
assert cross==2*sigma==Q(64,27)
Off=G.copy()
for b in blocks:
 for i in b:
  for j in b:Off[i,j]=0
# S in source uses a symmetric off-diagonal arrangement with appropriate signs;
# this replay models only the invariant block products, not the entropy determinant.
print("pure covariance witness Sigma",sigma,"off-diagonal F09 squared sum",cross)
# Pure pair-only covariance obtained from a permutation exchanging first two modes.
U2=S.Matrix([[0,1,0],[1,0,0],[0,0,1]])
G0[:3,3:]=U2;G0[3:,:3]=-U2.T
G2=G0.extract(p,p);assert G2*G2.T==S.eye(6)
for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]:
 assert G2.extract(blocks[i],blocks[j])*G2.extract(blocks[j],blocks[k])==S.zeros(2)
print("pair-only covariance: all cross-defects zero")
# A native signed permutation involution has no cross-defects on coordinate partitions.
P=S.Matrix([[0,-1,0,0,0,0],[-1,0,0,0,0,0],[0,0,0,1,0,0],[0,0,1,0,0,0],[0,0,0,0,0,-1],[0,0,0,0,-1,0]])
assert P.T==P and P*P==S.eye(6)
parts=[[0,2],[1,4],[3,5]]
for j in range(3):
 i,k=[a for a in range(3) if a!=j]
 assert P.extract(parts[i],parts[j])*P.extract(parts[j],parts[k])==S.zeros(2)
print("signed permutation: all cross-defects zero")
