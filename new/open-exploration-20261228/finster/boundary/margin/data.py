"""Exact radius curves and constants for the perturbation argument."""
from fractions import Fraction as Q
from pathlib import Path
import sys
if not __debug__:raise SystemExit('assertions required')
assert Q(15812,10000)**2>Q(5,2)
assert 2*Q('1.5812')+Q(1,16)<Q('3.23')
assert Q('2.5812')+Q(1,64)<Q('2.6') and Q('2.5812')**2<Q('6.7')
assert 1-Q('3.23')/16>Q('.89')**2
assert (1+Q('6.7')/Q('.89'))*Q('2.6')+Q('5.1')/Q('.89')<28
assert Q('4.4')*34+Q('.86')*Q('5.1')<192
assert Q(7,2)**2-Q('.86')<192//16
assert Q(384,7680000)==Q(1,20000)
print('PASS inverse, differential, clipping and perturbation constants')
out='index,A,W_single_radius,WD_same_star,lower,threshold\n'
for i in range(101):
    m=Q(i,100)
    a=2+m/2
    w=Q(7,50)*(a-1)**2+4*a/10
    c=Q(7,50)*Q(3,2)+(4-Q(3,2))/2
    assert c==Q(73,50)
    base=Q(47,50)
    p=((1-m)**2+m**2)*base+2*m*(1-m)*c
    gap=(a-2)*(5-2*a)/2500
    assert min(p,w)>=base+gap
    out+=','.join(map(str,[i,a,w,p,base+gap,gap/384]))+'\n'
f=Path('examples.csv')
if sys.argv[1:]==['--write']:f.write_text(out)
assert f.read_text()==out
print('PASS 101 exact radial bounds and two realized curves')
