import sympy as s
r,u,v=s.symbols('r u v')
q=s.Rational
a=s.sqrt(2);d=(a-1)**2/7;c=1-a/2-d
y=(1-2/(r+a)-d)/c
delta=2-r*r
base=(q('27.45')-q('19.8')*delta)*delta-q('28.2')*(q('.825')*y*delta-(1-y)**2)
pol=s.Poly(s.cancel(base*(r+a)**2*c**2/(a-r),extension=a),r)
p=s.Poly(pol.as_expr().subs(r,1+(a-1)*u),u,extension=a)
assert __debug__
def pos(z):
    z=s.radsimp(z).expand()
    b=z.coeff(a)
    k=z-b*a
    assert b.is_Rational and k.is_Rational
    assert k>0 and (b>=0 or k*k>2*b*b) or b>0 and (k>=0 or k*k<2*b*b)
pos(c)
pos(y.subs(r,1)-q(40,73))
T=1/(q(104,35)*7*d)
pos(T-q('1.96148'))
pos(q('1.96150')-T)
assert s.cancel(((r-1)**2-d*(r*r+5))-(r*r-2)*c*y)==0
assert p.degree()==5
for i,lo in enumerate(['.673','-4.364','7.258','2.84','.38','.017']):
    pos(p.nth(i)-q(lo))
assert q('4.364')**2<4*q('.673')*q('7.258')
print('row tilt PASS, exact ascending coefficients')
for i in range(6): print(i,p.nth(i))
p,n,R=s.symbols('p n R')
x=R*R-1
H=(R-1)*p+(R+1)*n
assert s.expand((x+p*n)**2-H**2-((R+1)**2-p**2)*((R-1)**2-n**2))==0
pos((1+4*q(1,3)+q(1,9))/(1+q(1,9)*(7*d)**2)-T)
print('sharp threshold bracket and determinant identity PASS')
