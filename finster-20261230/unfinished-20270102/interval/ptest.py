"""usage: ptest.py k.txt seed n [big]   the bound of the exact rule (one trace, one slice, given multipliers) against true values at points inside the box"""
import sys,subprocess,os,numpy as np; EXE=os.environ.get('EXE','./bulk')
f=open(sys.argv[1]).read().split(); KA=float(f[4]); p=5; M={};FS={}
for n in 'ABCDEFGR':
    m=int(f[p]);p+=1;FS[n]=np.array(f[p:p+3*m],int).reshape(m,3);p+=3*m;M[n]=np.array(f[p:p+m*m],float).reshape(m,m);p+=m*m
r=np.random.default_rng(int(sys.argv[2])); N=int(sys.argv[3])
def real(w,m,d): xi=(1-w*w)/2-d*d+w*d-2*m; lo=abs(d)*np.sqrt(np.maximum(1-2*d*d,0)); return (w>=0)&(w<=1)&(m>=0)&(xi>=lo)&((w-2*d)**2+2*d*d<=1)&(d*d<=(1-w*w)/2),xi
q=np.c_[r.random(8*N),r.random(8*N)**2*.25,r.uniform(-.43,.58,8*N)*r.choice([.05,.3,1],8*N)]; q=q[real(*q.T)[0]]; k=min(N,len(q)//2); a,b=q[:k],q[k:2*k]; e=r.random(k)<.35; b[e]=np.clip(a[e]+.03*r.normal(size=(e.sum(),3)),[0,1e-4,-.4],[1,.25,.57])
if len(sys.argv)>5: # put points on the edges xi=|dl|sqrt(1-2dl^2) or (w-2dl)^2+2dl^2=1
    def edge(p):
        w,m,d=p.T.copy(); u=r.random(len(w)); q=np.sqrt(6-2*w*w); hi_=np.minimum((q+2*w)/6,np.sqrt((1-w*w)/2)); lo_=-np.minimum((q-2*w)/6,np.sqrt((1-w*w)/2)); d=np.where(u<.2,hi_*.999,np.where(u<.4,lo_*.999,d)); mm=((1-w*w)/2-d*d+w*d-np.abs(d)*np.sqrt(np.maximum(1-2*d*d,0)))/2; m=np.where(u<.7,np.maximum(mm*(1-1e-4),0),np.minimum(m,np.maximum(mm,0))); return np.c_[w,m,d]
    a,b=edge(a),edge(b)
m1=lambda p:(1-p[:,0]**2)/2-p[:,2]**2-p[:,1]; lo=4*np.maximum(m1(a)*a[:,1]*m1(b)*b[:,1],0)**.25; hh=r.choice([.002,.004,.01,.02],k); hi=np.sqrt((1+a[:,0]**2)*(1+b[:,0]**2)); s=np.where(r.random(k)<.6,hi-(hi-lo)*r.random(k)**3*.3,lo+(hi-lo)*r.random(k)**2); s=np.maximum(s,hh+2e-3); C=np.c_[a,b,s]; C[:,[1,4]]=np.maximum(C[:,[1,4]],hh[:,None]/2)
tau=np.where(r.random(k)<.4,r.choice([-1.,1.],k),r.uniform(-1,1,k)); mp=r.choice([0,.3,1.5],k)*r.random(k); mm=r.choice([0,.3,1.5],k)*r.random(k); BIG=len(sys.argv)>4 and sys.argv[4]=='big'
if BIG: mp=np.where(tau>0,r.uniform(1,14,k),0); mm=np.where(tau<=0,r.uniform(1,14,k),0)
hl=r.choice([0,0,.27,.3,.32,.34,.38,.42],k); hh_=np.where(hl>0,hl+r.choice([.02,.04,.08],k),r.choice([.3,.34,.38,.42,.5],k)); hh_=np.minimum(hh_,.5); km=np.where(abs(tau)<1,r.integers(0,2,k),0)
if BIG: q4_=np.maximum(m1(C[:,:3])*C[:,1]*m1(C[:,3:6])*C[:,4],0)**.25/C[:,6]; hl=np.where(r.random(k)<.4,0,np.maximum(q4_*r.uniform(.8,1.2,k),.45*r.random(k)**2)); hh_=np.minimum(.5,np.where(r.random(k)<.3,.5,hl+r.choice([.01,.03,.1],k)+q4_*(hl==0))); mp=mp*r.choice([.2,1,1,15],k); mm=mm*r.choice([.2,1,1,15],k)
mq=r.choice([0,.4,.9,1.3],k)*r.random(k); EB=r.integers(0,2,k); o=subprocess.run([EXE,sys.argv[1],'P'],input='\n'.join(' '.join('%.12g'%x for x in v) for v in np.c_[C,hh,tau,mp,mm,hl,hh_,km,mq,EB]),capture_output=True,text=True).stdout.split(); o=np.array(o,float); use=(o!=777)&(o>-1e8)&(o<1e8); print('boxes',k,'bounds',use.sum(),end=' ')
ft=lambda w,xi,d,fs:np.stack([(2*xi)**x*d**y*(w-.5)**i for x,y,i in fs],1); K_=np.array([1,.5,1,1,.5,1,1]); C,hh,tau,mp,mm,hl,hh_,km,mq,EB,o=[v[use] for v in (C,hh,tau,mp,mm,hl,hh_,km,mq,EB,o)]; n=len(o); best=np.full(n,9e9); hit=np.zeros(n,int)
def BB(x,y,d,e,c):
    pf=lambda x,d:np.sqrt(np.maximum((1-d*d-np.sqrt(np.maximum((1-d*d)**2-4*x*x,0)))/2,0)); P,Q,de,D,E=pf(x,d),pf(y,e),abs(d*e),abs(d),abs(e); return x*y+c*d*e+de*(P+Q)+2*(P*D*y+Q*E*x)+de*(3*P*P+3*Q*Q+5*P*Q+de)
for it in range(700):
    u=r.choice([-1.,1.],(n,7)) if it%3==0 else r.uniform(-1,1,(n,7)); x=C+u*hh[:,None]*K_; w,m,d,w2,n2,d2,S=x.T; g1,xi=real(w,m,d); g2,x2=real(w2,n2,d2); a1=(1-w*w)/2-d*d-m; b1=(1-w2*w2)/2-d2*d2-n2; T1,T2=np.maximum(a1*b1,0),np.maximum(m*n2,0); Z=T1*T2; ok=g1&g2&(S>=4*Z**.25)&(S<=np.sqrt((1+w*w)*(1+w2*w2)))
    lo_,hi_=np.maximum(np.sqrt(Z),(hl*S)**2),np.minimum(T1,(hh_*S)**2); ok&=hi_>=lo_; v=r.random(n)**r.choice([.2,1,3]); v=v if it%4 else np.round(v); p=lo_+(hi_-lo_)*v; c_=it%5
    if c_==1: p=np.clip(S*S/9,lo_,np.maximum(hi_,lo_))
    P2=Z/np.maximum(p,1e-300); xl,xh=2*np.sqrt(p)-S/2,S/2-2*np.sqrt(P2); ok&=xh>=xl; v=r.random(n); v=np.where(r.random(n)<.4,0,v); X=xl+(xh-xl)*v; X=np.where((it%7==0)&(xl<=0)&(xh>=0),0,X); e2=p+P2+S*S/4-X*X; e3=(p+P2)*S/2-X*(p-P2)
    e,g_,E,G_=w-d,w+d,w2-d2,w2+d2; r2,R2,r1,R1=[np.sqrt(np.maximum(y,0)) for y in (e*e+4*m,E*E+4*n2,g_*g_+4*a1,G_*G_+4*b1)]; cp=T1*(r2*R2+e*E)/2+T2*(r1*R1+g_*G_)/2; cm=T1*(r2*R2-e*E)/2+T2*(r1*R1-g_*G_)/2; t=tau*S
    c={n_:np.einsum('na,ab,nb->n',ft(w,xi,d,FS[n_]),M[n_],ft(w2,x2,d2,FS[n_])) for n_ in FS}; nE=lambda xi,d:np.sqrt(np.maximum(xi*xi+d*d-d**4,0)); Q=S*S-t*t; g=c['A']-c['B']+c['C']; L=(.75+KA)*S*S-2*e2
    Kv=tau*(c['A']*(S**3-2*S*e2+e3)+c['B']*(S*e2-e3)+c['C']*e3)+c['D']*(S*S-e2)+c['E']*e2+c['F']*(t-w*w2)+c['G']+abs(c['R'])*np.where(EB==0,nE(xi,d)*nE(x2,d2),BB(xi,x2,d,d2,t-w*w2)); mt=np.where(km==0,c['D']+t*c['A'],(c['D']+c['E']+t*c['B']-abs(g)*abs(p-P2)/np.maximum(S,1e-12))/2); pp=lambda x,d:np.sqrt(np.maximum((1-d*d-np.sqrt(np.maximum((1-d*d)**2-4*x*x,0)))/2,0))
    NW=lambda a1,m,xi,w,d:a1*a1+m*m-4*a1*m-2*xi*xi+(1-w*w)**2/4+((1+w*w)/2-d*d)**2; F=L-Kv+mt*Q-mq*(np.sqrt(np.maximum(NW(a1,m,xi,w,d)*NW(b1,n2,x2,w2,d2),0))+Q/2-e2)-mp*(cp+p*(S-t)-e3)-mm*(cm+p*(S+t)-e3); hit+=ok; best=np.minimum(best,np.where(ok,F,9e9))
z=(hit>20)&(o>0); # a negative bound is a refusal: the program stops early there, so its value means nothing
d=best[z]-o[z]; i=np.argsort(d)[:3]; print('| tested',z.sum(),'(with the overlap bound %d)'%(z&(EB==1)).sum(),'| least (true - bound) %.2e, violations %d | median gap %.1e'%(d.min(),(d<-1e-10).sum(),np.median(d))); [print('   ',hh[z][q],'tau %.2f mu %.2f %.2f slice %.2f %.2f km %d mq %.2f bound %.5f true %.5f'%(tau[z][q],mp[z][q],mm[z][q],hl[z][q],hh_[z][q],km[z][q],mq[z][q],o[z][q],best[z][q])) for q in i]
