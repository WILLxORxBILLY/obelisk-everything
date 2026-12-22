"""Reviewer probes. Reuses rung1_final's dynamics; does not modify it."""
import sys, random, json
sys.path.insert(0, '.')
import rung1_final as R

def settle(name, seed, cfg, storms=None, T1=None, T2=None, logmaj=False):
    rng = random.Random(seed * 7919 + len(name))          # deterministic seeding
    pop = R.build(name, cfg, rng)
    core = name.replace("plan_", "")
    turb = core.endswith("_turb") if storms is None else storms
    log1 = []
    t = R.run(pop, cfg["T1"] if T1 is None else T1, cfg, rng, log=log1, storms=turb)
    out = {}
    if logmaj:
        W = 500; maj = []
        for s in range(0, t, W):
            c = [0]*R.NW
            for rec in log1:
                if s <= rec[0] < s+W and not rec[4]: c[rec[3]] += 1
            tot = sum(c) or 1
            maj.append((s, max(range(R.NW), key=lambda a: c[a]), round(max(c)/tot, 2)))
        out["maj"] = maj
    out["P_end1"] = sum(R.P_anywhere(a, cfg) for a in pop)/len(pop)
    log2 = []
    R.run(pop, cfg["T2"] if T2 is None else T2, cfg, rng, log=log2, t0=t)
    out["P_end2"] = sum(R.P_anywhere(a, cfg) for a in pop)/len(pop)
    out["P_end2_list"] = [R.P_anywhere(a, cfg) for a in pop]
    tail = [r[3] for r in log2[-6000:]]
    X = max(range(R.NW), key=lambda a: tail.count(a)); out["X"] = X
    out["share"] = tail.count(X)/len(tail)
    # empirical P(partner uses X | number of X in my memory) over phase 2
    tab = {}
    for (tt, ix, c, a, frc, r, b) in log2:
        k = c[X]; n, m = tab.get(k, (0, 0)); tab[k] = (n+1, m+(b == X))
    out["pX_given_mem"] = {k: (n, round(m/n, 3)) for k, (n, m) in sorted(tab.items())}
    out["pop"] = pop
    return out

if __name__ == "__main__":
    pass
