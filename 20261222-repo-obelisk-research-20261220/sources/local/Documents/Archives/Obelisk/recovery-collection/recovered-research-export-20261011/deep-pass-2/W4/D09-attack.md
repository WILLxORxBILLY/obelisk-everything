# D09 attack (wave 4): the cross-axiom frame and the joint-opposition capacity law

Status: PROPOSED review material. It is not Obelisk theory. The attacker did not build D09.

- Inputs read: CANON.md in full; `W3/D09.md`; `lean-test/Obelisk/Deep2/G7.lean`; signatures in `Deep/Breakthrough.lean`.
- Scratch Lean: `lean-test/Obelisk/Deep2/D09Attack.lean`. It builds with exit 0, has no sorry, and uses only the axioms propext, Classical.choice and Quot.sound.
- Web searches: 5 of 10 used. All were public mathematics queries. None named Obelisk, Canonicle, Hermes or Will.

**Verdict: REPAIRABLE. Score after attack: 4/10 (the dossier gave itself 6).**

---

## 1. Lean audit

| Check | Result |
|---|---|
| Rebuild (`leancheck.sh Obelisk/Deep2/G7.lean`) | EXIT_STATUS=0 |
| `sorry` count | 0 |
| `#print axioms` (21 lines) | Only propext, Classical.choice and Quot.sound. `check11` and `check43` use `decide +kernel` and need only propext and Quot.sound. There is no `ofReduceBool`. |
| Do the statements match the dossier? | Yes, for every item marked "proved". The table below lists the gaps. |
| Are the hypotheses satisfiable? | Yes. `tri_opp`, `joint_capacity_two` and `joint_capacity_three` are explicit models. `Rel := fun _ _ => True` satisfies `hRel`. A witness is easy to produce, for example two records whose rays differ. Nothing is vacuous. |

Gaps between the headline and what Lean actually proves:

1. **The headline law N(m) = (2·4^m+1)/3 is not in Lean.** Lean proves only the pigeonhole bound N(m) ≤ 4^m.
   - So Lean establishes N(1) = 3 exactly, 11 ≤ N(2) ≤ 16 and 43 ≤ N(3) ≤ 64.
   - The upper law T11, the lower law T12 for every m, and the resolution law T14 are paper-only. The dossier says this honestly.
2. **I re-checked the paper proofs.**
   - The averaging argument in §3.1 is correct. Each opposed pair in space m is separated by at least 90° + δ. Members of a half-open arc of length 90° + δ′ are therefore not opposed there, and averaging gives N(90° + δ′) ≤ 360°·N(m−1). Since δ′ > 0, N ≤ 4N(m−1) − 1.
   - I checked the cyclic code independently by computer, using exact integers, for every m ≤ 10 (N up to 699,051). There were no failures.
   - The digit proof in §3.2 reads as correct; I did not formalise it.
3. **`sameA_not_determined` is a tautology.** Its witness is `fun _ => P`. The dossier labels it "near-tautological".
4. **`opp_relabel` and `opp_towardA` follow directly** from the invariance of the inner product under isometries and from the bilinearity of `pair`. `towardA` with a large factor can leave the slab, and the theorem does not exclude this. That does not matter for the claim, but the "slide along lines through A" picture is not confined to the theory's region.

---

## 2. Ruling conflicts and tensions

**R1. The HY-D09a falsifier reads an undeclared count of A from expressions (S41; §1 [C02]).**
- The falsifier says a larger opposed set would show that "the system uses more spaces than were declared". That treats an opposition pattern among expressions as evidence of how many A are present.
- This is an automatic identification or operativity detector, which §1 [C02] excludes: "The record does not supply an automatic identification or operativity detector." It also leans against S41, under which nothing may compute an A from states, expressions or records.
- The §4 safety paragraph ("never compute, rank, name or select an A") contradicts this falsifier sentence. The sentence must go.

**R2. HY-D09b treats an experiment's set-point as A (the retained statement from S34/C19).**
- The system kinds are "set-point-controlled plants with logged set-point changes", read as reference changes.
- The retained theory says: "A fixed reference for an experiment and the general rule that a mapped space has an invariant operative axiom are different scopes."
- So mapping a set-point change to an A change is an unlabelled ADDED application mapping, and it crosses that scope line.

**R3. The cylinder candidate is used as a confinement of expressions (S45/G11). This is not in the ADDED list.**
- S45: the cylinder is "the first candidate normalization and a chosen cutoff. It is not theory."
- The resolution law (T14), the plain-text claim "full capacity needs expressions at or near A's level", the claim "at the material end inside the cylinder, nothing opposes", and the "inside the cylinder" clauses of T9 and T10 all treat it as a bound on where expressions may sit.
- That is a second use of the cylinder, which no ruling supplies. The dossier's ADDED list (§5) does not name it.
- **Lean counterexample (D09Attack.lean, `joint_capacity_two_base`):** the same eleven-content code is realised at height 0 (the material end), with every place outside the cone. So N(2) ≥ 11 at the material end.
  - Under the theory as ruled, which has no cylinder, capacity does not depend on height at all.
  - The only real parameter is relative reach R = ‖x‖/(1 − h), which D2 already contains.
  - "Full capacity needs A's level" is an artefact of the cutoff.
  - "At the material end inside the cylinder nothing opposes" restates the ruled `cone_not_opp`: at h = 0, the cylinder disk is the cone's base disk.

**R4. The "frame-free" selling point conflicts with S49/G29.**
- The dossier says opposition "needs no choice of 0°, no mirror convention", and that "directions compare only with an ADDED pole alignment".
- But S49/G29 place named poles at fixed angles in every space: global 0°, output 90°, local 180°, input 270°.
- Mirroring swaps the output and input poles, so it is not a symmetry the ruled theory allows.
- The theory already names directions the same way in every A's space. Whether "global" in one space means the same as "global" in another is a genuine cross-axiom question. The dossier does not raise it. Instead it solves a labelling freedom that the rulings have already removed.

**Checked and found clean:**
- No driving law, normalization formula, drawing rule or measurement method is selected as theory.
- L2 is never computed.
- No A is selected by the capacity theorems.
- The witness stays outside the State Law.
- ι does not enter L3 or V.

---

## 3. Hidden assumptions not labelled ADDED

1. **The cylinder as a bound on expressions** (R3).
2. **Every space of the family is congruent and carries the same horizontal plane.** S49 supplies this for the cone. Placing one content in each space (D4) is ADDED and labelled. But the capacity law then uses nothing about A at all: a "family of axioms" is just m copies of the circle of directions.
3. **Mapping "mutual suppression or repression" to ruled opposition** in HY-D09a, and "set-point change" to "A change" in HY-D09b. Both are application mappings, and both are unlabelled.
4. **The disjunctive aggregation JointOpp = "in at least one space"** is labelled ADDED, but nothing motivates it beyond the fact that it produces a Shannon-capacity structure. No ruling or open item asks for "opposed somewhere".
5. **The extremal configurations sit exactly at height 1** (A's level, off the axis). The encoding allows this, since A13 excludes only the apex point. But every exact-capacity instance uses this boundary placement.

---

## 4. Language

- No theory statement uses "feedback", "who", "someone", "participants", "receptors" or "beliefs".
- Application vocabulary is confined to the system-kind fields: mutual repression, competitive communities, controllers, set-points.
- **One wording problem.** "Θ = 4 equals the number of poles" suggests that the pole count explains the constant. It does not.
  - The 4 is 360°/90°. The 90° comes from the right angle of the ruled pairing, and the pigeonhole 4 is the 2² sign patterns of a planar vector.
  - The pole count matches only because the poles are the two ends of two perpendicular lines in a plane.
  - In ℝ³ the matching would fail: at most 4 pairwise-obtuse vectors, 8 orthants, 6 pole ends.
  - The dossier half-concedes this in §4.2, but the cluster name and the plain text still use the slogan.

---

## 5. Triviality and novelty (pass 1's main failure mode)

**The capacity law (the core).**
- At A's level, JointlyOpposed is exactly this: a set of points on the m-torus (ℝ/ℤ)^m with pairwise sup-distance greater than 1/4.
- Equivalently, it is a packing of cubes slightly larger than 1/4 into the unit m-torus, or the independence number of the m-th strong power of the circle graph with threshold 1/4.
- This is a classical object: Baumert et al. 1971; the cube-packing view in Bohman–Holzman; Reztsov–Sloan; Polak–Schrijver.
- What is known, and what may be new:
  - The slicing upper bound is textbook. Jurkiewicz–Kubale–Ocetkiewicz state α(G^{⊠p}) ≤ ⌊(n/(k+1))·α(G^{⊠(p−1)})⌋.
  - The 2D value is a special case of Reztsov–Sloan (Proc. AMS 125, 1997): N₂(λ) = ⌊λ⌊λ⌋⌋. As λ → 4⁻ this gives ⌊4⁻·3⌋ = 11.
  - Cyclic or lattice constructions t·(1, g, g², …) are standard (Polak–Schrijver).
  - **The general-m closed form (2·4^m+1)/3, that is, tightness of the iterated slicing bound just below an integer ratio, was not found in my searches.** It may be a modest new mathematical observation. It may also be in Baumert et al. 1971, whose full text I could not check. Novelty: unverified.
- **Theory content:**
  - The law uses nothing of Obelisk except "opposition at A's level means the directions are more than 90° apart".
  - It does not use the 45° cone, height, departure, compatibility, IRV, L1, L2, L3 or A's identity.
  - As the attack file shows, it holds at any height once reach is large enough.
  - So it is a fact about planar angles placed into the theory through two ADDED definitions (D4, D5). It is not a theorem the theory's own structure drives.
  - Fails test 2 in spirit: the open item it "closes" (N(2) = 11?, Θ_Ob) was raised by this pass's own wave 2, not by the theory's open list.

**The rest:**

| Result | Assessment |
|---|---|
| T1, T2, T3, T5 | Planar sign-pattern facts, plus Rankin's classical d+1 bound for pairwise-obtuse vectors (d = 2). T2 is the ruled `cone_accepts`. |
| T15, T16 (pairwise two routes) | The ruled ray dominance (`pair_rayDom`, CANON 3b) applied to a pair. A relabelling of pass-1 C01/C06. |
| T17, T18 (witness) | T17 restates A10 (`no_migration`). T18 restates A10 plus ray dominance. |
| T19 | A tautology. |
| T20 | Isometry invariance and bilinearity. |
| T21, T22, T23 (sign floor) | Textbook measurement-theory meaningfulness for ordinal scales (Suppes–Zinnes; Roberts). Nothing in the proof uses "A": the same holds for two windows of one invocation whenever n is declared per window. The cross-A reading comes entirely from the ADDED premise of one n per invocation. |
| T14 (resolution law) | Correct arithmetic. Its height dependence is the cylinder artefact (R3). Rewritten in terms of R_max it is the standard circular-graph bound at threshold 90° + arcsin(1/R_max²). |

---

## 6. Prior art

| Source | Verified | Overlap |
|---|---|---|
| Reztsov & Sloan, "On 2D packings of cubes in the torus", Proc. AMS 125 (1997) 17–26 | yes (abstract via search) | N₂(λ) = ⌊λ⌊λ⌋⌋ gives N(2) = 11 at λ → 4⁻ directly. The dossier did not cite it. |
| Jurkiewicz, Kubale & Ocetkiewicz, "On the independence number of some strong products of cycle-powers", FCDS 2015 | yes (search summary) | The slicing recursion α_p ≤ ⌊(n/(k+1))·α_{p−1}⌋, the cube-packing view and the rescaling invariance are exactly D09's §3.1 upper law. |
| Polak & Schrijver, arXiv 1808.07438 | yes | Cyclic constructions t·(1, g, g², …) in strong powers of C_{k,n}. This is D09's §3.2 construction type. |
| Badalyan & Markosyan, "On the independence number of the strong product of cycle-powers", Discrete Math. (2013) | yes (search listing) | The general two-factor formula, which contains N(2) = 11. |
| Bohman & Holzman, cube packings in the torus (E-JC v16) / Baumert et al. 1971 | not verified (full text not read) | The cube-packing / strong-power correspondence. The near-integer case may be treated there. |
| Rankin; Suppes & Zinnes (1963) | not verified (classical) | At most d+1 pairwise-obtuse vectors (T5); ordinal meaningfulness (T21). |

---

## 7. Required repairs

1. **Delete "or the system uses more spaces than were declared"** from the HY-D09a falsifier (R1). Say only that the declared coordinate assignment is inconsistent with the ruled pairing.
2. **Relabel HY-D09b's set-point reading** as an ADDED application mapping, and state its tension with the retained scope statement (C19/S34): an experiment's fixed reference is not the model's A. Alternatively, drop the set-point system kind.
3. **Add "expressions confined to the cylinder candidate" to the ADDED list.**
   - Restate the resolution law in terms of maximal relative reach: opposition needs Δθ > 90° + arcsin(1/R_max²).
   - Withdraw "full capacity needs expressions at or near A's level" as a theory consequence. Under the ruled theory, capacity does not depend on height (D09Attack.lean).
   - Note that "nothing opposes at the material end inside the cylinder" is just the ruled `cone_not_opp`.
4. **Drop the "Θ = 4 = number of poles" slogan** from the name and the plain text. State that 4 = 360°/90°, from the pairing's right angle and the plane's two sign patterns.
5. **Withdraw "needs no mirror convention" and "pole alignment is ADDED".** S49/G29 already fix named poles at fixed angles in every space. If the dossier wants to keep the point, it must state the real cross-A question: whether a named pole in one space is the same pole in another.
6. **Recast the novelty claim.**
   - The capacity law is a strong-power / torus cube-packing result.
   - N(2) = 11 is Reztsov–Sloan.
   - The slicing bound is the JKO/Baumert recursion.
   - Only the all-m closed form at λ → 4⁻ is possibly new as mathematics, and that is unverified.
   - Its theory content is "opposition at A's level is a more-than-quarter-turn angle".
7. **Reclassify T15–T23 as corollaries or relabellings** of ruled results (A10, ray dominance) and of textbook meaningfulness, not as new results.
8. **Optional, to strengthen.** Formalise the upper recursion N(m) ≤ 4N(m−1) − 1, at least for m = 2 (N(2) ≤ 11), so that the "exact" claim has a Lean anchor beyond 4^m. Discrete averaging over the finitely many directions is enough.
9. **State what HY-D09a actually tests.** It is a theorem about any coordinate assignment, so data cannot falsify it. Its empirical content is only whether a declared antagonism-to-opposition mapping is admissible.

---

## 8. Score

- **Strengths:**
  - The mathematics is correct.
  - The Lean is clean (no sorry, standard axioms, instances that are not vacuous).
  - The paper proofs check out, and the code is verified to m = 10.
  - The all-m closed form may be a small new observation in circular-graph combinatorics.
- **Weaknesses:**
  - The object rests on two ADDED definitions that no ruling asks for.
  - Its theory content reduces to a planar angle threshold.
  - The height result is an artefact of the cylinder cutoff.
  - Two hypothesis sentences cross S41/C02 and the C19 scope line.
  - Most of the remaining theorems relabel ruled results or textbook meaningfulness. This is pass 1's failure mode again, which CANON 3c warns against.

**Score after attack: 4/10. Verdict: repairable.**
