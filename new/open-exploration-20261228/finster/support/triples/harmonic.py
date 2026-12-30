"""Zonal polynomials, exact positive coefficients on a closed interval."""
import sympy as s
from pathlib import Path
import csv
if not __debug__: raise SystemExit("enable assertions")
l,t=s.symbols('l t')
Q=s.Rational
v=(1+l)/(1+5*l)
x=(1-5*l*l)/(10*(1-l)*(1+3*l))
y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l))
z=4/(5*(1-l)*(1+2*l+5*l*l))
def P(n,u):return s.gegenbauer(n,Q(3,2),u)/s.binomial(n+2,2)
def H(u):return sum(s.binomial(6,i)*u**(12-2*i)*(1-u*u)**i*3/((2*i+1)*(2*i+3)) for i in range(7))
rows=[]
def proof(k,a,b,f):
    n,d=s.cancel(f).as_numer_denom()
    if d.subs(l,a)<0:n,d=-n,-d
    for part,g in zip('ND',[n,d]):
        m=int(s.degree(g,l))
        # homogeneously substitute l=(a+b*t)/(1+t)
        poly=s.Poly(sum(c*(a+b*t)**i*(1+t)**(m-i) for (i,),c in s.Poly(g,l).terms()),t)
        q=[poly.nth(i) for i in range(m+1)]
        assert min(q)>=0 and min(q[0],q[-1])>0,(k,q)
        rows.append([k,a,b,part,m,*q])
for i in range(4,12):
    for j in range(2):proof(i,Q(j,10),Q(j+1,10),(x+y*P(i,-v)+z*P(i,l))/(l**(i%2)*(1-5*l if i==7 else 1)))
end=Q(1,100)
proof('even',0,end,x-y/2-z*H(l))
proof('odd',0,end,(x-y*H(v)-3*z*l/2)/l)
proof('tail',end,Q(1,5),x-y*H(v)-z*H(l))
with Path(__file__).with_name('harmonic.csv').open('w') as out:
    csv.writer(out,lineterminator='\n').writerows(rows)
print('PASS zonal degrees 4..11 and 3 analytic tails;',sum(len(r)-5 for r in rows),'coefficients')
