"""Case (ii) of bucket f = 8, final check.  By the diagonal argument (bucket8diag.py), a share = 8 x (number of cosets of U
that split all three d4 blocks and have T = 8 mod 16)  (mod 16).  So the share is a multiple of 16 exactly when that number is
even.  Checks this for every possible U (pruned search over Q up to symmetry, as in bucket8ii.py)."""
import itertools, collections, time
from bucket8 import FS, adm, add, c, ZERO
from bucket8ii import REPS, parts
res=collections.Counter(); t00=time.time()
for fi,F in enumerate(FS):
    rep=lambda x:min(add(g,x) for g in F)
    cos={}
    for q in range(1,64):
        lst=set()
        for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(e10,ka,kb,parts(q),s)
            if all(adm(add(g,x)) for g in F): lst.add(rep(x))
        cos[q]=lst
    full={q for q in range(1,64) if all(parts(q)[j] for j in range(3))}
    T8={}
    for q in full:
        for x in cos[q]: T8[x]=(sum(c(g,g) for g in (add(h,x) for h in F))%16==8)
    r=collections.Counter()
    for basis in REPS:
        def dfs(i,xs):
            if i==len(basis):
                n=sum(1 for q,x in xs.items() if q in full and T8[rep(x)]); r[n%2]+=1; return
            b=basis[i]
            for l in cos[b]:
                new={q^b:add(x,l) for q,x in xs.items()}
                if all(rep(x) in cos[q] for q,x in new.items()):
                    nx=dict(xs); nx.update(new); dfs(i+1,nx)
        dfs(0,{0:ZERO})
    res.update(r); print('F %d: possible U %d; odd count (share = 8 mod 16): %d   (%.0f s)'%(fi,sum(r.values()),r[1],time.time()-t00),flush=True)
print('(ii) three d4 blocks: possible U (up to symmetry) %d; shares not a multiple of 16: %d'%(sum(res.values()),res[1]))
