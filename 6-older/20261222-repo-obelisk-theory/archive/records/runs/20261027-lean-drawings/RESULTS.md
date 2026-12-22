# Results: the "never raises" equivalence, in Lean, for the tent, the sector and the sweep (tracker #42)

```text
tracker: #42     owner: alpha-trion     reviewer: starscream (review.md, pass with changes, 6 findings)
worktree: obelisk-head-handover-a8d468, base HEAD 0ddb202. Module and run record committed by the head
  at 7708f8a; registration committed at e78b461; review committed at a52ddd9; the errata of §8
  below are uncommitted (the head commits).
  [status correction 2026-10-29, tracker #104: the errata of §8 are committed at 280ae5b and the review's recheck passed at 5cdfb70; both on main.]
new files: theory/proofs/lean/Obelisk/NeverRaisesInstances.lean
           theory/proofs/lean/check/NeverRaisesInstancesAxioms.lean
unchanged: theory/proofs/lean/Obelisk/WeekFacts.lean (its §7 general statements are used, not edited)
status: research consequences and candidate-rule facts, proved in Lean. No Will ruling is involved;
        nothing is adopted; the drawing rule stays unselected. The governing ruling is W-031
        (2026-10-26), verbatim: "Keep the tent as the working default; let a test on real motion
        decide the drawing."
```

## 1. The answer in plain words, with the picture first

Take one cell sitting out beside the cone, two units from the axis and halfway up, at (2, 0, 1/2). Put a neighbour just beyond it at (2.1, 0, 1/2), slightly farther out at the same height. The neighbour's region already covers the cell's region, so the cell itself adds nothing to the drawing. Now lower the cell straight down to the floor, to (2, 0, 0).

- **Tent** (each cell casts a straight tent down to the cone). Before: the cell adds nothing. After: the cell on the floor casts its own tent, and the corner of that tent near the floor point pokes out below the neighbour's tent, whose lower face runs from the cone's rim up to the neighbour and passes above the floor point. The drawn region grows. So under the tent, lowering a cell can increase the extra room the drawn region adds around the cone.
- **Sector** (each cell keeps its region within its own distance from the top point). Before: the cell adds nothing. After: the floor point is farther from the top point than the neighbour is (squared distances 5 against 4.66), so the floor cell's region reaches past the neighbour's and the drawn region grows. So under the sector, too, lowering a cell can increase that extra room.
- **Sweep** (each cell hangs copies of the cone from every point between the top point and the cell). The vertical line below a cell always lies inside the cell's own region (the copy hung from the cell itself), so lowering never adds anything new. Under the sweep, lowering a cell never increases the extra room, however the other cells are arranged.

The straight pull toward the cone, moving a cell along a straight line toward a point of the cone, shows the same pattern with the roles changed. Under the tent and the sweep it never increases the extra room, because the straight line from the cell to the cone already lies inside the cell's own region. Under the sector it can. Take the cell (3/4, 0, 1/2), which is nearer the top point than the cone's rim is, and pull it halfway toward the rim point (1, 0, 0). It ends at (7/8, 0, 1/4), farther from the top point than it started. With the neighbour (0.825, 0, 1/2) covering the cell, the pulled cell's region adds room the neighbour's did not.

Behind these examples is one general fact, now proved in Lean for each of the three drawings. Take any kind of move that keeps cells in the band between the floor and the height of the top point. Then two questions always have the same answer. The first: "can this move ever increase the extra room the drawn region adds around the cone, for some arrangement of the other cells?" The second: "is there a cell whose own region, together with the cone, misses some place the move can take it?" That is all it says. It says nothing about how large an increase is, how often increases happen when cells are placed at random (an earlier run, with one cell at a time, counted 49 increases under the sector in 125,730 random straight pulls), or about any property weaker than "never". It does not decide the drawing; on that, Will's ruling stands: "Keep the tent as the working default; let a test on real motion decide the drawing."

## 2. Fact by fact

"Proved" means: proved in Lean, `lake build` succeeds, the axiom report names only `propext`, `Classical.choice`, `Quot.sound`. "Argued" means prose only.

### 2a. #31 T3 for every kind of move (deliverable 2, general form)

| Plain words | Lean name | Status |
|---|---|---|
| Tent: for a cell outside the cone, a neighbour just beyond it (for a cell inside the cone, another cone point) covers the cell's tent and leaves a positive-volume piece of any outside target's tent uncovered (T3's facts 1-3, i.e. §7's separation hypothesis) | `shadowOf_neighbourSeparates` | proved |
| Tent: never raises the gap (any move, targets in the slab) iff the tent with the cone holds the move's targets | `shadowOf_neverRaises_iff` | proved |
| Sector: the separation hypothesis | `Sec_neighbourSeparates` | proved |
| Sector: never raises iff contains targets | `Sec_neverRaises_iff` | proved |
| Sweep: the separation hypothesis | `sweep_neighbourSeparates` | proved |
| Sweep: never raises iff contains targets | `sweep_neverRaises_iff` | proved |

Each is §7's `neverRaises_iff_containsTargets` with `NeighbourSeparates` discharged. The one assumption is `hM`: the move's targets lie in the slab (T3 assumes the same).

Admissible cells (finding 2 of `review.md`). The equivalences admit every slab cell (`Adm = (· ∈ slab)`), including cells inside the cone and cells at height 1. That class is wider than T3's ("outside K, in the slab") and the rulings' (cells outside the cone, height below 1, W-020). A version stated for the narrower class is **not** in Lean. Its ⇐ half follows from §7. Its ⇒ half would need `NeighbourSeparates` for the narrower class; the push of a cell outside the cone stays outside the cone, so it is expected to go through, but it is unproved. For straight-down and straight-pull moves the difference does not matter: a cone cell has no targets (`downTargets` and `pullTargets` of a cone point are empty), and cone cells add nothing to the drawn region. The reviewer checked separately, in a scratch file, that the tent's straight-down refutation holds under the narrower admissibility (cells in the slab, outside the cone, below height 1): every witness cell qualifies (`review.md`, "What I reproduced", adversarial check (i)).

How the separation is done, which differs from the packet's prose in one place. The neighbour is `push ε p`: the cell moved outward horizontally by a factor 1 + ε, at its own height. The cell lies on the segment from the push to the axis point at its own height, so the push's region covers the cell's region (fact 1). The packet's neighbour A + λ(p − A) leaves the slab for floor cells and needed a separate floor case; the horizontal push needs none. Then:
- tent and sweep: every point of the pushed region is within ε·(distance from axis) of the cell's own region, which is closed, so a small ball around the target stays uncovered (fact 2, done by an explicit nearby point instead of Hausdorff continuity);
- sector: if the target is farther from the top point than the cell, take the push small enough to stay nearer than the target; if the target's direction is outside the cell's fan, take a plane through the top point that accepts the cone and the cell and rejects the target, tilt it slightly toward the floor, and it still accepts the pushed cell (this is the one argument with no counterpart in the packet);
- fact 3 (positive volume next to the target): the target's region is convex and holds the target and a small ball of the cone near the top point, so it holds a small ball near the target (`volume_pos_near`).
A cell inside the cone uses another cone point as neighbour.

### 2b. Straight down (deliverable 1, and T3 consequence (a))

| Plain words | Lean name | Status |
|---|---|---|
| Tent: the volume form for lowering is equivalent to "the vertical segment below each cell lies in its tent or the cone" | `shadowOf_straightDown_iff_vertical` | proved (via §7 `straightDown_iff_vertical`) |
| Sector: the same equivalence | `Sec_straightDown_iff_vertical` | proved (via §7) |
| Sweep: the same equivalence | `sweep_straightDown_iff_vertical` | proved (via §7) |
| Tent: lowering (2, 0, 1/2) to (2, 0, 0) beside the neighbour (2.1, 0, 1/2) raises the drawn volume | `shadowOf_down_raises` | proved (explicit) |
| Tent: `NeverRaises shadowOf (· ∈ slab) downTargets` is false | `shadowOf_not_neverRaises_down` | **refuted**, from the explicit witness, not via the equivalence |
| Tent: the floor point (2, 0, 0) is in neither the cone nor the tent of (2, 0, 1/2) | `shadowOf_not_containsTargets_down` | proved (a plane through the rim and the cell separates it) |
| Sector: the same configuration raises the drawn volume | `Sec_down_raises` | proved (explicit) |
| Sector: `NeverRaises Sec (· ∈ slab) downTargets` is false | `Sec_not_neverRaises_down` | **refuted**, explicit |
| Sector: the floor point is not in the sector of (2, 0, 1/2) (farther from the top point) | `Sec_not_containsTargets_down` | proved |
| Sweep: the vertical segment below every cell lies in its sweep | `sweep_containsTargets_down` | proved (the volume form is `sweep_neverRaises_down`, already in WeekFacts) |

The counterexample points: cell (2, 0, 1/2) = `downCell`, target (2, 0, 0) = `downCell'`, neighbour (2.1, 0, 1/2) = `downNb` (= `push (1/20) downCell`). The volume rise itself is not computed; Lean proves it is strictly positive (packet #31's check P4 computed +0.045 for the tent and +0.005 for the sector in a similar configuration, numerically, not in Lean).

### 2c. Straight pull toward the cone (T3 consequence (b))

| Plain words | Lean name | Status |
|---|---|---|
| The pull's targets: points on segments from the cell to points of the cone, outside the cone | `pullTargets` (ADDED encoding) | definition |
| Tent holds every pull target; pulling never raises the tent's gap | `shadowOf_containsTargets_pull`, `shadowOf_neverRaises_pull` | proved |
| Sweep holds every pull target; pulling never raises the sweep's gap | `sweep_containsTargets_pull`, `sweep_neverRaises_pull` | proved |
| Sector: pulling (3/4, 0, 1/2) halfway to the rim point beside (0.825, 0, 1/2) raises the drawn volume | `Sec_pull_raises` | proved (explicit) |
| Sector: `NeverRaises Sec (· ∈ slab) pullTargets` is false; the set form fails too | `Sec_not_neverRaises_pull`, `Sec_not_containsTargets_pull` | **refuted**, explicit |

One witness cell only. The packet's wording "the sector fails for cells within √2 of the top point" is broader than what is proved here (one such cell); the existing `shadowOf_not_subset_Sec` in WeekFacts covers the related tent-versus-sector fact for every such cell.

### 2d. From #31's list (deliverable 3): the depth derivatives of the closed-form formulas

| Plain words | Lean name | Status |
|---|---|---|
| At fixed distance r from the axis, d/dt [t·E(r/t)] = −arccos(t/r), with E(R) = √(R²−1) − arccos(1/R) and t the depth below the top | `hasDerivAt_mul_Eform` | proved |
| The tent's one-cell gap formula t·E/3 has depth derivative −arccos(t/r)/3 < 0 (#17 F2; WeekFacts §6 had it "stated only") | `tentForm_deriv` | proved, as a fact about the formula |
| The sweep's gap formula t·E·(3 − 3t + t²)/3 has depth derivative −(1/3)[arccos(t/r)(3−3t+t²) + t·E(3−2t)], negative for 0 < t ≤ 1, t < r, i.e. for every cell outside the cone, floor cells (t = 1) included (#31 T2) | `sweepForm_deriv` | proved, as a fact about the formula |

These are calculus on the formulas. Lean does not prove that the formulas equal the drawn gaps for an elevated cell (`CellRules.lean` §5 lists that closed form as not proved), so "lowering a lone cell lowers its tent gap / sweep gap" remains argued, with only its derivative step checked in Lean.

Not attempted: the sector's Ω′ formula and the two analytic ends of #31 T1 (`sector_omega_deriv`, `sector_lean_iff`, `sector_lean_of_near/far`), the middle range of T1 (numeric only), and T4 (the slowing speed law). The sector lean beyond √2 stays computed.

## 3. What is proved, what is argued, what is ruled

- **Proved in Lean (this run):** everything marked proved or refuted above; 114 declarations in `Obelisk/NeverRaisesInstances.lean`.
- **Argued only:** that the closed-form formulas in 2d are the drawn gaps for an elevated cell; the numeric sizes of the volume rises; the sector's lean (T1); the speed-law asymptotics (T4). The sector-pull failure for every cell within √2 (only one witness is proved).
- **Will's rulings involved:** none. Nothing here selects the tent, the sector or the sweep, and nothing adopts "never raises" as a requirement. The governing ruling is W-031, verbatim: "Keep the tent as the working default; let a test on real motion decide the drawing." These results do not bear on that test; they say the tent fails the straight-down property and passes the straight-pull property, as the packets already said, now with Lean proofs.
- **Carriers:** not touched (brief). The head registers the claim map afterwards. No stale encoding found relative to a newer Will decision for these statements: the §7 docstring in WeekFacts says `NeighbourSeparates` "is not proved for the tent or the sector"; that sentence is now out of date relative to this module (it is still true of WeekFacts itself). The WeekFacts §6 comment "not stated in Lean" for the #17 F2 derivative is likewise superseded by `tentForm_deriv`, for the formula. Neither file was edited; the lead may want to update those docstrings at integration.
- **Application leakage:** none. No definition or assumption here comes from Canonicle or another application.

## 4. What this does not establish

- Nothing about cells outside the slab, or about moves whose targets leave the slab.
- Nothing about interacting cells beyond the single-neighbour configurations used; the equivalences quantify over all finite arrangements, but the counterexamples use one neighbour.
- Nothing about gap values; `NeverRaises` compares drawn volumes (finite here, so the same as comparing gaps).
- No claim that any drawing should satisfy either property.

## 5. How to check

```sh
export PATH="$HOME/.elan/bin:$PATH"
cd theory/proofs/lean
lake build Obelisk.WeekFacts
lake build Obelisk.NeverRaisesInstances
lake env lean check/NeverRaisesInstancesAxioms.lean
```

`theory/proofs/reproduce.sh` has no step for the new module yet (the brief restricts writes to `theory/proofs/lean/` and this folder). Proposed step, for the lead:

```sh
echo "project-build: compiling the never-raises instances module (tracker #42)"
lake build Obelisk.NeverRaisesInstances
echo "axiom-report: check/NeverRaisesInstancesAxioms.lean"
lake env lean check/NeverRaisesInstancesAxioms.lean
```

## 6. Build receipt (2026-10-27)

- Host: macOS arm64 (Darwin 25.6.0). Toolchain (`toolchain.txt`): Lean 4.34.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`; Lake 5.0.0-src+293d5d0; Mathlib `5ed2965256430c3649e86755f9576b54eca72435`. Nothing installed.
- Base commit: `0ddb202` (working tree with the two new Lean files uncommitted). External provers and remote search: none used.
- `lake build Obelisk.WeekFacts`: `Build completed successfully (8936 jobs)`, exit 0 (`build-WeekFacts.log`).
- `lake build Obelisk.NeverRaisesInstances`: `Build completed successfully (8937 jobs)`, exit 0 (`build-NeverRaisesInstances.log`).
- Warnings: 43 replayed, all in pre-existing modules (29 `Obelisk/Interior.lean`, 9 `Obelisk/Cells.lean`, 5 `Obelisk/CircleSegment.lean`); none in `NeverRaisesInstances.lean` or `WeekFacts.lean`.
- Axiom report (`check/NeverRaisesInstancesAxioms.lean`, log `axioms-NeverRaisesInstances.log`): 114 declarations, every one depends on exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`. Source scan: no `sorry`, `admit` or `axiom` in the new module.
- Log SHA-256: `build-WeekFacts.log` 5051835563d6630e09003b0d289ed4836baedea33aab9eba9720fdd1b3d11e15; `build-NeverRaisesInstances.log` 90452f5526d7a7ccdc980f335c564a299b3e8019f5c5a169e146405ecb5c6613; `axioms-NeverRaisesInstances.log` 0d6ca53a7939866e7d32a418fde46b8a16b597323f32d8144c586bc83e23a508.

A passing build shows that the stated Lean theorems follow from their encoded definitions. It does not select a drawing rule, adopt a claim, or ratify the theory.

## 7. Registration (tracker #42, second brief from the head, 2026-10-27)

The module was committed by the head at `7708f8a`. Registration then followed the week-facts convention (`records/runs/20261026-lean-registration/RESULTS.md`, `errata-applied.md`), in the worktree, uncommitted. This section supersedes the "Carriers: not touched" bullet of §3 and the "no step yet" sentence of §5.
*Status correction (2026-10-29, tracker #104):* the registration is committed at e78b461 (on main).

Carrier integration (adopts nothing):

- `theory/proofs/claim-map.json`:
  - `lean_files` gains `Obelisk/NeverRaisesInstances.lean` and `check/NeverRaisesInstancesAxioms.lean`.
  - `inventory` gains `Obelisk/NeverRaisesInstances.lean: {def 11, lemma 75, theorem 28}` (114, the checker's own `declaration_counts`) and `check/NeverRaisesInstancesAxioms.lean: {}`.
  - `added_files` gains entries for both files. The ruling covers tracker #42, the head's brief, the run record and review pending; it says no Will ruling is encoded, W-031 keeps the drawing rule unselected, proof status only, nothing adopted. The note covers the imports, the unchanged preserved root, the explicit `reproduce.sh` build and the 114-declaration axiom report.
  - `claims` gains `never-raises-instances`: status `proved`, 45 named declarations, 7 assumption lines (origin; ADDED encodings `dsq`, `push`, `pullTargets`, the six witness points, `Eform`, `sweepForm`; hypotheses; what is proved; what is refuted; formulas only and not attempted; kernel axioms). The summary is identical to the first paragraph of `## never-raises-instances` in `CLAIM-MAP.md` (both written from one string).
- `theory/proofs/CLAIM-MAP.md`: a new section `## never-raises-instances`, after `week-facts` and before `header-status`, in the week-facts format.
- The week-facts entry is updated in step:
  - Summary sentence, in JSON and md identically: "The separation step is not proved in Lean for the tent or the sector; …" now reads "The separation step is not proved in this module; it is proved for the tent, the sector and the sweep, for every move whose targets stay in the slab, and the equivalence is instantiated, in claim never-raises-instances (tracker #42)."
  - Its "Not proved in Lean" assumption line, in JSON and md, is updated the same way.
  - Its `added_files` note no longer says §7 is "not instantiated".
- `theory/claims-bindings.json`: a `never-raises-instances` entry, `bound_to: []`, `status: unapproved`, with a note in the week-facts style. The week-facts note's clause "proved for none of the drawings" is corrected to point to the new claim. This one goes beyond the brief's list; it is reported here so the head can revert it.
- `theory/proofs/reproduce.sh`: after the WeekFacts step, a step that runs `lake build Obelisk.NeverRaisesInstances`, then `lake env lean check/NeverRaisesInstancesAxioms.lean`.
- `theory/proofs/lean/Obelisk/WeekFacts.lean`: comments and docstrings only, in five places. These are header item 6, header item 7, the §6 heading and its comment, the §7 section comment, and the `NeighbourSeparates` docstring. Each now says the step is proved, or the derivative is checked, in `NeverRaisesInstances.lean` (tracker #42). No statement or hypothesis changed, and the inventory is unchanged at def 12, lemma 10, theorem 40.
- `theory/proofs/lean/check/WeekFactsAxioms.lean`: the §7 comment ("proved for no drawing … not instantiated") is updated in the same way, as a comment only. This one is also beyond the brief's list.

Verification:

- `lake build Obelisk.WeekFacts Obelisk.NeverRaisesInstances`: "Build completed successfully (8937 jobs)", exit 0 (`registration-build.log`). Lake found both modules up to date with the edited sources, so it printed no "Built" lines. As a direct check, `lake env lean Obelisk/WeekFacts.lean` was run on the edited source (sha256 `2098bbf6…341e`): exit 0, no messages (`registration-WeekFacts-recompile.log`).
- Axiom reports: `check/WeekFactsAxioms.lean`, 62 lines; `check/NeverRaisesInstancesAxioms.lean`, 114 lines. Every line is `[propext, Classical.choice, Quot.sound]`, exit 0 (`registration-axioms-WeekFacts.log`, `registration-axioms-NeverRaisesInstances.log`).
- `python3 -I .github/scripts/check_proofs.py`: **PASS**, exit 0 (`check-proofs-output.txt`). Before the registration it failed with 5 errors, all about the unregistered module: two unlisted files, the manifest mismatch, two missing inventory entries, and "Obelisk.lean does not import NeverRaisesInstances".
- `python3 -I .github/scripts/claims_register.py check`: "theory/CLAIMS.jsonl is stale", exit 1 (`claims-register-check-output.txt`). The same message appears on a clean `git archive` of HEAD `7708f8a`, so it predates this registration. Rebuilding `CLAIMS.jsonl` is outside this brief and was not done; it is the head's call.
- The full `reproduce.sh` was not rerun.

Other sessions changed files in this shared worktree while this registration ran, some of them since committed. Examples are `theory/CLAIMS.jsonl`, a TC-022 notes file under `theory/`, `README.md`, `.github/scripts/check_research.mjs`, `records/runs/20261027-checker-scope/` and `records/runs/20261027-real-motion-scope/`. None of them is part of tracker #42, and none was touched. The tracker #42 changes are exactly the seven files listed above, plus the new logs in this folder.

## 8. Errata applied (starscream review, `review.md`, committed at a52ddd9; tracker #42)

The review passed the module with changes: 6 findings, all on wording in this file, with the build and axioms clean. All six are applied here. No Lean file changed, and nothing is committed.
*Status correction (2026-10-29, tracker #104):* these errata are committed at 280ae5b; the recheck in review.md passed at 5cdfb70 (both on main).

| Finding | Change |
|---|---|
| 1 (medium): §1's closing sentence overclaimed ("The surviving shape is what decides it; no volume readout carries extra information") | Dropped. §1 now states only what is proved: "can this move ever increase the extra room, for some arrangement?" has the same answer as "does some cell's region, with the cone, miss a place the move can take it?". It adds that this says nothing about the size or frequency of increases (one-cell straight pulls under the sector: 49 increases in 125,730 random pulls, `records/runs/20261022-drawing-rule-straight-line/RESULTS.md`), nothing about properties weaker than "never", and nothing that decides the drawing (W-031 quoted). |
| 2 (low): the admissible class is wider than T3's | §2a has a new paragraph. The equivalences admit every slab cell, including cone cells and height 1. A version for cells outside the cone and below height 1 is not stated in Lean: its ⇐ half follows from §7, and its ⇒ half is unproved (expected, not shown). The difference does not matter for straight-down and pull moves. The reviewer's scratch check confirmed the tent refutation under the narrower class. The claim-map `never-raises-instances` hypotheses line carries the same note, identically in `claim-map.json` and `CLAIM-MAP.md`. |
| 3 (low): W-031 not quoted | The header and §3 now quote W-031 verbatim: "Keep the tent as the working default; let a test on real motion decide the drawing." This replaces "testing default only" and "standing preference". |
| 4 (low): labels in the plain-words section | §1 is rewritten without "#10", "#31 T3", "the gap", "the slab" or "questions put to Will". It says "the straight pull toward the cone", "the extra room the drawn region adds around the cone" and "the band between the floor and the height of the top point". §§2–7 keep the labels, as a record among agents. |
| 5 (low): stale header | The header names the commits: module 7708f8a, registration e78b461, review a52ddd9. The errata are uncommitted. §6's "uncommitted" line describes the state at build time and is left as it was. The WeekFacts docstrings that §3 called out of date were updated at registration (§7). |
| 6 (cosmetic): "above the floor (0 < t ≤ 1)"; "a neighbour just beyond any cell" | §2d now reads "for every cell outside the cone, floor cells (t = 1) included". In §2a's first row the neighbour is now "for a cell outside the cone, a neighbour just beyond it (for a cell inside the cone, another cone point)". The `sweepForm_deriv` docstring still says "above the floor (`0 < t ≤ 1`)". The brief forbids Lean changes, so that docstring is left for a later comment-only edit. |

Claim map. The `never-raises-instances` summary did not quote any of the corrected sentences. It did repeat finding 6's neighbour wording, so "(another cone point for a cell inside the cone)" was added to it, identically in `claim-map.json` and `CLAIM-MAP.md`. `python3 -I .github/scripts/check_proofs.py` passes after the change, exit 0 (`check-proofs-output-errata.txt`).
