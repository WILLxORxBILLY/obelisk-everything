from joins2 import Lat
from rest import Rest
for n in (6,12,96):
    L=Lat(n,6.0); print("bare Mc n",n, sum(L.a[t]*L.dep[t] for t in L.core)/L.acore)
import sys
for j in (1,2):
  for Rm in (6.0,9.0,12.0):
    R=Rest(12,j,Rmax=Rm,mu_t=1.0); pts=R.branch(40.0 if j==1 else 400.0); gf,xf=R.fold(pts); m=R.measures(xf,gf)
    print("mu_t=1 join",j,"Rmax",Rm,f"least {gf:.7f} U={m['U']:.7g} M={m['M']:.6f}",flush=True)
