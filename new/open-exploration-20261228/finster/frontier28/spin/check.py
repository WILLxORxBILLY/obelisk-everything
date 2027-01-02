"""All scalar envelopes in 186 and symbolic check of both inverse formulas."""
from fractions import Fraction as F
import sympy as S
assert __debug__
g,u,v,z,b0,b1,b2,b3=S.symbols("g u v z b0 b1 b2 b3")
P=lambda u:z*z-2*u*z+g
def inverse(a,b):
    return ((b2+2*a*b3-b0/g)*z+b1-g*b3+2*a*b0/g)/(2*(a-b))
assert S.cancel(inverse(u,v)*P(v)+inverse(v,u)*P(u)-b3*z**3-b2*z**2-b1*z-b0)==0
# Exact countercontrol for the lost determinant factor in e3.
X=S.diag(2,2,-1,-1)
assert (X*X).charpoly().all_coeffs()[-2]==-(X*X).det()*(X*X).inv().trace()!=-4*(X*X).inv().trace()
k=F('.999')
assert (F('.04')+(F('.833')/3+F('.556'))*(1-k*k))/F('.833')<F('.051')
assert (F('.8')+F(4,27))*F('.051')<(F(4,9)-F('.2'))**2
assert F('.003')/2>F('.01')*F('.14')
small=F('.001')
assert F('.24')*F('.501')/F('2.8')<F('.05')
a=F('.4')
assert F('.05')/a**2+F('1.001')**2/F('2.4')**3+F('.005')**2/(a*a*F('.399'))<a
assert 1/F('2.4')**2+a*small<F('.19')
assert 2*F('2.6')*F('.05')+(1+small*F('.05'))**2<2
assert 6*(28+F('5.3')**2)<350
assert 4*F('2.25')**2*(5*a+F('.19')**2)<100
cost=lambda c,b,a,t:max(b+7*c+t,a+F('2.25')*c+7*t)/8
assert cost(10,494,388,144)<200 and cost(0,24,48,24)<=27
assert F('10.4')+1<12 and F(27,200)<1
assert (8*F('.13'))**2*F('.988')**3>1 and 100+144*F('.13')<120
assert 7*120+F('.43')*144<1000
p=F(1,10**7)
d=F('.0005')
assert 1000*p*p<4*F('.0005')*d*d
assert 1000*p*p<(1-k*k)*F('.01')**3
assert p<=d/200
print("Factor inversion, e3 negative control, projection, two separated sectors: PASS")
# Middle contact and very small wedge.
assert F('.816')**2<F(2,3) and (F('1.23')-5*d)**2>F('1.5')
assert F('1.816')**2-F('3.003')*5*d>F('1.81')**2
assert F('3.003')*5/F('3.62')<5 and F('15.025')/F('3.62')<5
assert 1+F('.05')*p+F('1.5025')*F('.19')<F('1.4')
assert F('1.4')**2<3
assert 1/F('2.4')+F('.004')/F('.4')<1
assert F('1.5')*F('4.5')*3/8<4
assert F('1.582')+F('1.23')*F('1.582')*F('.001')<F('1.81')*F('.9')
assert F('.72')*d+4*p+F(4,40000)<F('.0005')
assert F('.046')-5*40000*p-3*p>F('.025')
assert F('3.6')*(1-p)*F('.025')/F('12.5')>F('.006')>F('1.21')*40000*p
# Both determinant and trace-only lower estimates can miss j_h.
s=F('.0001')
assert s*s<k*s/2+F('.68')*(k*s)**2
print("Pencil, low compression and trace-only countercontrol: PASS")
