# single-x chains: s_1 = x, s_{i+1} = T_{s_i}(g_i); read B(s_k, h). acts = (k-1) turns + 1 comparing = k; answers used = k.
import random, sys, itertools, time
from abstract import W, randgram, deg
from mcsat import mc_at_most
rng=random.Random(int(sys.argv[1])); k=int(sys.argv[2]); T=int(sys.argv[3])
hist={}
for trial in range(T):
    m=k; w=W(m,randgram(m,rng)); s=w.x()
    for i in range(k-1): s=w.turn(s,w.f(i))
    tt=w.G(s,w.f(k-1)); d=deg(tt,m)
    t0=time.time(); ok=mc_at_most(tt,m,k-1) if d>1 else True
    hist.setdefault((d,ok),0); hist[(d,ok)]+=1
    if not ok: print("COUNTERMODEL", w.c, tt, flush=True)
print(f"k={k}: (degree, register count <= acts-1) -> programs: {hist}")
