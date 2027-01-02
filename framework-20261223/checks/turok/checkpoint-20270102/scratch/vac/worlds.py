"""One law for all vacua, and which detectors are allowed.  Oscillators: normal w, ghost x, extra scalar h; cut at N quanta."""
import os; os.environ['OPENBLAS_NUM_THREADS']='2'
import numpy as np, sympy as sp, itertools, sys
from functools import reduce
def fock(N,modes,sg,extra):
    M=N+extra; idx=[s for s in itertools.product(range(M+1),repeat=modes) if sum(s)<=M]; pos={s:i for i,s in enumerate(idx)}; D=len(idx); ops=[]
    for m in range(modes):
        a=np.zeros((D,D))
        for s,i in pos.items():
            if s[m]: q=list(s); q[m]-=1; a[pos[tuple(q)],i]=np.sqrt(s[m])
        ops.append(a)
    G=np.diag([float(np.prod([sg[m]**s[m] for m in range(modes)])) for s in idx]); dag=lambda X:G@X.T@G
    x=[(a+dag(a))/np.sqrt(2) for a in ops]; keep=[i for i,s in enumerate(idx) if sum(s)<=N]
    H0=np.diag([sum(s)+1. for s in idx]); return G,H0,x,keep
def field(expr,syms,mats):
    P=sp.Poly(sp.expand(expr),*syms); D=len(mats[0]); out=np.zeros((D,D)); pw=np.linalg.matrix_power
    for mon,c in P.terms():
        if sum(mon)==0: continue
        f=[pw(m,e) for m,e in zip(mats,mon) if e]; A=reduce(np.matmul,f); B=reduce(np.matmul,f[::-1]); out+=float(c)*(A+B)/2
    return out
def lowest(G,gens,L,cap=260):
    n=len(G); gens=[g/np.linalg.norm(g,2) for g in gens]; basis=[np.eye(n)/np.sqrt(n)]; new=basis[:]; flat=np.array([basis[0].ravel()])
    for _ in range(L):
        nxt=[]
        for X in new:
            for Y in gens:
                Z=(Y@X).ravel(); z=np.linalg.norm(Z)
                if z<1e-12: continue
                Z=Z/z
                for _ in range(2): Z=Z-flat.T@(flat@Z)
                m=np.linalg.norm(Z)
                if m>1e-6 and len(flat)<cap: Z/=m; flat=np.vstack([flat,Z]); nxt.append(Z.reshape(n,n))
        new=nxt
        if not new or len(flat)>=cap: break
    B=flat.reshape(-1,n,n); g=np.diag(G); BG=(g[:,None]*B.transpose(0,2,1)*g[None,:]).transpose(0,2,1).reshape(len(B),-1)
    K=BG@flat.T; return np.linalg.eigvalsh((K+K.T)/2)[0],len(B)
p,q,h=sp.symbols('p q h')
def sector(N,p0,q0,h0,zeta,dets=(),with_h=True):
    G,H0,x,keep=fock(N,3 if with_h else 2,(1,-1,1) if with_h else (1,-1),4); P=(x[0]-x[1])/np.sqrt(2); Q=(x[0]+x[1])/np.sqrt(2); m=[P,Q]+([x[2]] if with_h else [])
    sy=[p,q]+([h] if with_h else [])
    V=sp.Rational(1,2)*((p0+p)*(q0+q)+zeta*(h0+h)**2 if with_h else (p0+p)*(q0+q))**2; V=sp.expand(V); Pl=sp.Poly(V,*sy); V=sum(c*reduce(lambda a,b:a*b,[s**e for s,e in zip(sy,mm)]) for mm,c in Pl.terms() if sum(mm)>1)
    r=np.ix_(keep,keep); gens=[H0[r],field(V,sy,m)[r]]
    for d in dets: gens.append(field(d,sy,m)[r])
    return G[r],gens
if __name__=='__main__':
    R=sp.Rational
    print('1. vacua of the scale-free theory with a scalar h (flat space, V=1/2(phi psi + zeta h^2)^2)')
    print('   phi0 psi0  h0  zeta   vacuum length q=k phi0 psi0   M^2 total   lowest probability N=2, N=3')
    for p0,q0,h0,z in ((1,0,0,-1),(1,0,0,1),(1,1,1,-1),(1,R(1,2),1,-R(1,2)),(1,-1,1,1),(1,-R(1,2),1,R(1,2))):
        e=[lowest(*sector(N,p0,q0,h0,z),L)[0] for N,L in ((2,5),(3,4))]; Q=p0*q0
        print('   %4s %5s %4s %5s      %+.2f                      %+.3f      %+.1e  %+.1e   %s'%(p0,q0,h0,z,Q,-float(Q)/3,*e,'safe' if min(e)>-1e-7 else 'NOT SAFE'))
    print("2. detectors in Turok's flat world (phi0=1, psi0=0): family = free energy, interaction, detector")
    for nm,d in (('none',()),('interaction energy only, psi^2(1+phi)^2',(q**2*(1+p)**2,)),('curvature psi',(q,)),('phi*psi',(p*q,)),('size phi (a mass m*phi)',(p,)),('size squared (a mass^2 phi^2)',((1+p)**2,)),('size times curvature (1+phi)psi',((1+p)*q,))):
        e=[lowest(*sector(N,1,0,0,0,d,False),L)[0] for N,L in ((2,6),(3,5),(4,4))]; print('   %-42s %+.1e %+.1e %+.1e  %s'%(nm,*e,'safe' if min(e)>-1e-7 else 'NOT SAFE'))
    print('3. detectors in the positive vacuum (phi0=psi0=1)')
    for nm,d in (('phi*psi',(p*q+p+q,)),('size phi',(p,)),('curvature psi',(q,)),('phi+psi',(p+q,))):
        e=[lowest(*sector(N,1,1,0,0,d,False),L)[0] for N,L in ((2,6),(3,5),(4,4))]; print('   %-42s %+.1e %+.1e %+.1e  %s'%(nm,*e,'safe' if min(e)>-1e-7 else 'NOT SAFE'))
