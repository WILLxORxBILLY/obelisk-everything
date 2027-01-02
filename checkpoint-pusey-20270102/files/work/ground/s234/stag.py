import numpy as np, itertools, time
src=open('/home/user/obelisk-everything/framework-20261223/checks/ThreeWaysScan.py',encoding='utf8').read(); exec(src[:src.index("print('1. and 2.')")]); exec(src[src.index("def null("):src.index("G2,V2=")])
row=lambda n:(n,[(i,i+1) for i in range(n-1)]); fork=lambda n:(n,[(i,i+1) for i in range(n-2)]+[(n-3,n-1)])
def arms(*k):
    e=[];m=1
    for a in k:
        p=0
        for _ in range(a): e.append((p,m)); p=m; m+=1
    return m,e
def stag(G,V):
    """classes of places by odd and even, that is a sign for each way; a class gives as many sums as the ways that keep the sign leave directions free"""
    n=len(G); c=0; tot=0
    for k in itertools.product((0,1),repeat=n):
        if any(k):
            keep=V[(V@np.array(k))%2==0]; f=n-(np.linalg.matrix_rank(keep) if len(keep) else 0); c+=f>0; tot+=f
    return c,tot,2**n-1
t0=time.time()
for nm,(n,e) in [('pair',row(2)),('row of 3',row(3)),('row of 4',row(4)),('row of 5',row(5)),('fork of 4',fork(4)),('fork of 5',fork(5)),('arms 1 2 2',arms(1,2,2)),('arms 1 2 3',arms(1,2,3)),('arms 1 2 4',arms(1,2,4))]:
    G,V=start(n,e); a,b,c=stag(G,V); K=np.column_stack([np.ones(len(V)),V]).astype(float); L=[2]+([3,4] if n<=4 else [3] if n<=6 else [])
    print(nm,len(V),'ways |',a,'of',c,'classes, sums',b,'| 1 + directions + staggered',1+n+b,'| all sums, L =',L,[sums(K,V,l) for l in L],'%.0fs'%(time.time()-t0),flush=True)
# rare acts of two by chance on the row of three, signs read
G,V=start(3,row(3)[1]); F=V@G@V.T; N=12; C=V@np.linalg.cholesky(G/2.); P=[(a,b) for a in range(N) for b in range(a)]
kinds={-2:0,-1:1,0:2}; M=[np.zeros((N,N)) for _ in range(3)]
for (a,b),(c,d) in itertools.combinations(P,2):
    if (V[a]+V[b]==V[c]+V[d]).all():
        u=np.zeros(N); u[[a,b]]+=1; u[[c,d]]-=1; M[kinds[int(F[a,b])]]+=np.outer(u,u)
def damp(r,dirs,k=.01):
    J=-sum(x*m for x,m in zip(r,M)); o=[]
    for q in dirs:
        q=k*np.array(q,float)/np.linalg.norm(q); w=1j*np.log(np.linalg.eigvals(np.exp(-1j*(C@q))[:,None]*(np.eye(N)+J))); s=[z for z in w if abs(abs(z.real)/k-3**-.5)<.02]; z=min(s,key=lambda z:abs(z.imag)); fl=sorted(-y.imag/k**2 for y in w if abs(y.real)/k<.1 and -y.imag/k**2<20)
        o.append((round(abs(z.real)/k,4),round(-z.imag/k**2,4),np.round(fl[:2],3).tolist()))
    return o
lk=C/np.linalg.norm(C,axis=1)[:,None]
cube=next(lk[a]+lk[b] for a in range(12) for b in range(a) if abs(lk[a]@lk[b])<1e-9); tri=next(lk[a]+lk[b]+lk[c] for a in range(12) for b in range(a) for c in range(b) if all(abs(lk[i]@lk[j]-.5)<1e-9 for i,j in ((a,b),(b,c),(a,c)))); D=[cube,lk[0],tri,(1,2,3)]
# the two sorts of push: rates
Q=lk[:,:,None]*lk[:,None,:]; 
for nm,r in (('head on',(1,0,0)),('at 120 degrees',(0,1,0)),('at right angles',(0,0,1))):
    w=np.linalg.eigvalsh(sum(x*m for x,m in zip(r,M))); B=(Q-np.eye(3)/3).reshape(12,9); X=np.linalg.svd(B,full_matrices=False)[0][:,:5]; print(nm,'rates of the five push sorts',np.round(np.linalg.eigvalsh(X.T@sum(x*m for x,m in zip(r,M))@X),3))
print('head on .02, 120 .0336:',damp((.02,.0336,0),D)); print('with .01 at right angles, 120 .0452:',damp((.02,.0452,.01),D)); print('all alike .01:',damp((.01,.01,.01),D)); print('head on only .01:',damp((.01,0,0),D))
