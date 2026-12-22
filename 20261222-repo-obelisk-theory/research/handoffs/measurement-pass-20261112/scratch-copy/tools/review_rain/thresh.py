import random, rt, gen2
from collections import Counter, defaultdict
rt.NBOOT = 1000
names = ["MEMORY_BAND", "SAME_REST", "LEAK_BAND", "RISE", "TAIL_FLAT", "STEADY_CHANGE"]
orig = {n: getattr(rt, n) for n in names}
configs = [("as written", None, 1)] + [(f"{n} x{f}", n, f) for n in names for f in (0.5, 2)]
for w in ("plain", "physics", "patchwork", "two_stores"):
    exps = [[gen2.gen(w, rep, e, e % 23, {}) for e in range(272)] for rep in range(2)]
    base = None
    for label, n, f in configs:
        for k, v in orig.items(): setattr(rt, k, v)
        if n: setattr(rt, n, orig[n] * f)
        tally = defaultdict(Counter)
        for rep in range(2):
            rows = [rt.measure(x) for x in exps[rep]]
            R, V = rt.verdicts(rows, random.Random(rep))
            for q, v in V.items(): tally[q[:3]][v] += 1
        s = {q: "; ".join(f"{v} x{c}" for v, c in t.most_common()) for q, t in tally.items()}
        if base is None: base = s; print(f"## {w} as written: {s}")
        else:
            diff = {q: s[q] for q in s if s[q] != base[q]}
            print(f"   {label}: " + (str(diff) if diff else "no change"))
