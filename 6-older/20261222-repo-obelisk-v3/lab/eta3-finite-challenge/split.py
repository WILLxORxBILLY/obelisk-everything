from search import *
# Different parameterization: analytic derivative through complex Gram-Schmidt.
@lru_cache(maxsize=1)
def gs(key):
 x=np.array(key);z,g=unpack(x);a,b=z.T;da,db=dq.transpose(1,0,2) if False else (dq[:,:,0],dq[:,:,1]);norm=np.linalg.norm;u=a/norm(a);du=(da-(da@u.conj()).real[:,None]*u)/norm(a);c=u.conj()@b;v=b-c*u;dc=du.conj()@b+db@u.conj();dv=db-c*du-dc[:,None]*u;nv=norm(v);v=v/nv;dv=(dv-(dv@v.conj()).real[:,None]*v)/nv;q=np.stack((u,v),axis=-1);dqq=np.stack((du,dv),axis=-1).reshape(19,8);J=np.c_[dqq.real,dqq.imag,dg[:,1:]];f,df,_,__,w,dw=fe(pack(q,g));return f,J@df,w,dw@J.T,q
if __name__=='__main__':
 T=np.load(D/'seed.npz')['T'];u=np.linalg.eigh(T)[1][:,[2,0]];evg=lambda x:gs(tuple(x));
 for name,m,h,n in [('active',.001,.15,28),('floating',0,0,28),('strong',.01,.3,16)]:
  best=-1;target=np.r_[np.full(4,m+(1e-8 if m else 0)),np.full(3,h+(1e-8 if h else 0)),0];
  for j in range(n):
   ix=(1,0,2,1)[j%4];g=np.array([0.,1.5,3.]);g=np.insert(g,ix,g[ix]);sep=rng.uniform(max(h,.05),.9);g[ix:ix+2]=[[0,sep],[1.5-sep/2,1.5+sep/2],[3-sep,3]][ix];q=np.insert(u,ix,u[ix],axis=0);t=rng.uniform(.2,1.36);q[ix]*=np.cos(t);q[ix+1]*=np.sin(t)*np.exp(1j*rng.uniform(0,6));q+=rng.uniform(.001,.08)*(rng.normal(size=(4,2))+1j*rng.normal(size=(4,2)));x=pack(q,g) if j%5 else init(0);r=minimize(lambda x:evg(x)[:2],x,jac=True,method='SLSQP',constraints=[dict(type='ineq',fun=lambda x:evg(x)[2]-target,jac=lambda x:evg(x)[3])],options={'ftol':1e-14,'maxiter':250});q=evg(r.x)[4];g=np.sort(np.clip(unpack(r.x)[1],0,3));f,_,_,_,w,_=fe(pack(q,g));ok=np.all(w>=np.r_[np.full(4,m),np.full(3,h),0]-1e-12);print(json.dumps(dict(group=name,j=j,score=-f,success=bool(r.success),feasible=bool(ok),it=r.nit)),flush=True);
   if ok and -f>best:best=-f;np.savez(D/('split_'+name+'.npz'),g=g,q=q,score=-f)
