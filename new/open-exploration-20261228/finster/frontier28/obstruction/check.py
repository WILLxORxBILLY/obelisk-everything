import sympy as s
from fractions import Fraction as F
assert __debug__
p=s.symbols('p',positive=True)
for sign in [-1,1]:
    c=s.Rational(1,9)+sign*4*p/27
    w=s.sqrt(1-c*c)
    V=s.Matrix([[c,w],[w,-c]])
    X=s.diag(s.Rational(5,2)-sign*p,-s.Rational(1,2))
    Y=s.eye(2)+s.Rational(3,2)*V
    h=s.expand((X*Y).trace()/2)
    b=s.expand((X*Y).det())
    assert h==s.Rational(5,4)-sign*p/4-p*p/9
    assert b==s.expand(s.Rational(25,16)*(1-sign*2*p/5))
    assert s.expand((h*h-b)-p*p*(-s.Rational(31,144)+sign*p/18+p*p/81))==0
assert F(-31,144)+F(1,1800)+F(1,810000)<0
assert F(25,16)*(1-F(1,250))>1
assert (F(5,4)/2)**2/4<F('.1')
assert F('.14')/4+F(4,5)+F('2.58')*F('2.5')**2+F('.43')/10000<20
assert F('5.05')/100-F('.999')*4/27<F('-.09')
print("Two real blocks, both hinges closed. Full iid loss exceeds 9p/100.")
