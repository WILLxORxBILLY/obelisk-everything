"""Closed string, three waves in and three out, from the sphere integral.  Positions: r = 0, z w, z ;  l = 1, 1/y, infinity ; everything complex.
Level n residue = coefficient of z^n zbar^n.  Outer waves k^2=+1 (half momentum); level n has (rest energy)^2 = n-1.  Level 1 = massless = graviton level.
K0_ij = sum c[m,m'] c[k,k'] I_i[m,k] I_j[m',k'] ,  I[m,k] = plane integral of |y|^(2a-2)|1-y|^(2b-2) y^m ybar^k  (a=X12, b=X23), a ratio of Gammas."""
import os; os.environ['OPENBLAS_NUM_THREADS']='2'
import numpy as np
from scipy.special import gammaln,gammasgn,rgamma,gamma
def configs(D,n,m,rng):
    M2=n-1.; P=np.zeros(D); P[0]=np.sqrt(M2) if M2>0 else 1.
    if M2==0: P[-1]=1.
    e=np.r_[-1.,np.ones(D-1)]; dot=lambda x,y:(x*e*y).sum(-1); L=[]
    while len(L)<m:
        q=rng.normal(size=D-1); q*=rng.uniform(1.02,1.9)/np.linalg.norm(q); p1=np.r_[rng.choice([-1,1])*np.sqrt(q@q-1),q]; K=P-p1; K2=dot(K,K)
        if K2>3.6 or abs(K2)<.2: continue
        v=rng.normal(size=D); v-=K*dot(v,K)/K2; v2=dot(v,v)
        if v2<.05: continue
        v*=np.sqrt((1-K2/4)/v2); p2=K/2+v; p3=K-p2
        if max(abs(p2).max(),abs(p3).max())>2.6: continue
        a=dot(p1+p2,p1+p2)-1; b=dot(p2+p3,p2+p3)-1; c=dot(p1+p3,p1+p3)-1
        if min(abs(x-round(x)) for x in (a,b,c))<.08: continue
        L.append((a,b,p1,p2,p3))
    return L,e
def plane(a,b,mx):                               # I[m,k], m,k<mx
    A=a-1; B=b-1; I=np.zeros((mx,mx))
    for m in range(mx):
        for k in range(mx): I[m,k]=np.pi*gamma(1+A+m)*gamma(1+B)*gamma(-1-A-k-B)*rgamma(-A-k)*rgamma(-B)*rgamma(2+A+m+B)
    return I
def levels(n,L,e):                               # c[lev][i,j,m,m'] : (1-z)^A (1-zw)^B (1-zwy)^C (1-zy)^E
    p2=np.array([c[3] for c in L]); p3=np.array([c[4] for c in L]); G=lambda x,y:-2*np.einsum('ia,a,ja->ij',x,e,y)
    A,B,C,E=G(p3,p3),G(p3,p2),G(p2,p2),G(p2,p3); N=len(L); out=np.zeros((n+1,N,N,n+1,n+1)); 
    bi=lambda X,k:np.prod([(X-j) for j in range(k)],axis=0)*(-1)**k/np.prod(range(1,k+1)) if k else np.ones_like(X)
    for i in range(n+1):
        for j in range(n+1-i):
            for k in range(n+1-i-j):
                for l in range(n+1-i-j-k): out[i+j+k+l][:,:,k+l,j+k]+=bi(A,i)*bi(B,j)*bi(C,k)*bi(E,l)
    return out                                     # index: y-power, w-power
def table0(n,L,e,c=None,I=None):
    c=levels(n,L,e) if c is None else c; I=np.array([plane(l[0],l[1],n+1) for l in L]) if I is None else I
    return np.einsum('ijab,ijcd,iac,jbd->ij',c[n],c[n],I[:,:n+1,:n+1],I[:,:n+1,:n+1],optimize=True)
def norm(K): d=np.sqrt(np.abs(np.diag(K))); return K/np.outer(d,d),d
if __name__=='__main__':
    rng=np.random.default_rng(1)
    for D,n,m,ex in ((4,1,30,'graviton 2 + dilaton 1 = 3'),(4,2,60,'(5+1)x(5+1), left-right symmetric part = 21'),(5,1,30,'6: graviton 5 + dilaton 1'),(5,2,90,'(9+1) symmetric square = 55'),(4,3,130,'13 states each side, symmetric square = 91')):
        L,e=configs(D,n,m,rng); K,_=norm(table0(n,L,e)); K=(K+K.T)/2; w=np.linalg.eigvalsh(K); s=np.sign(w[np.argmax(abs(w))]); w=np.sort(s*w); t=1e-9*w[-1]
        print('D=%d level %d: states %3d (%.2f bits), negative %d, smallest/largest %.0e, smallest kept %.0e   expected %s'%(D,n,(abs(w)>t).sum(),np.log2((abs(w)>t).sum()),(w<-t).sum(),w[0]/w[-1],min(abs(x) for x in w if abs(x)>t)/w[-1],ex))
