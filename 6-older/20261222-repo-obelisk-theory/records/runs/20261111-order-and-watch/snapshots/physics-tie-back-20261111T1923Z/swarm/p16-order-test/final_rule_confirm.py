# CONFIRMATION RUN (fresh seeds 5000-5029, rule frozen beforehand). The frozen three-outcome rule (RESULT.md section "Frozen design", step 7) applied to all
# validation worlds. SUPPORT: all six statistics pass. NO_RESULT: preconditions fail, or the
# only failing statistic is T1 (count-based dimension, which missing links push upward).
# REFUTATION: anything else.
import glob, importlib.util, io, contextlib
spec = importlib.util.spec_from_file_location("ev", "evaluate.py")
with contextlib.redirect_stdout(io.StringIO()):
    ev = importlib.util.module_from_spec(spec); spec.loader.exec_module(ev)
def final(r):
    d, f = ev.decide(r)
    if d == "NO_RESULT": return "NO_RESULT"
    if not f: return "SUPPORT"
    if f == ["T1_mm"]: return "NO_RESULT"
    return "REFUTATION"
print(f"{'family':6s} SUPPORT NO_RESULT REFUTATION (of 30)")
for p in sorted(glob.glob("out/confirm/val_*.jsonl")):
    rs = ev.load(p); out = [final(r) for r in rs]
    print(f"{rs[0]['family']:6s} {out.count('SUPPORT'):7d} {out.count('NO_RESULT'):9d} {out.count('REFUTATION'):10d}")
