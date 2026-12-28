# lean-vacuity-guard

Auditor for vacuous patterns in LLM-produced Lean formalizations.

Copyright 2026 lean-vacuity-guard contributors.

Licensed under the Apache License, Version 2.0. See [LICENSE](LICENSE).

## Install

None. Run from this tree. Python 3.9 or newer, standard library only. No network calls, no extra packages, and no clock values in the report.

```
python3 -m lean_vacuity_guard audit PATH
python3 -m lean_vacuity_guard comparator --out DIR --name NAME
```

The console script equivalent, after an optional install of this tree, is the same arguments with `lean-vacuity-guard` in place of `python3 -m lean_vacuity_guard`. The entry point is `lean_vacuity_guard.cli:main` (`pyproject.toml`). You do not need that install to run or test the tool.

Exit code 0 means no findings, 1 means findings, 2 means a usage error. `audit` writes a stable JSON report to stdout.

`audit --olean-export PATH` invokes `lean --run lean/ExportDecls.lean` (the `lean` executable on `PATH`) and reads its stdout as an export graph. Tests substitute a fake `lean`. They do not need a Lean install.

## What it flags

| Class | Flags | Clean control stays silent |
| --- | --- | --- |
| contradictory-hypothesis | A theorem or lemma whose hypotheses a rational inequality checker proves unsatisfiable, including `A <= err` with `err < A`, or a boolean pair `h : P` and `h' : Not P` | Consistent bounds, and a hypothesis that is not negated |
| uninhabited-carrier | A parametric structure or class used as a theorem carrier, with no `Inhabited` instance, `Nonempty` witness, or example `def` in the file set | An explicit witness in the file set |
| lookup-wrapper | The whole proof is `by decide`, `by native_decide`, or an exhaustive match on a finite type with no inductive step, while the statement is quantified as a general theorem | A genuine `induction` or a `calc` proof |
| declaration-drift | A duplicate declaration name with two type hashes in the export graph, or a theorem whose carrier structure sits in another connected component of the import graph | One hash per name, and a carrier in the same component |
| axiom-footprint | An addition, against a baseline JSON file, of `Classical.choice`, `propext`, `Quot.sound`, `native_decide`, `sorry`, or `axiom` | Counts that do not exceed the baseline |

Export lines are `name|kind|typeHash|file`, one declaration per line. `#` comments and blank lines are ignored. `lean/ExportDecls.lean` prints that format when Lean is available.

`comparator --out DIR --name NAME` writes a Lake harness: `lakefile.toml`, `lean-toolchain` (`leanprover/lean4:v4.36.0`), `challenge/Challenge.lean` (sorry holes only), `solution/Solution.lean` (the same names, each proof a `PLACEHOLDER`), and `comparator.json` with `challenge_module`, `solution_module`, `theorem_names`, `permitted_axioms`, and each declaration name and type. The generator is deterministic. `lake build` is the check when Lean 4.36 is installed. Tests do not run Lake.

## Test

From this directory:

```
python3 -m unittest discover -s tests -v
```

Fixtures live under `fixtures/`. Each class has a bad file and a clean control.

```
python3 -m lean_vacuity_guard audit fixtures
```

That command exits 1 and prints one finding id per class.
