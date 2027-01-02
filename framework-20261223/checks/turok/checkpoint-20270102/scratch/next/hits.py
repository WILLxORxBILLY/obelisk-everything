"""For the cross pairs that meet level (4,4,8): g1, t of each code (pairs of weight-8 words sharing 4 places), and, for
distinct pairs of codes, the exact stage-2 tables (section 7ae): equal or not, and how many of the 10 cells differ."""
import json, numpy as np, collections
from fractions import Fraction as F
from fast3 import classes
from exact import tables
import level2 as L
hits=json.load(open('hits448.json'))
def info(B):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=np.bitwise_count(D); W8=D[w==8]; t=int((np.bitwise_count(W8[:,None]&W8[None])==4).sum())
    T=tables(classes(D[(w==4)|(w==8)]),48); return t,T
cache={}
def get(B):
    B=tuple(B)
    if B not in cache: cache[B]=info(B)
    return cache[B]
TEN=json.load(open('ten.json'))['piv']; TENK=[tuple(map(int,c.split(','))) for c in TEN]
groups=collections.Counter(); eq=0; best=None
codes2={tuple(h[2]) for h in hits}; codes1={tuple(h[3]) for h in hits}
print('hits: %d, from %d codes of the second pattern and %d of the first'%(len(hits),len(codes2),len(codes1)))
for a8a,a8b,b2,b1 in hits:
    t2,T2=get(b2); t1,T1=get(b1)
    g=[F(x)-F(1,8)*y for x,y in zip(L.vec_from_basis(b2) if False else [0],[0])]
    same=T1==T2; eq+=same; dten=sum(T1.get(k,0)!=T2.get(k,0) for k in TENK)
    groups[(t2,t1,t2==t1,same,dten)]+=1
for k,n in sorted(groups.items()): print('   t %d vs %d (equal %s); stage-2 tables equal: %s; of the 10 cells, differ: %d  -> %d pairs'%(k+(n,)))
print('pairs with equal stage-2 tables: %d'%eq)
