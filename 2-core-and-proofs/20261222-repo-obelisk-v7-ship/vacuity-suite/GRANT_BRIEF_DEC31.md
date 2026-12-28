# lean-vacuity-guard

lean-vacuity-guard is an Apache-2.0 auditor for Lean formalizations written by language models. It is Python 3 and uses only the standard library. There is no install step. From the repository root, `python3 -m lean_vacuity_guard audit PATH` prints a stable JSON report. Exit code 0 means no findings, 1 means findings, 2 means a usage error. A reviewer checks the tree without Lean:

```
python3 -m unittest discover -s tests -v
```

That command is the acceptance check. It must exit 0. No package install, no network, and no clock value in the JSON.

## What the tool detects

The tool does not prove the mathematics. It flags five patterns that make a declaration a poor witness of the claim it advertises.

1. contradictory-hypothesis. A theorem or lemma whose hypotheses a rational inequality checker proves unsatisfiable, including `A <= err` with `err < A`, and `h : P` with `h' : Not P` (also `not P`). The checker is Fourier-Motzkin elimination over exact fractions. Nonlinear atoms are skipped, so a hit is a proved contradiction, not a string search.

2. uninhabited-carrier. A parametric structure or class used as the carrier of a theorem, with no `Inhabited` instance, `Nonempty` witness, or example `def` in the file set. A witness in another scanned file silences the flag.

3. lookup-wrapper. The whole proof is `by decide`, `by native_decide`, or an exhaustive match on a finite type with no inductive step, while the statement is quantified as a general theorem. A genuine `induction`, a `calc` proof, a closed `by decide`, and an honest `Bool` case split are not flagged.

4. declaration-drift. A graph built from Lean `import` lines and from one export line per declaration: `name|kind|typeHash|file`. It flags a name with two type hashes, and a theorem whose carrier structure lies in another connected component of the import graph. `lean/ExportDecls.lean` prints that format when Lean is installed. Tests do not run Lean. They feed fixture exports to the Python checker, and a fake `lean` on `PATH` checks that `audit --olean-export` invokes `lean --run lean/ExportDecls.lean`.

5. axiom-footprint. Counts `Classical.choice`, `propext`, `Quot.sound`, `native_decide`, `sorry`, and `axiom`, and flags additions against a baseline JSON file.

`comparator --out DIR --name NAME` already writes a deterministic Lake harness: `lakefile.toml`, `lean-toolchain` pinned to Lean 4.36.0, `challenge/Challenge.lean` (sorry holes only), `solution/Solution.lean` (the same names, each proof a `PLACEHOLDER`), and `comparator.json` listing module names, theorem names, permitted axioms, and each declaration name and type.

## How the five fixtures demonstrate it

Each class has a fixture under `fixtures/` and a unit test that the clean control is silent and the bad file is flagged. `python3 -m lean_vacuity_guard audit fixtures` exits 1 and reports one finding id per class.

- `fixtures/contradictory-hypothesis/bad.lean` states `A <= err` with `err < A`, and `h : P` with `h' : Not P`. The clean file states `A <= err` and `err <= A + 1`, which is satisfiable. Unit tests also feed the solver `A <= 1` with `A >= 4`, and the cycle `A <= B`, `B <= C`, `C < A`. A keyword grep of the fixture cannot pass those cases. `A <= 1` with `A >= 0` stays silent.

- `fixtures/uninhabited-carrier/bad.lean` defines parametric `VacuousCarrier` and a theorem about it, with no witness. The clean file defines `WitnessedCarrier` and an `Inhabited` instance. A further test puts a `def` witness in a second file and checks that the file set, not the single file, silences the detector.

- `fixtures/lookup-wrapper/bad.lean` is a `Nat`-quantified theorem proved entirely by `by decide`. The clean file proves the same shape by `induction` and by `calc`. Separate tests cover `by native_decide`, an exhaustive finite match with no inductive step, a closed `by decide`, and a `Bool` case split.

- `fixtures/declaration-drift/bad.olean-export` lists `Drift.marker` twice, with hashes `hash_a` and `hash_b`. The clean export has one name and one hash. A unit test, not part of the fixture scan, flags a theorem whose carrier structure is in another import component, and checks that adding `import` clears it. That carrier has an `Inhabited` instance, so the flag is the split, not an empty type.

- `fixtures/axiom-footprint/baseline.json` records one `axiom` and zero of the other names. `clean.lean` is that axiom. `bad.lean` adds `sorry`. The detector flags the addition and does not flag the recorded axiom. A separate test checks each tracked name against a zero baseline, and checks that a count below the baseline is not an addition.

## AI for Math Fund

Addressed to the AI for Math Fund. Amount $100,000. Deadline 31 December 2026.

The failure this tool checks is a formalization that looks like a theorem and does not constrain the objects it names. The rational checker and the inhabitation check target that, not a general proof search. The money would add Lean 4.36 continuous integration, a public fixture corpus beyond the five pairs, and a comparator harness a reviewer can run beside model output.

## O'Shaughnessy

Addressed to the O'Shaughnessy call. Amount $100,000. Deadline 1 January 2027.

The tree is already Apache-2.0, with no install and no network calls. A reviewer clones it and runs `python3 -m unittest discover -s tests -v`. The amount would keep the three additions in that open tree: Lean 4.36 continuous integration, a public fixture corpus, and the comparator harness, rather than as a private checklist.

## Sampura Alignment Datasets

Addressed to Sampura Alignment Datasets. Amount $100,000. Deadline 11 January 2027.

The five pairs are a labeled set. Each bad file is one class. Each clean file must stay silent. The unit tests are the labels. The grant would turn that seed into a public fixture corpus, still checked by `python3 -m unittest`, and would add Lean 4.36 continuous integration so exported graphs come from a named compiler. The comparator harness gives challenge and solution files a fixed JSON shape: name and type.

## Convergent FRO

Addressed to Convergent FRO. Amount $42,000. Deadline 12 January 2027.

This smaller figure still maps onto the same three additions, not onto a broader proving project: Lean 4.36 continuous integration for the export script and the fixture tree, publication of the fixture corpus (the five pairs plus the cases the unit tests already synthesize), and the comparator harness as a maintained output of the generator that already writes the three files. The detector and `python3 -m unittest` are already in the tree.

## What a reviewer can run now

```
python3 -m unittest discover -s tests -v
python3 -m lean_vacuity_guard audit fixtures
```

The first exits 0. The second exits 1 and prints one finding id for each of the five classes.

## What the money would add

1. Lean 4.36 continuous integration, so `lean/ExportDecls.lean` and the fixture sources are built on that toolchain in public continuous integration.
2. A public fixture corpus, extending the five pairs under `fixtures/`, still required to pass `python3 -m unittest`.
3. A comparator harness for challenge and solution pairs, built on the deterministic `comparator` subcommand that already writes `lakefile.toml`, `lean-toolchain`, `challenge/Challenge.lean`, `solution/Solution.lean`, and `comparator.json`.
