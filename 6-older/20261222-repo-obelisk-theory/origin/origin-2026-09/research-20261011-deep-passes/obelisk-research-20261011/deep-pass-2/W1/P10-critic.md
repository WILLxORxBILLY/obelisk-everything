# P10 — Critic of the extended theory (WAVE 1, deep pass 2)

**Status: PROPOSED. Nothing here is Obelisk theory.** Every assumption no ruling supplies is marked **ADDED**. Rulings are cited by number. No web search was used. Numerical checks: pure-Python Monte Carlo, 120,000 uniform points in the cone (scratchpad only).

## 0. In plain words

I looked for holes in the theory as it stands now that the interior (the dual interior I(σ), its residual IRV and share ι) is ruled. I found three. One is deep.

1. **The inside and the outside measure "closeness to the surface" in different units, and they part company exactly at A's own level.** The outside gap is controlled by plain departure. The interior share ι is controlled by departure *divided by the cone's radius at that height* (equivalently, the angle at A). Near A the cone is thin, so a tiny departure there is a large relative departure. Result: a state can come as close to the surface as you like in departure while ι stays fixed, or even equals 1. The two residuals have the same zero (pass 1) but not the same "nearly zero". So the "never zero" form of H1 has an exact inside twin, but the "tends to zero" form, the one closest to Will's words "asymptotic limit", does not. The split happens only through content sitting at, or crowding toward, A's level. I prove where it fails, give the explicit rate when it holds, and propose one small rule that closes it: **A's level is reserved for A** (extending S49 review item 3 from the apex point to the apex level).
2. **The encoded compatibility order fights the interior.** The encoding (A12/T12, `CompatFn`) ranks compatibility by departure *across all contents*. S51's own words rank it "across all potential expressions of that content", i.e. along one ray. Under the global encoding, an expression with almost full compatibility near A can leave half of the interior unaccounted, while a far-departed expression near the base leaves almost none. I prove this reversal for every admissible compatibility function and propose bringing the encoding back to S51's per-ray wording. As an optional ADDED companion: the only cross-content order that agrees with the interior is the order by relative departure.
3. **Zero interior residual cannot tell "nothing expressed" from "everything on the surface".** The dual of no expressions is the whole cone, so a void state has ι = 0 and (under hull or shadow) gap 0. H1 is then refuted by any void moment, and the ruled zero law "IRV = 0 ⇔ every departure is 0" is vacuously true for the void. Separately, records as encoded carry only gap numbers, which do not determine ι. I propose that the interior, like a reading, has **no number when nothing is expressed** (S28 item 2: "absence has no number"), and I state what a record must show for ι to be read (each content's outermost departure, which suffices for ι and for the gap under hull and shadow).

## 1. Shared notation (ADDED names; all built from approved primitives)

A place p has height h_p ∈ [0,1], direction θ_p and axis distance r_p. Measured from A: fromA(p) = (x_p, 1 − h_p) (pass-1 `fromA`, ruled pairing ⟨⟨q,p⟩⟩ = pair(fromA q, fromA p)).

| Name | Definition | Plain |
|---|---|---|
| d(p) | r_p − (1 − h_p) (D2, ruled) | departure |
| ρ(p) | d(p)/(1 − h_p) if h_p < 1; +∞ if h_p = 1 and r_p > 0 | **relative departure** (ADDED name): departure measured in units of the cone's radius at that height |
| ψ(p) | arctan(r_p/(1 − h_p)) − π/4 ∈ [0, π/4] (= π/4 at h_p = 1) | **angular departure** (ADDED name): the angle at A by which p lies beyond the surface. ρ = tan(π/4 + ψ) − 1 |
| τ_t(p) | `towardA t p`: fromA(τ_t p) = t · fromA(p), t ∈ (0,1] | contraction toward A along the line through A (pass-1 Lean name) |
| d_max, ρ_max, ψ_max | maxima over the expressions of a finite state | |
| h* | largest height among the departing expressions of a state | |
| F(ρ) | f(1/(1+ρ)), f(a) = (arccos a − a√(1−a²))/π (pass-1 W7) | one expression's carved share as a function of ρ |
| gap_H, gap_Sh | gap under the hull / shadow candidate drawing (pass-1 `gapOf (convexHull ℝ)`, `gapOf shadowCl`) | candidate drawings only, never selected |

Monte Carlo confirmation that one expression's carved share depends only on ρ (equivalently ψ), not on height or departure separately: (h, d) = (0.95, 0.05), (0.99, 0.01), (0.5, 0.5) all have ρ = 1, ψ = 18.43°, and all give ι = 0.194 (F(1) = 0.1955).

---

## P10-critic-a: Two units of closeness. The interior's "nearly zero" is relative departure; the split of H1's limit forms lives at A's level; reserve A's level for A

**Kind:** theorem + rule (one rule change proposed).

### Plain statement

Pull every expression of a state toward A along its line through A, by any factor t between 0 and 1. Every departure shrinks by the same factor t, so the outside gap (hull or shadow) goes to zero as t → 0. But the interior share ι does not change at all, because whether a place opposes another depends only on directions at A. So "all expressions come arbitrarily close to the surface" does not make ι small. ι is controlled by the largest **relative** departure instead: it lies between F(ρ_max) and 2ρ_max. The gap is controlled by the largest plain departure: it is at most π·d_max·(1 + d_max). Since d ≤ ρ always, ι going to 0 forces the gap to 0. The converse fails exactly when departing expressions sit at or crowd toward A's level: two expressions at A's own level, on opposite sides, give ι = 1 however small their departures. With a fixed finite set of contents (A10 across moments, now ruled) all strictly below A's level, the two forms agree, with an explicit rate: ι ≤ 2·d_max/(1 − h_top). So the one rule "no content ray at A's level" makes the inside and outside forms of H1 agree for every encoding, not only for "never zero".

### Formal statement (gloss on every line)

| # | Line | Plain gloss | Basis |
|---|---|---|---|
| a1 | d(τ_t p) = t·d(p); h(τ_t p) = 1 − t(1 − h_p); ρ(τ_t p) = ρ(p); ψ(τ_t p) = ψ(p) | Pulling toward A scales departure by t and leaves relative and angular departure unchanged. | algebra on D2; `towardA` |
| a2 | I(τ_t[σ]) = I(σ), hence IRV(τ_t[σ]) = IRV(σ), for every t ∈ (0,1] | The accounted interior is unchanged by pulling the expressions toward A. | ruled pairing is homogeneous: pair(y, t·z) = t·pair(y, z), sign kept for t > 0 |
| a3 | X finite in the slab, every d(p) ≤ D (D ≥ 0) ⇒ gap_H(X) ≤ π·D·(1 + D); gap_Sh ≤ gap_H | The outside gap is at most π·D·(1+D) when every departure is at most D. | departure p ↦ ‖x_p‖ + h_p − 1 is convex, so the hull lies in {d ≤ D}; slice volume ∫₀¹ π(1 + D − h)² dh − π/3 = π(D + D²) |
| a4 | σ finite, nonempty: F(ρ_max) ≤ ι(σ) ≤ min(1, 4ψ_max) ≤ min(1, 2ρ_max) | The interior share is pinched between two functions of the largest relative departure. | lower: I(σ) ⊆ I({e*}) (pass-1 W3) and W7; upper: every carved place lies at A-angle > π/4 − ψ_max from the axis, a band of share 1 − tan²(π/4 − ψ_max) ≤ 4ψ_max; ψ ≤ ρ/2 (arctan slope ≤ ½ beyond 1) |
| a5 | d_max ≤ ρ_max; and if h* < 1, ρ_max ≤ d_max/(1 − h*) | Relative departure always bounds departure; the reverse holds with a factor that blows up at A's level. | 1 − h ≤ 1 |
| a6 | Run (σ_s), finite states: ι_s → 0 ⇔ ρ_max,s → 0 ⇒ d_max,s → 0 ⇒ gap_H,s → 0 | If the interior share tends to zero, the outside gap does too (under hull or shadow). | a3, a4, a5 |
| a7 | Two expressions at height 1, directions θ and θ + π, any axis distances ε₁, ε₂ > 0: ι = 1. One such expression: ι = ½ exactly | At A's own level, expressions carve half or all of the interior, whatever their (tiny) departures. | the carved set is an open half-cone; two opposite halves cover all but a plane of volume 0 |
| a8 | Witness family: three expressions at height 1 − δ, axis distance 2δ, directions 0, 2π/3, 4π/3 (each departure δ, ρ = 1): ι = 0.586 for every δ ∈ (0, 1), while gap_H ≤ π·δ(1 + δ) → 0 | A concrete run that approaches the surface in departure while ι stays fixed (Monte Carlo: 0.5859 at δ = 0.1 and δ = 0.001). | a1–a3 |
| a9 | **Rule R-a (ADDED; proposed change to S49 review item 3's scope):** every content ray has height < 1 | A's level, not just A's point, is reserved for A. | extends "the apex, which is A itself and reserved for A" |
| a10 | Under R-a, with a fixed finite set of contents (A10 across moments) and h_top := max content height < 1: ι_s ≤ 2·d_max,s/(1 − h_top), so ι_s → 0 ⇔ d_max,s → 0 ⇔ gap_H,s → 0 (and the same with shadow; the last ⇐ uses that each content's single-expression hull adds positive volume continuous in its departure) | With A's level reserved, both residuals tend to zero together, at an explicit rate. | a3–a5, R-a |
| a11 | Consequently, for each H1 encoding (never zero; liminf zero; limit zero — the pending question), the inside and outside forms coincide under R-a and finitely many contents; without R-a they coincide for "never zero" only (pass-1 W16) | The choice among H1 encodings no longer depends on inside versus outside. | a10; W16 |

### What it adds

- The first statement about how the ruled interior **approaches** zero, not just when it is zero. Pass 1 proved the zero sets agree (W14); this shows the neighbourhoods of zero differ, by exactly the factor 1/(1 − h), and locates the disagreement at A's level.
- A clean invariance: the interior is **scale-free at A** (degree 0 under contraction toward A); departure and gap are degree 1. This is why no function of departures alone can bound ι.
- An explicit rate (a10) usable by any application that reports ι next to the gap.
- A one-line rule (R-a) that removes the only source of disagreement, and that reads Will's "A itself is exactly the apex" at the level where it matters.

### What it requires

The ruled pairing, I(σ), IRV, ι (3b); D2 departure; A10 across moments (ruled); the hull or shadow candidate for the gap statements (candidates only); finiteness of states for a4–a10.

### ADDED assumptions

1. ADDED names ρ, ψ, τ_t (definitions, no content).
2. ADDED rule R-a (a9). This is a rule change, named below.
3. ADDED: finitely many expressions per state; a fixed finite set of contents across a run (a10).
4. ADDED (gap lines only): the hull or shadow candidate drawing, the same at every moment.
5. ADDED (a11): the three H1 encodings are those listed as pending (CANON 3c); none is selected.

### Rulings touched or conflicted

- **S49 review item 3 / A13**: R-a widens "the apex is reserved for A" to "A's level is reserved for A". Currently A13 allows off-axis expressions at height 1 (departure = axis distance). Worth it: these are exactly the places where the interior and outside readings disagree, and where an expression of near-full compatibility carves half the interior.
- **G25/S50, T17 (H1)**: unchanged; H1 stays a hypothesis. a11 informs the pending encoding question without answering it.
- **3b limits**: ι never enters L3/V/the State Law; a4 and a10 compare ι with the gap only as companion quantities.
- **G18/S49 (height is a true scale)**: untouched; ρ is a derived ratio, not a new scale.
- **S41**: A is only the origin of the pairing and the centre of the contraction τ_t; nothing computes, selects or sets A.

### Open items served

The interior and its residual (its limit behaviour); H1 encodings; measurement (an explicit modulus, and the pass-1 caveat "ι has no continuity bound near A" is replaced by its exact cause and cure); the meaning of 45° (weakly: under the pairing the band of A-angles outside the cone, (45°, 90°], and the band inside, [0°, 45°), have equal width, which is why ψ ∈ [0, π/4] maps one-to-one onto carved bands — conditional on the pairing, like pass-1 C04, and not claimed as closing the question).

### Theorem it enables (Lean-precise)

```lean
-- in namespace Obelisk.Deep.Breakthrough; departure of a Point:
def depP (p : Point) : ℝ := ‖p.1‖ - (1 - p.2)

theorem contraction_split (X : Set Point) (hX : X.Finite) (hslab : ∀ p ∈ X, p ∈ slab)
    {t : ℝ} (ht0 : 0 < t) (ht1 : t ≤ 1) {D : ℝ} (hD0 : 0 ≤ D) (hD : ∀ p ∈ X, depP p ≤ D) :
    exprInterior (towardA t '' X) = exprInterior X ∧
    (∀ p ∈ X, depP (towardA t p) = t * depP p) ∧
    gapOf (convexHull ℝ) (towardA t '' X) ≤ Real.pi * (t * D) * (1 + t * D)

theorem Alevel_pair (ε : ℝ) (hε : 0 < ε) :
    irv {((ε • e0 : Plane), (1 : ℝ)), (((-ε) • e0 : Plane), (1 : ℝ))} = Real.pi / 3
```

First conjunct: `pair` is linear in its second argument and `fromA (towardA t p) = t • fromA p`. Second: `‖t • x‖ = t‖x‖`. Third: convexity of `depP` puts the hull inside {depP ≤ tD} ∩ slab, then `volume_slices` with r z = 1 + tD − z. `Alevel_pair`: the carved set is {q ∈ cone : (q.1) 0 ≠ 0} up to the plane {(q.1) 0 = 0}, which has volume 0. Both are within reach of the existing API; a4's upper band bound needs `volume_slices` with r z = (1 − z)·tan(π/4 − ψ) and is harder.

### Falsifier

**HY-a (HYPOTHESIS):** systems that approach their reference do so **uniformly in relative departure**: in a run whose records show d_max → 0, ρ_max → 0 as well (so the interior and outside readings of H1 agree in practice, even without R-a).

*Falsifier:* a run of at least 50 records with d_max decreasing toward 0 while ρ_max stays above a fixed c > 0, i.e. a **self-similar contraction toward A** (relative offsets kept, absolute offsets shrinking). Any such run refutes HY-a for that system and shows R-a (or a declared bound on h_top) is needed for the interior reading of H1.

*Kind of system:* under a declared mapping in which height orders components from material to constitutive, multi-component relaxing systems with components near the top: e.g. a growing needle-shaped crystal whose tip region narrows (tip facets at small reference radius; self-similar tip shapes are the natural rival), or a stratified column whose top layers are mapped near A. Each test checks a declared mapping, not Obelisk itself (§8).

### Nearest prior work

- Homogeneity of conic quantities: solid angles and conic intrinsic volumes are invariant under scaling (degree 0) — standard; the map x ↦ x/‖x‖ is discontinuous at the vertex.
- Hausdorff continuity of convex hulls; convexity of x ↦ ‖x‖ + h.
- Pass-1 W7 (one-expression share), W14/W16 (zero sets agree, "never zero" equivalence), and the pass-1 caveat "ι has no continuity bound near A".
- Self-similar solutions approaching a vertex (needle-crystal tip shapes) as the physical rival to HY-a.

Where it differs: the mathematics is elementary. What is new is the theory-level conclusion: the ruled interior and the outside gap measure closeness to the surface in different units (relative versus absolute departure); their limit forms of H1 diverge exactly through content at or crowding toward A's level; the explicit modulus 2/(1 − h_top); and the rule that closes the split.

### Why it could be a breakthrough

It turns the ruled interior from a zero-test into a quantitative companion of the gap with a proved rate, and it shows the theory has two natural units of "closeness to the surface", one centred on A (angle, relative departure) and one on the axis (departure). Will's H1 is about approach ("asymptotic limit"); this is the first result that says when "approach" means the same thing inside and outside, and what single geometric fact (A's level) decides it.

### Why it is not known mathematics relabelled

No new mathematical theorem is claimed; the mathematical inputs are homogeneity and convexity. The result is not a relabelling of any of them: the object compared (the dual interior's share of a fixed self-dual reference versus a drawn exterior's excess volume), the conclusion (H1's limit encodings split inside/outside; agreement iff no departing content at A's level, with rate 2/(1 − h_top)), and the rule are specific to this theory and answer open items (interior, H1 encodings, measurement) that known results do not address.

**Self-score: 7/10.**

---

## P10-critic-b: The compatibility encoding is global; S51 is per content. The global order reverses the interior's order; bring the encoding back to S51's wording

**Kind:** theorem (no-go) + rule (encoding change) + optional ADDED companion.

### Plain statement

The approved encoding A12/T12 (`CompatFn`, a single function of departure) compares compatibility across all contents: less departure anywhere means more compatible. S51's own words are narrower: "the further out means further departure means lower degree of compatibility across all potential expressions **of that content**" — along one ray. The global reading collides with the ruled interior: for every admissible compatibility function, an expression at A's level with tiny departure is more compatible than a base expression with large departure, yet it leaves half the interior unaccounted while the other leaves less than half. More generally, at any two heights, departure order and interior order disagree on a whole band of pairs. Proposed fix: compare compatibility by departure **only within one content's ray**, exactly as S51 says. Optionally (ADDED): if a cross-content order is wanted, the only one that agrees with the interior is the order by relative departure ρ.

### Formal statement (gloss on every line)

| # | Line | Plain gloss | Basis |
|---|---|---|---|
| b1 | compat(e) = c.f(d(e)) with c : CompatFn, f strictly decreasing on [0,∞), f(0) = 1, f > 0 | The encoding: one function of departure for all contents. | A12, T12, `CompatFn` (S52 geometry item) |
| b2 | For every c : CompatFn, every ε > 0 and every D > ε: with p at height 1, axis distance ε, and q at height 0, axis distance 1 + D: c.f(d(p)) > c.f(d(q)) and ι({p}) = ½ > ι({q}) = F(D) | The more compatible expression leaves more of the interior unaccounted. | a7; W7 (F(D) < ½ for finite D) |
| b3 | For any heights h₁ > h₂ (both < 1), the pairs with d₁ < d₂ and ρ₁ > ρ₂ form a set of positive measure (d₂(1−h₁)/(1−h₂) < d₁ < d₂) | The reversal is not an edge case at A's level; it happens between any two heights. Example (Monte Carlo): h = 0.9, d = 0.05 carves 0.110; h = 0, d = 0.3 carves 0.065. | a1, b4 |
| b4 | ι({p}) depends only on ρ(p), and is strictly increasing in it: ι({p}) = F(ρ(p)) | One expression's carved share is a function of relative departure alone. | a2 + rotation invariance (any two places with equal ρ are images under a rotation about the axis and a contraction toward A); W7/W8 for strict increase |
| b5 | **Rule R-b (proposed change to the encoding of G24/S51):** for expressions e₁, e₂ **of one content**, d(e₁) < d(e₂) ⇒ compat(e₁) > compat(e₂); and d(e) = 0 ⇒ compat(e) = 1. No cross-content order is supplied by departure | Compatibility ranks the potential expressions of one content, as S51 says. | S51 words; A12 narrowed |
| b6 | Under R-b, compatibility and interior carving agree on every ray: e₁, e₂ of one content, compat(e₁) > compat(e₂) ⇔ ι({e₁}) < ι({e₂}) (strict, for h < 1) | The fixed encoding never contradicts the interior. | b4; along a ray (h fixed < 1) ρ is strictly increasing in d |
| b7 | **Optional ADDED companion:** if an application wants a cross-content order ≼ with p ≼ q ⇔ ι({p}) ≥ ι({q}) ("less carving is at least as compatible"), then ≼ is exactly the order by ρ; any compatibility of the form g(ρ), g strictly decreasing with g(0) = 1, satisfies R-b | The only cross-content order consistent with the interior is relative departure. | b4 (F strictly increasing ⇒ the carving preorder is the ρ preorder) |

### What it adds

- A proved tension between two approved/ruled pieces (the compatibility encoding and the interior) and a fix that makes the encoding match Will's own wording rather than adding anything.
- A concordance theorem (b6): after the fix, "more compatible" and "leaves less of the interior unaccounted" never disagree for expressions of the same content.
- A forced form (b7) for any future cross-content compatibility: relative departure, not departure.

### What it requires

A12/T12 (`CompatFn`), S51 words, the ruled interior (3b), A10 (rays fixed), pass-1 W7/W8, candidate a's a1–a2.

### ADDED assumptions

1. R-b is a proposed narrowing of the approved encoding (a rule change, named below), not an ADDED law.
2. b7's cross-content order is ADDED and optional; nothing requires a cross-content order.
3. ADDED name ρ (shared with a).

### Rulings touched or conflicted

- **G24/S51 encoding, A12, T12 (approved in S52 "the geometry")**: R-b narrows the encoding from global to per ray. Worth it because S51's words say "of that content", and the global reading makes an almost fully compatible expression carve half the interior (b2). T12 would become: "for expressions of one content, departure e₁ < departure e₂ → compat e₁ > compat e₂".
- **3b limit "ι is never called compatibility"**: respected; b6/b7 compare orders, they do not identify the quantities.
- **S31 (compatibility is not entailment)**: untouched.
- **D10 (Applicable)**: untouched.

### Open items served

The interior (its relation to compatibility); measurement (any application that ranks contents by compatibility now has a consistency requirement); receptor scope / language: none touched.

### Theorem it enables (Lean-precise)

```lean
theorem compat_vs_interior (c : CompatFn) {ε D : ℝ} (hε : 0 < ε) (hD : ε < D) :
    c.f (depP ((ε • e0 : Plane), (1 : ℝ))) > c.f (depP (((1 + D) • e0 : Plane), (0 : ℝ))) ∧
    irv {((1 + D) • e0, (0 : ℝ))} < irv {((ε • e0 : Plane), (1 : ℝ))}
```

(First conjunct from `c.anti`; second: the A-level expression carves exactly half (as in `Alevel_pair`), and the base expression carves strictly less than half — strict version of `carved_single_le_half` for height < 1.) And b4's "depends only on ρ":

```lean
theorem irv_single_eq_of_rho {p q : Point} (hp : p ∈ slab) (hq : q ∈ slab)
    (hp1 : p.2 < 1) (hq1 : q.2 < 1)
    (hρ : ‖p.1‖ / (1 - p.2) = ‖q.1‖ / (1 - q.2)) : irv {p} = irv {q}
```

### Falsifier

**HY-b (HYPOTHESIS):** where an application declares a cross-content ranking of compatibility from an independent criterion (for example, the frequency with which a content's expressions return to the surface after a disturbance), that ranking follows relative departure ρ, not departure d.

*Falsifier:* in at least 30 tracked contents spanning at least three heights, the independent ranking is predicted better by d than by ρ (rank correlation with d exceeds that with ρ by more than 0.2), especially among pairs in the reversal band of b3. That refutes HY-b and b7 for that mapping (R-b itself is untouched, since it makes no cross-content claim).

*Kind of system:* granular material settling against a conical wall (a literal cone as reference; contents = tracked grains at fixed heights and bearings); tracked facets of a crystal relaxing toward a reference cone-shaped form.

### Nearest prior work

- Orders on cones: the Löwner order on 2×2 symmetric matrices (the cone ≅ PSD matrices with trace ≤ 2; departure = −λ_min(M), CANON §4) ranks by absolute eigenvalue; scale-invariant (projective) comparisons, e.g. the Hilbert projective metric on cones, rank by direction. R-b/b7 is the choice between these two kinds of comparison.
- Pass-1 W7, W8 (ray dominance), and the pass-1 warning that ι "can reverse the departure order across heights" (1.6) — noted there as a reason never to call ι compatibility, not as a defect of the encoding.

Where it differs: pass 1 avoided the conflict by naming; this proves it is unavoidable for every admissible `CompatFn`, traces it to the encoding being stronger than S51's words, and gives the fix and the forced form.

### Why it could be a breakthrough

It is the first place where the newly ruled interior **corrects** an earlier encoding instead of sitting beside it, and it makes the theory's two notions of "close to A's ideal" (surface compatibility and the accounted interior) consistent. It also tells every future compatibility formula (still unselected) what form it must take if it crosses contents.

### Why it is not known mathematics relabelled

The mathematical content (scale-invariant versus absolute comparisons in a cone) is standard. The finding is a theory-level inconsistency between an approved encoding and a ruled construction, with a proof that no admissible compatibility function escapes it, a fix drawn from the ruling's own words, and a uniqueness statement for cross-content orders. None of that exists in prior work.

**Self-score: 5.5/10.**

---

## P10-critic-c: Void accounting. Zero interior residual cannot tell "nothing expressed" from "everything on the surface"; the interior has no number when nothing is expressed, and needs a record channel

**Kind:** rule + theorem.

### Plain statement

The ruled interior counts a place as accounted unless some expression opposes it. With no expressions at all, nothing opposes anything, so the whole cone counts as accounted: ι = 0. Under the hull or shadow candidates the gap is also 0. So the void state looks exactly like the perfect state where everything sits on the surface. This conflicts with the ruled ontology (reality is the interior; it is reached only through expressions) and with S24 (content not expressed is stateless). It also means H1, in any form and under any dominance-respecting candidate, is refuted by any moment with nothing expressed. Proposed fix, matching S28 item 2 ("absence has no number"): the interior residual has no number at a void state. Second gap in the same place: records as encoded carry only gap numbers (D7, `WindowData`), and the gap does not determine ι. For ι to be read, a record must show each expressed content's outermost departure; that one profile determines ι and the gap under hull and shadow.

### Formal statement (gloss on every line)

| # | Line | Plain gloss | Basis |
|---|---|---|---|
| c1 | I(∅) = cone; IRV(∅) = 0; gap_H(∅) = gap_Sh(∅) = 0 | No expressions: the whole cone is accounted and the drawn gap is zero. | definitions (empty intersection; hull of the cone is the cone) |
| c2 | W6 "IRV(σ) = 0 ⇔ ∀ e ∈ config σ, d(e) = 0" holds at σ = ∅ vacuously | The ruled zero law does not separate the void from the perfect surface state. | pass-1 `irv_eq_zero_iff` |
| c3 | For any run with some s such that config σ_s = ∅: ¬H1 (gap form, hull or shadow) and ¬(∀ s, IRV(σ_s) > 0) | H1 as encoded silently contains "no moment is void". | c1; `H1_iff_interior_hull` |
| c4 | **Rule R-c (ADDED):** ι(σ) and IRV(σ) are defined only when config σ ≠ ∅; at a void state the interior report is "absent" and carries no number | The interior, like a reading, has no number when nothing is expressed. | S28 item 2 by analogy; S24 |
| c5 | Under R-c: ι(σ) defined and = 0 ⇔ config σ ≠ ∅ ∧ ∀ e, d(e) = 0 | Zero now means "expressed and all on the surface", never "nothing there". | c4, W6 |
| c6 | Under R-c, H1's interior form quantifies over expressed moments: ∀ s, config σ_s ≠ ∅ → IRV(σ_s) > 0; and the pass-1 equivalence W16 holds with the same restriction on both sides | H1's inside and outside forms stay equivalent; the void question is separated out as its own statement ("every moment is expressed"), which Will may or may not want inside H1. | c3, W16 |
| c7 | Outermost profile of σ: Prof(σ) : {contents expressed in σ} → [0,∞), c ↦ max departure of c's expressions (finite σ, A10) | What each expressed content's furthest expression is. | pass-1 `Outermost`, W9 |
| c8 | Prof(σ₁) = Prof(σ₂) ⇒ I(σ₁) = I(σ₂), gap_H(σ₁) = gap_H(σ₂), gap_Sh(σ₁) = gap_Sh(σ₂) | The profile determines both residuals (under the candidates). | W9 for I; ray dominance: inner points of a ray lie in the segment from the surface foot to the outer point, hence in the hull/shadow |
| c9 | ∃ finite nonempty σ₁, σ₂ with gap_H(σ₁) = gap_H(σ₂) and ι(σ₁) ≠ ι(σ₂) | A record that shows only the gap cannot support ι. | one A-level expression of small departure (ι = ½) versus one base expression whose departure is chosen, by continuity of the hull volume, to give the same gap (ι = F(D) < ½) |

### What it adds

- Removes the void/perfection conflation from the ruled interior with one rule that mirrors an existing ruling's logic.
- Separates a hidden claim out of H1 ("no moment is void") so Will can decide it explicitly.
- States the minimal record content (the outermost profile) under which ι is readable from two records, as L3 is (S44/G16), and proves the gap alone is insufficient.

### What it requires

The ruled interior (3b); W6, W9, W16 from pass 1; A10 across moments; content identity across records (pass-1 ADDED item 6); finiteness; hull/shadow candidates for c8–c9 gap parts.

### ADDED assumptions

1. R-c (c4), ADDED.
2. ADDED: the record, when it is to support ι, shows Prof (c7). This is an application's measurement declaration (S44: record accuracy is each application's matter), not a State Law change.
3. ADDED: finitely many expressions; hull or shadow candidate for the gap parts.

### Rulings touched or conflicted

- **3b (ruled interior)**: R-c restricts the domain of ι/IRV to expressed states. It changes no value on any nonempty state.
- **G25/S50, T17 (H1)**: c6 proposes making the void clause explicit; the encoding "the gap is never zero" is unchanged unless Will chooses otherwise.
- **S28 item 2, S24**: used as the model for "no number".
- **D7, G16, S44 (records)**: untouched; the profile is an optional richer record, declared by the application. L3 is still read from the two gap numbers only.
- **S25/S26**: the word "observation" stays reserved for records and is not used in any theory line here.

### Open items served

The interior and its residual (domain); H1 (encoding hygiene); measurement (record sufficiency for ι).

### Theorem it enables (Lean-precise)

```lean
theorem void_indistinct : irv (∅ : Set Point) = 0 ∧ gapOf (convexHull ℝ) (∅ : Set Point) = 0

theorem profile_sufficient (P : Placement Ct Ex) (S₁ S₂ : Set Ex) (h₁ : S₁.Finite) (h₂ : S₂.Finite)
    (hprof : OuterLE P S₁ S₂ ∧ OuterLE P S₂ S₁) :
    exprInterior (placesOf P S₁) = exprInterior (placesOf P S₂) ∧
    gapOf (convexHull ℝ) (placesOf P S₁) = gapOf (convexHull ℝ) (placesOf P S₂)

theorem gap_not_sufficient : ∃ X Y : Set Point, X.Finite ∧ Y.Finite ∧ X.Nonempty ∧ Y.Nonempty ∧
    (∀ p ∈ X ∪ Y, p ∈ slab) ∧
    gapOf (convexHull ℝ) X = gapOf (convexHull ℝ) Y ∧ irv X ≠ irv Y
```

(`void_indistinct`: immediate. `profile_sufficient`: from `exprInterior_eq_of_outerLE` and `hull_domResp`. `gap_not_sufficient`: needs a continuity argument on hull volume; could be stated with an explicit pair once the hull volume of one point is computed.)

### Falsifier

**HY-c (HYPOTHESIS, a mapping check):** in a system whose application declares that L2 known positive on a window means something is expressed at every moment of it (the reading S24 suggests), no record inside such a window shows a void state.

*Falsifier:* a record inside a window with received L2 > 0 that shows no expressed content. Under the declared mapping that is contradictory data (either L2 or the record is wrong), parallel to the incompatible pairing of G02.

*Kind of system:* any system with intermittent components, e.g. an ensemble of oscillators that can all fall quiescent, or a reaction network whose tracked species can all drop below detection.

### Nearest prior work

- The convention that the dual of the empty set is the whole space (empty intersection); the "vacuous truth" pitfall in quantified encodings.
- S28 item 2's treatment of absence; G02's incompatible pairing.
- Sufficient statistics (here: the outermost profile as a sufficient record for both residuals).

Where it differs: the content is a theory-level hole (the ruled interior's zero conflates void with perfection; H1 hides a non-void clause) and a record-level gap (ι unreadable from gap-only records), with fixes that reuse existing rulings' logic.

### Why it could be a breakthrough

Modest. It is the kind of repair that prevents a later contradiction (a void moment "proving" perfect accounting, or "refuting" H1) and it gives the interior a readable channel between two records, which it currently lacks.

### Why it is not known mathematics relabelled

It claims no mathematics beyond definitions; its value is locating two holes in the extended theory and closing them in its own idiom (absence has no number; two records suffice when they show the profile).

**Self-score: 4.5/10.**

---

## Summary

| id | kind | one line | score |
|---|---|---|---|
| P10-critic-a | theorem + rule | ι is scale-free at A (controlled by relative departure, F(ρ_max) ≤ ι ≤ 2ρ_max); the gap by departure (≤ π d(1+d)); H1's limit forms split exactly through content at A's level; R-a "A's level is reserved for A" closes it with rate 2/(1 − h_top) | 7 |
| P10-critic-b | theorem + encoding fix | every `CompatFn` reverses the interior's order across heights; S51 is per content; narrow A12/T12 to one ray; any cross-content order consistent with the interior is ρ | 5.5 |
| P10-critic-c | rule + theorem | void state has ι = 0 and gap 0 like the perfect state; H1 hides "no void moment"; ι gets no number when nothing is expressed; the outermost profile is a sufficient record, the gap is not | 4.5 |
