"""starscream review of tracker #55: (1) reproduce own_chord at sigma 0.01 with the committed machinery;
(2) adversarial off-route targets: a straight geometric settling (factor 0.6) toward a target placed in a
random direction in the (r, h) plane, not on any drawing's route."""
import math, os, random, sys, time, multiprocessing as mp
P = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-own-target-pilot"
sys.path.insert(0, P)
import own_target_pilot as O
T, V, G, lik, D = O.T, O.V, O.G, O.lik, O.D

def off_target(rec0, seed, col, mode):
    rng = random.Random(f"starscream55|{mode}|{seed}|{col}")
    r0, th, h0 = lik.to_rh(rec0)
    for _ in range(200000):
        L = rng.uniform(0.1, 0.6)
        phi = rng.uniform(0, 2 * math.pi)
        dr, dh = L * math.cos(phi), L * math.sin(phi)
        if mode == "off_in" and dr + dh >= 0:   # departure falls
            continue
        if mode == "off_quad":
            if not (dr < 0 and dh < 0):  # inward and downward, as the rule-fit check requires
                continue
            dep0 = r0 - (1 - h0)
            Lmax = (dep0 - 0.03) / (abs(math.cos(phi)) + abs(math.sin(phi)))
            if Lmax < 0.02:
                continue
            L = min(L, Lmax)
            dr, dh = L * math.cos(phi), L * math.sin(phi)
        if mode == "off_out" and dr + dh <= 0:  # departure rises (against the rule)
            continue
        r, h = r0 + dr, h0 + dh
        dep = r - (1 - h)
        if r > 0.05 and 0.05 < h < 1.85 and dep > 0.03:
            return lik.to_xyz(r, th, h), phi, dep
    raise RuntimeError

def main():
    cache, workers, what = sys.argv[1], int(sys.argv[2]), sys.argv[3]
    assert workers <= 3
    t0 = time.time()
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        if what == "repro":
            tg = pool.map(O.target, [(s, d) for s in T.SEEDS for d in D])
            worlds = {}
            for s, x, ds, recs6, hx, tc, nrec in tg:
                worlds.setdefault(s, {})[x] = O.chord_world(recs6[0], hx, 0.6)
            sig = 0.01
            jobs = [(s, sig, j, worlds[s]) for s in T.SEEDS for j in range(T.DRAWS)]
            outs = pool.map(V.job, jobs, chunksize=4)
            print(f"wall {time.time()-t0:.1f}")
            for n in G.NS:
                for fac in G.SIGMA_FACTORS:
                    for line in O.tally(outs, sig, n, fac, "own_chord"):
                        print(line)
        else:
            base = pool.map(T.truth, [(s, "tent") for s in T.SEEDS])
            allb = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in D])
            rdir = {}
            for s_, d_, recs_ in allb:
                a0 = lik.to_rh(recs_[0]); a5 = lik.to_rh(recs_[5])
                rdir.setdefault(s_, []).append(math.atan2(a5[2] - a0[2], a5[0] - a0[0]))
            worlds = {}
            stats = []
            gaps = []
            for s, _, recs in base:
                worlds[s] = {}
                for ci, col in enumerate(D):
                    hx, phi, dep = off_target(recs[0], s, ci, what)
                    worlds[s][col] = O.chord_world(recs[0], hx, 0.6)
                    stats.append((phi, dep))
                    gaps.append(min(abs(math.degrees(math.remainder(phi - a, 2 * math.pi))) for a in rdir[s]))
            print(f"[{what}] targets: phi deg quartiles", sorted(round(math.degrees(p)) for p, _ in stats)[::45],
                  "target departure min/median/max", round(min(d for _, d in stats), 3),
                  round(sorted(d for _, d in stats)[len(stats)//2], 3), round(max(d for _, d in stats), 3))
            g = sorted(gaps)
            print(f"[{what}] angle from target direction to the nearest drawing's 5-look route direction (deg): "
                  f"min {g[0]:.1f}, q1 {g[len(g)//4]:.1f}, median {g[len(g)//2]:.1f}, q3 {g[3*len(g)//4]:.1f}, max {g[-1]:.1f}; "
                  f"route directions (deg) seed 0: {[round(math.degrees(a)) for a in rdir[0]]}")
            for sig in T.SIGMAS:
                jobs = [(s, sig, j, worlds[s]) for s in T.SEEDS for j in range(T.DRAWS)]
                outs = pool.map(V.job, jobs, chunksize=4)
                for n in G.NS:
                    for fac in G.SIGMA_FACTORS:
                        for line in O.tally(outs, sig, n, fac, what):
                            print(line)
            print(f"wall {time.time()-t0:.1f}")

if __name__ == "__main__":
    main()
