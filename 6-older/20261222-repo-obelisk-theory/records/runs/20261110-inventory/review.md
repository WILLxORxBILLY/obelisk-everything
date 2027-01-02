# Review: the inventory merge, MERGED.md (tracker #122, as the lead names it; see finding 6)

Agent-written 2026-11-11 by starscream (independent reviewer; not the owner). Nothing adopted, nothing committed, no tracker write, no Lean build (another agent was building).

## Version reviewed

Working tree on top of `6dc5ee2`, uncommitted, pinned by sha256 because the lead asked for the working tree (my standing rule is to review a commit; this verdict holds only for these hashes):

- `MERGED.md` `92a18918b660b345c77ed337db2b5295cdf01303cd0181279fc8fab0d7bdd70a` (tracked, modified)
- `A-gemini-thread.md` `b8af7cd45e2eec9f4af23d2ce81faf386540008140a6817615528ba936cb187e`
- `B-handoffs-and-standing.md` `9b62a9824a7294b5e856aee2427e968358449571a5afde6f2898291835ebf165`
- `C-lean.md` `4340e38a0c7931846ad05a4c59f20d986c89e8bc5c376eac868a4db3b9a02d60`
- `brief.md` `553a318ddaec93de5b32aa56ec9465a0e0d1b3dcabbd406ecdcfa19ed3c50e58`

## Verdict: pass with changes (6 findings)

The counts and the theorem names check out, and no ruling is misattributed. Two things need changing. The "Refuted" section drops every Lean refutation the sweeps found. The open-work list in §5 still carries items that W-092, the R-10 correction and the new `TwoPartState` module have since answered, and only one stale line was annotated at the seal.

## Findings, by severity

1. **Medium. §2 "Refuted" drops every Lean refutation** (`MERGED.md:18`). The sweeps have 11 REFUTED rows: A has 4, B has 7 (`B-handoffs-and-standing.md:363`). B's A12, A14, A15 and H2 are refuted in Lean, outside the root, and every one of these names exists:
   - `CandidateLawFacts.piStep_neg_excitation_escapes` and `piStep_lam_gt_one_escapes`
   - `unpersuadable_still_acts`
   - `badGate_stated`
   - `WedgeLorentz.wedgesApart_iff_fails_above_A`

   B's D15 is refuted in Python. MERGED names four items and says three of them "rest on MacBook Python runs". A reader would conclude that nothing was refuted in Lean. *Fix:* add the four Lean refutations and D15 (and P21's H-016), and give the refuted-row count.
2. **Medium. §5 and §3 are stale against later rulings and work** (`MERGED.md:24`, `:48`, `:50`, `:52`, `:56`). The seal annotated only `:13`.
   - Item 5 (`:52`) leaves "whether W-088's wording changes" to him. W-092 ("No cylinder. No need for it", TC-037) answers it.
   - Item 9 (`:56`) lists the Gemini attribution as open bookkeeping. It was corrected on 2026-11-10 (register R-10, now Settled).
   - Item 3 (`:50`) says "Next Lean lemma". `TwoPartState.lean` now exists (2026-11-11, outside root, axiom report present).
   - Item 1 (`:48`) is headed "Settled by his word" but sits in "Neither… (the open work)".
   - §3 (`:24`) says "Proved under the cylinder (W-088)" without noting that W-092 replaced it.

   *Fix:* add one dated note per item, in the form used at `:13`, and move item 1 out of §5.
3. **Medium-low. Two quotations are second-hand, contrary to what the header says** (`MERGED.md:3`, `:53`, `:57`, `:67`). The header says Will's words are quoted "only where the sweeps quote them verbatim from the ledger or the transcript".
   - "the shape rotations have MEANING" (`:57`) is in neither. It exists only in the agent-written `COMMON.md`. B's own row J8 labels it "Will typed, quoted by an agent", and `WHERE-EVERYTHING-STANDS.md:87` says it is single-sourced.
   - "a law of motion can … be part of obelisk" (`:53`) is RELAYED, not seen first-hand (ledger `dec-20261109-law-of-motion-can-be-part-of-obelisk`).
   - §7's conclusion "so none is part of the model" (`:67`) is the session's application of his inclusion bar, not his words, and it sits under a heading that calls the section his direction.

   *Fix:* label the first two "[his, as quoted by an agent]" and "[relayed]", and mark §7's last two sentences as agent-written.
4. **Low. Wrong module attribution** (`MERGED.md:28`). The line reads "`StaleFactspace.staleness_unbounded_of_never_persuaded`, `split_persists`, `split_never_merges`". In fact `split_persists` is in `PersuasionCoupling` and `split_never_merges` is in `VersionReadings2`. §4 (`:38`) also lists `VersionReadings2` under the thrown-out basis. *Fix:* name the modules, and say that the version-only result stands while the module's motion readings do not.
5. **Low. §3 lists two results as standing without their caveats** (`MERGED.md:22`, `:32`).
   - "The State Law (build root)": its L3 is the windowed signed change that Will disputed ("no. no signed change…") and then put on hold (`dec-20261110-l3-is-a-reading-hold`; register R-1).
   - "volumes (π/3, π, 2π/3)": π and 2π/3 are the cylinder's volume and the room between cylinder and cone, which W-092 takes out of the model.

   *Fix:* add "L3 on hold (R-1)" and "π, 2π/3: mathematics only after W-092".
6. **Low, process. No tracker number in the run folder** (`brief.md:3`; the sweeps' headers). The folder records "No tracker issue", which the seal's own brief for #123 calls the session's wrong assumption. The lead names #122 or #121 for this work, and `records/runs/20261111-seal/MISSED.md:75` puts #122 among the issues without a reviewer. I used #122. *Fix:* the lead confirms the number and adds a dated note to `brief.md`, as was done for the reconciliation folder.

## Is the "neither" section honestly described?

Mostly, yes. "About 230 rows" is right: A has 65, B has 160 and C has 6, which makes 231. The note that 17 of A's rows are questions or directions matches `A-gemini-thread.md:190`. The ten items are presented as a selection, not as the whole. The section is not fully honest in two ways:

- It does not say that 18 of B's 160 are appendix pointers to the conjecture register, taken from an older snapshot (`ef50064`, B's U8).
- Four of its ten items (1, 3, 5, 9) are now settled or done (finding 2).

## What I checked

- **Every double-quoted phrase in MERGED.md and brief.md**, scripted, against the ledger and `theory/APPROVALS.jsonl`. W-085 to W-091, the angle-test, L3-hold, measures-from-A, landing, excel-sheet and inclusion-bar rows all match verbatim. "orient about the project" is his: `TRANSCRIPT.md:408`.
- **Every theorem named in §3 and §4**, by grep in `theory/proofs/lean/Obelisk/`. Each exists, and `RightAngleLaw.departure_le_height_of_law` and `law_iff_cylinder` match the prose. Its axiom report and `right-angle-review.md` (pass with changes, applied in `right-angle-RESULTS.md:156`) exist.
- **No `sorry`, `native_decide` or `axiom` declaration** in any module. "admit" appears in docstring prose only.
- **The sweeps' row counts** (105, 243, 102) and status counts.
- **"21 of 27" root modules**: the root imports 27, and the 21 listed plus the 6 untouched make 27.
- **The FixedCells review** exists: `records/runs/20261110-fixed-cells/review.md`, pass with changes.
- **Adversarial case.** I looked for Gemini- or agent-written text quoted as his, and found finding 3.

## What I did not check

- No Lean build or axiom run, by instruction. "Proved" here means the name exists and the module's report and records say it built.
- The Python refutations (§2).
- The sweeps' 450 individual rows beyond counts and spot checks.
- `TRANSCRIPT-FINDINGS.md`'s reading of the Gemini transcript (B's U7).
- The tracker itself (no access).

REVIEW inventory: pass with changes (6 findings)

## Fixes applied (2026-11-11, agent-written)

Agent-written 2026-11-11 by the Claude Code session `62d1a55c` (seal), a subagent applying this review on the lead's brief. Dated notes labelled agent-written; historical text kept, with corrections added beside it rather than deleted. Nothing committed, no tracker write. In `MERGED.md` and `brief.md`.

1. §2: dated addition giving the 11 REFUTED rows (A 4, B 7), the four Lean refutations (A12, A14, A15, H2) with their theorem names, each confirmed by grep in `theory/proofs/lean/Obelisk/` (`CandidateLawFacts.lean:131`, `:139`, `:224`, `:1256`; `WedgeLorentz.lean:246`), and D15 and P21 (H-016).
2. §3:24: W-088 marked replaced by W-092. §5: dated notes on item 1 (settled, moved out of the open list in place), item 3 (`TwoPartState.lean` exists, axiom report `check/TwoPartStateAxioms.lean`), item 5 (answered by W-092, TC-037) and item 9 (done, R-10, current lines); the §5 header notes the 18 appendix pointers (B's U8) and that items 1, 3, 5, 9 are settled or done.
3. Labels "[relayed]" on "a law of motion can ... be part of obelisk" (§5 item 6) and "[his, as quoted by an agent]" on "the shape rotations have MEANING" (item 10); §7's last two sentences marked agent-written.
4. Line 28: correction naming `PersuasionCoupling.split_persists` and `VersionReadings2.split_never_merges` (confirmed by grep), and that the version-only result stands while the module's motion readings do not.
5. §3: caveats "L3 on hold (R-1)" on the State Law and "π, 2π/3: mathematics only after W-092" (cylinder volumes, W-088 replaced) on the volumes.
6. `brief.md`: dated tracker note. The review used #122 but does not settle a number, and the lead names #122 as the dynamics-activation-placement issue, so the folder is filed as "tracker #111 (umbrella)"; whether a dedicated issue is opened is the lead's.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The working tree over `6dc5ee2`, pinned by sha256. The fixes are in `de2e8b1a` (seal), as the "Fixes applied" section above says.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Lean refutations dropped | closed | `MERGED.md` §2 (lines 20–27) gives the 11 REFUTED rows and the four Lean refutations by name, plus D15. All five theorem names exist: `piStep_neg_excitation_escapes`, `piStep_lam_gt_one_escapes`, `unpersuadable_still_acts` and `badGate_stated` in `CandidateLawFacts.lean`, and `wedgesApart_iff_fails_above_A` in `WedgeLorentz.lean`. |
| 2. §5 and §3 stale | closed | Dated notes: W-092 at lines 31, 33 and 63. Item 1 is marked settled and moved out in place (line 57). The §5 header names items 1, 3, 5 and 9 as settled or done. |
| 3. Second-hand quotations | closed | "[relayed]" (line 64) and "[his, as quoted by an agent]" (line 68). §7's last two sentences are marked agent-written. |
| 4. Module attribution | closed | Line 37: `PersuasionCoupling.split_persists`, `VersionReadings2.split_never_merges`. |
| 5. Caveats on two standing results | closed | Line 41 has the L3 hold (R-1). Line 31 has "mathematics only" for π and 2π/3. |
| 6. Tracker number | closed | A dated note in `brief.md`. The folder later got its own issue, #127 (line 38). |

RECHECK: 0 open
