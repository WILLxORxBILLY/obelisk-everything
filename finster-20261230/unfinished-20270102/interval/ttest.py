"""Is the full expansion (surfT) a true lower bound?  Random boxes, all sizes; the true surface slack f is computed here on its own (numpy, from the coefficient file), at random points, corners, and after a descent inside the box."""
import numpy as np,subprocess,sys
fn,seed,n=sys.argv[1],int(sys.argv[2]),int(sys.argv[3]); exe=sys.argv[4] if len(sys.argv)>4 else './bulk_r'; r=np.random.default_rng(seed); L=open(fn).read().split(); KAP=float(L[4]); q=5; F=[]
for _ in range(8):
    m=int(L[q]); q+=1; e=np.array(L[q:q+3*m],int).reshape(m,3); q+=3*m; M=np.array(L[q:q+m*m],float).reshape(m,m); q+=m*m; F.append((e,M))
def feat(e,p): w,m,d=p; h=1-w*w-2*d*d+2*w*d-4*m; return h[:,None]**e[:,0]*d[:,None]**e[:,1]*(w[:,None]-.5)**e[:,2]
def f(x,s,sg):      # x: N x 6 ; the slack on S = 4 r with |R| replaced by sg R, as the program uses it
    p,t=x.T[:3],x.T[3:]; K=[np.einsum('na,ab,nb->n',feat(e,p),M,feat(e,t)) for e,M in F]; Q=lambda p:((1-p[0]**2)/2-p[2]**2-p[1])*p[1]; rr=(Q(p)*Q(t))**.25; E2=lambda p:((1-p[0]**2-2*p[2]**2+2*p[0]*p[2]-4*p[1])/2)**2+p[2]**2-p[2]**4
    return 16*KAP*rr**2-s*rr**3*(20*K[0]+20*K[1]+4*K[2])-rr**2*(10*K[3]+6*K[4])-K[5]*(4*s*rr-p[0]*t[0])-K[6]-sg*K[7]*np.sqrt(E2(p)*E2(t)), K[7]
C=[]
while len(C)<n:
    w=r.uniform(.05,.95); m=r.uniform(.01,.22); d=r.uniform(-.2,.35); P=(1-w*w)/2
    if P-d*d-2*m<-.02 or P-d*d-m<.02 or P-d*d+w*d-2*m<0: continue
    x=np.array([w,m,d]); z=r.random()
    if z<.5: y=x+r.normal(size=3)*10**r.uniform(-4,-1.3)
    else:
        w,m,d=r.uniform(.05,.95),r.uniform(.01,.22),r.uniform(-.2,.35); P=(1-w*w)/2
        if P-d*d-m<.02 or P-d*d+w*d-2*m<0: continue
        y=np.array([w,m,d])
    if y[1]<.008 or (1-y[0]**2)/2-y[2]**2-y[1]<.015: continue
    h=10**r.uniform(-4,-1.5)*r.uniform(.3,1,6); h[1]=min(h[1],x[1]*.4); h[4]=min(h[4],y[1]*.4); C.append(np.r_[x,y,h])
C=np.array(C); s=r.choice([1,-1],n); k7=f(C[:,:6],1,1)[1]; sg=np.where(k7>=0,1,-1); o=np.array(subprocess.run([exe,fn,'T'],input='\n'.join(' '.join('%.17g'%v for v in c)+' %d %d'%(a,b) for c,a,b in zip(C,s,sg)),capture_output=True,text=True).stdout.split(),float); assert len(o)==n
bad=0; gap=[]; used=0
for c,a,b,v in zip(C,s,sg,o):
    if v<-1e8: continue
    used+=1; X=c[:6]+c[6:]*np.r_[r.uniform(-1,1,(300,6)),r.choice([-1,1],(64,6)),np.zeros((1,6))]; y=f(X,a,b)[0]; x0=X[y.argmin()]; best=y.min(); st=.3
    for _ in range(40):
        Y=np.clip(x0+st*c[6:]*r.normal(size=(30,6)),c[:6]-c[6:],c[:6]+c[6:]); z=f(Y,a,b)[0]
        if z.min()<best: best=z.min(); x0=Y[z.argmin()]
        else: st*=.7
    gap.append(best-v); bad+=best<v-1e-11
gap=np.array(gap); print('boxes',n,'usable',used,'violations',bad,'| least (true - bound) %.2e'%gap.min(),'median %.2e'%np.median(gap))
