# Second tuning pass: random DAG p, Price m, 1+3 cone world size.
import numpy as np
import ordertest as O
rng=np.random.default_rng(4)
def report(name,R,ts):
    R,ts=O.add_top(R,ts); C=O.interval_sizes(R)
    n1=((C>=120)&(C<=180)).sum(); n2=((C>=300)&(C<=420)).sum()
    print(f"{name:14s} ordfrac={R.mean()*2:.4f} n_iv_dim={n1} n_iv_lp={n2}",flush=True)
for p in (0.0035,0.004,0.005):
    R,ts,_=O.random_dag(1500,p,rng); report(f"rdag p={p}",R,ts)
for m in (4,5):
    R,ts,_=O.price_dag(1500,m,rng); report(f"price m={m}",R,ts)
R,ts,_=O.sprinkle_cone(4000,4,rng); report("cone1+3 N4000",R,ts)
