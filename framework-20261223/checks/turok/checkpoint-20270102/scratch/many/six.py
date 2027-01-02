"""Three waves in, three out, cut in the middle.  Planar tower A_N = int prod u^X ; rival: extra factor prod_chords sqrt(1 - e u(1-u)).
For four waves the rival is B(X,Y) - e B(X+1,Y+1).  On a cut (u=0, crossing u=1) the extra factor is 1, so it splits at the lowest level for every N.
Residue at level n is a table: rows = ways to make a state, columns = ways it decays (mirror images).
  * every state has positive length  <=>  the table is a positive form
  * number of states                  =   its rank   (Obelisk F20-F22: smallest memory = distinct futures)"""
import os; os.environ['OPENBLAS_NUM_THREADS']='2'
import numpy as np
NZ=5
def mul(p,q):
    r=np.zeros(np.broadcast_shapes(p.shape,q.shape))
    for i in range(NZ): r[...,i:]+=p[...,i:i+1]*q[...,:NZ-i]
    return r
def inv(p):
    r=np.zeros_like(p); r[...,0]=1/p[...,0]
    for n in range(1,NZ): r[...,n]=-(p[...,1:n+1]*r[...,n-1::-1][...,:n]).sum(-1)/p[...,0] if n>0 else 0
    return r
def powr(p,al):                                  # p^al, al may be an array over leading axes
    q=p/p[...,:1]; al=np.asarray(al)[...,None]; sh=np.broadcast_shapes(q.shape,al.shape[:-1]+(NZ,)); r=np.zeros(sh); r[...,0]=1
    for n in range(1,NZ):
        k=np.arange(1,n+1); r[...,n]=((al*k-(n-k))*q[...,1:n+1]*r[...,n-1::-1][...,:n]).sum(-1)/n
    return r*p[...,:1]**al
g,gw=np.polynomial.legendre.leggauss(28); g=(g+1)/2; gw=gw/2; Y,W=np.meshgrid(g,g,indexing='ij')          # Y left, W right
def ser(*c): r=np.zeros(Y.shape+(NZ,)); 
def lin(c0,c1): r=np.zeros(Y.shape+(NZ,)); r[...,0]=c0; r[...,1]=c1; return r
def F(e):                                        # series in z of prod_chords sqrt(1-e u(1-u))
    o=np.ones_like(Y); zero=0*Y
    # differences x_ij divided by their leading power of z where they vanish; order 0,zw,z,1,1/y,inf  ; vanishing ones carry (coefficient, power 1)
    X={(0,1):(lin(W,zero),1),(0,2):(lin(o,zero),1),(1,2):(lin(1-W,zero),1),(0,3):(lin(o,zero),0),(1,3):(lin(o,-W),0),(2,3):(lin(o,-o),0),
       (0,4):(lin(1/Y,zero),0),(1,4):(lin(1/Y,-W),0),(2,4):(lin(1/Y,-o),0),(3,4):(lin(1/Y-1,zero),0)}
    one=(lin(o,zero),0); x=lambda i,j:(X[tuple(sorted((i%6,j%6)))] if 5 not in (i%6,j%6) else one)
    out=lin(o,zero)
    for i in range(6):
        for j in range(i+2,6):
            if i==0 and j==5: continue
            n1,n2,d1,d2=x(i-1,j),x(i,j-1),x(i,j),x(i-1,j-1); u=mul(mul(n1[0],n2[0]),inv(mul(d1[0],d2[0]))); p=n1[1]+n2[1]-d1[1]-d2[1]
            if p>0: u=np.concatenate([np.zeros(Y.shape+(p,)),u[...,:NZ-p]],-1)
            v=-u.copy(); v[...,0]+=1; out=mul(out,powr(lin(o,zero)-e*mul(u,v),.5*np.ones(Y.shape)))
    return out
et=lambda D:np.r_[-1.,np.ones(D-1)]
def configs(D,n,rng,m,ints=(1,2,3,4,5,6)):       # true bosonic string: outer waves have p^2=+1 (mass^2=-1); level n has mass^2=n-1
    M=np.sqrt(n-1); L=[]; tries=0
    while len(L)<m:
        tries+=1; assert tries<200000
        a,b=rng.choice(ints,2).astype(float); E3=(a+M*M)/(2*M); E1=(b+M*M)/(2*M); E2=M-E1-E3; k1,k2=np.sqrt(E1*E1+1),np.sqrt(E2*E2+1)
        c=((a-1)/2+E1*E2)/(k1*k2)
        if abs(c)>1: continue
        q,_=np.linalg.qr(rng.normal(size=(D-1,2))); v1=k1*q[:,0]; v2=k2*(c*q[:,0]+np.sqrt(1-c*c)*q[:,1]); L.append((a,b,np.r_[E1,v1],np.r_[E2,v2],np.r_[E3,-v1-v2]))
    return L
def table(n,L,Fs):
    m=len(L); e_=et(len(L[0][2])); o=np.ones_like(Y); K=np.zeros((m,m))
    P1,P2,P3=[np.array([c[k] for c in L]) for k in (2,3,4)]; G=lambda A,B:-2*np.einsum('im,m,jm->ij',A,e_,B)
    a33,a32,a23,a22=G(P3,P3),G(P3,P2),G(P2,P3),G(P2,P2); fL=np.array([gw*g**(c[0]-1)*(1-g)**(c[1]-1) for c in L])   # y^(X12-1) (1-y)^(X23-1)
    lw=[lin(o,-o),lin(o,-W),lin(o,-W*Y),lin(o,-Y)]
    for i in range(m):
        # cyclic order 1,2,3 | 3',2',1' : wave 3 at 1, wave 2 at 1/y, wave 1 at infinity
        for j in range(i,m):
            s=mul(mul(powr(lw[0],a33[i,j]*o),powr(lw[1],a32[i,j]*o)),mul(powr(lw[2],a22[i,j]*o),powr(lw[3],a23[i,j]*o))); s=mul(s,Fs)
            K[i,j]=K[j,i]=fL[i]@s[...,n]@fL[j]
    return K
def spectrum(K): d=np.sqrt(np.abs(np.diag(K)))+1e-300; return np.linalg.eigvalsh(K/np.outer(d,d))
def look(n,D,e,m=26,seed=1): return spectrum(table(n,configs(D,n,np.random.default_rng(seed),m),F(e)))
if __name__=='__main__':
    for n,m in ((2,24),(3,60)):
        for D in (4,):
            ev=look(n,D,0.,m); mx=ev[-1]; print('string level',n,'D',D,'min/max %.1e'%(ev[0]/mx),'negative',(ev<-1e-9*mx).sum(),'rank',(abs(ev)>1e-9*mx).sum())
