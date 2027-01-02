import itertools, math, sys, time, numpy as np; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep362')
t0=time.time()
def laws(d):
    """in changes of squares of lengths: to move a point x by w changes the square of the link b by 2 b.(w(x+b)-w(x)); whole numbers only, and no metric anywhere"""
    V=[v for v in itertools.product((0,1),repeat=d) if any(v)]; E={v:i for i,v in enumerate(V)}; pairs=set()
    for p in itertools.permutations(range(d)):
        v=[(0,)*d]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        e=[(E[tuple(np.subtract(v[j],v[i]))],v[i]) for i,j in itertools.combinations(range(d+1),2)]
        for (a,x),(b,y) in itertools.product(e,e): pairs.add((a,b,tuple(int(z) for z in np.subtract(y,x))))
    no={}; key=lambda a,b,o:min((a,b,o),(b,a,tuple(-x for x in o)))
    for q in sorted(pairs): no.setdefault(key(*q),len(no))
    rows={}
    for a,b,o in pairs:
        j=no[key(a,b,o)]
        for p,s in ((tuple(int(x) for x in np.add(o,V[b])),1),(o,-1)):
            for i in range(d):
                if V[b][i]: r=rows.setdefault((a,p,i),{}); r[j]=r.get(j,0)+s
    R=np.zeros((len(rows),len(no)),np.int64)
    for r,q in enumerate(rows.values()):
        for j,x in q.items(): R[r,j]=x
    return V,pairs,no,key,np.unique(R,axis=0)
def rank_mod(R,p=2147483629):
    A=R%p; r=0
    for c in range(A.shape[1]):
        n=np.nonzero(A[r:,c])[0]
        if len(n)==0: continue
        k=r+n[0]; A[[r,k]]=A[[k,r]]; A[r]=A[r]*pow(int(A[r,c]),-1,p)%p; o=np.nonzero(A[:,c])[0]; o=o[o!=r]; A[o]=(A[o]-A[o,c][:,None]*A[r]%p)%p; r+=1
        if r==len(A): break
    return r
for d in (2,3,4): V,pairs,no,key,R=laws(d); r=rank_mod(R.copy()); print(d,'directions: numbers to choose',len(no),', exact rank',r,', laws left',len(no)-r,round(time.time()-t0,1),flush=True)
V,pairs,no,key,R=laws(4); u,s,vt=np.linalg.svd(R.astype(float)); N=vt[len(no)-10:].T          # the ten laws
# 1. is Regge's law one of them? H from angles and areas, for the square and two skewed nets, in changes of squares
import NewtonScan as NS; rng=np.random.default_rng(1)
def vec(net):
    c=np.zeros(len(no)); Ae={}; Ge={}
    for (t,e,o),x in net.a.items(): Ae.setdefault(t,[]).append((e,o,x))
    for t,e,o,x in net.g: Ge.setdefault(t,{}); Ge[t][e,o]=Ge[t].get((e,o),0.)+x
    L=[np.linalg.norm(np.array(v)@net.M) for v in V]; seen={}
    for t in Ae:
        for a,oa,x in Ae[t]:
            for (b,ob),y in Ge[t].items(): q=(a,b,tuple(int(z) for z in np.subtract(ob,oa))); seen[q]=seen.get(q,0.)+x*y/(4*L[a]*L[b])
    far=max([abs(x) for q,x in seen.items() if q not in pairs]+[0.]); 
    for q,x in seen.items():
        if q in pairs: c[no[key(*q)]]=x
    return c,far
# 2. the ten laws as ten numbers S_pq: the energy of a long wave h under a law is e^{acmp} e^{bdnq} S_pq k_a k_b h_cd h_mn
eps=np.zeros((4,)*4)
for p in itertools.permutations(range(4)): eps[p]=round(np.linalg.det(np.eye(4)[list(p)]))
sp=[(i,j) for i in range(4) for j in range(i,4)]; F=[]; W=[]
for _ in range(60):
    k=rng.normal(size=4); k*=1e-3/np.linalg.norm(k); h=rng.normal(size=(4,4)); h=h+h.T; w=np.array([np.array(v)@h@np.array(v) for v in V]); z=w*np.array([np.exp(.5j*np.dot(k,v)) for v in V]); 
    q=np.zeros(len(no))
    for (a,b,o) in pairs: q[no[key(a,b,o)]]+=(np.conj(z[a])*z[b]*np.exp(1j*np.dot(k,o))).real
    W.append(q/1e-6); T=np.einsum('acmp,bdnq,a,b,cd,mn->pq',eps,eps,k,k,h,h)/1e-6; F.append([T[i,j]+(T[j,i] if i!=j else 0) for i,j in sp])
W,F=np.array(W),np.array(F); X,res,rk,_=np.linalg.lstsq(F,W@N,rcond=None); print('the ten laws as S: rank of the map',np.linalg.matrix_rank(X,tol=1e-6*np.abs(X).max()),'; misfit %.1e'%(np.abs(F@X-W@N).max()/np.abs(W@N).max()),round(time.time()-t0,1))
for name,net in (('square',NS.Net(np.eye(4))),('skewed',NS.Net(np.eye(4)+rng.uniform(-.15,.15,(4,4)))),('skewed',NS.Net(np.eye(4)+rng.uniform(-.15,.15,(4,4))))):
    c,far=vec(net); m=c-N@(N.T@c); s_=X@(N.T@c); Sm=np.zeros((4,4))
    for (i,j),x in zip(sp,s_): Sm[i,j]=Sm[j,i]=x
    g=net.M@net.M.T; r=Sm/g; print(name,': Regge law outside the ten %.1e'%(np.linalg.norm(m)/np.linalg.norm(c)),', outside one cell %.1e'%far,'; S over the metric of the net, least and most',round(r.min(),5) if name!='square' else np.round(np.diag(Sm),5).tolist(),round(r.max(),5) if name!='square' else '',round(time.time()-t0,1))
np.savez(S_:='/tmp/claude-0/s/503938981348/scratchpad/work/ground/p366/ten.npz',N=N,X=X)
# 3. turn the sign of time in S: waves
inv=np.linalg.inv(X)
def Hk(law,k):
    M=np.zeros((15,15),complex)
    for a,b,o in pairs: M[a,b]+=law[no[key(a,b,o)]]*np.exp(1j*np.dot(k,o))
    return M
for name,S in (('all four alike',np.eye(4)),('time with the other sign',np.diag([1,1,1,-1.]))):
    law=N@(inv@np.array([S[i,j] for i,j in sp])); q=.05; n=np.array([1,2,2])/3; o=[]
    for w in (0.,.5,.9,.99,1.,1.01,1.1,2.):
        v=np.sort(np.linalg.svd(Hk(law,np.append(q*n,w*q)),compute_uv=False))/q**2; o.append((w,int((v<1e-6).sum()),[float('%.2g'%x) for x in v[5:9]]))
    print(name,': (speed, not noticed, next four singular values / k^2)',o)
