"""Bucket f = 2 by cosets.  For each possible F (16 subspaces of swap-fixed classes, bucket1.py) and each extension x with one
d4 block D split as pi (other d4 parts 0; d10, d8, d8 of kind E0/E1; any free set) such that every class of F + x passes the
weight tests:  K(F, x) = sum over g, h in F of c(g, h + x) + c(g + x, h) + c(g + x, h + x).
bucket2 = sum of K over the (D, pi) that the code uses, so K = 0 mod 16 for all (F, x) proves bucket2 = 0 mod 16."""
import collections, itertools, json
import bucket1 as b1
from bucket2 import c, admissible, add
def subspaces_F():
    b1.seen=set(); b1.count=0; b1.bad=0; b1.vals=collections.Counter()
    vecs=[(a,b,cc,s) for a in (0,1) for b in (0,1) for cc in (0,1) for s in range(64)]
    b1.adm=[v for v in vecs if b1.admissible(v)]; b1.admset=set(b1.adm); b1.g1=(1,0,0,63)
    seen=set()
    def dfs(S,start):
        key=frozenset(S)
        if key in seen: return
        seen.add(key)
        for i in range(start,len(b1.adm)):
            v=b1.adm[i]
            if v in S: continue
            T=S|{(x[0]^v[0],x[1]^v[1],x[2]^v[2],x[3]^v[3]) for x in S}
            if all(x in b1.admset for x in T): dfs(T,i+1)
    dfs({(0,0,0,0),(1,0,0,63)},0); return seen
lift=lambda g:(g[0],g[1],g[2],(0,0,0,0),g[3])
if __name__=='__main__':
    Fs=[[lift(g) for g in F] for F in subspaces_F()]
    print('possible F: %d'%len(Fs))
    res=collections.Counter(); n=0; byval=collections.Counter()
    for F in Fs:
        for D in range(4):
            for pi in (1,2,3):
                d4=tuple(pi if j==D else 0 for j in range(4))
                for a,b,cc,s in itertools.product((0,1),(0,1),(0,1),range(64)):
                    x=(a,b,cc,d4,s)
                    coset=[add(g,x) for g in F]
                    if not all(admissible(y) for y in coset): continue
                    if min(coset)!=x: continue          # one representative per coset
                    K=sum(c(g,h2)+c(g2,h)+c(g2,h2) for g in F for h in F for g2 in [add(g,x)] for h2 in [add(h,x)])
                    n+=1; res[K%16]+=1; byval[K]+=1
    print('extensions (F, coset F + x): %d; K mod 16: %s'%(n,dict(res)))
    print('K values: %s'%sorted(byval)[:12])
