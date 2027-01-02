from solver import *
def problem(q,r,mode=''):
    args=() if mode=='R' else (q,r,q*r==256,q==r)
    B=basis(equations(*args))
    pivot=int(np.flatnonzero(B[unit])[0])
    norm=np.linalg.norm(B,axis=0)
    def gen():
        for w in range(3):
            with np.load(os.environ['M']+'/f%d-%d%s-%d.npz'%(q,r,mode,w))as d:
                for k in d:yield k,d[k]
    return B,pivot,norm,gen
def scale(d):
    n=len(d)
    a=d.reshape(n,-1)
    w,S=np.linalg.eigh(a@a.T)
    # precondition with symmetric root, no deletion
    h=np.maximum(w,w[-1]*1e-10)
    T=(S*h**(-.25))@S.T
    m=T@d.transpose(2,0,1)@T
    return ((m+m.transpose(0,2,1))/2).transpose(1,2,0),T,w[0]/w[-1]
def pack(q,r,mode=''):
    B,pivot,norm,gen=problem(q,r,mode)
    arrays={};rat=1;asym=0
    for k,L in gen():
        d=L/norm
        asym=max(asym,np.max(abs(d-d.transpose(1,0,2)))/abs(d).max())
        h,t,z=scale(d);rat=min(rat,z)
        arrays[k]=h
    ks=sorted(arrays,key=lambda s:len(arrays[s]))
    ix=np.cumsum([0]+[len(arrays[s])**2 for s in ks])
    d=np.concatenate([arrays[s].reshape(-1,len(norm)) for s in ks])
    del arrays
    print('pack',d.shape,len(ks),'asym',asym,'min ratio',rat,flush=True)
    order=[j for j in range(d.shape[1]) if j!=pivot]+[pivot]
    return B[:,order],norm[order],ks,ix,np.ascontiguousarray(d[:,order])
def init(ks,ix):
    from itertools import groupby
    L=[]
    for c,g in groupby(range(len(ks)),lambda i:ix[i+1]-ix[i]):
        a=list(g);n=int(round(c**.5))
        L.append((ix[a[0]],ix[a[-1]+1],n))
    return L
def proj(L,y,p=0):
    u=y.copy()
    worst=1e99;count=0
    for a,b,n in L:
        T=u[a:b].reshape(-1,n,n)
        if n==1:
            worst=min(worst,T.min()); count+=np.count_nonzero(T<p);T[:]=np.maximum(p,T)
        else:
            w,v=np.linalg.eigh(T)
            worst=min(worst,w.min());count+=np.count_nonzero(w<p)
            i=np.flatnonzero(w[:,0]<p)
            if len(i):T[i]=(v[i]*np.maximum(p,w[i])[:,None,:])@v[i].transpose(0,2,1)
    return u,worst,count
def dr(q,r,mode='',niter=1001):
    a=time.time()
    B,g,ks,ix,D=pack(q,r,mode)
    L=init(ks,ix)
    S=D.T@D
    h,V=np.linalg.eigh(S[:-1,:-1]);print('ev',h[0],h[-1])
    U=V/np.sqrt(h)
    T=np.ascontiguousarray(D[:,:-1]@U)
    p=D[:,-1]
    base=p-T@(T.T@p)
    print('setup',time.time()-a,base@base,np.linalg.norm(p))
    b=-U@(T.T@p)
    def dump(x):
        v=np.r_[b+U@x,1]
        z=(v/g)
        z=B@z/(B[unit]@z)
        np.save(os.environ['M']+'/z%d-%d%s'%(q,r,mode),z)
    z=base.copy();j=0
    for i in range(niter):
        x=T.T@z
        u=base+T@x
        m,w,c=proj(L,u)
        if i%25==0 or c==0:
            print(i,'error',np.linalg.norm(u-m),'worst',w,'neg',c,'size',np.linalg.norm(z),'time',round(time.time()-a,1),flush=True)
            dump(x)
        if c==0:return
        z+=proj(L,2*u-z)[0]-u
if __name__=='__main__':
    dr(*map(int,sys.argv[1:3]),*sys.argv[3:])
