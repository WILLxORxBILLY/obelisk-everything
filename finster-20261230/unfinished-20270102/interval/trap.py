"""A trap for the checker.  The price in the coefficient file is lowered by eps, so the inequality K <= L is false at many REAL pairs of 4x4 points.  Such pairs are found by descent over points and unitaries;
a box that holds one must be refused.   usage: trap.py k.txt eps seed starts exe"""
import numpy as np,subprocess,sys
fn,eps,seed,N=sys.argv[1],float(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]); exe=sys.argv[5] if len(sys.argv)>5 else './bulk_r'; r=np.random.default_rng(seed); L0=open(fn).read().split('\n'); h0=[float(x) for x in L0[0].split()]; KAP=h0[4]-eps
tf='trap_%d_%g.txt'%(seed,eps); open(tf,'w').write('\n'.join(['0 0 %r %r %r'%(h0[2],h0[3],KAP)]+L0[1:])); L=open(tf).read().split(); q=5; F=[]
for _ in range(8):
    m=int(L[q]); q+=1; e=np.array(L[q:q+3*m],int).reshape(m,3); q+=3*m; M=np.array(L[q:q+m*m],float).reshape(m,m); q+=m*m; F.append((e,M))
def feat(e,w,m,d): h=1-w*w-2*d*d+2*w*d-4*m; return h[:,None]**e[:,0]*d[:,None]**e[:,1]*(w[:,None]-.5)**e[:,2]
tr=lambda A,B:np.einsum('nij,nji->n',A,B).real
def parts(z): # z: w, s, k made admissible
    w,s,k=np.abs(z).T; w=np.minimum(w,1); s,k=s.copy(),k.copy()
    for _ in range(200):
        s0=np.sqrt(np.maximum(1-2*s*s-2*k*k,0))/2; bad=(2*s*s+2*k*k>1)|(k>s0-w/2)|(s>s0+w/2); 
        if not bad.any(): break
        s=np.where(bad,s*.97,s); k=np.where(bad,k*.97,k); w=np.where(bad,w*.995,w)
    return w,s,k,s0
def slack(z1,z2,U):
    n=len(z1); o=[]; 
    for z in (z1,z2): w,s,k,s0=parts(z); ev=np.stack([w/2+s0+s,w/2+s0-s,w/2-s0+k,w/2-s0-k],1); o.append((w,-ev[:,1]*ev[:,2],s-k,ev,np.stack([s0+s,s0-s,-s0+k,-s0-k],1),2*s0*(s+k)))
    a,b=o; V=U.conj().transpose(0,2,1); Y=(U*b[3][:,None,:])@V; X2=(U*b[4][:,None,:])@V; A=a[3]; lam=np.linalg.eigvals(A[:,:,None]*Y); sz=np.sort(np.abs(lam),1); S=sz.sum(1); e2s=(S*S-(sz**2).sum(1))/2
    p1=lam.sum(1); p2=(lam**2).sum(1); p3=(lam**3).sum(1); e2=(p1*p1-p2)/2; e3=(p1**3-3*p1*p2+2*p3)/6; t,e2,e3=p1.real,e2.real,e3.real
    E1=a[4]**2-.25-(3*a[2]*a[5])[:,None]*a[4]; E2=X2@X2-np.eye(4)/4-(3*b[2]*b[5])[:,None,None]*X2; RE=np.einsum('ni,nii->n',E1,E2).real
    c=[np.einsum('na,ab,nb->n',feat(e,a[0],a[1],a[2]),M,feat(e,b[0],b[1],b[2])) for e,M in F]
    K=c[0]*(t**3-2*t*e2+e3)+c[1]*(t*e2-e3)+c[2]*e3+c[3]*(t*t-e2)+c[4]*e2+c[5]*(t-a[0]*b[0])+c[6]+c[7]*RE
    return (.75+KAP)*S*S-2*e2s-K,np.stack([a[0],a[1],a[2],b[0],b[1],b[2],S],1)
def rot(n,sc,blk): H=r.normal(size=(n,4,4))+1j*r.normal(size=(n,4,4)); H=(H+H.conj().transpose(0,2,1))/2*(np.array([[1,1,0,0],[1,1,0,0],[0,0,1,1],[0,0,1,1.]]) if blk else 1)*sc[:,None,None]; w,v=np.linalg.eigh(H); return (v*np.exp(1j*w)[:,None,:])@v.conj().transpose(0,2,1)
z1=np.c_[r.random(N),r.random((N,2))*.5]; z2=np.where(r.random((N,1))<.6,z1+.05*r.normal(size=(N,3)),np.c_[r.random(N),r.random((N,2))*.5]); near=r.random(N)<.35; z1[near]=np.c_[r.normal(.42,.03,near.sum()),np.abs(r.normal(0,.06,(near.sum(),2)))]; z2[near]=z1[near]+.02*r.normal(size=(near.sum(),3))
U=rot(N,r.choice([.1,.5,3.],N),False); hb=r.random(N)<.5; U[hb]=rot(hb.sum(),r.choice([.1,1,3.],hb.sum()),True); f,x=slack(z1,z2,U); st=np.full(N,.2); keep=[]
for it in range(400):
    u=z1+st[:,None]*.3*r.normal(size=z1.shape)*(r.random((N,1))<.6); v=z2+st[:,None]*.3*r.normal(size=z2.shape)*(r.random((N,1))<.6); W=rot(N,st,it%2==0)@U; g,y=slack(u,v,W); ok=g<f; z1[ok],z2[ok],U[ok],f[ok],x[ok]=u[ok],v[ok],W[ok],g[ok],y[ok]; st=np.where(ok,st*1.3,st*.9).clip(1e-4,.5)
    if it%40==39: a=(f<-2e-6)&(np.minimum(x[:,1],x[:,4])>=0); keep.append(np.c_[x[a],f[a]])
K=np.concatenate(keep); xi_=lambda w,m,d:(1-w*w)/2-d*d+w*d-2*m; w_,s_,k_,s0_=parts(z1); assert np.abs(xi_(x[:,0],x[:,1],x[:,2])-2*s0_*(s_+k_)).max()<1e-9     # the coordinates are the ones of the checker
K=K[r.permutation(len(K))][:6000]; print('least slack of all real pairs reached %.2e'%f.min(),end=' ')
if len(K)==0: print('| none negative'); sys.exit()
h=10**r.uniform(-4,-1.9,len(K)); c=K[:,:7]+r.uniform(-.98,.98,(len(K),7))*h[:,None]*np.array([1,.5,1,1,.5,1,1]); print('price lowered by',eps,': real pairs where the inequality is false',len(K),' slack from %.1e to %.1e'%(K[:,7].min(),K[:,7].max()),end=' ')
o=subprocess.run([exe,tf,'N'],input='\n'.join(' '.join('%.15g'%v for v in np.r_[a,b]) for a,b in zip(c,h)),capture_output=True,text=True).stdout.split('\n')[:len(K)]; o=np.array([list(map(int,l.split())) for l in o]); bad=o[:,0]>0
print('| boxes that hold one and were ACCEPTED:',bad.sum(),'| S within 2%% of the surface 4r: %d'%((K[:,6]<1.02*4*np.maximum(((1-K[:,0]**2)/2-K[:,2]**2-K[:,1])*K[:,1]*((1-K[:,3]**2)/2-K[:,5]**2-K[:,4])*K[:,4],0)**.25).sum()))
if bad.any(): print('   worst accepted',K[bad][:3])
import os
inp='\n'.join(' '.join('%.15g'%v for v in np.r_[a,b]) for a,b in zip(c,h)); tt='trapt_%d_%g.txt'%(seed,eps); open(tt,'w').write('\n'.join(['0 0 %r %r %r'%(h0[2],h0[3],h0[4])]+L0[1:])); q_=[]
for st in ('0','1'): o2=subprocess.run([exe,tt,'N'],input=inp,capture_output=True,text=True,env=dict(os.environ,SURFT=st)).stdout.split('\n')[:len(K)]; q_.append(np.array([int(l.split()[0]) for l in o2]))
print('   the same boxes at the true price: accepted %d of %d ; of these only thanks to the repair %d'%(q_[1].sum(),len(K),((q_[1]>0)&(q_[0]==0)).sum())); os.remove(tt); os.remove(tf)
