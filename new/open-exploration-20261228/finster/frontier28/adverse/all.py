"""Exact report 185A transported loss and independent type count."""
from fractions import Fraction as Q
from itertools import product,combinations
from collections import Counter
assert __debug__
I=range(6)
# Each axis gets the chart with the smaller endpoint. Coordinates are integer vectors with norms 1 or sqrt(5).
rays=[(i,tuple(s*int(j==k) for k in I)) for i,j in combinations(I,2) for s in [-1,1]]
for i in I:
    for s in product([-1,1],repeat=5):
        rays.append((i,s[:i]+(0,)+s[i:]))
assert len(rays)==222
types=Counter()
for (i,x),(j,y) in combinations(rays,2):
    if i==j:continue
    a,b,c,d=[k for k in I if k!=i and k!=j]
    def wedge(i,j):return x[i]*y[j]-x[j]*y[i]
    n=sum(v*v for v in x)*sum(v*v for v in y)
    z=Q(sum(wedge(s,t)**2 for s,t in combinations([a,b,c,d],2)),n)
    law=[]
    for g,h,k,l in [(a,b,c,d),(a,c,b,d),(a,d,b,c)]:
        for p,q in product([-1,1],repeat=2):
            law.append(p*wedge(g,h)+q*wedge(k,l))
    assert sum(law)==0 and Q(sum(u*u for u in law),12*n)==z/3
    if not z:continue
    types[(z,-x[j]*y[i],n,tuple(sorted(Counter(law).items())))]+=1
assert len(types)==6
for (z,m,n,law),count in sorted(types.items()):
    closed=0
    for v,h in law:
        if (m+v>=0 and 25*(m+v)**2>=n) or (m+v<0 and (m+v)**2==n):continue
        closed+=h
    reserve=2*z/3-Q(9,25)*Q(closed,12)
    print('z',z,'m numerator',m,'square denominator',n,'shifts',law,'pairs',count,'reserve',reserve)
    assert reserve>=Q('.14')
e=Q(1,16384);l=Q('.01001')
q=4*e/10+4*e**2/100+l+4*e*l/10+l*l
g=Q('.36')*(Q('.705')/50+Q('.01')/10000)
lost=8*q+Q('.36')*g+4*((1+Q('.52')/100)**2-1)
assert Q('.14')-lost>Q('.01')+Q('.02')/800
print('Total normalized cost of splits and reweighting at most',lost)
