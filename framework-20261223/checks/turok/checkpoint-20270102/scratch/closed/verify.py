"""Checks on the closed-string method."""
import changes as C, numpy as np, itertools
from closed import *
rng=np.random.default_rng(8)
# 1. the extra term splits on a cut: phi(6 waves) -> phi(left + middle) + phi(middle + right), as z -> 0
def h(zz,s=1,r=0):
    i,j,k,l=zz; a,b,c=abs((i-j)*(k-l))**2,abs((i-k)*(j-l))**2,abs((i-l)*(j-k))**2; return lambda q:([a,b,c][q]**r)*(a*b*c)**s/(a+b+c)**(3*s+r)
def tot(z,p,e,s,r):
    d=lambda x,y:(x*e*y).sum(); t=0
    for i,j,k,l in itertools.combinations(range(len(z)),4):
        f=h((z[i],z[j],z[k],z[l]),s,r); t+=d(p[i],p[j])*d(p[k],p[l])*f(0)+d(p[i],p[k])*d(p[j],p[l])*f(1)+d(p[i],p[l])*d(p[j],p[k])*f(2)
    return t
e=np.r_[-1.,1,1,1]; p=rng.normal(size=(6,4)); p[5]=-p[:5].sum(0); l=rng.normal(size=3)+1j*rng.normal(size=3)+2; w=rng.normal(size=3)+1j*rng.normal(size=3); mid=p[3:].sum(0)
for s,r in ((1,0),(1,2),(2,1)):
    lim=tot(np.r_[l,0],np.vstack([p[:3],mid]),e,s,r)+tot(np.r_[w,1e7],np.vstack([p[3:],-mid]),e,s,r); print('1. splitting, kind (%d,%d): difference at z=1e-2,1e-4: %s'%(s,r,['%.0e'%abs(tot(np.r_[l,x*w],p,e,s,r)-lim) for x in (1e-2,1e-4)]))
# 2. power series used for one far wave against direct evaluation
n=2; y=C.ND['rest'][100:103]; g=C.g3(n); x=1e-2*np.exp(.7j)
for (kn,s,r) in (('phi',1,0),('phi*a^2',1,2)):
    for q in range(3):
        ser=sum(g[kn,q]['rest'][100:103,a,b]*x**a*np.conj(x)**b for a in range(3) for b in range(3)); BIG=1e8
        dr=[ (lambda f:f(0))(h((1,1/v,BIG,x),s,r)) if q==0 else (h((1,1/v,BIG,x),s,r)(1) if q==1 else h((1,1/v,BIG,x),s,r)(2)) for v in y]
        print('2. series vs direct',kn,q,'%.0e'%abs(ser-np.array(dr)).max(),end=' ; ')
print()
# 3. tables do not move when the integration grid is changed
def nset(*a,**k): C.ND=C.nodes(*a,**k)
import isolate_tools as T
nset(nr=12,nt=28,NR=20,NT=36); L,e=T.good(4,2,14,np.random.default_rng(3)); A=C.tables(2,L,e)[1]; nset(R=.36,nr=13,nt=30,NR=26,NT=44); B=C.tables(2,L,e)[1]
print('3. change of grid moves the tables by at most',{k:'%.0e'%(abs(A[k]-B[k]).max()/abs(A[k]).max()) for k in A})
# 4. a constant extra term must give K0 times the sum of its weights
nset(nr=12,nt=28,NR=20,NT=36); keep=C.KINDS; C.KINDS=[('one',0,0)]; K0,o=C.tables(2,L,e); C.KINDS=keep
Pl=[np.array([l_[k] for l_ in L]) for k in (4,3,2)]; Pr=[-x for x in Pl]; d=lambda X,Y,ax:np.einsum(ax,X,e,Y); W=0
for (a,b),(c,f) in itertools.product(((0,1),(0,2),(1,2)),repeat=2): W=W+d(Pl[a],Pl[b],'ia,a,ia->i')[:,None]*d(Pr[c],Pr[f],'ia,a,ia->i')[None,:]+d(Pl[a],Pr[c],'ia,a,ja->ij')*d(Pl[b],Pr[f],'ia,a,ja->ij')+d(Pl[a],Pr[f],'ia,a,ja->ij')*d(Pl[b],Pr[c],'ia,a,ja->ij')
for (a,b,c) in ((0,1,2),(0,2,1),(1,2,0)):
    for f in range(3): X=d(Pl[a],Pl[b],'ia,a,ia->i')[:,None]*d(Pl[c],Pr[f],'ia,a,ja->ij'); W=W+X+X.T
print('4. constant term: relative error %.0e'%(abs(o['one']-K0*W).max()/abs(K0*W).max()))
# 5. control: a small hidden fifth direction must SURVIVE
def tilted(n,m,s,rng):
    D=5; M2=n-1.; P=np.zeros(D); P[0]=np.sqrt(M2) if M2 else 1.; P[3]=0 if M2 else 1.; e=np.r_[-1.,np.ones(4)]; dot=lambda x,y:(x*e*y).sum(); L=[]
    while len(L)<m:
        q1,q2=s*rng.normal(size=2); q3=-q1-q2; k=rng.normal(size=3); k*=rng.uniform(1.02,1.9)/np.linalg.norm(k); E2=k@k+q1*q1-1
        if E2<0: continue
        p1=np.r_[rng.choice([-1,1])*np.sqrt(E2),k,q1]; K=P-p1; K2=dot(K,K); v5=(q2-q3)/2; K4=K.copy(); K4[4]=0; k2=dot(K4,K4)
        if k2>3.4 or abs(k2)<.2: continue
        u=np.r_[rng.normal(size=4),0]; u-=K4*dot(u,K4)/k2; base=-K4*v5*K[4]/k2; need=1-K2/4-v5**2-dot(base,base); uu=dot(u,u)
        if uu<.05 or need<0: continue
        v=u*np.sqrt(need/uu)+base; v[4]=v5; p2=K/2+v; p3=K-p2; X=[dot(p1+p2,p1+p2)-1,dot(p2+p3,p2+p3)-1,dot(p1+p3,p1+p3)-1]
        if min(abs(t-round(t)) for t in X)<.08 or max(abs(p2).max(),abs(p3).max())>2.6: continue
        assert abs(dot(p2,p2)-1)<1e-9 and abs(dot(p3,p3)-1)<1e-9; L.append((X[0],X[1],p1,p2,p3))
    return L,e
for n,m in ((1,30),(2,90)):
    for s in (0.,.03,.3):
        Lt,et=tilted(n,m,s,np.random.default_rng(5)); K,_=norm(table0(n,Lt,et)); w=np.linalg.eigvalsh((K+K.T)/2); w=np.sort(w*np.sign(w[np.argmax(abs(w))])); t=1e-10*w[-1]; print('5. hidden direction, level %d, size %.2f: states %d, negative %d'%(n,s,(abs(w)>t).sum(),(w<-t).sum()))
# 6. level 3 count
for m in (130,220): L3,e3=configs(4,3,m,np.random.default_rng(m)); K,_=norm(table0(3,L3,e3)); w=np.linalg.eigvalsh((K+K.T)/2); w=np.sort(w*np.sign(w[np.argmax(abs(w))]))[::-1]/abs(w).max(); r=(abs(w)>1e-9).sum(); print('6. level 3, %d rows: states %d, negative %d, gap %.0e -> %.0e'%(m,r,(w<-1e-9).sum(),w[r-1],abs(w[r])))
