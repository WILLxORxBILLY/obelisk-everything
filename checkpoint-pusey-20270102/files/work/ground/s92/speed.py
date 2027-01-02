import numpy as np, time
rng=np.random.default_rng(219)
for k in (1,2,3):
    for g in (1/k,.8/k):
        a=rng.uniform(-np.pi,np.pi,(1000000,k)); a[:300000]*=.05; c=g*np.cos(a).sum(1); s=np.sqrt(1-c*c); ok=s>1e-6; v=np.sqrt(((g*np.sin(a[ok])/s[ok,None])**2).sum(1)); print(k,'g=%.3f'%g,'greatest speed %.6f'%v.max(),'bound g root k %.6f'%(g*np.sqrt(k)))
t0=time.time()
for how in ('0 then 1','1 then half the neighbours'):
    out=[]
    for T in (100,200,400):
        L=int(T*.72)+60; n=2*L+1; 
        a=np.zeros((n,n)); b=a.copy()
        if how=='0 then 1': b[L,L]=1
        else: a[L,L]=1; b[L-1,L]=b[L+1,L]=b[L,L-1]=b[L,L+1]=.5
        def nb(b):
            s=np.zeros_like(b); s[1:]+=b[:-1]; s[:-1]+=b[1:]; s[:,1:]+=b[:,:-1]; s[:,:-1]+=b[:,1:]; return s
        for t in range(1,T): a,b=b,.5*nb(b)-a
        r=np.abs(b[L,L:])+0; m=np.abs(b).max(); d=np.abs(np.diagonal(b)[L:]); out.append((T,'row last>1/1000: +%.1f'%(np.flatnonzero(r>m/1000)[-1]-T/2**.5),'slant: +%.1f'%(np.flatnonzero(d>m/1000)[-1]*2**.5-T/2**.5)))
    print(how,out)
print(time.time()-t0)
