import sys, itertools, numpy as np; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/p370'); import second as C
SP=[(i,j) for i in range(4) for j in range(i,4)]; eps=np.zeros((4,)*4)
for p in itertools.permutations(range(4)): eps[p]=round(np.linalg.det(np.eye(4)[list(p)]))
G=np.array([[3,1,0,1],[1,2,1,0],[0,1,4,1],[1,0,1,-5]],float); r,L,V=C.run(4,G); N=r['N']; nL=len(L); Q=r['Q']; rng=np.random.default_rng(1)
# the table S of the first order law that is left, against the metric of the lengths g = G^-1
F=[];W=[]
for _ in range(60):
    k=rng.normal(size=4); k*=1e-3/np.linalg.norm(k); h=rng.normal(size=(4,4)); h=h+h.T; z=np.array([np.array(v)@h@np.array(v)*np.exp(.5j*np.dot(k,v)) for v in V]); w=0.
    for q,i in L.items():
        (a,x),(b,y)=q; t=(np.conj(z[a])*z[b]*np.exp(1j*np.dot(k,np.subtract(y,x)))).real*r['law'][i]; w+=t if (a==b and x==y) else 2*t
    W.append(w/1e-6); T=np.einsum('acmp,bdnq,a,b,cd,mn->pq',eps,eps,k,k,h,h,optimize=True)/1e-6; F.append([T[i,j]+(T[j,i] if i!=j else 0) for i,j in SP])
x,res,_,_=np.linalg.lstsq(np.array(F),np.array(W),rcond=None); S=np.zeros((4,4))
for (i,j),y in zip(SP,x): S[i,j]=S[j,i]=y
g=np.linalg.inv(G); c=(S*g).sum()/(g*g).sum(); print('the law that is left: S is the metric of the lengths times a number, miss %.1e'%(abs(S-c*g).max()/abs(S).max()))
# the solutions without a first order law: how do they go for long waves?
u,s,vt=np.linalg.svd(N[:nL]); pure=N@vt[1:].T; print('solutions without a first order law',pure.shape[1],', their first order part %.0e'%abs(pure[:nL]).max()); full=N@vt[0]
from math import factorial
keys=list(Q.items()); hs=[(lambda m:m+m.T)(rng.normal(size=(4,4))) for _ in range(3)]; k1,k2=rng.normal(size=4),rng.normal(size=4); ks=[k1,k2,-k1-k2]
def cubic(c,t):
    tot=0j; Z=[[np.array(v)@h@np.array(v)*np.exp(.5j*t*np.dot(k,v)) for v in V] for h,k in zip(hs,ks)]
    for q,i in keys:
        if abs(c[nL+i])<1e-12: continue
        for p in set(itertools.permutations(q)): 
            for m in ((0,1,2),(0,2,1),(1,0,2),(1,2,0),(2,0,1),(2,1,0)): tot+=c[nL+i]*Z[m[0]][p[0][0]]*Z[m[1]][p[1][0]]*Z[m[2]][p[2][0]]*np.exp(1j*t*(np.dot(ks[m[0]],p[0][1])+np.dot(ks[m[1]],p[1][1])+np.dot(ks[m[2]],p[2][1])))/6
    return tot
for name,cs in (('the law that is left',[full]),('the others',[pure[:,i] for i in range(pure.shape[1])])):
    for c in cs: a=[abs(cubic(c/np.linalg.norm(c[nL:]),t)) for t in (.2,.1,.05)]; print(name,': size for waves of 0.2, 0.1, 0.05:',['%.2e'%y for y in a],'; power of k',round(float(np.log2(a[1]/a[2])),2) if a[2]>1e-13 else 'none')
