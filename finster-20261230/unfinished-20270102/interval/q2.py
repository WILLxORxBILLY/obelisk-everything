"""exact numbers a + b sqrt2 with rational a, b"""
from fractions import Fraction as F
class Q2:
    __slots__=('a','b')
    def __init__(s,a=0,b=0): s.a=F(a); s.b=F(b)
    def _c(o): return o if isinstance(o,Q2) else Q2(o)
    def __add__(s,o): o=Q2._c(o); return Q2(s.a+o.a,s.b+o.b)
    __radd__=__add__
    def __neg__(s): return Q2(-s.a,-s.b)
    def __sub__(s,o): o=Q2._c(o); return Q2(s.a-o.a,s.b-o.b)
    def __rsub__(s,o): return Q2._c(o)-s
    def __mul__(s,o):
        if not isinstance(o,Q2): o=F(o); return Q2(s.a*o,s.b*o)
        return Q2(s.a*o.a+2*s.b*o.b,s.a*o.b+s.b*o.a)
    __rmul__=__mul__
    def inv(s): n=s.a*s.a-2*s.b*s.b; return Q2(s.a/n,-s.b/n)
    def __truediv__(s,o): return s*(Q2._c(o).inv())
    def __pow__(s,n):
        r=Q2(1)
        for _ in range(n): r=r*s
        return r
    def sign(s):
        a,b=s.a,s.b
        if a>=0 and b>=0: return 1 if (a or b) else 0
        if a<=0 and b<=0: return -1
        d=a*a-2*b*b; return (1 if d>0 else -1)*(1 if a>0 else -1)
    def zero(s): return s.a==0 and s.b==0
    def __float__(s):
        from decimal import Decimal,getcontext
        getcontext().prec=60; d=lambda f:Decimal(f.numerator)/Decimal(f.denominator); return float(d(s.a)+d(s.b)*Decimal(2).sqrt())
    def __repr__(s): return f'{s.a}+{s.b}r2'
W0=Q2(0,F(1,2))
