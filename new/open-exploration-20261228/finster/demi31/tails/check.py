from fractions import Fraction as R
assert __debug__
D=R('1e-9')
f=R('1e-21')
d=R('9e-7')
g=R('3e-15')
a=R('.003')
r=R('5e-8')
assert 3*f==a*D**2 and 3*f < 9*(D/10)**2
assert R(2)*D**2<(4*D-D-D)**2
assert R(1,16)-6*D>R('.06') and R(1,16)+6*D<R('.063')
assert 2*f<R('.06')*(1-f)
assert d*d+r*r<R('1e-12')
assert 65+30000*R('1e-6')<66
assert 10+32*d<=11 and R('.006')-76*d>R('.005')
assert 76*D<1 and 19*59+R(11,3)<1200 and R('.005')*D>g
assert R('1.582')**2>R('2.5')
assert 4*R('1.582')+8*r<7
assert R('2.583')*4<11
assert max(R('.14')*14,R('.14')*4,R(11,2)+R('.36')*14,
           R('.32')*11+R('.18')*14,(32*4+R(43,2)*14)/75)<20
assert R('.08')*6*D+12*D<R('.0002')
assert (R('15.04')*5+42)*19+R('15.04')/3<2300
assert R('.0048')*d*d>g
surplus=2*g*(1-f)-(2300**2+R('.94'))*f
assert surplus>R('7e-16')
# An unrestricted residual can have zero self price in the relaxed table.
# The conditional cross-price inequality is then a sharp scalar test.
for b in [R('1e-30'),R('1e-21'),R(1),R(10)]:
    p=2*b/(R('.94')+2*b)
    val=lambda x:(1-x)**2*R('.94')+2*x*(1-x)*(R('.94')+b)
    assert val(p)==R('.94') and val(p/2)>val(p)>val((p+1)/2)
print('all size and interaction estimates PASS')
print('remaining price margin per outside mass at cutoff',surplus)
print('mixture boundary and both strict directions PASS')
