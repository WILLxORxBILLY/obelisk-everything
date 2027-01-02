"""Optional floating search for squared terms."""
from search import *
def solve(q,r,mode='R',limit=300):
    tag='%d-%d%s'%(q,r,mode);folder=os.environ['M']+'/'
    B,g,ks,ix,D=pack(q,r,mode)
    x=np.load(folder+'v'+tag+'.npy')*g
    u=D@x
    cuts=[]
    for k,i,j in zip(ks,ix,ix[1:]):
        n=int(round((j-i)**.5))
        w,W=np.linalg.eigh(u[i:j].reshape(n,n))
        for h in np.flatnonzero(w<0):
            cuts.append((w[h],k,i,j,W[:,h]))
    cuts.sort(key=lambda x:x[0])
    cuts=cuts[:limit]
    from itertools import groupby
    cuts.sort(key=lambda x:len(x[-1]))
    z=min(x[0] for x in cuts)
    l=[];nodes=[];metric=[]
    for n,L in groupby(cuts,key=lambda x:len(x[-1])):
        a=list(L)
        m=np.stack([D[i:j].reshape(n,n,-1) for _,_,i,j,_ in a])
        s=np.stack([v*(max(w-z,abs(z)*1e-7)**(-.5)) for w,_,_,_,v in a])
        ev,U=np.linalg.eigh(m@x)
        T=(U*(abs(z)*1.01+ev[:,None,:])**(-.5))@U.transpose(0,2,1)
        metric.extend(T)
        nodes.extend(k for _,k,_,_,_ in a)
        l.append((n,m,s))
    unit=np.r_[np.zeros(len(g)-1),1]
    y=np.concatenate([s.ravel() for _,_,s in l])
    def jac(y):
        i=0;T=[]
        for n,m,s in l:
            v=y[i:i+s.size].reshape(s.shape);i+=s.size
            J=np.einsum('bi,bijk->bjk',v,m,optimize=True)
            T.append(J.reshape(-1,len(g)))
        return np.concatenate(T,axis=0)
    def whiten(J):
        i=0;R=[];j=0
        for n,m,s in l:
            R.append((np.array(metric[j:j+len(s)])@J[i:i+s.size].reshape(len(s),n,-1)).reshape(s.size,-1))
            j+=len(s);i+=s.size
        return np.concatenate(R)
    import scipy.optimize as opt
    CC=[];i=0;ll=[]
    for n,m,s in l:
        v=s/np.linalg.norm(s,axis=-1)[:,None]
        CC.extend(np.einsum("bi,bj,bijk->bk",v,v,m,optimize=True))
        ll.extend(v)
    CC=np.array(CC)
    ww=opt.nnls(np.c_[CC[:,:-1],CC@x].T,np.r_[np.zeros(len(g)-1),-1],maxiter=20000)[0]
    y=np.concatenate([h*np.sqrt(t+1e-5)for t,h in zip(ww,ll)])
    y/=np.sqrt(-y@jac(y)@x)
    if os.getenv("RESUME"):y=np.load(folder+"sol"+tag+".npz")["y"]
    print('search',len(cuts),len(y),z)
    for i in range(500):
        J=jac(y)
        b=y@J
        ratio=np.linalg.norm(b[:-1]*g[:-1],1)/g[-1]
        print(i,'cost',b[-1],b@x,'res',np.linalg.norm(b[:-1]),ratio,'norm',np.linalg.norm(y))
        if ratio<1e-11 and b[-1]<-.5:break
        A=J.copy()
        A[:,-1]=A@x
        loss=np.r_[b[:-1],b@x+1]
        A=whiten(A)
        H=A.T@A
        try:dy=-.5*A@la.solve(H,loss,assume_a='pos')
        except la.LinAlgError:
            dy=-.5*la.lstsq(A.T,loss,lapack_driver='gelsy')[0]
        dy=whiten(dy[:,None])[:,0]
        t=1.
        bb=dy@jac(dy);bb[-1]=bb@x
        while t>1e-6:
            if np.linalg.norm((1-t)*loss+t*t*bb)<np.linalg.norm(loss):break
            t*=.5
        if t<=1e-6:break
        y+=dy*t
    np.savez(folder+'sol'+tag,nodes=nodes,y=y)
if __name__=='__main__':solve(*map(int,sys.argv[1:3]),'R',*map(int,sys.argv[3:]))
