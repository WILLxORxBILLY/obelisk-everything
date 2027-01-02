"""Exact algebraic comparisons bracketing where the native game beats 14/15."""
import sympy as s,json
from decimal import Decimal,getcontext
getcontext().prec=80
def support(z):
    def part(k):
        l=lambda x:(z-x)**(-k)
        d=(l(20)-l(4))/8
        return l(4)+(l(100)-l(4))/16+5*d/9,l(4)+(l(-4)-l(4))/2+4*d/9,d*2/9
    a,b,c=part(1)
    h=((a-b)**2+20*c*c)**s.Rational(1,2) if isinstance(z,s.Rational) else ((a-b)**2+20*c*c).sqrt()
    m=(a+b+h)/2
    x,y,w=part(2)
    F=2*m*m/(x+y+((a-b)*(x-y)+20*c*w)/h)
    return F,(z-F/m)
# Selection only by Decimal. Neither endpoint nor its inequalities use the decimal result.
lo=Decimal(101);hi=Decimal(200)
for _ in range(60):
    mid=(lo+hi)/2
    if support(mid)[1]*3>260:lo=mid
    else:hi=mid
scale=10**10
k=int(lo*scale)
def positive(x):
    # Quadratic number A+B sqrt(d) checked by signs and rational squaring.
    x=s.expand(s.radsimp(x));d=next(t for t in s.preorder_traversal(x) if t.is_Pow and t.exp==s.S.Half)
    a=x.coeff(d,0);b=x.coeff(d,1)
    assert a.is_Rational and b.is_Rational and d.base.is_Rational and a+b*d==x
    return bool((a>0 and (b>=0 or a*a>b*b*d.base))or(b>0 and b*b*d.base>a*a))
out=[]
for i in [0,1]:
    z=s.Rational(k+i,scale);F,h=support(z)
    cut=s.Rational(int(s.floor(s.N(F,30)*10**9))+i,10**9)
    assert positive((-1)**i*(F-cut)) and positive((-1)**i*(3*h-260))
    out.append([str(z),str(cut)])
print(json.dumps(out))
