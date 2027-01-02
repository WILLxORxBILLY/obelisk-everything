import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from itertools import product
rows=np.array([[0,0,.28,0],[.14,0,0,0],[1,-1.72,0,1],[.64,-.64,-.36,.64],[128/300,0,-172/300,0]])
def mesh(N=12):
 ar=[]
 for i in range(N):
  x0=2*i/N-1;x1=2*(i+1)/N-1
  for j in range(3):
    x,y,z=[x0]*(3-j)+[x1]*j
    ar.append([(x+y+z)/3,(x*y+x*z+y*z)/3,x*y*z])
 return np.array(ar+[[1.,1.,1.]])
def solve(lo,hi,L,H,d0,d1,N,R=.004):
 m=mesh(N);n=len(m);m1,m2,m3=m.T
 k=len(rows)
 t=np.ceil(1e5*.3*(np.sqrt(hi*hi/3+H-d0/2)-1)/lo)/1e5
 data=[]
 for x,y in [(lo,lo),(lo,hi),(hi,hi)]:
  for a,b in [(1-R,1-R),(1-R,1+R),(1+R,1+R)]:
   for s,d,v in product([L,H],[d0,d1],[0,4.733]):
    D=x*y/3+s-1
    p=np.stack([1+(x+y)*m1+x*y*m2,np.full(n,D),np.full(n,D-d),np.full(n,s*v)],axis=1)@rows.T
    q=np.stack([m1,m2-.2,m3],axis=1)
    poly=np.hstack([q*f for f in (1,(x+y)/2,x*y/3,s,d)]+[np.stack([np.ones(n),np.full(n,(v-1.8)*s),m1*s*v+t*d],axis=1)])
    q1=(np.arange(n)//3)
    q2=np.minimum(q1+1,N);w=(np.arange(n)%3)/3
    dl=np.r_[m1[::3],1][q1]
    dr=np.r_[m1[::3],1][q2]
    def pmat(l,r):return np.stack([1+(x+y)*(a+b)*(l+r)/4+x*y*a*b*l*r,np.full(n,D*(3*a*b-1)/2),np.full(n,(D-d)*(3*a*b-1)/2),np.full(n,s*(a*b*v-1.733*abs((a+b)/2-a*b)))],axis=1)@rows.T
    pm=pmat(dl,dr)
    p1=pmat(dl,dl);p2=pmat(dr,dr)
    r=np.arange(n)%3
    t1=np.eye(N+1)[q1];t2=np.eye(N+1)[q2]
    f1=np.where((r==0)[:,None],p1,np.where((r==1)[:,None],pm*2/3,p2/3))
    f2=np.where((r==0)[:,None],0,np.where((r==1)[:,None],p1/3,pm*2/3))
    data.append(csr_matrix(np.hstack([poly,-(np.einsum('ij,ik->ijk',t1,f1)+np.einsum('ij,ik->ijk',t2,f2)).reshape(n,-1)])))
 from scipy.sparse import vstack
 obj=np.zeros(poly.shape[1]+(N+1)*k);obj[15]=-1
 E=np.hstack([np.zeros((N+1,18)),np.kron(np.eye(N+1),np.ones((1,k)))])
 res=linprog(obj,A_eq=E,b_eq=np.ones(N+1),A_ub=vstack(data),b_ub=np.zeros(n*len(data)),bounds=[(-15,15)]*17+[(0,None)]*(1+(N+1)*k))
 return res.x
