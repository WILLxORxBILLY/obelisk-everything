# Review: four Lean modules, second pass (statement fidelity)

Reviewer: Starscream. Reference: fold-in 2026-11-10 (lead session 346801cb). No tracker issue, by the lead's decision.
Reviewed: untracked working-tree files in `theory/proofs/lean/Obelisk/` on top of `5b95917`, so this is a review of a working-tree version, not a commit. SHA-256 prefixes: WedgeLorentz `2cf8fc3f`, LevelMotionFacts `e4619fdf`, CandidateLawFacts `0afd4f30`, MoveKinds `4aee186b`.
Not done, as instructed: no `lake`, no proof re-derivation; the lead's build and axiom reports are taken as given. A grep found no `sorry`, `admit` or `axiom` in the four files. I read the statements, set them against the Python (`research/handoffs/cone-dynamics-20261109/py/`), and ran one small Python probe (below).

**Verdict: pass with changes.** Nothing blocks keeping the four modules as research consequences. Seven wording fixes are needed. Two of them (MoveKinds M4 and the E4 "no flag" sentence) are places where the text says more than the theorem or the code supports.

## 1. Status of my seven earlier must-fix findings and the notes

| Earlier | Status | Where |
|---|---|---|
| M1 exchange cut-off is not isolation | FIXED | CandidateLawFacts L240-246 (docstring: "at FIXED π ... NOT isolation along a run"), L1165-1169, E4 header L1202. But see new finding B1 on the E4 header sentence. |
| M2 `AdmissibleGate` not composed with exchange | FIXED | `exchange_indep_of_unpersuadable_adm` L1170 and `lawTraj_exchange_cutoff` L1193; the plain version now says "for ALL reals (e.g. the product)" L241. |
| M3 `badGate` refutes the letter, not the intent | FIXED | L189-191 (ADDED repair), L218-221 ("not a conductance ... letter of §5.4, not its intent"). |
| M4 narrower law, χ = 0 not the default | FIXED | Header L21-30, T6 block L589-602, `lawStep_refl` L734, `lawTraj_symmetric` L826-832, `lawTraj_flow_zero` L890 ("adds nothing dynamical"). Checked against the Python: `ThresholdField.__init__` has `chi=0.5`, `wf, wb = 1.0*(1+chi), 1.0*(1-chi)`, so the default is wf = 1.5, wb = 0.5. `LawParams` now carries `wf`, `wb` and the mirror theorems take `hw : wf = wb`. |
| M5 invariants one-step, not along the run | FIXED | `lawTraj_invariants` L1041 chains π, a, ref, F along `IsLawTraj`; `lawTraj_excitation_nonneg` L1021 derives E ≥ 0 and states the extra hypothesis (outside amplitudes ≥ 0) the code does not enforce (L933-935). T1 docstrings now say "one step, given the hypotheses" (L82, L122). |
| M6 `gap_replace_le` is not the level motion | FIXED | LevelMotionFacts header L50-57 ("a different move, not the level motion ... DomResp is proved ... for Cdir, the hull and the shadow only ... do not decide the sign under Cell.move"). |
| M7 enclosure lemma only for singletons | FIXED | LevelMotionFacts header L41-44 ("for a lone place ... With other places present nothing is shown"). |
| N1 faithfulness table | FIXED | Each def carries FAITHFUL / SIMPLIFIED / ENCODING; `lawStep` lists what is dropped (L670-673); `IsLawTraj` now has existence and uniqueness (`lawTraj_exists`, `lawTraj_unique`). |
| N2 `RefTraj` abstract | FIXED | L346 "Tied to `lawStep` by `lawStep_ref_le` and E1, not by this structure". |
| N3 WedgeLorentz set-level one-way, surface cells, `Place.Outside` strictness | FIXED | E1 (surface cells), E2/E3 (set-level iff). `Place.Outside` is non-strict (`Geometry.lean` L52: `coneRadius ≤ axisDist`); the header says so (L18-22). Not stated: "none of this concerns the coded law" (note N3 below). |
| N4 `exitRate`, η = 0, rates arbitrary | FIXED | LevelMotionFacts header L28-34, `exitRate` docstring L306-308. |
| N5 unlabelled encodings | FIXED except one | Scripted check of every `def`/`structure`/`inductive`: all carry ADDED except `downPl'` (MoveKinds L968, docstring "The witness cell lowered to the floor"; the header lists it as ADDED). `lean` renamed `chainLean`. |
| N6 "as coded", "Proposition 2" | FIXED | T6 labelled "deterministic analogue ... ensemble statement at finite β NOT proved here" (L826-829). |

## 2. What the new headline results establish, and the careless reading

**WedgeLorentz** (all for the round section, `halfWidth`, library `wedge`; the "wedge" is the open set `{y | (1−h_p)‖y.1‖ < ⟪y.1, p.1⟫}`, a cylinder over a planar azimuth sector, not the drawn region around the cell).
- `trichotomy'` (L596): for any two reals-valued (L, σσ) one of apart / crossing / nested holds, apart and crossing exclude, crossing and nested exclude, and apart-with-nested forces σσ = 0 and L = 0. It is stated for all `Point`s, with no `OnOut` hypothesis (docstring says "for any OnOut pair"), and the fourth conjunct carries a redundant `0 ≤ sep p * sep q`. It is order logic on two real numbers. Careless reading: that this is a geometric classification of surface cells. The geometry is in `surface_left/right` and in E2/E3.
- `surface_left/right` (L616, L632): a surface cell never crosses; with `OnOut` partner, apart iff direction is at least the other's half-width away, nested iff at most. These are statements about the sign class defined from L, and `WedgesApart` with α = 0. Careless reading: that the surface cell's wedge is disjoint from, or inside, the other's. Its wedge is empty, so it is vacuously both. The header (L52-54) says this.
- `wedge_subset_iff` (L747): for strictly outside p and on-or-outside q, `wedge p ⊆ wedge q ↔ Δ ≤ α_q − α_p`. `nested_iff_subset`, `apart_iff_disjoint`, `crossing_iff_sets`: for strictly outside pairs, the L-classes are exactly (one wedge in the other / wedges disjoint / meet with neither inside). Careless reading: nested and crossing describe the drawn state-space regions of the cells. They describe azimuth cylinders only.
- `precedes_iff_reach` (L844): `Precedes p q ↔ Reach q p`, proved by `ring`. `Precedes` was defined to be the library's inequality, so this is a restatement, not a finding that the library already contained a light-cone order. Careless reading: that the P-L reading is thereby supported. The header (L64-66) says it is not adopted; the sentence "so the light-cone order is an object the library already has" (L55) is the only line that leans the other way.

**LevelMotionFacts** (moving object is `ConeDynamics.Cell`, which the header now says is not Obelisk's).
- `applyRates_exit_iff` (L581): for η > 0 and any finite list of nonnegative rates with sum S, depth > 1 (height < 0) iff S > `exitThreshold`. Exact. Careless reading: that cells in the law exit the slab at that time. Nothing connects the coded rates to S; for a cell already deeper than 1 the threshold is negative and the iff is trivial; and η = 0 (the coded default) is excluded. Header says all of this (L28-34).
- `slide_mem_pullTargets` (L625): the horizontal slide (same height, same direction, smaller departure, off the cone) is a library "straight pull" target. Not a statement about `Cell.move`.
- `shadow_slide_never_raises`, `sweep_slide_never_raises` (L645, L655): the slide never raises tent or sweep volume beside a finite set Y of slab points not containing p or q (note: Y excludes the old and new point). `sector_slide_never_raises` (L683): same for the sector with any Y, no finiteness, no exclusion. Careless reading: "the motion never raises". It is the slide, a move the 2026-11-09 law does not use.
- `sector_pull_raises_on_places` (L707): the library's sector counterexample restated on `Place`s; the move changes height, so the slide theorem is untouched. Witness cells are genuine cells (secCellP, secCellP', secNbP all outside, height < 1).
- `shadow_slide_never_raises` plus `tent_move_never_raises_example` (L773): for one concrete cell (`highCell`: depth 1/10, distance 1/5), one moment (η = 1, r = log(10/9)), the level move is a pull target, so tent and sweep volumes never rise beside any finite Y. One cell, one step. Careless reading: the level move is safe near A.
- `tent_move_raises_beside_neighbour` (L790): for any cell with distance ≥ 1 from the axis whose move stays in the slab, some slab point o (≠ both cells) makes the move strictly raise tent volume. `tent_move_raises_witness` (L838) instantiates it. Careless reading: o is a cell. The statement gives only `o ∈ slab`; see finding B3.

**CandidateLawFacts**
- `lawTraj_invariants` (L1041): for admissible parameters (π₀, λ in [0,1]; γ, α, κ_π, φ ≥ 0; τ ≥ 1), an admissible start and every outside amplitude ≥ 0, π stays in [0,1], a in [0,1], ref ≤ R and F in [0, max(F₀, φτ)] at every moment. Careless reading: "the law keeps π in [0,1]". It does so only under the amplitude hypothesis the code does not enforce, and a is real-valued here (the code's {0,1} is a special case).
- `lawTraj_excitation_nonneg` (L1021): the excitation is ≥ 0 along the run given κ_π ≥ 0 and nonnegative amplitudes. Same caveat.
- `lawTraj_exists`, `lawTraj_unique` (L1144, L1149): the recursion defining `IsLawTraj` has exactly one solution from each start, for any parameters. This shows the encoding is causal (the retarded read at s uses only states up to s). Careless reading: determinism or well-posedness of the law as a physical object. It is a well-founded recursion; true for nonsense parameters too.
- `lawTraj_exchange_cutoff` (L1193): at moment s, the exchange function evaluated at π = `(S (s+1)).pi` does not depend on a_j when that π_j = 0, for any `AdmissibleGate`. The conclusion quantifies over arbitrary vectors a, a'; it is not stated about `margin` or the trajectory's own activity. The tie to `margin` (which uses `newPi` = `(S (s+1)).pi`) is by inspection. Careless reading: an unpersuadable cell is isolated along the run. E4 shows it is not.
- `unpersuadable_still_acts` (L1230): on 3 cells with the stated parameters (κ_π = 0, all read coefficients 0, α = 1, γ = 0, λ = 0, π₀ = 0, θ = (1/2, 10, 10), load G0 on cell 0), for every input with zero outside amplitude: cell 0 has π = 0, fires from its ungated load (both species), and cell 1's π two moments later differs from the run with G0 = 0. Verified by hand against the Python: `lit_neighbours` sums `self.a` with no gate, and `G_c` enters `margin` ungated. Careless reading: see B1.
- `chiral_flow_nonzero` (L1275) and `e5_symmetric_data` (L1265): at wf = 3/2, wb = 1/2 on 4 cells, uniform θ = 1, G = 0, π = 1, κ = 0, one lit M unit at cell 0, one moment gives flow exactly 1. `e5Params.refl 0 = e5Params` is `rfl`: `LawParams.refl` reflects only θ, G, π₀ and leaves wf, wb as they are (a true mirror of a chiral law would swap them). So "symmetric data" means symmetric constants and state, and the asymmetry is the weights. Careless reading: "direction comes only from χ" proved in general. It is: (necessary) from `lawTraj_flow_zero` given the stated hypotheses; (sufficient) from one example at one moment with non-default θ = 1 (default 0.9), R = 0 (default 3), κ's = 0 (defaults 0.05, 0.5). The conclusion holds qualitatively for the defaults but is not proved for them. The example's `wf = 3/2, wb = 1/2` is exactly the code's default (χ = 0.5, w = 1.0), checked.
- Changed hypothesis `wf = wb` on `margin_refl`, `lawStep_refl`, `lawTraj_symmetric`, `lawTraj_flow_zero`: correct and in the right place. In `exchange_refl` the reflection turns the up-link (wf, a(i+1)) into the down-link, so χ = 0 is exactly what is needed.
- `litN` faithfulness: Python `lit_neighbours` sums both neighbours for every offset in `self.offsets`, and `offsets` excludes links with `wf == wb == 0`. Lean: zero iff `wf = 0 ∧ wb = 0`, else the four-term sum. FAITHFUL for the single d = 1 link. `LawParams.wf/wb` and χ: the code builds `wf = 1.0*(1+chi)`, `wb = 1.0*(1-chi)`, and the Lean docstring says the same.

## 3. MoveKinds.lean

**(a) The five moves and the domain.** On `Place` (height, direction, axisDist; `Geometry.lean` L40-45):
- `mvSlide` keeps height, direction, sets axisDist = (1−h) + k·d. Matches M1.
- `mvToward` is height 1 − t(1−h), axisDist·t, same direction: the ray from A. Matches M2.
- `mvDown` lowers height, keeps axisDist, direction. Matches M3.
- `mvTurn` adds α to the direction. Matches M4.
- `mvRise` raises to h' with axisDist = (1−h') + d: departure held. Matches M5.
- `IsCell P := P.Outside ∧ P.height < 1`. `Place.Outside` is `coneRadius h ≤ axisDist ∧ ¬(h = 1 ∧ axisDist = 0)` (on or outside the surface, not the apex), and `height_mem` gives 0 ≤ h ≤ 1. So `IsCell` is: on or outside the surface, 0 ≤ h < 1 (the apex exclusion is redundant given h < 1). This matches the cell domain as described in the brief.

**(b) The summary table, cell by cell.** I scripted a check that every backticked theorem name in the header exists as a decl in the file or the library; all do (the names flagged as "not declared" were library objects or the prover's `_lt` shorthand). I read every named statement against the table word. No cell contradicts its theorem. The mismatches that are not contradictions:
1. M5 sweep cell: "lone strictly raises (`mvRise_sweep_lone_gt`), so company can raise (`mvRise_sweep_canRaise`)". The second does not follow from the first (it comes from the separating neighbour; the lone case is company = ∅). Replace "so" by "and".
2. M2 tent cell lists `mvToward_hull_gap_bracket` among tent results. The hull is a different drawing, a witness rule; the header text (L58-59) says so but the table cell does not. Move it to a footnote.
3. M3 and M5 tent and sector "can raise" cells: the table's word "can raise" is for the witnesses stated, which are volume statements for one configuration (M3) or for an existential neighbour (M5). Fine as wording but see (d).
4. Header says the "company never raises" statements "are about drawn volume". They are stated as region inclusion `unionRule W (insert q' Y) ⊆ unionRule W (insert q Y)`, which is stronger; the gap form is not stated for company (only for lone cells). Say "region (hence volume)".

**(c) What "never raises with company" quantifies.** `Y : Set Point` is arbitrary: not finite, not required to lie in the slab, not required to be outside the cone, may contain the old or new point. The conclusion is inclusion of `unionRule W` regions. So it is about the drawn region and (for finite volumes) volume, not the gap, and only for the three union-rule drawings (tent `shadowOf`, `Sec`, `sweep`). `unionGap` equals `gapOf` for the tent and the sector, so the gap follows in those cases but is not stated. The hull, which is not a union rule, is excluded. Careless reading: "never raises the drawn state space in any configuration of Obelisk". It holds for each of the three candidate union-rule drawings, none adopted; `mvSlide_Sec_neverRaises` also needs `IsCell P`.

**(d) The "can raise" witnesses.**
- M3 (tent, sector): `downPl`, `downNbPl`, `downPl'` are proved cells (`downPl_isCell`, `downNbPl_isCell`, `downPl'_isCell`): heights 1/2, 1/2, 0, all outside, all height < 1, two distinct places. This holds for cells.
- M5 (tent, sector, sweep): the statement gives `∃ o, o ∈ slab ∧ o ≠ toPoint P ∧ ...`. It does not say `o` is outside the cone, below height 1 or a cell; the header (L66-68) says so. From the library's construction (`shadowOf_neighbourSeparates` takes `o = push ε p`, outward at p's own height) `o` is in fact a cell whenever P is, but the theorem does not export that. As stated, M5 can-raise holds for a slab point o, not for a cell.
- M4 (all three): `mvTurn_half_raises` compares `unionRule W {toPoint P, toPoint P}` with `unionRule W {toPoint P, toPoint (mvTurn P π)}`. The first set is `{toPoint P}`: the proof itself rewrites `Set.pair_eq_singleton` (L1114). The library's configurations are `Set Point`, so two cells at one place collapse to one point. The theorem therefore says: a single cell P has smaller drawn volume than P together with a second cell at its half-turn. That is "adding a cell opposite", which is expected; it becomes the statement "turning one of two coincident cells raises the volume" only if one adopts a set encoding in which coincident cells are one point and "turning one" means adding the turned one. The header (L69) says "two cells at the same place" but not that the encoding cannot tell them from one cell. The theory leaves "two cells at one point" open (owner "unclear"). So M4 can-raise holds for slab points under the set encoding, not for configurations of distinct cells, and no witness with two distinct cells is given.

**(e) The identities.** `tanTilt_eq`, `halfWidth_eq`, `share_eq` all take `IsCell P`. That covers surface cells (d = 0: tilt 1, half-width arccos 1 = 0, share F 0) and the floor (h = 0: ρ = d). Hypotheses are exactly: on or outside the surface, h < 1; no other. The functions are of relative departure ρ = d/(1−h) only. Surface cells are included, unlike WedgeLorentz's `OutBelow`, where they are separated out; the two modules agree (half-width 0 on the surface). Fine.

**(f) Recommending or selecting.** I grepped for should / prefer / recommend / best / natural / adopt: only disclaimers ("does not propose a motion", "nothing here chooses or recommends one", "tent is a testing default only"). Nothing selects a motion or a drawing. The table is symmetric in its "not settled" cells. Pass.

## 4. Unlabelled encodings

Scripted check over all four files: every `def`, `structure`, `inductive` has ADDED in its docstring except `MoveKinds.downPl'` (L968). Also `trichotomy'`'s docstring says "for any OnOut pair" while the statement has no such hypothesis (see finding N2). No other gaps.

## 5. Overclaims in headers and doc-comments

## Findings, ranked

### Blocking
None.

### Must-fix wording

**B1. CandidateLawFacts E4 header (L1210-1212): "no configuration of the code's flags isolates an unpersuadable cell" is too strong.**
It holds for the endogenous-π branch (`pi_law` set), which is the only one modelled. In the exogenous branch (`pi_law=None`, `pi` given), `lit_neighbours` is never used (it enters only through `excitation` in `update_pi`), exchange is gated to zero by the product gate, and `register_unpersuadable=False` removes the order deposit. I ran `IntegratedField` with `pi=[0,1,1,1,1,1]`, `chi=0.5`, `theta=1.2`, `kappa_E=3.0`, `trigger=None`, 20 steps, load 2.0 versus 0.0 on cell 0: cell 0 fires 5 times versus 0; with `register_unpersuadable=True` the other cells' histories differ, with `False` they are identical (probe in the session scratchpad, `iso.py`; not a repository file). So the Python does have a setting (exogenous π plus `register_unpersuadable=False`) in which a p = 0 cell is isolated.
Fix: "In the endogenous-π law modelled here no `register_unpersuadable` setting gates the lit count in E, so such a cell still changes neighbours' π. (With exogenous π and `register_unpersuadable=False` the Python isolates a p = 0 cell; not modelled.)" Same fix for the E4 sentence "hence also under `register_unpersuadable=False`", which should say "within the endogenous-π law".

**B2. MoveKinds M4 "can raise" (header L60-61, L68-69; `mvTurn_half_raises` L1090; table row M4).**
The two coincident cells are one point of a `Set Point`; the proof uses `Set.pair_eq_singleton`. What is proved is "P alone < P together with its half-turn". Fix: add to the header's "What this does not establish": "In this encoding `{p, p} = {p}`, so the M4 can-raise statement compares one cell with a cell plus a second cell at the half-turn; it is a statement about adding a cell, and it reads as 'turning one of two coincident cells' only if two cells at one point are allowed, which the theory leaves open. No witness with two distinct cells is given."

**B3. "o is a slab point, not shown to be a cell" applies to LevelMotionFacts as well, which does not say it.**
`tent_move_raises_beside_neighbour` (L790) and `tent_move_raises_witness` (L838) give `o ∈ slab` only. The LevelMotionFacts header (L45-49) says "has a neighbour". Fix: "has a neighbouring slab point o (outside the cone by the volume inequality, not shown to be a cell); the library's construction is a push outward at the cell's own height, which would be a cell, but the statement does not export it". Same fix in MoveKinds for M5 can-raise: the prover already notes it; add that the library's choice (`push ε p`) is in fact a cell but is not exported, and consider strengthening the existential to `o.2 = P.height` and outside the cone.

**B4. MoveKinds table cell M5 sweep: "so company can raise".**
Replace "so" by "and" (lone raise is company = ∅; `mvRise_sweep_canRaise` is a separate result with an actual neighbour).

**B5. MoveKinds table: hull bracket sits in the tent column.**
The hull is not the tent. Move `mvToward_hull_gap_bracket` out of the tent cell into a labelled note ("hull, as the library's witness rule").

**B6. `lawTraj_exchange_cutoff` and E3 header: the link to `margin` is by inspection.**
The theorem is about the exchange function at π = `(S (s+1)).pi` with arbitrary vectors a, a'. Fix, one line: "This is the exchange term evaluated with the gates the moment's decisions use (`newPi`); that `margin` uses exactly this term is by inspection of `margin`."

**B7. CandidateLawFacts E5 header: "with mirror-symmetric data, direction comes only from χ."**
Necessity is proved in general (via `lawTraj_flow_zero`, under its stated hypotheses); sufficiency by one example, one moment, N = 4, non-default θ = 1, R = 0, κ = 0. Also say that `LawParams.refl` leaves wf, wb unchanged (a true mirror would swap them), which is why `e5_symmetric_data` is `rfl`. Fix: "Zero flow at χ = 0 (all symmetric data) and nonzero flow in one χ = 1/2 example (θ = 1, R = 0, no order coupling; not the defaults other than wf, wb)".

### Notes

**N1. WedgeLorentz L55: "so the light-cone order is an object the library already has"** leans toward P-L. `precedes_iff_reach` is the identity of two inequalities, one defined from the other. Say "restates the library's `Reach`; `Precedes` was defined to match it".

**N2. `trichotomy'` has no `OnOut` hypothesis and a redundant `0 ≤ sep p * sep q`.** The docstring says "for any OnOut pair". Say "for any two points (the content is order logic on L and σσ; the geometry is in `surface_left/right` and §9)".

**N3. WedgeLorentz and the coded law.** My earlier N3 asked to say that none of this concerns the coded law (its links use window overlap, not ≼). Not added. One line in the status paragraph.

**N4. `lawTraj_exists`/`lawTraj_unique`** prove the encoding is a well-founded recursion for any parameters. Header E2 says "every parameter set has exactly one trajectory". Add: "(causality of the encoding; not determinism of the law at finite β)".

**N5. `highCell` example (`tent_move_never_raises_example`)** is one cell, one moment, and also needs Y finite with p, q ∉ Y; `sector_slide_never_raises` needs neither. Say so in the E3 comment so the two do not read as the same strength.

**N6. MoveKinds header L52: "company never raises" is for union-rule drawings.** Add "(tent, sector, sweep; the hull is not a union rule and is not covered)".

**N7. `downPl'`** (MoveKinds L968): add ADDED to its docstring.

**N8. `lawTraj_invariants`**: state in the docstring that the activity is real-valued in [0,1] (the code's {0,1} is a special case) and that the nonneg-amplitude hypothesis is not enforced by the code; already partly in L933-935, repeat on the theorem.

## Adversarial cases tried

- A deliberately bad gate: `badGate` still excluded; `exchange_indep_of_unpersuadable_adm` demands `AdmissibleGate`, whose `nonneg` kills it. Held.
- A bad input for the M4 reading: two distinct cells at nearby places, one turned: not covered by `mvTurn_half_raises` (B2).
- A non-cell neighbour in the can-raise statements: statements admit any slab point (B3); by hand, `o` inside the cone cannot satisfy the strict inequality, and `o` at height 1 outside the axis is not excluded by the statement (not a cell).
- Negative outside amplitude: `lawTraj_invariants` requires `hext`; `piStep_neg_excitation_escapes` shows the need. Held.
- Python flag search for isolation (B1): found a setting the Lean header denies.
- Default χ and wf, wb in `chiral_flow_nonzero`: matches the code (1.5, 0.5).
- Surface cell in WedgeLorentz E2/E3: `wedge_subset_iff` second argument `OnOut` and first `OutBelow`; with q on the surface the right side is `Δ ≤ −α_p < 0`, false, and `wedge p ⊆ ∅` is false since `wedge p` is nonempty (`OutBelow.wedge_nonempty`). Consistent.

## Not checked

- Any proof term or tactic script; build and axiom reports (the lead's).
- `ConeDynamics.lean` beyond its use here (`Cell`, `move`, `applyRates`, `witnessCell`); `witnessCell` values (depth 1/2, distance 1) taken from the docstring.
- The library lemmas the MoveKinds proofs call (`*_replace_covered`, `*_neighbourSeparates`, `volume_pos_near`, `sector_gap_towardA`, `hull_gap_towardA_bracket`, `interior_share_relDep`); I read their statements only where quoted above.
- `cone_3d_law.py`'s `ConeField` overrides (exchange, `lit_neighbours`) and `clock_gate.py`; the exogenous-π probe used `IntegratedField` only, one parameter setting, 20 steps.
- Float versus real behaviour; finite β (not modelled).
- Whether the library's `Reach` carries the meaning the header attributes to it.
- The AUDIT-REPORT and UNIFIED text beyond Theorem C(b), which I compared line for line with `theoremC_b` (it matches).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The four untracked modules over `5b95917`. The fixes are in the modules as first committed in `63f68478` (the same push as `6860954c`), and in `RESULTS.md` ("The provers applied all of them … The post-review edits have not themselves been reviewed"). This recheck is that review.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| B1. E4 "no configuration … isolates" | closed | `CandidateLawFacts.lean` lines 1234–1238 confine the claim to "that endogenous-π law" and add "With exogenous π (`pi_law=None`) and `register_unpersuadable=False` the Python does isolate a π = 0 cell (reviewer's run, 2026-11-10); that branch is not modelled here". |
| B2. M4 coincident cells | closed | `MoveKinds.lean` lines 120–123 and 1287–1288 say `{p, p} = {p}`, and that the result reads as a turn only if two cells may sit at one point. RESULTS reports a turn-away witness with two distinct cells added. |
| B3. Neighbour not shown a cell | closed, by stronger theorems | `tent_move_raises_beside_neighbour` (`LevelMotionFacts.lean` line 838) now gives `nb.Outside ∧ nb.height < 1 ∧ nb.height = 1 - c.depth ∧ …`. `mvRise_sweep_canRaise` (`MoveKinds.lean` line 1560) gives `IsCell (tiltNb …)` at P's height and direction. |
| B4. "so company can raise" | closed | Now "and company can raise, beside a proved cell". |
| B5. Hull in the tent column | closed | Moved to a labelled note: "Hull (a different drawing, the library's witness rule only; not the tent)". |
| B6. Exchange cut-off tied to `margin` by inspection | closed, by a stronger theorem | `lawTraj_margin_eq` (line 1218) is added next to `lawTraj_exchange_cutoff`. |
| B7. E5 "direction comes only from χ" | closed | Lines 1280–1290: necessity is general and sufficiency is one example, with every non-default parameter listed, and `LawParams.refl` "leaves wf, wb unchanged (a true mirror … would swap them)". |
| N1 to N8 | closed | N1: `precedes_iff_reach` "restates the library's `Reach`". N2: "For any two points (no `OnOut` …)". N3: "Nothing in this module concerns the coded candidate law". N4: "causality of the encoding … not determinism". N5: "one cell, one moment; weaker than the E2 slide theorems". N6: "the hull is not a union rule and is not covered". N7: `downPl'` is now labelled ADDED. N8: the activity is real-valued, and the amplitude hypothesis is "NOT enforced by the code". |

Bookkeeping, not a finding: the line in `RESULTS.md` "The post-review edits have not themselves been reviewed" is stale with this recheck.

RECHECK: 0 open
