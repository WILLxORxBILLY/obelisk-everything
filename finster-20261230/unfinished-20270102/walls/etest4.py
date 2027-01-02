"""largest (tr EE' - xi xi')/(S - 4 rootD) over real U, for many kinds of points"""
import os; os.environ['KAPPA']='.1'; os.environ['OMP_NUM_THREADS']='1'; import sys; mode=sys.argv[1]; seed=int(sys.argv[2]); sys.argv=['x']; from real import *
r=np.random.default_rng(seed); n=12000
def types(m):
    if mode=='near': e=10.**r.uniform(-3.5,-1.2,m); w=W0+e*r.normal(size=m); s,k=e*r.random(m),e*r.random(m)*r.choice([0,.3,1],m); 
    else: a=real(r,m,0.) if False else None; w=r.random(m); s,k=.7*r.random(m)**1.5,.7*r.random(m)**1.5*r.choice([0,1],m)
    def bad(t): S2=1-2*t*t*(s*s+k*k); s0=np.sqrt(np.maximum(S2,0))/2; return (S2<0)|(t*k>s0-w/2)|(t*s>s0+w/2)
    t=np.ones(m)
    for _ in range(60): t=np.where(bad(t),t*.9,t)
    ok=~bad(t); s,k=s*t,k*t; s0=np.sqrt(np.maximum(1-2*s*s-2*k*k,0))/2; return w,s,k,s0,ok
A=types(n); B=types(n); ok=A[4]&B[4]; A=[a[ok] for a in A]; B=[b[ok] for b in B]; n=ok.sum()
lam=np.concatenate([np.stack([w/2+s0+s,w/2+s0-s,w/2-s0+k,w/2-s0-k],1) for w,s,k,s0,_ in (A,B)]); w_=np.r_[A[0],B[0]]; X=lam-w_[:,None]/2; t3=(X**3).sum(1); Ev=X*X-.25-t3[:,None]*X; xi=np.r_[2*A[3]*(A[1]+A[2]),2*B[3]*(B[1]+B[2])]; dl=np.r_[A[1]-A[2],B[1]-B[2]]; i=np.arange(n); j=i+n; q4=4*np.abs(lam[i].prod(1)*lam[j].prod(1))**.25; ne=np.sqrt((Ev**2).sum(1))
SG=float(os.environ.get('SG','1')); p_=np.r_[A[1]+A[2],B[1]+B[2]]; P,Q,d,e,x,y=p_[i],p_[j],dl[i],dl[j],xi[i],xi[j]; de=np.abs(d*e); CORR=de*(P+Q)+2*(P*np.abs(d)*y+Q*np.abs(e)*x)+de*(3*P*P+3*Q*Q+5*P*Q+de); SC=np.maximum(ne[i]*ne[j],1e-30)
def g_(v): return (SG*v['R']-(x*y+(v['t']-w_[i]*w_[j])*d*e+CORR))/SC
def f(U): v=inv(lam,Ev,i,j,U); return g_(v),v
U,P1,P2=blk(r,n); k=r.random(n)<.35; U[k]=rnd(r,k.sum()); k=r.random(n)<.35; U[k]=rot(r,np.eye(4)[np.argsort(r.random((k.sum(),4)),1)].astype(complex),r.choice([0,1e-3,.03,.3],k.sum())); g,_=f(U); st=np.full(n,.4)
for it in range(150): W=rot(r,U,st); h,_=f(W); k=h>g; U[k]=W[k]; g[k]=h[k]; st=np.clip(np.where(k,st*1.4,st*.85),1e-6,1.)
ex=inv(lam,Ev,i,j,U,True); g=g_(ex); o=np.argsort(-g)[:6]; print(mode,'pairs',n,'sign',SG,'largest (left-right)/|E||E|: %.4f  (99%%: %.4f)'%(g.max(),np.quantile(g,.99)))
for a in o: print('  C %.3f w %.3f %.3f xi %.4f %.4f dl %+.4f %+.4f S %.4f S-4rD %.2e  EE %.2e xixi %.2e |E||E| %.2e t %.3f'%(g[a],w_[i[a]],w_[j[a]],xi[i[a]],xi[j[a]],dl[i[a]],dl[j[a]],ex['S'][a],ex['S'][a]-q4[a],ex['R'][a],xi[i[a]]*xi[j[a]],ne[i[a]]*ne[j[a]],ex['t'][a]))
