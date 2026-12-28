"""mpmath interval checks for the positive q theorem; run without -O."""
from mpmath import iv
iv.dps=50
I=iv.mpf
Q=I(['10.001174053854019','10.001174053854022']);t=I(['.00502338769662516','.00502338769662519']);g=I(['.95319319909172232','.95319319909172235']);v=Q*t/2; A=1+Q*t*t/4; h=I('1.5'); gq=I('.6')
r=I(['0','.02445']); y=I(['1.456','1.5']); k=1-r; H=k+(1+k)**2*y**2; f=h**2-y**2; C=A+v*r
l0=1-r*k
assert 2*Q*l0-2*v*r>0
s=I(['-.02995','.02995'])
for G in [g,gq]:
    d11=-2*(1-s)*(A-v*(1+s)-G*k)-v*(1-s)**2
    d22=2*(k+s)*(A-v*(s-k)+G)-v*(k+s)**2
    d12=G*(1+k)*y*(1-k-2*s)
    assert abs(d11)+abs(d12)<5 and abs(d22)+abs(d12)<5
assert C*I('1.03')**4*2*f/H<I('.05')
assert (g-gq)*H-10*f>I('1.9')
assert (g-gq)*H+10*f+(2*Q*l0-2*v*r)*I('.02995') < I('5.45')
print('negative q cone: tr Kq >= 10 abs(q) implies strict loss at q != 0')
print('positive q full box: residual <= face envelope - 1.9 q - .55 tr Kq - common-power square')
