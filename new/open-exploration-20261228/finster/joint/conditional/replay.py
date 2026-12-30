"""Exact rational interpolation identity, no symbolic algebra."""
from fractions import Fraction as F
from math import comb
from itertools import product,permutations
import csv
if not __debug__:raise SystemExit('enable assertions')
rng=range(7)
def bounds(x,y):
    i,j=x/5,y/5
    h=(i+j)/2
    d=(i-j)**2
    p=(1-5*h*h)/(10+30*h)
    return (h+27*d/1000,p,(1+5*h*h)/5-(1-h)*p+23*d/1000,
            (20-27*(i+j)+20*i*j+3*d)/100-2*p)
def point(x,y,z):
    a,b,n,g=bounds(x,y)
    r,s,_,_=bounds(x,z)
    t=bounds(y,z)[0]
    return (F(1,5)-b)*(F(1,5)-s)-t*(a+b)*(r+s)-n*s-2*g/3-(x-y)**2/2500-x*x*(1-x)/1000
def value(x,y,z):
    scale=281250000000000
    for i,j in [(x,y),(x,z),(y,z)]:scale*=10+3*(i+j)
    return scale*sum(point(*p) for p in permutations((x,y,z)))/6
entries={}
for row in csv.DictReader(open("radius.csv")):
    ijk=tuple(int(row[k]) for k in 'IJK')
    v=F(row['numerator_bernstein'])
    assert ijk not in entries and v>=0
    entries[ijk]=v
assert len(entries)==343
for axis in rng[:3]:
    def eva(i,j,k):
        u=[i,j,k]
        a=u[axis]
        out=0
        for e in rng:
            u[axis]=e
            out+=comb(6,e)*a**e*(6-a)**(6-e)*entries[tuple(u)]
        return out/6**6
    entries={p:eva(*p) for p in product(rng,repeat=3)}
for p,total in entries.items():
    assert total==value(*(F(v,6) for v in p))
print("PASS radial identity at 343 unisolvent nodes against all 343 nonnegative ledger entries")
l=F(1,10);v=F(11,15)
x=F(19,234);y=F(27,130)
assert x==(1-5*l*l)/(10*(1-l)*(1+3*l))
assert y==(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l))
assert 1-v-2*l>0 and 1-x-3*y>0
p=x*(1-l)
M=l+p
T=p-F(1,5)
N=l*M-T
print("PASS exchangeable four weights",x,3*y,1-x-3*y,"iid deficit",T*T-l*M*M-N*p)
assert T*T>l*M*M+N*p
