# Explore ordering fraction and interval availability of null orders at N=1500 (+ top).
import numpy as np, time
import ordertest as O
rng=np.random.default_rng(3)
def report(name,R,ts):
    R,ts=O.add_top(R,ts); C=O.interval_sizes(R)
    n1=((C>=120)&(C<=180)).sum(); n2=((C>=300)&(C<=420)).sum()
    print(f"{name:14s} ordfrac={R.mean()*2:.4f} n_iv_dim={n1} n_iv_lp={n2}")
R,ts,_=O.sprinkle_cone(1500,3,rng); report("cone2+1",R,ts)
R,ts,_=O.sprinkle_cone(1500,2,rng); report("cone1+1",R,ts)
R,ts,_=O.sprinkle_cone(1500,4,rng); report("cone1+3",R,ts)
R,ts,_=O.cube_order(1500,3,rng); report("cube3",R,ts)
for p in (0.0008,0.0012,0.0016,0.002,0.003):
    R,ts,_=O.random_dag(1500,p,rng); report(f"rdag p={p}",R,ts)
for m in (1,2,3):
    t0=time.time(); R,ts,_=O.price_dag(1500,m,rng); report(f"price m={m}",R,ts)
