"""Polynomial lower potential for the 21-dimensional coefficient cube."""
from collections import Counter
from itertools import combinations
W=(1<<(1<<21))-1
X=[((W//(1+(1<<k)))<<k) for k in (1<<i for i in range(21))]
count=[0]*6
for a in range(1,64):
    y=0
    for i,(j,k) in enumerate(combinations(range(6),2)):
        if a>>j & a>>k & 1:y^=X[i]
    for i in range(6):
        if a>>i&1:y^=X[15+i]
    for i,c in enumerate(count):
        count[i],y=c^y,c&y
    assert not y
P=W
for i,v in enumerate(count):P&=v if 28>>i&1 else ~v
assert P.bit_count()==499968
def invert(v):
    for i,c in enumerate(X):v^=(v<<(1<<i))&c
    return v
Y=invert(P)
assert invert(Y)==P
D=Counter()
def record(val):
    while val:
        low=val&-val;k=low.bit_length()-1
        D[k.bit_count(),(k>>15).bit_count()]+=1
        val-=low
record(Y)
assert max(D)==(9,0) and D[9,0]==60
print('Joint plus indicator by degree and axis degree',sorted(D.items()))
