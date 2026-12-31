"""Optional discovery only. Requires SciPy. Writes candidate edges to stdout."""
import numpy as np
from scipy.optimize import milp,Bounds,LinearConstraint
from random import Random
X=range(256)
def Q(x):return (x&(x>>4)).bit_count()&1
def B(x,y):return Q(x^y)^Q(x)^Q(y)
def search(A):
 E=[(x,x^a) for x in X for a in A if B(x,a) and x<x^a]
 mat=np.zeros((256,len(E)))
 for j,(x,y) in enumerate(E):mat[x,j]=mat[y,j]=1
 result=milp(-np.ones(len(E)),integrality=np.ones(len(E)),bounds=Bounds(0,1),constraints=LinearConstraint(mat,ub=1))
 return [E[i] for i,v in enumerate(result.x) if v>.5]
r=Random(717)
P=[x for x in X if Q(x)]
b=0
for j in range(500):
 A=r.sample(P,6)
 H={0}
 for a in A:H|={x^a for x in H}
 if len(H)!=64:continue
 Ys=[u for u in P if u in H and u not in A and len({x for x in X if all(B(x,a) for a in A+[u])})==0]
 if not Ys:continue
 A.append(r.choice(Ys))
 M=search(A);m=len(M)
 if m>b:print(j,A,m,flush=True);b=m
 if b==126:
    print("".join(f"{x} {y}\n" for x,y in M));break
