"""Changes of the closed string that split correctly on EVERY cut:  F = 1 + e * sum over 4 waves of  weight x h(cross-ratio).
Weights (pi.pj)(pk.pl) are linear in each momentum, so waves on the far side of a cut add up to the momentum of the state in the middle.
h uses a=|zij zkl|^2, b=|zik zjl|^2, c=|zil zjk|^2 and vanishes when two waves meet:  phi=abc/(a+b+c)^3, times (a/(a+b+c))^r or phi^s."""
from closed import *
import itertools
# ---- series in (x, xbar) truncated at order n in each, last two axes
def smul(u,v,n):
    r=np.zeros(np.broadcast_shapes(u.shape,v.shape),complex)
    for p in range(n+1):
        for q in range(n+1): r[...,p:,q:]+=u[...,p:p+1,q:q+1]*v[...,:n+1-p,:n+1-q]
    return r
def spow(u,al,n):                                 # real-analytic power through log/exp of (1+small)
    u0=u[...,0,0]; w=u/u0[...,None,None]; w=w.copy(); w[...,0,0]=0; out=np.zeros_like(w); out[...,0,0]=1; t=out.copy(); co=1.
    for k in range(1,2*n+1): t=smul(t,w,n); co*=(al-k+1)/k; out=out+co*t
    return out*(u0**al)[...,None,None]
KINDS=[('phi',1,0),('phi*a',1,1),('phi*a^2',1,2),('phi^2',2,0),('phi^2*a',2,1),('phi^3',3,0)]
def hfun(a,b,c,s,r,n):                            # a^r (abc)^s / (a+b+c)^(3s+r);  a may start at order 1
    abc=smul(smul(a,b,n),c,n); out=np.zeros(a.shape,complex); out[...,0,0]=1
    for _ in range(s): out=smul(out,abc,n)
    for _ in range(r): out=smul(out,a,n)
    return smul(out,spow(a+b+c,-(3*s+r),n),n)
# ---- plane nodes with finite-part weights
def nodes(R=.42,nr=9,nt=20,NR=14,NT=26):
    th=2*np.pi*(np.arange(nt)+.5)/nt; g,w=np.polynomial.legendre.leggauss(nr); r2=(g+1)/2*R*R; disc=(np.sqrt(r2)[:,None]*np.exp(1j*th)).ravel()
    G,W=np.polynomial.legendre.leggauss(NR); H,V=np.polynomial.legendre.leggauss(NT); y=[];wt=[]
    for lo,hi,cut in ((R,1-R,0),(1-R,1,1),(1,1+R,1),(1+R,1/R,0)):
        if cut: # square-root ends: r = 1 -+ R sin
            u=(G+1)/2*np.pi/2; r=(1-R*np.sin(u)) if hi==1 else (1+R*np.sin(u)); dr=R*np.cos(u)*W*np.pi/4; t0=np.arccos(np.clip((1+r*r-R*R)/(2*r),-1,1))
        else: r=(hi-lo)*(G+1)/2+lo; dr=W*(hi-lo)/2; t0=0*r
        for ri,di,ti in zip(r,dr,t0): t=ti+(H+1)/2*(np.pi-ti); y+=list(ri*np.exp(1j*t))+list(ri*np.exp(-1j*t)); wt+=2*list(ri*di*V*(np.pi-ti)/2)
    return dict(R=R,r2=r2,th=th,disc=disc,rest=np.array(y),wrest=np.array(wt),nr=nr,nt=nt)
ND=nodes()
def discw(gam,m,k):                               # weights for the finite part of int_{|v|<R} |v|^(2 gam) v^m vbar^k H(v,vbar) d2v
    nt,nr=ND['nt'],ND['nr']; g,w=np.polynomial.legendre.leggauss(nr); d=k-m; s=gam+(m+k+abs(d))/2     # only the part e^{i d th} r^|d| poly(r^2) of H survives
    mom=np.array([np.prod([s-i for i in range(j)])/np.prod([s+i for i in range(1,j+2)]) for j in range(nr)])   # int_0^1 x^s P_j(2x-1) dx, continued in s
    P=np.array([np.polynomial.legendre.legval(g,np.eye(nr)[j]) for j in range(nr)]); wr=(w/2)*(((2*np.arange(nr)+1)*mom)@P)
    return (np.pi*ND['R']**(2*(s+1))*wr/(np.sqrt(ND['r2'])/ND['R'])**abs(d)/ND['R']**abs(d)*np.ones(nr))[:,None].repeat(nt,1).ravel()*np.tile(np.exp(-1j*d*ND['th'])/nt,nr)
def Jint(gv,L,n):                                 # gv: dict of values of g at the four node sets [.., p,q] ; returns J[i,p,q,m,k]
    N=len(L); M=n+1; out=np.zeros((N,)+gv['rest'].shape[1:]+(M,M),complex); d=ND['disc']; y=ND['rest']
    for i,l in enumerate(L):
        a,b=l[0]-1,l[1]-1
        for m in range(M):
            for k in range(M):
                if (m-k)<0: continue
                f=ND['wrest']*abs(y)**(2*a)*abs(1-y)**(2*b)*y**m*y.conj()**k; s=np.tensordot(f,gv['rest'],1)
                s=s+np.tensordot(discw(a,m,k)*abs(1-d)**(2*b),gv['zero'],1)
                s=s+np.tensordot(discw(b,0,0)*abs(1-d)**(2*a)*(1-d)**m*(1-d).conj()**k,gv['one'],1)     # y = 1-v
                s=s+np.tensordot(discw(-a-b-2,-m,-k)*abs(1-d)**(2*b),gv['inf'],1)                          # y = 1/v
                out[i,...,m,k]=s; 
                if m!=k: out[i,...,k,m]=np.conj(np.swapaxes(s,-1,-2)) if s.ndim>=2 else np.conj(s)
    return out
def ser(n,**c):                                   # small helper: series |A + B x|^2
    A,B=c['A'],c['B']; r=np.zeros(np.shape(A+B)+(n+1,n+1),complex); r[...,0,0]=abs(A)**2
    if n>=1: r[...,1,0]=B*np.conj(A); r[...,0,1]=np.conj(B)*A; r[...,1,1]=abs(B)**2
    return r
def g3(n):                                        # waves l1=1,l2=1/y,l3=inf and one far wave at x: pairings (l1l2)(l3 x), (l1l3)(l2 x), (l1 x)(l2l3)
    pts={'rest':(ND['rest'],None),'zero':(ND['disc'],None),'one':(1-ND['disc'],None),'inf':(None,ND['disc'])}; res={}
    for nm,(y,v) in pts.items():
        if y is not None: A=ser(n,A=1-y,B=0*y); B=ser(n,A=1+0*y,B=-y); C=ser(n,A=y,B=-y)
        else: A=ser(n,A=1-v,B=0*v); B=ser(n,A=v,B=-1+0*v); C=ser(n,A=1+0*v,B=-1+0*v)
        for (kn,s,r) in KINDS:
            for q,(a,b,c) in enumerate(((A,B,C),(B,A,C),(C,A,B))): res.setdefault((kn,q),{})[nm]=hfun(a,b,c,s,r,n)
    return res
def poly22(n):                                    # two left, two right: exact polynomials in y,ybar,w,wbar, by roots of unity
    Ng=2*n+1; om=np.exp(2j*np.pi*np.arange(Ng)/Ng); 
    yy,yb,ww,wb=np.meshgrid(om,om,om,om,indexing='ij'); one=np.ones_like(yy); L=[(one,one),(yy,yb),(0*one,0*one)]; Rr=[(0*one,0*one),(ww,wb),(one,one)]   # 1/l and r/z
    def lin2(h,hb):                               # (1 - h x)(1 - hb xbar)
        r=np.zeros(h.shape+(n+1,n+1),complex); r[...,0,0]=1
        if n>=1: r[...,1,0]=-h; r[...,0,1]=-hb; r[...,1,1]=h*hb
        return r
    out={}
    for (a,b),(c,d) in itertools.product(((0,1),(0,2),(1,2)),repeat=2):
        A=np.zeros(yy.shape+(n+1,n+1),complex)
        if n>=1: A[...,1,1]=(L[b][0]-L[a][0])*(L[b][1]-L[a][1])*(Rr[c][0]-Rr[d][0])*(Rr[c][1]-Rr[d][1])
        B=smul(lin2(Rr[c][0]*L[a][0],Rr[c][1]*L[a][1]),lin2(Rr[d][0]*L[b][0],Rr[d][1]*L[b][1]),n); C=smul(lin2(Rr[d][0]*L[a][0],Rr[d][1]*L[a][1]),lin2(Rr[c][0]*L[b][0],Rr[c][1]*L[b][1]),n)
        for (kn,s,r) in KINDS:
            for q,(x,y_,z_) in enumerate(((A,B,C),(B,A,C),(C,A,B))):
                H=hfun(x,y_,z_,s,r,n); H=np.fft.fftn(H,axes=(0,1,2,3))/Ng**4; out[kn,a,b,c,d,q]=H[:n+1,:n+1,:n+1,:n+1]                                # [m,k,m',k',p,q]
    return out
def tables(n,L,e):
    N=len(L); c=levels(n,L,e); I=np.array([plane(l[0],l[1],2*n+1) for l in L]); K0=table0(n,L,e,c,I)
    Pl=[np.array([l[4] for l in L]),np.array([l[3] for l in L]),np.array([l[2] for l in L])]              # l1=wave3, l2=wave2, l3=wave1
    Pr=[-Pl[2],-Pl[1],-Pl[0]]                                                                               # r1 (at 0)=wave1', r2=wave2', r3=wave3'
    ll=lambda a,b:np.einsum('ia,a,ia->i',Pl[a],e,Pl[b]); rr=lambda a,b:np.einsum('ia,a,ia->i',Pr[a],e,Pr[b]); lr=lambda a,b:np.einsum('ia,a,ja->ij',Pl[a],e,Pr[b])
    G=g3(n); P22=poly22(n); out={}; M=n+1
    for (kn,s,r) in KINDS:
        K=np.zeros((N,N),complex)
        for (a,b),(cc,d) in itertools.product(((0,1),(0,2),(1,2)),repeat=2):
            wt=(ll(a,b)[:,None]*rr(cc,d)[None,:],lr(a,cc)*lr(b,d),lr(a,d)*lr(b,cc))
            for q in range(3):
                H=P22[kn,a,b,cc,d,q]
                for p1 in range(n+1):
                    for p2 in range(n+1):
                        h=H[...,p1,p2]
                        if abs(h).max()<1e-13: continue
                        for (m,k,mm,kk) in np.argwhere(abs(h)>1e-13): K+=wt[q]*h[m,k,mm,kk]*np.einsum('ijab,ijcd,iac,jbd->ij',c[n-p1],c[n-p2],I[:,m:m+M,k:k+M],I[:,mm:mm+M,kk:kk+M],optimize=True)
        X=np.zeros((N,N),complex)                  # three left + one right; the mirror image is its transpose
        pw=((0,1),(2,),(0,2),(1,),(0,),(1,2))
        for q in range(3):
            J=Jint(G[kn,q],L,n)                    # [i,p,q,m,k]
            for far in range(3):
                W=(ll(0,1)[:,None]*lr(2,far),ll(0,2)[:,None]*lr(1,far),ll(1,2)[:,None]*lr(0,far))[q]
                for p1 in range(n+1):
                    for p2 in range(n+1):
                        if far==0 and (p1 or p2): continue
                        s1,s2=(p1,p2) if far==1 else (0,0)
                        X+=W*np.einsum('ijab,ijcd,iac,jbd->ij',c[n-p1],c[n-p2],J[:,p1,p2],I[:,s1:s1+M,s2:s2+M],optimize=True)
        K=K+X+X.T; out[kn]=K
    return K0,out
if __name__=='__main__':
    # test the plane quadrature against exact Gamma values
    rng=np.random.default_rng(2); L,e=configs(4,2,6,rng); un={k:np.ones(len(ND['rest'] if k=='rest' else ND['disc'])) for k in ('rest','zero','one','inf')}
    J=Jint({k:v[:,None,None] for k,v in un.items()},L,2)[:,0,0]; E=np.array([plane(l[0],l[1],3) for l in L]); print('plane integral test, worst relative error %.0e'%(abs(J-E)/abs(E)).max())
