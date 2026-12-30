"""Exact Bernstein checks on the radial bounds and the harmonic obstruction."""
import csv
import sympy as s
if not __debug__: raise SystemExit(2)
F=s.Rational
l,m=s.symbols('l m')
rows=[]
def cert(name, f, lo, hi, strict=True):
    num,den=s.fraction(s.cancel(f))
    if den.subs(l,lo)<0:num,den=-num,-den
    for part,r in [('den',den),('num',num)]:
        poly=s.Poly(r.subs(l,lo+(hi-lo)*l),l)
        d=max(0,poly.degree())
        b=[sum(poly.nth(i)*s.binomial(j,i)/s.binomial(d,i) for i in range(j+1)) for j in range(d+1)]
        assert min(b)>=0 and (min(b)>0 or not strict),(name,b)
        rows.extend((name,lo,hi,part,j,d,bb) for j,bb in enumerate(b))
a=2/(1-l)
for tag,u,lo,hi in [('I',2*l-1,0,F(1,5)),('II',-F(3,5),F(1,5),F(2,5))]:
    K=2/(1-u)**2
    B=-2*u-l
    L=l+B/3
    f=a**2*K*(B/5-u**2*l)
    D=(a-1)**2
    assert s.simplify((m-u)**2-(m+B/3)*(l-m)-2*(m-(2*u+l-B/3)/4)**2-(l-u)**2/9)==0
    assert s.simplify((1+m)*(1-u)**2-2*(m-u)**2-(1-m)*(2*m+1-2*u-u**2))==0
    for name,exp in [('B',B),('linear',u**2+2*u*l+F(3,8)),('base',(5*f+D-5)/(l**2 if tag=='I' else 1)),('slope',f+D-F(9,5))]:
        cert(tag+name,exp,lo,hi,name!='slope')
    for name,exp in [('K',F(25,32)-K),('upper',F(25,24)-K*(1+B/3)),('L',F(2,3)-L),('mix',F(25,24)-2*K*L)]:
        cert(tag+name,exp,lo,hi,False)
    print(tag,'angular floor',s.factor(f),'and excess x 4 at alpha=1/4',s.factor(5*f+D-5))
v=(1+l)/(1+5*l)
x=(1-5*l*l)/(10*(1-l)*(3*l+1))
y=(1+5*l)**3/(10*(3*l+1)*(5*l*l+2*l+1))
z=4/(5*(1-l)*(5*l*l+2*l+1))
assert all(s.cancel(x+y*(-v)**i+z*l**i-b)==0 for i,b in enumerate([1,0,F(1,5),0]))
t=s.symbols('t')
limit=F(1,1000)
for j in range(1,13):
    P=s.gegenbauer(j,F(3,2),t)/s.binomial(j+2,2)
    g=s.cancel(x+y*P.subs(t,-v)+z*P.subs(t,l))
    if j<=3:assert g==0
    else: cert(f'G{j}',g/(l if j%2 else 1),0,limit)
# |P_n(v)| bounded by the degree 8 integral for n >= 13
p=s.Poly(s.expand((v**2+(1-v**2)*t*t)**4),t)
p8=sum(p.nth(2*i)*F(3,(2*i+1)*(2*i+3)) for i in range(5))
cert('odd_tail',(x-y*p8-z*F(6,5)*l)/l,0,limit)
cert('even_tail',x-y/2-z*F(3,50),0,limit)
assert F(3*13,12**2)*F(1001,1000)/F(49,100)**2 < F(6,5)
assert F(3,4) *sum(s.binomial(3,i)*F(1,10**6)**(3-i)*F(4,(2*i+1)*(2*i+3)) for i in range(4)) < F(3,50)
f=4*a*x
threshold=(1+3*l**2)/(4*(4+15*l-3*l**2))
assert s.cancel((F(4,5)-f)/(4*(f+(a-1)**2-F(9,5)))-threshold)==0
assert s.factor(threshold.subs(l,F(1,5)))==F(7,172)
with open('bernstein.csv','w',newline='') as file:
    w=csv.writer(file,lineterminator='\n')
    w.writerow(['test','lo','hi','part','index','degree','coefficient'])
    w.writerows(rows)
print(len(rows),'exact Bernstein coefficients. Degrees 1–12 and both infinite tail estimates PASS.')
print('required physical kappa',threshold,'tends to',threshold.subs(l,0))
