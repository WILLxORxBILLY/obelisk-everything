import cvxpy as C, numpy as n, sys, itertools as it
from math import comb
L=list(map(int,sys.argv[1]));D=int(sys.argv[3]);K=int(sys.argv[2])
J=range(5);I=n.eye(D)
f=[0,1,.75,.6,.5,.5]
A=[0]+[2*k*f[k]**2 for k in range(1,6)]
sizes=[[k for k in L if k<5]]+[[k for k in L if k>=j]for j in J if j]
M=[C.Variable((len(p)*D,len(p)*D),symmetric=True)for p in sizes]
t=C.Variable()
R=C.Variable((3*D-2,3*D-2),symmetric=True)
P={i:n.zeros((3*D-2,D))for i in L}
for j,i in enumerate(L):
 a=j*D-max(0,j-1); u=int(i!=L[1]);i0=sum(D-int(k!=L[1])for k in L if k<i);P[i][i0:i0+D-u,u:]=n.eye(D-u)
Z=[C.Variable((D,D),symmetric=True)for i in (1,2,3)]
def b(i,k,l):
 p=sizes[i]
 if k not in p or l not in p:return n.zeros((D,D))
 a=p.index(k)*D;c=p.index(l)*D
 return M[i][a:a+D,c:c+D]
Y=[X>>t*n.eye(X.shape[0])for X in M]
Y+=[R>>t*n.eye(3*D-2)]
Y+=[z>>t*n.eye(D) for z in Z]
for m,i,j in [(b(0,1,1),4,2.3),(b(1,1,1),4,4),(b(1,5,5)+b(4,5,5),.625,.96),(b(2,5,5)+b(3,5,5),.625,.29)]:
 Y.extend([m[0,0]==i,m[0,1]==j])
def grid(a,b,c,size):
    x,y=n.meshgrid(n.unique(n.r_[n.linspace(0,a**.5,size),1]),n.unique(n.r_[n.linspace(0,b**.5,size),1]));x=x.ravel();y=y.ravel()
    if c*c<a*b-1e-8:
        for s in [-1,1]:
            u=n.unique(n.r_[n.linspace(0,a**.5,3001 if size>32 else size*2),((a*b-c*c)/b)**.5])
            v=(-c*u+s*n.sqrt(n.maximum((a*b-c*c)*(a-u*u),0)))/a
            ids=(v>=0)&(v*v<=b)
            x=n.r_[x,u[ids]];y=n.r_[y,v[ids]]
    return x,y
ar=[]
for k,l in it.combinations_with_replacement(L,2):
 for h in range(max(0,k+l-5),min(k,l)+1):
    for m in range(h+1):
        s=h-2*m
        p=[h-k*l/5]+[sum((-1)**z*comb(m,z)*comb(h-m,j-z)for z in range(j+1)) for j in range(1,5)]
        W=sum(p[j]*b(j,k,l)for j in J)
        W+=P[k].T@R@P[l]
        if k==l==L[1]:
            W+=sum(p[j]*(h-j-(k-j)**2/(5-j))*Z[j-1]for j in range(1,k))
            if k==3:W+=p[1]*(float(h==3)-1/6-(h-2)/2)*Z[2]
        ct=k==l and (k==1 or (k==5 and m%2==0))
        a,e,c=A[k],A[l],s*2*f[k]*f[l]
        if ct:
            y= (.425 if k==1 else 67/150) if c in (0,.5) else int(c!=-1.5)
            beta=C.Variable() if c in (0,.5) else 0
            p1=e*y+2*(e+c)*beta-.8-.14*e-W[2,0]
            p2=2*c*y+4*(e+c)*beta-3.2-W[1,1]
            Y+=[p1>=2*t+p2/2,p1>=2*t-p2/2]
        def rows(size,a=a,e=e,c=c,k=k,l=l,ct=ct):
            x,y=grid(a,e,c, size) if type(size)==int else n.asarray(size).T
            if type(size)==int and size>32:
                for d in (0,a**.5):x=n.r_[x,n.full(301,d)];y=n.r_[y,n.linspace(0,e**.5,301)]
                for d in (0,e**.5):y=n.r_[y,n.full(301,d)];x=n.r_[x,n.linspace(0,a**.5,301)]
            ix=(x>=y if k==l else x>=0)&((x!=1)|(y!=1)|bool(not ct))
            L0,U0=map(float,sys.argv[5:7])
            if k==3:ix &= (x>=L0)|(x<=U0)
            if l==3:ix &= (y>=L0)|(y<=U0)
            x=x[ix];y=y[ix]
            H=e*x*x+a*y*y+2*c*x*y-a*e+c*c
            U=.8*x*x*y*y+.14*(a*y*y+e*x*x-a*e)
            P=n.column_stack([((x-1)**i*(y-1)**j) for i in range(D) for j in range(D)])
            V=.001+((x-1)**2+(y-1)**2) if ct else n.ones(x.shape)
            if ct:V-=.001
            W=n.maximum(V,.025);return P/W[:,None],(n.maximum(H,0)-U)/W,V/W,n.column_stack([x,y])
        mat,bnd,wt,_=rows(K)
        Y+=[mat@C.vec(W,order='C')+t*wt<=bnd]
        if len(ar)==0:lst=[]
        lst.append((Y[-1],(k,l,h,m)))
        ar.append((W,*rows(235),(k,l,h,m),rows))

init=None
for i,m in enumerate(M+Z+[R]):m.value=n.eye(m.shape[0])
for it in range(16):
 out=[]
 for W,mat,bnd,wt,xy,idx,rfunc in ar:
    q=(bnd-mat@W.value.flatten())/wt
    j=n.argsort(q)
    if q[j[0]] < 0.00006:
        ids=[]
        for k in j:
            if q[k]>.00012 or len(ids)>=8:break
            if all(n.linalg.norm(mat[k]-mat[h])>.005 for h in ids):ids.append(k)
        Y+=[mat[ids]@C.vec(W,order='C')+t*wt[ids]<=bnd[ids]]
        out.append((it,idx,float(q[j[0]])))
 if not out and it:break
 print(len(out),sorted(out,key=lambda z:z[-1])[:3],flush=True)
 P=C.Problem(C.Maximize(t-.000002*sum(C.trace(m)for m in M+Z+[R])),Y+[t<=.0006])
 P.solve(solver='CLARABEL',max_iter=80)
 print(it,P.status,t.value,flush=True)
 if t.value is None or t.value<0:break
 n.savez(sys.argv[4]+str(D)+'.npz',*(m.value for m in M+Z+[R]))
