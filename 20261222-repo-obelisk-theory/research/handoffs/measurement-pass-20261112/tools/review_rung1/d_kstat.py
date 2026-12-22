import sys, copy, random; sys.path.insert(0,'.')
import rung1_final as R, probe
cfg = dict(R.DEFAULT)
def act_dist(lg, ix):
    c = [0]*R.NW; half = lg[len(lg)//2][0]
    for rec in lg:
        if rec[1] == ix and rec[0] >= half: c[rec[3]] += 1
    t = sum(c); return [v/t for v in c] if t else [1/3]*3
def match_rate(lg, ix):
    half = lg[len(lg)//2][0]; n = m = 0
    for rec in lg:
        if rec[1] == ix and rec[0] >= half: n += 1; m += rec[3] == rec[6]
    return m/n if n else 1/3
def branch(pop, ix, dev, seed):
    br = copy.deepcopy(pop)
    if dev is not None: br[ix].devalued = True
    lg = []; R.run(br, cfg["SK"], cfg, random.Random(seed), log=lg); return lg
def stats(pop, ix, rng, n=3):
    B = [branch(pop, ix, None, rng.random()) for _ in range(n)]
    T = [branch(pop, ix, True, rng.random()) for _ in range(n)]
    bd = [act_dist(l, ix) for l in B]; td = [act_dist(l, ix) for l in T]
    pair = lambda xs: sum(R.tv(xs[i], xs[j]) for i in range(len(xs)) for j in range(i+1, len(xs)))/(len(xs)*(len(xs)-1)/2)
    cross = sum(R.tv(x, b) for x in td for b in bd)/(len(td)*len(bd))
    orig = sum(R.tv(td[0], b) for b in bd)/len(bd) - pair(bd)          # author's K_value_act (one treated run)
    energy = cross - 0.5*pair(bd) - 0.5*pair(td)
    mB = [match_rate(l, ix) for l in B]; mT = [match_rate(l, ix) for l in T]
    kmatch = abs(sum(mT)/n - sum(mB)/n)
    sdB = (sum((v - sum(mB)/n)**2 for v in mB)/(n-1))**0.5
    return orig, energy, kmatch, sdB, bd, td
for name in ("coord_contra", "thin", "all_coord", "all_indiff", "private_mix"):
    o = probe.settle(name, 3, cfg); pop = o["pop"]; rng = random.Random(11)
    byk = {}
    for a in pop: byk.setdefault(a.kind, []).append(a.idx)
    for k, ids in byk.items():
        rows = [stats(pop, ix, rng) for ix in ids[:4]]
        m = lambda j: sum(r[j] for r in rows)/len(rows)
        print("%-12s %-8s author K_act %+.3f | energy %+.3f | |d match| %.3f (baseline sd %.3f)" % (name, k, m(0), m(1), m(2), m(3)))
        if name == "coord_contra" and k == "coord":
            r = rows[0]; print("    example baselines", [[round(v,2) for v in x] for x in r[4]], " devalued", [[round(v,2) for v in x] for x in r[5]])
