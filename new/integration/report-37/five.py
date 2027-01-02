"""Canonical tensor contractions. Fix Q and then E before tabulating the real legs."""
from itertools import permutations,product,combinations
import numpy as np
from functools import lru_cache
def match(t):
    if not t:
        yield ();return
    for j,b in enumerate(t[1:],1):
        for p in match(t[1:j]+t[j+1:]):yield ((t[0],b),)+p
def pairs(p):return tuple(sorted(tuple(sorted(z))for z in p))
def rel(p,f):return pairs((f[a],f[b])for a,b in p)
def close(p,i,j):
    if (i,j) in p:return p
    d={x:y for a,b in p for x,y in [(a,b),(b,a)]}
    return pairs([(a,b) for a,b in p if i not in (a,b) and j not in (a,b)]+[(i,j),(d[i],d[j])])
def perm(p):return tuple((i,len(p)+j)for i,j in enumerate(p))
class Register:
    def __init__(self,n):
        self.n=n
        S=list(permutations(range(n))); self.S=S
        O=self.O=list(match(tuple(range(2*n))))
        U=self.U=list(map(perm,S));N=len(O)
        A=self.A={p:i for i,p in enumerate(O)};E=self.E={p:i for i,p in enumerate(U)}
        def action(f):
            return np.array([A[rel(a,f)]for a in O],np.int32),np.array([E[rel(a,f)]for a in U],np.int32)
        L=[action(g+tuple(range(n,n*2)))for g in S]
        self.P,self.T=[np.stack(m)for m in zip(*L)]
        L=[action(f) for g in S for h in [tuple(i+n for i in g)] for f in (g+h,h+g)]
        M,F=[np.stack(m)for m in zip(*L)]
        c=F.min(axis=0);keys,self.c=np.unique(c,return_inverse=True)
        self.R=M[F.argmin(axis=0)]
        data=[];reps=[];k=0
        for e in keys:
            x=np.full((N,N),N*N,np.int32)
            for z in M[F[:,e]==e]:
                tmp=z[:,None]*N+z[None,:]
                np.minimum(x,tmp,out=x)
                np.minimum(x,tmp.T,out=x)
            v,b=np.unique(x,return_inverse=True)
            data.append(b.reshape(x.shape).astype(np.int32)+k);k+=len(v)
            reps.append(np.stack((v//N,v%N,np.full_like(v,e)),axis=1))
        self.grid=np.stack(data)
        self.reps=np.vstack(reps)
        self.one=A[U[0]];self.unit=int(self.idx(self.one,self.one,0))
        self.size=k
        self.f=np.array([[[A[rel(p,tuple(j if h==i else i if h==j else h for h in range(2*n)))]for p in O] for j in (n+i,)] for i in range(n)],np.int32)[:,0]
    def idx(self,a,b,e,q=None):
        if q is not None:a,b,e=self.P[q,a],self.P[q,b],self.T[q,e]
        return self.grid[self.c[e],self.R[e,a],self.R[e,b]]
    def equations(self,square=False):
        n=self.n
        a,b,e=self.reps.T
        h=np.arange(len(a),dtype=np.int32)
        for i in range(n):
            j=n+i
            cc=np.array([self.A[close(p,i,j)]for p in self.O])
            aa,bb=cc[a],cc[b]
            l=(a!=aa).astype(int)+(b!=bb)
            g=np.where(l==2,256,np.where(l==1,16,1))
            ee=np.array([self.E[close(p,i,j)]for p in self.U])[e]
            mask=e==ee
            yield [(h[mask],g[mask]),(self.idx(aa[mask],bb[mask],e[mask]),-1)]
            t=~mask
            yield [(self.idx(x[t],y[t],e[t]),g[t]) for x in (a,self.f[i,a]) for y in (b,self.f[i,b])]+[(self.idx(aa[t],bb[t],e[t]),-4)]
            if square:
                t=l==0
                yield [(h[t],np.where(mask[t],1,8)),(self.idx(a[t],b[t],ee[t]),-1)]
                for j in range(n,2*n):
                    if j==n+i:continue
                    match=np.array([(i,j)in p for p in self.O])
                    t=match[a]&match[b]
                    ee=np.array([self.E[close(p,i,j)] for p in self.U])[e[t]]
                    q=self.E[close(self.U[0],i,j)]
                    yield [(h[t],np.where(ee==e[t],32,256)),(self.idx(a[t],b[t],ee,q),-1)]
    def rows(self,square=False):
        for row in self.equations(square):
            L=np.zeros((len(row[0][0]),10),np.int32)
            for i,(p,t) in enumerate(row):L[:,2*i]=p;L[:,2*i+1]=t
            yield L
    def lift(self,r):
        assert r.n+1==self.n
        def up(t,ind):
            n=r.n
            f=tuple(i+(i>=n)for i in range(2*n))
            return np.array([ind[pairs(rel(p,f)+((n,2*n+1),))]for p in t])
        O=up(r.O,self.A);U=up(r.U,self.E)
        a,b,e=r.reps.T
        return self.idx(O[a],O[b],U[e])
def order(s):
    from collections import Counter
    a,b,e=s.reps.T
    H=np.array([sum((i,i+s.n) in p for i in range(s.n))for p in s.U])
    ff=np.array([[(i,i+s.n)in p for i in range(s.n)]for p in s.O])
    cost=100*H[e]+10*(ff[a]&ff[b]).sum(1)+(ff[a]|ff[b]).sum(1)
    return np.lexsort((-a,-b,-e,-cost))

if __name__=='__main__':
    import os,time
    m=os.environ['M']+'/'
    r=Register(4)
    t=time.time()
    for s in [r,Register(5)]:
        print(s.n,s.size,s.unit,time.time()-t)
        prefix=m+'n'+str(s.n)
        np.savetxt(prefix+"ord",order(s),fmt="%d")
        low=s.lift(r) if s!=r else np.array([s.unit])
        np.savetxt(prefix+'low',low,fmt='%d')
        for sq in (0,1):
            X=np.vstack(list(s.rows(sq)))
            print('eqs',sq,len(X),time.time()-t)
            X.tofile(prefix+'e'+str(sq))
