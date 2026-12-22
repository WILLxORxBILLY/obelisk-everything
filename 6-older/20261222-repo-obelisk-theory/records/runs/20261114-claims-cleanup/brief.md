# Brief: tracker #224 part B, history out of the active pages (TC-046)

Lead: the head session `b7231f99`. Owner: alpha-trion (a subagent of the head). Reviewer: to be named by the head (not the owner). Branch: `worktree-agent-a3fb0c1f3c28aa460`, cut from `claude/head-b7231f99-20261113` at `5ad45be9`, with `main` at `e65d2d19` merged in.

Recorded by the owner (agent-written) from the head's brief and two course corrections of 2026-11-14; the brief itself is in the head session's transcript.

**Question.** Make `theory/formalization/RULES.md`, `theory/THEORY.md` and the claims list show the current model at the top and nothing ended as current, restating only what the approved text says.

**Authority.** W-105 (his word to carry the propagation through the companion documents and the claims list without putting wording to him) and his typed direction of 2026-11-14, ledger `dec-20261114-b7231f99-msg-9637` (row 575): "we need the whole repo to be on the same page and not regressive and entropic". Recorded as W-106. Will is asked nothing.

**Limits.** `theory/CURRENT-POSITION.md` byte for byte unchanged; no Lean change; no row id leaves `theory/CLAIMS.jsonl`; nothing deleted (every word taken out of a current page goes verbatim into `theory/history/`). Files edited: RULES.md, THEORY.md, new files under `theory/history/`, `theory/APPROVALS.jsonl` (W-106 only), `theory/changes/TC-046-*.md` and its index row, `theory/claims-bindings.json`, the files `make pins` regenerates, this run folder. No push.

**The guard.** A row approved after the change whose (statement, approval key) is not approved now needs a new approval key, a new change record holding its complete statement. A row that leaves approved is declared under `retirements` as `{"id", "ruling", "tc": "TC-046", "moved_to", "reason"}`; part A (ratchet, tracker #224) adds the builder's reading of it. Until then: write the declarations, build as far as today's builder goes, report.

**Course corrections (head, 2026-11-14).** (1) Tracker #229's drift check must report zero lines for RULES.md and THEORY.md. (2) THEORY.md section 8's archived body moves to history with CL-186, retired under W-091; the section keeps only what the approved text says of the inside now. (3) Stricter guard: complete statements in TC-046 for every newly approved pair; no re-segmenting or re-binding of lines not restated; W-106's verbatim checked against the ledger row by script; every approved row that leaves is a succession predecessor or declared; merge `main` (`e65d2d19`).

**Deliverable.** The edits, the four history files, W-106, TC-046, `inventory.json` and `INVENTORY.md`, `retirements.json`, `RESULTS.md`; commits citing tracker #224.
