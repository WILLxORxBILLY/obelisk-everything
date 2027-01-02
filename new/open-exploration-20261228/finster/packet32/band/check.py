from fractions import Fraction as F
assert __debug__
assert 4*8**3==2048 and F('6.73')**4>2048
assert (F('.215')*32+F('.045')*128)*7*F('6.73')+2*F('1.88')<630
assert F(7,800)*121>F('.94') and F(2,11)*6>1
# Abstract two-ray stress test. The bank and exterior each pass alone.
# Total minimum at exterior mass one. A tighter penalty fails.
for c in (F(1,10000), F(1,8),F(1,2)):
    k=c*c/2
    gap=c*c-k
    assert k>0 and gap>0 and c*c-2*c*c+k==-gap
    assert k+gap==c*c and k+gap/2<c*c
print('compactness, root transport and separation constants PASS')
print('abstract two-ray control, individual signs positive, joint sign negative PASS')
assert 101*256*F(575,16)**8 < 2**56
l=F(77459666924,10**11)
r=l+F(1,10**11)
assert l**2<F(3,5)<r**2
assert 619838<100/((1-l)/2)**4<100/((1-r)/2)**4<619839
print('101-coordinate count, 619838 band bound, 56-bit bound PASS')
