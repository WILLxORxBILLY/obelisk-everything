"""For three-split cosets: does T = 8 mod 16 depend only on simple features?  Features: d10 kind, d8 kinds, |free set|,
which three d4 blocks are split (all equivalent), and F."""
import itertools, collections
from bucket8 import FS, adm, add, c
parts=lambda q:tuple(((q>>(2*j))&3) if j<3 else 0 for j in range(4))
for fi in (4,0):
    F=FS[fi]; rep=lambda x:min(add(g,x) for g in F); tab=collections.defaultdict(collections.Counter)
    for q in range(1,64):
        if not all(parts(q)[j] for j in range(3)): continue
        seen=set()
        for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(e10,ka,kb,parts(q),s)
            if not all(adm(add(g,x)) for g in F): continue
            r=rep(x)
            if r in seen: continue
            seen.add(r); T=sum(c(g,g) for g in (add(h,r) for h in F))%16
            feat=(r[0],r[1],r[2],bin(r[4]).count('1'))
            tab[feat][T]+=1
    print('F %d (size %d): feature (d10, d8a, d8b, |free|) -> T mod 16 counts'%(fi,len(F)))
    for k in sorted(tab): print('   ',k,dict(tab[k]))
