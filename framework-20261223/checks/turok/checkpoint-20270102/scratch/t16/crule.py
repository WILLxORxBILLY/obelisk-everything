"""Per class: c(g, g) mod 16 for classes with d10, d8, d8 of kind E, exactly three d4 blocks split (blocks 0, 1, 2; any splits),
any free set: does it depend only on (d10 kind, d8 kinds, |free set|)?  Only classes passing the weight tests."""
import itertools, collections
from bucket8 import c, adm
tab=collections.defaultdict(collections.Counter)
for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
    for sp in itertools.product((1,2,3),repeat=3):
        g=(e10,ka,kb,sp+(0,),s)
        if not adm(g): continue
        tab[(e10,ka,kb,bin(s).count('1'))][c(g,g)%16]+=1
for k in sorted(tab): print(k,dict(tab[k]))
