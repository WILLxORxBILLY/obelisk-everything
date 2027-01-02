"""Position model for the signed group. Native inputs are pinned by native.py."""
import json
from pathlib import Path
from math import comb
from itertools import combinations,product
from collections import Counter
assert __debug__
def read(name):return json.loads(Path(name).read_text())
bank=read('data/bank.json'); R=read('relative/witness.json')
Y,B,Q=map(bank.get,['Y','B','Q'])
X=range(256)
def pos(x,y):return sum((Y[y]&((1<<i)-1)).bit_count() for i in range(10) if Y[x]>>i&1)%2
def eta(x,y):return ((x&y).bit_count()+sum((r&y&((1<<i)-1)).bit_count() for i,r in enumerate(B) if x>>i&1))%2
d=[(1<<i,1<<j) for i,j in combinations(range(8),2) if pos(1<<i,1<<j)!=eta(1<<i,1<<j)]
t=[sum(bool(x&a and x&b) for a,b in d)%2 for x in X]
assert all(eta(x,y)==pos(x,y)^t[x]^t[y]^t[x^y] for x,y in product(X,repeat=2))
print('central gauge',d,'65536 multiplications')
assert R['base']==sorted(bank['cells'])==read('data/orbit.json')['base']
mask=sum(1<<i for i in bank['blocks'][0])
S=[];W=[];H=[];C=Counter()
for x,y in enumerate(Y):
    assert comb(y.bit_count(),2)%2==Q[x]==eta(x,x)
    if Q[x]:continue
    u=(y&mask).bit_count();v=y.bit_count()-u
    w=comb(u+v,4)%2;p=comb(u,2)%2
    assert p==comb(v,2)%2
    if w:W.append(x)
    if p:H.append(x)
    if w^p:S.append(x)
    r=sum(((x>>a)&(x>>b)&(x>>c)&1) for a,b,c in R['terms'])
    def b(a):return eta(a,x)^eta(x,a)
    assert (r+comb(sum(b(a)*b(c) for a,c in R['pairs']),2))%2==w^p
    C[u,v,w,p,w^p]+=1
assert S==sorted(bank['points'])
assert set(H)==set(X)-set(bank['actors'])-set(read('../quaternion/data/machine.json')['local'])
assert sorted(S+H)==W and len(W)==110
print('u,v,w4,p1,root,count')
for x in sorted(C): print(*x,C[x])
print('singular cyclic tests match the explicit relative cochain on all 136 lifts modulo central sign')
# Independently check all 400 simultaneous comparisons in a common rational chart.
def matrix(i,j):return (i+j,-2,2*i*j,-i-j)
def mul(x,y):
    a,b,c,d=x;e,f,g,h=y
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h
lines={tuple(c):matrix(*c) for block in bank['blocks'] for c in combinations(block,2)}
P=bank['points']
for x,y in product(lines,repeat=2):
    A=lines[x];D=lines[y]
    a,b,c,e=tuple(u-v for u,v in zip(mul(A,D),mul(D,A)))
    hot=bool((Y[P[x[0]]^P[x[1]]]&Y[P[y[0]]^P[y[1]]]).bit_count()%2)
    assert hot==(any((a,b,c,e)) and a*e==b*c)==(len(set(x)&set(y))==1)
    if hot:
        k,=set(x)&set(y)
        assert a+b*k==c+e*k==0
print('400 port pairs match rational commutator and native comparison')
