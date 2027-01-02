"""Three-wave couplings of the Weyl term, straight from sqrt(g) C^2.
Metric = a^2 (eta + h). The Weyl term does not see a^2, so everything is done on eta.
Waves:  G = (1 - i k t) e^{ikt}  graviton of de Sitter space ;  P = t e^{ikt}  its spin-2 ghost (partially massless).
Bookkeeping: each wave carries a marker with square zero; a number is a table  {set of waves: tensor x powers of t}."""
import numpy as np, itertools, math
D=14
EXP=True
class T:
    def __init__(s,d): s.d=d
    def __add__(s,o): r=dict(s.d); [r.__setitem__(k,r[k]+v if k in r else v) for k,v in o.d.items()]; return T(r)
    def __mul__(s,c): return T({k:v*c for k,v in s.d.items()})
    __rmul__=__mul__
    def __sub__(s,o): return s+o*(-1)
def mul(sub,x,y):                                     # einsum of the tensors, convolution in powers of t
    a,rest=sub.split(','); b,out=rest.split('->'); r={}
    for i,u in x.d.items():
        for j,v in y.d.items():
            if i&j: continue
            w=np.zeros(np.einsum(sub,u[...,0],v[...,0]).shape+(D,),complex)
            for p in range(D):
                if not np.any(u[...,p]): continue
                for q in range(D-p):
                    if np.any(v[...,q]): w[...,p+q]+=np.einsum(sub,u[...,p],v[...,q])
            r[i|j]=r[i|j]+w if i|j in r else w
    return T(r)
def diff(x,K,E):                                      # adds a last index: d_mu
    r={}
    for i,u in x.d.items():
        w=np.zeros(u.shape[:-1]+(4,D),complex); k=sum((K[n] for n in range(3) if i>>n&1),np.zeros(3)); e=sum(E[n] for n in range(3) if i>>n&1)
        dt=np.zeros_like(u); dt[...,:-1]=u[...,1:]*np.arange(1,D); w[...,0,:]=dt+1j*e*u
        for m in range(3): w[...,m+1,:]=1j*k[m]*u
        r[i]=w
    return T(r)
def perm(x,s): return T({i:np.einsum(s.replace('->','Z->')+'Z',u) for i,u in x.d.items()})
def const(a): w=np.zeros(np.shape(a)+(D,),complex); w[...,0]=a; return T({0:w})
eta=np.diag([1.,-1,-1,-1])
def weyl2_cubic(K,E,pols,polys):
    h={}
    for n in range(3):
        w=np.zeros((4,4,D),complex)
        for p,c in enumerate(polys[n]): w[1:,1:,p]=-pols[n]*c         # spatial metric is -(delta + h)
        h[1<<n]=w
    L=T({i:-v for i,v in h.items()})                                   # +h_ij ; metric = -(exp h)
    L2=mul('ab,bc->ac',L,L); L3=mul('ab,bc->ac',L2,L); H=(L+L2*.5+L3*(1/6))*(-1) if EXP else T(h); g=const(eta)+H; ei=const(eta)
    up=mul('ab,bc->ac',ei,H); gi=ei; term=ei
    for _ in range(3): term=mul('ab,bc->ac',up,term)*(-1); gi=gi+term
    # sqrt|g| = exp(tr ln(1+up)/2)
    tr=lambda x:perm(x,'aa->'); u2=mul('ab,bc->ac',up,up); u3=mul('ab,bc->ac',u2,up); l=tr(up)*.5-tr(u2)*.25+tr(u3)*(1/6)
    m=lambda x,y:mul(',->',x,y); sq=const(1.)+l+m(l,l)*.5+m(m(l,l),l)*(1/6)
    dg=diff(g,K,E)                                                     # g_ab,c
    low=(perm(dg,'abc->abc')+perm(dg,'abc->acb')-perm(dg,'bca->abc'))*.5 # Gamma_{a bc}
    Ga=mul('ad,dbc->abc',gi,low); dG=diff(Ga,K,E)                      # G^a_bc,d
    GG=mul('acm,mbd->abcd',Ga,Ga); R=perm(dG,'abdc->abcd')-perm(dG,'abcd->abcd')+GG-perm(GG,'abdc->abcd')
    Ric=perm(R,'abad->bd'); Ru=mul('ab,bc->ac',gi,Ric); Rs=perm(Ru,'aa->')
    Rl=mul('ae,ebcd->abcd',g,R)                                        # R_abcd
    X=mul('ae,ebcd->abcd',gi,Rl); X=mul('bf,afcd->abcd',gi,X); X=mul('cg,abgd->abcd',gi,X); X=mul('dh,abch->abcd',gi,X)
    Q=mul('abcd,abcd->',Rl,X)-mul('ab,ba->',Ru,Ru)*2+m(Rs,Rs)*(1/3)
    return m(sq,Q).d,Rs
def pol(k,s,z=np.array([0,0,1.])):
    n=k/np.linalg.norm(k); q=np.cross(z,n); v=(q+1j*s*z)/np.sqrt(2); return np.outer(v,v)
def tri(k1,k2,k3):
    c=(k3**2-k1**2-k2**2)/(2*k1*k2); a=np.array([k1,0,0.]); b=k2*np.array([c,math.sqrt(1-c*c),0]); return [a,b,-a-b]
def coupling(ks,hel,kind):
    K=tri(*ks); P=[pol(k,s) for k,s in zip(K,hel)]; poly=[[1,-1j*k] if c=='G' else [0,1] for k,c in zip(ks,kind)]
    q,_=weyl2_cubic(K,ks,P,poly); v=q.get(7,np.zeros(D)); a=1j*sum(ks)
    return sum(v[p]*(-1)**p*math.factorial(p)/a**(p+1) for p in range(D)),P,K
if __name__=='__main__':
    def gr(ks,P,K):                                   # Maldacena's graviton three-point shape
        k1,k2,k3=ks; Kt=sum(ks); I=Kt-(k1*k2+k2*k3+k3*k1)/Kt-k1*k2*k3/Kt**2
        t=[np.array(K[1]),np.array(K[2]),np.array(K[0])]                 # e_ij e_kl e_mn contracted with t_ijk t_lmn style tensor
        W=0
        d=np.eye(3)
        tt=lambda:0
        V=np.einsum('i,jl->ijl',K[1],d)+np.einsum('j,li->ijl',K[2],d)+np.einsum('l,ij->ijl',K[0],d)
        return I*np.einsum('ia,jb,lc,ijl,abc->',P[0],P[1],P[2],V,V)
    f=lambda x:'%+.6f%+.6fi'%(x.real,x.imag)
    print('momenta          hel         GGG/known  GGP      GPP                      PPP                      PPP*K^2/(e.e.k.k)')
    for ks in ((1.,1.,1.),(1.,1.2,1.5),(2.,1.1,1.4),(1.,3.,2.5),(1.,1.,1.9)):
        for hel in ((1,1,1),(1,1,-1),(1,-1,1)):
            r={c:coupling(ks,hel,c) for c in ('GGG','GGP','GPP','PPP')}; s=gr(ks,r['GGG'][1],r['GGG'][2]); Kt=sum(ks); k1,k2,k3=ks
            I=Kt-(k1*k2+k2*k3+k3*k1)/Kt-k1*k2*k3/Kt**2
            print(ks,hel,f(r['GGG'][0]/s),'%.0e'%abs(r['GGP'][0]),f(r['GPP'][0]),f(r['PPP'][0]),f(r['PPP'][0]*Kt**2/(s/I)))
    # moving the sideways direction or the size of all momenta must not matter
    a,_,_=coupling((1.,1.2,1.5),(1,1,-1),'PPP'); b,_,_=coupling((2.,2.4,3.),(1,1,-1),'PPP'); print('doubling all momenta changes PPP by',abs(a-b))
