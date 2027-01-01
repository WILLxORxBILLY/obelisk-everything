from pathlib import Path
from fractions import Fraction
from itertools import product
from math import prod
import json,csv
assert __debug__
def rows(p):return list(csv.DictReader(open(p)))
x=rows('../force/prices.csv')
v=[p for p in product([1,-1],repeat=5) if prod(p)==1]+[[7/17,23/17,1,1,1]]
u=[float(Fraction(z['hinge']))for z in x if z['j']=='16' and z['i']!='16']
M=[float(Fraction(z['compact']))for z in x]
A=rows('../local/results.csv')
d=dict(V=v,U=u,K=M,Y=A,side=rows('../sides/certificate.csv'),Q=rows('../single/quota.csv'))
s=Path('template.html').read_text().replace('/*DATA*/',json.dumps(d,separators=(',',':')))
Path('Contact.html').write_text(s)
