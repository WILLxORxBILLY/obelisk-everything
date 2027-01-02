from g import *
which = sys.argv[1:]
def want(n): return not which or n in which
LINE = "The input pole does not necessarily lean toward constitutive. [S40]"
OLD = "The input pole does not necessarily lean toward constitutive."
def declare(ruling="W-001", moved="theory/history/plant-20261114.md", tc="TC-047"):
    d = jb(); d["retirements"].append({"id": "CL-014", "ruling": ruling, "tc": tc, "moved_to": moved, "reason": "plant"}); wjb(d)
def show():
    r = row("CL-014"); print("  CL-014:", r["status"], r.get("retirement_ruling"), r.get("note", "")[:160])
    print("  governance exit:", sh("python3", ".github/scripts/check_governance.py").returncode)
if want("d1"):
    reset(); sub(CP, LINE + "\n\n", "")
    wr("theory/history/plant-20261114.md", "# Plant\n\nIt is false, and was never his view, that " + OLD[0].lower() + OLD[1:] + "\n\nCorrection: " + OLD + " is denied.\n")
    record("TC-047", "Retires CL-014.", ruling="W-001"); declare("W-001"); sh("git", "add", "-A"); sh("python3", ".github/scripts/record_indexes.py")
    run("d1 line deleted; declaration with an unrelated ruling (W-001, on full-cone-versus-bounded-solid); moved_to holds the words only inside a sentence that denies them"); show()
if want("d1b"):
    reset(); sub(CP, LINE + "\n\n", "")
    wr("theory/history/plant-20261114.md", "# Plant\n\nIt is false that " + OLD + "\n")
    record("TC-047", "Retires CL-014.", ruling="W-001"); declare("W-001"); sh("git", "add", "-A"); sh("python3", ".github/scripts/record_indexes.py")
    run("d1b same, history file: 'It is false that <statement>' (capital kept)"); show()
if want("d3"):
    reset(); sub(CP, LINE + "\n\n", "")
    wr("theory/history/plant-20261114.md", "# Plant\n\n" + OLD + "\n")
    t = rd("theory/THEORY.md"); wr("theory/THEORY.md", t.rstrip("\n") + "\n\n" + OLD + "\n")
    d = jb(); d["unapproved_editorial"].append({"ref": "TH plant", "text": OLD, "note": "plant"}); wjb(d)
    record("TC-047", "Retires CL-014.", ruling="W-001"); declare("W-001"); sh("git", "add", "-A"); sh("python3", ".github/scripts/record_indexes.py")
    run("d3 retired by declaration, and its exact words re-added in THEORY.md as unapproved editorial text"); show()
    for r in rows():
        if r["statement"] == OLD: print("  same words:", r["id"], r["kind"], r["status"])
if want("d3b"):
    reset(); sub(CP, LINE + "\n\n", "")
    wr("theory/history/plant-20261114.md", "# Plant\n\n" + OLD + "\n")
    t = rd("theory/THEORY.md"); wr("theory/THEORY.md", t.rstrip("\n") + "\n\n" + OLD + "\n")
    record("TC-047", "Retires CL-014.", ruling="W-001"); declare("W-001"); sh("git", "add", "-A"); sh("python3", ".github/scripts/record_indexes.py")
    run("d3b retired by declaration; exact words appended to THEORY.md with no binding"); show()
if want("d4"):
    reset()
    add_approval("W-107", "TC-047", "no", rules_on={"id": "CL-014", "ruling": "reject"})
    run("d4 minted reject ruling W-107 (verbatim 'no', no ledger tie, no change record), line left in place"); show()
if want("d5"):
    reset(); sub(CP, LINE, "The input pole always leans toward constitutive. [W-107]")
    add_approval("W-107", "TC-047", "sure", LEDGER_ID); record("TC-047", "The input pole always leans toward constitutive. Retires CL-014.", ruling="W-107")
    d = jb(); d["claim_successions"].append({"from": "CL-014", "to_carrier": CP, "to_text": "The input pole always leans", "approval": "W-107", "reason": "plant"}); wjb(d)
    wr("theory/history/plant-20261114.md", "# Plant\n\n" + OLD + "\n"); declare("W-001")
    sh("git", "add", "-A"); sh("python3", ".github/scripts/record_indexes.py")
    run("d5 CL-014 both predecessor of a succession and declared retired"); show()
