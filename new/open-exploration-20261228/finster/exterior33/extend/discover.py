from itertools import combinations,combinations_with_replacement as pairs,product
import numpy as np,cvxpy as cp
from math import gcd
import json
E=np.array([x for x in product((1,-1),repeat=6) if not sum(x)])
H=np.eye(5)+np.ones((5,5))
edge=list(combinations(range(5),2))
G=np.array([[round(np.linalg.det(H[np.ix_(p,q)])) for p in edge]for q in edge])
def D(s,p,q):
 v=p+q
 if len(set(v))!=4:return 0
 r=10-sum(v)
 return s[r]*(-1)**(r+sum(a>b for a,b in combinations(v,2)))
def make(s):
 x=s[:5]-s[5]
 C=np.stack([x[i]*np.eye(5)[j]-x[j]*np.eye(5)[i] for i,j in edge],1)
 return 3*G-C.T@H@C/2,np.array([[D(s,p,q) for p in edge] for q in edge])
B,F=map(np.array,zip(*(make(s) for s in E)))
R=np.zeros((6,7),int)
R[0,0]=1
for i in range(1,6):R[i,1:]=-i;R[i,1:i+1]+=6
def model():
 w=cp.Variable((20,5),nonneg=True);theta=cp.Variable()
 eps=cp.Variable()
 a,b,c,f=[w@v/6000 for v in np.array([[0,0,84,0],[42,0,0,0],[300,-516,0,300],[192,-192,-108,192],[128,0,-172,0]]).T]
 C=cp.Parameter((21,20));L=cp.Parameter(21);T=cp.Parameter(21)
 pol=C@a+L*theta-.95*T>=eps
 cons=[cp.sum(w,axis=1)==1,cp.sum(b)>=theta,cp.sum(b+c)>=theta,pol]
 for k in [-1.732051,1.732051]:
    cons+=[cp.reshape((B+k*F).reshape(20,-1).T@f,(10,10),order='C')+(theta-eps)*G>>0]
 problem=cp.Problem(cp.Maximize(eps),cons)
 def go(U):
    t=U[:,0];V=U[:,1:]
    W=t[:,None]+V@E.T
    i,j=np.triu_indices(6)
    T.value=t[i]*t[j];C.value=W[i]*W[j];L.value=2*(V@V.T)[i,j]-T.value
    problem.solve(solver="CLARABEL")
    return problem.value,theta.value,w.value,pol.dual_value
 return go
go=model()
count=0
def visit(R,d=0):
 global count
 V=R/np.linalg.norm(R,axis=1)[:,None]
 e,theta,w,dual=go(V)
 count+=1
 if count%200==1:print(count,d,e,flush=True)
 if e>1e-6:
    W=np.maximum(0,np.round(10**8*w)).astype(int)
    W[np.arange(20),w.argmax(axis=1)]+=10**8-W.sum(1)
    return [round(10**8*theta),W.tolist()]
 if d>55 or count>20000:
    print('FAIL',e,V,dual);raise RuntimeError()
 pr=list(pairs(range(6),2));i,j=max([p for p in pr if p[0]!=p[1]],key=lambda p:max(1e-7,dual[pr.index(p)])**.25*(1-V[p[0]]@V[p[1]]))
 k=round(np.log2(np.linalg.norm(R[j])/np.linalg.norm(R[i])))
 x=R[i]*2**max(k,0)+R[j]*2**max(-k,0);x//=gcd(*x)
 a=R.copy();b=R.copy();a[i]=b[j]=x
 return [i,j,k,visit(a,d+1),visit(b,d+1)]
if __name__=='__main__':
 out=visit(R)
 print(count)
 json.dump(out,open('cover.json','w'),separators=(',',':'))
