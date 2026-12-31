"""Report 58. Direct polynomial expansion and exact implication checks."""
from sympy import Rational as Q, Poly, hessian, symbols, cancel, expand
if not __debug__:raise SystemExit('enable assertions')
x,y,m,d,b,c,e=symbols("x y m d b c e")
r=Q(1,2500)
h=Q(3,2)
def atom(x):return 1+h*(1+x)**2,1-9*x/4
a,w=atom(x)
B,v=atom(y)
u=h*(1+x)*(1+y)
p=Q(5,8)-Q('.21')*(a-Q('2.5'))
f=(Q(5,8)-4*p**2/a-Q('2.01')*x+Q('2.05')*x*x)
assert cancel(f-(26781*x**4+15474*x**3+199*x**2)/(15000*x**2+30000*x+25000))==0 and 199>15474*r
for t in (-r,r):
    A,W=atom(t)
    assert Q('2.498')<=A<=Q('2.502') and Q('.998')<W**2<Q('1.002') and 0<W<Q('1.001')
    assert abs(4*p.subs(x,t)/A-1)<Q('.001')
    assert abs(A-1-h)<=Q('.002') and W*A<Q('2.51')
    assert abs(x.subs(x,t))==r
assert Q('1.001')*Q('2.502')<Q('2.505')
R=w*v*((4-u)*a*B/5+h*h*(1-u))-(w*w*(a+h)**2+v*v*(B+h)**2)/16
terms=Poly(R+3*(x+y)-Q(27,8)*(x*x+y*y)-Q(93,8)*x*y,x,y).terms()
assert all(sum(k)>=3 for k,v in terms)
sz=sum(abs(v) for k,v in terms)
print('Higher coefficient absolute sum',sz)
assert sz<107 and sz*r<Q('.05')
z=Q(3,7)*(Q(5,2)*b+3*c+h*e)**2+Q('5.25')*b*b-Q('4.5')*(b+c)**2
A=hessian(z-b*b/10+Q('1.25')*c*c+100*e*e,(b,c,e))/2
mins=[A[:i,:i].det() for i in range(1,4)]
assert min(mins)>0
print('Vector block leading minors',mins)
assert Q('2.4')*Q('.94')>Q('1.5')**2
assert Q('6.7')-Q('1.25')*Q('1.001')*Q('1.13')-100*Q('2.51')*r*r-Q('2.44')*Q('2.51')*Q('.502')>Q('2.18')
assert Q('1.25')*Q('1.001')+Q('2.44')*Q('2.51')*Q('.9')<Q('6.8')
assert Q('.18')>Q('.1')*34**2*r*r
# Expansion of the spread and the cubic harmonic.
def phi(c):return (1+c-u)*(c+h)**2
assert expand((4*phi(c)+phi(c+d)+phi(c-d))/6 - phi(c)-(c+(4-u)/3)*d*d)==0
K=c**3+c*d*d-Q(3,7)*m*c
Q2=c**2+d*d/3-m/5
assert not expand(K+(4-u)*Q2+(Q(3,7)*m+h*h+2*h*(1-u))*c+(4-u)*m/5+h*h*(1-u)-phi(c)-(c+(4-u)/3)*d*d)
print('Angular polynomial and lifted moment expansion checked')
# All constants used for graph extraction, evaluated with rational decimals.
for u0 in (Q('1.498'),Q('1.502')):
    pr=Poly((c+h)**2-(c+(4-u0)/3)*(u0-1-c)-Q('.4'),c)
    assert pr.discriminant()<0 and pr.LC()>0
    assert pr.nth(1)>0 and pr.nth(0)+Q('.4')>Q('1.8')
    # derivative in u is (u-1-c)/3 - c - (4-u)/3, not constant.
# Uniform bound for all u, using both factors separately on A,r >=0.
pr=Poly((c+h)**2-(c+Q('.834'))*(Q('.502')-c)-Q('.4'),c)
assert pr.discriminant()<0 and pr.LC()>0 and pr.nth(1)>0 and pr.nth(0)+Q('.4')>Q('1.8')
assert (Q('2.051')**2+Q('1.39')*Q('.049'))<3*Q('1.498')
assert 2*Q('1.335')**2/4+Q('.097')*Q('1.335')<Q('1.5')*Q('1.498')
assert Q('2.55')*r*r+Q('2.01')*r<Q('.000805')
for budget,lm in ((Q('.000805'),Q('.85')),(Q('6.57')*r**2,Q('.99'))):
    assert (Q('.999')-lm)**2*Q('.624')>=16*budget
assert Q('.000805')*128/Q('.85')**2<Q('.144')
assert Q('.144')/Q('1.498')<Q('.097')
assert Q('1.5')*Q('1.002')/Q('.85')**2<Q('2.1')
assert Q('1.5')*Q('1.002')/Q('.99')**2<Q('1.55')
assert Q('6.57')/Q('.99')**2<Q('6.71') and Q('6.71')*128<860
assert Q('5.7')*128/Q('.998')<732
assert 860/Q('1.498')<575 and 732/Q('1.8')<407
assert Q('1.5')*Q('1.498')-Q('1.39')*(575+814)*r*r>2
assert 575*r*r<Q('.0001') and 732*r*r<Q('1.33')*Q('.01')**2
assert (Q('.01')+Q('.6')*Q('.002'))/Q('2.498')<Q('.005')
assert (Q('7.55')+Q('2.25')*Q('1.582'))*r<Q('.0045')
assert Q('7.55')**2>57 and Q('1.582')**2>Q('2.502')
assert (16*Q('1.582')*Q('.0045')+Q('.002')+15*Q('.01'))<2
assert 2*Q('.238')+Q('.238')**2+Q('6.25')*Q('.005')<Q('.57') and Q('.238')**2>Q('11.25')*Q('.005')
print('Price, graph and incidence margins checked')
t=Q(1,50000)
al,ah=atom(-t)[0],atom(t)[0]
assert Q('.14')*(al-1)**2+4*al*(Q(1,16)+Q('.0025')**2)>Q('.94')+Q('.02')*t*t
assert h*h*(1+t)**2<al*Q('.95')**2
assert Q('.14')*Q('3.001')**2+2*Q('.95')**2<Q('3.1')
assert Q('3.1')*Q('.065')**2*16<Q('.21')
assert ah/al<Q('1.01') and h*(1+t)*(1+Q('1.01')*Q('.201'))<2
assert (h*(1+t)-h*(1-t)*Q('.199')/Q('1.01'))<Q('1.21')
assert (h*(1-t)-h*(1+t)*Q('.201')*Q('1.01'))>Q('1.18')
assert 575*t*t+4*Q('1.21')*t<Q('.0001')
assert (575*t*t+ah-Q('2.5')+Q('.2')*(ah-Q('2.5')))/al<Q('.001')
assert Q('.0008')*Q('1.18')**2*5/Q('.0001')>40
print('Transversal and cloud reserve verified')
assert Q(3,8)*Q(36,7)<2 and Q(54,7)-1<7
print('Square reserve implies the soft trace condition across the reduced balanced domain')
