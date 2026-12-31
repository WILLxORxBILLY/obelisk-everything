from math import comb, isqrt
from fractions import Fraction as F
from pathlib import Path
import sys,io,csv
assert __debug__
def at0(n):
    if n%2:return F()
    j=n//2
    x=F(comb(n,j),4**j)
    assert x*x<=F(1,j+1) and 4*j*x*x>=1
    return (-1)**j*x/(j+1)
f=io.StringIO()
w=csv.writer(f,lineterminator='\n')
w.writerow(['n','dimension','lambda','coefficient','negative_from_four','negative_rank'])
total=F()
k=0
for n in range(4,257):
    d=(n+1)*(n+2)*(2*n+3)//6
    l=n*(n+3)
    v=-3*at0(n)/(l-4)-6*n*at0(n-1)/(l*(l-10))
    assert n*(d*v)**2<=256
    assert (v<0)==(n%4 in [0,1])
    if v<0:
        total-=d*v
        k+=d
    w.writerow([n,d,v,v*d,total,k])
p=Path('modes.csv')
if '--write' in sys.argv:p.write_text(f.getvalue())
assert p.read_bytes()==f.getvalue().encode()
assert F(4*4*2,3*4)*F(8,3)**3<64
assert 32*3+16<=128 and F(2064,4**3*2)<17
assert 407+32*F(9,4)+17<500 and 500**2*48<3500**2
print('253 modes. Negative multiplicity from degree four through 256',k)
print('Amplitude, curvature, cap tail and smoothing constants passed.')
