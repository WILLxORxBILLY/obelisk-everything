# Brief: label which picture each part of the software belongs to (tracker #231)

Agent-written 2026-11-14 by ratchet from the head session's brief (head session `b7231f99`). Tracker #231.

**Authority.** Will's typed direction of 2026-11-14 to the head session, tracker #231: "we need the whole repo to be on the same page and not regressive and entropic". Bookkeeping: it adopts nothing, retires nothing, deletes nothing. No question to Will.

**Question.** `package/src/obelisk/` and its READMEs open, module by module, on the October picture as if it were current. Label every module, world and the viewer as `current`, `history` or `not-settled`, from what the approved text and rulings say. Change no behaviour.

**Scope.** Edit only under `package/` (docstrings, READMEs, one new JSON list `package/ERAS.json`, one new test `package/tests/test_eras.py`) and this run folder. No renames, no code path, no output, no CLI text changed. No push.

**State used (the only source for what is current).** `theory/CURRENT-POSITION.md` and `theory/APPROVALS.jsonl` at `main` `5b0c7141`; `theory/changes/TC-044`, `TC-045`, `TC-036`, `TC-032`; W-090, W-091, W-092, W-100, W-105.

**Deliverables.** `AUDIT.md` (table), `package/ERAS.json`, labels, `package/tests/test_eras.py` with the planted failures in `plants.txt`, `RESULTS.md`.

**Done when.** `make pins`, `make check` and `python3 .github/scripts/check_all.py` exit 0 and the package's tests and outputs are unchanged apart from the new test.
