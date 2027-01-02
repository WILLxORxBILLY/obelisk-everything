"""Bucket f = 4 for codes with blocks d4^4 d8^2 d10.
(a) two d4 blocks D1, D2 with factor 2 each: classes in U = W restricted to d4 parts zero outside D1, D2; pairs (g, h) with,
    at each of D1, D2: at least one split, and if both split then the same split.
(b) one d4 block D with factor 4: classes in U_D (d4 parts zero outside D); pairs with g_D, h_D both split, differently.
Shares depend only on U (or U_D).  By symmetry (permuting d4 blocks, relabeling splits) D1, D2 = blocks 0, 1 and D = block 0.
For every possible F and every possible U containing F (all classes pass the weight tests), the share is checked mod 16."""
import itertools, collections, json, math
from functools import lru_cache
from bucket1 import dpoly, mul
from bucket2 import admissible, add
from bucket2k import subspaces_F, lift
D4J={'00':{(0,0,0):1,(0,4,0):1,(4,0,0):1,(4,4,4):1},'0s':{(0,2,0):2,(4,2,2):2},'s0':{(2,0,0):2,(2,4,2):2},
     'ss':{(2,2,2):2,(2,2,0):2},'st':{(2,2,1):4}}
def d4pair(a,b):
    if a==0 and b==0: return D4J['00']
    if a==0: return D4J['0s']
    if b==0: return D4J['s0']
    return D4J['ss'] if a==b else D4J['st']
@lru_cache(None)
def c(g,h):
    p=collections.Counter({(0,0,0):1})
    for i,k in enumerate((5,4,4)): p=mul(p,dpoly(k,g[i],h[i]))
    for a,b in zip(g[3],h[3]): p=mul(p,d4pair(a,b))
    sg,sh=g[4],h[4]; key=(bin(sg).count('1'),bin(sh).count('1'),bin(sg&sh).count('1'))
    return sum(v for (x,y,z),v in p.items() if (x+key[0],y+key[1],z+key[2])==(8,8,4))
def f2(a,b): return (a!=0 or b!=0) and (a==0 or b==0 or a==b)
def share_a(U,D1=0,D2=1): return sum(c(g,h) for g in U for h in U if f2(g[3][D1],h[3][D1]) and f2(g[3][D2],h[3][D2]))
def share_b(U,D=0): return sum(c(g,h) for g in U for h in U if g[3][D] and h[3][D] and g[3][D]!=h[3][D])
def extensions(F,blocks):
    """every U containing F within classes whose d4 parts are zero outside `blocks`, all classes passing"""
    cand=[]
    for a,b,cc,s in itertools.product((0,1),(0,1),(0,1),range(64)):
        for parts in itertools.product(range(4),repeat=len(blocks)):
            if not any(parts): continue
            d4=[0,0,0,0]
            for blk,pv in zip(blocks,parts): d4[blk]=pv
            x=(a,b,cc,tuple(d4),s)
            if admissible(x): cand.append(x)
    cset=set(cand)|set(F); out=set()
    def dfs(S,start):
        key=frozenset(S)
        if key in out: return
        out.add(key)
        for i in range(start,len(cand)):
            v=cand[i]
            if v in S: continue
            T=S|{add(x,v) for x in S}
            if all((x in cset) or admissible(x) for x in T): dfs(T,i+1)
    dfs(set(F),0); return out
if __name__=='__main__':
    Fs=[[lift(g) for g in F] for F in subspaces_F()]
    ra=collections.Counter(); rb=collections.Counter(); na=nb=0
    for F in Fs:
        for U in extensions(F,(0,1)):
            v=share_a(U); ra[v%16]+=1; na+=1
        for U in extensions(F,(0,)):
            v=share_b(U); rb[v%16]+=1; nb+=1
    print('(a) two d4 blocks: possible U (over all F): %d; share mod 16: %s'%(na,dict(ra)))
    print('(b) one d4 block split two ways: possible U: %d; share mod 16: %s'%(nb,dict(rb)))
