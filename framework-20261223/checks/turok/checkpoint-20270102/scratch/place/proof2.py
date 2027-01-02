"""The same pairing argument for d6^4 e7^2 (10 free places): does it fail, as the data say (n_p takes every value mod 4)?
e7 block: class 0 = the 8 words of the e7 code (weights 0, 4; each place in 4 of the 7 weight-4 words); class 1 = the other
coset of its dual (7 words of weight 3, each place in 3; and the all-ones word of weight 7).  All-ones class: d6 E1, e7 1,
free all ten."""
import itertools, collections
from glue import poly_block, mul
BL=[('d6',3)]*4+[('e7',0)]*2; NF=10; FULL=(1<<NF)-1
CL={'d6':['E0','E1','X0','X1'],'e7':[0,1]}
def e7poly(c,withp):
    if c==0: return {4:4} if withp else {0:1,4:7}
    return {3:3,7:1} if withp else {3:7,7:1}
def add1(cls): return tuple({'E0':'E1','E1':'E0','X0':'X1','X1':'X0'}[c] if n=='d6' else 1-c for (n,k),c in zip(BL,cls))
cache={}
def bpoly(i,c,withp):
    key=(i,c,withp)
    if key not in cache: cache[key]=e7poly(c,withp) if BL[i][0]=='e7' else dict(poly_block('d6',3,c,withp))
    return cache[key]
def admissible(cls,s):
    poly=collections.Counter({0:1})
    for i,c in enumerate(cls): poly=mul(poly,bpoly(i,c,False))
    ws=[w+bin(s).count('1') for w,n in poly.items() if n]
    if any(w%4 for w in ws): return False
    zero=all(c in ('E0',0) for c in cls) and s==0
    return zero or min(ws)>=8
def contrib(cls,s,where):
    if where=='free' and not (s&1): return 0
    poly=collections.Counter({0:1})
    for i,c in enumerate(cls): poly=mul(poly,bpoly(i,c,where==i))
    return poly.get(8-bin(s).count('1'),0)
adm=set()
for cls in itertools.product(*[CL[n] for n,_ in BL]):
    for s in range(1<<NF):
        if admissible(cls,s): adm.add((cls,s))
g0=(('E0',)*4+(0,0),0); g1=(add1(g0[0]),FULL)
print('admissible classes: %d; all-ones class admissible: %s'%(len(adm),g1 in adm))
for nm,where in {'d6':0,'e7':4,'free':'free'}.items():
    bad=0; seen=set()
    for g in adm:
        h=(add1(g[0]),FULL^g[1])
        if h not in adm or g in seen or g in (g0,g1): continue
        seen.add(g); seen.add(h)
        if (contrib(*g,where)+contrib(*h,where))%4: bad+=1
    print('place in %-4s: pairs {g, g+g1} other than {0, g1} with sum not 0 mod 4: %d;  contrib(0) + contrib(g1) = %d mod 4'%(nm,bad,(contrib(*g0,where)+contrib(*g1,where))%4))
