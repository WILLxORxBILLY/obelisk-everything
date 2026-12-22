# Review: the "never raises" results restated for cells (tracker #59)

Reviewer: starscream. Owner: alpha-trion. Reviewed commit: `f42b7f8` on
`claude/obelisk-head-handover-a8d468`. No commit between `f42b7f8` and the HEAD at review time
(`ebfede1`) touches `theory/proofs`, `theory/claims-bindings.json` or this run folder.

**Verdict: pass with changes (4 findings).** The Lean result is sound and says what the owner says
it says. The build and the axiom report reproduce from a clean export of `f42b7f8`. The
restriction argument is correct, and so is the decision not to write "(and so of cells)". Stating
both domains is the right call. The four findings are about carrier and record wording. None of
them touches a proof.

## What I reproduced

- **Clean export build.** I ran `git archive f42b7f8 theory/proofs/lean` into a scratch directory,
  with `.lake/packages` symlinked from the worktree. Default-target `lake build` reported `Build
  completed successfully (8932 jobs)`, exit 0. `lake build Obelisk.CellAdmissibility` reported
  `✔ [8938/8938] Built Obelisk.CellAdmissibility (14s)`, `Build completed successfully (8938
  jobs)`, exit 0, with no warning in `Obelisk/CellAdmissibility.lean`. As with the earlier added
  modules, `Obelisk.lean` does not import this module, so only the explicit target or
  `reproduce.sh` builds it.
- **Axiom report.** `lake env lean check/CellAdmissibilityAxioms.lean` exits 0 and prints 70 lines.
  Every line is `[propext, Classical.choice, Quot.sound]`, and there is no `sorryAx`. The 70 names
  in the check file are exactly the 70 `theorem/lemma/def/structure` declarations of the module
  (sorted diff empty). Counts: def 3, lemma 21, structure 1, theorem 45. These match the
  claim-map inventory.
- **No sorry, admit or axiom** in the module (grep). `git diff 3213efc f42b7f8 --stat --
  theory/proofs/lean` lists only the two new files, so no existing Lean statement or hypothesis
  changed.
- **SHA-256** of the module, the check file and both logs at `f42b7f8` match RESULTS §6.
- **check_proofs.py** passes on a clean export of the whole commit. Adversarial inputs on copies
  of that export:
  - a `sorry` in `containsTargets_mono` gives FAIL "Incomplete proof placeholder";
  - an appended `axiom cheat : False` gives FAIL (inventory mismatch and "Axiom declaration");
  - one `lemma` relabelled as `theorem` gives FAIL (inventory and kind mismatch);
  - reverting the never-raises-instances summary in the md only gives FAIL "CLAIM-MAP.md does not
    carry claim never-raises-instances".
  The gate rejects each bad input.
- **JSON and md identity.** The summaries and every assumption string of `cell-admissibility` and
  `never-raises-instances` appear verbatim in `CLAIM-MAP.md`. The only claim-map entries that
  changed are the `never-raises-instances` summary and assumptions plus the new entry's
  `lean_files`, `inventory` and `added_files` rows. (The `week-facts` assumptions do not appear
  verbatim in the md either, but they did not at `3213efc` either. That predates this commit.)
- **Register.** `claims_register.py check` reports "stale", exit 1, at both `f42b7f8` and `3213efc`.
  `check --statements` goes from 53 differences at `3213efc` to 54 at `f42b7f8`. The one extra is
  the new `cell-admissibility` row, listed under "in the rebuild, not in the register". The
  register was not written.
- **reproduce.sh.** The added step (`lake build Obelisk.CellAdmissibility`, then
  `lake env lean check/CellAdmissibilityAxioms.lean`) follows the same pattern as the
  Heredity/NeverRaisesInstances steps and runs from `theory/proofs/lean`. I ran the two commands
  myself, not the whole script.
- **Bindings.** `cell-admissibility` is set to `bound_to: []` and `unapproved`. Claim-map status
  `proved` is the Lean status, as with #51. Nothing is presented as adopted, and no Will approval
  is claimed.

## Checks of substance

- **Do the Lean statements match the prose?** Yes. `cellDom = {0 ≤ h, h < 1, p ∉ cone}`, where
  `cone` is closed (`Geometry.lean:144`). `cellDomS = {0 ≤ h, h < 1, 1 − h ≤ ‖p.1‖}`.
  `Cells.pt_mem_cellDomS` places every point of the TC-020 `Cells` structure (`outside`,
  `height_lt_one`) in `cellDomS`. Each of the three equivalences is stated over both domains (`_cell`
  and `_cellS`), with `hM : ∀ p ∈ D, M p ⊆ slab`. The straight-down equivalences are stated over
  both. The six refutations use witnesses in `cellDom` (`*_mem_cellDom`). `downTargets_subset_cellDom`
  and `pullTargets_subset_cellDom` take `p ∈ cellDomS` and conclude `⊆ cellDom`, as stated. The
  statements are not vacuous: `cellDom` is inhabited (the witnesses), the tent's straight-down side
  is refuted, and the sweep's holds.
- **Is it right not to say "(and so of cells)"?** Yes. `NeverRaises W Adm M` and
  `ContainsTargets W Adm M` both become weaker as `Adm` shrinks (`neverRaises_mono`,
  `containsTargets_mono`). Knowing A ↔ B, together with A' weaker than A and B' weaker than B,
  gives no relation between A' and B'. The ⇐ half over cells comes from §7 generically. The ⇒ half
  needs a separating neighbour that is itself admissible. Over the slab, the old proofs used a cone
  point for every cell in the closed cone (`neighbour_of_mem_cone`: the apex or the base centre).
  So for surface cells the old neighbour was not a cell, and a re-proof was needed even for
  `cellDomS`. The owner's argument is correct.
- **Two domains.** Confirmed against the record. TC-020 R1 (`theory/changes/TC-020-…md:64`,
  APPROVALS W-016 scope) says "Occupants lie on or outside the lateral surface". CURRENT-POSITION
  line 27 says the surface is allowed except at the apex, plus height < 1 (W-020). `cellDomS` is the
  faithful domain, and the brief's `cellDom` is narrower. Stating both is right. Proving the
  equivalence on `cellDomS` also matters: an equivalence on `cellDom` does not imply it on the
  larger `cellDomS` (same non-monotonicity as above), so it would not have covered surface cells.
  The owner proves `cellDomS` directly. The refutations are stated only over `cellDom`. Their
  `cellDomS` forms follow by `neverRaises_mono`/`containsTargets_mono`, and I checked that
  derivation compiles (scratch probe).
- **Adversarial: does the pushed-out neighbour stay in the domain and the slab?** Yes, in every
  case. `push ε p = ((1+ε)·p.1, p.2)` keeps the height exactly. A cell at height just below 1 stays
  below 1, so it cannot reach A's level or leave the slab. A cell in `cellDomS` is off the axis
  (`‖p.1‖ ≥ 1 − h > 0`), so the push differs from it (`push_ne`). The distance from the axis only
  grows, so "on or outside" and "strictly outside" are both preserved. A cell at huge distance gets
  a tiny ε (`r/(4(‖p.1‖+1))` for the tent and sweep, `min 1 (…)` for the sector) but is still
  pushed outward and stays in the domain.
- **What does the proof assume about push size?** `PushStable D` requires `push ε p ∈ D` for every
  ε ≥ 0, which means the domain is unbounded outward. Both cell domains satisfy this, and the theory
  has no outer wall (I found none in CURRENT-POSITION). A bounded domain fails it: my scratch probe
  proves `¬ PushStable (cellDomS ∩ {‖p.1‖ ≤ 2})`. The separation arguments only ever use ε ≤ 1, so
  the requirement is stronger than the proof needs. This is a fact about the encoding, not a defect
  (see Note A).
- **Application leakage.** None. `PushStable` and `PushSeparates` are proof devices, and no
  definition comes from the package or Canonicle.

## Findings (by severity)

**F1 (low; carrier wording, the one that touches an approved ruling).** In both carrier files,
the `never-raises-instances` entry this commit edited still describes cells as only "outside the
cone":
- The new cross-reference in the summary reads "(the same equivalence over cells, outside the cone
  and below height 1, is claim cell-admissibility)".
- The edited Hypotheses assumption still calls the rulings' class "(outside the cone, below height
  1)".

In Lean, "outside the cone" means `∉ cone`, which is strict. But the approved domain (TC-020 R1,
"on or outside the lateral surface") includes the surface, and the commit itself names `cellDomS`
as the faithful domain. Change both, identically in JSON and md, to "on or outside the cone's
lateral surface, below height 1" (or name both domains). If the wording stays as it is, the
carriers re-encode the brief's narrower domain as if it were the ruling.

**F2 (low; record).** RESULTS.md was not updated at commit time. It says "Nothing committed", "All
#59 files are uncommitted", and "the module was built on HEAD 84221e6 or an ancestor back to
9b75045". It does not name `f42b7f8`. The Lean files at `f42b7f8` are byte-identical to the ones
whose hashes it records, and my rebuild at `f42b7f8` closes the build-provenance gap. The record
should still name the commit it describes. The claim-map "Review: pending" needs the usual update
once this review is recorded.

**F3 (low; remaining gap, flagged by the owner, not fixed).** The `week-facts` summary at
`f42b7f8` still says "a kind of move never raises the drawn volume in any configuration exactly
when …". §7's configurations are finite sets of admissible places for a generic `Adm`. The claim
is not wrong, but it is loose in the way the never-raises-instances summary was before this commit.
The brief did not cover it. It should be either changed (the owner's candidate, "in any finite
configuration of admissible places", is fine) or deferred explicitly in the tracker, not left
implicit.

**F4 (low; prose overstatement for general moves).** The `cell-admissibility` summary and RESULTS
§1 say "a kind of move whose targets stay in the slab never raises the drawn volume in any finite
configuration of cells". For a general `M`, §7 does not require the target to be admissible. The
configuration after the move, `insert q Y`, can therefore contain a non-cell, for example a target
at height 1 or inside the cone, as long as it is in the slab. The Hypotheses assumption says this
correctly, and for straight-down and straight-pull moves the target is provably a cell. Add one
clause to the summary, such as "(the moved cell's target need only lie in the slab; for
straight-down and straight-pull moves it is a cell)".

**Note A (informational; no change required).** `PushStable` requires outward closure for every
ε ≥ 0, which only an outwardly unbounded domain satisfies. That matches the theory as recorded. If
an application ever imposes an outer wall, these theorems will not instantiate, and a cell on the
wall would need a different neighbour. The proofs only need ε ≤ 1, so a local version is possible
if that ever matters. RESULTS §2's aside, "the cone case of the old proofs was there for axis
points", is slightly loose. The old proofs used the cone neighbour for every cell in the closed
cone. Only axis points actually needed it.

## What I did not check

- I did not run the full `sh theory/proofs/reproduce.sh`. Its preamble may run `lake exe cache
  get`, a network fetch. I ran only the added step's two commands, on a clean export.
- I did not do a cold Mathlib rebuild: the build reused the worktree's `.lake/packages` (Mathlib
  oleans). The Obelisk modules themselves were compiled fresh in the export (no `.lake/build`
  copied).
- I did not check the proofs line by line. Kernel acceptance is the evidence for them, and I read
  the statements, the definitions they depend on (§7 `NeverRaises`, `ContainsTargets`,
  `NeighbourSeparates`, `downTargets`, `pullTargets`, `push`, `cone`, `slab`, `Cells`) and the
  structure of the re-proofs.
- I did not check whether `unionRule` for `cellDomS` configurations matches the package's
  numerical drawings. RESULTS lists that as not established.
- I did not check `python -m pytest package/tests`, because there is no package change.
- I did not check the `week-facts` assumption strings that do not appear verbatim in the md. That
  predates this commit, and check_proofs passes on it.
- I did not check `theory/CLAIMS.jsonl` or `theory/changes` (#60, other owner).

REVIEW: pass with changes (4 findings)

## Recheck (tracker #59), errata commit `dc43f74`

This is a wording-only recheck of `dc43f74`, the latest commit touching this run folder. No later
commit, up to HEAD `da75208`, touches `theory/proofs` or this folder. What I ran:
- `git diff 860a645 HEAD --stat -- theory/proofs/lean` is empty, and so is the same diff from
  `f42b7f8`. No Lean file changed, so the earlier build and axiom results still stand.
- `check_proofs.py` passes on a clean export of `dc43f74`.
- The JSON and md diffs each change the same 6 strings: the `CellAdmissibility.lean`
  added_files ruling (the md File paragraph), the week-facts summary, the never-raises-instances
  summary and Hypotheses line, and the cell-admissibility summary and Origin line. At `dc43f74`
  every summary and assumption string of `never-raises-instances` and `cell-admissibility`, and the
  `week-facts` summary, appears verbatim in `CLAIM-MAP.md`. The `week-facts` assumption strings
  that do not appear verbatim are unchanged and predate this issue.

Each finding against its wording:
- **F1 closed.** The never-raises-instances cross-reference now reads "on or outside the cone's
  lateral surface and below height 1". The Hypotheses line gives the rulings' class as "(on or
  outside the cone's lateral surface, below height 1)". Both changes are identical in the two
  files.
- **F2 closed.** RESULTS.md names `f42b7f8` for the module, check file, registration and record,
  and `860a645` for the review. It no longer gives a pre-commit build HEAD or calls the files
  uncommitted. The "review: pending" lines are replaced. One small residue remains: the records say
  the findings were "applied in the working tree after 860a645". The errata commit is `dc43f74`,
  which a file cannot name inside itself, so the tracker comment should carry it.
- **F3 closed.** The week-facts summary now reads "in any finite configuration of admissible
  places", identically in both files.
- **F4 closed.** The cell-admissibility summary now reads "for a moved cell among any finite
  configuration of other cells … (the moved cell's target need only lie in the slab; for
  straight-down and straight-pull moves it is provably a cell)". This is accurate to §7: `Y` and
  the moved cell are admissible, and the target is only required to be in the slab. RESULTS §1
  says the same in plain words.
- **Note A is correct as stated in RESULTS §2 and §7.** The old proofs used a cone neighbour for
  every cell in the closed cone, surface cells included (`neighbour_of_mem_cone` behind
  `by_cases hpK : p ∈ cone`). Only points on the axis actually need one, because the push argument
  requires only `p.1 ≠ 0`. `PushStable` needs outward closure for every ε ≥ 0, so it assumes no outer
  wall, and a local version with ε ≤ 1 would suffice. No change was needed.

I found no new findings.

REVIEW: pass
