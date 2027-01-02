"""Independent numerical check of FOUR.md. Needs numpy. About a minute.
Every printed "slack" must be >= 0 (up to rounding, about 1e-10)."""
import numpy as np
rng=np.random.default_rng(2026)
# ---------- 1. the pair inequality  a2b2a2'b2' <= r1r4, r2r3 <= a1b1a1'b1'
def spec(b):
    a=np.sort(rng.exponential(1.5,(b,2)),1)[:,::-1]; c=np.sort(rng.exponential(1.2,(b,2)),1)[:,::-1]
    q=rng.random(b); a=np.where((q<.2)[:,None],a.mean(1,keepdims=True),a); c=np.where((q>.85)[:,None],c.mean(1,keepdims=True),c); z=rng.random(b)<.1; c[z,1]=0
    return np.concatenate([a,-c],1)+0.0
def haar(b,n=4): return np.linalg.qr(rng.normal(size=(b,n,n))+1j*rng.normal(size=(b,n,n)))[0]
def moduli(x,y,u): return np.sort(np.abs(np.linalg.eigvals(x[:,:,None]*np.einsum('bia,ba,bja->bij',u,y,u.conj()))),1)[:,::-1]
def slack(x,y,u):
    r=moduli(x,y,u); top=np.log(x[:,0]*x[:,2]*y[:,0]*y[:,2]); bot=np.log(x[:,1]*x[:,3]*y[:,1]*y[:,3]+1e-300); g=np.log(np.stack([r[:,0]*r[:,3],r[:,1]*r[:,2]])+1e-300)
    return np.minimum(top-g.max(0),np.where(bot>-40,g.min(0)-bot,9.))
x,y,u=spec(200000),spec(200000),haar(200000); print('1. pair inequality, 200,000 random pairs, least slack (log): %.4f'%slack(x,y,u).min())
b=2500; x,y,u=spec(b)+[1e-3,1e-3,-1e-3,-1e-3],spec(b)+[1e-3,1e-3,-1e-3,-1e-3],haar(b); F=slack(x,y,u); st=np.full(b,.3)
for _ in range(260):
    def mv(v):
        w=v*np.exp(st[:,None]*rng.normal(size=v.shape)*(rng.random((b,1))<.5)); a=np.sort(np.abs(w[:,:2]),1)[:,::-1]; c=np.sort(np.abs(w[:,2:]),1)[:,::-1]; return np.concatenate([a,-c],1)
    x2,y2=mv(x),mv(y); u2=np.linalg.qr(u+(st*(rng.random(b)<.8))[:,None,None]*(rng.normal(size=u.shape)+1j*rng.normal(size=u.shape)))[0]; F2=slack(x2,y2,u2); w=F2<F; x[w]=x2[w];y[w]=y2[w];u[w]=u2[w];F[w]=F2[w]; st=np.where(w,st*1.4,st*.9).clip(1e-7,1)
print('   directed search, least slack: %.2e'%F.min())
# ---------- 2. the four lower bounds for L, for general pairs
x,y,u=spec(100000),spec(100000),haar(100000); N=x[:,:,None]*np.einsum('bia,ba,bja->bij',u,y,u.conj()); t=np.einsum('bii->b',N).real; q=np.einsum('bij,bji->b',N,N).real; r=np.abs(np.linalg.eigvals(N)); Mh=x[:,0]*x[:,2]*y[:,0]*y[:,2]+x[:,1]*x[:,3]*y[:,1]*y[:,3]; m=np.sqrt(np.abs(np.prod(x,1)*np.prod(y,1)))
for k in (0,1/8,1/7,1/6,1/4):
    al=(1+4*k)/6; L=(r*r).sum(1)-(.25-k)*r.sum(1)**2; n=(1+r.sum(1)**2); print('2. kappa %.4f: least slack of E0..E3'%k,[float('%.1e'%((L-e)/n).min()) for e in (al*(t*t+q)-2*(1-al)*Mh,3*al*q-2*(1-3*al)*Mh,16*k*m,k*t*t)])
# ---------- 3. the Euler-Lagrange condition
X_=np.array([[0,1],[1,0]],complex);Z_=np.diag([1,-1]).astype(complex);Y_=1j*X_@Z_;I2=np.eye(2)
G=np.array([np.kron(X_,I2),np.kron(Z_,I2),np.kron(Y_,X_),np.kron(Y_,Y_),np.kron(Y_,Z_)]); r2=2**.5
W=np.array([np.eye(4)+e*r2*g for g in G for e in (1,-1)])
def mats(a,V): Q=np.linalg.qr(V)[0]; return np.einsum('bia,ba,bja->bij',Q,a,Q.conj())
def all_(x):
    N=np.einsum('bij,wjk->bwik',x,W); t=np.einsum('bwii->bw',N).real; q=np.einsum('bwij,bwji->bw',N,N).real; r=np.abs(np.linalg.eigvals(N)); return t,q,r
def spec4(b): 
    a=rng.exponential(1.5,(b,2))+.2;c=rng.exponential(1.0,(b,2)); a=a-((a.sum(1)-c.sum(1)-4)/2)[:,None]; ok=a.min(1)>0; return np.concatenate([a,-c],1)[ok]
s2=2**.5
def parts(a,V):
    x=mats(a,V); t,q,r=all_(x); p=(a*a).sum(1); xi=np.einsum('bij,aji->ba',x,G).real; n=np.linalg.norm(xi,axis=1); nu=n/4
    Gu=np.einsum('ba,aij->bij',xi/n[:,None],G); z=x-np.eye(4)-nu[:,None,None]*Gu; z2=np.einsum('bij,bji->b',z,z).real; tau=np.einsum('bij,bjk,bki->b',z,z,Gu).real
    A1=a[:,:2].max(1);A2=a[:,:2].min(1);B1=(-a[:,2:]).max(1);B2=(-a[:,2:]).min(1); Mh=A1*B1+A2*B2; mu2=np.sqrt(np.maximum(A1*A2*B1*B2,0)); return x,t,q,r,p,n,nu,z2,tau,Mh,mu2
def test(a,V):
    x,t,q,r,p,n,nu,z2,tau,Mh,mu2=parts(a,V); k=1/8; M=Mh[:,None]; m=mu2[:,None]; L=(r*r).sum(2)-r.sum(2)**2/8
    E0=.25*(t*t+q)-1.5*M;E1=.75*q-.5*M;E2=2*m+0*t;E3=t*t/8; low=min((L-E).min() for E in (E0,E1,E2,E3))
    sg=(t-4)/(2*s2*n[:,None]); P1=.5+sg; Q=.5-sg; wt=min(P1.min(),Q.min())
    KA=(P1*E1+Q*E2).sum(1);KB=(P1*E1+Q*E0).sum(1);KC=(P1*E1+Q*E3).sum(1);K3=E3.sum(1)
    fA=45-3*nu**2+5.25*z2-2.5*Mh+10*mu2+12*s2*nu+3/s2*tau; fB=80+4*nu**2+7*z2-10*Mh+s2*tau; fC=55+nu**2+8*s2*nu+5.25*z2-2.5*Mh+3/s2*tau; f3=20+8*nu**2
    err=max(np.abs(u-v).max()/ (1+np.abs(u).max()) for u,v in ((KA,fA),(KB,fB),(KC,fC),(K3,f3)))
    bM=(2*nu**2-2+z2/2-Mh).min(); best=np.maximum.reduce([fA,fB,fC,f3])-68
    # weaker versions actually used in the proof
    gB=100-16*nu**2+2*z2+s2*tau; gC=68-4*(nu-s2)**2+4*z2+3/s2*tau; gA=50-8*nu**2+12*s2*nu+4*z2+3/s2*tau+10*mu2; g=np.maximum.reduce([gA,gB,gC,f3])-68
    return low,wt,err,bM,best.min(),g,(L.mean(1)-6.8).min()
def rand(b):
    a=spec4(b); V=rng.normal(size=(len(a),4,4))+1j*rng.normal(size=(len(a),4,4)); k=len(a)//2; ev,Q=np.linalg.eigh(W[rng.integers(0,10)]); V[:k]=Q[:,::-1]+rng.choice([.03,.1,.3,.7],size=(k,1,1))*V[:k]
    j=len(a)//4; a[:j]=np.array([1+s2,1+s2,1-s2,1-s2])+rng.choice([.03,.1,.3],size=(j,1))*rng.normal(size=(j,4)); a[:j]=np.where(np.arange(4)<2,np.abs(a[:j]),-np.abs(a[:j])); a[:j,:2]-=((a[:j].sum(1)-4)/2)[:,None]; ok=a[:,:2].min(1)>0; return a[ok],V[ok]

R=[];n=0
for _ in range(8): a,V=rand(20000); o=test(a,V); R.append([o[0],o[1],-o[2],o[3],o[5].min(),o[6]]); n+=len(a)
R=np.min(R,0); print('3. kappa 1/8,',n,'points: bounds hold %.1e | weights >= %.1e | error of the four sums %.1e | Mhat bound %.1e | cases - 68 >= %.4f | ell - V >= %.4f'%(R[0],R[1],-R[2],R[3],R[4],R[5]))
a,V=rand(20000); x,t,q,r,p,n_,nu,z2,tau,Mh,mu2=parts(a,V); L=(r*r).sum(2)+r.sum(2)**2/8; print('   kappa 3/8: identity error %.1e | ell - 14 >= %.4f'%(np.abs((q+t*t/8).sum(1)-140-14*z2).max(),(L.mean(1)-14).min()))
a,V=rand(5000); f=test(a,V)[5]; st=np.full(len(a),.2)
for _ in range(200):
    b=len(a); a2=a+st[:,None]*rng.normal(size=a.shape)*np.maximum(.3,np.abs(a))*(rng.random((b,1))<.6); a2=np.where(np.arange(4)<2,np.abs(a2),-np.abs(a2)); a2[:,:2]-=((a2.sum(1)-4)/2)[:,None]; ok=a2[:,:2].min(1)>0; a2=np.where(ok[:,None],a2,a); V2=np.linalg.qr(V+(st*(rng.random(b)<.7))[:,None,None]*(rng.normal(size=V.shape)+1j*rng.normal(size=V.shape)))[0]
    g=test(a2,V2)[5]; w=g<f; a[w]=a2[w];V[w]=V2[w];f[w]=g[w]; st=np.where(w,st*1.3,st*.92).clip(1e-6,1)
i=f.argmin(); print('   directed search on the cases: least value %.1e, at eigenvalues'%f[i],a[i].round(3),'(the words are 2.414, 2.414, -0.414, -0.414)')
