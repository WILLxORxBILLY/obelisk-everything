# Brief: register statement check (tracker #57)

This is a transcription of the lead's two messages to ratchet. The owner wrote it at the lead's request (review F5); the run-folder convention otherwise has the lead write `brief.md`.

## Round 1 (2026-10-27)

- **Owner:** ratchet (third instance; other ratchets are on #49 and #56).
- **Worktree:** `obelisk-head-handover-a8d468`, shared with other agents.
- **Write scope:**
  - `.github/scripts/claims_register.py` and its test file;
  - `records/runs/20261027-register-check/`.
- **Never:** run `claims_register.py build` against the repository; write `theory/CLAIMS.jsonl`; commit; write the tracker.
- **Problem (#52 item 12):** `check` prints "theory/CLAIMS.jsonl is stale" on every input and exits 1, so it cannot catch an edited claim statement. A rebuild is forbidden for two reasons:
  - it would drop hand-added note fields (#40, #47);
  - it would retire H-001 to H-017, whose records are held outside this repository (#48, Will's decision pending).
- **Task:** add `check --statements` (or a separate subcommand). It should:
  - rebuild into a temporary file in a scratch directory, never the committed path;
  - compare statement text and row existence by claim id;
  - ignore the hand-added fields, listed explicitly;
  - report the H rows as "pointer rows, not compared";
  - print a diff of statements only;
  - exit 0 when no statement differs.

  Plain `check` stays unchanged.
- **Tests:**
  - (a) the current repository passes except for a listed, explained set;
  - (b) a planted statement edit in a temporary copy of the register is caught;
  - (c) a planted removed row is caught;
  - (d) the committed register is byte-identical before and after every run, with the hash printed.
- **Deliverable:** `RESULTS.md` with the ignored field list, the pointer rows, the commands, outputs and hashes. Cite tracker #57. End with a STATUS line.

## Round 2 (2026-10-27, after the review)

Round 1 was committed at `3213efc`. Starscream's review, committed at `8b854d3` (`review.md`), returned pass with changes and 6 findings. The task is to apply them in the same write scope, with the same prohibitions:

- **F1 (required):** the snapshot test pins text, not ids and line numbers. Store a sha256 per compared statement and carrier line, or of the whole statement sets, so that a forged statement under the same id fails.
- **F2:**
  - also compare approval status and the approval quote fields: a row flipped to approved, a forged approval quote, a duplicate id whose first copy differs;
  - detect an id swap, with a test that proves it.
- **F3:** the pointer exemption is the explicit list H-001 to H-017 (from #48), not an id pattern.
- **F4:** a distinct exit code for a crash (for example 4).
- **F5:**
  - the RESULTS header names `3213efc` and the review commit;
  - CL-210 is minted under W-018, not its old approval;
  - add `brief.md`.
- **F6:**
  - `--rebuild-out` refuses any path inside the repository;
  - a moved carrier line is either silent (compare ignoring line numbers) or documented as a loud exit 2 "layout changed". The owner chooses and says which.
- **Snapshot:** update it to HEAD with text hashes. The live count rose because #59 added `cell-admissibility` (`f42b7f8`).
- **Finish:** rerun the tests and `check --statements`; record outputs and hashes. Do not commit. Report the files changed and the STATUS line.
