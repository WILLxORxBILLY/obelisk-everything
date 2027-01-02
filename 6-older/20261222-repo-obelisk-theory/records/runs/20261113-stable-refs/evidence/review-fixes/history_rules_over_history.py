import json, subprocess, sys
sys.path.insert(0, ".github/scripts")
import claims_register as cr
def git(*a): return subprocess.run(["git", *a], capture_output=True, text=True).stdout
def reg(rev): return cr.jsonl_at(cr.OBELISK, rev, cr.REGISTER_PATH)
revs = git("log", "--format=%h", "--first-parent", "--reverse", "--", "theory/CLAIMS.jsonl").split()
fails = 0
for a, b in zip(revs, revs[1:]):
    A, B = reg(a), reg(b)
    errs = cr.history_errors(B, cr.History(a, f"{a}", base_rows=A, committed={r["id"] for r in A} | {r["id"] for r in B}))
    # rule (iii) between commits: a retired id in B absent from A
    new_retired = [r["id"] for r in B if r.get("status") == "retired" and r["id"] not in {x["id"] for x in A}]
    if errs or new_retired:
        fails += 1
        print(a, "->", b, len(errs), [e[:110] for e in errs], "new retired:", new_retired)
print("pairs:", len(revs) - 1, "pairs with a finding:", fails)
base = git("merge-base", "HEAD", "main").strip()
errs = cr.history_errors(reg("HEAD"), cr.History(base, base[:8], base_rows=reg(base), committed=None))
print("merge-base", base[:8], "-> HEAD:", errs or "no finding")
