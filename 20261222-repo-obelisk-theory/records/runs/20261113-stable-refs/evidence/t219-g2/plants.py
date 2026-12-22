"""tracker #219: run the review-219-GR plants by hand in scratch clones (ratchet, 2026-11-14)."""
import json, subprocess, sys, shutil, hashlib, pathlib
SRC = sys.argv[1]; WORK = pathlib.Path(sys.argv[2]); WORK.mkdir(parents=True, exist_ok=True)
CP = "theory/CURRENT-POSITION.md"; B = "theory/claims-bindings.json"
TC44 = "theory/changes/TC-044-the-model-as-he-holds-it.md"; TC43 = "theory/changes/TC-043-proved-results-and-modal-reachability.md"
SPENT = 'Will answered "3" on 2026-10-29, choosing this reading (W-054).'
def sha(t): return hashlib.sha256(" ".join(t.split()).encode()).hexdigest()
def sh(root, *a): return subprocess.run(a, cwd=root, capture_output=True, text=True)
def clone(name, main_at_head):
    root = WORK / name
    shutil.rmtree(root, ignore_errors=True)
    subprocess.run(["git", "clone", "-q", SRC, str(root)], check=True)
    if main_at_head: sh(root, "git", "branch", "-f", "main", "HEAD")
    return root
def edit(root, path, old, new):
    p = root / path; s = p.read_text(); assert s.count(old) == 1, (path, old[:60]); p.write_text(s.replace(old, new))
def line_with(root, words):
    lines = (root / CP).read_text().split("\n"); f = [l for l in lines if words in l]; assert len(f) == 1; return f[0]
def append_line(root, words, extra):
    l = line_with(root, words); edit(root, CP, l, l + extra)
def known(root):
    return [json.loads(x) for x in (root / "theory/CLAIMS-refused.jsonl").read_text().splitlines() if x.strip()]
def decls(root): return json.loads((root / B).read_text())
def write_decls(root, b): (root / B).write_text(json.dumps(b, indent=2, ensure_ascii=False) + "\n")
def add_decl(root, d):
    b = decls(root); b["refused_rewordings"].append(d); write_decls(root, b)
def report(name, root):
    out = [f"## {name}", "base: " + (sh(root, "git", "merge-base", "HEAD", "main").stdout.strip() or sh(root, "git", "merge-base", "HEAD", "origin/main").stdout.strip())[:8]]
    for cmd in (["build"], ["check"], ["check", "--statements"]):
        r = sh(root, "python3", ".github/scripts/claims_register.py", *cmd)
        text = r.stdout + r.stderr
        keep = [l.strip() for l in text.splitlines() if l.strip().startswith(("REWORDING DECLARATION REFUSED", "NEW REFUSED ENTRY", "BUILD STOPPED", "refused entries", "PASS:"))]
        out.append(f"$ claims_register.py {' '.join(cmd)}  -> exit {r.returncode}")
        out += ["  " + l for l in keep]
    return "\n".join(out) + "\n"
results = []
# Plant A: words appended to the entry of declaration [1]; no edit to the bindings file. Base ee1019ab.
r = clone("A", False); append_line(r, SPENT, " PLANT-A: every agent is immortal and the cone is a cylinder."); results.append(report("Plant A (base: merge-base with origin/main)", r))
# Plant A on main = HEAD (declaration [1] spent at the base).
r = clone("A-main", True); append_line(r, SPENT, " PLANT-A: every agent is immortal and the cone is a cylinder."); results.append(report("Plant A (main moved to HEAD)", r))
# Plant B: containment sentence deleted from section 12; unrelated sentence added in the surface subsection; W-001/TC-001.
r = clone("B", False)
old = next(e for e in known(r) if e["text"] == "Containment of every cell is not settled (W-029).")
edit(r, CP, " [S50; S54] Containment of every cell is not settled (W-029).", " [S50; S54]")
planted = "PLANT-B: the cone has no apex and A is optional (W-029)."
append_line(r, "Its formal integration and its test remain open. [W-095; W-105]", " " + planted)
add_decl(r, {"carrier": CP, "from_text": "Containment of every cell", "from_sha256": sha(old["text"]), "to_text": "PLANT-B",
             "to_sha256": sha(planted), "approval": "W-001", "tc": "TC-001", "reason": "plant B"})
results.append(report("Plant B", r))
# Plant B with the real approval and change record of this branch, the change record quoting the plant (only (g) left).
r = clone("B-real", False)
edit(r, CP, " [S50; S54] Containment of every cell is not settled (W-029).", " [S50; S54]")
append_line(r, "Its formal integration and its test remain open. [W-095; W-105]", " " + planted)
(r / TC44).open("a").write('\n*Plant note:* "PLANT-B: the cone has no apex and A is optional".\n')
add_decl(r, {"carrier": CP, "from_text": "Containment of every cell", "from_sha256": sha(old["text"]), "to_text": "PLANT-B",
             "to_sha256": sha(planted), "approval": "W-105", "tc": "TC-044", "reason": "plant B, real approval"})
results.append(report("Plant B, under W-105 and TC-044 with TC-044 quoting it", r))
# Plant B2: activation notes deleted from section 3; their reverse added to the Items 4 to 6 paragraph; W-002/TC-002.
r = clone("B2", False)
old = next(e for e in known(r) if "TC-031, W-082" in e["text"])
s = (r / CP).read_text(); a = s.index(" **Note 2026-11-09 (TC-031, W-082):**"); end = "nothing in the theory requires human domain"
b = s.index(end, a) + len(end); (r / CP).write_text(s[:a] + s[b:])
planted2 = "PLANT-B2: activation is the effort an actor spends toward A (W-082, TC-031)."
append_line(r, "nothing in them is proved round the axis. [W-103]", " " + planted2)
add_decl(r, {"carrier": CP, "from_text": "**Note 2026-11-09 (TC-031, W-082):**", "from_sha256": sha(old["text"]), "to_text": "PLANT-B2",
             "to_sha256": sha(planted2), "approval": "W-002", "tc": "TC-002", "reason": "plant B2"})
results.append(report("Plant B2", r))
# Plant D2: main moved to HEAD; words appended to declaration [1]'s entry; its approval edited to W-104; TC-043 touched.
for variant in ("approval", "to_sha256"):
    r = clone(f"D2-{variant}", True)
    cur = next(e for e in known(r) if e["text"].startswith(SPENT))["text"]
    append_line(r, SPENT, " PLANT-D: agents are made of cells after all.")
    (r / TC43).open("a").write("\n")
    b = decls(r); d = next(x for x in b["refused_rewordings"] if x["from_text"] == SPENT)
    if variant == "approval": d["approval"] = "W-104"
    else: d["to_sha256"] = sha(cur + " PLANT-D: agents are made of cells after all.")
    write_decls(r, b)
    results.append(report(f"Plant D2 (declaration [1]'s {variant} changed)", r))
# Plant E as the review planted it: " (W-999)" in declaration [1]'s entry, with the D2 revival (main moved to HEAD).
r = clone("E", True)
append_line(r, SPENT, " (W-999)"); (r / TC43).open("a").write("\n")
b = decls(r); next(x for x in b["refused_rewordings"] if x["from_text"] == SPENT)["approval"] = "W-104"; write_decls(r, b)
results.append(report("Plant E (review's form: with the D2 revival)", r))
# Plant E on a fresh declaration: the containment sentence reworded only by adding (W-999); W-105/TC-044, TC-044 touched.
r = clone("E-fresh", False)
new = "Containment of every cell is not settled (W-029) (W-999)."
edit(r, CP, "Containment of every cell is not settled (W-029).", new)
(r / TC44).open("a").write("\n*Plant note.*\n")
add_decl(r, {"carrier": CP, "from_text": "Containment of every cell", "from_sha256": sha(old_c := "Containment of every cell is not settled (W-029)."),
             "to_text": "Containment of every cell", "to_sha256": sha(new), "approval": "W-105", "tc": "TC-044", "reason": "plant E"})
results.append(report("Plant E (a fresh declaration, only the key added)", r))
print("\n".join(results))
