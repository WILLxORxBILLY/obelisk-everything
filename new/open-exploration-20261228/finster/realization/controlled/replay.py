from fractions import Fraction as Q
import csv
if not __debug__:raise RuntimeError
# Integrate the Laurent expansion of twice the hinge on the symmetric semicircle.
def sine(t):return int((1j**(t%4)).imag)
rows=list(csv.DictReader(open('modes.csv')))
assert len(rows)==101
for m,r in enumerate(rows):
 k=int(r['k'])
 assert (int(r['m']),k)==(m,4*m+5)
 coeff=sum(Q(b*sine(k+j),k+j) for j,b in zip(range(-2,3),(1,2,2,2,1)))
 assert coeff==Q(r['pi_eigen'])
 width=Q(r['radius_width'])
 assert width==Q(1,100*k*(k*k-4))
 assert (-coeff*7/22-12*width)/2>(m+1)*Q(r['drop_per_p2'])==100*width
print('All semicircle integrals independently checked.')
