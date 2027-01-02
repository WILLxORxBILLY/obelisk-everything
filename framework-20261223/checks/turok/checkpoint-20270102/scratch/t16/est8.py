import itertools, math
from bucket8 import FS, adm, add, subspace_reps
reps=subspace_reps(3)
tot=0
for fi,F in enumerate(FS):
    rep=lambda x:min(add(g,x) for g in F)
    parts=lambda q:tuple(((q>>(2*j))&3) if j<3 else 0 for j in range(4))
    cos={}
    for q in range(1,64):
        lst=set()
        for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(e10,ka,kb,parts(q),s)
            if all(adm(add(g,x)) for g in F): lst.add(rep(x))
        cos[q]=len(lst)
    n=sum(math.prod(cos[b] for b in basis) for basis in reps)
    tot+=n; print('F %d (size %d): lift combinations to try %d'%(fi,len(F),n),flush=True)
print('total',tot)
