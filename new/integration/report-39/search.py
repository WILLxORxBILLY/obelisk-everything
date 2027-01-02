from solver import *
def problem(q,r,mode=''):
    args=() if mode=='R' else (q,r,q*r==128,q==r)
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
