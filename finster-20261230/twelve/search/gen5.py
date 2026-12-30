"""search with the eigenvalues of every point pulled to given values first (weight PE), then set free.  usage: gen5.py seed k secs mode"""
import sys,time; import gen3; from gen3 import *
def fg5(p,m,k,ep,E0,PE,freew):
    q=p.reshape(m,17); x=(q[:,:16]@BT).reshape(m,4,4); u=q[:,16] if freew else np.ones(m); w=u*u; W=w.sum(); c=w/W; t=np.einsum('nii->n',x).real; tb=(c@t)/4
    if tb<.1: return 1e3,np.zeros_like(p)
    i,j=np.triu_indices(m); P=x[i]@x[j]; l,V=np.linalg.eig(P); al=np.sqrt(np.abs(l)**2+ep*ep); S=al.sum(1); f=(al*al).sum(1)-(.25-k)*S*S; mu=np.where(i==j,1.,2.)*c[i]*c[j]; tot=mu@f; d=(2-2*(.25-k)*S[:,None]/al)*l.conj()
    try: Vi=np.linalg.inv(V)
    except np.linalg.LinAlgError: return 1e3,np.zeros_like(p)
    H=((V*d[:,None,:])@Vi)*mu[:,None,None]; g=np.zeros((m,4,4),complex); np.add.at(g,i,x[j]@H); np.add.at(g,j,H@x[i]); g=(g+g.conj().transpose(0,2,1))/2; F=tot/tb**4; g=g/tb**4-4*F/tb*(c/4)[:,None,None]*np.eye(4)
    h=np.where(i==j,.5,1.); gc=2*(np.bincount(i,h*c[j]*f,m)+np.bincount(j,h*c[i]*f,m)); gc=gc/tb**4-4*F/tb*t/4; gu=(gc-gc@c)/W*2*u if freew else 0*u
    e,Q=np.linalg.eigh(x)
    if PE>0: de=(e-E0)*PE/m; F+=((e-E0)**2).sum()*PE/m; 
    else: de=np.zeros_like(e)
    lo=np.minimum(e[:,2],0); hi=np.maximum(e[:,1],0); F+=100.*(lo@lo+hi@hi)/m; de=de.copy(); de[:,2]+=100./m*lo; de[:,1]+=100./m*hi; g=g+2*(Q*de[:,None,:])@Q.conj().transpose(0,2,1)
    return F,np.c_[(g.reshape(m,16)@BT.conj().T).real,gu].ravel()
def ST5(p,m,freew=True):
    q=p.reshape(m,17).copy(); 
    if not freew: q[:,16]=1
    return gen3.ST(q.ravel(),m)
def start(E0):
    P=[]
    for e in E0: U=np.linalg.qr(r.normal(size=(4,4))+1j*r.normal(size=(4,4)))[0]; P.append((U*e)@U.conj().T)
    return np.c_[vec(np.array(P)),np.ones(len(E0))].ravel()
def search(E0,k,polish=True):
    E0=np.sort(np.array(E0),1); m=len(E0); p=start(E0); M=lambda *a,it: minimize(fg5,p,args=(m,k)+a,jac=True,method='L-BFGS-B',options=dict(maxiter=it)).x
    for ep,it in ((2.,40),(.7,60),(.2,80),(.05,80)): p=M(ep,E0,20.,False,it=it)
    v0=ST5(p,m,False); 
    if polish:
        for ep,it in ((.05,80),(.015,120),(.004,150)): p=M(ep,E0,0.,True,it=it)
    return v0,ST5(p,m,True)
side=lambda s2:[1+s2**.5]*2+[1-s2**.5]*2
if __name__=='__main__':
    k=float(sys.argv[2]); mode=sys.argv[4]; t0=time.time(); V=3.2+28.8*k; res=[]
    while time.time()-t0<float(sys.argv[3]):
        if mode=='ten': E0=[side(2.)]*10
        elif mode=='sixteen': E0=[side(2.5)]*16
        else:
            n=[int(x) for x in mode.split(',')]; TY=[[3.2,2.7,-.95,-.95],[2.804,2.024,-.001,-.828],[2.,2.,0,0],[2.528,2.047,-.013,-.561]]; E0=sum(([TY[a]]*n[a] for a in range(4)),[])
        a,b=search(E0,k); res.append((b[0]+k*b[1]-V,a[0]+k*a[1]-V,b[0],b[1],(b[3]>1e-3).sum())); 
        if res[-1][0]<=min(z[0] for z in res): np.savez('g5_%s_%g_%s.npz'%(mode,k,sys.argv[1]),x=b[2],c=b[3])
    res.sort(); print(mode,'k %.4f runs %d best-words %+.5f (before polish %+.4f) causal %.4f size %.3f points %d'%(k,len(res),*res[0]),'next',np.round([z[0] for z in res[1:7]],4))
