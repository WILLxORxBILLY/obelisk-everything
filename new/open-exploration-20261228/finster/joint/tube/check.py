"""Positive half-line coefficients for the reduced split bound."""
import sympy as s
from pathlib import Path
import csv
if not __debug__: raise SystemExit('assertions required')
l,t=s.symbols('l t')
Q=s.Rational
v=(1+l)/(1+5*l);K=2/(1+v)**2;B=2*v-l
H=K*(v*v-2*v*l+Q(3,8))
G0=(10*l*l-27*l+10)/50
F=K*(B/5-v*v*l)
G=G0+(l+Q(1,50))*(G0-F)
A=Q(1,5)-3*G/4
J=Q(1,5)-G-3*l*l-2*l*G
W=l*(-Q(2,5)+3*G+2*l)
C=Q(54,100)+Q(9,2)*l
D=A**2-G**2/16-l*(l+G/2)*(l+G)
alpha=Q(993,1000)
X=l+v
assert s.cancel((G0-F)-3*l*(1-2*l)*(1-5*l)/(50*(1+3*l)))==0
tests=dict(high=alpha-Q(1,16)-K*(Q(4,5)+B/3),
           top=alpha+Q(1,5)-Q(1,16)-K*(1+B/3),
           extra=K*(1+2*v)-1-Q(2,5),
           low=K*X*(alpha*X/(1+l)-Q(2,3))-Q(1,16),
           floor=G,derivative=W/l,E=2*A-Q(1,10),
           z=C/16-2*A/3,h=C*H-2*l,
           minus=Q(1,10)-J/2-(1+17*l)*G/16,
           plus=Q(1,10)+J/2-(1+17*l)*G/16,
           gap=(D-C*(G-F))/l)
rows=[]
for name,f in tests.items():
    n,d=s.cancel(f).as_numer_denom()
    if d.subs(l,0)<0:n,d=-n,-d
    for part,g in zip('ND',[n,d]):
        p=s.Poly(g,l);m=p.degree()
        a=s.Poly(sum(c*(2*t)**i*(25+25*t)**(m-i) for (i,),c in p.terms()),t)
        q=[a.nth(i) for i in range(m+1)]
        assert min(q)>=0 and q[-1]>0 and (q[0]>0 or name=='E'),(name,q)
        rows.append([name,part,m,*q])
with Path('coefficients.csv').open('w') as f:csv.writer(f,lineterminator='\n').writerows(rows)
print('PASS',len(tests),'rational inequalities including strict shell premium;',sum(len(r)-3 for r in rows),'integer coefficients')
print('PASS adjusted contradiction ratio',s.factor((D-C*(G-F))/l))
