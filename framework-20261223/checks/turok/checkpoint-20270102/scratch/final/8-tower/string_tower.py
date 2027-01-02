"""The closed-string tower (Virasoro-Shapiro), units alpha'=4: levels m^2 = n.  s+t+u=0, massless legs.
M = - G(-s)G(-t)G(-u) / ( G(1+s)G(1+t)G(1+u) ).   Level n in the s channel has residue R_n(t) = [ (t+1)...(t+n-1) / n! ]^2 ."""
import sympy as sp, mpmath as mp
from fractions import Fraction as Fr
mp.mp.dps=30
def M(s,t): u=-s-t; return -mp.gamma(-s)*mp.gamma(-t)*mp.gamma(-u)/(mp.gamma(1+s)*mp.gamma(1+t)*mp.gamma(1+u))
def R(n,t): return (mp.rf(t+1,n-1)/mp.factorial(n))**2 if n>0 else 1/mp.mpf(t)**2
print('1. residue formula against the amplitude (n, t, ratio):',[(n,t,mp.nstr(-(M(n+mp.mpf(10)**-12,t))*mp.mpf(10)**-12/R(n,t),10)) for n,t in ((0,-.3),(1,-.3),(2,.7),(5,-1.2))])
# 2. sum rule: M ~ s^(2t-2), so for t=-T<0 the combination s*M falls faster than 1/s and all its parts must cancel
print('2. gravity pole against the tower:   T,  1/T,  sum_{n>=1} (2n-T) R_n(-T),  smallest term')
for T in (.1,.25,.5,1.,1.5):
    f=lambda n:(2*n-T)*R(int(n),-mp.mpf(T)); N=4000; tot=mp.fsum(f(n) for n in range(1,N)); a=1+2*T       # tail ~ C n^-(1+2T)
    C=f(N)*mp.mpf(N)**a; tot+=C*mp.zeta(a,N); print('   %.2f  %s  %s  %s'%(T,mp.nstr(1/mp.mpf(T),8),mp.nstr(tot,8),mp.nstr(min(f(n) for n in range(1,50)),3)))
# 3. how it falls
print('3. fall at fixed angle (90 degrees, between poles): s, log|s^4 M|,  field-theory gravity log|s^4/(stu)|')
for s in (5.5,10.5,20.5,40.5): print('   %5.1f  %8.2f  %8.2f'%(s,mp.log(abs(s**4*M(mp.mpf(s),-mp.mpf(s)/2*mp.mpf('1.013')))),mp.log(abs(mp.mpf(s)**4/(s*(s/2)**2)))))
print('   same, straight ahead (t=-0.05), growth power of s:',mp.nstr(mp.log(abs(M(1e4j,-.05)*1e16)/abs(M(1e3j,-.05)*1e12))/mp.log(10),6),'(expected 2+2t = 1.9)')
# 4. cut the tower at level N: rebuild M from the s and u poles up to N and look at the fall
def cut(s,t,N): return mp.fsum(R(n,t)*(1/(n-s)+1/(n+s+t)) for n in range(0,N+1))
print('4. tower cut at level N, sideways scattering s=40i, t=-1.5:  exact |M| = %s'%mp.nstr(abs(M(40j,-1.5)),4))
for N in (5,20,100,1000): print('   N=%4d  |M_cut| = %s   times s^2 at s=1e5 i: %s (does not vanish)'%(N,mp.nstr(abs(cut(40j,mp.mpf(-1.5),N)),4),mp.nstr(abs(cut(1e5j,mp.mpf(-1.5),N))*1e10,4)))
