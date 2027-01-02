"""Is there ANY small change of the string that survives, in a wide family that splits correctly at every cut?
Changes: F = 1 + sum_k a_k phi_k, with phi_k built from chord variables u so that phi(N) -> phi(left)+phi(right) on every cut.
  single chords: (u(1-u))^k ;  crossing pairs X,Y: ((1-uX)(1-uY))^k and that times (uX+uY).
On states the string does not have (null directions V of its table K0), the change must be >= 0:  V' K1(a) V >= 0.
We maximise the smallest eigenvalue over all directions a.  If the best is below zero, the string is isolated in the family."""
from six import *
from scipy.optimize import minimize
import itertools,sys
def chords():
    o=np.ones_like(Y); zero=0*Y
    X={(0,1):(lin(W,zero),1),(0,2):(lin(o,zero),1),(1,2):(lin(1-W,zero),1),(0,3):(lin(o,zero),0),(1,3):(lin(o,-W),0),(2,3):(lin(o,-o),0),(0,4):(lin(1/Y,zero),0),(1,4):(lin(1/Y,-W),0),(2,4):(lin(1/Y,-o),0),(3,4):(lin(1/Y-1,zero),0)}
    one=(lin(o,zero),0); x=lambda i,j:(X[tuple(sorted((i%6,j%6)))] if 5 not in (i%6,j%6) else one); U={}
    for i in range(6):
        for j in range(i+2,6):
            if i==0 and j==5: continue
            n1,n2,d1,d2=x(i-1,j),x(i,j-1),x(i,j),x(i-1,j-1); u=mul(mul(n1[0],n2[0]),inv(mul(d1[0],d2[0]))); p=n1[1]+n2[1]-d1[1]-d2[1]
            if p>0: u=np.concatenate([np.zeros(Y.shape+(p,)),u[...,:NZ-p]],-1)
            U[i,j]=u
    return U
def pw(p,k): r=lin(np.ones_like(Y),0*Y); 
def ipow(p,k):
    r=lin(np.ones_like(Y),0*Y)
    for _ in range(k): r=mul(r,p)
    return r
def family():
    U=chords(); om={c:-u for c,u in U.items()}
    for c in om: om[c]=om[c].copy(); om[c][...,0]+=1
    # u-equations: 1-u_X = prod of u_Y over chords Y crossing X  (sanity check of the variables)
    cross=lambda a,b:(a[0]<b[0]<a[1]<b[1]) or (b[0]<a[0]<b[1]<a[1]); err=0
    for c in U:
        p=lin(np.ones_like(Y),0*Y)
        for d in U:
            if cross(c,d): p=mul(p,U[d])
        err=max(err,abs(p-om[c]).max())
    out={}
    for k in (1,2,3): out['chord^%d'%k]=sum(ipow(mul(U[c],om[c]),k) for c in U)
    P=[(c,d) for c,d in itertools.combinations(U,2) if cross(c,d)]
    for k in (1,2,3): out['pair^%d'%k]=sum(ipow(mul(om[c],om[d]),k) for c,d in P)
    out['pair*sum']=sum(mul(mul(om[c],om[d]),U[c]+U[d]) for c,d in P); out['pair*prod']=sum(mul(mul(om[c],om[d]),mul(U[c],U[d])) for c,d in P)
    return out,err
fam,err=family(); names=list(fam); print('chord variables obey their equations, error %.0e'%err)
rng=np.random.default_rng(5)
blocks=[]
for n,m in ((2,40),(3,64)):
    C=configs(4,n,rng,m); K0=table(n,C,lin(np.ones_like(Y),0*Y)); d=np.sqrt(np.diag(K0)); K0=K0/np.outer(d,d); w,V=np.linalg.eigh(K0); N=V[:,w<1e-10*w[-1]]; print('level',n,'string states',m-N.shape[1],' null directions',N.shape[1])
    blocks.append([N.T@(table(n,C,fam[k])/np.outer(d,d))@N for k in names])
B=[np.array(b) for b in blocks]; sc=np.array([max(np.linalg.norm(b[k],2) for b in B) for k in range(len(names))]); B=[b/sc[:,None,None] for b in B]
for k,nm in enumerate(names): print('  %-10s alone, + / - : smallest eigenvalue %s'%(nm,' / '.join('%+.1e'%min(np.linalg.eigvalsh(s*b[k])[0] for b in B) for s in (1,-1))))
Fm=np.array([fam[k].ravel()/s_ for k,s_ in zip(names,sc)]); G=np.array([[sum((x[i]*x[j]).sum() for x in B) for j in range(len(names))] for i in range(len(names))])
gw_,gv=np.linalg.eigh(G); dep=gv[:,gw_<1e-12*gw_[-1]]; print('mixtures with no effect at all:',dep.shape[1],'; the change itself is then',['%.0e'%(abs(dep[:,k]@Fm).max()/abs(Fm).max()) for k in range(dep.shape[1])],'(0 = it is the same theory written twice)')
# certificate: a strictly positive rho on the null directions with tr(rho M_k)=0 for every k.  Then no mixture can be >= 0 unless it does nothing.
ind=gv[:,gw_>=1e-12*gw_[-1]]; M=[[np.tensordot(ind[:,j],x,1) for x in B] for j in range(ind.shape[1])]
sizes=[x.shape[1] for x in B]; flat=np.array([np.concatenate([x.ravel() for x in m]) for m in M]); Q,_=np.linalg.qr(flat.T)
def split(v): o=[];p=0
def proj(v): return v-Q@(Q.T@v)
def cut(v,fl):
    o=[];p=0;lo=1e9
    for n in sizes:
        A=v[p:p+n*n].reshape(n,n); A=(A+A.T)/2; w,U=np.linalg.eigh(A); lo=min(lo,w[0]); o.append((U*np.maximum(w,fl))@U.T); p+=n*n
    return np.concatenate([x.ravel() for x in o]),lo
v=np.concatenate([np.eye(n).ravel() for n in sizes]); 
for it in range(20000):
    v=proj(v); c,lo=cut(v,2e-3)
    if lo>1e-3: break
    v=c
tr=np.concatenate([np.eye(n).ravel() for n in sizes])@v
print('certificate: smallest eigenvalue of rho %.2e (trace %.1f), largest |tr(rho M_k)| %.0e, steps %d'%(lo,tr,abs(flat@v).max(),it),'-> isolated' if lo>1e-4 else '-> not found')

# maximum-entropy law:  minimise  ln Tr exp(sum l_k M_k)  over l.  The minimum exists exactly when no change survives (convex duality).
def Z(l):
    t=0;g_=np.zeros(len(l))
    for b in range(len(B)):
        A=sum(l[k]*M[k][b] for k in range(len(l))); w,U=np.linalg.eigh((A+A.T)/2); t=t+[0][0]; W.append((w,U,b))
    mx=max(w.max() for w,_,_ in W); z=sum(np.exp(w-mx).sum() for w,_,_ in W); rho=[(U*(np.exp(w-mx)/z))@U.T for w,U,_ in W]
    g_=np.array([sum((rho[i]*M[k][i]).sum() for i in range(len(B))) for k in range(len(l))]); W.clear(); return mx+np.log(z),g_
W=[]; r=minimize(Z,np.zeros(len(M)),jac=True,method='BFGS',options=dict(maxiter=3000,gtol=1e-9)); 
n_=sum(sizes); print('maximum-entropy unbiased law: entropy %.4f bits of at most log2(%d) = %.4f ; bias left %.0e ; size of the multipliers %.1e'%(r.fun/np.log(2),n_,np.log2(n_),abs(r.jac).max(),np.linalg.norm(r.x)))
A=[sum(r.x[k]*M[k][b] for k in range(len(M))) for b in range(len(B))]; print('   smallest weight it gives to any missing direction: %.1e'%min(np.exp(np.linalg.eigvalsh(a)-r.fun).min() for a in A))
