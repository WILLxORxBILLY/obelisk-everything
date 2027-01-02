# random programs with REUSE allowed (any earlier thing, x, or a fixed thing as either side of a turn); one reading; exact register count vs acts
import random, sys, time
from abstract import W, randgram, deg
from ro import support
from mcsat import mc_at_most
rng=random.Random(int(sys.argv[1])); ACTS=int(sys.argv[2]); TR=int(sys.argv[3]); MINSUP=int(sys.argv[4]); share=sys.argv[5]=="dag"
stats={}; t0=time.time()
while sum(stats.values())<TR and time.time()-t0<85:
    m=ACTS; w=W(m,randgram(m,rng)); things=[w.x()]; usedf=0; live=[]
    for k in range(ACTS-1):
        def pick():
            global usedf
            r=rng.random()
            if r<0.35 and usedf<m: usedf+=1; return w.f(usedf-1)
            if share: return rng.choice(things)
            return things.pop(rng.randrange(len(things))) if len(things)>1 else (things.pop() if things else w.x())
        a=pick(); b=pick(); things.append(w.turn(a,b))
    a=things[-1]; b=rng.choice(things[:-1]+[w.f(i) for i in range(usedf,m)] or [w.x()])
    tt=w.G(a,b); sup=len(support(tt,m))
    if sup<MINSUP or deg(tt,m)<2: continue
    ok=mc_at_most(tt,m,ACTS-1)
    stats[(deg(tt,m),ok)]=stats.get((deg(tt,m),ok),0)+1
    if not ok: print("COUNTERMODEL",w.c,tt,flush=True)
print(f"{sys.argv[5]} acts={ACTS}: (degree, count<=acts-1) -> {dict(sorted(stats.items()))}")
