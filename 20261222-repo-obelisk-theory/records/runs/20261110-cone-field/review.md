# Review: `Obelisk/ConeField.lean` (cone fields acting on fixed places)

Reviewer: Starscream (independent; not the owner). Date 2026-11-10. No tracker issue (the owner's rules for this line do not use it; the brief says so). **No commit exists to name**: `ConeField.lean`, `check/ConeFieldAxioms.lean` and the imported modules (`FixedCells`, `ContentLink`, `InsideInfluence`, `CylinderModel`, `SlideLaw`, ...) are untracked working-tree files. I reviewed the working tree at HEAD `ce12dcf`, sha256 `ConeField.lean` a2c74980...c75bd and `ConeFieldAxioms.lean` 614b995d... (both match lean-RESULTS.md). Anything the lead later commits should be re-hashed.

## Verdict: pass with changes

The mathematics is correct and the headline claims hold as stated, with the narrowings below. The changes are wording and one numeric slip; none touches a proof.

## What I reproduced

- `lake build Obelisk.ConeField` from `theory/proofs/lean`: success, 8960 jobs; warnings are upstream deprecations only. Nothing downloaded.
- `lake env lean check/ConeFieldAxioms.lean`: 160 lines; 159 name exactly `propext, Classical.choice, Quot.sound`; `responseRun.match_1` names none. Matches the lead's run.
- grep for `sorry|admit|native_decide|axiom` in the module: none. `#print axioms` lines cover every non-trivial theorem.
- Existing Lean diff in the tree (Cells, Geometry, MoveKinds, CellAdmissibility): 11 lines, all comment/docstring citations (W-016 to W-018); no statement or hypothesis weakened. Not part of this module.
- Quotes against the ledger (`research/history/decisions.jsonl`, `theory/APPROVALS.jsonl`): the five statement/direction quotes, W-088 and W-090 match verbatim (W-088 and W-090 are given as truncated tails of longer sentences, which is fine). Rulings (W-088, W-089, W-090) are kept apart from statements.
- Hand check of the three resultants: `fromA (x, z) = (x, 1 - z)`; Sym `(1/4 d, 1/2) + (-1/4 d, 1/2) = (0, 1)`; Axis `2 (0, 1/2) = (0, 1)`; Base `(0, 1)`. Correct.

## Findings

### Blocking
None.

### Should fix

1. **"Cannot tell apart ... under any response law" (headline c) is true because the response only receives the field, and the field is one chosen function.** `same_field_same_history` and `expressionspace_cannot_tell` reduce to "equal functions give equal outputs": the response is typed `E -> ℝ -> E` (or with `fderiv`), so any law is a function of the field's value at the place. The non-trivial content is only `pairGen_eq_iff`; the rest is by construction, not a finding about expressionspace. It is also relative to the pairing generator, which is the agent's choice (lean-RESULTS says so for the kernel but the headline paragraph says "no state at any fixed place, under any response law"). Reword to: "under the pairing field, any response that reads only the field's value (or value and derivative) at its place". Also `expressionspace_cannot_tell` is for the three innards held still (constant in time); the general time-varying form is `same_resultant_same_history`. Say so.
2. **`determined` and `response_local` are definitional, and the lean-RESULTS list presents them as results.** `determined` holds for any function of the innards (the shape is excluded by the type of `Generator`, not shown unneeded). `response_local` / `response_step_local` follow from how `FollowsResponse` is written. They record an encoding choice (shape not an argument; response local), not a consequence that supports "the field is determined by the innards" in Will's physics sense. The docstrings use bold "Determination" and "Locality"; add "by construction of the encoding".
3. **Numeric slip in lean-RESULTS: "the field is an affine function of the point, so it carries four numbers".** The field is `R.1 . p.1 + R.2 (1 - p.2)`, three free numbers (R in plane x R), not four; the constant and height coefficients are tied. The Lean statements are right (R is 3 real parameters); only the prose is off.
4. **"Three different arrangements inside the cone" (lean-RESULTS picture paragraph).** `IBase` sits at the centre of the base, on the cone's boundary, not in the open interior; only `ISym` and `IAxis` are strictly inside. The Lean docstring says exactly that (`one_field_three_innards`); the RESULTS paragraph and the module header's "inside" do not. The result does not need it (translate `IBase` slightly up: same resultant argument), but the prose should match.
5. **Headline (d) scope.** `resultant_seen` is "equal state histories of `readResp` on three lattice places iff equal resultants" for innards held still, and it uses `readResp` ignoring the previous state. That is "recover" in the sense of injectivity, not a stated read-out rule; `readResultant` is the abstract read-out and is `Classical.choice`-based. Acceptable, but "recover the resultant" should say "determine".

### Notes

6. Headline (a), (b), (e) are as general as stated. (a) is in fact more general than stated: `field_eq_iff_resultant_eq` needs no cone membership and any finite index types; `pairGen_eq_iff` specializes. (e): `followsStep_iff_occ` is an iff for any `FollowsStep` law (which includes constant presence); `occ_eq_iff` shows exactness up to absent labels; `slide_frames` third conjunct genuinely follows from the hypotheses (checked the proof). Note the occupancy state is a set of labels and the transported law reads labels (`step l n y`); the translation is a faithful re-encoding, which the module header says, but it adds no new physics and the "coordinate transformation" reading is the agent's.
7. **Not general kernels.** The unproved remark that a decaying kernel shows more is flagged as unproved in the limits; fine. The same non-identifiability for innards of different *kernel* would not hold; the module does not claim it.
8. **Fixed places remain outside the cone.** `FixedCells` use `Place.Outside` (on or beyond the cone), so responses live only outside while innards live inside. This fits "outside sees inside" but it is not the same as W-089's "inside open to placement" for expressionspace; the module's W-089 line says the inside "is open to placement", which paraphrases a withdrawal of the constraint and is applied only to innards. Say "applied to innards only".
9. `reproduce.sh` has no step for this module (the owner noted it). Lead to add.
10. Wording audit: every definition and the response/update/generator are labelled ADDED candidate encoding adopting nothing; witnesses (`readResp`, `weightFromState`, `IAxis`, ...) labelled witness only. Held items (L3, V, State Law, H1, activation, tent/drawing/drawn volume, `ConeDynamics`) do not occur in code (grep) except in the "not used" header lines. `shapeField` reuses `InsideInfluence`'s departure potential (an existing candidate, not a held item) and is labelled not the theory's. "Original"/"adopted"/"verified" claims: none; the lean-RESULTS statement "Nothing here is adopted" is accurate. Nothing is presented as Will's beyond the quoted rows. One caution: the header lists `dec-...field-determined-by-innards` under "Statements (not rulings)" while it is "a direction and a statement"; it is accurate in the text but the heading hides the direction.

## Adversarial case tried

Replaced mentally the pairing kernel with a distance-decaying kernel: `pair_fromA_inj` and the three-innards result break, as lean-RESULTS says, so (b) and (c) are kernel-specific, not about "the cone". Also checked the three-place witness `triLattice`: places are outside the cone and inside the cylinder (the `basePlace_inWall` proof), so the "recovery" is not obtained from a point the model forbids. A deliberately bad input to `occ_eq_iff` (cells differing only at an absent label) is correctly accepted as equal, matching the stated exception.

## What I did not check

- Statements of the five imported modules beyond the definitions used here (`field`, `resultant`, `FollowsStep`, `FixedCells`, `InWall`, `basePlace`); their own correctness is out of scope.
- The "Earlier" quotes in the header ("charge" "akin to expression", "radiation of the information", etc.) against the ledger: not in the rows I read; they rest on the brief.
- That the transported law cannot be rewritten as a local response (the module says unproved; I did not try).
- Any claim about physics fidelity of "gradients of energy" (nothing encoded beyond the shape field and `fderiv`).
- Rebuild from a clean checkout; I built in the lead's working tree.

REVIEW: pass with changes (5 findings) | review.md at /Users/will/Developer/obelisk/records/runs/20261110-cone-field/review.md


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked working tree over `ce12dcf`. The fixes are in `lean-RESULTS.md` and in the `ConeField.lean` docstrings, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. "under any response law" | closed | The headline now reads "under any response that reads only the pairing field at its place (its value, or value and slope) … this follows from the response being typed to receive only that field, an encoding choice, together with `pairGen_eq_iff`". §2 says that `expressionspace_cannot_tell` is for innards held still, and names `same_resultant_same_history` for innards that change over time. |
| 2. `determined` and locality are definitional | closed | Docstrings of `determined` (around line 191), `response_step_local` (around 585) and `response_local` (around 595): "True by construction". |
| 3. "four numbers" | closed | Now "carries three numbers". |
| 4. Base innards inside the cone | closed | Now "three different arrangements in the cone (the third on its boundary)" and "on the cone's boundary, not strictly inside". |
| 5. "recover" the resultant | closed | Now "the resultant is determined by the histories, though no explicit read-out rule is given". |

**Notes** (not counted as findings):
- Note 9 is closed: `reproduce.sh` has the ConeField step.
- The caution in note 10 is closed: the header now says "(a direction and a statement)".
- Note 8 was not applied. `lean-RESULTS.md` line 17, and `ConeField.lean` around line 66, still give W-089 as making the inside "open to placement", without "applied to innards only".

RECHECK: 0 open
