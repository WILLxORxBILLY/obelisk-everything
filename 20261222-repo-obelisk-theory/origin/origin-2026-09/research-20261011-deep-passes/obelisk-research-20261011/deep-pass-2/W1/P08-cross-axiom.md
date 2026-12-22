# P08 — Wave 1, lens: the cross-axiom frame

Status: everything here is PROPOSED (extensions) or HYPOTHESIS. Nothing is Obelisk theory until Will says yes. Every assumption no ruling supplies is marked **ADDED**. No web search was used. No Lean was run in this wave; every Lean statement below is a target, **not proved** (one numerical check was run, reported under candidate a).

## The lens in one paragraph

Different A, different space (A1; S10, S11, S23). Each space has the A that defines it (A2; S41). The cone is the same for every A (S49). The model never selects or sets A (S41). The pairing ⟨⟨q,p⟩⟩ = ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p) and the dual interior are now ruled (CANON §3b). So the question is: once a system has expressions in several local spaces, what can be said across them **without** computing, ranking or selecting any A, and without an identification map between the spaces that the rulings do not supply?

The three candidates give three answers:
- **a.** A **counting law across axioms**. Opposition between contents can be compared across spaces with no frame at all. One space can hold at most 3 mutually opposed contents. m spaces together can hold at most 4^m. Two spaces can hold 11, more than 3 × 3. Axioms combine **super-multiplicatively**, and the growth rate is a zero-error-capacity constant of the quarter-turn.
- **b.** An **asymmetric witness**. Records can prove that two records do not share one A's space. They can never prove that they do. The witness reads only rays, opposition and whether a content moved inward or outward.
- **c.** A **comparability ladder**. Each cross-axiom comparison is placed on the rung of ADDED structure it needs. The proved floor is that readings compare across A **only in sign** unless a common normalization and a common L2 measurement are declared.

Shared notation (from CANON §3b and Breakthrough.lean): for a place p, `fromA p = (x_p, d_p)` with d_p = 1 − h_p ≥ 0 its depth below A's level. `Opp p q` ⇔ ⟨⟨p,q⟩⟩ < 0. A content's **relative reach** is ρ = axisDist / (1 − h) when h < 1. ρ ≥ 1 outside the cone, and ρ = 1 exactly on the surface. ρ = 1 + departure/(1 − h). Δθ is the angle between two directions.

---

## P08-cross-axiom-a — Joint opposition capacity: one axiom holds 3, two hold 11, m hold fewer than 4^m

### Plain statement

Two contents **oppose** in A's space when their expressions are more than a right angle apart, seen from A (ruled pairing). Opposition is a fact about a **pair of contents** in one space. Comparing it across spaces needs no map between the spaces, no choice of 0°, no unit and no A. This candidate proves that opposition obeys a hard counting law that is the same for every A:

1. **One space:** at most **three** contents can be mutually opposed. Four is impossible, at any departures. Three need their directions more than a quarter-turn apart pairwise. Below A's own level they also need enough reach: for an even 120° spread with equal reach, ρ > √2.
2. **The four poles bound opposition:** two expressions whose directions fall in the same quarter-sector between adjacent poles (global→output, output→local, local→input, input→global; half-open) **never** oppose.
3. **Across m spaces:** suppose a set of contents is *jointly opposed*: every pair opposes in at least one of the m spaces. Then the set has at most 4^m contents, by pigeonhole on the quarter-sectors. It can have 3^m. It can have more than 3^m: **two spaces jointly hold 11 mutually opposed contents**, while each alone holds 3.
4. **Consequence (a structural result about multiple axioms):** representing k mutually opposed contents as opposition needs more than log₄ k local spaces (strictly, since N(m) < 4^m is argued), and asymptotically at least log k / log Θ_Ob, where Θ_Ob ∈ [√11, 4] is the per-axiom growth constant. This counts axioms. It never names, ranks or selects one (S41).

### Formal statement (theory terms, gloss on every line)

```
(a1) Opp p q  ⇒  ⟨x_p, x_q⟩ < 0
```
- If two expressions oppose, their directions are more than a quarter-turn apart, because depths are ≥ 0 inside the slab (A7).

```
(a2) for h_p, h_q < 1:  Opp p q  ⇔  ρ_p · ρ_q · cos Δθ(p,q) < −1 ;   for h_p = 1 or h_q = 1:  Opp p q ⇔ cos Δθ < 0 (axisDist > 0)
```
- **Opposition law:** opposition depends only on the angle between the two directions and the product of the two relative reaches. Height enters only through ρ.

```
(a3) ρ_p = ρ_q = 1 (both on the surface)  ⇒  ¬ Opp p q
```
- Surface expressions never oppose one another (|cos| ≤ 1). This is the pairwise form of the ruled result IRV = 0 ⇔ all departures 0.

```
(a4) Q_k := { p : direction p ∈ [k·90°, (k+1)·90°) } , k ∈ {0,1,2,3}  (k = 0 starts at the global pole)
     p, q ∈ Q_k  ⇒  ¬ Opp p q
```
- The four half-open quarter-sectors between adjacent poles: two expressions in one sector never oppose.

```
(a5) ¬ ∃ p₁ p₂ p₃ p₄ in the slab, pairwise Opp
```
- **One-space bound:** no four places in one A's space are pairwise opposed. Mutual opposition caps at 3.

```
(a6) JointOpp_{A₁..A_m}(c,d) :⇔ ∃ k ≤ m, Opp (place_{A_k} c) (place_{A_k} d)     [ADDED definition]
     N(m) := max { |C| : C finite, ∀ c ≠ d ∈ C, JointOpp(c,d) }
```
- Contents are *jointly opposed* across m spaces when each pair opposes in at least one of them. N(m) is the most contents that can be pairwise jointly opposed.

```
(a7) N(1) = 3 ;  3^m ≤ N(m) ≤ 4^m ;  N(2) ≥ 11
```
- One space holds 3. m spaces hold between 3^m and 4^m. Two spaces hold at least 11 > 9.

```
(a8) Θ_Ob := lim_{m→∞} N(m)^{1/m}  exists (supermultiplicativity, Fekete) and √11 ≤ Θ_Ob ≤ 4
```
- The growth rate per added axiom is a single constant of the theory's geometry. It is strictly greater than 3, so axioms combine super-multiplicatively.

```
(a9) any representation of k pairwise jointly opposed contents uses m ≥ log k / log Θ_Ob ≥ log₄ k local spaces
```
- **Counting law:** k mutually opposed contents force at least log₄ k axioms. The law counts axioms and never names one.

Proof sketches:
- (a1) and (a2) are one line each from the pairing.
- (a4): two vectors in one closed sign-quadrant have inner product ≥ 0.
- (a5): four pairwise strictly obtuse vectors in ℝ³ are positively dependent (split a linear dependence into its positive and negative parts; the cross inner products force one part empty). Take depths: Σ aᵢ dᵢ = 0 with dᵢ ≥ 0, so the vectors in the dependence are horizontal. At most 3 pairwise obtuse vectors fit in a plane, and the fourth vector would need a negative inner product with a positively dependent triple, which is impossible.
- (a7):
  - The upper bound is pigeonhole over the 4^m sector tuples, by (a4).
  - The lower bound places every content at large reach in direction 120°·vₖ in space k, with v ∈ {0,1,2}^m.
  - N(2) ≥ 11: content i ∈ ℤ/11 sits in space 1 at direction i·(360°/11) and in space 2 at direction 3i·(360°/11), each at large reach (or near A's level). Every pair differs by ≥ 3 steps (≥ 98.2° > 90°) in some space. **Checked numerically** (exhaustive clique search: N(1) = 3 on 6, 7, 9 and 11 equally spaced directions; m = 2 gives 5, 10, 9 and 11 on 5, 7, 9 and 11 directions; script in the session scratchpad).
- Strictness N(m) < 4^m: an exact tiling would put neighbours exactly a quarter-turn apart, where the pairing is ≥ 0. Argued, not proved. N(2) ≤ 15 follows from that argument.

### What it adds

- A **frame-free, unit-free, A-free cross-axiom invariant**: the content-indexed opposition pattern, and a hard law on it that holds identically in every A's space (S49).
- The first **quantitative statement about a family of axioms**: how many spaces a pattern of mutual opposition needs.
- A new role for the four poles: their quarter-turn spacing is exactly the opposition threshold of the ruled pairing, so the four pole-sectors are a canonical opposition-free colouring of directions. This holds for any labelling, since only the quarter-turn spacing is used.

### What it requires

The ruled pairing and opposition (CANON §3b). A7 (slab, so depths ≥ 0). A13 (not the apex, so axisDist > 0 for every expression; `axisDist_pos_of_outside`). The A10 ray structure is used only for the content-level reading. No drawing rule, no normalization, no L2.

### ADDED assumptions

1. **ADDED:** one content may be expressed in several A's spaces, with an independent placement in each. The rulings define placement per A and say nothing across spaces. CANON D10 "Applicable" is per A.
2. **ADDED:** the definition JointOpp: opposed in at least one of the spaces. It is a definition, not a law. Other cross-axiom combinations (opposed in all, in a majority) are possible, and their counts differ.
3. **ADDED (for the empirical reading only):** an application that declares several local spaces for one system declares its opposition measurements per space (S28 item 3 pattern).
4. **Not added, but flagged:** realizing the lower bounds needs either large departure (unbounded axisDist) or expressions near A's level. If Will's cylinder candidate were ever adopted as a hard bound (axisDist ≤ 1), the bounds still hold, using heights near 1. The candidate selects no cutoff.

### Rulings touched or conflicted

- **Uses:** A1/S10/S23 (separate spaces); S49 (one cone and one pole spacing for every A); CANON §3b (pairing, opposition); A7; A13.
- **Respects S41:** N(m) and the counting law count spaces. They never compute, compare, rank or name an A.
- **No conflict found.** It does not need the A-independence of pole *placement* (the C13 attack point): (a4) uses only that the poles are a quarter-turn apart, and any rotation of the sectors works.

### Open items served

- **Cross-axiom frame:** the main one. It gives an invariant and a law across axioms, and an impossibility (one space cannot hold 4 mutually opposed contents; m spaces cannot hold 4^m).
- **Meaning of the 45° angles and of the pole spacing:** opposition at A's level begins exactly at a quarter-turn, the pole spacing. At the 45° surface, opposite directions are exactly orthogonal at A, so they never oppose (a3).
- **The interior and its residual:** opposed pairs are what carve against each other. (a5) caps how many directions can pairwise carve.
- **Measurement:** opposition is computable from per-space places alone, with no cutoff.

### Theorem it would enable (Lean target, not proved)

```lean
namespace Obelisk.Deep2.P08
open Obelisk.Deep.Breakthrough

-- (a1) opposition needs directions more than a quarter-turn apart
theorem opp_needs_obtuse {p q : Point} (hp : p ∈ slab) (hq : q ∈ slab) (h : Opp p q) :
    inner ℝ p.1 q.1 < 0

-- (a5) one space: no four pairwise opposed places
theorem no_four_opposed (f : Fin 4 → Point) (hs : ∀ i, f i ∈ slab) :
    ¬ ∀ i j, i ≠ j → Opp (f i) (f j)

-- (a6)/(a7) joint opposition across m spaces and the pigeonhole bound
def JointOpp {m : ℕ} {C : Type*} (pl : Fin m → C → Point) (c d : C) : Prop :=
  ∃ k, Opp (pl k c) (pl k d)

theorem joint_capacity_le {m : ℕ} {C : Type*} [Fintype C] (pl : Fin m → C → Point)
    (hs : ∀ k c, pl k c ∈ slab) (h : ∀ c d, c ≠ d → JointOpp pl c d) :
    Fintype.card C ≤ 4 ^ m

-- (a7) two spaces beat 3 × 3
theorem joint_capacity_two : ∃ pl : Fin 2 → Fin 11 → Point,
    (∀ k c, pl k c ∈ slab ∧ pl k c ∉ cone) ∧ ∀ c d, c ≠ d → JointOpp pl c d
```

`joint_capacity_le` is a short proof: a sign-quadrant index `Fin 4` per space gives a map `C → (Fin m → Fin 4)`, which by (a4) is injective. `joint_capacity_two` is an explicit construction at height 1 with axisDist 1, checked by `decide`/`norm_num` on cosines of multiples of 2π/11. `no_four_opposed` is the hardest: the positive-dependence argument in ℝ³.

### Falsifier

- **Mathematical:** four pairwise opposed places in one slab; or a 12-content jointly opposed configuration for two spaces. Neither should exist. The second would refute the conjectured N(2) = 11 (recalled from the strong-product formula; to be verified in a search wave).
- **Empirical (HYPOTHESIS HY-P08a):** take an application that declares m local spaces for one system and operationalizes opposition in each. Suppose it finds a set of more than N(m) contents in which every pair opposes in some declared space. Then either its coordinate assignments violate the pairing (a mapping error), or the system needs more local spaces than declared. Kinds of system where it can be checked:
  - gene-regulatory networks with mutual repression cliques, with each declared axiom a regulatory reference;
  - competitive ecological communities, where each pair suppresses the other under at least one declared resource axis;
  - multi-objective engineered controllers.

  The prediction "a mutual-opposition clique of size k needs ≥ log₄ k declared axioms" fails if a system with a well-tested single-axiom mapping shows 4 mutually opposed contents.

### Nearest prior work (no search; from memory)

- **Pairwise obtuse vectors.** At most n + 1 in ℝⁿ (classical; e.g. Rankin's spherical-code bounds). In a closed half-space, positive dependence forces the horizontal case (standard exercise).
- **Shannon zero-error capacity (1956) and Lovász ϑ (1979).** "Jointly opposed in some coordinate" is "independent in the strong product of non-opposition graphs". N(m) is the independence number of the m-fold strong power of the circle's "within a quarter-turn" graph.
- **Circular graphs, strong products of cycle powers and cube packings in tori.** Hales (1973) gives α of strong products of two circular graphs, which yields N(2) = ⌊(4−ε)·3⌋ = 11 (recalled, to verify). Packing of cubes in tori relates to Keller-type problems.
- **Dot-product and sign-pattern representations of graphs** (Fiduccia–Scheinerman–Trenk–Zito; sign-rank).

**Where it differs:** none of these has a family of spaces sharing one apex-pairing geometry, the band constraint d ≥ 0 that the slab imposes, or the reading "how many axioms does a pattern of mutual opposition force". The combinatorics is borrowed and named as such. The **law** (one A ≤ 3, m axioms < 4^m and super-multiplicative, the poles as an opposition-free colouring) is new for the theory.

### Why it could be a breakthrough

- It is the first theorem with **a family of axioms as its subject** that does not violate S41. It counts the axioms a pattern forces, never which ones.
- It turns "cross-axiom comparison is deferred" into a definite object (the joint opposition pattern) with a definite law and a single constant Θ_Ob.
- It gives the quarter-turn pole spacing a theorem-level role.
- The super-multiplicativity (11 > 9) is a genuinely non-obvious structural fact: two local spaces together separate more than their product. That is a precise sense in which multiple axioms are not just independent copies.

### Why it is not known mathematics relabelled

The counting tools are known and are cited as such: positive dependence, pigeonhole, strong-product independence. What is not known is the object they are applied to:
- the ruled Obelisk pairing restricted to the slab outside a 45° cone;
- read across a family of spaces that the rulings declare distinct but congruent;
- with the specific consequences that opposition is frame-free, the four pole-sectors are opposition-free, one A caps at 3, and k mutually opposed contents force ≥ log₄ k axioms.

The pass-1 failure mode was presenting a dual cone as a new object. Here the borrowed theorems are labelled as borrowed. The claim is the theory-level law and its falsifier, plus one open constant (Θ_Ob ∈ [√11, 4]) that the theory itself raises.

### Self-score: 6.5 / 10

---

## P08-cross-axiom-b — The asymmetric witness: records can refute "one A", never confirm it

### Plain statement

Under one A, every content keeps its ray at every moment (A10 across moments, ruled). With the ruled pairing, three things follow:

1. **Ray fingerprint.** The heights of a content set, and the angles between their directions, form a pattern that cannot change from moment to moment inside one A's space. The pattern is independent of which pole is called 0°, and of mirror labelling.
2. **Opposition can only be lost inward.** Between two persisting contents, opposition can stop only if at least one of them moved inward (departure fell) or ceased. Moving outward never ends an opposition (ray dominance applied to pairs).
3. **Asymmetry.** If two records show a fingerprint change, or an opposition lost while neither content moved inward, they cannot both be accurate records of one A's space. Either a record is inaccurate, or the space changed, which by S23 means the A changed. Conversely, **no** pair of records can prove that the A did **not** change. Two different A's can produce identical records, because the cone is the same for every A (S49) and nothing in a record carries A (S41).

This makes S23's own dichotomy ("invalidate that application of the model or reveal that the … axiom was not actually operative") **checkable from records**, without computing an A.

### Formal statement (gloss on every line)

```
(b1) Φ_A(C) := ( (h(c))_{c∈C} , (cos Δθ(c,d))_{c,d∈C} )
```
- The fingerprint of a content set in A's space: the contents' heights and the cosines of the angles between their directions. It does not depend on where 0° is or on orientation.

```
(b2) ∀ t, t' moments of one A's space, ∀ C persisting:  Φ_A(C at t) = Φ_A(C at t')
```
- Inside one A's space the fingerprint is constant across moments (from A10 across moments, ruled).

```
(b3) e, e' express c ; f, f' express d ; dep e ≤ dep e' ; dep f ≤ dep f' ; Opp (pt e) (pt f)  ⇒  Opp (pt e') (pt f')
```
- Opposition is an up-set in departure on fixed rays: if both contents stayed put or moved out, an opposition persists.

```
(b4) Witness(r₀, r₁) :⇔ fingerprint differs on shared content
                       ∨ ∃ c,d : Opp at r₀, ¬Opp at r₁, neither moved inward
```
- A witness pair of records: a change no single space allows.

```
(b5) Witness(r₀, r₁)  ⇒  ¬ ∃ one Placement realizing r₀ and r₁ accurately
```
- Witnessed records are not two accurate records of one A's space.

```
(b6) ∀ r₀ r₁ realizable in one A's space, ∀ a ≠ b in Ax,  ∃ model with r₀ in space a, r₁ in space b
```
- **Non-confirmation:** any record pair consistent with one A is equally consistent with two different A's. Sameness of A is never a consequence of records (a Padoa-style independence).

```
(b7) records alone determine ¬SameA only, never SameA, and never which A
```
- The asymmetry: refutation is possible, confirmation and identification are not (S41 kept).

### What it adds

- A records-level **audit** of whether two windows' records can lie in one local space, using only:
  - which content pairs oppose;
  - whether each content moved inward or outward;
  - optionally, the ray fingerprint.
- No coordinates beyond these, no drawing rule, no normalization, no L2.
- It turns S23 from a prohibition into a decidable consistency check. It adds a precise impossibility: no consistency check can certify sameness of A.

### What it requires

A10 across moments (ruled, CANON §3b); the pairing; ray dominance (`exprInterior_rayDom`, `no_migration` in Breakthrough.lean); A1/A2 (spaces abstract per A); S49 (same cone, so geometry cannot tell A's apart).

### ADDED assumptions

1. **ADDED:** records show, for shared content, either places or at least the opposition pattern and each content's inward/outward motion between the two records. The rulings let L3 read only the two gaps (G16/S44). This witness reads more than L3 does, and is not a reading.
2. **ADDED:** "accurate records" in the sense of T11. Record accuracy stays each application's measurement matter (G13/S44). So a witness is always "a record is inaccurate **or** the space changed". It never decides between the two.
3. **ADDED:** two records compared by the witness may come from different windows or invocations. That is the point: the witness is a cross-invocation statement. It produces no verdict and no number.

### Rulings touched or conflicted

- **Uses:** A10 across moments (ruled 2026-10-12); S23 (the dichotomy it operationalizes); S10/S11 (axiom invariance); S41 (b7 is exactly "never which A").
- **Possible tension:** G16/S44 (L3 reads two records only). The witness is not L3 and does not change any verdict. It must be presented as a separate audit, outside the State Law.
- **Interacts with an earlier pre-ruling proposal** (deep-pass-3, 2026-10-10): the "re-articulation of the same A" reading (revising the label, not A). In geometric terms, a re-articulation must leave every ray, and so the fingerprint, unchanged. A declared re-articulation whose records witness (b4) is refuted. That earlier material is application/OS vocabulary and is not ruled; it is only cross-referenced here.

### Open items served

- **Cross-axiom frame:** what can be decided across two spaces without selecting A (difference, yes; sameness, no; identity, never).
- **Measurement:** a check that uses less than full coordinates.
- **Internal motion:** opposition changes must be carried by departure changes (b3), never by rotation, because rays are locked. This sharpens C14's "circulation needs locked rays".

### Theorem it would enable (Lean target, not proved)

```lean
-- (b3) opposition persists under outward motion of both contents, inside one placement
theorem opp_persists_outward (P : Placement Ct Ex) {e e' f f' : Ex}
    (hc : P.expresses e = P.expresses e') (hd : P.expresses f = P.expresses f')
    (he : (P.place e).departure ≤ (P.place e').departure)
    (hf : (P.place f).departure ≤ (P.place f').departure)
    (h : Opp (pt P e) (pt P f)) : Opp (pt P e') (pt P f')

-- (b6) non-confirmation: the same placement data lives in two distinct spaces
theorem sameA_not_determined {Ax Sp : Type*} (S : Spaces Ax Sp) {a b : Ax} (hab : a ≠ b)
    (P : Placement Ct Ex) :
    ∃ (Pa Pb : Placement Ct Ex), Pa = P ∧ Pb = P ∧ S.space a ≠ S.space b
```

(b6) is near-trivial as stated. Its content is that the encoding has no field through which a record could carry A. The substantive target is (b3), from `pair_rayDom` and `no_migration`.

### Falsifier

- **Mathematical:** a single placement in which two persisting contents both move outward and stop opposing. (b3) says this cannot happen.
- **Empirical (HYPOTHESIS HY-P08b):** in a system whose reference is believed constant across a stretch, mapped with a declared placement, witnessed record pairs should cluster at independently documented reference changes or at known measurement faults. They should not occur in stretches where both the reference and the instrument are independently known to be stable. A falsifying observation: frequent witnesses in a stretch independently certified stable on both counts. That would mean A10 across moments, or the pairing, does not fit that system's mapping. Kinds of system:
  - controlled physical systems with a set point that is changed at logged moments (the logged set-point change is the independent record);
  - cell populations switched between media.

### Nearest prior work

- **Popper's asymmetry of falsification and verification.**
- **Padoa's method of undefinability** (two models agreeing on all other primitives).
- **Incomplete invariants.** An invariant that differs proves non-equivalence; equality proves nothing (knot invariants, graph-isomorphism certificates).
- **Change-point detection in statistics.** It detects change without identifying the regime's label, but it uses distributions, not a geometric up-set.
- **Inside the project:** the pre-ruling "re-articulation" audit (deep-pass-3, 2026-10-10), which was not geometric.

**Where it differs:** the witness is a geometric monotonicity law (opposition is an up-set on locked rays) that exists only because A10 across moments and the pairing are ruled. The asymmetry is forced by S49 + S41 together: the same cone everywhere, and A never in the data.

### Why it could be a breakthrough

- It gives the theory its first cross-invocation statement that is neither a reading nor a selection of A.
- It makes S23, which is Will's own words about what an axiom change means, testable.
- The asymmetry (refute yes, confirm never, identify never) is a clean structural characterization of what the record can know about A. It is the epistemic counterpart of S41, stated geometrically and without any human-only verb.

### Why it is not known mathematics relabelled

Pieces are standard (monotonicity of a bilinear form along rays; Padoa-style independence). The law is theory-specific. **Opposition between persisting contents can end only by inward motion or cessation** is the pairwise analogue of the ruled two-routes law, and is not in pass 1 (C06 is about volume, not pairs). Applying it to separate "same space" from "different space" is new. The asymmetry is weaker as mathematics and is honestly near-tautological in Lean. Its value is in fixing the scope of what records can say about A.

### Self-score: 5 / 10

---

## P08-cross-axiom-c — The comparability ladder: what compares across A at each level of declared structure

### Plain statement

Every cross-axiom comparison needs some structure to be shared between the two spaces. The rulings supply some of it (the same cone, true scales). The rest would be ADDED. This candidate orders the comparisons into a ladder, rung by rung. On each rung it proves which comparisons hold and that the next rung's comparisons fail without the added structure. Its sharpest result is the floor for readings. If two invocations' normalizations and L2 measurements are declared independently, **the only meaningful comparison between their readings is the pair of signs** (and whether each is zero). Any statement such as "V under A exceeds V under B" changes truth value under an admissible change of normalization, so it is not a statement about the systems.

The rungs:
- **R0, never:** A itself (S41). No rung compares, ranks or selects A.
- **R1, frame-free and unit-free:** opposition pattern (candidate a); ray fingerprint angles (b); the signs of L3 and V; which of Absent/Inoperative/Unsigned/Reading holds.
- **R2, needs only S49 (same cone, true scales; ruled):** departures, relative reach ρ, gap, IRV, ι, raw change in gap (rawChange). These compare across A **as numbers in one unit**, because the cone and its unit are the same for every A.
- **R3, needs pole alignment (ADDED; C13's attack showed it is not verbatim in S49):** directions themselves, directional offsets, which pole a content leans to.
- **R4, needs a common normalization n (ADDED):** order and size of L3 across A.
- **R5, needs a common L2 measurement (ADDED; S28 item 3 makes measurement each application's own):** order and size of V across A.

### Formal statement (gloss on every line)

```
(c1) Meaningful(Φ) :⇔ ∀ admissible transformations τ of the unshared structure,  Φ(τ data) ↔ Φ(data)
```
- A cross-axiom statement is meaningful when its truth survives every admissible change of what the two spaces do not share.

```
(c2) R2:  for any isometry g of the template fixing the apex, height and pairing,  dep(g p) = dep p,  gap(g S) = gap S,  IRV(g X) = IRV X
```
- Departure, gap and interior residual are unchanged by every symmetry of the cone, so they compare across A without a frame.

```
(c3) R3 fails without alignment:  ∃ g (rotation about the axis),  direction(g p) ≠ direction p
```
- Directions change under relabelling 0°, so comparing directions across A needs the ADDED alignment.

```
(c4) R4/R5 floor: let Rel ⊆ [−1,1]² be meaningful under independent admissible n_A, n_B (A11).
     Then for y₁,y₂,y₁',y₂' in the image with sign yᵢ = sign yᵢ' :  Rel(y₁,y₂) ↔ Rel(y₁',y₂')
```
- If the two normalizations are chosen independently, any meaningful relation between two L3 values depends only on their signs (including zero).

```
(c5) same for V = L2 · L3 when L2 measurements are declared independently (any strictly increasing rescaling of (0,1] fixing positivity)
```
- With independently declared L2 measurements, V across A compares only by sign.

```
(c6) R4 with a common n:  L3_A < L3_B ⇔ rawChange_A < rawChange_B  (n strictly increasing)
```
- With one shared normalization, L3 order across A equals raw-change order, which is already R2.

### What it adds

- A single map of the cross-axiom frame. It tells Will which comparisons are already available under the rulings (R1, R2), which need a further ruling (R3–R5), and which are never available (R0).
- A proved floor: readings compare across A only by sign, unless something is added.

### What it requires

S49 (same cone, true scales); A11 (admissible normalizations); S28 item 3 (L2 measurement per application); S44 (L2 received, never computed); S41.

### ADDED assumptions

1. **ADDED:** the notion of meaningfulness (c1), with the admissible group on each rung as stated. In particular, independent L2 measurements are modelled as admissible strictly increasing rescalings of (0,1]. The rulings say only that measurement is declared per application. They say nothing about how two declarations relate.
2. **ADDED (rung R3):** that the pole placement holds for every A, if alignment is wanted.
3. **ADDED (rungs R4, R5):** a common n, or a common L2 measurement, if wanted. None is selected here.

### Rulings touched or conflicted

S41, S49, A11/S45, S28 item 3, S44. No conflict found. It makes explicit that S45's "no formula selected" has a cross-axiom cost: without a shared n, readings compare only by sign.

### Open items served

Cross-axiom frame (the map); normalization (what choosing a common n would buy); measurement (what a common L2 measurement would buy).

### Theorem it would enable (Lean target, not proved)

```lean
-- (c4): a relation on pairs of L3 values that is invariant under independent admissible
-- normalizations depends only on the signs of the raw changes.
theorem cross_L3_sign_only (Rel : ℝ → ℝ → Prop)
    (hRel : ∀ (n₁ n₂ n₁' n₂' : Normalization) (r₁ r₂ : ℝ),
      Rel (n₁ r₁) (n₂ r₂) ↔ Rel (n₁' r₁) (n₂' r₂))
    {r₁ r₂ r₁' r₂' : ℝ} (h1 : SignType.sign r₁ = SignType.sign r₁')
    (h2 : SignType.sign r₂ = SignType.sign r₂') (n : Normalization) :
    Rel (n r₁) (n r₂) ↔ Rel (n r₁') (n r₂')
```

Proof idea: for r ≠ 0 and any target y ∈ (−1,1) of the same sign, n(x) = tanh(artanh(y)·x / r) is admissible (0 ↦ 0, strictly increasing, bounded by 1) and sends r to y. Chain the invariance through such normalizations.

### Falsifier

- **Mathematical:** a non-sign relation (e.g. "L3_A ≥ L3_B") that stays invariant under all pairs of admissible normalizations. (c4) says none exists.
- **Empirical (HYPOTHESIS HY-P08c):** two applications on one system under two declared axioms should not show any stable cross-axiom ordering of V magnitudes that survives re-declaring either side's L2 measurement or normalization. A stable ordering that survives every admissible re-declaration would show that the two applications share hidden structure, which they must then declare. Kind of system: any system mapped under two axioms with two independently calibrated instruments, such as two sensor suites on one physical process.

### Nearest prior work

- **Representational measurement theory:** Suppes–Zinnes (1963) on meaningfulness; Krantz–Luce–Suppes–Tversky; Narens on meaningfulness and invariance.
- **Klein's Erlangen programme:** geometry as the invariants of a group.
- **Weyl's first fundamental theorem for O(n):** inner products are complete invariants (already cited against C13).

**Where it differs:** the rungs, groups and floor are specific to Obelisk's mixed structure. The geometry is on an absolute scale fixed by one cone for every A. The readings are on an ordinal-per-n scale (A11), with a per-application L2.

### Why it could be a breakthrough

It probably is not one on its own. It is the scaffold that tells Will exactly what a ruling on the cross-axiom frame would have to supply, and what each possible ruling would buy. Its proved floor (sign only) is a sharp and non-obvious consequence of S45 + S28 item 3 taken together.

### Why it is not known mathematics relabelled

The mathematics is known meaningfulness theory, and is labelled as such. The new content is the **assignment**: which Obelisk quantities sit on which rung under the current rulings. That assignment depends on S49, A11, S28 item 3 and S41. Its consequence (readings compare across A by sign only, geometry compares fully) is not stated anywhere in the record.

### Self-score: 4 / 10

---

## Notes for wave 2

- Candidate a is the deep one. Its parts:
  - **Proved on paper:** the one-space bound of 3, the pole-sector colouring, and the 4^m upper bound.
  - **Checked numerically:** N(2) ≥ 11.
  - **Recalled, to verify in a search wave:** N(2) = 11 via Hales' strong-product formula, and the status of Θ_Ob (open constant in [√11, 4]).
- `joint_capacity_le` and `joint_capacity_two` look short in Lean. `no_four_opposed` is a real proof.
- Candidate b's (b3) is the pairwise analogue of the ruled two-routes law and could be merged with any wave-1 "opposition dynamics" candidate.
- Candidate c pairs naturally with any normalization or measurement lens.
