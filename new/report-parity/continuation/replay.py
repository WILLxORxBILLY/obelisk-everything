#!/usr/bin/env python3
"""Recheck the archived theorem and a separate counterexample in a fresh directory."""

import argparse
import difflib
import hashlib
import os
from pathlib import Path
import re
import shlex
import subprocess
import tempfile

SOURCE = "97a7186740fd5c3fb0c5d483a4a80698a154cc56:framework-20261223/checks/NeverStops.lean"
ORIGINAL = "f031f2839de49983586d7c9d297dd4be986623444b6d1015345ad9902d1f36fe"
ADAPTED = "31a83120d724686d28ed133a0816913b4b72bfecc879439e6dc644aabab1d7ee"
MATHLIB = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
LEAN = "611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9"
EDITS = [
    ("Finset.filter_card_add_filter_neg_card_eq_card", "Finset.card_filter_add_card_filter_not"),
    ("Finset.card_insert_of_not_mem", "Finset.card_insert_of_notMem"),
    ("Finset.eq_empty_iff_forall_not_mem", "Finset.eq_empty_iff_forall_notMem"),
    ("Finset.not_mem_empty", "Finset.notMem_empty"),
    ("obtain ⟨m, n, a, ne⟩ := stk",
     "obtain ⟨m, n, a, ne⟩ := stk; have ne := Finset.nonempty_iff_ne_empty.mp ne"),
    ("have := makeable_rv h; simpa only [rv, rv_rv] using this",
     "have := makeable_rv h; have ff : flip (flip f) = f := rfl; simpa only [rv, rv_rv, ff] using this"),
]


def require(ok, msg):
    if not ok:
        raise SystemExit(msg)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--repo", type=Path, default=Path.cwd(), help="Git checkout with the archived object")
    p.add_argument("--mathlib", type=Path, required=True, help="Built Mathlib v4.36.0 checkout")
    p.add_argument("--output", type=Path, help="Fresh or empty output directory (default: temporary)")
    args = p.parse_args()
    lib = args.mathlib.resolve()
    out = args.output.resolve() if args.output else Path(tempfile.mkdtemp(prefix="quantifiers-"))
    out.mkdir(parents=True, exist_ok=True)
    require(not any(out.iterdir()), "Choose an empty output directory.")
    print("Replay directory", out, flush=True)
    with (out / "replay.log").open("w", encoding="utf-8") as log:
        def note(msg):
            print(msg, file=log, flush=True)
            print(msg, flush=True)

        def run(cwd, argv, env=None, capture=None):
            note(f"{cwd} $ " + shlex.join(map(str, argv)))
            r = subprocess.run(argv, cwd=cwd, env=env, stdout=subprocess.PIPE,
                               stderr=subprocess.PIPE)
            if capture:
                (out / capture).write_bytes(r.stdout)
                note(f"{capture} sha256 {digest(r.stdout)}")
            else:
                print(r.stdout.decode("utf-8").rstrip(), file=log, flush=True)
            if r.stderr:
                note(r.stderr.decode("utf-8", errors="replace").rstrip())
            note(f"exit {r.returncode}")
            require(r.returncode == 0, f"See {out / (capture or 'replay.log')}")
            return r.stdout.decode("utf-8")

        src = run(args.repo.resolve(), ["git", "show", SOURCE], capture="NeverStops.original.txt")
        require(digest(src.encode()) == ORIGINAL, "Unexpected archived source.")
        body = src
        for old, new in EDITS:
            body = body.replace(old, new)
        require(digest(body.encode()) == ADAPTED, "Unexpected patched source.")
        (out / "NeverStops.lean").write_bytes(body.encode())
        patch = difflib.unified_diff(src.splitlines(True), body.splitlines(True),
                                     "NeverStops.original.txt", "NeverStops.lean")
        (out / "NeverStops.diff").write_bytes("".join(patch).encode())
        new = Path(__file__).with_name("Counterexample.lean").read_bytes()
        (out / "Counterexample.lean").write_bytes(new)
        counts = Path(__file__).with_name("Count.lean").read_bytes()
        (out / "Count.lean").write_bytes(counts)
        note(f"Count.lean sha256 {digest(counts)}")
        note(f"NeverStops.lean sha256 {ADAPTED}")
        note(f"Counterexample.lean sha256 {digest(new)}")
        gitrev = run(lib, ["git", "rev-parse", "HEAD"]).strip()
        require(gitrev == MATHLIB, f"Expected Mathlib commit {MATHLIB}.")
        prefix = run(lib, ["lake", "env", "lean", "--print-prefix"]).strip()
        binary = Path(prefix) / "bin" / ("lean.exe" if os.name == "nt" else "lean")
        version = run(lib, [binary, "--version"])
        require("4.36.0" in version and LEAN in version, "Expected the official Lean 4.36.0 release.")
        paths = run(lib, ["lake", "env", "printenv", "LEAN_PATH"]).strip().split(os.pathsep)
        env = dict(os.environ)
        env["LEAN_PATH"] = os.pathsep.join([str(out)] + [str((lib / x).resolve()) for x in paths if x])
        note("LEAN_PATH=" + env["LEAN_PATH"])
        for module, count in [("NeverStops", 6), ("Counterexample", 1), ("Count", 2)]:
            text = run(out, [binary, "-j2", "-o", module + ".olean", module + ".lean"],
                       env=env, capture=module + ".log")
            reports = re.findall(r"^'[^']+' depends on axioms: \[(.*?)\]$", text, re.M)
            require(len(reports) == count, f"Missing axiom reports in {module}.log.")
            for ax in reports:
                require(set(ax.split(", ")) <= {"propext", "Classical.choice", "Quot.sound"},
                        f"Unexpected axioms in {module}.log: {ax}")
            for line in text.splitlines():
                if "depends on axioms" in line:
                    note(line)
        note("PASS")


if __name__ == "__main__":
    main()
