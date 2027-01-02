import cvxpy as c,numpy as np,sys
n=int(sys.argv[1])
D=int(sys.argv[2])
q=.14;I=np.eye(D);S=[];V=[]
def mat():
 m=c.Variable((D,D),symmetric=True);V.append(m);return m
U=mat();W=mat();a=mat();b=mat();p=mat();r=mat();j=mat()
X=c.Variable((D,D))
V.append(X);t=c.Variable()
A=a+b;P=p+r
S+=[m>>I*t for m in V[:-1]]+[c.bmat([[4*U,X],[X.T,.625*a]])>>np.eye(2*D)*t]
S+=[U[0,0]==1,W[0,0]==1,A[0,0]==1,P[0,0]==1,U[0,1]==1,W[0,1]==.575,A[0,1]==1.536,P[0,1]==.464,j[0,:]==0]
S.pop(6);S+=[j[1:,1:]>>I[1:,1:]*t]
for h,k,o,J,contact in [(2,2,2,4*U+3.2*W,1),(2,2,-2,-4*U+3.2*W,1),(2,2,0,-.8*W,1),(2,2.5,1,X,0),(2,2.5,-1,-X,0)]+[(2.5,2.5,(5-2*l)/2,.625*((a+(-1)**l*b)*(5-2*l)+(p+(-1)**l*r)*((5-2*l)**2-5)/2)+(-1)**l*j,int(l%2==0)) for l in range(6)]:
 x,y=np.meshgrid(np.unique(np.r_[np.linspace(0,h**.5,n),1]),np.unique(np.r_[np.linspace(0,k**.5,n),1]));x=x.ravel();y=y.ravel()
 if abs(o)<(h*k)**.5:
    x=np.r_[x,((h*k-o*o)/k)**.5,0];y=np.r_[y,0,((h*k-o*o)/h)**.5]
    xx=np.unique(np.r_[np.linspace(0,h**.5,400),((h*k-o**2)/k)**.5])
    yy=(-o*xx+np.sqrt(np.maximum((h*k-o**2)*(h-xx**2),0)))/h
    ids=(yy>=0)&(yy**2<=k)
    x=np.r_[x,xx[ids]];y=np.r_[y,yy[ids]]
    if o<0:
        yy=(-o*xx-np.sqrt(np.maximum((h*k-o**2)*(h-xx**2),0)))/h
        ids=(yy>=0)&(yy**2<=k)
        x=np.r_[x,xx[ids]];y=np.r_[y,yy[ids]]
 if contact:
    lam= (17/40 if h==2 else (1+12*q)/6) if o in (0,.5) else int(o!=-1.5)
    b0=c.Variable() if o in (0,.5) else 0
    D1=k*lam+2*(k+o)*b0-.8-q*k-J[2,0]
    D2=2*o*lam+4*(k+o)*b0-3.2-J[1,1]
    S+=[D1>=2*t+D2/2,D1>=2*t-D2/2]
 idx=(x>=y if h==k else x>=0)&((x!=1)|(y!=1)|bool(not contact));x=x[idx];y=y[idx]
 H=k*x*x+h*y*y+2*o*x*y-h*k+o*o
 L=.8*x*x*y*y+q*(h*y*y+k*x*x-h*k)
 M=np.column_stack([((x-1)**u*(y-1)**v) for u in range(D) for v in range(D)])
 S+=[M@c.vec(J,order="C")+t*(((x-1)**2+(y-1)**2) if contact else 1)<=np.maximum(H,0)-L]
prob=c.Problem(c.Maximize(t-.0001*sum(c.trace(m) for m in V[:-1])),S)
prob.solve(solver='CLARABEL',max_iter=150)
print('t',t.value,prob.status)
if t.value:np.save('result'+str(n)+'d'+str(D)+'.npy',np.stack([m.value for m in V]))
assert n==18 and D==4 and t.value>0
V=np.rint(np.load('result18d4.npy')*100000).astype(int)
for i,j in [(0,100000),(1,153600)]:
 V[3,0,i]=V[3,i,0]=j-V[2,0,i]
 V[5,0,i]=V[5,i,0]=200000-j-V[4,0,i]
np.savetxt('matrices.txt',V.reshape(-1,4),fmt='%d')
