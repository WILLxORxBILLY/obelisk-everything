"""Run the frozen protocol on synthetic worlds of one family.
Usage: python run_worlds.py FAMILY SEED0 NWORLDS OUTFILE
Families: C3 (2+1 cone, uniform), C3g (2+1 cone, density graded toward A),
C3d (2+1 cone, 20% of covering links deleted then re-closed: incomplete records),
M2 (1+1 cone), M4 (1+3 cone, N=4000), CUBE3 (3-cube product order),
RDAG (random DAG p=0.005, closed), PRICE (Price model m=4, closed).
Every world gets one top element (for cones: the apex A)."""
import sys, json, time, numpy as np
import ordertest as O

def make(family, rng):
    if family == "C3":   R, ts, _ = O.sprinkle_cone(1500, 3, rng)
    elif family == "C3g": R, ts, _ = O.sprinkle_cone(1500, 3, rng, density="graded")
    elif family == "C3d":
        R, ts, _ = O.sprinkle_cone(1500, 3, rng)
        R = O.reclose_links(O.drop_links(R, 0.2, rng), ts)
    elif family == "M2":  R, ts, _ = O.sprinkle_cone(1500, 2, rng)
    elif family == "M4":  R, ts, _ = O.sprinkle_cone(4000, 4, rng)
    elif family == "CUBE3": R, ts, _ = O.cube_order(1500, 3, rng)
    elif family == "RDAG": R, ts, _ = O.random_dag(1500, 0.005, rng)
    elif family == "PRICE": R, ts, _ = O.price_dag(1500, 4, rng)
    else: raise ValueError(family)
    return O.add_top(R, ts)

if __name__ == "__main__":
    fam, s0, nw, out = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    with open(out, "w") as f:
        for s in range(s0, s0 + nw):
            rng = np.random.default_rng(s)
            t0 = time.time()
            R, ts = make(fam, rng)
            res = O.world_statistics(R, ts, rng)
            res = {k: (float(v) if isinstance(v, (np.floating, np.integer)) else v) for k, v in res.items()}
            res.update(family=fam, seed=s, seconds=round(time.time() - t0, 2))
            f.write(json.dumps(res) + "\n"); f.flush()
