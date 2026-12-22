# Resume note, tracker #214 (pin removal)

*Note 2026-11-13, after the restart (ratchet): every item under "Left" is done; the account is [`../20261113-stable-refs/RESULTS.md`](../20261113-stable-refs/RESULTS.md), which supersedes this note, and the merge procedure below is now the script `../20261113-stable-refs/resolve_merge.py`.*

*Agent-written by ratchet for the head session `b7231f99`, 2026-11-13, before a machine restart.* The work itself, its
migration script and its evidence are in [`../20261113-stable-refs/`](../20261113-stable-refs/); this folder holds only
this note. Worktree `.claude/worktrees/agent-afb4abc02c05ad82c`, branch `worktree-agent-afb4abc02c05ad82c`, base
`094265ff`.

## Done (committed in the WIP commit)

- **Line references gone.** `theory/claims-bindings.json` quotes the words it binds (claim-map anchors
  `{path, section, text}`, successions `to_text`, THEORY.md `text`); `claims_register.py` refuses a binding that names a
  line and fails, naming the binding, when the quoted words are gone. Recorded carrier lines are carried through the
  unchanged lines (`LineMap`), so amended lines still bind and the stranded-row stop still holds after text is added
  above. The data were converted by `../20261113-stable-refs/migrate.py` (idempotent; run on a fresh copy of `094265ff`
  it reproduces this branch's data byte for byte, and the register stays its own rebuild).
- **Hand-kept pins gone.** `check_all.py` `REGISTER_SNAPSHOT`; `test_claims_register.py` `KNOWN_*`; research contract
  `checkedDocuments` (count, sha256, `atCommit`); THEORY.md section digests, whole-file and formula hashes (refresh
  blocks no longer read); `linkBases` sha256 pins. Replaced by invariants (register is its own rebuild; refused lines
  a counted known state; frozen headings, four required sentences, math renders; links resolve).
- **One command.** `make pins` runs `record_indexes.py` (missing README index rows), `claims_register.py build` and
  `records_index.py`. Failing checks name it.
- **Tracked files only.** `check_docs.py`, the research checker's link targets, `claims_register.py` record folders,
  `records_index.py`, `check_proofs.py` Lean files, `verify_repository.py`.
- **Checks run on this tree before the commit** (logs in `../20261113-stable-refs/evidence/`): `make check` exit 0
  (with `.arkenos/`, `package/.venv`, node_modules cloned from the main checkout); `check_all.py` overall exit 0, every
  lane PASS, register/statements a KNOWN state (19 refused entries). Baseline at `094265ff`: `check_all.py` exit 0;
  `make check` exit 2 until `.arkenos/` was cloned (34 verify errors, all links into the gitignored `.arkenos/`), then 0.

## Left

1. Apply the pending edit to `migrate.py` that also drops the current bibliography's hand-kept pins
   (`currentEdition.referencesSha256`, `bibliographyCount`, `bibliographyUrlsSha256`, `citedCount`, no longer read by
   the checker) and corrects the `requiredTheoryPhrases` note (it says `tests/`, the tests are in `.github/scripts/`).
   The edit script is not in the repository; redo by hand in `migrate_contract`, then run `migrate.py`, and add an
   assertion to `test_research.mjs` ("the contracts keep no hand-kept count") that those four keys are absent.
2. Run the simulation: `python3 records/runs/20261113-stable-refs/simulate.py <scratch dir for check_all output>` on a
   clean tree, then `python3 records/runs/20261113-stable-refs/revert.py`. It inserts three lines near the top of
   CURRENT-POSITION.md, appends a dummy W-999 row, adds and stages a dummy C-999 and a dummy run folder, adds a THEORY.md
   line, leaves an untracked draft C-998, runs the checks before and after `make pins`, `make check`, `check_all.py`,
   and `make pins` again for idempotence. Exit codes go to `simulation/EXITS.tsv`. Not yet run.
3. Write `records/runs/20261113-stable-refs/RESULTS.md` (changes, the removed/loosened list in
   `evidence/removed-or-loosened.txt`, test output, simulation exit codes, merge procedure below, what remains).
4. `make pins`, commit, and report with `STATUS #214`.

## Merge procedure for the head (another agent is applying TC-043 to the data files)

Merge this branch; on conflict take the head branch's version of `theory/CLAIMS.jsonl`, `theory/claims-bindings.json`,
`research_contract.current-edition.json` and `records/runs/INDEX.md`, and this branch's
`.github/scripts/test_claims_register.py` (re-add any new non-pin assertion TC-043 wrote, finding lines by their words).
Then run, from the repository root:

```sh
python3 records/runs/20261113-stable-refs/migrate.py   # converts any line refs; removes the pins from the data
make pins                                              # record index rows, theory/CLAIMS.jsonl, records/runs/INDEX.md
make check
python3 .github/scripts/check_all.py
```

## Remaining issues of the same kind, not fixed

- `make check` fails in a clean clone: `verify_repository.py` and `operating_state.py` resolve links into the
  gitignored `.arkenos/`.
- `theory/proofs/claim-map.json` `inventory` (declaration counts per Lean file) and `check_proofs.py`'s
  `AXIOM_REPORT_MODULES` / `OUT_OF_ROOT_MODULES` are hand-kept and change with every Lean module edit.
- `tests/test_area_coverage.py` lists top-level folders on disk, so an untracked top-level folder fails it.
- The proofs-structure guards command runs about 160 s of `test_check_proofs.py` against check_all's 180 s per-command
  timeout (pre-existing; this change adds about 3 s).
