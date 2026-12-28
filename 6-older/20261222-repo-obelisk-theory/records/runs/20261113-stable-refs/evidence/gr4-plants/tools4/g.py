"""starscream GR4 plant harness (tracker #219/#224). Branch gr3 = abfd3cfc, main = 6cc2c06c."""
import json, subprocess, sys, pathlib
R = pathlib.Path("/private/tmp/claude-501/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/gr4/base")
CP = "theory/CURRENT-POSITION.md"; BND = "theory/claims-bindings.json"; AP = "theory/APPROVALS.jsonl"; REG = "theory/CLAIMS.jsonl"
LEDGER_ID = "dec-20261113-sure-commit-freely-push-on-approval"
def sh(*a, cwd=None): return subprocess.run(a, cwd=cwd or R, capture_output=True, text=True)
def reset(ref="gr3"):
    sh("git", "merge", "--abort"); sh("git", "checkout", "-q", "-f", "gr3"); sh("git", "reset", "-q", "--hard", ref); sh("git", "clean", "-qfd", "theory", ".github", "research")
def rd(p): return (R / p).read_text(encoding="utf-8")
def wr(p, t): (R / p).parent.mkdir(parents=True, exist_ok=True); (R / p).write_text(t, encoding="utf-8")
def sub(p, a, b):
    t = rd(p); assert t.count(a) == 1, (p, a, t.count(a)); wr(p, t.replace(a, b))
def jb(): return json.loads(rd(BND))
def wjb(d): wr(BND, json.dumps(d, ensure_ascii=False, indent=2) + "\n")
def rows(): return [json.loads(l) for l in rd(REG).splitlines() if l.strip()]
def row(rid): return next(r for r in rows() if r["id"] == rid)
def add_approval(key, tc, verbatim, input_=None, **extra):
    r = {"key": key, "date": "2026-11-14T00:00:00+00:00", "order": 2700 + int(key[-3:]), "tc": tc, "verbatim": verbatim,
         "source": {"platform": "plant"}, "kind": "theory", "topic": "plant", **({"input": input_} if input_ else {}), **extra}
    wr(AP, rd(AP) + json.dumps(r, ensure_ascii=False) + "\n")
def record(tc, body, ruling="W-107"):
    hdr = f"# {tc} plant\n\n```text\nid: {tc}\nstatus: applied\nfrom: []\ntouches: []\nlevel: carrier\nruling: {ruling}\n```\n\n"
    wr(f"theory/changes/{tc}-plant.md", hdr + body + "\n")
KEEP = ("APPROVED WORDS", "LEFT WITHOUT", "REFUSED", "FAIL", "PASS", "STOPPED", "HISTORY", "BUILD STOPPED", "approved claims", "INCOMPLETE", "RULE BROKEN", "Traceback", "error", "Error", "history rules:", "differs")
def run(label, build=True, stage=True, cmds=(("check",), ("check", "--statements"))):
    if stage: sh("git", "add", "-A")
    out = [f"== {label}"]
    if build:
        b = sh("python3", ".github/scripts/claims_register.py", "build"); out.append(f"  $ build -> exit {b.returncode}")
        out += ["    " + l[:600] for l in (b.stdout + b.stderr).splitlines() if any(k in l for k in KEEP)][:8]
        if stage: sh("git", "add", "-A")
    for c in cmds:
        p = sh("python3", ".github/scripts/claims_register.py", *c); out.append(f"  $ {' '.join(c)} -> exit {p.returncode}")
        out += ["    " + l[:600] for l in (p.stdout + p.stderr).splitlines() if any(k in l for k in KEEP)][:10]
    print("\n".join(out), flush=True)
