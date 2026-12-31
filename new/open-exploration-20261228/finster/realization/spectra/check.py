"""Exact univariate certificates for the conditional laws in Report 78."""
import csv,io,sys
from pathlib import Path
import sympy as s
if not __debug__:raise SystemExit(2)
h,z=s.symbols('h z')
Q=s.Rational
def q(t):return Q(t)
r=1+h
d=8*r+h*h/2
w=Q(501,500)
c0=h*h/2-Q(7,125)*h-Q(1,500)
out=io.StringIO()
wr=csv.writer(out,lineterminator='\n')
wr.writerow(['test','branch','low','high','degree','coefficients'])
sizes=[]
def prove(p,a,b,name,cert=0):
    D=s.Poly(p,h).degree()
    t=a+z if b is None else (a+b*z)/(1+z)
    f=s.Poly(s.cancel(p.subs(h,t)*(1+z)**(0 if b is None else D)),z,domain='QQ')
    row=f.all_coeffs()[::-1]
    if min(row)>0 and f.degree()==D:
        wr.writerow([name,branch,a,b if b is not None else 'inf',D,' '.join(map(str,row))])
        sizes.append(len(row))
        return
    assert cert<17,(name,a,b,row)
    mid=a+1 if b is None else (a+b)/2
    prove(p,a,mid,name,cert+1)
    prove(p,mid,b,name,cert+1)
for branch,c in enumerate([c0,c0+h*h-2*r]):
    e=h*c+Q(499,250)*(h+2)
    prove(e,0,None,'he')
    prove(2*e-h*d,Q(0),Q(1,2),'small')
    for j,L in enumerate([4*r*r,4*r*r+w*h*h*c]):
        prove(L-8,Q(1,2),None,'V'+str(j))
        prove(L*e-2*h*d,Q(1,2),None,'comp'+str(j))
        prove(L*(e+Q(99,50))-4*h*d,Q(1,2),Q(2),'near'+str(j))
        prove(L*e-4*h*d,Q(2),None,'far'+str(j))
if '--write' in sys.argv:Path('spectra.csv').write_text(out.getvalue())
assert Path('spectra.csv').read_text()==out.getvalue()
print('20 polynomials',len(sizes),'charts',sum(sizes),'positive coefficients')
A,B,a,b,v,t,P,N=s.symbols('A B a b v t P N')
V=(a-b)**2/4+(a*a+b*b-P-N)/2
dxy=(a+b)**2/4-V
assert not s.expand(dxy-(P+N-(a-b)**2)/2)
x,y=s.symbols('x y')
assert not s.expand(((x*x+1+2*y)**2+(x*x+1-2*y)**2)/2-4*x*x-4*y*y-(x*x-1)**2)
assert 3*Q(1,1000)*w<Q(7,125)**2
assert w*(1-Q(1,1000))>1 and w*Q(499,500)<1
assert Q(499,500)**2>Q(99,100)**2
print('Block identities and rational thresholds passed')
