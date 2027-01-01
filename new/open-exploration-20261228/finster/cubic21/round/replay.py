import csv
from fractions import Fraction as R
from math import comb
assert __debug__
with open('bounds.csv') as f:
 rows=list(csv.DictReader(f))
 assert len(rows)==800
 for r in rows:
    d,N,n=map(int,[r['d'],r['N'],r['n']])
    m=n-d+1;k=N-d+1
    on=R(comb(m-1,k-1),comb(m,k)*k*k)
    off=R(comb(m-2,k-2),comb(m,k)*k*k)
    assert on+(m-1)*off==R(1,m)
    e=m*(on-off)
    assert R(r['eta'])==e and R(r['limit'])==R(1,k)
    assert R(r['variance_factor'])==e/(1-e)
print('800 exact eigenspaces from inclusion counts')
for d in range(1,22):
 for n in range(d+1,91):
    for N in range(d,n):
        e=R(n-N,(N-d+1)*(n-d))
        assert e*(1-R(1,n-d+1))==R(1,N-d+1)-R(1,n-d+1)
print('all finite d <= 21, n <= 90, d <= N < n saturated')
