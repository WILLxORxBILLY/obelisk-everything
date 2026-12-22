# Brief: the baseline check (tracker #229)

Owner: ratchet (agent-written record of the head's brief, 2026-11-14). Reviewer: not the owner; the head names one.

**Authority.** Will's typed direction of 2026-11-14 to the head session, tracker #229: "we need the whole repo to be on
the same page and not regressive and entropic". His standing complaint: new sessions keep reading October pictures as
current. Bookkeeping and check configuration; adopts nothing. Will is not asked anything.

**Question.** Build the check that keeps the repository from sliding back: it fails when a page that is supposed to
state the current model states a picture a ruling has ended, when an entry page points at a superseded page as
current, or when the generated front page is older than the newest approval.

**Scope and boundaries.** New files only, except an appended lane in `.github/scripts/check_all.py`, the `Makefile`
and `TESTING.md` (and one row in `.github/scripts/LOCAL_CHECKS.md`). No page of `theory/`, no entry page, nothing under
`package/` or `theory/proofs/` is edited. Parallel jobs on other branches: #228 (entry pages, the "Superseded pictures"
section of `theory/current.md`), #224 (history out of RULES.md and THEORY.md), #222 (`theory/proofs/lean/ROOTS.json`),
#231 (`package/ERAS.json`), another ratchet job on `claims_register.py`. No push.

**Inputs.** `main` at `5b0c7141`: `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl`, `theory/changes/TC-036`,
`TC-044`, `TC-045`; the corpus `theory/history/CARRIERS-superseded-20261114.md` (123 passages) and
`theory/history/CURRENT-POSITION-superseded.md`.

**Deliverable.** `theory/superseded-pictures.json` (verified rulings), `records/HISTORY-CONVENTION.md`,
`.github/scripts/check_baseline.py` with `.github/scripts/baseline_zones.json`, tests in `make check`, a required lane
`baseline` in `check_all.py` and `make baseline`; recall on the corpus and false alarms on `main`, measured; this run
folder with `RESULTS.md`.

**Run folder.** `records/runs/20261114-baseline-check/`.
