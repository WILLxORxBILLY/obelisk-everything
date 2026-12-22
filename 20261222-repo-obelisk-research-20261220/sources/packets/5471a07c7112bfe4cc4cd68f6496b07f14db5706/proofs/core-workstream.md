# Independent central mathematical workstream

This workstream proves the bounded three-layer scalar chain and tagged reporting interface, proves an explicit operativity/adoption compatibility restriction, and constructs a coupled nontrivial three-layer/3D-cone example. The evolution law used in that example is explicitly additional. Neither the code nor this report claims whole-model completion, a canonical L2 statistic, an empirical decay law, or identification of L3 with a geometric derivative.

The source gate supplied by the parent and independently hash-checked before work was MODEL.md SHA256 `016f331f4b2c20fe40840e36fa4e6dcb810b21af09c10274ca0837a677dc258c` and SOURCE_CONTRACT.md SHA256 `5d847b22220d34d23ada0aa4801836fd5209fdc84048ecb5a222c618c1aa7295`. Source interpretation remains the separate source reviewer's responsibility; this is a substantive mathematical workstream rather than the final adversarial reviewer.

## Exact formal scope

`ThreeLayerCore.lean` defines L2 as reals in[0,1], L3 as reals in[-1,1], and V(a,d)=a*d. These are scalar readouts within the declared family, not replacement definitions for retained distributional L2 or the law component of L3. Context holds one axiom identity and an uninterpreted receptor-tenet predicate. Operative is existence of a tenet-bearing receptor; Boolean L1 reflects that proposition. `identity_immutable` proves a history parameterized by one fixed A retains A at every pair of times. No theorem turns Tenet into awareness, truth or physical existence. Classical noncomputable decision is mathematical typing, not an executable Tenet detector.

Report is a disjoint union: absent(reason), inoperative(A), unsigned(A,reason), measured(A,L2,L3,causes). Numeric extraction returns Some(V) only for measured. The report function checks presence, operativity and both evidence/readout options. It never multiplies L1=0 into numerical0. Missing dynamics remains unavailable even at L2=0. The original L2/L3 numerical inputs remain visible, so the zero-factor theorem distinguishes either zero factor; historical breach/finish/no-signal cause annotation is not automatically detected by this core.

Adoption2 retains participant indexing, bounded scores, co-adoption of two discrete belief labels, and a relation on participants. `weightedReadout` is a deliberately selected candidate readout and leaves the record intact. Its proof does not select the mean for every application. It does not claim this finite representation covers arbitrary continuous populations or identifies a causal mechanism from marginals.

## Quantified core claims and arguments

For every a∈[0,1],d∈[-1,1], -1≤ad≤1: multiplying d≥-1 and d≤1 by a≥0 yields -a≤ad≤a, and a≤1 supplies the bound. The absolute-value theorem is the same interval assertion. For every a>0, multiplication preserves positive/negative/zero signs. Product0 iff at least one factor0. For every fixed d<0 and a<b, bd<ad because negative multiplication reverses strict order. `product_bounds`, `product_abs_bound`, `positive_adoption_sign`, `measured_zero_causes`, and `stronger_adoption_more_negative` prove these statements over Real in the Lean kernel. More negative V has not yet said anything about the gap.

For every two-person record D and weight0≤w≤1, M=w*a0+(1-w)*a1 lies in[0,1]. Now add exactly these assumptions: receptors are those same two measured people; both weights are strictly positive (0<w<1); Tenet(i) iff score(i)>0. If operative, an observed tenet-bearing person has positive score. Its positive weighted contribution plus the other's nonnegative contribution gives M>0. Thus the conjunction operative and M=0 is impossible. This is `operative_implies_positive_weighted_mean` and `operative_zero_bridge_incompatible`; it is an obstruction to this added bridge, not a blanket prohibition of operative zero with other samplings/readouts or a refutation of historical fidelity breach0.

The concrete record has scores1,0, co-adoption matrix identity, and relation i≠j. A context with Tenet(i) iff i=0 is operative; one with Tenet false everywhere is inoperative; both retain the string identity fixed A. Equal weighting gives1/2; weighting3/4 gives3/4. High adoption3/4 with L3±1/2 yields V±3/8. The independent finite witness confirms this is not a universal interface with impossible activity premises.

## Declared dynamics and actual geometric composition

`ThreeLayerDynamics.lean` imports both the central core and the byte-identical recompiled prior `ConeCertificate.lean`. It selects the discrete law

    q_next = q * (1 - V/2), q>0.

This is an editor-added constitutive transition in normalized dimensionless-clearance/time-step units. It is not derived from cone geometry or source wording. In particular L3 is not identified with the normalized realized geometric rate for all states. At L2=0 this law keeps q fixed even if L3 is negative; `zero_adoption_stationary_despite_negative_dynamics` proves that limitation explicitly. `positive_adoption_dynamics_direction` requires L2>0 to transfer L3's sign to growth/decay.

Since -1≤V≤1, the multiplier lies in[1/2,3/2], so positive q stays positive after every step. Induction proves positivity for every finite list of typed readouts, with no hidden empty-state assumption. Expanding q_next-q=-qV/2 gives contraction iff V>0, expansion iff V<0, and equality iff V=0. For fixed q>0,d<0 and a<b, negative product monotonicity gives q_next(b)>q_next(a); this is the conditional matched-state `stronger_adoption_faster_decay_in_selected_law`, not a claim that arbitrary actual schools obey that transition.

Use the actual fixed unit circular cone K and interior center c from the old certificate. Set scale=1+q and auxiliary geometric gap coneGap(q)=LebesgueVolume((c+(1+q)(K-c))\\K). Because q>0, the old theorem's exact hypotheses scale>1 hold. The old source proves K compact, convex, positive-volume, center interior, strict enclosure and boundary disjointness. Its cubic formula and strict scale monotonicity give positive gap and the same strict contraction/expansion directions. No abstract ball replaces the cone. Every finite update leaves the scaffold boundary disjoint from K.

`simultaneous_three_layer_cone_witness` combines the same fixed A, operative and inoperative states, the retained adoption record read out as3/4, measured chain values±3/8, unavailable inoperative result, and actual3D cone-gap inequalities. From q0=1 the positive-L3 branch gives q1=13/16, the negative-L3 branch q1=19/16. The theorem proves

    0 < coneGap(13/16) < coneGap(1) < coneGap(19/16).

These are two permitted transitions from the same matched initial state, not a claimed observed time series. The parent may compose this with separate compatibility/resolution/effort interfaces under their stated bridges. This witness does not independently prove every semantic mapping or a physical energy account.

Separately `normalized_rate_abs_lt_one` proves |r/(r0+|r|)|<1 for every real r and positive r0, with a signed-bound corollary. Its physical interpretation requires r0 and r to share rate units. This separate normalization lemma does not redefine L3 or impose this observation bridge on the discrete law above.

## Exact reuse match

Copied source `ConeCertificate.lean` SHA256 `e3b569c2b4d8f78a4fcfd2e07f4820aeb145aba4c798e42cad61c9d68e5a18c4` is byte-identical to old workstreams/21-cone-certificate/ConeCertificate.lean. It was recompiled in this workstream's temporary directory. Reused functions have unchanged Euclidean real3D and Lebesgue-volume interfaces, unchanged fixed unit cone and interior center, and scale1+q>1 proved from the new central transition. No previous compiler run is counted as this run. The old cone source does not prove the general πR²H/3 formula, uniquely optimal geometry, semantic placement, energy density, or L1/L2/L3 behavior.

The original vacuous state-independent activity certificate is not imported. This workstream's operative state has an explicit receptor witness, and the selected dynamics has explicit positive starting state and signed moves. The old vacuity diagnosis remains diagnostic history in the parent package.

## Executed verification

Actual compilation commands and stdout are in `ThreeLayerCore-compile.json`, `ConeCertificate-compile.json`, `ThreeLayerDynamics-compile.json`. `compile.py` reproduces direct compiler calls using `env.json`, sending generated .olean files to this temporary work directory. Command used:

    python /tmp/obelisk425-core/compile.py ThreeLayerCore ConeCertificate ThreeLayerDynamics

The individual commands in the retained records were actually executed as separate invocations during development; the combined spelling runs the same declared sequence. Parent delivery must rerun its own clean-archive commands after integrating final files.

`proof-integrity.json` checks actual source hashes against successful compile records, parses every printed dependency report, and records compiler binary hash, mathlib commit and all transitive dependency revisions. Final sources expose54 dependency reports (22 core,17 reused cone,15 dynamics); these are report counts, not independent discoveries or whole-model obligations. Each uses only propext, Classical.choice, Quot.sound, or no axioms. There is no project axiom, sorry/admit, native_decide, unsafe/run_tac, or kernel bypass. The check source scan is a diagnostic suited to these inspected sources, not a general Lean security proof.

The first core compile exited1 due to one obsolete lemma name, two finite-index tactic normalization issues and required noncomputable markings. The log is retained as `compile-1.txt`; it was not positive proof evidence. The first dynamics compile exited1 solely for required noncomputable markings, retained as `dynamics-initial-failure.json`. Corrected source runs exited0. An initial integrity regex mistakenly matched the word axiom in a string literal; stripping string literals corrected the scanner without changing mathematical claims. The final actual integrity command was `python /tmp/obelisk425-core/integrity.py`, exit0. Existing cone style/deprecation warnings are retained; no warning was suppressed.

## Remaining boundaries

No theorem here resolves the author's T3 zero semantics, apex loss choice, real semantic measurements, historical instruments, adoption readout selection, physical-input bridge, or empirical hypotheses. Stronger adoption causing faster geometric decay is a proved consequence only in the selected transition law; the algebraic product theorem itself is unconditional within the bounded readout interface. Source-fidelity review and separate final mathematical adversarial review must inspect the integrated final hashes. All original exports and global environments were left unchanged; source files and checks belong in the new package, while toolchains, caches and .olean products must remain outside its source archive.
