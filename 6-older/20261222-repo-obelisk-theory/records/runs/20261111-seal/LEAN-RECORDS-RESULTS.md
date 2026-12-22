# Lean records made honest and passing (tracker #132)

tracker #132 (MUST-DO items 17-18; MISSED a15). Agent-written, 2026-11-11, by ratchet for the Claude Code
session `62d1a55c`. No theorem, definition, proof or import line was changed. Nothing committed; no tracker
writes. `lake exe cache get` was not run, and nothing was downloaded.

## What changed

- **`.github/scripts/check_proofs.py`**
  - `OUT_OF_ROOT_MODULES`: an explicit list of the 25 modules kept outside the build root. For each one
    the checker requires that it exists, that `Obelisk.lean` does **not** import it, that it is a
    registered added file in `claim-map.json`, that it has a covered axiom report, and that
    `reproduce.sh` has both `lake build Obelisk.<M>` and `lake env lean check/<M>Axioms.lean`. Every other
    module under `Obelisk/` must still be imported by the root (unchanged guarantee).
  - `AXIOM_REPORT_MODULES` grows by 26: `ConeDynamics` (a root module) and the 25 out-of-root modules.
  - `FULL_THEOREM_COVERAGE` (the 25 plus `ConeDynamics`): the report must print every theorem and lemma
    written in the module, not only the ones the claim map lists. Without this the out-of-root reports
    would only be checked for stray names, because no claim names their declarations. For these modules
    only, a printed name is also accepted when Lean generated it: an auxiliary extending one of the
    module's declarations (fields, constructors, recursors, `_proof_N`), a reserved `eq_N` / `eq_def` /
    `congr_simp` lemma of a declaration in any project module (Lean adds these to the first module that
    uses them), or a `deriving` instance of a type of the module. Root-module report checks are unchanged.
  - `DECL_RE` now also sees declarations with an attribute on the same line (`@[simp] theorem ...`).
    Before, those were invisible to the inventory and to coverage. Only `ConeDynamics`, `FixedCells`,
    `MoveKinds`, `OutsideComplexity` and `SlideLaw` have such lines, and none of them had an inventory
    entry, so no existing root inventory changed.
- **`theory/proofs/claim-map.json`**: 52 files (26 modules, 26 reports) added to `lean_files`,
  `inventory` and `added_files`. The inventory entries come from the checker's own `declaration_counts`,
  generated after the coordinator said the comment notes in PersuasionCoupling, OutsideComplexity and
  SignalNoise were finished. Each `ruling` field says that no Will ruling adopts the module (for
  `ConeDynamics`: W-050 keeps the law a hypothesis; it is in the root since `ce12dcf`). The new
  entries were inserted as text, so the rest of the file is untouched.
- **`theory/proofs/reproduce.sh`**: `lake exe cache get` runs only when `OBELISK_FETCH_CACHE=1`. By default
  the script prints that the step was skipped and why. A `lake build Obelisk.<M>` step plus
  `lake env lean check/<M>Axioms.lean` was added for each of the 25 out-of-root modules. Now every one of
  the 48 `check/*Axioms.lean` files is run by the script.
- **Four axiom reports completed** (`check/{CandidateLawFacts,LevelMotionFacts,StaleFactspace,Expressionspace}Axioms.lean`).
  An environment scan (a `#eval` over `env.header.moduleData[idx].constNames`, scripts kept out of the
  repo) showed that the existing lines already named every theorem and lemma written in the source. What
  they did not name was the rest of each module's environment: definitions, structure fields
  (Prop-valued ones such as `LawAdmissible.lam_mem`, `LevelBelow.dep`, `WallCells.inside_wall`),
  constructors, recursors and generated lemmas. A dated block appended to each report now prints them
  all: 240, 61, 42 and 24 lines. That gives 329, 137, 74 and 89 prints, one for each constant the scan
  found. Three private match auxiliaries of `CandidateLawFacts.drive` cannot be named, and the report
  comment says so. `InteriorDynamics` already prints `region_reading_fails'`.
- **Comments and documentation only.** These notes are dated and agent-written, and state facts only.
  - `theory/proofs/lean/Obelisk.lean`: a comment says "imports every module" is no longer true and names
    the policy and the list. The import list is unchanged.
  - `theory/formalization/LEAN.md`: a note before §2.
  - `theory/proofs/CLAIM-MAP.md`: a note after the TC-030 paragraph.
  - `theory/proofs/REPRODUCTION.md`: step 3 now says the download is opt-in, and step 8 covers the
    out-of-root modules.
- **`.github/scripts/test_check_proofs.py`**: a new `OutOfRootTests` class (8 tests). It covers: the
  list matches the root; the root importing an out-of-root module fails; a missing build or report step
  fails; a missing module fails; a missing inventory entry fails; a deleted theorem print line fails;
  stray names still fail (a foreign theorem and an `eq_1` of nothing); the cache download is opt-in.
  Existing tests are unchanged and pass.

Not edited: `ConeDynamics.lean`, PersuasionCoupling, OutsideComplexity, SignalNoise, and any other
`Obelisk/*.lean` module. The module diffs in the working tree belong to other agents. The fold-in
RESULTS.md was left to the lead.

## Commands run (2026-11-11; `export PATH="$HOME/.elan/bin:$PATH"`; logs in `lean-records-logs/`)

| Command | Result |
|---|---|
| `python3 .github/scripts/check_proofs.py` (before) | exit 1, 105 errors (`check_proofs-before.txt`) |
| `lake build` in `theory/proofs/lean` (before edits) | exit 0, 8952 jobs (`lake-build-root-before.log`) |
| `lake build Obelisk.<M>` for the four modules | exit 0 each |
| `lake env lean` on four environment-scan scripts (scratchpad) | exit 0 |
| `lake env lean check/<M>Axioms.lean` for the four completed reports | exit 0, one output per print line (329/137/74/89), only `propext`, `Classical.choice`, `Quot.sound`, no `sorryAx` (`axioms-<M>.log`) |
| `sh theory/proofs/reproduce.sh` (default, `OBELISK_FETCH_CACHE` unset), 09:30:54Z to 09:40:01Z | exit 0. Cache step skipped. Root `lake build` and all 45 per-module `lake build Obelisk.<M>` steps succeeded, including the 25 out-of-root modules. All 48 axiom reports ran with no error and no `sorryAx`; the only axioms named are `propext`, `Classical.choice`, `Quot.sound` (`reproduce-default.log`) |
| `python3 .github/scripts/check_proofs.py` (after) | **exit 0** (`check_proofs-after.log`) |
| `cd .github/scripts && python3 -m unittest test_check_proofs` | exit 0, 42 tests OK (`test_check_proofs.log`) |
| `make check` | **exit 0** (`make-check.log`) |
| `node .github/scripts/check_research.mjs` | exit 0 (`check_research.log`) |

After the run, the only change to `reproduce.sh` was the wording of the "skipped" echo. `sh -n` and
`check_proofs.py` were re-run after it (exit 0). The script was not re-run end to end.

## Not verified / caveats

- `reproduce.sh` with `OBELISK_FETCH_CACHE=1` was not run, by instruction.
- `make check` does not run `test_check_proofs.py`; I ran it separately.
- The inventory counts declaration-keyword lines in the raw text, comments included. The lead plans
  comment-only notes in `ConeDynamics.lean`. If any note line starts with `theorem`, `def` or another
  declaration keyword, `check_proofs.py` will report an inventory mismatch for it. Re-run the checker
  after those notes. If the count changes, regenerate the entry with
  `check_proofs.declaration_counts`.
- Name resolution in the checker is regex-based (namespaces, sections, `_root_`). It now agrees with
  the environment scan for the 26 modules checked, but it is not Lean.

## Reproduce

```sh
cd /Users/will/Developer/obelisk
python3 .github/scripts/check_proofs.py
(cd .github/scripts && python3 -m unittest test_check_proofs)
make check
node .github/scripts/check_research.mjs
export PATH="$HOME/.elan/bin:$PATH"; sh theory/proofs/reproduce.sh   # no download unless OBELISK_FETCH_CACHE=1
```

## Root-module axiom reports made complete (tracker #132, finding F2 of FINAL-VERIFICATION.md)

Agent-written, 2026-11-11, by ratchet for the Claude Code session `62d1a55c`. No `.lean` module under
`Obelisk/` was changed. Nothing committed; no tracker writes. `lake exe cache get` was not run. Logs are in
`root-coverage-logs/`.

**How the gaps were counted.** The theorems and lemmas of each of the 27 root modules (the imports of
`Obelisk.lean`) were taken from the Lean environment, not from a regex: a `#eval` over
`env.header.moduleData[idx].constNames` listing every theorem constant, with generated ones dropped
(`_simp_N`, `_abel_N`, `eq_N`, `inj`, `injEq`, `sizeOf_spec`, `_sparseCasesOn`, match auxiliaries) and the
rest checked against the declaration names written in the source. The two lists agree for all 27
modules (scripts kept out of the repo, in the session scratchpad). No private theorem or lemma is written
in any root module, so the dated blocks leave nothing unprinted. Structure fields that are proofs (for
example `Obelisk.Placement.outside`) are fields, not written theorems, and are not counted.

**Where each root module's theorems are printed.** The seven original modules (Core, StateLaw, Geometry,
Residual, Model, Coverage, Interior) have every theorem and lemma printed in `check/CellEraUpdateAxioms.lean`
(TC-030, tracker #107; 346 prints). `check/Axioms.lean` and `check/InteriorAxioms.lean` are hash-pinned
preserved files and were not touched. No new report was needed: the original six have no report of
their own, and that is how TC-030 left them. The other 20 root modules each have their own report.

| Module | prints before | prints after | uncovered before | uncovered after |
|---|---|---|---|---|
| CircleSegment | 7 | 29 | 22 | 0 |
| Lipschitz | 6 | 33 | 27 | 0 |
| RelDeparture | 4 | 5 | 1 | 0 |
| Arrangement | 11 | 26 | 15 | 0 |
| Boundary | 8 | 13 | 5 | 0 |
| the other 22 root modules | unchanged | unchanged | 0 | 0 |
| **total** | | | **70** | **0** |

F2 counted 69 by regex (Arrangement 14, Lipschitz 27). The environment gives 70: Arrangement has 15.
Lipschitz has 30 theorems and lemmas, not 29: the checker's regex stopped at the Greek letter in
`aOf_ρstar_sq` and `deriv_G_ρstar` (reading both as `aOf_` and `deriv_G_`) and did not see `ρstar_pos`.

**What changed**

- Five reports, each with one appended block headed `-- 2026-11-11 (agent-written, seal, tracker #132):
  complete coverage`: `check/{CircleSegment,Lipschitz,RelDeparture,Arrangement,Boundary}Axioms.lean`.
- `.github/scripts/check_proofs.py`:
  - `DECL_RE` reads names containing non-ASCII letters (`[^\W\d][\w'.!?]*`). Without this, the three
    Greek-named Lipschitz prints fail as "a name not declared". Only `Lipschitz.lean` changes, checked
    over every project Lean file: it gains the definition `ρstar` and the lemma `ρstar_pos`, and
    `aOf_` / `deriv_G_` become their real names.
  - `FULL_THEOREM_COVERAGE` now also covers every module in `AXIOM_REPORT_MODULES` except Interior, which
    adds 19 root modules: Aperture, Arrangement, Attraction, Boundary, CellAdmissibility, CellRules, Cells,
    CircleSegment, Consequences, DiminishingReturns, FiniteSandwich, Heredity, Lipschitz,
    NeverRaisesInstances, ReachInSweep, RelDeparture, RelDepartureRecovery, Wedges, WeekFacts. ConeDynamics
    was already in it. Interior stays out: its report is pinned and has the 12 allowed gaps, and its
    theorems are all printed in `CellEraUpdateAxioms.lean`.
  - In the full-coverage loop, a declaration the claim map lists is skipped, because the claim-map check
    already reports it. Without this, deleting a listed print gave two errors, and the existing test
    `test_deleted_print_line_fails_with_its_name` failed (first run kept as
    `root-coverage-logs/test_check_proofs-first-run-FAILED.log`).
- **`theory/proofs/claim-map.json`, one line, outside the files the brief named:** the inventory entry of
  `Obelisk/Lipschitz.lean` changes from `{"def": 6, "lemma": 26, "theorem": 3}` to
  `{"def": 7, "lemma": 27, "theorem": 3}`. The module is unchanged; this is the count the fixed regex reads
  (`check_proofs.declaration_counts`). Without it the checker fails with an inventory mismatch.
- `reproduce.sh`: unchanged, because no report was added. It already runs all five reports and
  `CellEraUpdateAxioms.lean`.
- Created and then removed in this run: `check/{StateLaw,Geometry,Model}Axioms.lean`. They were made
  before it was clear that `CellEraUpdateAxioms.lean` already prints those modules in full. All three
  ran with exit 0 and only the three kernel axioms. They are deleted and were never registered.

**Commands (2026-11-11, `export PATH="$HOME/.elan/bin:$PATH"`)**

| Command | Result |
|---|---|
| `lake build` in `theory/proofs/lean`, 10:25:04Z, before edits | exit 0, 8952 jobs (`lake-build-before.log`) |
| `lake env lean <scratchpad>/scan.lean` (environment scan) | exit 0, 1585 theorem constants over 27 modules |
| `lake env lean check/<M>Axioms.lean` for CircleSegment, Lipschitz, RelDeparture, Arrangement, Boundary | exit 0 each. 29/33/5/26/13 outputs, one per print line. Every one is `[propext, Classical.choice, Quot.sound]`; no `sorryAx` (`axioms-<M>.log`) |
| `lake env lean check/CellEraUpdateAxioms.lean` (not edited; run to confirm the seven originals) | exit 0, 346 outputs: 331 the three kernel axioms, 3 `[propext]`, 12 none; no `sorryAx` (`axioms-CellEraUpdate.log`) |
| `lake build`, 10:33:15Z, after edits | exit 0, 8952 jobs (`lake-build-after.log`) |
| `python3 .github/scripts/check_proofs.py` | exit 0 (`check_proofs-after.log`) |
| `cd .github/scripts && python3 -m unittest test_check_proofs` | first run exit 1, 1 failure (above); after the fix, exit 0, 42 tests OK (`test_check_proofs.log`) |
| `make check` | exit 0 (`make-check.log`) |
| Negative check: `check_project` on a scratch copy of `theory/proofs` with the `ρstar_pos` print (Lipschitz) and the `G_tendsto_half` print (Boundary) deleted | 2 errors, one naming each lemma (`negative-test.log`) |

**Not verified / caveats**

- `reproduce.sh` was not re-run end to end. The reports it runs were run one at a time, as above.
- No unit test was added for the Unicode-name regex or for the wider `FULL_THEOREM_COVERAGE`.
  `test_check_proofs.py` was outside the brief. The negative check above was done by hand.
- The checker still does not map `CellEraUpdateAxioms.lean` to the seven original modules. Their full
  coverage is this run's environment check, and nothing enforces it.

## Loose ends closed (tracker #132, 2026-11-11)

Changed: `.github/scripts/check_proofs.py` and `.github/scripts/test_check_proofs.py` only. No Lean
module, theorem, report or `reproduce.sh` was touched. Nothing committed.

- **Tie to `CellEraUpdateAxioms.lean`.** `check_proofs.py` gains `ORIGINAL_MODULES` (Core, StateLaw,
  Geometry, Residual, Model, Coverage, Interior; confirmed from the report: all 346 printed names
  resolve to these seven) and `original_modules_report_errors`, called from `axiom_report_errors`.
  It fails when the report is missing, when it prints a name none of the seven declares, or when any
  theorem or lemma of the seven is not printed (the message names the declaration and its module).
  Interior's own pinned report and its 12 allowed gaps are unchanged; Interior stays out of
  `FULL_THEOREM_COVERAGE`.
- **Tests added: 6** (class `FullCoverageRootTests`; suite 42 -> 48, all OK):
  Greek names read whole (`ρstar_pos`, `aOf_ρstar_sq`, and the real `Lipschitz.lean`); a root
  module's report missing a print (`relDepPlace_height`, Lipschitz) fails with that name; same for
  the Greek-named `aOf_ρstar_sq`; the seven-module set is fixed and Interior's 12 gaps remain;
  deleting one print from `CellEraUpdateAxioms.lean` fails, once per original module (seven
  subtests); a stray name or a deleted report fails.
- **`reproduce.sh` end to end**, `OBELISK_FETCH_CACHE` unset (verified absent from the environment),
  no `lake exe cache get`: exit 0. Log: `lean-records-logs/reproduce-final.txt`. All 48
  `check/*Axioms.lean` reports ran; 238 declarations show no axioms, every other printed set is a
  subset of propext, Classical.choice, Quot.sound; zero `sorryAx`.
- **Checks:** `check_proofs.py` exit 0; `python3 -m unittest test_check_proofs` 48 tests OK;
  `make check` exit 0; `node .github/scripts/check_research.mjs` exit 0. Logs `*-final.log` in
  `lean-records-logs/`.
- Not verified: nothing outstanding for these three items. The caveats above about the Unicode regex
  test and the CellEraUpdate mapping are now closed.
