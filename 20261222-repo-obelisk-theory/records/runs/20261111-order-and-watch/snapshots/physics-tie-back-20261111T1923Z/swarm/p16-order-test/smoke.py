import time, numpy as np
import ordertest as O
for D in (2,3,4): print("r(D)", D, O.mm_fraction(D))
rng=np.random.default_rng(1)
t0=time.time(); R,ts,P=O.sprinkle_cone(1500,3,rng); print("sprinkle",time.time()-t0, R.mean())
t0=time.time(); res=O.world_statistics(R,ts,rng); print("world",time.time()-t0); print(res)
