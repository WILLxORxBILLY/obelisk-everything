# W4 · Attack on D02, "The opposition depth field"

**Status: PROPOSED research review. Nothing here is Obelisk theory.** The attacker did not build D02. Files read: CANON.md (in full), `W3/D02.md`, `lean-test/Obelisk/Deep2/G6.lean`, and the relevant parts of `Obelisk/Deep/Breakthrough.lean`. Scratch Lean: `lean-test/Obelisk/Deep2/D02Attack.lean` (new; EXIT 0; 0 sorry; standard axioms).

**Verdict: REPAIRABLE. Score after attack: 3/10** (self-score was 5/10).

The mathematics is correct and the Lean is clean. As a candidate breakthrough, though, D02 fails CANON test 5 (new), and largely fails test 2 (non-trivial). Most of its proved theorems hold for any finite family of sets: they use no fact about the cone, the pairing or the dual interior, and three are re-proved below in fully abstract form. The single geometric fact it marks as new (VC dimension 2) is a known fact about halfspaces. The stigmergy reading renames a ruled quantity ("work") as an event. The cluster also contains a forbidden word ("who"), and it overstates several links.

---

## 1. Lean audit

| Check | Result |
|---|---|
| `leancheck.sh Obelisk/Deep2/G6.lean` re-run | **EXIT_STATUS=0**, 0 errors |
| `sorry` in G6.lean | **0** |
| `#print axioms` | 25 lines, all `[propext, Classical.choice, Quot.sound]` |
| Imports | only `Obelisk.Deep.Breakthrough`; no existing file edited |
| Hypotheses satisfiable | Yes. Constant histories satisfy `hstep`; the models (`pA, pB, pC, q1`, `quadPt`) instantiate the overlap, disjoint and shatter claims; `∀ c, w c ≠ 0` is satisfiable. Nothing is vacuous. |

**Where the Lean says less than, or something other than, what the dossier says**
1. **`order_total`** is billed as an "order law". In fact it is path independence of a state function. The total released between R∪{c,d} and R is `D(R∪{c,d}) − D(R)` whatever the order. `order_total_generic` (attack file) proves it for *any* finite-valued set function D with marginal L.
2. **`shallow_iff_light`** carries the docstring "the uncertifiable region equals the light-releasable region". The Lean statement contains no sampling and no certification. It says only that depth < t iff the carvers' own weight is < t. Choose J = carvers and the result follows. `shallow_iff_light_generic` proves it for an arbitrary predicate P in place of "carves q". The link to "uncertifiable" (T28) rests on the ε-net theorem, which is not in Lean.
3. **`release_distance` / `release_needs_depth`** say that the count of a filtered finset falls by at most one when one element changes. `release_distance_generic` proves this for an arbitrary predicate Q on places.
4. **`lev`** is defined on *points*, not contents. In the dossier, `lev(c;σ)` with c ∈ σ is literally 0 under the Lean definition. T12 (`Held = IRV − Σ lev(c;σ)`) and T19's text must mean `lev(c; σ∖{c})`. Fix the notation.
5. **`carvers_one_event`** has a docstring ("appearing elsewhere is excluded") that contradicts its hypothesis, which *allows* appearances. Only the docstring is wrong.
6. **`three_places_not_shattered`** requires only `(p i).2 ≤ 1`, not that the p i are expressions (outside the cone). The theorem is therefore stronger than claimed, which is fine. `quadrant_shatters` uses contents at A's level, so the "exactly 2" lower bound depends on A-level expressions being admissible. A7/A13 admit them today; under D04's R-a they would not be admissible, and the bound would need a perturbation argument (not given).
7. T22's "sup = 1 − 1/(1+ρ_max)²" is stated as an equality. Only the upper bound has a Lean source (P07 `carved_le_ceiling`, another proposal). Attainment is numerics. It should read "≤, attained in the limit (numerical)".

**What actually uses Obelisk geometry** in the 25 printed theorems:
- `load_le_half`: through pass-1's ruled `carved_single_le_half`.
- `sample_gap_one`, `AB_*`, `AC_*`, `quadrant_shatters`: models.
- `three_not_shattered`.

Everything else is coverage set algebra plus measure monotonicity and additivity:
- `carved_insert` is additivity over a disjoint union.
- `lev_split` is `measure_inter_add_sdiff`.
- `lev_mono`, `crowding` and `release_supermodular` are `measure_mono`.
- `depth_pos_iff`: a sum of nonzero terms is nonzero.
- `load_eq_sum`: linearity of the integral.
- `markov_depth` is Mathlib's Markov inequality.
- `depth_shrink`: indicator monotonicity.
- `net_sandwich`: definition unfolding.

## 2. Triviality (CANON 3c, pass 1's main failure)

The dossier itself says most of the mathematics is known. The attack goes further: **the four items D02 lists as "new for the theory" do not survive.**

| D02's "new" item | Attack |
|---|---|
| T24, dimension exactly 2 | **Known fact under a new name.** Homogeneous halfspaces in R^d have VC dimension d, and the affine halfspaces {x : a·x ≤ 1}, which always contain the origin, have VC dimension n in R^n, one less than general halfspaces. In D02's chart, the ranges are H_q = {v : ⟨−u(q), v⟩ > 1}, the complements of origin-containing halfplanes. Taking complements leaves VC dimension unchanged, so the answer 2 follows at once. The Lean proof (four vectors in R³ are dependent, plus a sign split) is the standard Radon-type argument. The practical consequence is a constant factor in T26 (d = 2 versus 3). T27's O(1/ε) comes from the halfplane chart, not from T24. |
| T18/T28, "uncertifiable = light-releasable" | **Tautology.** Proved generically for any predicate (attack file). The "same region" is just the light region: an ε-net can avoid a light set L exactly because no heavy range fits inside L. That is a one-line weight comparison. Under random sampling the link is containment with high probability, not "exactly". |
| T19, release distance | **Trivial counting**, geometry-free (attack file). |
| T22, the sampling correction | Not proved; it depends on another W3 proposal (D03's ceiling) and on numerics. |
| T13–T15, chart form and order-statistic spectrum | Correct (the attacker re-derived the polar-area step: carving is constant along rays from A, the volume element is s²du ds, so share = area/π). This is the polar area formula plus projective polarity, both textbook. It is a *useful computation rule for the theory*, and the most defensible novelty in the cluster, but it is not deep. |

Stigmergy, under R-stig: "an event changes the state, and the state determines what later events can change" holds for **every** non-additive function of the state. Locality through coupling is the inclusion–exclusion second difference of a coverage function. So D02's stigmergy content is: the interior residual is a coverage function. That was already implicit in pass-1 `carved_eq_iUnion`.

## 3. Ruling conflicts

1. **"Work" re-defined (S30/§5; S34/S37).** §5 treats supplied work and required work as *quantities*, distinct from change in residual volume ("Density describes the energy required to reduce a unit of residual space"). R-stig instead makes "work" mean *an event* (cease, appear, move). The dossier labels this ADDED and avoids equating work with residual change. Even so, it changes the type of a ruled term, and then writes, in both the dossier §0 item 1 and the JSON plain text, "**This is the exact sense in which** … 'work changes a shared object … affects subsequent work'". That presents an ADDED reading as the meaning of Will's conjecture, against CANON §0 rule 1. **Repair:** use the word "event" throughout; call R-stig "one candidate accounting reading"; drop "the exact sense".
2. **Expression versus content as the unit of depth (S13, S47, §2).** The theory maps expressions; a state is a set of expressions. D02 counts and weights *contents*, and justifies that by "the ruled outermost lemma". That lemma (CANON 3b) concerns the *interior I(σ)*, a union, where inner expressions add nothing. It says nothing about *counts or weights*. Counting expressions would give a different depth field. **Hidden ADDED assumption:** the unit of depth and weight is the content, through its outermost expression.
3. **Measurement-method creep (§8, §12, CANON §0 rule 5).** T23/T26 plus the "design check" fix a sampling design: independent draws with P(c) = w_c/W, a Hoeffding envelope, and a rule that a violation "means the declared weights, the independence premise or the coordinate mapping is wrong, not the theory". This is labelled ADDED and should stay an application declaration. The design check should not appear among theory consequences (C3 currently calls it "the first exact answer … to §8's question", which overstates it).
4. **Window granularity (S44 G16, S46).** "One-content-per-window histories" and "single event" (T19, C1(iii)) assume something about what happens *between* two records. Readings use only the two end records, and moments carry order only. The premise is a hypothesis of the theorem, but it is **missing from D02's ADDED list**.
5. **HY-D02a (S27, S46).** The response premise is a candidate driving law. It is labelled, which is acceptable. But "next-window *rate* of inward events" needs comparable window lengths or a clock, which the theory does not have (moments only). That premise is ADDED and unlabelled.
6. No conflict found with S41 (A only as the origin of `fromA`), the 3b limits (ι and Ω̄ are never readings), or S19/S44/S48 (weights are explicitly not L2). L2 is not computed, A is not selected, and no normalization or drawing rule is chosen.

## 4. Language (S28 item 5, CANON §0 rule 3)

- **"who"**: D02.md line 15 ("**Who can release what.**"), §2c heading ("Release: **who** can release a place"), and the JSON plain text item (1). This is a direct violation. Replace with "Which contents can release which places".
- "Necessity of **preparation**" (C1 iii) is teleological. Use "prior depth-lowering events".
- "**Cooperation**" (T5 label) is acceptable in physics usage, but "release supermodularity" is safer.
- HY-D02a's "work tends to occur where it can release residual" sits inside a labelled premise; it is acceptable there, but must not migrate into statements.
- "feedback": not used. "Certify" and "load" are fine (they apply to any system).

## 5. Hypothesis design flaw (HY-D02a)

Coupled pairs (c, d) are, geometrically, pairs with small angular separation and large departures. Any common-cause disturbance acting on nearby directions would produce the same coupled-versus-uncoupled contrast without any medium. As designed, the falsifier cannot separate stigmergy through the interior from mere proximity. **Repair:** use the screening factor I(R). Hold the pair (c, d) and their places fixed, and compare windows where their overlap C_c ∩ C_d is *already carved by the rest* (screened, so coupled volume is 0) against windows where it is not. Only the medium reading predicts a difference there.

## 6. Prior art (5 searches; public literature only)

| Source | Verified | Overlap |
|---|---|---|
| VC dimension of origin-containing affine halfspaces {a·x ≤ 1} is n; homogeneous halfspaces in R^d have VC dimension d (stated in search results, synthesis checked; Grelier–Ilchi–Miltzow–Smorodinsky arXiv 1907.01241 surfaced in the same search, not the source of this statement) | partly (search summary; primary text not opened) | T24 is this fact for the complements of the chart halfplanes. Not new. |
| Komlós–Pach–Woeginger 1992 (DCG 7:163–173): ε-nets of size O(1/ε) for halfplanes; Matoušek–Seidel–Welzl 1990 is the 3-D halfspace case | verified (lecture notes and Pach survey) | D02 attributes the planar case to MSW; correct the citation to KPW 1992 (MSW gives 3-D halfspaces, which would also cover the homogeneous R³ form directly). |
| k-coverage in sensor networks (Hefeeda–Bagheri, INFOCOM 2007; set k-cover, arXiv cs.DS/0311030) | verified (search) | "Depth" = number of covering sets = k-coverage multiplicity; the held residual is the region covered at least twice. A standard object. |
| Stigmergy formal frameworks (Royal Society Open Science 2024, continuum stigmergy; arXiv 2608.02619, axiomatic shared-medium coordination) | titles verified only | Formal medium/trace models exist. None found states locality through overlap, but that is coverage inclusion–exclusion, not a stigmergy result. |
| D02's own: MaxShapley (coverage Shapley), Liu–Singh 1992, Heylighen 2016 | accepted as D02 reported | T20 is known; depth is halfspace counting. |

## 7. Required repairs

1. Remove "who" (three places). Replace "preparation" and, preferably, "cooperation".
2. Drop "the exact sense in which … work … affects subsequent work". Rename R-stig's "work" to "event", or state plainly that it changes "work" from a §5 quantity to an event and that this needs Will.
3. Add to the ADDED list: (a) content, not expression, as the unit of depth and weight, with the reason the outermost lemma does not cover counts; (b) one-content-per-window histories; (c) a rate or clock notion for HY-D02a.
4. Re-label T18/T19/T4 as geometry-free coverage facts (cite the attack file), and T24 as a known VC fact (origin-avoiding halfplanes / homogeneous halfspaces). Withdraw "new for the theory" for T18, T19 and T24. Keep T13–T15 as the cluster's computational contribution.
5. Downgrade T22 to "≤ (from a proposal), attainment numerical". Downgrade T28's "exactly" to "contained in, with high probability; deterministically, avoidable exactly when light".
6. Fix the `lev(c;σ)` notation (use σ∖{c}) and the `carvers_one_event` docstring.
7. Redesign HY-D02a around the screening contrast (same pair, overlap screened or not by the rest), so that proximity confounds are excluded.
8. Keep the T23/T26 "design check" out of the theory consequences; it is an application declaration under §8.
9. Correct the ε-net citation (Komlós–Pach–Woeginger 1992 for planar halfplanes).

## 8. Summary

D02 is correct and well checked, but it is mostly a coverage function described in the theory's words. After the attack, what remains is:
- a closed-form, order-statistic computation of the depth spectrum (useful, elementary);
- an honest measurement note for §8: ι can only be bounded from below by a sample, worst case 1, while the mean depth is estimable (correct, standard);
- the models.

The stigmergy content reduces to "the interior residual is a coverage function". As a companion to D01's chart it is worth keeping, after repairs. As a breakthrough it does not qualify.
