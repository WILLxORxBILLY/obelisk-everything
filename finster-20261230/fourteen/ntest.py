"""first:  gcc -O3 -march=native -fno-math-errno -fno-trapping-math -fno-signed-zeros -ffinite-math-only -fopenmp -w -o bulk bulk.c -lm
        python3 -c "import prepbulk; prepbulk.prep('kernel_3_20.json','k.txt',(.02,.02,.65,1.35))"
usage: ntest.py k.txt seed n   boxes accepted only by the new rule, against the exact combined condition at real points inside"""
import sys,subprocess,numpy as np
f=open(sys.argv[1]).read().split(); KA=float(f[4]); p=5; M={};FS={}
for n in 'ABCDEFGR':
    m=int(f[p]);p+=1;FS[n]=np.array(f[p:p+3*m],int).reshape(m,3);p+=3*m;M[n]=np.array(f[p:p+m*m],float).reshape(m,m);p+=m*m
r=np.random.default_rng(int(sys.argv[2])); N=int(sys.argv[3])
def real(w,m,d): xi=(1-w*w)/2-d*d+w*d-2*m; lo=abs(d)*np.sqrt(np.maximum(1-2*d*d,0)); return (w>=0)&(w<=1)&(m>=0)&(xi>=lo)&((w-2*d)**2+2*d*d<=1)&(d*d<=(1-w*w)/2),xi
q=np.c_[r.random(6*N),r.random(6*N)**2*.25,r.uniform(-.43,.58,6*N)*r.choice([.2,1],6*N)]; q=q[real(*q.T)[0]]; k=min(N,len(q)//2); a,b=q[:k],q[k:2*k]; e=r.random(k)<.35; b[e]=np.clip(a[e]+.03*r.normal(size=(e.sum(),3)),[0,1e-4,-.4],[1,.25,.57])
m1=lambda p:(1-p[:,0]**2)/2-p[:,2]**2-p[:,1]; lo=4*np.maximum(m1(a)*a[:,1]*m1(b)*b[:,1],0)**.25; hh=r.choice([.0005,.002,.006,.012],k); s=np.maximum(lo+hh*r.uniform(-1,3,k)+r.choice([0,.1,.4],k)*r.random(k),hh); C=np.c_[a,b,s]; C[:,[1,4]]=np.maximum(C[:,[1,4]],hh[:,None]/2)
o=subprocess.run(['./bulk',sys.argv[1],'N'],input='\n'.join(' '.join('%.12g'%x for x in np.r_[c,h]) for c,h in zip(C,hh)),capture_output=True,text=True).stdout.split('\n')[:k]; o=np.array([list(map(int,x.split())) for x in o]); I=np.where(o[:,1]>0)[0]; print('boxes',k,'accepted',o[:,0].sum(),'of these only by the new rule',len(I),end=' ')
ft=lambda w,xi,d,fs:np.stack([(2*xi)**x*d**y*(w-.5)**i for x,y,i in fs],1); K_=np.array([1,.5,1,1,.5,1,1]); C,hh=C[I],hh[I]; worst=np.full(len(I),9.); old=np.full(len(I),9.); bad=0
for it in range(4000 if len(I)<400 else 1500):
    n=len(I); u=r.choice([-1.,1.],(n,7)) if it%3==0 else r.uniform(-1,1,(n,7)); x=C+u*hh[:,None]*K_; w,m,d,w2,n2,d2,S=x.T; g1,xi=real(w,m,d); g2,x2=real(w2,n2,d2); a1=(1-w*w)/2-d*d-m; b1=(1-w2*w2)/2-d2*d2-n2; T1,T2=a1*b1,m*n2; ok=g1&g2&(S>=0); T1=np.maximum(T1,0);T2=np.maximum(T2,0); Z=T1*T2; lo=4*Z**.25; ok&=(S>=lo)&(S<=np.sqrt((1+w*w)*(1+w2*w2)))
    p=np.minimum(T1,np.maximum(np.sqrt(Z),T1*r.random(n)**r.choice([.1,1,2]))); c_=r.integers(0,4)
    if c_==0: p=np.maximum(np.minimum(T1,S*S/16),np.sqrt(Z))
    if c_==1: p=T1
    P2=Z/np.maximum(p,1e-300); xl,xh=2*np.sqrt(p)-S/2,S/2-2*np.sqrt(P2); ok&=xh>=xl; v=r.random(n); v=np.where(r.random(n)<.3,0,v); X=xl+(xh-xl)*v; X=np.where((c_==0)&(xl<=0)&(xh>=0),0,X); e2=p+P2+S*S/4-X*X; e3=(p+P2)*S/2-X*(p-P2)
    e,g_,E,G_=w-d,w+d,w2-d2,w2+d2; r2,R2,r1,R1=[np.sqrt(np.maximum(y,0)) for y in (e*e+4*m,E*E+4*n2,g_*g_+4*a1,G_*G_+4*b1)]; cp=T1*(r2*R2+e*E)/2+T2*(r1*R1+g_*G_)/2; cm=T1*(r2*R2-e*E)/2+T2*(r1*R1-g_*G_)/2; mx=np.maximum(np.maximum(p,P2),1e-300); ta=-S+np.maximum(0,e3-cm)/mx; tb=S-np.maximum(0,e3-cp)/mx; ok&=ta<=tb; z=r.random(n); z=r.choice([0.,1.,z.mean()]) if it%2 else z; t=ta+(tb-ta)*z
    c={n_:np.einsum('na,ab,nb->n',ft(w,xi,d,FS[n_]),M[n_],ft(w2,x2,d2,FS[n_])) for n_ in FS}; nE=lambda xi,d:np.sqrt(np.maximum(xi*xi+d*d-d**4,0)); Q=S*S-t*t; dd=t/np.maximum(S,1e-12); g=c['A']-c['B']+c['C']; L=(.75+KA)*S*S-2*e2
    Kv=dd*(c['A']*(S**3-2*S*e2+e3)+c['B']*(S*e2-e3)+c['C']*e3)+c['D']*(S*S-e2)+c['E']*e2+c['F']*(t-w*w2)+c['G']+abs(c['R'])*nE(xi,d)*nE(x2,d2); mt=np.minimum(c['D']+t*c['A'],(c['D']+c['E']+t*c['B']-abs(g)*abs(p-P2)/np.maximum(S,1e-12))/2); f=np.where(ok,L-Kv+mt*Q,9.); worst=np.minimum(worst,f)
    for sg in (1,-1): Ks=sg*(c['A']*(S**3-2*S*e2+e3)+c['B']*(S*e2-e3)+c['C']*e3)+c['D']*(S*S-e2)+c['E']*e2+c['F']*(sg*S-w*w2)+c['G']+abs(c['R'])*nE(xi,d)*nE(x2,d2); old=np.minimum(old,np.where(ok,L-Ks,9.))
print('| least exact slack found inside %.2e , violations %d | in %d of them a pole alone is negative (least %.1e)'%(worst.min(),(worst<-1e-9).sum(),(old<-1e-6).sum(),old.min()))
