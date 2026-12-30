"""Exact obstruction with the remaining harmonic."""
import sympy as s
if not __debug__:raise SystemExit('enable assertions')
i,x,U,k,C,H,Z,d=s.symbols('i x U k C H Z d')
p=(715*x**7-1001*x**5+385*x**3-35*x)/64
P=(10+10*i**2-27*i)/100
A=s.Rational(1,5)-3*P/2
B=i+3*P/2
L=U*(i*B**2+(1-i)*P**2/4-A**2)-2*k*P-C*x-H*(x*x-s.Rational(1,5))-Z*(x**3-3*x/7)-d*p
m=-s.Rational(3,5)
j=s.Rational(1,5)
V=L-2*U*(A*x+B*i)*(i-x)
rows=[L.subs(x,1)+(1-i)*(2*k-U*(A+i*B+(1-i)*P/2)),L.subs(x,i),V.subs(x,m)]
total=rows[0]+10*rows[1]+5*rows[2]
assert s.expand(total.subs(i,j))==0
sol=s.solve([r.subs(i,j) for r in rows]+[V.diff(x).subs({x:m,i:j}),total.diff(i).subs(i,j)],[C,H,Z,k],dict=True)[0]
K=s.Rational(3432,225)
h=25*K/32+s.Rational(3861,5000)
z=25*K/32+s.Rational(99,1000)
assert sol[H]==317*U/144-h*d and sol[Z]==281*U/144-z*d and sol[k]==25*U/9-K*d
assert p.diff(x).subs(x,0)==-s.Rational(35,64)
print('forced D solution',sol)
v=s.Rational(19,25)
lo=s.Rational(10050,100000)
hi=s.Rational(10051,100000)
pmin=(715*lo**7-1001*hi**5+385*lo**3-35*hi)/64
pmax=(715*hi**7-1001*lo**5+385*hi**3-35*lo)/64
pv=p.subs(x,v)
theta=max(abs(v*q-t*pv) for q in (pmin,pmax) for t in (lo,hi))/(v+lo)
a=s.Rational(27,500)
b=s.Rational(19,575)
c=99*b/64
bound=s.Rational(73,1000)*K-h*(s.Rational(1,5)-hi*v)**2/(4*a)-z*(lo*v*(v-hi))**2/(4*b)+theta**2/(4*c)
print('theta bound',theta,'d upper coefficient',bound)
assert theta<s.Rational(32,1000) and bound<-s.Rational(9,1000)
print('PASS all degrees')
