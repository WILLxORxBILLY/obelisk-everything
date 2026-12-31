"""Separate reconstruction by a sum of scaled norm squares. Integer signs."""
import csv
from fractions import Fraction as F
if not __debug__:raise SystemExit(2)
def mark(row):
    m,a,b,d,w=[F(row[key]) for key in ('m_left','a','b','d','e')]
    m+=F(1,20)
    return m,a*a/m+3*b*b/4+d*d*m/2,w
M=list(map(mark,csv.DictReader(open('../adj/marks.csv'))))
seen=set()
for row in csv.DictReader(open('corners.csv')):
    i,j=int(row['left']),int(row['right'])
    assert 0<=i<=j<70 and (i,j) not in seen
    seen.add((i,j))
    a,x,u=M[i];b,y,v=M[j]
    w=F(row['lower'])
    assert 2*w==a*b*(F(1,8)-x-y)+u+v
    assert w.numerator*13*5000**2>4*2117**2*w.denominator
assert len(seen)==2485
# Pseudolaw coefficient is attained at the larger stationary ratio for the old test.
assert 15*829469+325000<16*797940
assert 797940*613**2<30*10**10
assert 797940<800000
print('PASS 2485 reconstructions and integer thresholds')
