import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from itertools import product
from math import sqrt
def solve(vertices,ms,dcoef,g1,g2,t1,t2,pr=False):
 # target, constant, slope, theta, psi, three variables per vertex, three per knot
 B,J,G,T=vertices.T
 def L(x):return a+a*x/(a-1) if x<=(a-1)**2 else (1+sqrt(x))**2 if x<=(b-1)**2 else b+b*x/(b-1)
 z0=g1+t1;z1=g2+t2
 S=.6*(L(z0)+(L(z1)-L(z0))/(z1-z0)*(G+T-z0)-J)
 x=g1/(2*(g1+t2))
 w=4*(1-x)/(sqrt((9-x)*(1-x))+4.44*x-.44)+1e-7
 c=2/(2+.72*w)
 e=1/(1+.86*w)
 n=len(vertices)
 v=5+3*n;w=v+3*len(ms)
 M=np.zeros((n*(3*len(ms)-2)+2*len(ms)+3,w+1))
 M[0,2]=-1;M[0,3]=1
 M[1,1]=-1;M[1,3]=eta;M[1,4]=1
 if min(B)==0:M[2,2]=1;M[2,3]=-1
 for i,m in enumerate(ms):
    M[3+2*i,1:3]=1,m
    M[3+2*i,v+3*i:v+3*i+3]=0,-c,-1
    M[4+2*i,v+3*i:v+3*i+3]=1
    M[4+2*i,-1]=1
 X=np.zeros((n,w+1))
 X[:,0]=1
 X[:,4]=-S
 X[:,2]=dcoef*T
 X[:,3]=-dcoef*T
 X[:,-1]=.14*G
 z=2*len(ms)+3
 grid=np.arange(n)
 for i,m in enumerate(ms):
    for k in range(1 if i==len(ms)-1 else 3):
        l=m if not k else ms[i+1]
        p=m+(l-m)*k/3
        t=m*m+(l-m)*(2*m*k+(l-m)*int(k==2))/3
        f=M[z:z+n];z+=n
        f[:]=X
        f[grid,5+3*grid]=p
        f[grid,6+3*grid]=t-.2
        f[grid,7+3*grid]=m**(3-k)*l**k
        for j in range(1+int(k>0)):
            x=m if k-j<=1 else l
            y=m if k-j==0 else l
            U=1+B*(x+y)+J*x*y-G
            u=v+3*(i+j)
            f[:,u:u+3]=-(k if j else (3-k))/3*np.array([e*U,c*(U-.5*T),U-.86*T]).T
 assert z==len(M)
 c=np.zeros(w);c[0]=-1
 r=linprog(c,A_ub=csr_matrix(M[:,:-1]),b_ub=M[:,-1],bounds=[(None,None)]*2+[(0,None)]*3+[(None,None)]*(3*n)+[(0,None)]*(3*len(ms)))
 if pr:print(r.fun,r.message, None if not r.success else r.x[:4])
 return r
def box(lo,hi,steps=24):
 b1,g1,t1=lo;b2,g2,t2=hi
 verts=np.array([[(u+v)/2,u*v,g,t] for u,v in [(b1,b1),(b1,b2),(b2,b2)] for g,t in product((g1,g2),(t1,t2))])
 dcoef=a/(10*(a-1))*(sqrt(1+(g2+t2)/(a-1))-1)/max(.1,b1)+1e-7
 return solve(verts,np.linspace(-1,1,steps+1),dcoef,g1,g2,t1,t2)
import json,sys
from pathlib import Path
def walk(lo,hi,d=0):
 b1,g1,t1=lo;b2,g2,t2=hi
 if .14*(1+b1*b1/5)>.942:return 0
 if .64-.256*b2*b2+.384*(1+2*np.sqrt(t1+g1))+.064*t1-.116*g2>.942:return 1
 steps=10 if d<8 else 16 if d<13 else 24 if d<19 else 42
 if a==2.64 and d>=19 and b1<3:steps=48 if d<23 else 80 if d<28 else 140
 x=box(lo,hi,steps)
 goal=.9406 if a>=2.75 else .94004 if a==2.64 else .94015
 if x.success and x.fun < -goal:
    return [steps,np.rint(x.x*1e8).astype(int).tolist()]
 if d>34: raise RuntimeError((lo,hi))
 i=np.argmax((hi-lo)*[4,1,1]);L=lo.copy();U=hi.copy();L[i]=U[i]=(lo[i]+hi[i])/2
 return [int(i),walk(lo,U,d+1),walk(L,hi,d+1)]
if __name__=='__main__':
 dest=Path(sys.argv[1])
 assert not dest.exists()
 out=[]
 for a,b,eta in zip([2.64,2.65,2.67,2.75,3,3.5],[2.65,2.67,2.75,3,3.5,1e8],[.206,.206,.206,.202,.193,.179]):
    out.append([walk(np.array([x,0.,0.]),np.array([x+3.,7.,64.])) for x in [0.,3.]])
 dest.write_text(json.dumps(out,separators=(',',':')))
