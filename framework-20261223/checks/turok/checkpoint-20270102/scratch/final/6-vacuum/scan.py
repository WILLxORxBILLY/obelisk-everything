"""Scan of vacua: is every safe vacuum one with length q = 2 phi0 psi0 + h0^2 >= 0 ?  (k=1, flat space, V=1/2(phi psi+zeta h^2)^2 = 0)"""
from worlds import *
R=sp.Rational; rows=[]
cases=[(1,-z*h0**2,h0,z) for z in (-2,-1,-R(1,2),-R(1,4),R(1,8),R(1,4),R(3,8),R(1,2),R(5,8),R(3,4),1,2) for h0 in (R(1,2),1,R(3,2))]
bad=0; print(' zeta   h0   psi0     q      M^2    lowest(N=2)  lowest(N=3)')
for p0,q0,h0,z in cases:
    Q=float(2*p0*q0+h0**2); e=[]
    for N,L in ((2,5),(3,4)): e.append(lowest(*sector(N,p0,q0,h0,z),L)[0])
    safe=min(e)>-1e-7; rows.append((Q,safe,float(z)))
    print(' %-5s %-4s %-6s %+.3f %+.3f  %+.1e    %+.1e   %s'%(z,h0,q0,Q,-Q/6,*e,'safe' if safe else 'NOT SAFE'))
print('safe with q<0:',sum(s and Q<-1e-9 for Q,s,z in rows),' of',sum(Q<-1e-9 for Q,s,z in rows))
print('q=0: safe',sum(s for Q,s,z in rows if abs(Q)<1e-9),'of',sum(abs(Q)<1e-9 for Q,s,z in rows))
print('q>0 and zeta<0: safe',sum(s for Q,s,z in rows if Q>1e-9 and z<0),'of',sum(1 for Q,s,z in rows if Q>1e-9 and z<0),' ; q>0 and zeta>0: safe',sum(s for Q,s,z in rows if Q>1e-9 and z>0),'of',sum(1 for Q,s,z in rows if Q>1e-9 and z>0))
