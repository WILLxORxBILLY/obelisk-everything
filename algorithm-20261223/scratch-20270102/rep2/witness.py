import itertools
def Bform(m):
    return lambda x,y:sum(((x>>(2*i))&1)*((y>>(2*i+1))&1)^((x>>(2*i+1))&1)*((y>>(2*i))&1) for i in range(m))%2
def run(m):
    n=2*m; V=range(1,2**n); B=Bform(m)
    T=lambda a:tuple(x^(a if B(x,a) else 0) for x in range(2**n))
    comp=lambda f,g:tuple(f[g[x]] for x in range(2**n))
    flips={a:T(a) for a in V}
    ok_formula=True; ok_gen=True; ok_rank=True; I=tuple(range(2**n))
    for d in V:
        Fd=[a for a in V if B(d,a)]
        for v in V:
            if B(d,v): continue
            common=[a for a in Fd if B(v,a)]
            if not common: ok_gen=False; continue
            a=common[0]
            ok_formula&= B(d,a^v)==1 and comp(comp(flips[a],flips[a^v]),flips[a])==flips[v]
    # each flip minus identity has rank one; two distinct flips composed have rank two (counted as size of image of (f - id))
    def rank_minus_id(f):
        vecs={x^f[x] for x in range(2**n)}
        return {1:1,2:1,4:2,8:3}.get(len(vecs),None)
    ok_rank=all(rank_minus_id(flips[a])==1 for a in V) and all(rank_minus_id(comp(flips[a],flips[b]))==2 for a in V for b in V if a!=b) and all(comp(flips[a],flips[a])==I for a in V)
    return ok_formula, ok_gen, ok_rank
for m in (1,2,3): print("m =",m,"cells: T_v = T_a T_(a+v) T_a with a common witness, every v reached, rank 1 and 2:",run(m))
