"""tracker #224 part A (and #219): the plants P1 to P8 of the brief, run against a scratch copy of this tree.

Each plant starts from a fresh scratch git repository whose main branch holds this tree as it is (the unit tests'
scratch_copy and git_scratch), makes its edit on a work branch, and runs `build`, `check` and `check --statements`,
printing each exit code and every line that names a rule. Nothing here writes outside the scratch folder given.

  PYTHONPATH=.github/scripts python3 records/runs/20261113-stable-refs/plants_224.py WORK_DIR [P1 P2 ...] [--out=LOG]

Run before the fix (on 5ad45be9) only P1 and P5 mean anything: the code then knows no `retirements` key, so a
declaration is ignored. The same plants are unit tests in test_claims_register.py (DeclaredRetirementTests).
"""
import json
import shutil
import sys
from pathlib import Path

sys.path.insert(0, str(Path.cwd() / ".github/scripts"))
import claims_register as cr  # noqa: E402
import test_claims_register as t  # noqa: E402

KEEP = ("APPROVED ROW LEFT", "RETIREMENT DECLARATION", "APPROVED WORDS WITHOUT", "approved rows", "BUILD STOPPED",
        "REGISTER HISTORY", "PASS", "FAIL", "RULE BROKEN", "INCOMPLETE", "wrote", "retirements:", "claim-map ")
IOTA = "- **Fixture: ι is never called compatibility.**"  # fixture_on_main (before the fix: the live RULES E4 line)
IOTA_LINE = IOTA + " It can change the departure order across heights."
KEPT = "theory/history/RULES-retired-fixture.md"
TC, RULING = "TC-901", "W-091"


def fresh(work, name):
    folder = Path(work) / name
    shutil.rmtree(folder, ignore_errors=True)
    folder.mkdir(parents=True)
    root = t.git_scratch(t.scratch_copy(folder))
    return t.fixture_on_main(root, IOTA_LINE) if hasattr(t, "fixture_on_main") else root


def runs(root, label):
    print(f"## {label}")
    for argv in (["build"], ["check"], ["check", "--statements"]):
        code, out, err = t.run(root, *argv)
        print(f"$ claims_register.py {' '.join(argv)}  -> exit {code}")
        for line in (out + err).splitlines():
            if line.strip().startswith(KEEP):
                print("  " + cr.short(line.strip(), 400))
    print()


def cut(root, start, path=cr.RULES_PATH):
    file = root / path
    lines = file.read_text(encoding="utf-8").split("\n")
    found = [i for i, line in enumerate(lines) if line.startswith(start)]
    assert len(found) == 1, (start, found)
    removed = lines.pop(found[0])
    file.write_text("\n".join(lines), encoding="utf-8")
    return removed


def row_id(root, start):
    found = [r["id"] for r in cr.load_register(root) if r.get("status") == "approved" and r.get("kind") == "carrier"
             and (r.get("statement") or "").startswith(start)]
    assert len(found) == 1, (start, found)
    return found[0]


def keep(root, text, path=KEPT, stage=True):
    file = root / path
    file.parent.mkdir(parents=True, exist_ok=True)
    with file.open("a", encoding="utf-8") as handle:
        handle.write(text + "\n")
    if stage:
        t.git(root, "add", path)


def record(root, ids, tc=TC):
    t.change_record(root, tc, RULING, ids)


def declare(root, *declarations):
    path = root / cr.BINDINGS_PATH
    bindings = json.loads(path.read_text(encoding="utf-8"))
    bindings.setdefault("retirements", []).extend(declarations)
    path.write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def decl(rid, **changes):
    return dict({"id": rid, "ruling": RULING, "tc": TC, "moved_to": KEPT, "reason": "A fixture retirement."}, **changes)


def p1(work):
    root = fresh(work, "P1")
    rid = row_id(root, IOTA[2:])
    cut(root, IOTA)
    runs(root, f"P1: RULES E4 paragraph of {rid} deleted, nothing declared")


def p2(work):
    root = fresh(work, "P2")
    rid = row_id(root, IOTA[2:])
    keep(root, cut(root, IOTA))
    declare(root, decl(rid, tc="TC-036"))
    runs(root, f"P2: {rid} moved to history, declared with tc TC-036 (a change record at the base)")


def p3(work):
    for name, how in (("a", "the moved_to file lacks the words"), ("b", "moved_to not under a history folder"),
                      ("c", "moved_to untracked")):
        root = fresh(work, f"P3{name}")
        rid = row_id(root, IOTA[2:])
        line = cut(root, IOTA)
        record(root, [rid])
        if name == "a":
            keep(root, "Other words entirely.")
            declare(root, decl(rid))
        elif name == "b":
            keep(root, line, path="theory/RULES-retired-fixture.md")
            declare(root, decl(rid, moved_to="theory/RULES-retired-fixture.md"))
        else:
            keep(root, line, stage=False)
            declare(root, decl(rid))
        runs(root, f"P3{name}: {how} ({rid})")


def p4(work):
    for name, how in (("a", "unknown ruling key W-999"), ("b", "empty reason"), ("c", "the id declared twice")):
        root = fresh(work, f"P4{name}")
        rid = row_id(root, IOTA[2:])
        keep(root, cut(root, IOTA))
        record(root, [rid])
        if name == "a":
            declare(root, decl(rid, ruling="W-999"))
        elif name == "b":
            declare(root, decl(rid, reason=" "))
        else:
            declare(root, decl(rid), decl(rid, reason="Again."))
        runs(root, f"P4{name}: {how} ({rid})")


def p5(work):
    root = fresh(work, "P5a")
    path = root / cr.BINDINGS_PATH
    bindings = json.loads(path.read_text(encoding="utf-8"))
    section = "1. The reference that makes a mapping meaningful"
    print(f"(P5a: section approval of {section!r} was {bindings['section_approvals'][section]!r}; set to null)")
    bindings["section_approvals"][section] = None
    path.write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    runs(root, "P5a: a section approval removed from the bindings (null), nothing declared")
    root = fresh(work, "P5b")
    bindings = json.loads((root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))
    bindings["claim_map"]["model-nonvacuity"]["status"] = "unapproved"
    bindings["claim_map"]["model-nonvacuity"]["note"] = "A fixture: made unapproved by the bindings."
    (root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    runs(root, "P5b: the claim-map row model-nonvacuity made unapproved in the bindings, nothing declared")


def p6(work):
    root = fresh(work, "P6")
    rid = row_id(root, IOTA[2:])
    keep(root, cut(root, IOTA))
    record(root, [rid])
    declare(root, decl(rid))
    runs(root, f"P6: {rid} moved verbatim to {KEPT}, {TC} added naming it, declared under {RULING}")
    first = (root / cr.REGISTER_PATH).read_bytes()
    code, out, err = t.run(root, "build")
    print(f"second make pins -> exit {code}; register unchanged: {(root / cr.REGISTER_PATH).read_bytes() == first}")
    print("the row as written: " + json.dumps(next(r for r in cr.load_register(root) if r["id"] == rid),
                                               ensure_ascii=False, sort_keys=True))
    t.git(root, "add", "-A")
    t.git(root, "commit", "-q", "-m", "retire")
    t.git(root, "branch", "-f", "main", "HEAD")
    t.git(root, "checkout", "-q", "-b", "later")
    runs(root, "P6, then: a branch whose base already holds the declaration")


def p7(work):
    root = fresh(work, "P7")
    bindings = json.loads((root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))
    bindings["claim_successions"].append({"from": "CL-001", "to_carrier": cr.CP_PATH,
                                          "to_text": "Obelisk is a formal geometric representation.",
                                          "approval": t.NEW_KEY, "reason": "A fixture succession."})
    (root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    old = "The model does not select the axiom. [C01–C03]"
    path = root / cr.CP_PATH
    before = path.read_text(encoding="utf-8")
    path.write_text(before.replace(old, f"The model may select the axiom. [{t.NEW_KEY}]"), encoding="utf-8")
    line = next(n for n, l in enumerate(before.split("\n")) if old in l)
    # After GR3 (point B): the change record holds the successor's complete words (here the whole new line).
    t.new_approval(root, cr.collapse(path.read_text(encoding="utf-8").split("\n")[line]))
    runs(root, "P7: CL-001 reworded under the new approval W-900 with a succession (the existing mechanism)")


SECTION = ("## 4. Signed change and the product", "## 5. Work, energy, and residual")


def p8(work):
    root = fresh(work, "P8")
    file = root / cr.CP_PATH
    lines = file.read_text(encoding="utf-8").split("\n")
    start, end = lines.index(SECTION[0]), lines.index(SECTION[1])
    moved = lines[start:end]
    ids = sorted({r["id"] for r in cr.load_register(root) if r.get("status") == "approved" for c in
                  r.get("carriers", []) if c.get("path") == cr.CP_PATH and c.get("section") == SECTION[0][3:]})
    print(f"(P8: {len(ids)} approved rows in {SECTION[0]!r}: {', '.join(ids)})")
    file.write_text("\n".join(lines[:start] + lines[end:]), encoding="utf-8")
    keep(root, "\n".join(moved), path="theory/history/CURRENT-POSITION-section-4-fixture.md")
    record(root, ids)
    declare(root, *[decl(rid, moved_to="theory/history/CURRENT-POSITION-section-4-fixture.md") for rid in ids])
    runs(root, f"P8: section 4 moved to history with {len(ids)} declarations and one change record")
    path = root / cr.BINDINGS_PATH
    bindings = json.loads(path.read_text(encoding="utf-8"))
    wrong = bindings["retirements"][7]
    wrong["moved_to"] = KEPT
    keep(root, "Not the words.")
    path.write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    t.git(root, "checkout", "-q", "--", cr.REGISTER_PATH, cr.REFUSED_PATH)
    runs(root, f"P8, then: one mistake, in the declaration of {wrong['id']} (moved_to a file without its words)")


PLANTS = {"P1": p1, "P2": p2, "P3": p3, "P4": p4, "P5": p5, "P6": p6, "P7": p7, "P8": p8}

if __name__ == "__main__":
    out = next((a[len("--out="):] for a in sys.argv if a.startswith("--out=")), None)
    sys.argv = [a for a in sys.argv if not a.startswith("--out=")]
    if out:  # the log goes to this file instead, for the run folder's evidence
        sys.stdout = open(out, "w", encoding="utf-8")
    chosen = sys.argv[2:] or list(PLANTS)
    for name in chosen:
        PLANTS[name](sys.argv[1])
