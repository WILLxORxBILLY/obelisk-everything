"""adversary in cube coordinates t=(w, y, e): dl = e*dmax(w,sign e), m2 = mm*y^4 with mm = the largest m2 for (w,dl).  All edges of the space of points are faces of the cube."""
import numpy as np
W0=.5**.5
def fromcube(t):
    w,y,e=t[:,0],t[:,1],t[:,2]; q=np.sqrt(np.maximum(6-2*w*w,0)); P=(1-w*w)/2; rp=np.sqrt(np.maximum(P,0)); dl=np.where(e>0,e*np.minimum((q+2*w)/6,rp),e*np.minimum((q-2*w)/6,rp)); up=P+w*dl-dl*dl; lo=np.abs(dl)*np.sqrt(np.maximum(1-2*dl*dl,0)); mm=np.maximum(up-lo,0)/2; return w,up-2*mm*y**4,dl
def tocube(w,xi,dl):
    q=np.sqrt(np.maximum(6-2*w*w,0)); P=(1-w*w)/2; rp=np.sqrt(np.maximum(P,0)); e=np.where(dl>0,dl/np.maximum(np.minimum((q+2*w)/6,rp),1e-12),dl/np.maximum(np.minimum((q-2*w)/6,rp),1e-12)); up=P+w*dl-dl*dl; lo=np.abs(dl)*np.sqrt(np.maximum(1-2*dl*dl,0)); mm=np.maximum(up-lo,1e-15)/2; return np.c_[w,np.clip((up-xi)/2/mm,0,1)**.25,np.clip(e,-1,1)]
def cube(r,n):
    u=r.random(n); w=np.where(u<.1,0,np.where(u<.12,1,np.where(u<.3,np.clip(W0+.1*r.normal(size=n),0,1),r.random(n)))); u=r.random(n); y=np.where(u<.08,0,np.where(u<.2,1,r.random(n))); u=r.random(n); e=np.where(u<.15,0,np.where(u<.2,1,np.where(u<.25,-1,r.uniform(-1,1,n)*r.choice([.2,1],n)))); return np.c_[w,y,e]
def descend(S,z,r,n0,m,its,start,F,hard=None,sgs=(1,-1),mind=2e-3):
    pt,forced,dist=F; a=cube(r,n0); b=cube(r,n0)
    if start==1: b=np.clip(a+r.choice([0,.003,.02,.08],n0)[:,None]*r.normal(size=(n0,3)),[0,0,-1],[1,1,1])
    if start==2: h=hard[r.integers(0,len(hard),n0)]; a=tocube(h[:,1],h[:,3],h[:,5]); b=tocube(h[:,2],h[:,4],h[:,6]); j=r.normal(size=(n0,6))*r.choice([0,.01,.05],n0)[:,None]; a=a+j[:,:3]; b=b+j[:,3:]
    u=np.where(r.random(n0)<(.6 if start==1 else .15),1.,r.random(n0)**r.choice([1,3],n0)); u=np.where(r.random(n0)<.4,0,u); L=np.array([0,0,-1,0,0,-1,0.]); U=np.ones(7)
    def ev(x,sg):
        x=np.clip(x,L,U); l=len(x); p=fromcube(x[:,:3]); q=fromcube(x[:,3:6]); D=pt(*[np.r_[c,d] for c,d in zip(p,q)]); i=np.arange(l); j=i+l; lo=4*np.maximum(D['m1'][i]*D['m1'][j]*D['m2'][i]*D['m2'][j],0)**.25; hi=np.sqrt((1+D['w'][i]**2)*(1+D['w'][j]**2)); s=(lo+x[:,6]*(hi-lo))[:,None]
        c=S.forms(z,D,i,j); g=forced(c,D,i,j,s,sg)[3][:,0]; d=dist(D,i,j,s,sg)[:,0]; return x,np.where(d<mind,9,g/np.maximum(d,1e-9)),np.c_[np.full(l,sg),D['w'][i],D['w'][j],D['xi'][i],D['xi'][j],D['dl'][i],D['dl'][j],s[:,0]]
    out=[]
    for sg in sgs:
        X,v,o=ev(np.c_[a,b,u],sg); k=r.integers(0,n0,(m,4)); k=np.unique(k[np.arange(m),v[k].argmin(1)]); X,v,o=X[k],v[k],o[k]; st=np.full(len(X),.05); mid=[]
        for it in range(its):
            Y,w,t=ev(X+st[:,None]*r.normal(size=X.shape)*(r.random(X.shape)<.5),sg); g=w<v; X[g],v[g],o[g]=Y[g],w[g],t[g]; st=np.clip(np.where(g,st*1.5,st*.87),3e-4,.15)
            if it==its//3: mid=np.c_[o,v]
        out+=[np.c_[o,v],mid]
    return np.concatenate(out)
if __name__=='__main__':
    import sys,time,pickle; from search import *
    P=pickle.load(open(sys.argv[1],'rb')); S=Sys(P['desc'],False); r=np.random.default_rng(int(sys.argv[2]) if len(sys.argv)>2 else 0); t=time.time()
    for rep in range(3):
        for start in (0,1): o=descend(S,P['z'],r,20000,4000,60,start,(pt,forced,dist)); o=o[np.argsort(o[:,8])]; print('start',start,'below 0:',(o[:,8]<0).sum(),'below delta/3:',(o[:,8]<P['dl']/3).sum(),'worst +/-: %.5f %.5f'%(o[o[:,0]>0,8].min(),o[o[:,0]<0,8].min()),'t %.0f'%(time.time()-t),o[0].round(3),flush=True)
