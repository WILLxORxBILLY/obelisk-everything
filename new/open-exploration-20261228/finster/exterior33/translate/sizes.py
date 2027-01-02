"""Finite supports on the two leakage faces. Enumerate every D sublist."""
from itertools import product, combinations
from math import prod
from fractions import Fraction as F
from pathlib import Path
import sys
assert __debug__
V=[v for v in product((-1,1),repeat=5) if prod(v)==1]
def dot(x,y):return sum(i*j for i,j in zip(x,y))
def acc(B):return tuple(map(sum,zip(*B)))
M=[0]*17
seven=0
for k in range(1,17):
    for S in combinations(V,k):
        v=acc(S)
        m=dot(v,v)
        M[k]=max(M[k],m)
        if k==7 and m>49:
            seven+=1
            assert m==53 and any(abs(x)==7 for x in v)
            assert any(dot(x,y)==-3 for x,y in combinations(S,2))
assert M[1:9]==[5,12,21,32,45,44,53,64] and seven==80
assert max(M)==64
print('All 65535 D sublists, raw squared maxima',M[1:9], 'exceptional seven-sets',seven)
S=[tuple(1 if i==j else -1 for i in range(5)) for j in range(5)]
T=[v for v in V if v[0]>0]
assert len(T)==8
C='support,low_limit,high_limit,raw_high_max,capped_high_square\n'
for k in range(1,9):
    H=[5,12,21,32,45,45,49,64][k-1]
    a=S[:min(k,5)] if k<=6 else T[:k]
    u=acc(a) if k<=6 else (1,0,0,0,0)
    assert len({dot(x,u) for x in a})==1
    assert all(dot(y,u)<=dot(a[0],u) for y in V)
    assert len(a)**2*dot(a[0],u)**2==H*dot(u,u)
    L=F(374,75) if k==1 else F(922,225*min(k,5))
    D=F(256*5*4,49*H)*F(2027,9375)
    C+=f'{k},{L},{D},{max(M[:k+1])},{H}\n'
if '--write' in sys.argv:Path('limits.csv').write_text(C)
assert Path('limits.csv').read_text()==C
print('Eight sharp support limits per side. Raw seven-facet guess ruled out.')
