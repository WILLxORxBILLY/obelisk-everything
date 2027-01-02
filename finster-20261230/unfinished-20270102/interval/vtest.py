"""The values that the trace rule uses at its ends t = +S and t = -S.  Are they below the exact slack there, for every S >= 4 r in the box and all admissible sizes r1 >= r2 >= r3 >= r4 (product Z, r1 r4 <= T1, r2 r3 <= T1)?"""
import numpy as np,subprocess,sys
fn,seed,n=sys.argv[1],int(sys.argv[2]),int(sys.argv[3]); r=np.random.default_rng(seed); src=open('ttest.py').read(); L=open(fn).read().split(); KAP=float(L[4]); q=5; F=[]
for _ in range(8):
    m=int(L[q]); q+=1; e=np.array(L[q:q+3*m],int).reshape(m,3); q+=3*m; M=np.array(L[q:q+m*m],float).reshape(m,m); q+=m*m; F.append((e,M))
def feat(e,p): w,m,d=p; h=1-w*w-2*d*d+2*w*d-4*m; return h[:,None]**e[:,0]*d[:,None]**e[:,1]*(w[:,None]-.5)**e[:,2]
m1=lambda p:(1-p[0]**2)/2-p[2]**2-p[1]; E2=lambda p:((1-p[0]**2-2*p[2]**2+2*p[0]*p[2]-4*p[1])/2)**2+p[2]**2-p[2]**4; xi=lambda p:(1-p[0]**2)/2-p[2]**2+p[0]*p[2]-2*p[1]
def slack(x,S,rr,s,ovl):
    p,t=x.T[:3],x.T[3:]; K=[np.einsum('na,ab,nb->n',feat(e,p),M,feat(e,t)) for e,M in F]; e2=(S*S-(rr**2).sum(1))/2; p3=(rr**3).sum(1); e3=(S**3-3*S*(rr**2).sum(1)+2*p3)/6
    if ovl:
        ps=lambda p:xi(p)/np.sqrt(np.maximum(1-0*p[0]-0,1e-9)); a,b=np.abs(p[2]),np.abs(t[2]); qq=lambda p,pp:pp # p = s+k solves xi = p sqrt(1-p^2-d^2)
        def sk(p): x2=xi(p)**2; c=1-p[2]**2; return np.sqrt(np.maximum((c-np.sqrt(np.maximum(c*c-4*x2,0)))/2,0))
        P1,P2=sk(p),sk(t); Bd=xi(p)*xi(t)+(s*S-p[0]*t[0])*p[2]*t[2]+a*b*(P1+P2)+2*(P1*a*xi(t)+P2*b*xi(p))+a*b*(3*P1**2+3*P2**2+5*P1*P2+a*b)
    else: Bd=np.sqrt(E2(p)*E2(t))
    return (.75+KAP)*S*S-2*e2-(s*(K[0]*(S**3-2*S*e2+e3)+K[1]*(S*e2-e3)+K[2]*e3)+K[3]*(S*S-e2)+K[4]*e2+K[5]*(s*S-p[0]*t[0])+K[6]+np.abs(K[7])*Bd)
C=[]
while len(C)<n:
    near=r.random()<.6; c=np.array([r.normal(.42,.04),r.normal(.18,.02),r.normal(-.01,.03)]) if near else np.array([r.uniform(.05,.95),r.uniform(.01,.22),r.uniform(-.2,.35)]); y=c+r.normal(size=3)*10**r.uniform(-4,-1.3); ok=1
    for p in (c,y): ok&=p[1]>.008 and m1(p)>.015 and xi(p)>0
    if not ok: continue
    h=10**r.uniform(-3.7,-1.9)*r.uniform(.3,1,6); h[1]=min(h[1],c[1]*.3); h[4]=min(h[4],y[1]*.3); S=4*(m1(c)*c[1]*m1(y)*y[1])**.25; hS=10**r.uniform(-3.5,-1.2); C.append(np.r_[c,y,S+r.uniform(-.8,1.5)*hS,h,hS])
C=np.array(C); o=np.array(subprocess.run(['./bulk_r',fn,'V'],input='\n'.join(' '.join('%.17g'%v for v in c) for c in C),capture_output=True,text=True).stdout.split(),float).reshape(-1,4); assert len(o)==n
res=[]
for j,(s,ov) in enumerate(((1,0),(1,1),(-1,0),(-1,1))):
    used=bad=0; gap=[]
    for c,v in zip(C,o[:,j]):
        if v<-1e8: continue
        N=1500; x=c[:6]+c[7:13]*np.where(r.random((N,6))<.3,r.choice([-1,1],(N,6)),r.uniform(-1,1,(N,6))); p,t=x.T[:3],x.T[3:]; g=(m1(p)>0)&(m1(t)>0)&(x[:,1]>0)&(x[:,4]>0)&(xi(p)>=0)&(xi(t)>=0); T1=m1(p)*m1(t); T2=x[:,1]*x[:,4]; Z=np.maximum(T1*T2,0); r4=Z**.25; lo=np.maximum(4*r4,c[6]-c[13]); hi=c[6]+c[13]; g&=lo<=hi
        S=lo+(hi-lo)*np.where(r.random(N)<.4,0,r.random(N)**2)
        # sizes: pick products P = r1 r4, P' = r2 r3 = Z/... with both <= T1 : r1 r4 = a, r2 r3 = b, a b = sqrt(Z)^2
        la=r.uniform(-1,1,N)*np.maximum(np.log(np.maximum(T1,1e-30)/np.maximum(np.sqrt(Z),1e-30)),0)*np.where(r.random(N)<.5,0,1); a_=np.sqrt(Z)*np.exp(la); b_=np.sqrt(Z)*np.exp(-la); u=S/2+r.uniform(-1,1,N)*(S/2); u=np.where(r.random(N)<.5,S/2,u); q1,q2=u*u-4*a_,(S-u)**2-4*b_; g&=(q1>=-1e-12)&(q2>=-1e-12); q1,q2=np.sqrt(np.maximum(q1,0)),np.sqrt(np.maximum(q2,0)); rr=np.stack([(u+q1)/2,(u-q1)/2,(S-u+q2)/2,(S-u-q2)/2],1)
        eq=S<=4*r4*(1+1e-9); rr[eq]=r4[eq,None]; g|=eq&(m1(p)>0)&(m1(t)>0)&(x[:,1]>0)&(x[:,4]>0)&(xi(p)>=0)&(xi(t)>=0)&(lo<=hi)
        if not g.any(): continue
        f=slack(x[g],rr[g].sum(1),rr[g],s,ov); used+=1; gap.append(f.min()-v); bad+=f.min()<v-1e-10
    gap=np.array(gap); res.append('t = %+dS %s: used %d violations %d least gap %.1e median %.1e'%(s,'overlap' if ov else "|E||E'|",used,bad,gap.min(),np.median(gap)))
print(fn,'boxes',n,'| '+' | '.join(res))
