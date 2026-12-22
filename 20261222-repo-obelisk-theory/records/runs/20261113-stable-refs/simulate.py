#!/usr/bin/env python3
"""tracker #214: simulate ordinary approved work on this checkout, then run every check, with no hand step but
`make pins`. Run from the repository root on a clean tree; undo it with revert.py. Writes its evidence to
records/runs/20261113-stable-refs/<FOLDER>/ (one log per command, and exit codes in EXITS.tsv):

    python3 records/runs/20261113-stable-refs/simulate.py SCRATCH_DIR_FOR_CHECK_ALL [FOLDER]
    python3 records/runs/20261113-stable-refs/revert.py [FOLDER]

FOLDER defaults to simulation (run 2's); an existing folder is refused, so a later run never overwrites an earlier
run's logs (run 3, after the review's fixes, is simulation-run3).

The work simulated (all dummy, all reverted afterwards). Keys and numbers are the next free ones, as ordinary work
would take them (run 1 used W-999, C-999 and C-998; W-999 is the key the register tests forge as one that does not
exist, so that run's citation tests failed on the simulation itself; see RESULTS.md):
  1. three lines inserted near the top of theory/CURRENT-POSITION.md: a blank line and two sentences tagged with a
     dummy ruling [W-n], after the first paragraph of section 1;
  2. a dummy row W-n appended to theory/APPROVALS.jsonl, in the form of the rows before it;
  3. a dummy record theory/conjectures/C-m-dummy-for-tracker-214.md, staged (git add);
  4. a dummy run folder records/runs/20261113-sim-214-dummy/ with a RESULTS.md, staged;
  5. one line added near the top of theory/THEORY.md (an extra, beyond the brief: no refresh block is written);
  6. an untracked draft theory/conjectures/C-(m+1)-draft.md with no header and a broken link, left untracked.
The names are written to simulation/created.json, which revert.py reads.
Then: the checks before `make pins` (to show what fails and that it names the command), `make pins`, `make check`,
`check_all.py`, and `make pins` a second time to show it changes nothing.
"""
from __future__ import annotations

import hashlib
import json
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent / (sys.argv[2] if len(sys.argv) > 2 else "simulation")
CP = ROOT / "theory/CURRENT-POSITION.md"
THEORY = ROOT / "theory/THEORY.md"
APPROVALS = ROOT / "theory/APPROVALS.jsonl"
RUN = ROOT / "records/runs/20261113-sim-214-dummy"
DERIVED = ["theory/CLAIMS.jsonl", "theory/CLAIMS-refused.jsonl", "theory/conjectures/README.md", "records/runs/INDEX.md"]
exits: list[tuple[str, int]] = []


def run(name: str, command: list[str]) -> int:
    result = subprocess.run(command, cwd=ROOT, capture_output=True, text=True)
    (OUT / f"{name}.log").write_text(f"$ {' '.join(command)}\n{result.stdout}{result.stderr}\nexit {result.returncode}\n",
                                     encoding="utf-8")
    exits.append((name, result.returncode))
    print(f"{name}: exit {result.returncode}", flush=True)
    return result.returncode


def insert_after(path: Path, start: str, new_lines: list[str]) -> None:
    lines = path.read_text(encoding="utf-8").split("\n")
    found = [i for i, line in enumerate(lines) if line.startswith(start)]
    assert len(found) == 1, (path, start, found)
    lines[found[0] + 1:found[0] + 1] = new_lines
    path.write_text("\n".join(lines), encoding="utf-8")


def next_numbers() -> tuple[str, int]:
    """The next free approval key and conjecture number, as ordinary work would take them."""
    keys = [int(m.group(1)) for m in re.finditer(r'"key": "W-(\d+)"', APPROVALS.read_text(encoding="utf-8"))]
    numbers = [int(m.group(1)) for m in re.finditer(r"C-(\d{3,})", "\n".join(
        p.name for p in (ROOT / "theory/conjectures").glob("C-*.md")))]
    readme = (ROOT / "theory/conjectures/README.md").read_text(encoding="utf-8")
    numbers += [int(n) for n in re.findall(r"^\| C-(\d{3,}) \|", readme, re.M)]
    return f"W-{max(keys) + 1}", max(numbers) + 1


def digests() -> dict[str, str]:
    return {rel: hashlib.sha256((ROOT / rel).read_bytes()).hexdigest() for rel in DERIVED}


def main() -> int:
    status = subprocess.run(["git", "status", "--porcelain"], cwd=ROOT, capture_output=True, text=True).stdout
    if status.strip():
        print("refusing: the tree is not clean\n" + status, file=sys.stderr)
        return 2
    OUT.mkdir(exist_ok=False)  # never overwrite an earlier run's evidence
    head = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True).stdout.strip()
    (OUT / "00-start.txt").write_text(f"HEAD {head}\nclean tree\n", encoding="utf-8")
    key, number = next_numbers()
    record = ROOT / f"theory/conjectures/C-{number:03d}-dummy-for-tracker-214.md"
    draft = ROOT / f"theory/conjectures/C-{number + 1:03d}-draft.md"
    (OUT / "created.json").write_text(json.dumps({
        "key": key, "record": record.relative_to(ROOT).as_posix(), "draft": draft.relative_to(ROOT).as_posix(),
        "run": RUN.relative_to(ROOT).as_posix()}, indent=2) + "\n", encoding="utf-8")

    # 1. Three lines near the top of the approved text.
    insert_after(CP, "Obelisk is a formal geometric representation.", [
        "",
        f"A dummy sentence for the tracker #214 simulation, which the claims list must register. [{key}]",
        f"A second dummy sentence for the same simulation, under the same dummy ruling. [{key}]",
    ])
    # 2. A dummy APPROVALS row in the established form.
    rows = [json.loads(line) for line in APPROVALS.read_text(encoding="utf-8").splitlines() if line.strip()]
    last = rows[-1]
    dummy = {
        "key": key, "date": "2026-11-13", "order": last["order"] + 10, "kind": "process",
        "topic": "Dummy row for the tracker #214 simulation; reverted after the run",
        "verbatim": "Yes, put the two dummy sentences in.",
        "input": "none: agent-written dummy for a check simulation (tracker #214); never his words",
        "binding": "Agent-written dummy (tracker #214). Binds nothing; removed by revert.py.",
        "scope": "Agent-written dummy (tracker #214).",
        "source": {"platform": "simulation", "session": "none", "date": "2026-11-13",
                   "record": "records/runs/20261113-stable-refs/RESULTS.md", "recorded": "agent-written dummy",
                   "tracker": "#214"},
    }
    with APPROVALS.open("a", encoding="utf-8") as stream:
        stream.write(json.dumps(dummy, ensure_ascii=False) + "\n")
    # 3. A dummy conjecture record, staged.
    record.write_text(f"""# C-{number:03d} A dummy conjecture for the tracker #214 simulation

```text
id: C-{number:03d}
status: open
aliases: []
claim-map: []
lean: []
assumptions: []
```

Agent-written dummy (tracker #214); removed by revert.py.

## Statement

A dummy statement that the claims list must register as an unapproved claim.
""", encoding="utf-8")
    # 4. A dummy run folder, staged.
    RUN.mkdir()
    (RUN / "RESULTS.md").write_text("# Dummy run (tracker #214)\n\nAgent-written dummy; removed by revert.py.\n",
                                    encoding="utf-8")
    # 5. An extra beyond the brief: one line near the top of THEORY.md, with no refresh block.
    insert_after(THEORY, "This is an editorial explanation", ["", "A dummy line for the tracker #214 simulation."])
    # 6. An untracked draft: no header, a broken link. Never staged.
    draft.write_text(f"# C-{number + 1:03d} draft\n\nNot ready. See [nowhere](nowhere.md).\n", encoding="utf-8")
    subprocess.run(["git", "add", str(record.relative_to(ROOT)), str(RUN.relative_to(ROOT))], cwd=ROOT, check=True)
    (OUT / "01-simulated.txt").write_text(subprocess.run(["git", "status", "--short"], cwd=ROOT, capture_output=True,
                                                         text=True).stdout, encoding="utf-8")

    # Before `make pins`: what fails, and that it names the command.
    run("02-register-check-before-pins", [sys.executable, ".github/scripts/claims_register.py", "check"])
    run("03-index-check-before-pins", [sys.executable, ".github/scripts/records_index.py", "--check"])
    run("04-record-indexes-before-pins", [sys.executable, ".github/scripts/record_indexes.py", "--check"])
    # The one command, then every check.
    run("05-make-pins", ["make", "pins"])
    first = digests()
    run("06-make-check", ["make", "check"])
    # check_all's evidence folder (logs and a viewer build) goes outside the repository; its summary is copied here.
    evidence = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(tempfile.mkdtemp(prefix="sim-214-")) / "check_all"
    run("07-check-all", [sys.executable, ".github/scripts/check_all.py", "--output", str(evidence)])
    if (evidence / "summary.json").is_file():
        shutil.copyfile(evidence / "summary.json", OUT / "07-check-all-summary.json")
        # Every command log of check_all (small text), not its viewer build output.
        (OUT / "check_all").mkdir(exist_ok=True)
        for log in sorted(evidence.glob("*.log")) + [evidence / "events.jsonl", evidence / "config.json"]:
            if log.is_file():
                shutil.copyfile(log, OUT / "check_all" / log.name)
    run("08-statement-check", [sys.executable, ".github/scripts/claims_register.py", "check", "--statements"])
    run("09-make-pins-again", ["make", "pins"])
    second = digests()
    same = first == second
    (OUT / "10-idempotence.txt").write_text(
        "\n".join(f"{rel} {first[rel]} {second[rel]}" for rel in DERIVED)
        + f"\nsecond make pins changed nothing: {same}\n", encoding="utf-8")
    exits.append(("10-idempotence (0 = unchanged)", 0 if same else 1))
    (OUT / "EXITS.tsv").write_text("step\texit\n" + "".join(f"{n}\t{c}\n" for n, c in exits), encoding="utf-8")
    print(f"second make pins changed nothing: {same}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
