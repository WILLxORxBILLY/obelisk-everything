"""Cross-check the fast (4,4,8) counts against classes.json (120 codes); then find all cross pairs meeting level (4,4,8)."""
import json, collections
from fractions import Fraction as F
import level2 as L
res=json.load(open('all448.json'))
def todict(cnt):
    out={}
    for k,v in cnt.items():
        k=int(k); t=k%9; k//=9; o23=k%9; k//=9; o13=k%9; o12=k//9
        out[L.region((4,4,8,o12,o13,o23,t))]=v
    return out
vecs=[(r[0],r[2],tuple(r[3]),[todict(r[4]).get(n,0) for n in L.K448]) for r in res]
# cross-check
byb={b:v for _,_,b,v in vecs}; ok=0; n=0
for row,c in zip(L.rows,L.C):
    v=byb.get(tuple(row['basis']))
    if v is None: continue
    ref=[c.get(','.join(map(str,(4,4,8)+tuple(x for x in key))),0) for key in []] # placeholder
    n+=1; ok+=(v==L.vec(L.codes[row['pattern']][[tuple(r['basis']) for r in L.rows if r['pattern']==row['pattern']].index(tuple(row['basis']))]))
print('fast counts equal the full triple counts: %d of %d sampled codes'%(ok,n))
c=F(1,8); i0=next(i for i,s in enumerate(L.Js) if s)
def canon(x):
    q=F(x[i0])/L.Js[i0]; return tuple(F(a)-q*s for a,s in zip(x,L.Js))
first=collections.defaultdict(list)
for pat,a8,b,v in vecs:
    if pat==L.P1: first[canon(v)].append((a8,b))
hits=[]
for pat,a8,b,v in vecs:
    if pat==L.P2:
        key=canon([F(x)-c*y for x,y in zip(v,L.Jc)])
        for a8b,bb in first.get(key,[]): hits.append((a8,a8b,b,bb))
print('distinct (4,4,8) vectors: first pattern %d, second %d'%(len({tuple(v) for p,_,_,v in vecs if p==L.P1}),len({tuple(v) for p,_,_,v in vecs if p==L.P2})))
print('cross pairs (%d x %d): meeting level (4,4,8): %d'%(sum(p==L.P1 for p,*_ in vecs),sum(p==L.P2 for p,*_ in vecs),len(hits)))
for h in hits[:5]: print('   A8 %d vs %d'%h[:2])
json.dump([[h[0],h[1],list(h[2]),list(h[3])] for h in hits],open('hits448.json','w'))
# closest: in the 2-dim condition space, how far apart?  distance between canonical forms (max entry)
