import sys; sys.path.insert(0,'/tmp/obelisk-foundations-onslaught-20261114')
from common_num import *
import math
for n in (4,):
  for name,wf in (("angular",angular_weights),("twopoint",lambda i,j,n: twopoint_weights(i,j,0.3))):
    pls=places(n);P=len(pls);idx={p:k for k,p in enumerate(pls)}
    # build Pi columns
    Pi=[[0.0]*P for _ in range(P)]
    for c,(i,j) in enumerate(pls):
        if i==j: Pi[c][c]=1.0
        else:
            for k,w in wf(i,j,n).items(): Pi[idx[(k,k)]][c]+=w
    def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in range(P)) for j in range(P)] for i in range(P)]
    P2=mm(Pi,Pi)
    idem=max(abs(P2[i][j]-Pi[i][j]) for i in range(P) for j in range(P))
    sym=max(abs(Pi[i][j]-Pi[j][i]) for i in range(P) for j in range(P))
    tr=sum(Pi[i][i] for i in range(P))
    # rank = trace for idempotent
    print(name,"idempotent err",idem,"asymmetry (0=orthogonal)",sym,"trace(=rank)",tr)
    # does kernel_vector basis match ker of Pi? check Pi b =0
    mx=0
    for (i,j) in pls:
        if i!=j:
            b=kernel_vector(n,i,j,wf)
            for r in range(P): mx=max(mx,abs(sum(Pi[r][c]*b[c] for c in range(P))))
    print("  Pi*kernel err",mx)
# is the 'shadow' of identity-like, is S nontrivially a fusion? check Pi also defined for any weight rule incl. arbitrary
