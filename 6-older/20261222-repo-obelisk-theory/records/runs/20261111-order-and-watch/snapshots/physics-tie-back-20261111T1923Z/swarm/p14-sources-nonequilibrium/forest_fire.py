"""Build-and-release on a lattice: the forest-fire model in the instantaneous-burn limit
(Clar, Drossel, Schwabl 1996, arXiv cond-mat/9610201, sections I.C, II.B.1 and II.C.2).

Tests R10: does a cycle of slow build and sudden release give a regular pulse?
Two growth rules, everything else equal (L x L periodic lattice, lightning one site per step):
  stochastic: each empty site regrows with probability p per step (p/f trees per lightning)
  deterministic: an empty site regrows exactly T steps after it burned (random initial ages)
  jittered: regrowth delay drawn uniformly in T +- jit after each burn
Measured: fire-size distribution and regularity of the burned-area time series
(coefficient of variation of fire sizes; share of burned area carried by fires > 10% of the lattice).
Seeded; numbers are for these sizes only.
"""
import numpy as np
from scipy import ndimage

def run(L=128, steps=6000, rule="stochastic", p_over_f=200, T=200, jit=60, seed=1, burn_in=1500):
    rng = np.random.default_rng(seed)
    tree = rng.random((L, L)) < 0.4
    age = rng.integers(0, T, size=(L, L))      # steps since a site became empty (random start)
    delay = np.full((L, L), T)
    if rule == "jittered":
        delay = T + rng.integers(-jit, jit + 1, size=(L, L))
    sizes = []
    struct = ndimage.generate_binary_structure(2, 1)
    for t in range(steps):
        # growth phase: p/f growth attempts per lightning (Henley/Grassberger scheme)
        if rule == "stochastic":
            k = p_over_f
            idx = rng.integers(0, L, size=(k, 2))
            tree[idx[:, 0], idx[:, 1]] = True
        else:
            age[~tree] += 1
            tree[(~tree) & (age >= delay)] = True
        # lightning on one random site, burn its whole cluster instantaneously (periodic bc)
        i, j = rng.integers(0, L, 2)
        s = 0
        if tree[i, j]:
            big = np.tile(tree, (3, 3))
            lab, _ = ndimage.label(big, structure=struct)
            l0 = lab[L + i, L + j]
            mask = (lab == l0)
            m = mask[0:L, 0:L] | mask[L:2*L, 0:L] | mask[2*L:, 0:L] | mask[0:L, L:2*L] | mask[L:2*L, L:2*L] \
                | mask[2*L:, L:2*L] | mask[0:L, 2*L:] | mask[L:2*L, 2*L:] | mask[2*L:, 2*L:]
            s = int(m.sum())
            tree[m] = False
            age[m] = 0
            if rule == "jittered":
                delay[m] = T + rng.integers(-jit, jit + 1, size=int(m.sum()))
        if t >= burn_in:
            sizes.append(s)
    return np.array(sizes)

for rule in ["stochastic", "jittered", "deterministic"]:
    s = run(rule=rule)
    L2 = 128 * 128
    nz = s[s > 0]
    big = s > 0.10 * L2
    print(f"{rule:13s}: fires={len(nz)}  mean size={nz.mean():8.1f}  CV of sizes={nz.std()/nz.mean():.2f}  "
          f"share of burned area in fires >10% of lattice={s[big].sum()/s.sum():.3f}  "
          )
    edges = np.logspace(0, np.log10(L2) + 1e-9, 15)
    h, _ = np.histogram(nz, bins=edges)
    print("   size histogram (log bins):", h.tolist())
    if big.any():
        tb = np.nonzero(big)[0]
        if len(tb) > 2:
            gaps = np.diff(tb)
            print(f"   big fires: count={len(tb)}  mean gap={gaps.mean():.1f} steps  CV of gaps={gaps.std()/gaps.mean():.2f}")
