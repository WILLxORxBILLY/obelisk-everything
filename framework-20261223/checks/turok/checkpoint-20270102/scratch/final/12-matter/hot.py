"""Two follow-ups.  1: is the boson/fermion bit fair at each level?  (the hot average is in count.py)  2: a balanced world whose circle flips the fermion sign."""
import numpy as np
from math import pi
from mpmath import besselk,mp
from energy import *
import menu as Mn
W={NAMES[co]:(dict(mt),co) for mt,(co,g) in allowed().items()}
print('1. the bit "boson or fermion": m = (B-F)/(B+F), fairness delta = 1-m^2, by level')
for nm,(M,co) in W.items():
    B,F=count(M); o=[]
    for i in range(1,17):
        b,f=int(B[i][i-1]),int(F[i][i-1]); o.append('%.6f'%(1-((b-f)/(b+f))**2) if b+f else '-')
    print('   %-19s'%nm,' '.join(o[k] for k in (0,1,2,3,5,8,11,15)))
# 3. type II: balanced in 10 dimensions, but fermions change sign going round the circle.  Each state counted by theta2^4/eta^12 on both sides
D=np.array(Mn.mul(Mn.T4[2],Mn.E12)[1:],float)[::2]; print('2. states per side at mass^2=4N:',D[:5].astype(int))
def Vtw(R):
    s=0
    for m in range(1,40,2):
        a=pi*R*R*m*m; s+=D[0]**2*24/a**5
        for N in range(1,len(D)): b=4*pi*N; s+=D[N]**2*2*(b/a)**2.5*float(besselk(5,2*np.sqrt(a*b)))
    return -R*s
print('   energy:',' '.join('R=%.2f: %.4g'%(R,Vtw(R)) for R in (1.45,1.6,1.8,2.,2.5,3.,4.,6.)),' ; below R=sqrt(2) a tachyon appears'); print('   last term kept at R=1.45, relative: %.0e ; R^9 V at large R: %.3f (massless states only: %.3f)'%(D[-1]**2*2*((4*pi*(len(D)-1))/(pi*1.45**2))**2.5*float(besselk(5,2*np.sqrt(4*pi*(len(D)-1)*pi*1.45**2)))*1.45/abs(Vtw(1.45)),Vtw(8.)*8**9,-D[0]**2*24/pi**5*sum(m**-10. for m in range(1,40,2))))
