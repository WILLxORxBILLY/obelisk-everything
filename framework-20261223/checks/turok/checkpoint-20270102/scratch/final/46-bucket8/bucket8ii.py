"""Case (ii) of bucket f = 8 with pruning: lifts are chosen one basis vector at a time, and a partial choice is dropped as
soon as a coset in its span fails the weight tests.  Q runs over subspaces of Z2^6 up to symmetry (subspace_reps)."""
import itertools, collections, sys, time
from bucket8 import FS, adm, add, subspace_reps, c, ZERO
from bucket4 import f2
REPS=subspace_reps(3)
parts=lambda q:tuple(((q>>(2*j))&3) if j<3 else 0 for j in range(4))
def cond(p,q): return f2(p[0],q[0]) and f2(p[1],q[1]) and f2(p[2],q[2])
def run(F,count_only=False):
    rep=lambda x:min(add(g,x) for g in F)
    cos={}
    for q in range(1,64):
        lst=set()
        for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(e10,ka,kb,parts(q),s)
            if all(adm(add(g,x)) for g in F): lst.add(rep(x))
        cos[q]=lst
    Bc={}
    def B(r1,r2):
        k=(r1,r2)
        if k not in Bc: Bc[k]=sum(c(add(g,r1),add(h,r2)) for g in F for h in F)
        return Bc[k]
    out=collections.Counter()
    for basis in REPS:
        def dfs(i,xs):
            if i==len(basis):
                if count_only: out['U']+=1; return
                reps={q:(rep(x) if q else ZERO) for q,x in xs.items()}
                v=sum(B(reps[a],reps[b]) for a in reps for b in reps if cond(parts(a),parts(b)))
                out[v%16]+=1; return
            b=basis[i]
            for l in cos[b]:
                new={q^b:add(x,l) for q,x in xs.items()}
                if all(rep(x) in cos[q] for q,x in new.items()):
                    nx=dict(xs); nx.update(new); dfs(i+1,nx)
        dfs(0,{0:ZERO})
    return out
if __name__=='__main__':
    mode=sys.argv[1]
    if mode=='count':
        for fi in (4,0):
            t0=time.time(); print('F %d: possible U after pruning: %s (%.0f s)'%(fi,dict(run(FS[fi],True)),time.time()-t0),flush=True)
    else:
        tot=collections.Counter()
        for fi,F in enumerate(FS):
            r=run(F); tot.update(r); print('F %d: shares mod 16: %s'%(fi,dict(r)),flush=True)
        print('(ii) three d4 blocks, factor 2 each: possible U (up to symmetry) %d; shares mod 16: %s'%(sum(tot.values()),dict(tot)))
