"""Glue code of a code with blocks d4^4 d8^2 d10.  T = span of the weight-4 words.  Each code word c has a glue class:
  d_2k block (k >= 3): 'E0' = even number of whole pairs, 'E1' = odd number of whole pairs, 'X0'/'X1' = one place from each
  pair, with an even/odd number of 'second' places;  d4 block: '0' (empty or whole) or the pairing class 1, 2, 3 of a
  2-set;  free places: the set itself.
Per kind, the weight counts are binomial; n_p = sum over glue classes of [y^8] of the product.  Checked exactly against n_p."""
import json, numpy as np, collections, math
from orbits16 import span, blocks_of
def poly_block(name,k,cls,withp):     # dict weight -> count, for one block class; withp: count only members holding place p
    out=collections.Counter()
    if name=='d4':
        if cls==0: out.update({0:0 if withp else 1,4:1})
        else: out.update({2:1 if withp else 2})
        return out
    if cls in ('E0','E1'):
        par=0 if cls=='E0' else 1
        for j in range(k+1):
            if j%2==par: out[2*j]+= math.comb(k-1,j-1) if withp and j>=1 else (0 if withp else math.comb(k,j))
    else:
        out[k]+= 2**(k-2) if withp else 2**(k-1)
    return out
def mul(a,b):
    out=collections.Counter()
    for x,u in a.items():
        for y,v in b.items(): out[x+y]+=u*v
    return out
def glue_classes(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4])
    blocks=sorted(bl,key=lambda b:(b[0],b[1])); free=[p for p in range(48) if all(p not in b[1] for b in blocks)]
    bit=lambda p:((D>>np.uint64(p))&np.uint64(1)).astype(np.int64)
    cols=[]
    for name,places,pairs in blocks:
        if name=='d4':
            a,b,c,d=places; x=[bit(q) for q in (a,b,c,d)]; s=x[0]+x[1]+x[2]+x[3]
            cls=np.where((s==0)|(s==4),0,np.where(x[0]==x[1],1,np.where(x[0]==x[2],2,3)))
        else:
            fst=sum(bit(p) for p,q in pairs); snd=sum(bit(q) for p,q in pairs)
            even=np.all(np.stack([bit(p)==bit(q) for p,q in pairs]),axis=0)
            npairs=sum(bit(p)&bit(q) for p,q in pairs)
            cls=np.where(even,np.where(npairs%2==0,0,1),np.where(snd%2==0,2,3))
        cols.append(cls)
    fr=sum(bit(p)<<i for i,p in enumerate(free))
    key=np.zeros(len(D),np.int64)
    for c in cols: key=key*4+c
    key=key*64+fr
    u,cnt=np.unique(key,return_counts=True)
    return D,w,blocks,free,u,cnt
def decode(k,blocks):
    fr=k%64; k//=64; cl=[]
    for _ in blocks: cl.append(k%4); k//=4
    cl=cl[::-1]; names=[]
    for (name,places,pairs),c in zip(blocks,cl):
        names.append(c if name=='d4' else ['E0','E1','X0','X1'][c])
    return names,fr
def n_formula(blocks,free,keys,p):
    tot=0
    for k in keys:
        cls,fr=decode(int(k),blocks); poly=collections.Counter({0:1})
        for (name,places,pairs),c in zip(blocks,cls):
            kk=len(places)//2; poly=mul(poly,poly_block(name,kk,c,p in places))
        fset=[free[i] for i in range(len(free)) if fr>>i&1]
        if p in free and p not in fset: continue
        poly=mul(poly,{len(fset):1}); tot+=poly.get(8,0)
    return tot
if __name__=='__main__':
    codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:5]
    for B in codes:
        D,w,blocks,free,u,cnt=glue_classes(B); A=D[w==8]
        n=[int(((A>>np.uint64(p))&np.uint64(1)).sum()) for p in range(48)]
        f=[n_formula(blocks,free,u,p) for p in range(48)]
        print('glue classes %d (each of size %s); formula = n_p at all 48 places: %s'%(len(u),sorted(set(cnt.tolist())),f==n))
