import sys, copy, random; sys.path.insert(0,'.')
import rung1_final as R, probe
cfg = dict(R.DEFAULT)
def br(pop, ix, dev, seed):
    b = copy.deepcopy(pop); b[ix].devalued = dev
    R.run(b, cfg["SK"], cfg, random.Random(seed)); return b[ix]
def pair(xs): return sum(R.grid_tv(xs[i], xs[j], cfg) for i in range(len(xs)) for j in range(i+1,len(xs)))/(len(xs)*(len(xs)-1)/2)
for name, seed in (("coord_contra",3),("thin",3),("coord_contra",4),("all_coord",3),("all_indiff",3)):
    o = probe.settle(name, seed, cfg); pop = o["pop"]; rng = random.Random(5)
    byk = {}
    for a in pop: byk.setdefault(a.kind, []).append(a.idx)
    for k, ids in byk.items():
        res = []
        for ix in ids[:3]:
            B = [br(pop, ix, False, rng.random()) for _ in range(3)]
            T = [br(pop, ix, True, rng.random()) for _ in range(3)]
            a0 = pop[ix]
            author = R.grid_tv(a0, T[0], cfg) - sum(R.grid_tv(a0, b, cfg) for b in B)/3
            cross = sum(R.grid_tv(t, b, cfg) for t in T for b in B)/9
            res.append((author, cross - 0.5*pair(B) - 0.5*pair(T)))
        print("%-12s s%d %-8s author K_value %+.3f | policy energy %+.3f" % (name, seed, k, sum(r[0] for r in res)/len(res), sum(r[1] for r in res)/len(res)))
