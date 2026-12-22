# Review: fact saturation (Starscream, 2026-11-10, session 62d1a55c; no tracker issue by Will's rule)

Reviewed: working tree on `main` at HEAD `ce12dcf` plus uncommitted/untracked files (`FactSaturation.lean`,
`InsideToOutside.lean` untracked). I could not diff InsideToOutside against a committed version.

## Verdict: pass with changes (no blocking findings)

## Reproduced
- `lake build Obelisk.FactSaturation`: "Build completed successfully (8953 jobs)".
- `lake env lean check/FactSaturationAxioms.lean`: exit 0, 59 lines, all 59 `[propext, Classical.choice, Quot.sound]`;
  `#print axioms` count in the check file is 59. No `sorry`/`admit`/`axiom`/`native_decide` in the module.
- Statements read against the docstrings and RESULTS; they say what is claimed on Obelisk's own objects
  (`cone`, `cylinder`, `factDual`, `volume_room` = 2π/3 in true-scale coordinates).

## What checks out
- "Eventually" is exactly "all but finitely many events" on index ℕ, no time: `finite_excluded_ge` (FactSaturation.lean:209),
  `finite_excluded_gt` (214), `tendsto_excluded` (219), `eventually_excluded_lt` (224), `tendsto_remaining` (230).
  `finite_excluded_ge` takes ε : ENNReal, ε ≠ 0 (includes ⊤, harmless); `_gt` is the real-ε strict form as claimed.
- Bound 2π/3 is by `cylinder \ cone` (`excluded_subset_room`, :151; `tsum_excluded_le`, :198), not the cylinder's π. "Excluded" is
  measured as volume of `admitted (F n) \ admitted (F (n+1))`, inside the cylinder only. Disjointness (:156) needs only monotone F.
- `cone_subset_limitAdmitted` (:132) is as stated, surface included. `never_saturated` (:382) hypotheses are exactly finite F, each
  fact in cone with `‖q.1‖ < 1 - q.2` (this excludes the apex and the surface); `never_saturated_events` (:390) is the per-event form.
- `tiltFacts` (:402) is infinite per event; the file and RESULTS (§"What this does not establish") both say so. `tsum_excluded_tiltFacts`
  (:497, bound attained) and `volume_excluded_tiltFacts_pos` (:504) say what is claimed.
- `exists_unoccupied`, `volume_cone_diff_countable`, `factDual_insert_eq_iff/ray/comb`, `exists_unoccupied_redundant` match their docstrings.
- Labelling: RESULTS marks the reading, encoding and answer as the agent's; H1 and L3 are only named in negations; no tent/drawing
  content; "edges never meet" is labelled a reading, and `edges_never_meet_iff` exists in InsideToOutside (:646).
- The answer to Will's question is fair: yes in the event sense, no for places, not inevitably "only redefinition".

## Findings (all non-blocking)

1. **Short answer overstates "never reached" (wording).** saturation-RESULTS.md:55-57 and :50-51 ("the saturated state is approached,
   never reached at any event") read as general. The Lean proves it only for finitely many facts strictly inside the cone
   (`never_saturated`, :382) and for the one `tiltFacts` example (:449). With facts allowed on the surface (hypothesis `F n ⊆ cone`
   in the §2 results) it can be reached: F = cone gives `admitted_cone` (:137), admitted = cone at that event. Reword to the exact
   hypothesis ("finitely many facts strictly inside"), and say the example has infinitely many facts per event.
2. **The "eventually" result is largely measure theory, not geometry.** `tsum_excluded_le` etc. follow from any decreasing family of
   measurable sets inside a finite-measure set; the Obelisk content is only that the cone is always kept (so the store is 2π/3, not π).
   It also depends on Lebesgue volume as the measure of "room" (RESULTS admits this is the agent's encoding, "What this does not
   establish", first bullet). Add one sentence that the yes-answer is "small by volume", gives no rate and no statement about which
   places remain, and would not hold for a measure giving the ring infinite mass.
3. **"No more room for new space to be occupied" is mapped to the outside admitted region shrinking.** The occupancy reading (places
   in the cone) is answered separately (`exists_unoccupied`: no). RESULTS shows both, which is good; make explicit that the yes and no
   answer different readings of "room", so the short answer is not read as one verdict.
4. **`exists_unoccupied_redundant` hypotheses are weaker than the docstring/RESULTS say** (:321 needs only q ∈ F, q ∈ cone, q ≠ apex,
   not F ⊆ cone). That is fine (stronger theorem); just no mismatch in the stronger direction. Docstring could say so. Trivial.
5. **Unproved expectation flagged correctly but sits in the results prose** (RESULTS "finitely many facts never saturate even with
   surface facts", "bipolar theorem"): labelled unproved; keep out of any summary to Will as a result.
6. **Build/bookkeeping.** `reproduce.sh` step not added (RESULTS says so; lead's job). I did not confirm the 43-warning/none-in-module
   count (the rebuild used the cache); no warning was visible in the tail. `finite_excluded_gt` has an over-long line (:216), cosmetic.
7. **InsideToOutside "unchanged" is unverifiable by diff** (untracked file; I checked only its SHA is cited, not recomputed).

## Adversarial case
Facts F n = cone for all n: monotone, in the cone, passes every §2 hypothesis; excluded F n = ∅ for n ≥ 0 after the first drop
(`admitted_cone`), summing to 2π/3 at most. Consistent with the bounds. A fact on the surface breaks `never_saturated` as it should
(hypothesis is strict). No bad input slips through the stated hypotheses.

## Not checked
Whether `fromA`/`pair` faithfully encode Will's intended "fact"; InsideToOutside as a whole (only used lemmas); the SHA-256 hashes;
non-FactSaturation warnings; the Gemini-thread quotation of T6.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `FactSaturation.lean` over `ce12dcf`. The fixes are in `saturation-RESULTS.md` ("findings 1 to 5 applied") and in the Lean docstrings, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. "Never reached" overstated | closed | Lines 51–52 and 65–66: "if the dots are finitely many and all strictly inside the cone … Dots on the surface can reach …"; and "with facts on the surface it can be". |
| 2. Mostly measure theory | closed | Line 61: "This is mostly generic measure theory … depends on taking Lebesgue volume … gives no rate"; line 99: "a measure giving the ring infinite mass would void the result". |
| 3. Two readings of "room" | closed | Line 55: "His word 'room' has two readings, and the yes and the no below answer different ones; they are not one verdict." |
| 4. Stronger hypotheses than stated | closed | The `exists_unoccupied_redundant` docstring: "(the other facts need not lie in the cone)". |
| 5. Unproved expectation | closed | Kept labelled as unproved. |
| 6. Bookkeeping | closed | `reproduce.sh` has the FactSaturation step. |
| 7. InsideToOutside unverifiable | moot | Both modules are committed (`6dc5ee22`). |

RECHECK: 0 open
