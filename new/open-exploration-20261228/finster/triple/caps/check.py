"""Native comparison rows, Clifford controls, diagonal and cap residuals."""
from pathlib import Path
import sys,tempfile
from itertools import product
import sympy as s
from fractions import Fraction as Q
if not __debug__:raise SystemExit(2)
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
with tempfile.TemporaryDirectory(dir='.') as t:
 out=check(Path('Caps.obl'),Path(t))
bits=[out['r'+str(j)] for j in range(5)]
assert bits==[[int(k!=j) for k in range(5)] for j in range(5)]
D=[u for u in product([-1,1],repeat=5) if s.prod(u)==1]
for x in D:
 cap=[y for y in D if sum(a*b for a,b in zip(x,y))==-3]
 assert len(cap)==5
 assert sorted(tuple(int(u!=v) for u,v in zip(x,y)) for y in cap)==sorted(map(tuple,bits))
 assert all(sum(a*b for a,b in zip(y,z))==1 for y in cap for z in cap if y!=z)
print('16 demicube caps, each with five native four-bit masks and ten contacts')
R,p,q,i=s.symbols('R p q i')
rs=[(R+1+p)**2,(R-1+q)**2,(R+1-p)**2,(R-1-q)**2]
d=R**2-1+p*q; h=(R-1)*p+(R+1)*q
assert s.expand(d*d+h*h-sum(rs)**2/8+sum(x*x for x in rs)/4-2*((R+1)*p+(R-1)*q)**2)==0
v=(1+i)/(1+5*i); h=(s.Rational(1,5)+i)/((v+i)*(1+v))
J=(1-5*i*i)/(5+15*i)
def B(x):return s.Rational(1,5)-i+(1-i)*x+(x-s.Rational(1,5))**2*5/4
gap=8*i**2*(1-5*i)*(5*i*i+4*i+1)/(5*(3*i+1)*(5*i+1)*(5*i*i+2*i+1))
assert s.cancel(h*B(v*v)-J-gap)==0
assert s.expand(B((1+4*i)/5)-2*(1-i)/5)==0
print('Diagonal split payment, simplex bracket and cap obstruction verified')
rows=['index,i,v,proposed,limit,deficit,slack']
for n in range(201):
 x=Q(n,1000)
 a,b,c,e=[Q(str(s.cancel(z.subs(i,s.Rational(n,1000))))) for z in (v,h,J/B(v*v),gap)]
 assert (b>c and e>0) if 0<n<200 else (b==c and e==0)
 rows.append(','.join(map(str,(n,x,a,b,c,b-c,e))))
f=Path('rows.csv')
data='\n'.join(rows)+'\n'
if '--write' in sys.argv:f.write_text(data)
assert f.read_text()==data
print(rows[101])
