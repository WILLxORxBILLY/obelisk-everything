# Brief: C-008's reading note and two claim-map descriptions (tracker #235)

Agent-written: the head session `b7231f99`'s brief to alpha-trion, 2026-11-14, restated here by alpha-trion. Bookkeeping:
it adopts nothing, retires nothing and rewords no approved words. Will is not asked anything.

**Where.** alpha-trion's own worktree, branch `worktree-agent-a59e57aa9726d6ed7`, fast-forwarded to `main` at `fafc38ad`.
No push, no Lean build, nothing downloaded or installed.

**Read first.** `TESTING.md` (the claims list's two rules; "To correct an approval, add a new row"; "Pushing to main"),
`records/HISTORY-CONVENTION.md`, `theory/proofs/lean/ROOTS.json` (the module `Consequences`: history in part, with what
stands), `theory/changes/TC-046`, `TC-048`.

1. **Record C-008** (`theory/conjectures/C-008-theorems-rulings-already-imply.md`; Will's per-claim word W-012, "3. approve
   revision", session ruling: revise) rests on `Obelisk/Consequences.lean`, which the Lean roots list as history in
   part. E7a rests on no ended picture; E7d is the fourth condition of the approved text's fifth proved result, where
   W-103 sets W-091 aside; E7c rests on the cylinder, which W-092 ended ("No cylinder. No need for it"). The row stays
   approved. Add one dated, agent-written reading note saying so, each part with its ruling quoted from
   `theory/APPROVALS.jsonl`, and that the Lean theorems stand as mathematics, placed outside the words the claims list
   binds, found by reading `.github/scripts/claims_register.py` and by experiment in a scratch copy. Proof: `make pins`
   leaves `theory/CLAIMS.jsonl` unchanged (or changed only in a field the history rules allow, named), and
   `claims_register.py check` exits 0. If no place is outside the bound words, stop and report.
2. **Claim-map rows `h1` and `cylinder-candidate`** (`theory/proofs/claim-map.json`): their summaries still mention the
   cylinder, and the hull and shadow, as if current. Establish by experiment which fields of a claim-map row feed the
   claims list; change only a field that does not feed the row's statement, marking the ended parts as history (W-092;
   W-085 to W-087, TC-032) and leaving the mathematics described as mathematics. If the summary is the bound statement,
   add the reading in a note field instead, or report. `check_proofs.py` exits 0 and `CLAIM-MAP.md` agrees.
3. This run folder: `brief.md`, `RESULTS.md` (what binds what, shown by the experiment; the diff of
   `theory/CLAIMS.jsonl`, expected empty).
4. Checks, all exit 0: `git add`, `make pins`, `claims_register.py check`, `check_proofs.py`, `check_baseline.py`,
   `check_docs.py`, `make check`, `check_all.py`. Commit, citing tracker #235.
