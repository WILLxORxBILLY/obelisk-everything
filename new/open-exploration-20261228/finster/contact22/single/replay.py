"""Independent integer allocation by exact min-plus convolution."""
from fractions import Fraction as F
import csv
assert __debug__
N=160
v={0:0}
for j in range(16):
 v={i:min(v[n]+F(1,i-n) for n in v if i>n)for i in range(j+1,N+1)}
tab=list(csv.DictReader(open('quota.csv')))
assert len(tab)==N-16
assert v[16]==16
for n,d in enumerate(tab,17):
 a=F(d['within']);b=F(d['simplexLimit'])
 assert n==int(d['N'])==int(d['packDivisor'])+16
 assert b==v[n]/(256-16*v[n]) and a*b<=1
 if n<=26:assert a*b==1
 else:assert a==F(5*n-94,5)
print('Exact dynamic program, 16 groups through 160 slots')
print('First finite coefficient and level 26',tab[0]['simplexLimit'],tab[9]['simplexLimit'])
