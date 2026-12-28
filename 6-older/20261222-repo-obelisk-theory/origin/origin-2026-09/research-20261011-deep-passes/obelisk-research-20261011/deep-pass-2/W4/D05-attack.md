# W4 attack on D05: "coupling is where the inside and the outside both stop adding up"

**Status: PROPOSED research review. Nothing here is Obelisk theory.** The attacker did not build D05. Scratch Lean: `lean-test/Obelisk/Deep2/D05Attack.lean`. It is a verbatim copy of G5.lean under a renamed namespace, because G5 has no .olean, plus a counterexample section. G5.lean was not edited.

**Verdict: REPAIRABLE. Score after attack: 4/10** (self-score 6).

---

## 1. Lean audit

| Check | Result |
|---|---|
| Re-run `leancheck.sh Obelisk/Deep2/G5.lean` | EXIT_STATUS=0. No errors. Linter warnings only. |
| `sorry` / `admit` / `axiom` / `native_decide` | 0 / 0 / 0 / 0 |
| `#print axioms` (17 names) | every one: `[propext, Classical.choice, Quot.sound]` |
| Do the statements say what the dossier says? | Yes for t1–t15 and the models, with three caveats in §3 below. |
| Non-vacuity | Both sides of `inside_outside_correspondence` are realised. `model_coupled` (cp, cq a quarter-turn apart) gives overlap > 0 and hull gap > shadow gap. `model_decoupled` (mp, mq opposite) gives hull = shadow, and neither place is in the other's shadow. The hypotheses are satisfiable, so nothing is vacuous. |
| Definitions used | `exprInterior`, `irv`, `drawn`, `gapOf`, `shadowCl`, `slab` and `cone_accepts` are the pass-1 Breakthrough definitions, unchanged. `Decoupled`, `InBand` and `SampleLocal` are new and labelled ADDED. |

The proofs are genuine. The hard steps are real proofs, not relabellings in Lean:
- the Hahn–Banach / Riesz separation in `carved_meet_of_miss`;
- the induction in `hull_subset_shadow_of_decoupled`;
- the positive-volume step in `pos_vol_diff`.

## 2. Counterexample proved in Lean: the n-place "there they always differ" claim is false as worded

The dossier says, in the plain section, in consequence 1 and in §5.1(ii), that hull and shadow "differ strictly on every coupled, non-dominated pair (proved for two places; argued for n places)". It also says "there hull and shadow always differ". Here *non-dominated* is d4's pairwise relation: q ∉ sh p and p ∉ sh q.

`D05Attack.attack_three_place` (EXIT_STATUS=0; axioms propext, Classical.choice, Quot.sound) proves the claim false for three places. All three places are at height 0:
- ar at axis distance 10, direction 0°;
- ap = (5, +0.3);
- aq = (5, −0.3).

In this record:
- ap ≠ aq;
- the segment [ap, aq] misses the cone;
- aq ∉ sh ap and ap ∉ sh aq;
- the carvings of ap and aq overlap in **positive volume**;
- yet `drawn hull {ap, aq, ar} = drawn shadow {ap, aq, ar}`, because ar's shadow contains both ap and aq.

So the interior marks a coupled, pairwise non-dominated pair, and the two drawing candidates still agree on that record. The correct n-place statement is the X* version (§4.1, argued). It needs non-domination by **every** place of the record, not only by the partner.

The HY-D05 "consistency check, a theorem rather than a hypothesis" is also not proved in Lean. Its contrapositive needs the reduction hull(cone ∪ X) = hull(cone ∪ X*), which is argued only. It should be labelled argued.

## 3. Statement caveats

1. **Masking is one-directional.** `masked_of_shadow` proves q ∈ sh p ⇒ C_q ⊆ C_p. The words "masked inside and outside alike" suggest the reverse as well, and the reverse is false.
   - Take q = λ·p in coordinates read from A (λ > 1, still in the slab). Then ⟨⟨y,q⟩⟩ = λ⟨⟨y,p⟩⟩, so C_q = C_p: each masks the other inside.
   - Outside, q ∉ sh p, because p is extreme in that direction from A.
   - So the interior's masking is strictly coarser than shadow domination.
2. **The non-domination filter belongs to one candidate.** "Not shadow-dominated" is defined with sh, which is the shadow candidate's own piece. So the locus is not "marked by the ruled interior" alone. The interior supplies the coupling half, and the shadow candidate supplies the filter.
   - Repair: by the contrapositive of t12, the interior-intrinsic condition "neither carving contains the other" implies non-domination. Stating t11 under that hypothesis makes the hypothesis interior-only. It is a weaker theorem, because some pairs are excluded.
3. **The window form is not wired to the State Law.** `L3_band_of_decoupled` applies `n.toFun` to differences of `gapOf`. It does not use `StateLaw.L3`/`WindowData`. This is acceptable under G16/S44, but it is a paraphrase and not the encoded L3.
4. **Trivial items listed as results.**
   - t3 is a sandwich once t2 holds.
   - t4 is a rewrite.
   - t14 is monotonicity plus the union bound.
   - t6 is countable additivity once t5 holds.
   They are correct, but they should not be counted as results.

## 4. Ruling conflicts

No hard conflict was found.
- No drawing rule is selected (§12, S50). Both remain candidates, and the band is labelled ADDED.
- No driving law is selected (S27).
- No normalization is chosen: t4 holds for every n (S45).
- Nothing computes L2 (G14/S44), and nothing computes or sets A (S41).
- IRV is used as a diagnostic of which windows are rule-sensitive. It does not enter L3, V or the State Law, which is consistent with CANON 3b.
- The 45° remark (4.4) is kept OPEN and pairing-dependent, which is correct. It belongs to the pass-1 C04 family and must not be listed as a novelty item (d).

Soft points:
- The phrase "Coupling is something the ruled interior already measures" runs close to treating an interior quantity as a measurement. Keep it explicitly as a diagnostic, never a reading.
- HY-D05 names an "independently measured envelope". That is an application's declared measurement (§8, S35) and must stay labelled as such. It is not a measurement method of the theory.

## 5. Hidden assumptions not labelled ADDED

- A record is treated as a *set of places*. Multiplicity and content identity are dropped. This is harmless for the drawings, but it is not stated.
- "Same rule at both records" is labelled. But InBand is a per-record condition, not a property of a rule. A rule can be in band at one record and out of band at the other, and t4 then says nothing. This is not stated in plain words.
- "Non-dominated" is used pairwise in the plain text and as X* in §4.1. The dossier does not flag that these are different conditions (§2 above).
- 4.2 needs coupled places at the same height ½ with a large R. These are not general positions, and the bound's form R² sin φ belongs to this configuration.

## 6. Language

- The dossier has no "feedback", no people terms and no "who".
- G5.lean's docstring for `inside_outside_correspondence` says "the interior **sees** them interact". That is a perceptual verb, and the docstring should say "the carvings overlap".
- "Registers an interaction" in the dossier is borderline and better replaced by "the carvings overlap".
- The test systems ("learning machines") are application examples, which is acceptable.

## 7. Triviality and novelty (the decisive weakness)

The dossier concedes that t2 is Minkowski's cap-body decomposition and that t7 is a Gordan alternative. It claims that the **bridge** (t11) is new. The attack finds the bridge itself in the cap-body literature, in its ball form.
- Cap-body papers state a three-way equivalence for a ball B and exterior vertices: the union of B and its spikes is convex ⟺ every segment between distinct vertices meets B ⟺ the spikes (equivalently, the base caps on the sphere) have pairwise disjoint interiors.
- The base cap of x is the set of directions u with ⟨u,x⟩ ≥ 1. That is the ball's analogue of D05's carving C_p, the set of cone places y with ⟨⟨y,p⟩⟩ < 0.
- The ball is self-polar, which is the analogue of the cone's self-duality that D05 calls the reason for the correspondence.
- t11 is therefore the known cap-body equivalence transferred from a self-polar ball to a self-dual cone, with the ruled pairing in place of polarity.

Inside the pass, the interior half of D05 also duplicates finalist D01:
- the segment form of coupling;
- the Gordan step;
- exact additivity on decoupled states;
- masking.

W2's CLUSTERS.md already states that coupling is where the drawing rule matters. What D05 adds over W2 and D01 is the Lean proofs. These are real and clean, but they formalise known mathematics.

Net assessment:
- **Fits:** yes.
- **Moves the theory:** partly. It locates where the drawing candidates can differ, and it does not decide between them.
- **General:** yes.
- **Testable:** yes, weakly. HY-D05(a) holds for any envelope that is band-like.
- **New:** largely no. It is a known equivalence in a new body.

It is not a tautology, but it is a known result under new names, the same failure as pass 1.

## 8. Prior art (3 searches used of 10)

| Source | Verified | Overlap |
|---|---|---|
| "Illumination number of 3-dimensional cap bodies", arXiv 2507.08712 | yes, the statement as quoted in two independent search results; the proof was not read | Union of ball and spikes convex ⟺ segment condition ⟺ spikes have disjoint interiors. This is the exterior half of t11, and the disjoint-spikes clause is the analogue of the interior half. |
| Arman–Kaire–Prymak, "Hadwiger's conjecture for cap bodies", arXiv 2510.25968 | yes, the definition and base caps as reported in search | Base caps of angular radius arccos(1/‖x‖) are pairwise non-overlapping for cap bodies, and any system of non-overlapping acute caps gives a cap body. This is the ball version of "carvings disjoint ⟺ decoupled" (t5/t8). |
| Bárány, "A case when the union of polytopes is convex" (renyi.hu/~barany/cikkek/96.pdf) | no, seen only as a search summary | Union of two polytopes convex ⟺ the segments between their vertices lie in the union. This is a polytope analogue of t1. |
| Gordan-type alternative for a self-dual (Lorentz) cone; Cain–Hershkowitz–Schneider (1997) on theorems of the alternative for cones | no; the general form only, the exact segment form not found | t7/t8. Standard separation applied to a self-dual cone. |
| Fréchet–Nikodym metric (as cited in the dossier) | not re-checked | Turnover; already flagged as pass-1 C12 by the dossier. |

## 9. Required repairs

1. Restate the n-place claims with X*: non-domination by every place of the record. Delete "there hull and shadow always differ" for pairwise non-domination, citing `D05Attack.attack_three_place`. Either label the HY-D05 consistency check as argued, or prove the domination reduction in Lean.
2. State masking as one-directional. Note that interior masking is strictly coarser than shadow domination (q = λp along the line from A). Either give t11 an interior-intrinsic hypothesis ("neither carving contains the other") or say that the filter comes from the shadow candidate.
3. Rewrite the novelty claim. t11 is the cap-body three-way equivalence (segment ⟺ convex union ⟺ disjoint spikes/base caps) transferred from the self-polar ball to the self-dual cone. Cite 2507.08712 and 2510.25968 for t11 itself, not only for t2.
4. Credit D01 for the segment-form coupling law, the decoupled additivity and the masking. Do not count them twice across finalists.
5. Remove 4.4 (45°) from the novelty list. It belongs to the pass-1 C04 family and stays OPEN.
6. Stop listing t3, t4, t6 and t14 as results. They are corollaries or standard measure facts.
7. Replace "sees"/"registers" with "the carvings overlap", in the Lean docstring (in a new file, since G5 must not be edited) and in the dossier.
8. State in plain words that InBand is checked per record, and that a records-as-sets reduction is used (ADDED).
