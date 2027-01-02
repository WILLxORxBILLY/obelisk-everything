"""Semismooth distance minimization, optional discovery."""
from search import *
from scipy.optimize import brentq
def distance(q,r,mode='R'):
    folder=os.environ['M']+'/'; tag='%d-%d%s'%(q,r,mode)
    B,g,ks,ix,D=pack(q,r,mode)
    L=init(ks,ix)
    x=np.load(folder+'v'+tag+'.npy')*g
    if os.getenv("HOT"):x=np.load(folder+'dist'+tag+'.npy')
    a=time.time()
    shift=np.concatenate([np.tile(np.eye(n).ravel(),(j-i)//(n*n)) for i,j,n in L])*float(os.getenv("MARGIN","0"))
    for rep in range(120):
        u=D@x-shift
        hess=[];loss=0;grad=np.zeros(len(g));neg=[]
        for i,j,n in L:
            y=u[i:j].reshape(-1,n,n)
            v,w=np.linalg.eigh(y)
            b,l=np.where(v<0)
            if len(b):
                z=v[b,l]
                loss+=z@z
                neg.append((i,n,b,w[b,:,l],-z))
                # gradient factors and Hessian in spectral coordinates
                R=w[b,:,l]
                J0=D[i:j].reshape(-1,n,n*len(g))
                # avoid copying a whole pencil per negative vector
                G=np.concatenate([(R[k:k+24,None,:]@J0[b[k:k+24]]).reshape(-1,n,len(g)) for k in range(0,len(b),24)])
                K=w[b].transpose(0,2,1)@G
                grad+=z@K[np.arange(len(b)),l]
                t=np.maximum(v[b],0)
                ratio=np.where(t==0,1,2*z[:,None]/(z[:,None]-t))
                hess.append((K*np.sqrt(ratio)[:,:,None]).reshape(-1,len(g)))
        if not neg:
            print("positive");np.save(folder+"ok"+tag,x/g);return
        print(rep,np.sqrt(loss),np.linalg.norm(grad[:-1])/loss,grad[-1]/loss,sum(len(p[-1]) for p in neg),time.time()-a)
        np.save(folder+'dist'+tag,x)
        if np.linalg.norm(grad[:-1])<loss*1e-6:
            break
        A=np.concatenate(hess)
        H=A.T@A
        reg=max(1e-15,min(1e-6, np.linalg.norm(grad[:-1])*1e-2))
        step=la.solve(H[:-1,:-1]+np.eye(len(g)-1)*reg,-grad[:-1],assume_a='pos')
        direction=np.r_[step,0]
        dv=D@direction; d0=grad@direction
        def der(t):
            s=u+t*dv;d=0
            for i,j,n in L:
                a,b=np.linalg.eigh(s[i:j].reshape(-1,n,n))
                c,l=np.where(a<0)
                if len(c):
                    p=b[c,:,l]
                    d+=np.sum(a[c,l]*np.einsum('bi,bj,bij->b',p,p,dv[i:j].reshape(-1,n,n)[c]))
            return d
        t=1.
        if der(1)>-d0*.1:
            while der(t)>0:t*=.5
            t*=1.4
        x+=t*direction
        if rep>2 and np.sqrt(loss)<1e-14:return
    names=[];vecs=[]
    for i,n,b,V,z in neg:
        for k,v,t in zip(b,V,z):
            names.append(ks[np.searchsorted(ix,i+k*n*n)])
            vecs.extend(v*np.sqrt(t/loss))
    np.savez(folder+'squared'+tag,nodes=names,y=vecs)
if __name__=='__main__':distance(*map(int,sys.argv[1:3]))
