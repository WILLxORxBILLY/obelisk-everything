"""Certificate on two entire groups with no cross-orientation data."""
from fractions import Fraction as Q
from itertools import product
import csv
if not __debug__:raise RuntimeError
for r,w in [(Q('.75'),Q('.25')),(Q('.64'),Q('.36'))]:
    rhs=4*(1-r)/w-Q('4.44')*r+Q('.44')
    assert rhs>0 and rhs**2<(9-r)*(1-r)
assert Q('.62')*(Q('1.5')+Q('.29')*Q('.36'))<1
def lower(a,g):
    t=(1+a+(1-3*a/5)*(1+25*g/24)-(a-1)*g-Q(121,2400))/2
    assert t>0
    return t*100/109+Q('.14')*(a-1)*g
def spec(g):return Q('.62')*(Q('1.7')-g*g/2)+Q('.14')*g*g
corners=[lower(a,g)for a,g in product(map(Q,['2','2.5']),map(Q,['0','.5']))]
print('Cross corners',*corners)
assert min(corners)==Q(32521,32700)
assert spec(Q('.5'))==Q(2023,2000)
assert Q('.36')*Q(4,3)/Q('.64')**2<Q('1.2')
with open('cuts.csv','w')as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['g','a2','a225','a25','within','outside_if_half'])
    for i in range(101):
        g=Q(i,200)
        v=[lower(a,g)for a in map(Q,['2','2.25','2.5'])]
        m=(min(v)+spec(g))/2
        w.writerow([g,*v,spec(g),1-Q('.94')/m])
print('101 thresholds at rational caps. Uniform interface',min(corners),'within',spec(Q('.5')))
print('Least outside fraction at equal shares',1-Q('1.88')/(min(corners)+spec(Q('.5'))))
