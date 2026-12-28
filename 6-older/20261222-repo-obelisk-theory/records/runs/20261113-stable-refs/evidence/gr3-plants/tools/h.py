"""Plant harness for review-219-GR3. Usage: python3 h.py <plant>  (run against the scratch repo)."""
import json, subprocess, sys, re, pathlib
R = pathlib.Path("/private/tmp/claude-501/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/gr3/repo")
def sh(*a, check=False):
    p = subprocess.run(a, cwd=R, capture_output=True, text=True)
    return p
def reset():
    sh("git", "reset", "-q", "--hard", "gr3"); sh("git", "clean", "-qfd", "theory", ".github")
def rd(p): return (R / p).read_text(encoding="utf-8")
def wr(p, t): (R / p).write_text(t, encoding="utf-8")
def sub(p, a, b, n=1):
    t = rd(p); assert t.count(a) >= 1, (p, a); wr(p, t.replace(a, b, n))
def jb(): return json.loads(rd("theory/claims-bindings.json"))
def wjb(d): wr("theory/claims-bindings.json", json.dumps(d, ensure_ascii=False, indent=2) + "\n")
def add_approval(key, tc, **extra):
    row = {"key": key, "date": "2026-11-14T00:00:00+00:00", "tc": tc, **extra}
    t = rd("theory/APPROVALS.jsonl"); wr("theory/APPROVALS.jsonl", t + json.dumps(row, ensure_ascii=False) + "\n")
def run(label):
    sh("git", "add", "-A")
    sh("python3", ".github/scripts/record_indexes.py"); sh("git", "add", "-A")
    b = sh("python3", ".github/scripts/claims_register.py", "build")
    sh("git", "add", "-A")
    c = sh("python3", ".github/scripts/claims_register.py", "check")
    print(f"== {label}: build exit {b.returncode}; check exit {c.returncode}")
    for line in (b.stderr).splitlines()[:6]: print("  build:", line[:400])
    for line in (c.stdout + c.stderr).splitlines():
        if any(s in line for s in ("APPROVED WORDS", "REFUSED", "FAIL", "approved rows new", "refused entries", "PASS", "error", "HISTORY")):
            print("  check:", line[:500])
    return b, c
