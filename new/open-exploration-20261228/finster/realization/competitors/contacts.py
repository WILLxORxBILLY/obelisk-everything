"""Display ledger for the scalar pointwise comparison, exact rational calculations."""
import csv,json
from fractions import Fraction as Q
if not __debug__:raise RuntimeError('Assertions required')
M=[[[Q(t) for t in row]for row in H] for H in json.load(open("zonal.json"))]
with open('contacts.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow(['s','m','slack','wedge_slope','sector'])
 for s in [Q(i,20) for i in range(21)]:
  u=2*s-Q('.9')
  k1,k2,k3=[sum(h[i][j]*u**(i+j) for i in range(5) for j in range(5)) for h in M]
  for m in [Q(i,100) for i in range(-100,101)]:
   h=2*s-1+m*m+2*s*m
   t=Q('.14')*(1-s)**2-Q('.94')*s*s+max(0,h)
   v=(5*k2+21*k3*m)/12
   slack=t-k1*m-k2*(5*m*m-1)/4-k3*(7*m**3-3*m)/4
   sector=m==-1 or Q('-.6')<=m<=Q('.2') or Q('.9')<=m
   if sector:assert slack>=0
   w.writerow([s,m,slack,v,int(sector)])
print('21 inverse squared radii × 201 cosine controls passed.')
