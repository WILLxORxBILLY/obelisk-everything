"""Independent product assignments and stationary chains, rational throughout."""
from fractions import Fraction as F
from itertools import product
from math import prod
import csv
assert __debug__
for L in range(2,7):
 n=L+1
 # Independent subset sums on ordered words.
 s=1
 for word in product([3,3,1],repeat=L):s|=s<<prod(word)
 assert all((s>>k)&1==int(k%3!=2) for k in range(7**L+1))
 print('binary reachable',L,s.bit_count())
# Nearest vector by discrete convex threshold: for each residue designation
# generate masses from threshold b, then check no pairwise transfer improves.
for d in csv.DictReader(open('codes.csv')):
 L=int(d['depth']);N=int(d['probabilityDenominator'])
 polynomial=[1]
 for j in range(L):
    polynomial=[x+2*y for x,y in zip(polynomial+[0],[0]+polynomial)]
 assert sum(polynomial)==3**L
 a=[x*3**j for j,x in enumerate(polynomial)]
 assert sum(a)==N and sum(x*3**j for j,x in enumerate(a))==F(d['unresolvedCollision'])*N*N
 for n,key,alpha,beta in [(10,'Wexcess',8,F(7,50)),(16,'Dexcess',10,F(63,200))]:
    q=N//(3*n)
    while n*3*q+1>N:q-=1
    v=[3*q+1]+[3*q]*(n-1)
    while sum(v)<N:v[v.index(min(v))]+=3
    assert max(v)-min(v)<=3
    for j in range(1,L+1):assert sum(x%3**j for x in v)<=sum(a[:j])
    price=F(sum(x*y*(beta+alpha*(i==j)) for i,x in enumerate(v)for j,y in enumerate(v)),N*N)
    assert price-F(47,50)==F(d[key])
print('capacity inequalities and all ordered W/D prices at 18 depths')
def equilibrium(p,mass,z):
 # phases in one symbol, aggregated over both identical alternating symbol laws
 assert sum(mass)==1 and sum(x*y for x,y in zip(mass,p))==mass[0] if len(p)==3 else sum(mass)==1
 if len(p)==3:
    assert mass[0]==mass[1] and mass[1]*(1-p[1])+mass[2]*(1-p[2])==mass[2]
 else:
    assert mass[0]==mass[1]
 q=sum(x*y for x,y in zip(mass,p))/z
 J=lambda v:F(68,25)*(v*v+(1-v)**2)-F(47,800)
 # Removing early compulsory portion before comparison
 return sum(x*J(y)for x,y in zip(mass,p))-(1-z)*J(0)-z*J(q)
for d in csv.DictReader(open('stability.csv')):
 t=F(d['epsilon'])
 assert equilibrium([0,F(1,2)+t,F(1,2)-t],[F(1,3)]*3,F(2,3))==F(d['rateCost'])
 assert equilibrium([0,1-2*t],[F(1,2)]*2,F(1,2)+t)==F(d['storageCost'])
 # Two separate logarithms via independent atanh bounds
 h=F(0)
 for v in [1-2*t,1+2*t]:
    x=(v-1)/(v+1)
    h+=v*sum(x**j/j for j in range(1,501,2))
 e=F(1,3)**499
 assert F(d['storageLower'])<=h-e<h+e<=F(d['storageUpper'])
 assert F(d['rateLossLower'])<=2*(h-e)/3<2*(h+e)/3<=F(d['rateLossUpper'])
print('30 stationary price differences, 30 entropy enclosures')
