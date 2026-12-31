from fractions import Fraction as Q
from pathlib import Path
import csv,io,sys
assert __debug__
a=Q(26,25)
b=Q(47,50)
assert b-Q(554,607)==Q(829,30350)
assert 8*10>8*Q(5,2)**2
f=io.StringIO()
w=csv.writer(f,lineterminator='\n')
w.writerow(['step','t','W','D','exact','linear','loss','shared'])
for i in range(129):
    t=Q(i,128)
    W=a*(1-t)**2
    D=a*t*t
    exact=min(W,D)
    u=min(t,1-t)*2
    linear=u*a/4
    loss=u*(1-u)*a/4
    assert linear-loss==exact
    for j in range(65):
        p=Q(j,64)
        assert a*(p*(1-p)+(p-t)**2)==p*W+(1-p)*D>=exact
    w.writerow([i,t,W,D,exact,linear,loss,a*t*(1-t)])
p=Path('slices.csv')
if '--write' in sys.argv:p.write_text(f.getvalue())
assert p.read_bytes()==f.getvalue().encode()
print('Three-vertex lower bound exact on 129 slices, 8385 mixtures. Gap 829/30350.')
