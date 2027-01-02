"""Exact rational stochastic complements. All symmetric half-lazy irreducible chains in a small integer grid."""
from itertools import combinations,product
from fractions import Fraction as F
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def matrix(n,fun):return [[fun(i,j) for j in range(n)] for i in range(n)]
def inv(A):
 n=len(A)
 M=[row+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
 for i in range(n):
    k=next(k for k in range(i,n) if M[k][i])
    M[k],M[i]=M[i],M[k]
    M[i]=[x/M[i][i] for x in M[i]]
    for j in range(n):
        if i!=j:M[j]=[a-M[j][i]*b for a,b in zip(M[j],M[i])]
 return [r[n:] for r in M]
def trace(P,A):
 C=[i for i in range(len(P)) if i not in A]
 sub=lambda r,c:[[P[i][j] for j in c] for i in r]
 X=sub(A,A)
 if C:
    M=matrix(len(C),lambda i,j:F(i==j)-P[C[i]][C[j]])
    Y=mm(mm(sub(A,C),inv(M)),sub(C,A))
    return matrix(len(A),lambda i,j:X[i][j]+Y[i][j])
 return X
def kron(P,Q):return [[x*y for x in a for y in b] for a in P for b in Q]
def gen(n):
 E=list(combinations(range(n),2))
 for W in product(range(3),repeat=len(E)):
    if sum(bool(w) for w in W)<n-1:continue
    M=matrix(n,lambda i,j:F(0))
    for (i,j),w in zip(E,W): M[i][j]=M[j][i]=F(w,4)
    for i,row in enumerate(M):row[i]=1-sum(row)
    if any(row[i]<F(1,2) for i,row in enumerate(M)):continue
    for j in range(1,n+1):
       for A in combinations(range(n),j):
          yield M,A,trace(M,A),all(len({r[a] for a in A})==1 for r in M)
cases=list(gen(2))+list(gen(3))
counts=[0,0]
for P,A,R,Z in cases:
 for Q,B,S,Y in cases:
    pred=(len(B)==len(Q) or Z) and (len(A)==len(P) or Y)
    got=trace(kron(P,Q),[i*len(Q)+j for i in A for j in B])==kron(R,S)
    assert pred==got
    counts[int(got)]+=1
print('systems with windows',len(cases),'ordered pairs',sum(counts),'fails composition',counts[0],'factors',counts[1],'mismatches 0')
