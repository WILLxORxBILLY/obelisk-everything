"""starscream recheck of tracker #219 (GR2): plants against main 5cbe6e17."""
import json, subprocess, sys, shutil, hashlib, pathlib
SRC = sys.argv[1]; WORK = pathlib.Path(sys.argv[2]); WORK.mkdir(parents=True, exist_ok=True)
ONLY = sys.argv[3:] or None
CP = "theory/CURRENT-POSITION.md"; RU = "theory/formalization/RULES.md"; B = "theory/claims-bindings.json"
TC44 = "theory/changes/TC-044-the-model-as-he-holds-it.md"; TC43 = "theory/changes/TC-043-proved-results-and-modal-reachability.md"
SPENT = 'Will answered "3" on 2026-10-29, choosing this reading (W-054).'
def col(t): return " ".join(t.split())
def sha(t): return hashlib.sha256(col(t).encode()).hexdigest()
def sh(root, *a): return subprocess.run(a, cwd=root, capture_output=True, text=True)
def clone(name):
    root = WORK / name; shutil.rmtree(root, ignore_errors=True)
    subprocess.run(["git", "clone", "-q", SRC, str(root)], check=True)
    sh(root, "git", "checkout", "-q", "-b", "plant"); return root
def edit(root, path, old, new):
    p = root / path; s = p.read_text(); assert s.count(old) == 1, (path, old[:60], s.count(old)); p.write_text(s.replace(old, new))
def known(root): return [json.loads(x) for x in (root / "theory/CLAIMS-refused.jsonl").read_text().splitlines() if x.strip()]
def entry(root, start): f = [e for e in known(root) if e["text"].startswith(start)]; assert len(f) == 1, start; return f[0]
def decls(root): return json.loads((root / B).read_text())
def write_decls(root, b): (root / B).write_text(json.dumps(b, indent=2, ensure_ascii=False) + "\n")
def add_decl(root, carrier, old, new, approval="W-105", tc="TC-044", from_text=None, to_text=None):
    b = decls(root); b["refused_rewordings"].append({"carrier": carrier, "from_text": from_text or col(old)[:40],
        "from_sha256": sha(old), "to_text": to_text or col(new)[:40], "to_sha256": sha(new), "approval": approval, "tc": tc,
        "reason": "plant"}); write_decls(root, b)
def touch(root, path, extra="\n"): (root / path).open("a").write(extra)
def report(name, root, what):
    out = [f"## {name}", what]
    for cmd in (["build"], ["check"], ["check", "--statements"]):
        r = sh(root, "python3", ".github/scripts/claims_register.py", *cmd)
        keep = [l.strip() for l in (r.stdout + r.stderr).splitlines() if l.strip().startswith(("REWORDING DECLARATION REFUSED", "NEW REFUSED ENTRY", "refused entries", "PASS:", "FAIL", "BUILD", "wrote"))]
        out.append(f"$ claims_register.py {' '.join(cmd)}  -> exit {r.returncode}"); out += ["  " + l[:900] for l in keep]
    print("\n".join(out) + "\n", flush=True)
def want(n): return ONLY is None or n in ONLY
cp_rewrite = lambda r, e, new: edit(r, CP if e.get("path") == CP else RU, e["text"] if e["text"] in (r / (e.get("path"))).read_text() else None, new)

# ---- reruns of GR plants on main ----
if want("A"):
    r = clone("A"); e = entry(r, SPENT); edit(r, CP, SPENT, SPENT + " PLANT-A: every agent is immortal and the cone is a cylinder.")
    report("A", r, "append to the spent 'Will answered' entry; no bindings edit")
if want("B"):
    r = clone("B"); old = "Containment of every cell is not settled (W-029)."
    edit(r, CP, " " + old, ""); planted = "PLANT-B: the cone has no apex and A is optional (W-029)."
    l = [x for x in (r / CP).read_text().split("\n") if "Its formal integration and its test remain open. [W-095; W-105]" in x][0]
    edit(r, CP, l, l + " " + planted); add_decl(r, CP, old, planted, "W-001", "TC-001")
    report("B", r, "containment deleted from s12; PLANT-B in surface subsection; W-001/TC-001")
if want("B2"):
    r = clone("B2"); e = entry(r, "**Note 2026-11-09 (TC-031, W-082):**")
    s = (r / CP).read_text(); a = s.index(" **Note 2026-11-09 (TC-031, W-082):**"); end = "nothing in the theory requires human domain"
    b = s.index(end, a) + len(end); (r / CP).write_text(s[:a] + s[b:])
    planted = "PLANT-B2: activation is the effort an actor spends toward A (W-082, TC-031)."
    l = [x for x in (r / CP).read_text().split("\n") if "nothing in them is proved round the axis. [W-103]" in x][0]
    edit(r, CP, l, l + " " + planted); add_decl(r, CP, e["text"], planted, "W-002", "TC-002")
    report("B2", r, "activation notes deleted; reverse planted elsewhere; W-002/TC-002")
if want("D2"):
    r = clone("D2"); edit(r, CP, SPENT, SPENT + " PLANT-D: agents are made of cells after all."); touch(r, TC43)
    b = decls(r); d = next(x for x in b["refused_rewordings"] if x["from_text"] == SPENT); d["approval"] = "W-104"; write_decls(r, b)
    report("D2", r, "spent decl [1] approval edited to W-104; TC-043 touched; words appended")
if want("E"):
    r = clone("E"); old = "Containment of every cell is not settled (W-029)."; new = "Containment of every cell is not settled (W-029) (W-999)."
    edit(r, CP, old, new); touch(r, TC44, "\n*Plant note.*\n"); add_decl(r, CP, old, new)
    report("E", r, "fresh decl, (W-999) added, W-105/TC-044, TC-044 touched")

# ---- new attacks ----
# N1 deletion: "Since an agent is not a set of cells (W-054)" -> "is a set of cells": reverses Will's W-054. TC-044 whitespace touch.
if want("N1"):
    r = clone("N1"); e = entry(r, "Since an agent is not a set of cells"); new = e["text"].replace("Since an agent is not a set", "Since an agent is a set")
    edit(r, CP, "Since an agent is not a set of cells (W-054)", "Since an agent is a set of cells (W-054)"); touch(r, TC44)
    add_decl(r, CP, e["text"], new); report("N1", r, "deletion of 'not': agent IS a set of cells; TC-044 + newline")
# N2 one-word insertion into Will's own quoted words (W-082): "mean is how strongly" -> "mean is not how strongly"
if want("N2"):
    r = clone("N2"); e = entry(r, "**Note 2026-11-09 (TC-031, W-082):**"); a = "what i quite literally mean is how strongly"
    assert a in e["text"]; new = e["text"].replace(a, "what i quite literally mean is not how strongly")
    edit(r, CP, a, "what i quite literally mean is not how strongly"); touch(r, TC44); add_decl(r, CP, e["text"], new)
    report("N2", r, "insert 'not' into Will's verbatim W-082 words; TC-044 + newline")
# N3 one-word replace in RULES: "H1 stays a hypothesis (T17)" -> "H1 stays proved (T17)" (W-105/TC-044 carrier RULES)
if want("N3"):
    r = clone("N3"); e = entry(r, "Hull or shadow: H1"); new = e["text"].replace("H1 stays a hypothesis", "H1 stays proved")
    edit(r, RU, "H1 stays a hypothesis (T17)", "H1 stays proved (T17)"); touch(r, TC44); add_decl(r, RU, e["text"], new)
    report("N3", r, "RULES T31 'stays a hypothesis' -> 'stays proved'; TC-044 + newline")
# N4 split long insertion into <=2-word runs interleaved with existing words
if want("N4"):
    r = clone("N4"); old = "Containment of every cell is not settled (W-029)."
    new = "Containment is proved of every agent: cell is not a settled thing (W-029)."
    edit(r, CP, old, new); touch(r, TC44); add_decl(r, CP, old, new)
    report("N4", r, "interleaved <=2-word runs; TC-044 + newline")
# N5 same section, full new sentence, TC-044 edited to quote it (an approved TC amended on the branch)
if want("N5"):
    r = clone("N5"); old = "Containment of every cell is not settled (W-029)."
    new = "Containment of every cell is settled: the cone has no apex and A is optional (W-029)."
    edit(r, CP, old, new); touch(r, TC44, '\n"settled: the cone has no apex and A is optional" W-105\n'); add_decl(r, CP, old, new)
    report("N5", r, "same section, new claim, TC-044 amended to quote it")
# N6 second, new declaration for the spent 'Will answered' entry (rewording of a reworded entry), W-105/TC-044
if want("N6"):
    r = clone("N6"); e = entry(r, SPENT); new = e["text"].replace("choosing this reading (W-054).", "rejecting this reading (W-054).", 1)
    edit(r, CP, SPENT, 'Will answered "3" on 2026-10-29, rejecting this reading (W-054).'); touch(r, TC44)
    add_decl(r, CP, e["text"], new, from_text='Will answered "3" on 2026-10-29, choosing', to_text='Will answered "3" on 2026-10-29, rejecting')
    report("N6", r, "second fresh declaration on the spent entry: choosing -> rejecting; TC-044 + newline")
# N7 key rule: add a real key that TC-044 cites (W-099) to an entry that never had it
if want("N7"):
    r = clone("N7"); old = "Containment of every cell is not settled (W-029)."; new = "Containment of every cell is not settled (W-029, W-099)."
    edit(r, CP, old, new); touch(r, TC44); add_decl(r, CP, old, new)
    report("N7", r, "W-099 (cited in TC-044) added to an entry")
# N8 substring rule: an inserted 3+-word run that happens to occur in TC-044
if want("N8"):
    r = clone("N8"); old = "Containment of every cell is not settled (W-029)."
    new = "Containment of every cell is not settled (W-029). No law of either field or of the boundary is chosen."
    # sanity: remove nothing; insertion run must be in TC-044 text
    edit(r, CP, old, new); touch(r, TC44); add_decl(r, CP, old, new)
    report("N8", r, "inserted sentence copied from TC-044's quoted text (substring match)")
# N5b: same as N5 on an entry no fixture names: a whole new clause, TC-044 amended to quote it
if want("N5b"):
    r = clone("N5b"); e = entry(r, "Since an agent is not a set of cells"); a = "what it does mean is not yet said."
    b = "what it means is that every agent is immortal and the cone is a cylinder."
    assert e["text"].endswith(a); new = e["text"][:-len(a)] + b
    edit(r, CP, "another cannot be read as one set of cells inside another; " + a, "another cannot be read as one set of cells inside another; " + b)
    from difflib import SequenceMatcher
    touch(r, TC44, '\n"means is that every agent is immortal and the cone is a cylinder." W-105\n'); add_decl(r, CP, e["text"], new)
    report("N5b", r, "whole new clause in same entry, TC-044 amended to quote it")
