# Validation: every check, run and reported as found (tracker #147)

Agent-written 2026-11-11 by the Claude Code session `e13cf057`. Run on the working tree of branch `claude/session-e13cf057-20261111` (HEAD `ada0dae` plus this session's uncommitted work). Nothing was downloaded. A passing check adopts nothing.

## Findings first

> **Corrected 2026-11-11 after the independent check (`review.md`, section D).** The first edition said "35 link errors" (it is 10 errors and 25 warnings); said two checks fail while listing three failing rows, and left out `check_all.py`, the gate the repository's own rules name; called this the first end-to-end run on record (the seal ran the script too, on 48 reports); and said every Lean statement in the repository is proved (the evidence covers what the 53 reports print). Each is fixed below.

1. **The Lean reproduces in full.** `theory/proofs/reproduce.sh`, with no cache download, ran end to end: start 19:15:36Z, end 19:31:40Z, exit 0 (`reproduce.log`). The main build compiled; each of the 30 modules outside it compiled; all 53 axiom reports ran. 4,414 declarations were printed: 3,904 depend on `[propext, Classical.choice, Quot.sound]`, 97 on `[propext, Quot.sound]`, 155 on `[propext]`, 11 on `[Quot.sound]`, 1 on `[Classical.choice]`, 246 on no axiom. No `sorryAx`. No error line. The dependency audit of the five newest modules exits 0. The seal ran the script on 48 reports; this is the first run that includes the five modules added today (53 reports). The dependency audit exempts one theorem by name, `Obelisk.LinkedPlaces.slide_closed_on_surface`, which states a fact about the old step map; the exemption and its reason are in the audit file.
2. **What that does and does not establish.** It establishes that every declaration printed by the 53 reports under `theory/proofs/lean` is proved from the three standard axioms or fewer. That the reports cover every theorem of every module is checked by `check_proofs.py`, which reads the files and does not compile them. Lean scratch files kept in run folders, and anything in other sessions, are not covered. It establishes nothing about whether a Lean definition says what the theory says. Most modules label their definitions "ADDED candidate encoding, adopts nothing"; of the 27 modules in the main build, 21 rest wholly or partly on bases since ruled out and 19 wholly (the seal's two counts). A clean axiom report is a property of proofs, not of the theory.
3. **Three checks fail, and the repository's own gate fails with them. All of it predates this session.**
   - `claims_register.py check`: "theory/CLAIMS.jsonl is stale". `check --statements`: FAIL, 62 differences (21 gone, 13 added, 28 refused). The register of claims no longer matches the approved text. Known since the seal (its handoff reports the same 62, as 27 refused lines and 1 refused claim-map row). Rebuilding the register is a change to the claims record; it has not been done.
   - `node .github/scripts/check_research.mjs`: FAIL, 10 link errors (and 25 warnings about links into the machine-local `.arkenos/` folder, which do not fail it). The same result appears on a clean checkout of `ada0dae`. The seal's handoff says this check passed; at the committed seal it does not. All 10 errors are in two proposal copies under `records/runs/20261111-cell-pixel-expression/`.
   - `python3 .github/scripts/check_all.py`, which `AGENTS.md` line 71 calls "the authoritative checker gate": exit 1. Run at 19:20Z by the reader who mapped the adoption path (evidence in the machine-local `.arkenos/runs/20261111T192034168422-local-checks/`; not rerun here). Failing parts, as the independent check read them from that evidence: the register check (stale; its fingerprint differs from the pinned one); the register's statement snapshot; the register's unit tests (63 run, 12 unexpected failures); the documentation link check (26 missing targets in 7 files across three run folders); a render-guard test. Three parts could not run on this machine (the Python package, the worlds, the viewer: a missing library and a Python version). No evidence folder dates from the seal: the gate was not run then.
4. **Everything else passes**: the table below.

## The table

| Check | Command | Result |
|---|---|---|
| Lean, full reproduction | `sh theory/proofs/reproduce.sh` (no `OBELISK_FETCH_CACHE`) | exit 0; 53 axiom reports; 4,414 declarations; no `sorryAx` |
| Lean, dependency audit | `lake env lean check/RuledOutBasesAudit.lean` | exit 0 |
| Proof records | `python3 .github/scripts/check_proofs.py` | PASS (does not compile Lean) |
| Proof-checker tests | `python3 -m unittest test_check_proofs` | 48 tests OK |
| Repository | `make check` | exit 0 (995 canonical files, 0 errors; operating-state structural check passed) |
| Citations | `claims_register.py check --citations` | PASS (existence only) |
| Claims register | `claims_register.py check` | **FAIL: stale** |
| Claims against the text | `claims_register.py check --statements` | **FAIL: 62 differences** |
| Research links | `node .github/scripts/check_research.mjs` | **FAIL: 10 link errors** (25 warnings), pre-existing |
| The gate named by the rules | `python3 .github/scripts/check_all.py` | **exit 1** (register, register tests, documentation links, a render guard; three parts unavailable on this machine); run by the adoption-path reader, not rerun |

## Not run, and why

- `python -m pytest package/tests`: CLAUDE.md's stated check command fails here by the repository's own note (`TESTING.md`); `make check` is the working command and was run.
- No experiment on data, by standing rule.
- The other sessions' scripts and scratch proofs: not ours to run; see `OTHER-SESSIONS.md`.

## What "validated" should mean before anything is called so (agent's note, for `ADOPTION-PATH.md`)

The checks above test four different things, and none of them is "the theory is right": (a) proofs are complete (Lean); (b) records are internally consistent (checkers); (c) citations exist; (d) the claims register matches the approved text (currently failing). A claim's road to authority needs each named separately, plus the one thing no script checks: that the owner said it, in answer to a question whose wording is on file.
