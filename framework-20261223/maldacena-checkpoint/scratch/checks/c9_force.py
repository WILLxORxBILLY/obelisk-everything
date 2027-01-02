from codes import *
from collections import Counter
n,st,lg=code513(); full=31
labels=[(x,z) for x in range(32) for z in range(32)]
res={}
for A in range(32):
    lost=full&~A; k=bin(lost).count("1")
    for nm,l in (("X",lg[0][0]),("Z",lg[0][1]),("Y",add(*lg[0]))):
        fib={}
        for e in labels:
            if supp(e)&~lost: continue
            fib.setdefault(tuple(B(e,s) for s in st),set()).add(B(e,l))
        c=Counter()
        for r in range(16):
            v=fib.get(tuple(r>>i&1 for i in range(4)),set())
            c[{frozenset():"neither",frozenset({0}):"forced 0",frozenset({1}):"forced 1",frozenset({0,1}):"both"}[frozenset(v)]]+=1
        res.setdefault(k,set()).add(tuple(sorted(c.items())))
for k in sorted(res): print("cells lost",k,"-> Force answers over the 16 syndromes:",res[k])
# all label groups of two cells form one orbit under turns
from c3_pairs import lagr
