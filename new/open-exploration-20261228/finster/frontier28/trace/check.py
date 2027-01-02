"""Exact angular and slope charts for Report 183."""
import sympy as s
from fractions import Fraction as F
from itertools import product
from math import comb
from pathlib import Path
from io import StringIO
from csv import writer
import sys
assert __debug__
Q=s.Rational
r,t,m=s.symbols('r t m')
K=(r-1)/(r+1)
D=-Q('.86')*(t*t-1)+t/r*m+t*t*m*m
H=r*r+t*t-r*r*t*t*(1-m*m)+2*r*t*m
rho=Q('.004')
g=(1+t*m)**2/2-rho*t*t*(1-m*m)-Q('.72')*rho*(t*t-1)-Q('.36')*(t/r)*(r-1+rho*(r+1))**2+K*D-H/4
buf=StringIO()
w=writer(buf,lineterminator='\n')
w.writerow(['family','zone','subset','i','j','k','coefficient'])
def bern(poly,lo,hi,l,h,family,zone,subset):
 x,y,z=s.symbols('x y z')
 C=s.Poly(s.cancel(poly),r,t,m)
 q=C.as_expr().subs({r:lo+x*(hi-lo),t:lo+y*(hi-lo),m:l+z*(h-l)})
 P=s.Poly(s.expand(q),x,y,z)
 a,b,c=P.degree_list()
 assert a<=4 and b<=2 and c<=2
 a,b,c=(4,2,2) if family=='slope' else (2,2,0)
 def bcoef(i,j,k):
   return sum(v*comb(i,u)*comb(j,w)*comb(k,s)/(comb(a,u)*comb(b,w)*comb(c,s)) for (u,w,s),v in P.terms())
 V=[]
 for i,j,k in product(range(a+1),range(b+1),range(c+1)):
    v=bcoef(i,j,k)
    w.writerow([family,zone,subset,i,j,k,v]);V.append(v)
 assert min(V)>0
 return min(V)
for i,(l,h) in enumerate([(-1,Q('-.6')),(Q('-.6'),1),(Q('-.1'),1)]):
 v=bern((g-[Q('.007'),Q('.036'),Q('.186')][i])*r*(r+1),Q('1.4'),Q('1.6'),l,h,'slope',i,0)
 print('slope',i,'minimum',v)
for zone,(a,z,targets) in enumerate([(0,1,[(1,1),(1,-1),(4,0)]),
 (0,Q('.6'),[(3,Q('.448')),(3,-Q('.447'))])]
 +[(a,Q('.48'),[(3,a+Q('.4')),(3,a-Q('.4'))])for a in [Q('.2'),-Q('.2')]]
 +[(a,Q('.64'),[(1,a+Q('.8')),(1,a-Q('.8')),(4,a)])for a in [Q('.2'),-Q('.2')]]):
 F0=H.subs(m,a)+Q('.98')*r*r*t*t*z
 V=[]
 for code in range(2**len(targets)):
    target=sum(j*H.subs(m,x)/6 for k,(j,x) in enumerate(targets) if code>>k&1)
    V.append(bern(F0-target-Q('.5'),Q('1.39'),Q('1.6'),0,0,'transport',zone,code))
 print('transport',zone,len(V),'charts',min(V))
p=Path('ledger.csv')
if '--write' in sys.argv:p.write_text(buf.getvalue())
assert p.read_text()==buf.getvalue()
