# tracker #87 design profile, run once before predictions.md from an empty scratch directory with -I:
# per-arm cost on keys pf87 650000-650003 (4 stands, one process). Printed (seconds per stand, one process):
# {'six78': 1.225, 'E5': 0.612, 'B5': 0.622, 'T57': 0.335, 'T66': 0.428, 'T50': 0.441, 'S50': 0.82}
# Its worlds87 / arm87 are early drafts of counted87.py's (no decel87 dispatch); not used by the run.
import sys, time, os
ROOT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
sys.path.insert(0, os.path.join(ROOT, "records/runs/20261027-uneven-spacing"))
sys.dont_write_bytecode = True
import uneven82 as U
S6, P, M, O, T, lik, D = U.S6, U.P, U.M, U.O, U.T, U.lik, U.D
P.MASKS.setdefault(4, tuple(range(1, 16)))
T._init(U.DEFAULT_CACHE)

def worlds87(prefix, i, rs, taus, ds, tgt):
    L = len(rs) + 1
    g = U.genU(prefix, i, rs)
    recs = g["recs"]
    info = {"held_at": {}, "rdraw": M.rdraw(i)}
    worlds = {f"mover|{x}": recs[x] for x in D}
    for y in D:
        worlds["chord|" + y] = U.chord_worldU(recs[y][0], tgt[y], M.Q_CHORD, taus)
        worlds["gentle|" + y] = U.chord_worldU(recs[y][0], tgt[y], S6.Q_GENTLE, taus)
        rw = O.route_world(recs[y], tgt[y], ds)
        held = [k for k in range(L) if rw[k] != recs[y][k]]
        info["held_at"][y] = held[0] if held else None
        worlds["route|" + y] = rw
    rec0 = recs["tent"][0]
    tq, phi = M.off_quad(rec0, f"mx74|offquad|{i}")
    worlds["chord_random"] = U.chord_worldU(rec0, tq if tq else rec0, M.Q_CHORD, taus)
    worlds["decel"] = U.decelU(rec0, taus)
    return g, worlds, info

def arm87(prefix, i, rs, taus, ds, tgt):
    g, worlds, info = worlds87(prefix, i, rs, taus, ds, tgt)
    to_score = {w: v for w, v in worlds.items() if not (w.startswith("route|") and info["held_at"][w[6:]] is None)}
    sc = U.score_worldsU(prefix, i, to_score, rs)
    return {w: U.mergedU(sc[w], rs, taus) for w in to_score}

def cal(g):
    t = sum(g); n = len(g)
    rs = tuple(n * x / t for x in g)
    ta = [0.0]
    for r in rs: ta.append(ta[-1] + r)
    return rs, tuple(ta)

tot = {}
for i in range(650000, 650004):
    t0 = time.time(); S6.stand_job(("pf87", i)); tot["six78"] = tot.get("six78", 0) + time.time() - t0
    ds, tgt = U.shared_targets("pf87", i)
    for name, g in (("E5", (1, 1, 1, 1)), ("B5", (1, 3, 3, 1)), ("T57", (107, 1, 81)), ("T66", (3, 8, 21)),
                    ("T50", (1, 2, 1)), ("S50", (3, 11, 1, 6, 1))):
        rs, ta = cal(g)
        t0 = time.time(); arm87("pf87", i, rs, ta, ds, tgt); tot[name] = tot.get(name, 0) + time.time() - t0
print({k: round(v / 4, 3) for k, v in tot.items()})
