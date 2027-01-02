"""Proof of n_p = 1 (mod 4) for every place p of every doubly even self-dual code of length 48 whose weight-4 words form
exactly the blocks d10, d4 x4, d8 x2 (6 free places).  Uses only:
 (a) n_p = sum over glue classes g in C/T of [y^8] of a product of per-block counts (glue.py; binomial, exact);
 (b) the all-ones word is in C, so C/T is closed under g -> g + g1, where g1 = class of the all-ones word
     (d10: E1, d4: 0, d8: E0, free: all six);
 (c) a class in C/T has all word weights = 0 mod 4, and, if g != 0, no word of weight below 8 (else a weight-4 word
     outside the blocks).
Enumerates all 4^7 * 2^6 = 1,048,576 classes.  Shows: for every admissible g other than 0 and g1 (with g + g1 admissible),
contrib(g) + contrib(g + g1) = 0 (mod 4), and contrib(0) + contrib(g1) = 1 (mod 4), for a place of each kind.
Since C/T splits into pairs {g, g + g1}, n_p = 1 (mod 4)."""
import itertools, collections, math
from glue import poly_block, mul
BL=[('d10',5)]+[('d4',2)]*4+[('d8',4)]*2; NF=6
CL={'d10':['E0','E1','X0','X1'],'d8':['E0','E1','X0','X1'],'d4':[0,1,2,3]}
def add1(cls):     # add the all-ones class
    out=[]
    for (name,k),c in zip(BL,cls):
        if name=='d10': out.append({'E0':'E1','E1':'E0','X0':'X1','X1':'X0'}[c])
        else: out.append(c)
    return tuple(out)
cache={}
def bpoly(i,c,withp):
    key=(i,c,withp)
    if key not in cache: cache[key]=dict(poly_block(BL[i][0],BL[i][1],c,withp))
    return cache[key]
def admissible(cls,s):
    poly=collections.Counter({0:1})
    for i,c in enumerate(cls): poly=mul(poly,bpoly(i,c,False))
    ws=[w+bin(s).count('1') for w,n in poly.items() if n]
    if any(w%4 for w in ws): return False
    zero=all((c in ('E0',0)) for c in cls) and s==0
    return zero or min(ws)>=8
def contrib(cls,s,where):   # where: index of the block holding p, or 'free' (p = free place 0)
    if where=='free' and not (s&1): return 0
    poly=collections.Counter({0:1})
    for i,c in enumerate(cls): poly=mul(poly,bpoly(i,c,where==i))
    return poly.get(8-bin(s).count('1'),0)
places={'d10':0,'d4':1,'d8':5,'free':'free'}
adm={}
for cls in itertools.product(*[CL[n] for n,_ in BL]):
    for s in range(64):
        if admissible(cls,s): adm[(cls,s)]=True
print('possible glue classes: %d; admissible (weights 0 mod 4, no word of weight 4 outside the blocks): %d'%(4**7*64,len(adm)))
g0=(('E0',0,0,0,0,'E0','E0'),0); g1=(add1(g0[0]),63)
print('the all-ones class is admissible: %s'%(g1 in adm))
paired=[g for g in adm if (add1(g[0]),63^g[1]) in adm]
print('admissible classes whose partner g + g1 is also admissible: %d'%len(paired))
for nm,where in places.items():
    bad=0; seen=set()
    for g in paired:
        h=(add1(g[0]),63^g[1])
        if g in seen or g in (g0,g1): continue
        seen.add(g); seen.add(h)
        if (contrib(*g,where)+contrib(*h,where))%4: bad+=1
    base=(contrib(*g0,where)+contrib(*g1,where))%4
    print('place in %-4s: pairs {g, g+g1} other than {0, g1} with sum not 0 mod 4: %d;  contrib(0) + contrib(g1) = %d mod 4'%(nm,bad,base))
