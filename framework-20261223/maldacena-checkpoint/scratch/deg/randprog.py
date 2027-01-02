import random, sys, itertools
from abstract import W, randgram, deg
from mcsat import mc_at_most
rng=random.Random(int(sys.argv[1])); ACTS=int(sys.argv[2]); TRIES=int(sys.argv[3]); M=ACTS   # fixed things available (at most one new per act)
stats={}; worst=None
for trial in range(TRIES):
    w=W(M,randgram(M,rng)); things=[w.x()]; used=0; acts=0; prog=[]
    def pick():
        global used
        # an operand: a derived thing, x, or a fixed thing (a new one counts toward the budget: at most one new per act)
        opts=list(range(len(things)))+[('f',i) for i in range(used)]+([('f',used)] if used<M else [])
        o=rng.choice(opts)
        if isinstance(o,tuple):
            if o[1]==used: used+=1
            return w.f(o[1]), o
        return things[o], ('u',o)
    while acts<ACTS-1:
        a,na=pick(); t,nt=pick()
        if na==nt: continue
        things.append(w.turn(a,t)); acts+=1; prog.append((na,nt))
    a,na=pick(); b,nb=pick()
    if na==nb: continue
    tt=w.G(a,b); acts+=1
    d=deg(tt,M)
    ok=mc_at_most(tt,M,ACTS-1) if d>=1 else True
    stats.setdefault(d,[0,0]); stats[d][0]+=1; stats[d][1]+=ok
    if not ok and worst is None: worst=(prog,(na,nb),tt)
print(f"{ACTS} acts, {TRIES} random programs: by degree of the reading -> (programs, with register count <= acts - 1): {dict(sorted(stats.items()))}")
print("a program needing more than acts - 1 products:", "none" if worst is None else worst[:2])
