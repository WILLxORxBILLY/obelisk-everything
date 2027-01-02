"""Which way do the loops push Turok's field?  Every number in the report comes from here."""
import os; os.environ["OPENBLAS_NUM_THREADS"]="2"
import numpy as np, sympy as sp
# 1. the on-shell bit: ghost -> two normal quanta, from L3 = -lam box(f)(df)^2, kinetic -1/2 s(s-b)|f|^2
lam,b,s1,s2,s3,d23=sp.symbols('lam b s1 s2 s3 d23',real=True)
d12=-s2-d23; d13=-s3-d23; S1=s2+s3+2*d23
V=-2*lam*(S1*d23+s2*d13+s3*d12)
on=sp.simplify(V.subs({s2:0,s3:0}).subs(d23,b/2)); bb=sp.symbols('bb',positive=True)
A=sp.simplify(on.subs(b,bb)/bb**sp.Rational(3,2))
print('1. on-shell vertex',on,'| with legs normalised by 1/sqrt(b): amplitude',A)
print('   width/mass = A^2/(32 pi b) =',sp.simplify(A**2/(32*sp.pi*bb)))
print('   vertex when all three are massless on-shell:',V.subs({s2:0,s3:0,d23:0}))
# 2. ghost (length -1, mass^2 M) coupled to normal pairs (length +1) at mass^2 sigma>0
def f(z,M,g,L=40.):            # g2(sigma)=g sigma e^{-sigma/L}/(1+sigma)^2 : positive everywhere, zero at threshold
    x,w=np.polynomial.legendre.leggauss(4000); u=(x+1)/2; sg=u/(1-u)*1.0; w=w/2/(1-u)**2
    r=g*sg/(1+sg)**3
    return z-M+np.sum(w*r/(z-sg)), 1-np.sum(w*r/(z-sg)**2)
def rho(sg,g): return g*sg/(1+sg)**3
def root(M,g):
    z=M+1j*max(1e-3,np.pi*rho(M,g))
    for _ in range(200):
        F,D=f(z,M,g); dz=F/D; z=z-dz
        if abs(dz)<1e-13: break
    return z,abs(f(z,M,g)[0])
print('2. ghost above threshold, M=1; leading guess Im = pi*rho(M)')
for g in (.02,.05,.1,.3,1,3):
    z,e=root(1.,g); print('   g=%-5s root %.6f %+.6fi  guess %.6f  residual %.0e'%(g,z.real,z.imag,np.pi*rho(1,g),e))
# winding count of zeros on the first sheet (argument principle), and the same count for a normal level
def count(M,g,sign,eps=2e-3,R=400.):
    x,w=np.polynomial.legendre.leggauss(3000); u=(x+1)/2; sg=u/(1-u); w=w/2/(1-u)**2; r=g*sg/(1+sg)**3
    F=lambda z: z-M+sign*(w*r/(z[:,None]-sg)).sum(1)
    t=np.concatenate([np.geomspace(1e-4,R,3000)])
    up=t+1j*eps*(1+t); lo=np.conj(up); th=np.linspace(np.angle(up[-1]),2*np.pi-np.angle(up[-1]),4000); big=abs(up[-1])*np.exp(1j*th)
    a0=np.angle(up[0]); arc=abs(up[0])*np.exp(1j*np.linspace(2*np.pi-a0,a0,400))
    c=np.concatenate([up,big,lo[::-1],arc]); v=np.concatenate([F(k) for k in np.array_split(c,40)])
    return int(round(np.sum(np.angle(v[1:]/v[:-1]))/2/np.pi))
print('   zeros on the first sheet: ghost',[count(1.,g,+1) for g in (.1,.3,1,3)],' normal level',[count(1.,g,-1) for g in (.1,.3,1)])
# 3. finite model: one ghost + K normal levels; smallest coupling that makes a complex pair
def H(M,g,K,smax=6.):
    sg=(np.arange(K)+.5)*smax/K; v=np.sqrt(rho(sg,g)*smax/K); h=np.diag(np.r_[M,sg]).astype(float); h[0,1:]=v; h[1:,0]=-v; return h
print('3. finite model, smallest g with a complex pair:')
for K in (4,8,16,32,64,128,256):
    lo,hi=1e-9,5.
    for _ in range(30):
        m=np.sqrt(lo*hi); lo,hi=(lo,m) if abs(np.linalg.eigvals(H(1.,m,K)).imag).max()>1e-9 else (m,hi)
    print('   K=%3d  g_c=%.5f'%(K,hi))
z=[x for x in np.linalg.eigvals(H(1.,.3,400)) if x.imag>1e-3]; print('   K=400, g=0.3 pair',np.round(z,4),' continuum',np.round(root(1.,.3)[0],4))
# 4. negative probability in the interacting finite model
G=np.diag(np.r_[-1.,np.ones(24)]); h=H(1.,.3,24); lam_,W=np.linalg.eig(h)
i=np.argmax(lam_.imag); j=np.argmin(abs(lam_-lam_[i].conj())); Wi=np.linalg.inv(W)
A=np.outer(W[:,i],Wi[i])-np.outer(W[:,j],Wi[j]); print('4. a process built from the pair has Prob = %.6f'%np.trace(G@A.conj().T@G@A).real)
A0=np.linalg.eigvals(H(1.,1e-4,24)); print('   uncoupled enough (K=24, g=1e-4): max Im',abs(A0.imag).max())
# 5. a ghost BELOW the threshold stays real for small coupling
h=np.diag(np.r_[1.,2+np.arange(200)*.05]); v=np.sqrt(.05*.05)*np.ones(200)*.5; h[0,1:]=v; h[1:,0]=-v
print('5. threshold above the ghost: max Im = %.1e'%abs(np.linalg.eigvals(h).imag).max())
