#!/usr/bin/env python3
"""tracker #214: the reviewer's planted cases, run on the real checkout after the review's fixes, each reverted.

Agent-written by ratchet for the head session b7231f99, 2026-11-13. Run from the repository root on a clean tree:

    python3 records/runs/20261113-stable-refs/negatives.py [--check-all SCRATCH_DIR] [--out NAME]

Three cases from records/runs/20261113-stable-refs/review.md:
  1. id swap: the ids of CL-001 and CL-002 swapped by hand in theory/CLAIMS.jsonl (finding 1);
  2. retired row edited: CL-006's statement (a retired row) edited by hand in theory/CLAIMS.jsonl (finding 1);
  3. new untagged sentence: the reviewer's two-sentence paragraph added to section 1 of theory/CURRENT-POSITION.md,
     whose second sentence follows the tag with no tag of its own (finding 2).
Added 2026-11-13 for the recheck of those fixes (review.md, "Recheck of 55fe112b..e315ce44"), the recheck's plants:
  4. retired row flipped: CL-101's status (withdrawn by TC-020) changed from retired to approved, nothing else (R2-1);
  5. claim-map ids swapped: the ids of the claim-map rows aperture and arrangement swapped (R2-2 a);
  6. hand-revised statement edited: CL-012's statement (revised by hand under TC-021) edited by hand (R2-2 b);
  7. branch-retired row edited: CL-230's statement (minted and retired on this branch) edited (R2-3);
  8. branch-retired rows swapped: the ids of CL-230 and CL-231 (both retired on this branch) swapped (R2-3);
and, with --flip-all, every row retired at the base flipped alone to approved, `claims_register.py check` and `build`
run on each (R2-1), recorded in flip-all.tsv.
For each case: plain `check` before `make pins`, `make pins`, plain `check` and `check --statements` after it; for case 3,
with --check-all, the whole of check_all.py (its register/statements lane must fail). Then every file the case or
`make pins` touched is restored from git and the tree is checked clean. Logs go to
evidence/review-fixes/<NAME>/<case>/ (NAME defaults to negatives; an existing folder is refused; --root-out DIR puts
<NAME> under DIR instead), exit codes to <NAME>/EXITS.tsv.
"""
from __future__ import annotations

import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = (Path(sys.argv[sys.argv.index("--root-out") + 1]).resolve() if "--root-out" in sys.argv
       else Path(__file__).resolve().parent / "evidence" / "review-fixes") / (
    sys.argv[sys.argv.index("--out") + 1] if "--out" in sys.argv else "negatives")
REGISTER = ROOT / "theory/CLAIMS.jsonl"
CP = ROOT / "theory/CURRENT-POSITION.md"
TOUCHED = ["theory/CLAIMS.jsonl", "theory/CLAIMS-refused.jsonl", "theory/CURRENT-POSITION.md", "records/runs/INDEX.md",
           "theory/conjectures/README.md", "theory/changes/README.md"]
exits: list[tuple[str, str, int]] = []


def run(case: str, name: str, command: list[str]) -> tuple[int, str]:
    result = subprocess.run(command, cwd=ROOT, capture_output=True, text=True)
    text = f"$ {' '.join(command)}\n{result.stdout}{result.stderr}\nexit {result.returncode}\n"
    (OUT / case / f"{name}.log").write_text(text, encoding="utf-8")
    exits.append((case, name, result.returncode))
    print(f"{case}/{name}: exit {result.returncode}", flush=True)
    return result.returncode, result.stdout + result.stderr


def rows() -> list[dict]:
    return [json.loads(line) for line in REGISTER.read_text(encoding="utf-8").splitlines() if line.strip()]


def write_rows(new: list[dict]) -> None:
    REGISTER.write_text("".join(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in new),
                        encoding="utf-8")


def swap_ids() -> None:
    new = rows()
    a = next(r for r in new if r["id"] == "CL-001")
    b = next(r for r in new if r["id"] == "CL-002")
    a["id"], b["id"] = "CL-002", "CL-001"
    write_rows(new)


def edit_retired() -> None:
    new = rows()
    row = next(r for r in new if r["id"] == "CL-006")
    assert row["status"] == "retired", row["status"]
    row["statement"] = row["statement"] + " Planted edit of a retired row."
    write_rows(new)


def flip(rid: str) -> None:
    new = rows()
    row = next(r for r in new if r["id"] == rid)
    assert row["status"] == "retired", (rid, row["status"])
    row["status"] = "approved"
    write_rows(new)


def swap(first: str, second: str) -> None:
    new = rows()
    a = next(r for r in new if r["id"] == first)
    b = next(r for r in new if r["id"] == second)
    a["id"], b["id"] = second, first
    write_rows(new)


def edit_statement(rid: str, status: str) -> None:
    new = rows()
    row = next(r for r in new if r["id"] == rid)
    assert row["status"] == status, (rid, row["status"])
    row["statement"] = row["statement"] + " A hand edit."
    write_rows(new)


def untagged_sentence() -> None:
    lines = CP.read_text(encoding="utf-8").split("\n")
    found = [i for i, line in enumerate(lines) if line.startswith("Obelisk is a formal geometric representation.")]
    assert len(found) == 1, found
    lines[found[0] + 1:found[0] + 1] = ["", "A new approved sentence about the reference. [W-101] A second sentence, "
                                            "written after the tag, with no tag of its own."]
    CP.write_text("\n".join(lines), encoding="utf-8")


def restore(case: str) -> None:
    (OUT / case).mkdir(exist_ok=True)
    subprocess.run(["git", "checkout", "--", *TOUCHED], cwd=ROOT, check=True)
    status = subprocess.run(["git", "status", "--porcelain", "--untracked-files=no"], cwd=ROOT, capture_output=True,
                            text=True).stdout
    (OUT / case / "after-restore.txt").write_text(status or "clean (tracked files)\n", encoding="utf-8")
    assert not status.strip(), status


def main() -> int:
    check_all_dir = Path(sys.argv[sys.argv.index("--check-all") + 1]) if "--check-all" in sys.argv else None
    status = subprocess.run(["git", "status", "--porcelain", "--untracked-files=no"], cwd=ROOT, capture_output=True,
                            text=True).stdout
    if status.strip():
        print("refusing: tracked files are modified\n" + status, file=sys.stderr)
        return 2
    head = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True).stdout.strip()
    OUT.mkdir(parents=True, exist_ok=False)
    (OUT / "HEAD.txt").write_text(head + "\n", encoding="utf-8")
    py = sys.executable
    check = [py, ".github/scripts/claims_register.py", "check"]
    for case, plant in (("1-id-swap", swap_ids), ("2-retired-row-edited", edit_retired),
                        ("3-new-untagged-sentence", untagged_sentence),
                        ("4-retired-row-flipped", lambda: flip("CL-101")),
                        ("5-claim-map-ids-swapped", lambda: swap("aperture", "arrangement")),
                        ("6-hand-revised-statement-edited", lambda: edit_statement("CL-012", "approved")),
                        ("7-branch-retired-row-edited", lambda: edit_statement("CL-230", "retired")),
                        ("8-branch-retired-rows-swapped", lambda: swap("CL-230", "CL-231"))):
        (OUT / case).mkdir()
        plant()
        (OUT / case / "planted.diff").write_text(
            subprocess.run(["git", "diff", "--", *TOUCHED], cwd=ROOT, capture_output=True, text=True).stdout,
            encoding="utf-8")
        run(case, "01-check-before-pins", check)
        run(case, "02-make-pins", ["make", "pins"])
        run(case, "03-check-after-pins", check)
        run(case, "04-statements-after-pins", check + ["--statements"])
        if case.startswith("3") and check_all_dir is not None:
            code, _ = run(case, "05-check-all", [py, ".github/scripts/check_all.py", "--output", str(check_all_dir)])
            if (check_all_dir / "summary.json").is_file():
                shutil.copyfile(check_all_dir / "summary.json", OUT / case / "05-check-all-summary.json")
                for log in ("register-statements.log", "register-check.log"):
                    if (check_all_dir / log).is_file():
                        shutil.copyfile(check_all_dir / log, OUT / case / f"05-check-all-{log}")
        restore(case)
    (OUT / "EXITS.tsv").write_text("case\tstep\texit\n" + "".join(f"{c}\t{n}\t{e}\n" for c, n, e in exits),
                                   encoding="utf-8")
    if "--flip-all" in sys.argv:
        flip_all(py)
    return 0


def flip_all(py: str) -> None:
    """Recheck R2-1: every row retired at the base, flipped alone to approved; plain `check` and `build` on each."""
    base = subprocess.run(["git", "merge-base", "HEAD", "main"], cwd=ROOT, capture_output=True, text=True).stdout.strip()
    at_base = subprocess.run(["git", "show", f"{base}:theory/CLAIMS.jsonl"], cwd=ROOT, capture_output=True,
                             text=True).stdout
    retired = [json.loads(line)["id"] for line in at_base.splitlines()
               if line.strip() and json.loads(line).get("status") == "retired"]
    before = REGISTER.read_bytes()
    out = ["id	check exit	check names the row as staying retired	build exit	build stopped before writing	"
           "register unchanged by build"]
    for rid in retired:
        flip(rid)
        flipped = REGISTER.read_bytes()
        check = subprocess.run([py, ".github/scripts/claims_register.py", "check"], cwd=ROOT, capture_output=True,
                               text=True)
        named = any(line.startswith(f"REGISTER HISTORY: {rid} is retired at the base") and "stays retired" in line
                    for line in check.stderr.splitlines())
        build = subprocess.run([py, ".github/scripts/claims_register.py", "build"], cwd=ROOT, capture_output=True,
                               text=True)
        stopped = "BUILD STOPPED: theory/CLAIMS.jsonl already breaks its history rules" in build.stderr
        out.append(f"{rid}\t{check.returncode}\t{named}\t{build.returncode}\t{stopped}\t{REGISTER.read_bytes() == flipped}")
        REGISTER.write_bytes(before)
    restore("flip-all")
    (OUT / "flip-all.tsv").write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"flip-all: {len(retired)} rows retired at the base {base[:8]}", flush=True)


if __name__ == "__main__":
    raise SystemExit(main())
