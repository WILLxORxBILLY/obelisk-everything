from fractions import Fraction as Q
from itertools import product
from math import prod
import csv
assert __debug__
D=[p for p in product([1,-1],repeat=5) if prod(p)==1]
B=[[s*p[i] for p in D] for i in range(5) for s in (1,-1)]
assert all(sum(r)==0 for r in B+list(zip(*B)))
for i,j in product(range(10),repeat=2):
 assert sum(x*y for x,y in zip(B[i],B[j]))==16*(-1)**(i+j)*(i//2==j//2)
with open('table.csv','w') as f:
 o=csv.writer(f,lineterminator='\n');o.writerow(['i','j','L'])
 for i,j in product(range(26),repeat=2):
    a,b=sorted((i,j))
    value=Q(14,100)+8*(i==j) if b<10 else Q(315,1000)+10*(i==j) if a>=10 else Q(146,100)+Q(5,4)*B[a][b-10]
    o.writerow([i,j,value])
assert Q(5,4)**2*32+1==51<81
assert 2*(Q(146,100)-Q(94,100))==Q(26,25)
with open('counts.csv','w') as f:
 o=csv.writer(f,lineterminator='\n');o.writerow(['n','return','independent','sharedCount','sharedBit'])
 for n in range(1,22):
    z=(1+5*Q(5,8)**n)/6
    p=(1+z)/2
    e=Q(26,25)*p*(1-p);d=Q(13,25)*z*(1-z)
    assert e>d>Q(26,25)*(1-p)/6
    o.writerow([n,z,e,d,0])
print('676 exact prices, squared cross norm 32, least centered eigenvalue 9−sqrt(51)')
print('21 fair mixtures of counts 0 and n, three strict regimes each')
