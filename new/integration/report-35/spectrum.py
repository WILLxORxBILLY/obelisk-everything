"""General projected spectral tail inequalities and the explicit signed residual."""
from verify import load,write,R,unit
from math import comb
from fractions import Fraction
from functools import reduce
import numpy as np
def cap(q,k):
    m=2**(1+(k-1)//2)
    return next(j for j in range(q+1) if comb(q,j)*2**(q-j)%m)
def bound(q,k):
    return max(Fraction(0),Fraction(256-q*cap(q,k),256*(1+k)))
d=load('dual')
a=sum(h*R[i].astype(object)for i,h in d['repair'])
a[unit]+=d['den']
norm=sum(abs(a))
assert cap(19,15)==14 and cap(32,15)==28
assert max(bound(18,k)for k in range(1,17))==Fraction(1,896)
threshold=Fraction(d['den'],48*norm)
assert 4370584<threshold*10**15<4370585
print('Exact spectral certificate at 19:',threshold,'; at 18: 1/896')
table=[]
for q in range(1,37):
    table.append(dict(q=q,caps=[cap(q,k)for k in range(1,17)],
                      floors=[str(bound(q,k))for k in range(1,17)]))
write('spectrum',dict(l1=str(norm),den=str(d['den']),bound=str(threshold),table=table))
