# W4 attack: C14 "What circulation requires: locked rays and a handed law"

**Status: PROPOSED research audit. Nothing here is Obelisk theory** (CANON §0 rule 1). This attack reviews the dossier `deep-pass/W3/C14.md` and the Lean file `lean-test/Obelisk/Deep/F6.lean`. Neither file was edited. Audit Lean: `lean-test/Obelisk/Deep/W4C14Attack.lean` (new file, 5 theorems, 0 sorry, standard axioms, EXIT_STATUS=0).

**Verdict: REPAIRABLE. Score after attack: 4/10** (down from a strong W3 self-assessment).

The mathematics is correct and the Lean is clean. But:
- every theorem is known mathematics under a new name;
- the Curie half has no content under current rulings (period 1);
- one headline consequence ("finite agents cannot have every turn as a symmetry") does not follow from the definitions as written;
- the χ reading ("input reaches output through global") is overstated;
- both empirical hypotheses HY-C14b and HY-C14a are already in the literature, or follow from the theorem.

---

## 1. Lean audit

| Check | Result |
|---|---|
| Re-run `leancheck.sh Obelisk/Deep/F6.lean` | **EXIT_STATUS=0**. Only deprecation (`if_neg`) and unused-section-variable linter warnings. |
| `sorry` | **0** (grep of the file: none) |
| `#print axioms` (27 lines) | all `[propext, Classical.choice, Quot.sound]` |
| `axiom` declarations | none |
| Approved files touched | none; only `Placement.on_ray`, `globalDir`…`inputDir` are used |

**Do the statements say what the dossier claims?** Mostly yes, with these gaps:

1. **T4 (`totalTurn_linearIsometry`)** proves only the disjunction "= or = −". The dossier says "+ for turns, − for mirrors". That correspondence holds only through the separate lemmas `totalTurn_mul_left` and `totalTurn_reflect`. Minor.
2. **"At least three locked rays"** (the plain summary and §2.4). `three_le_card_of_posSpans` counts *indices* (contents), not distinct ray directions. Two contents can share a ray. The distinct-ray version follows by applying the theorem to `s.image u`, but it is not stated. Minor; repair by stating it.
3. **`finite_turn_symmetries` vs. its reading.** The Lean theorem proves that `{c | c·U ⊆ U}` is finite for a finite set U of complex numbers. The dossier reads it as "a law acting on a finite agent can never commute with every turn; its symmetry group is finite". **That reading does not follow from C14's own definition of a symmetry (ADDED-5, D13).** ADDED-5 lets R be any surjective isometry of configurations that commutes with F and satisfies `v(Rx) = c·v(x)`. Nothing forces R to permute contents, so nothing forces `c·U ⊆ U`.
   - **Counterexample, proved:** `W4C14Attack.continuous_turn_symmetry_four_poles`. Every point of the plane is a non-negative mix of the four pole rays (`every_point_mix_of_poles`). Take configurations X = ℂ, each read as four-pole weights; the law z ↦ z/2; and v = id. Then every turn z ↦ a·z (|a| = 1) is a surjective isometry that commutes with the law and is equivariant on v. So a "finite agent" with four locked rays has a law with the whole circle of turn symmetries.
   - The claim needs an **unlabelled assumption: symmetries act by permuting contents, and so they map the ray set into itself.** This voids the dossier's consequence "for finite agents, handed = cyclic symmetry" and item (iv) of §2.4 as stated.
4. **`curie_circulation` under current rulings.** S48 rules only a *reference state* (period 1). For a fixed point the total turn is 0 for every law, every symmetry and every aggregate direction: `W4C14Attack.refState_no_turn`, proved. So T13 has content only for period > 1, which needs E1/Q1. QUESTIONS.md shows Q1 is still unanswered. The dossier says this, but the plain summary ("such a cycle needs a handed law") and the consequences list present it unconditionally.
5. **`records_lower_bound`** is a property of the ADDED principal-argument sum for *any* sequence: `W4C14Attack.records_bound_any_sequence` shows |totalTurn| < pπ under SmallSteps alone. It carries no information about systems. It is the usual sampling condition for discrete winding.

**Satisfiability (non-vacuity).**
- **Geometric half:** satisfiable with a non-zero turn (`fourPole_*` plus the `example`). Good.
- **`curie_circulation` (p > 1):** no model with a mirror-symmetric law and a unique attracting cycle of period > 1 is given, so the theorem's hypotheses are only checked at p = 1, where the result is trivial (see 4). The hypotheses can be satisfied (e.g. `constLaw` with p = 1). A period-2 model would be easy to add, e.g. z ↦ −z̄ on a two-point attracting cycle {i, −i}. It is not there.
- **`handed_*` model:** configuration space ℤ. The metric "attracting" condition is vacuous on ℤ: the ε = 1/2 ball is a single point. Non-vacuity holds only in a degenerate sense. Also, `handedDir` is **not built from a `Placement`**, so no model satisfies A10 and the dynamical half at once. The combined statement §2.4 is never formalized or modelled as one theorem.
- **The "mirror candidate" `example`** checks one map at one point. Absence of any mirror symmetry follows anyway, by contradiction with `curie_circulation` (a mirror R would force total turn 0, but the model's total turn is 2π), so this is cosmetic.
- **`curie_reference_IO/GL/turn`:** satisfiable (constLaw; and the z ↦ z/2 model above for the turn case).

**`lean_audit`:** rebuilt OK, 0 sorry, axioms OK, hypotheses satisfiable. The statements match the Lean, **except** for the interpretive claims attached to `finite_turn_symmetries` (false as read), "three locked rays" (contents, not rays) and T13's unconditional phrasing.

---

## 2. Ruling conflicts

| # | Conflict | Severity |
|---|---|---|
| R1 | **S48 / Q1.** The headline symmetry result and the "endogenous cycles" consequences are about attracting cycles of period > 1, which S48 does not admit (Q1 unanswered). Under S48 as ruled, `refState_no_turn` makes T13 trivial. The plain summary must make the whole Curie half conditional on E1. | moderate (labelled in the body, not in the summary or consequences) |
| R2 | **CANON §0 rule 5 and §8 ("None is selected merely to complete this account").** `open_items_closed` lists "measurement: χ and winding readable from records … closed". This proposes a measurement (sample the aggregate direction at more than 2|m| moments per cycle; sum the principal arguments). As a labelled candidate that is fine. As "closing" the open measurement item it is not. It also differs from the State Law's two-record reading (S44 G16). It is a separate quantity, not a reading, and that must be said. | moderate |
| R3 | **S27 (governing dynamics unselected).** D11 says "every theorem holds for any F". But F is an *autonomous, deterministic self-map of configurations*, and the configuration space is a *metric space* on which R is an isometry. Both are structural choices about the governing dynamics and about the state space. Moment-dependent, stochastic or history-dependent laws are excluded. These are not labelled ADDED (see H1, H2). | moderate |
| R4 | **S49 "placement, not a claim of independence".** Reading Re v as "global−local lean" and Im v as "output−input lean" (T14a/b) splits direction into two components. The dossier disclaims independence, but the T14 conclusions are stated as component leans. Acceptable only as coordinate statements. | low |
| R5 | **S28 item 2 (instance ≠ state).** "Records" are used for the aggregate direction at each moment of state. Equating them needs accurate records (G13: record accuracy is each application's matter). | low |
| R6 | **S41.** No conflict: nothing computes A. **S40:** untouched. **Drawing rule:** §2.6 conditions on the shadow rule (E3), labelled open; no conflict. | none |

The candidate does not secretly select a driving law, normalization or drawing rule as theory. It does select a **measurement** (R2) and a **class of law** (R3) without labelling them.

---

## 3. Hidden laws or assumptions not labelled ADDED

- **H1.** The governing dynamics are an autonomous deterministic step map F : X → X on a configuration space X (first-order and Markov in the configuration). Not in ADDED-1…7.
- **H2.** The configurations carry a metric; "attracting" and "symmetry" (isometry) depend on it. No ruling supplies a metric on states. ADDED-4/5 mention "metric definition" and "isometry" but not the choice of metric as an assumption.
- **H3.** Symmetries act by **permuting contents**, so they map the finite ray set into itself. This is needed for the "finite agents ⇒ finite symmetry group / handed = cyclic" consequence. It is unlabelled, and without it the consequence is false (`continuous_turn_symmetry_four_poles`).
- **H4.** The aggregate direction is a function of the configuration alone (`v : X → ℂ`), and the **weights are equivariant** under R. The gloss "results hold for every choice of weights" is true for the geometric half only. The symmetry half needs weights compatible with R: a mirror-symmetric law with asymmetric weights escapes T13.
- **H5.** Global uniqueness of the attracting cycle over all of X. S48's agent attractor is about the agent's pattern, not the whole configuration space. ADDED-4 names uniqueness but not this scope change.
- **H6.** Agent configuration vs. system configuration. F acts on X; x_g(s) is the agent's part. How the agent's attractor relates to F's attractor is not stated.

---

## 4. Language

- **"feedback"** does not appear (grep). Good.
- **"input reaches output through global / local"** (D9, §2.4, §4) reads the input/output pair as a *flow from input to output*. That is exactly the borrowing S48's "feedback" rule warns against. It is also one-sided: χ = +1 equally means "output reaches input through local". Replace it with a neutral orientation statement: "χ = +1: the aggregate direction turns in the order global → output → local → input."
- **"Seeing m turns"** (T11b): an observer verb. Use "Registering m turns in the sampled directions needs…".
- **"Curie-type"**, **"handed"**: physics vocabulary used as the source's own words. Acceptable.
- **"agent"**: as ruled (S48). **"relay"**: geometric; acceptable.
- **Overstatement.** "the first quantity distinguishing input from output beyond labels". χ flips under the global/local mirror too (`W4C14Attack.chi_reflect_GL`, proved). So χ is the **orientation of the placement**. It singles out input/output no more than global/local, and its sign is fixed entirely by the ruled cyclic order of the labels (S49), which is itself a labelling choice of orientation. So χ is a relabelling of orientation, not a new input/output role. The dossier half-concedes this in §2.5 ("orientation … is exactly the extra datum").

---

## 5. Triviality

**Largely a known result under new names.** Item by item:

- **T1, T3–T5, T11b:** the discrete winding number of a sampled loop, with the standard step < π condition.
- **T8/T9:** a loop in a closed half-plane through the origin has winding 0, plus "the conic hull of vectors in a closed half-plane stays in it". Together this is Gordan's alternative / Davis positive spanning, in contrapositive form. **T10:** four_sides is PosSpans instantiated at a = ±1, ±i. **T11:** the n + 1 lower bound for positive spanning (Davis 1954), at n = 2.
- **T7** (aggregate in the conic hull) and "circulation is never content carried around the axis" are **restatements of A10** plus the ADDED definition of the aggregate as a non-negative sum. Content cannot move its ray by A10, so its expressions cannot carry direction around. That is a tautology under A10.
- **D3**, "radial vs turnover", is a definitional split.
- **T12a, T13, T14:** Curie's principle / the H/K theorem special case: an equivariant map sends attractors to attractors, so a unique attractor is invariant, so an orientation-reversing element in H forces winding 0. **T14a–c** are one-line consequences of Rx = x.
- **T15:** SO(2) has index 2 in O(2).
- **T16:** a finite set has finitely many multiplicative self-maps; and its interpretation is defective (§1 item 3).

The dossier admits most of this. The only genuinely theory-specific step is "A10 + non-negative aggregate ⇒ the aggregate lives in the conic hull of the content rays". That step is immediate. **is_trivial = true** in the sense of the bar's test 5 ("not a known law relabelled"): every theorem is a known law relabelled. What remains is a correct, useful *reading* of S34's internal-motion item, not a new result.

---

## 6. Prior art (7 web searches of 10)

| Source | Verified | Overlap |
|---|---|---|
| Wioland, Woodhouse, Dunkel, Kessler & Goldstein, PRL 110, 268102 (2013), arXiv 1304.2875 | **verified** (abstract and summary): clockwise and counter-clockwise spiral vortices occur **with equal probability** in symmetric drops | **HY-C14b's central prediction (χ = ±1 equally often in a mirror-symmetric system) is already reported** in the test system the dossier itself names. The dossier cites the paper only as a "test bed", missing that it already contains the result. |
| Beppu, Izri, Sano, et al., "Edge current and pairing order transition in chiral bacterial vortices", arXiv 2002.01247 (2020; published version reports ~95% CCW, N = 145) | **verified** (abstract and summary) | **HY-C14b's second half** ("same χ in nearly every start ⇒ measurable mirror asymmetry in the law") is already shown: achiral wells, chiral swimmers plus top/bottom surface asymmetry give a strongly biased rotation sense, with the mechanism identified. |
| Simulations of biased chiral swimmers in drops, arXiv 2312.03158 (2023) | verified (abstract) | The swimmer chirality sets the rotation sense: handed law ⇒ biased χ. Known. |
| Buono & Golubitsky (2001), the H/K theorem (via arXiv 1311.4808, 1503.05118, 2112.15415) | verified via secondary sources | T13 is a special case (the dossier concedes this). |
| Golubitsky & Roberts (1987), O(2) Hopf: left/right travelling (rotating) waves as a mirror pair; standing waves as superpositions (the Golubitsky reprint degenerate_hopf_O2_87; arXiv 1908.00905 user guide) | **verified** (the pairing of oppositely rotating waves is confirmed) | **T12b (mirror pairs) is exactly the textbook pairing.** The dossier marked this pairing "not confirmed"; it is now confirmed, and it is not new. |
| Schenker & Swift, "Observing the symmetry of attractors", Physica D (1998), chao-dyn/9706009 | verified (abstract) | Equivariant maps send attractors to attractors; a unique attractor has the full symmetry (Curie-type). Covers T12a/T14. |
| Davis, "Theory of positive linear dependence", Amer. J. Math. 76 (1954) 733–746; McKinney, Trans. AMS 103 (1962); arXiv 2003.07023 | verified via secondary sources | T11 is the m + 1 lower bound; T9/T10 are the half-plane characterization. |
| Discrete winding number by summing principal arguments with steps < π (standard computational geometry, e.g. arXiv 2309.03822 on winding-angle summation) | partially verified (the summation method is confirmed; the exact step criterion is standard but not found stated) | T1, T11b. |

**Net:** HY-C14b is **not a new prediction**. It is already confirmed (equal senses: Wioland 2013) and already explained in its biased form (Beppu 2020). HY-C14a is a theorem-backed consistency check of an application's A10 mapping, not an empirical test of anything new. HY-C14c (zero lean at a mirror-blind unique reference) is Curie's principle; it is falsifiable only as a test of whether the law is really symmetric.

---

## 7. Required repairs

1. **State H1–H6 as ADDED.** In particular: an autonomous deterministic step map; a metric on configurations; symmetries that permute contents; R-equivariant weights; global uniqueness of the attracting cycle.
2. **Withdraw or restate the T16 consequence.** "Finite agents have finite symmetry groups; handed = cyclic" holds **only** under "symmetries act by permuting contents". Without that assumption it is false (`W4C14Attack.continuous_turn_symmetry_four_poles`). Formalize the content-permutation version if it is kept.
3. **Make the Curie half explicitly conditional on E1/Q1** in the plain summary, the theorems list and the consequences. Under S48 as ruled (period 1), circulation of a reference is impossible for every law (`refState_no_turn`), so T13 adds nothing there.
4. **Rephrase χ neutrally:** "turns in the order global → output → local → input". Drop "input reaches output" (flow semantics borrowed from the input/output words, the same concern as S48's feedback rule). Drop "first quantity distinguishing input from output". χ is the placement's orientation and flips under either mirror (`chi_reflect_GL`).
5. **Relabel the measurement as a candidate:** "χ and winding readable from records" is a PROPOSED measurement, not a closure of the open measurement item. Say it is not a State Law reading.
6. **State "at least three distinct rays"** by applying `three_le_card_of_posSpans` to the image set, or reword as "three contents".
7. **Add a period > 1 non-vacuity model** for `curie_circulation` (a mirror-symmetric law with a unique attracting 2-cycle and zero turn). Add one model satisfying the `Placement` (A10) and the dynamical hypotheses together, so §2.4 is shown to be consistent as a whole.
8. **Correct the prior-art table:**
   - mark T12b's pairing as confirmed known (O(2) Hopf);
   - cite Wioland 2013's equal-probability result and Beppu 2020's 95% bias as **prior confirmations** of HY-C14b;
   - drop HY-C14b's claim to novelty, or sharpen it to something not already reported (e.g. a quantitative relation between a measured mirror-asymmetry parameter of the law and the χ bias).
9. **Downgrade the self-assessment.** It is a correct consolidation and reading of S34's internal-motion item, not a candidate for the breakthrough bar. It fails test 5 (new) and, for the symmetry half, test 4 (testable *and new*).

---

## 8. Score

| Test (CANON §1) | Result |
|---|---|
| 1 Fits | mostly; unlabelled structural ADDEDs (H1–H6); conditional on Q1 |
| 2 Moves the theory | weakly: exact necessary conditions for S34's "directional circulation", all elementary |
| 3 General | yes, after the χ rewording |
| 4 Testable | the hypotheses are falsifiable but already tested in the literature |
| 5 New | **fails**: every theorem is known (Davis/Gordan, discrete winding, Curie/H-K, O(2) Hopf pairs, index 2) |

**4/10 after attack. Verdict: repairable.** It is worth keeping as a PROPOSED, labelled consolidation of what A10 implies for circulation. It is not a breakthrough.
