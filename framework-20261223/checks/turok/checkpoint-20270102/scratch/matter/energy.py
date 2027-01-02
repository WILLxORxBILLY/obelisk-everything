"""Loop energy of each world on a hidden circle of size R.  V = -(1/2) int over donut shapes of (bosons - fermions), units (4 pi^2 alpha')^(-d/2)=1.
States are counted exactly: c[i][j] = bosons minus fermions with left weight i/2-1 and right weight j/2-1/2."""
import numpy as np
from math import pi
import menu as Mn
from menu2 import allowed,massless
NN=Mn.N
half=lambda a,s:[(x+s*y)//2 for x,y in zip(*a)]
C={'O8':half((Mn.T4[3],Mn.T4[4]),1),'V8':half((Mn.T4[3],Mn.T4[4]),-1),'S8':[x//2 for x in Mn.T4[2]],'O':half((Mn.T8[3],Mn.T8[4]),1),'V':half((Mn.T8[3],Mn.T8[4]),-1),'S':[x//2 for x in Mn.T8[2]]}
C={k:np.array(v,object) for k,v in C.items()}
def count(M):                                         # exact signed counts; also bosons and fermions separately
    B=np.zeros((NN,NN),object);F=np.zeros((NN,NN),object)
    for (x,y,z),m in M.items():
        o=np.outer(Mn.mul(Mn.mul(C[y],C[z]),Mn.E24),Mn.mul(C[x+'8'],Mn.E12))*m
        if x=='S': F=F-o
        else: B=B+o
    return B,F
xg,wg=np.polynomial.legendre.leggauss(44)
def low(c,pw,R=None):                                 # part sqrt(1-x^2) < y < 1
    c=np.array(c,float); tot=0; i=np.arange(NN)/2-1; j=np.arange(NN)/2-.5; n,w=np.meshgrid(np.arange(-12,13),np.arange(-12,13)); 
    for a,wa in zip((xg+1)/4,wg/4):
        lo=np.sqrt(1-a*a); y=lo+(1-lo)*(xg+1)/2; wy=wg*(1-lo)/2
        for yy,ww in zip(y,wy):
            t=a+1j*yy; Z=np.exp(2j*pi*t*i)@c@np.exp(-2j*pi*np.conj(t)*j); L=1.
            if R: L=(np.exp(2j*pi*t*((n/R+w*R)/2)**2-2j*pi*np.conj(t)*((n/R-w*R)/2)**2)).sum()
            tot+=2*wa*ww*yy**(-pw)*(Z*L).real
    return tot
def high(c,pw,R=None):                                # part y > 1: the sideways average keeps only states with equal weights
    from mpmath import gammainc,mpf
    tot=0; s=pw-1; f=lambda E:(1/s if abs(E)<1e-12 else float(gammainc(-s,2*pi*E)*(2*pi*E)**s)); T={}
    for n in (range(-7,8) if R else (0,)):
        for w in (range(-7,8) if R else (0,)):
            pL=((n/R+w*R)/2)**2 if R else 0; pR=((n/R-w*R)/2)**2 if R else 0
            for i in range(NN):
                j=i-1+2*n*w                           # i/2-1+nw = j/2-1/2
                if 0<=j<NN and c[i][j]:
                    E=i/2-1+j/2-.5+pL+pR
                    if E<-1e-12: return -np.inf if c[i][j]>0 else np.inf
                    if E<9: tot+=float(c[i][j])*f(E)
    return tot
def V(c,R=None): pw=5.5 if R else 6.; h=high(c,pw,R); return -.5*(low(c,pw,R)+h) if np.isfinite(h) else -np.inf
NAMES={(1,0,0,0,0):'SO(32), no balance',(1,0,0,1,0):'SO(16)xE8',(1,1,0,0,0):'SO(32), balanced',(1,1,1,1,-1):'SO(16)xSO(16)',(1,1,1,1,1):'E8xE8, balanced'}
if __name__=='__main__':
    for mt,(co,g) in allowed().items():
        M=dict(mt); ta,b,f=massless(M); B,F=count(M); c=B-F; lev=[int(c[i][i-1]) for i in range(1,8)]
        print('%-20s signed count per level (from mass^2=-1/2 up in half steps): %s'%(NAMES[co],lev))
        if not c.any(): print('      energy exactly 0 at every size: every boson is matched by a fermion'); continue
        v=V(c); print('      energy in 10 flat directions:',v)
        if np.isfinite(v):
            Rs=(1/3,.5,.6,.75,.9,.97,1.,1.03,1/.9,1/.75,1/.6,2.,3.,5.); print('      on a circle:',' '.join('%.2f:%.5f'%(r,V(c,r)) for r in Rs)); print('      V/R at R=5, 8: %.5f %.5f'%(V(c,5.)/5,V(c,8.)/8))
