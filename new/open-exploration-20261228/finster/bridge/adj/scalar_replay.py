"""Independent rational Sturm verification, polynomial geometry and a nonzero exterior charge."""
import sympy as s
from csv import reader
if not __debug__:raise SystemExit(1)
q=s.Rational
x=s.symbols('x')
def positive(f,l,r):
    P=s.Poly(s.cancel(f).as_numer_denom()[0],x)
    assert P.eval(l)>0 and P.count_roots(l,r)==0
def price(r,A,B,D,E):
    t=sum(r)
    Q=sum(a*a for a in r)
    return q(43,200)*Q-q(9,200)*t**2+E-A*t-B*(Q+t*t)/2-D*(t**3+3*t*Q+2*sum(a**3 for a in r))/6
marks=[tuple(map(q,u)) for u in list(reader(open('marks.csv')))[1:]]
for i,m,a,b,d,e in marks:
    v=m+q(1,20)
    n=price([x/2,x/2],a*a,b*b,d*d,e)
    positive(n-q('.4234')**2/q('8.29468'),q('.8'),4)
    assert n.diff(x).subs(x,4)>0
    positive(price([x/4]*4,a*a,b*b,d*d,e)+q('8.29468')*(x/4)**4,0,q('.8'))
    positive(price([x/3]*3,a*a,b*b,d*d,e),0,q('.8'))
    assert min((n.subs(x,v)-e)*r+e for r in [q(1,2),q(3,2)])>q('.4234')**2/q('8.29468')
m=q(9,1150)
for d in (0,m):
    a=q('.03986')-q('.33')*d
    positive(price([x/3]*3,a,q('.0066'),d,q('.01818')),0,q('.8'))
    n=price([x/2,x/2],a,q('.0066'),d,q('.01818'))
    positive(n-q('.4234')**2/q('8.29468'),q('.8'),4)
    assert n.diff(x).subs(x,4)>0
L=s.cancel(-price([x/4]*4,q('.03986'),q('.0066'),0,q('.01818'))/(x/4)**4)
r1,r2=s.solve(L.diff(x),x)
assert 0<r1<q('.8')<r2 and q('8.29468')<L.subs(x,r1)<q('8.29469')
print('Sharp threshold from direct flat costs, three-root and large-product controls verified.')
# Independently clear the norm-branch comparison in one algebraic variable.
z=s.sqrt(1+x*x)
d=q('.15')/z
T=q('.108')*x/(z*(x+1)**2)
a=q('.226')
gain=q('1.56')*(q('.19964')-q('.843')*d**2)+q('.02')*(8+2*z**2)+q('.36')*d*(8+12*z*z-2*x*(x-1)**2)
norm=4*q('.195')**2+q(5,33)+20*q('.18')**2+q('.01818')
value=gain-norm-q('.9403')+a*a/20-(a/20)**2/T
# remove any higher odd half powers symbolically
num=s.cancel(s.expand(value*z**2))
y=s.symbols('y')
a1=s.Poly(num.xreplace({z:y}).as_numer_denom()[0],y)
assert a1.degree()==1
f,g=a1.nth(0),a1.nth(1)
positive(f,q('1.369'),6)
positive(f*f-(1+x*x)*g*g,q('1.369'),6)
positive(g,6,10)
positive(f+x*g,6,10)
positive(q('.03986')-q('.33')*x-(q('.199649')-q('.8265')*x-q('1.8')*x*x)**2,0,m)
print('Second norm derivation and rational quadratic secant passed.')
# Nonzero determinant, negative product signs. X,Y come from the two indicated spectra.
X=s.diag(3,3,-1,-1)
Y=s.diag(-1,-1,4,2)
P=X*Y
e3=lambda z:-z.charpoly().all_coeffs()[-2]
assert e3(P)==(X.adjugate()*Y.adjugate()).trace()
assert e3(P)==-102
print('Mixed unequal-cell adjugate charge before weights',e3(-P)-e3(P))
t=r1/4
a=q(21);B,b=s.symbols('B b')
l,m=s.symbols('l m')
k=(2*t+a*(B+b))/((a+B)*(a+b))
for y,z in [(B,b),(b,B)]:
    W=s.diag(a,-y)
    Z=s.Matrix([[a*k-z*(1-k),(a+z)*s.sqrt(k*(1-k))],[(a+z)*s.sqrt(k*(1-k)),a*(1-k)-z*k]])
    assert s.cancel((W*Z).trace()-2*t)==0
    assert s.cancel((W*Z).det()-a*a*B*b)==0
assert q('.15')<t<q('.17')
assert 8+3*(4*(1+20**2)+2*19**2)-40*(19**2-1)<0
print('Genuine two-block sharp pair: both traces and products independently recovered.')
