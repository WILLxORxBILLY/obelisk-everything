import random, sys
from gen import W, Gen, nturns, ev, nx, rand_tree
def stats(w, tr):
    """P: turns made by a thing carrying x inside a segment; F: turns of a thing carrying x by a fixed thing; u: uses"""
    if nx(tr) == 0: return 0, 0
    if tr == "x": return 0, 0
    s, t = tr[1], tr[2]
    Ps, Fs = stats(w, s); Pt, Ft = stats(w, t)
    if nx(s) and nx(t): return Ps + Pt, Fs + Ft
    if nx(s): return Ps + 1, Fs          # the thing carrying x turns a fixed thing: paid
    return Pt, Ft + 1                    # a fixed thing turns the thing carrying x
def bound(u, P, F): return 8 * u * P + 5 * u * u + 3 * u + (u * u * F) // 4
if __name__ == "__main__":
    m = int(sys.argv[1]); w = W(m); rng = random.Random(int(sys.argv[2])); worst = 0; worst2 = 0; n = 0
    for _ in range(int(sys.argv[3])):
        u = rng.randint(1, 10); ua = rng.randint(0, u)
        a = rand_tree(w, rng, rng.randint(0, 20), ua); b = rand_tree(w, rng, rng.randint(0, 12), u - ua)
        g = Gen(w); out = g.pair(a, b, w.I())
        assert g.reg.inspan(out) and out == w.tt(lambda x: w.B(ev(w, a, x), ev(w, b, x)))
        Pa, Fa = stats(w, a); Pb, Fb = stats(w, b); P, F = Pa + Pb, Fa + Fb; t = nturns(a) + nturns(b)
        bd = bound(max(u, 1), P, F); assert g.reg.ands <= bd, (g.reg.ands, bd, u, P, F)
        assert bd <= (13 * max(u, 2) + (max(u, 2) ** 2) // 4 + 1) * (t + 1), (bd, u, t)
        worst = max(worst, g.reg.ands / bd); n += 1
    print(f"m={m}: {n} comparings, every program within its formula; largest products/formula {worst:.3f}")
