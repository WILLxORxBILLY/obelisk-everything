"""Optional floating search, never used for certification."""
from search import *
from scipy.optimize import brentq
def logdet(q,r,mode='',initial=None):
    tag='%d-%d%s'%(q,r,mode);folder=os.environ['M']+'/'
    a=time.time()
    B,g,ks,ix,D=pack(q,r,mode)
    L=init(ks,ix)
    z=np.load(folder+'z'+tag+'.npy')
    x=np.linalg.lstsq(B/g,z,rcond=None)[0];x=x/x[-1]
    lo=proj(L,D@x)[1]
    p=D[:,-1].copy()
    size=0
    for i,j,n in L:
        D[i:j,-1]=np.tile(-np.eye(n).reshape(-1),(j-i)//(n*n))
        size+=(j-i)//n
    x[-1]=min(lo*1.2,-1e-7);m=len(x)
    W=np.empty_like(D)
    print('time',time.time()-a,size,lo)
    for rep in range(145):
        v=D@x+p
        G=np.zeros(m)
        w=1e9
        for i,j,n in L:
            R=v[i:j].reshape(-1,n,n)
            h,U=np.linalg.eigh(R);w=min(w,h.min())
            assert h.min()>0
            T=(U*h[:,None,:]**(-.5))[:,None,:,:]
            A=D[i:j].reshape(-1,n,n,m).transpose(0,3,1,2)
            K=T.transpose(0,1,3,2)@A@T
            W[i:j]=K.transpose(0,2,3,1).reshape(-1,m)
            G+=np.trace(K,axis1=2,axis2=3).sum(axis=0)
        if rep==0:mu=-1/G[-1]
        G[-1]+=1/mu
        H=la.blas.dsyrk(1,W.T,lower=1)
        ds=la.solve(H,G,assume_a='pos',lower=True)
        eta=G@ds
        y=W@ds
        h=np.concatenate([np.linalg.eigvalsh(y[i:j].reshape(-1,n,n)).ravel()for i,j,n in L])
        lim=-.9999/min(h)
        def der(l):return ds[-1]/mu+np.sum(h/(1+h*l))
        t=brentq(der,0,lim) if der(lim)<0 else lim
        print(rep,'t %.7g  min %.7g  mu %.4g eta %.5g  step %.3g time %.3f'%(x[-1],w+x[-1],mu,eta,t,time.time()-a))
        np.save(folder+'v'+tag,np.r_[x[:-1],1]/g)
        if x[-1]+w>1e-10 or mu*size<1e-10:
            np.save(folder+'y'+tag,x)
            return
        x+=t*ds
        if t>.6 or eta<.1:mu*=.45
if __name__=='__main__':logdet(*map(int,sys.argv[1:3]),*sys.argv[3:])
