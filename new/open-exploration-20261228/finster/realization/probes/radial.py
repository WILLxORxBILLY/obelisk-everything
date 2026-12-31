"""Twin laws on actual W axes. Rational spectral calculation."""
import csv,sys,io
from pathlib import Path
from fractions import Fraction as Q
from math import comb
if not __debug__: raise RuntimeError('assertions required')
def twin(l):
    n=2*l
    d=Q(1,2*l*l)
    U=[1+(j-l)*d for j in range(n+1)]
    weights=[[Q(comb(n,j),2**(n-1)) if j%2==i else 0 for j in range(n+1)] for i in range(2)]
    assert all(sum(w)==1 for w in weights)
    for k in range(n):
        assert sum((a-b)*u**k for u,a,b in zip(U,*weights))==0
    def price(p):
        return sum(a*b*(Q(7,50)*u*v+Q(1,5)*(2+u+v)+Q(4,5)*max(0,1-u*v)) for u,a in zip(U,p) for v,b in zip(U,p))
    x,y=map(price,weights)
    gap=Q(4,5)*(-1)**(l-1)*comb(n-2,l-1)*(2*d+l*(n-1)*d*d)/(2**(2*n-2))
    assert x-y==gap and gap and min(x,y)>=Q(47,50)
    return l,d,x,y,gap
s=io.StringIO()
csv.writer(s,lineterminator='\n').writerows([('ell','d','even','odd','gap')]+[twin(l) for l in range(1,26)])
if '--write' in sys.argv:Path('radial.csv').write_text(s.getvalue())
assert Path('radial.csv').read_text()==s.getvalue()
print('25 exact twin populations through moment order 49, price differences and signs passed')
