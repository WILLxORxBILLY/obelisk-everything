# Extra read-outs: Wilson 95% intervals for the frozen rule's rates, and the support rate
# of a variant rule that drops T1 (Myrheim-Meyer), the statistic most hurt by missing links.
import json, glob, math, numpy as np
import importlib.util, io, contextlib
spec = importlib.util.spec_from_file_location("ev", "evaluate.py")
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    ev = importlib.util.module_from_spec(spec); spec.loader.exec_module(ev)
def wilson(k, n, z=1.96):
    p = k / n; d = 1 + z*z/n; c = p + z*z/(2*n); h = z*math.sqrt(p*(1-p)/n + z*z/(4*n*n))
    return (c - h)/d, (c + h)/d
for p in sorted(glob.glob("out/val_*.jsonl")):
    rs = ev.load(p); fam = rs[0]["family"]; n = len(rs)
    sup = sum(ev.decide(r)[0] == "SUPPORT" for r in rs)
    noT1 = sum(ev.decide(r)[0] != "NO_RESULT" and set(ev.decide(r)[1]) <= {"T1_mm"} for r in rs)
    lo, hi = wilson(sup, n)
    print(f"{fam:6s} support {sup:2d}/{n} = {sup/n:.3f}  (Wilson 95% {lo:.3f}-{hi:.3f}); support if T1 dropped: {noT1:2d}/{n}")
