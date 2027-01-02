from s2b import gen, stationary, coneA
from fractions import Fraction as F
for n in [4,8,12,16]:
    P,k,_=gen(n,'ring')
    a={kk:F(1) for kk in range(n)}; rho={kk:F(0) for kk in range(n)}; own={kk:F(0) for kk in range(n)}
    u=stationary(P,k,n,a,rho,own,{(n-1,0):F(1)})
    vol=lambda x:coneA(x)*(x[0]+F(1,2))
    kk=n//2
    ds=u[(kk,kk)]/vol((kk,kk)); di=u[(kk,kk-1)]/vol((kk,kk-1)); dfar=u[(kk,0)]/vol((kk,0))
    print(n,'surface density / far density on band n/2:',float(ds/dfar),' surface/next-in:',float(ds/di))
