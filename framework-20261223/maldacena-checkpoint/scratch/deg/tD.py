import time, random, itertools
from abstract import W, randgram
from mcsat import mc_at_most
rng=random.Random(240)
for k in (3,4):
    w=W(k+1,randgram(k+1,rng)); s=w.x()
    for i in range(k): s=w.turn(s,w.f(i))
    tt=w.G(s,w.f(k))
    t=time.time(); r1=mc_at_most(tt,k+1,k-1); t1=time.time()-t; t=time.time(); r2=mc_at_most(tt,k+1,k); t2=time.time()-t
    print(k+1,"acts: at most acts-2?",r1,round(t1,1),"s; at most acts-1?",r2,round(t2,1),"s",flush=True)
