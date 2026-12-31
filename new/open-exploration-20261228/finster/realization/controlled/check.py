"""Exact pi-scaled convolution eigenvalues and directed lower drops."""
from fractions import Fraction as Q
import csv
if not __debug__:raise RuntimeError
def sin(k):return [0,1,0,-1][k%4]
def eigen(k):
 def aux(k):return Q(sin(k),k)
 return 2*(aux(k-1)+aux(k+1))+2*aux(k)+aux(k-2)+aux(k+2)
with open('modes.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow(['m','k','pi_eigen','radius_width','drop_per_p2'])
 for m in range(101):
  k=4*m+5
  d=k*(k*k-4)
  assert eigen(k)==-Q(8,d)
  assert -eigen(k)*Q(7,22)/2-Q(6,100*d)>Q(1,d)
  w.writerow([m,k,eigen(k),Q(1,100*d),Q(1,d*(m+1))])
assert eigen(5)+3*eigen(7)==0
assert Q('1.14')+Q(28,22)-Q(4,315)-Q(12,10500)>2
assert 2*Q(10,11)**2>Q('.94')
print('101 rational bounds, mixed residual and opposite-sign cancellation passed.')
