"""Three waves in, three out, closed string with one hidden circle: outer waves may carry momentum n or winding w.  Is anything negative for any size R?"""
import sys,os; sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','closed')); sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','10-closed'))
import numpy as np, itertools
from closed import levels,norm
from scipy.special import gamma,rgamma
def planeLR(aL,aR,bL,bR,mL,mR):
    I=np.zeros((mL,mR))
    for m in range(mL):
        for k in range(mR): A,A2,B,B2=aL-1+m,aR-1+k,bL-1,bR-1; I[m,k]=np.pi*gamma(1+A)*gamma(1+B)*gamma(-1-A2-B2)*rgamma(-A2)*rgamma(-B2)*rgamma(2+A+B)
    return I
def rows(D,NL,R,charges,m,rng):
    """waves carry (n,w) from `charges` (any order); left/right circle momenta (n/R+wR)/2, (n/R-wR)/2 ; k^2 = 1 - p^2"""
    n0=sum(c[0] for c in charges); w0=sum(c[1] for c in charges); pl=lambda c:(c[0]/R+c[1]*R)/2; pr=lambda c:(c[0]/R-c[1]*R)/2
    M2=NL+pl((n0,w0))**2-1; NR=NL+n0*w0; assert abs(M2-(NR+pr((n0,w0))**2-1))<1e-9 and M2>1e-9; P=np.zeros(D); P[0]=np.sqrt(M2); e=np.r_[-1.,np.ones(D-1)]; dot=lambda x,y:(x*e*y).sum(); L=[]; tr=0
    while len(L)<m:
        tr+=1; assert tr<400000
        c=[charges[i] for i in rng.permutation(3)]; mu=[1-pl(x)**2 for x in c]; q=rng.normal(size=D-1); q*=np.sqrt(max(mu[0],0)+rng.uniform(.05,2.6))/np.linalg.norm(q); E2=q@q-mu[0]
        if E2<0: continue
        p1=np.r_[rng.choice([-1,1])*np.sqrt(E2),q]; K=P-p1; K2=dot(K,K)
        if abs(K2)<.2: continue
        al=(K2+mu[1]-mu[2])/(2*K2); need=mu[1]-al*al*K2; v=rng.normal(size=D); v-=K*dot(v,K)/K2; v2=dot(v,v)
        if v2*need<=.01: continue
        p2=al*K+v*np.sqrt(need/v2); p3=K-p2
        if max(abs(p2).max(),abs(p3).max())>3: continue
        X=lambda i,j,f:dot((p1,p2,p3)[i]+(p1,p2,p3)[j],(p1,p2,p3)[i]+(p1,p2,p3)[j])+(f(c[i])+f(c[j]))**2-1
        x=[X(0,1,pl),X(0,1,pr),X(1,2,pl),X(1,2,pr),X(0,2,pl)]
        if min(abs(t-round(t)) for t in x)<.07: continue
        L.append((x,)+tuple((np.r_[p,pl(a)],np.r_[p,pr(a)]) for p,a in zip((p1,p2,p3),c)))
    return L,NL,NR
def tab(L,NL,NR,D):
    e=np.r_[-1.,np.ones(D)]; A=[(0,0,l[1][0],l[2][0],l[3][0]) for l in L]; B=[(0,0,l[1][1],l[2][1],l[3][1]) for l in L]; cL=levels(NL,A,e)[NL]; cR=levels(NR,B,e)[NR]; I=np.array([planeLR(*l[0][:4],NL+1,NR+1) for l in L])
    return np.einsum('ijab,ijcd,iac,jbd->ij',cL,cR,I,I,optimize=True)
if __name__=='__main__':
    rng=np.random.default_rng(1); print('circle size R; charges (n,w) of the three waves; levels (left,right): states, negative')
    for R in (.6,.8,1.17,1.618,2.3):
        o=[]
        for ch,NL,m in ((((0,0),(0,0),(0,0)),2,50),(((1,0),(-1,0),(0,0)),2,60),(((0,1),(0,-1),(0,0)),2,60),(((1,0),(0,1),(0,0)),1,50)):
            try: L,a,b=rows(4,NL,R,ch,m,rng)
            except AssertionError: o.append('no such state'); continue
            K,_=norm(tab(L,a,b,4)); w=np.linalg.eigvalsh((K+K.T)/2); w=np.sort(w*np.sign(w[np.argmax(abs(w))])); t=1e-8*w[-1]; o.append('(%d,%d) %d, %d (sym %.0e)'%(a,b,(abs(w)>t).sum(),(w<-t).sum(),abs(K-K.T).max()))
        print('  R=%.3f'%R,' | '.join(o))
