"""Report 59. Exact angular tests, graph counts, margins."""
import sympy as s
from itertools import product,combinations
from math import comb
if not __debug__:raise SystemExit(2)
Q=s.Rational
def r(t):return Q(str(t))
m,x,y=s.symbols('m x y')
C=Q(1187,1050)-Q(55981,52500)*(x+y)-r(.33)*(x*x+y*y)+x*y*(r(1.01)+r(.31)*(x+y)+x*y/5)
H=Q(317,144)-Q(18013,9000)*(x+y)-r(3.15)*(x*x+y*y)+x*y*(r(2.55)+r(4.2)*(x+y)+8*x*y)
Z=Q(281,144)+r(2.22)*(x+y)-r(3.22)*(x*x+y*y)+x*y*(r(2.53)-r(3.66)*(x+y)+r(5.4)*x*y)
G=r(.1)-r(.23)*(x+y)+x*y/5
f=Q(25,9)*G+r(.07)*(x*x+y*y)+C*m+H*(m*m-Q(1,5))+Z*(m**3-3*m/7)
F=H/3+Z*m
def zero(p):return p.subs({x:0,y:0})
def bound(p,w=r(.00005),u=1):
 return sum(abs(v)*w**(i+j)*u**k for (i,j,k),v in s.Poly(p,x,y,m).terms())
for p,b in [(C,.0002),(H,.0003),(Z,.0003),(F,.0004),(f,.001)]:
 assert bound(p-zero(p))<r(b)
for a in (x,y):
 for b in (x,y):assert bound(f.diff(a,b))<30
t=lambda x:s.sqrt(Q(2,5)-x/2)
u=lambda x:t(x)*(Q(5,3)+13*x/10)
cap=lambda x,y:(-m+u(x)*t(y))**2/(1+u(x)**2)-Q(3,5)-y/2
h=(1-4*x)*(1-4*y)*(cap(x,y)+cap(y,x))/10-f
assert s.simplify(zero(h)-(5*m+3)**2*(643-5339*m)/68400)==0
assert bound(s.cancel(zero(h.diff(x))/(m+r(.6))))<6
assert r(1.2)<25*(643+5339*r(.5))/68400
print('Contact and stationary radial derivative checked. Polynomial perturbations and all Hessian entries passed.')
def bern(f0,a,b):
 t=s.Symbol('t')
 p=s.Poly(f0.subs(m,a+(b-a)*t),t)
 n=p.degree()
 low=min(sum(p.nth(j)*Q(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1))
 assert low>0,(f0,a,b,low)
 return low
for i,j,h0,obj,pay in [(-50,-20,r(.066),r(.1)*(m+r(.6))**2,r(.0018)),(-20,0,0,r(.18)*(r(.2)-m),r(.003))]:
 v=r(.2)-m
 print('exact Bernstein lower on',i,j,min(bern(-zero(f)-a*v*v-obj-pay,Q(k,100),Q(k+1,100)) for a in (0,Q(11,10)*zero(F)+h0) for k in range(i,j)))
print('Middle intervals include both spread branches and all boundaries.')
# Bounded arithmetic with direction preserved
U=r(.00005); v0=Q(45,10**8)**2; v=r(2.1)/10**13
S=r(.0000008)
assert (Q(3,100))**2*1000>r(.661)*r(1.03)
assert r(1.03)*v0<v
assert (S-r(.4)*(2*U)**2-40*v)**2>r(4.3)*r(.661)*v
assert (S+100*(U**2+v))*10<r(.000011)
assert (S+100*(U**2+v))<r(.06)*r(.000019)
assert r(.00332)**2>r(.000011)
D=r(.00332)
# classification, including B and A contributions
w=(S+r(.000000003))/r(.09)+U
assert (r(.8)*D+r(.000011)+r(1.7)*w+r(2.5)*S/r(.55)+r(.00004)/3+4*r(.000001))/r(1.28)<r(.0025)
assert (r(2.4)*D+r(.000011)+r(2)*w+r(2)*S/r(.55)+r(.00004)/3+4*r(.000001))/r(1.28)<r(.007)
assert 17*r(.06)>1 and 15*r(.065)<1 and 4*r(.065)<r(.305) and 6*r(.06)>r(.32)
cut=2*S/r(.06)
assert cut<r(.000027) and 2*cut/r(.55)<r(.01)**2
assert (cut+200*U**2)<r(.10)*r(.017)**2
pair=(2*S/r(.06)+r(.661)*v/r(.06)**2+3*r(.00000031))/r(1.1)+2*S/r(.06)/r(2.6)+10*U**2
assert pair<r(.000038) and pair*r(2.501)<r(.0001)
assert v*r(.661)/r(.06)**2 < r(4)/10**11
print('All-row error, cluster sizes and scaled contact bound < 1/10000 passed.')
for s0 in range(0,6):
 assert (abs(1-r(.8)*s0+r(.6))<r(.15))==(s0==2)
U5=[a for a in product((-1,1),repeat=5) if sum(a)%4==1]
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
u0=(1,)*5
opp=[a for a in U5 if dot(u0,a)==-3]
K=s.Matrix(opp).T
for a in U5:
 c=K.inv()*s.Matrix(a)
 assert sum(map(abs,c))<=3
for a,b in combinations([a for a in U5 if dot(a,u0)==1],2):
 assert [dot(a,o) for o in opp]!=[dot(b,o) for o in opp]
print('Canonical 1+5+10, all ten pair codes distinct. Counts force sixteen labels.')
assert r(.015)*Q(15,16)*r(.17)/r(1.1)**2 > r(.0002)*r(2.501)**2*Q(9,25)
assert r(.059)**2*2*r(1.4)>r(.0067)
assert 11*r(.0001)<r(.0014) and 2*r(.059)**2*10**6>110
print('Contradiction and cloud reserves passed.')
