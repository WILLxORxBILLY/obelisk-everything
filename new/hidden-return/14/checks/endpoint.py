"""Independent finite tests of the raw/saturated distinction and the fixed-point obstruction."""
from itertools import product
from fractions import Fraction as F
import json

def statistics(a,c,b):
    def q(x,y,h=0):return F(sum(u*y[(i+h)%len(y)] for i,u in enumerate(x)),len(x))
    return tuple([q(a,c),q(a,b),q(c,b)]+[q(x,y,1) for x,y in
        [(b,b),(a,a),(c,c),(a,b),(c,b),(b,a),(b,c)]]+[q(a,c,r) for r in range(1,len(a))])
def avg(rows):
    x=list(rows)
    return tuple(sum(q)/len(q) for q in zip(*x))
def sat(x):
    return all(q==x[0] for q in x[10:])
def signs(n):return product([-1,1], repeat=n)
def shift(v,h):return [v[(i+h)%len(v)] for i in range(len(v))]

# 2t=1 is attainable with two arrays and one common selector.
x=avg(statistics(a,c,shift((a,c)[s],1-2*s)) for a in signs(3) for c in signs(3) for s in [0,1])
assert sat(x) and x[:10]==(0,0,0,0,0,0,0,F(1,2),F(1,2),0)
for H in range(2,8):
    x=avg(statistics(shift(z,-2),z,shift(z,-1)) for z in signs(H+3))
    assert x[:10]==(0,0,0,0,0,0,0,1,1,0)
    assert all(t==0 for t in x[10:10+H]) and x[-1]==0 and x[-2]==1
for a,b,c in product([-1,1],repeat=3):
    assert b*(a+c)<=1+a*c
print('Raw tails through seven waits, order three at equality and all eight pointwise saturated inequalities passed')

# A single law with arbitrarily high ranks on some orbits, yet a small minimum.
for p in (3,4):
    def neutral():
        for tiles in signs(p):
            a=sum(([x,-x] for x in tiles),[])
            b=sum(([-x,-x] for x in tiles),[])
            for c in signs(2*p):yield statistics(a,c,b)
    x=avg(neutral())
    assert sat(x)
    y=tuple((u+1)/2 for u in x[:10])
    assert y==(F(1,2),F(1,2),F(1,2),F(3,4),F(1,4),F(1,2),F(1,4),F(1,2),F(3,4),F(1,2))
    rows=json.load(open('data/face.json'))['plans']
    assert y==avg([tuple(map(F,rows[i][0])) for i in [1,1,1,1,7,8,9,10]])
for n in range(3,61):
    # An explicit inverse of J-2I. Check it without floating point arithmetic.
    for i in [0,1]:
        assert sum((1-2*(j==0))*(1-(n-2)*(j==i)) for j in range(n))==(2*n-4)*(i==0)
print('Independent averages of 4608 neutral paths and explicit high-rank inverses through order 60 passed')
