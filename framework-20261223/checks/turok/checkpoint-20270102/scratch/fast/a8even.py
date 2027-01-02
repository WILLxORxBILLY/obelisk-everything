"""A8 mod 2 for d4 d6^4 e7^2 (and d4^5 d8^2 d10).  The swap group (section 7ai: in each d block of k >= 3 pairs, swaps of an even
number of pairs; in each d4 block, the double swaps) maps every glue class to itself and is a 2-group.  A weight-8 word in a
class with an X kind in a d block (orbit factor 2^(k-1) >= 4) or a split d4 block (factor 2) lies in an orbit of even size.
So A8 = sum of a8 over the code's swap-fixed classes (d blocks of kind E0/E1, d4 kind 0, any e7 kind, any free set), mod 2.
Those classes form a subspace F of the code containing g1, all passing.  Lists every possible F and its sum mod 2."""
import struct, sys
from classify3 import Pattern
for name in sys.argv[1:]:
    blocks=name.split('+'); nf=48-sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks); P=Pattern(blocks,nf)
    with open(name+'.bin','rb') as f:
        dim,g1=struct.unpack('<ii',f.read(8)); n=1<<dim; adm=f.read(n); a8=struct.unpack('<%di'%n,f.read(4*n))
    def fixed(g):
        ps,s=P.parts(g)
        return all((k in (0,1)) if b not in ('e7',) and b!='d4' else (k==0 if b=='d4' else True) for b,k in ps)
    FX=[g for g in range(1,n) if adm[g] and fixed(g)]; assert fixed(g1) and adm[g1]
    seen=set(); par=set(); cnt=0
    def dfs(S,start):
        global cnt
        key=frozenset(S)
        if key in seen: return
        seen.add(key); par.add(sum(a8[x] for x in S)%2)
        for i in range(start,len(FX)):
            v=FX[i]
            if v in S: continue
            T=S|{x^v for x in S}
            if all(x==0 or (adm[x] and fixed(x)) for x in T): dfs(T,i+1)
    dfs({0,g1},0)
    print('%s: swap-fixed passing classes %d; possible F %d; A8 mod 2 over them: %s'%(name,len(FX),len(seen),sorted(par)))
