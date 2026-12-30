"""Positive coefficients after mapping [0,b] to the nonnegative half-line."""
import sympy as s
from pathlib import Path
import csv
if not __debug__: raise SystemExit("enable assertions")
l,t=s.symbols('l t')
Q=s.Rational
v=(1+l)/(1+5*l)
K=2/(1+v)**2
B=2*v-l
L=l+B/3
H=K*(v*v-2*v*l+Q(3,8))
G=(10*l*l-27*l+10)/50
F=K*(B/5-v*v*l)
A=Q(1,5)-3*G/4
J=Q(1,5)-G-3*l*l-2*l*G
W=l*(-Q(2,5)+3*G+2*l)
C=Q(1,2)+4*l
D=A**2-G**2/16-l*(l+G/2)*(l+G)
gap=3*l*(1-2*l)*(1-5*l)/(50*(1+3*l))
def zero(x): assert s.cancel(x)==0,s.factor(x)
zero(G-(47*(1-l)**2-7*(1+l)**2)/200)
zero(G-F-gap)
zero(D-l*(1-5*l)*(20*l**3+176*l**2+519*l+170)/5000)
zero(D/gap-C-(60*l**4+548*l**3+4133*l**2+129*l+20)/(300*(1-2*l)))
p,h,r,e,w=s.symbols('p h r e w')
b=p-G/2; M=p+l-h; T=G-e-p+l*h-r
zero(T*T+p*T-l*M*(M+p) - (D+2*A*(r-Q(1,5)+e)+J*b+W*h
     -(Q(1,4)+2*l)*b*b+3*l*b*h-l*h*h+(T+p/2+A)**2))
x=(1-5*l*l)/(10*(1-l)*(1+3*l))
y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l))
z=1-x-y
for n,val in enumerate([1,0,Q(1,5),0]):zero(x+y*(-v)**n+z*l**n-val)
zero(2*(1-l)*x-F)
zero(y*(v*v-l)-x*(1-l)-2*l*(1-5*l)*(5*l*l+4*l+1)/(5*(3*l+1)*(5*l*l+2*l+1)))
rows=[]
def positive(key,end,f,strict=True):
    n,d=s.cancel(f).as_numer_denom()
    if d.subs(l,0)<0:n,d=-n,-d
    for part,g in zip('ND',[n,d]):
        m=s.degree(g,l)
        poly=s.Poly(s.cancel((1+t)**m*g.subs(l,end*t/(1+t))),t)
        a=[poly.nth(i) for i in range(m+1)]
        assert min(a)>=0 and (min(a[0],a[-1])>0 or (part=='N' and not strict)),(key,a)
        rows.append([key,end,part,int(strict),m,*a])
for name,f in dict(B=B,H=H,high=1+Q(9,50)-Q(1,14)-K*(1+B/3),
                   low=K*(v+l)-Q(1,2),
                   mixed=Q(1,2)-K*L**2/2-Q(1,7),
                   mixed2=Q(3,2)-K*L**2/2-Q(1,7)-2*K*L).items():
    positive(name,Q(9,20),f,name!='low')
for name,f in dict(floor=G,derivative=W/l,E=2*A-Q(1,10),
                   z=C/14-2*A/3,h=C*H-2*l,
                   minus=Q(1,10)-J/2-(1+17*l)*G/16,
                   plus=Q(1,10)+J/2-(1+17*l)*G/16).items():
    positive(name,Q(1,5),f,name!='E')
with Path(__file__).with_name('coefficients.csv').open('w') as out:
    csv.writer(out,lineterminator='\n').writerows(rows)
print('PASS identities including triple expansion, fake law, strict surplus, angular price')
print('PASS',len(rows)//2,'univariate signs;',sum(len(r)-5 for r in rows),'rational coefficients')
