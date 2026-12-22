# W1 / L09: Windows, gluing and scale

**Wave 1 (diverge). Lens 9: how readings compose across windows and scales.**
Every entry is PROPOSED (an extension) or HYPOTHESIS. **None of this is Obelisk's theory.** Will's standing rule applies: "Do not present your added laws as my theory." Every assumption that no ruling supplies is labelled **ADDED**. Prior work is not theory (§7; S31).

Lean: `lean-test/Obelisk/Deep/L09Windows.lean` (namespace `Obelisk.Deep.L09`). The theorems marked **proved** below are in that file. They use only `propext`, `Classical.choice` and `Quot.sound`, and they contain no `sorry`. Theorems marked **target** are stated precisely here but are **not proved**.

## The starting fact

Take two windows end to end, W₁ = (t₀, t₁] and W₂ = (t₁, t₂]. They share the record at t₁. Their union is W = (t₀, t₂].

- Raw change adds: raw(W) = raw(W₁) + raw(W₂). This is telescoping.
- L3 = n(raw) does not add.
- L2 is received per window and never computed (S44), so the theory says nothing about how L2 on W relates to L2 on W₁ and W₂.

The four candidates ask what does compose, what cannot, and what one stated condition would buy.

| ID | Candidate | Kind | One ADDED condition | Self-score |
|---|---|---|---|---|
| L09-windows-a | The gluing trilemma: additive readings need a container, and under one they force the cylinder-type normalization | theorem | a container: one finite region that holds every state space of the invocation | 7 |
| L09-windows-b | The log-gap: a unit-free reading that adds over windows and is defined everywhere exactly under H1 | measure | the measure of change depends only on the ratio of the end gaps (used only for the uniqueness claim) | 7.5 |
| L09-windows-c | The verdict class is local, and L2 is the only thing that fails to glue; L2 betweenness as a cross-scale contradiction flag | rule | L2 betweenness | 5 |
| L09-windows-d | The gap current: raw change splits over windows and over regions at once; every reading gets a four-pole profile | measure | records that resolve the residual by region, under a fixed partition | 5 |

---

## L09-windows-a. The gluing trilemma and the container normalization

### Plain statement

L3 over two chained windows is always fixed by the two parts' L3 values, by one rule:
1. undo n on each part;
2. add the results;
3. apply n again.

Call this the **n-sum**. It behaves like addition seen through n. It preserves order, it is associative, 0 is its identity, and every reading has an opposite.

The n-sum is never ordinary addition, for any admissible n. Three things cannot all hold:
- (i) L3 = n(raw change) (S45);
- (ii) L3 adds over chained windows;
- (iii) n is bounded on every real change (A11).

Add one stated condition: a **container**, meaning one fixed region of finite volume that holds every state space of the invocation. Then raw changes stay within [−R, R], where R = vol(container) − vol(cone). On that range, L3 adds exactly when n is a constant multiple of the raw change: n(x) = c·x with 0 < c ≤ 1/R. Only c = 1/R uses the whole scale, so that full closure (gap R → 0) reads exactly 1.

Will's cylinder candidate is that case, with R = 2π/3. So the cylinder is not merely a chosen cutoff: it is the only full-scale normalization under which readings add across windows, once a container is declared.

There is one sharp cost. The case c = 1/R cannot be extended outside [−R, R] to an n that is strictly increasing and bounded by 1 everywhere. Admitting it therefore needs A11 to be read on the container's range only. Any c < 1/R extends without trouble.

### Formal statement

```
W₁ = (t₀,t₁], W₂ = (t₁,t₂], W = (t₀,t₂]                 chained windows; the record at t₁ is shared
raw(W) = raw(W₁) + raw(W₂)                               raw change telescopes                      [proved: raw_glue, rawChange_glue]
x ⊕ₙ y := n(n⁻¹ x + n⁻¹ y)   on range(n)                 the n-sum; n⁻¹ exists because n strictly increases
L3(W) = L3(W₁) ⊕ₙ L3(W₂)                                 L3 glues through the n-sum, and the parts' L3 values alone
                                                         determine it                               [proved: L3_glue_determined]
(range n, ⊕ₙ, ≤) ≅ (ℝ, +, ≤) via n                       the n-sum is ordinary addition carried through n
0 ≤ L3(W₁), 0 ≤ L3(W₂) ⇒ 0 ≤ L3(W); strict if one is strict
                                                         sign glues                                 [proved: L3_glue_nonneg, L3_glue_pos]
¬ ∃ admissible n, ∀ a b, n(a+b) = n a + n b              NO-GO: no admissible n is additive         [proved: no_additive_normalization]
ADDED (container): ∃ K ⊇ cone, vol K < ∞, ∀ σ in the invocation, stateSpace σ ⊆ K
                                                         one fixed finite region holds every state space
R := vol K − π/3                                         the container's room
⇒ every recorded gap ∈ [0,R], every raw change ∈ [−R,R]  telescoping keeps every chain inside the room too
Characterization: n strictly increasing on [−R,R] ∧ n additive on [−R,R]
                  ⇔ ∃ c > 0, ∀ x ∈ [−R,R], n x = c·x     additive ⇔ linear                          [target]
bounded by 1 on [−R,R] ⇒ c ≤ 1/R;  c = 1/R ⇔ n(R) = 1    full scale only at c = 1/R
K = Will's cylinder ⇒ R = 2π/3, n = cylinderNorm          the candidate is the full-scale case
c = 1/R has no extension to all of ℝ meeting A11          the strict A11 bound excludes it
Chain law: Σᵢ L3(Wᵢ) = L3(W) ∈ [−1,1] for every chain     readings of any run sum into [−1,1]       [proved: chain_sum_container]
No container needed: gap ≥ 0 (T9), each of k windows shrinks raw ≥ δ > 0 ⇒ k·δ ≤ gap(t₀)
                                                         no unending run of uniform shrink          [proved: chain_shrink_bound]
```

### What it adds

- A structural reason to choose, or to refuse, a normalization. Asking readings to compose across windows collapses the open space of normalizations to a one-parameter linear family. That family needs a container, and its full-scale member is Will's cylinder.
- The open normalization item becomes three exact routes:
  - keep S45 and A11 and accept the n-sum (the status quo, now characterized);
  - declare a container and use a linear n (candidate a);
  - measure change by a ratio instead of a difference (candidate b).
- A record-level chain law: under the cylinder candidate, the readings of consecutive windows sum to the reading of the whole run, and that sum lies in [−1, 1].

### What it requires

- For the characterization: a container (ADDED). It is a uniform bound across the invocation's moments, which is stronger than A8's finite volume at each moment.
- Additivity is asked only of pairs whose sum stays in [−R, R]. Telescoping guarantees that every chain qualifies.

### ADDED

1. A container K for the invocation.
2. For c = 1/R only: A11's bound read on the container's range, not on all of ℝ.

### Rulings touched

- S45/G11: no formula is selected. This **characterizes** the normalizations; it does not select one. The cylinder stays a candidate.
- A11: the bound on all of ℝ against the bound on the reachable range (see ADDED 2). `cylinderNorm_props` already proves the bound only on |x| ≤ 2π/3.
- S50/G08 and A8: a container is stronger than finite volume.
- S27: no driving law is used.
- S31: the container is an analytical condition and does not enter the general theory.

### Open items served

- The normalization formula.
- The meaning of Will's cylinder cutoff.
- Measurement: consistency of records at shared moments.

### Theorem it enables (Lean)

```lean
theorem additive_on_container_iff (R : ℝ) (hR : 0 < R) (f : ℝ → ℝ)
    (hmono : StrictMonoOn f (Set.Icc (-R) R)) :
    (∀ a b, a ∈ Set.Icc (-R) R → b ∈ Set.Icc (-R) R → a + b ∈ Set.Icc (-R) R →
        f (a + b) = f a + f b) ↔
    ∃ c > 0, ∀ x ∈ Set.Icc (-R) R, f x = c * x
```

**Target, not proved.** The ⇐ direction is immediate. The ⇒ direction is the standard argument for Cauchy's equation with a monotone solution, squeezed at rational multiples of R.

**Proved now:** `no_additive_normalization`, `L3_glue_determined`, `L3_glue_nonneg`, `L3_glue_pos`, `chain_sum_container`, `chain_raw_sum`, `chain_shrink_bound`.

**Lean check (2026-10-11):** `leancheck.sh Obelisk/Deep/L09Windows.lean` returned EXIT_STATUS=0. Every `#print axioms` line shows a subset of `propext`, `Classical.choice` and `Quot.sound`, and the file contains no `sorry`.

### Falsifier (HYPOTHESIS HY-a)

**Hypothesis.** A fixed rigid enclosure of a system is a container for its gap.

**Kind of system.** Any system that has a fixed rigid enclosure and a declared gap against a fixed reference shape. One example is the void volume of a powder compact densifying inside a rigid die.

**Prediction.** Under the cylinder-type normalization:
- the L3 values of consecutive windows sum to the L3 of the whole run;
- that sum lies in [−1, 1].

**What counts against it.** A run whose summed readings leave [−1, 1], or whose glued reading differs from the sum.

**What that would show.** Either the declared enclosure is not a container (the state space left it), or the records disagree at a shared moment. The theorem itself is not at risk.

### Nearest prior work

- Cauchy's functional equation: monotone additive solutions are linear (Cauchy; Darboux).
- Aczél's representation theorem (1948): an associative, continuous, cancellative operation on an interval is addition carried through a generator. The n-sum is exactly such a generated operation, as are t-conorms with additive generators (Schweizer–Sklar).
- Relativistic velocity addition: with n = tanh, the n-sum is Einstein's addition. Rapidity adds; velocity, bounded by 1, does not.
- Simple returns against log returns in finance.

**Where it differs.**
- It applies these results to a bounded reading of a volume gap against a fixed cone.
- The no-go is forced by A11's global bound.
- The outcome characterizes a named candidate (Will's cylinder) as the unique full-scale additive normalization under a container.
- The trilemma between S45, additivity and A11 is specific to this theory.

### Why it could be a breakthrough

The open normalization item stops being a free choice and becomes a structural one. If readings at different window lengths are to be compared by adding them, the container is forced, the linear form is forced, and the cylinder is the full-scale member. If they are not, the n-sum is the exact rule. Either way, how readings compose across scales is settled for every admissible n.

**Self-score: 7.**

---

## L09-windows-b. The log-gap: a unit-free reading that adds over windows

### Plain statement

Measure a window's change by how many times the gap was divided:

ℓ(W) = ln(gap at t′ ÷ gap at t).

This measure has the following properties.
- It adds exactly over chained windows.
- It does not change if every gap is rescaled by the same factor. So it compares windows that start from very different gaps, and nested agents or sampled parts of very different size (§8).
- It has the sign of L3 for every admissible n, and it is zero exactly when L3 is zero. The two never disagree about direction.
- It is a finite number on every window exactly when no record shows a zero gap. Will's H1 is therefore exactly the condition for ℓ to exist on every window. As the gap tends to zero, ℓ tends to infinity: in this measure the surface lies at infinite distance. "The surface is an asymptotic limit" becomes "the surface is at infinity".
- E4's sufficient condition for H1 (a rate law that never changes infinitely sharply) is exactly ℓ(W) ≤ L·|W|, a linear speed limit on ℓ. HY1 is a speed limit on ℓ.
- Across disjoint regions of space, the whole's retention ratio gap(t)/gap(t′) is the start-weighted mean of the regions' ratios. So the whole's ℓ lies between the regions' ℓ values.
- **Uniqueness, under one stated condition.** Suppose the change measure depends on the end gaps only through their ratio. Then ℓ is the only measure that adds over windows, up to a positive factor.

ℓ is **not** L3. S45 fixes L3 = n(gap at t′ − gap at t), and that is unchanged. ℓ is proposed as a companion measure.

### Formal statement

```
ℓ(W) := ln gap(t′) − ln gap(t)       defined iff gap(t′) > 0 ∧ gap(t) > 0     the log-gap change
ℓ(W₁ ∪ W₂) = ℓ(W₁) + ℓ(W₂)           adds over chained windows                [proved: logGap_glue]
ℓ(c·g₀, c·g₁) = ℓ(g₀, g₁), c > 0     unit-free                                [proved: logGap_scale]
0 < ℓ(W) ⇔ gap shrank                positive means the gap shrank, as G12     [proved: logGap_pos_iff]
∀ admissible n: (0 < ℓ ⇔ 0 < L3) ∧ (ℓ = 0 ⇔ L3 = 0)
                                     ℓ and L3 never disagree in sign           [proved: logGap_sign_eq_L3]
H1 on the records ⇔ ℓ finite on every window
gap(t) → 0 ⇔ ℓ((t₀,t]) → +∞          the surface sits at infinite ℓ-distance
ADDED (metric moments, as in E4): |W| a length of the window
gap(t) ≥ gap(t′)·e^(−L|W|) ⇔ ℓ(W) ≤ L·|W|
                                     E4's bound and HY1 are a linear speed limit on ℓ   [proved: logGap_le_iff_retention]
gap = Σ_C gap_C over disjoint regions C
⇒ e^(−ℓ(W)) = Σ_C w_C · e^(−ℓ_C(W)),  w_C = gap_C(t′)/gap(t′)
                                     whole retention = start-weighted mean of the regions' retention
⇒ min_C ℓ_C(W) ≤ ℓ(W) ≤ max_C ℓ_C(W) the whole lies between its regions        [proved for two regions: mediant_between]
ADDED (ratio dependence): change measure = f(gap(t)/gap(t′)), f monotone, additive over chained windows
⇒ ∃ k > 0, f(ρ) = −k · ln ρ          ℓ is unique up to a factor                [target]
```

### What it adds

- A reading of change that composes across windows and across scales with no container. It is the other exact escape from candidate a's trilemma.
- A precise geometric reading of H1 inside the window structure: the surface is a boundary at infinite ℓ-distance. This **reads** H1. It does not assert H1.
- E4 and HY1 become one linear inequality, and the classes of governing dynamics become classes of ℓ-speed:
  - bounded ℓ-speed means the gap is never reached;
  - ℓ-speed that grows without bound as the gap shrinks is the signature of finite-time closure.
- A spatial law for free: the whole's relative change is a weighted mean of its regions'.

### What it requires

- Positive gaps at both end records (H1 on those records). Where a record shows a zero gap, ℓ = +∞ and has no finite value. Missing evidence stays missing.
- A window length, for the speed-limit statements only.

### ADDED

1. The ratio dependence, used **only** for the uniqueness claim.
2. A metric on moments, used only for the speed-limit statements (S46 gives order only; this is the same added condition as E4).

### Rulings touched

- S45/G12: L3 is unchanged and ℓ matches its sign convention. If ℓ were ever to replace L3's argument, S45 would change; that is not proposed.
- G25/S50: H1 gets a reading, and no rule is made either way.
- T9: gap ≥ 0.
- S46: window length only with an added metric.
- S31: the log measure is an analytical construction.
- The cone's volume fixes absolute units, so rescaling is not a symmetry of the theory. Unit-freeness is a property of the measure, useful for comparing magnitudes. It is not a claim about the geometry.

### Open items served

- Normalization: a composing companion measure that needs no cutoff.
- H1, and whether the gap reaches zero.
- Governing dynamics: E4 classes become ℓ-speed classes.
- Measurement across scales: nested agents (S48) and sampled parts (§8).

### Theorem it enables (Lean)

```lean
theorem ratio_additive_unique (f : ℝ → ℝ) (hmono : StrictAntiOn f (Set.Ioi 0))
    (hmul : ∀ x y, 0 < x → 0 < y → f (x * y) = f x + f y) :
    ∃ k > 0, ∀ ρ, 0 < ρ → f ρ = -k * Real.log ρ
```

**Target, not proved.** Substituting ρ = eᵘ reduces it to Cauchy's equation with a monotone solution.

**Proved now:** `logGap_glue`, `logGap_scale`, `logGap_pos_iff`, `logGap_sign_eq_L3`, `logGap_le_iff_retention`, `mediant_between`.

### Falsifier (HYPOTHESIS HY-b: an ℓ-speed limit)

**Hypothesis.** Over equal windows in a run approaching the surface, ℓ per window stays bounded.

**What counts against it.** A run in which ℓ per window grows without bound as the gap shrinks: the relative shrink speeds up near the end, and the gap reaches the record's resolution in finitely many windows. A square-root law, g′ = −c√g, is an example.

**Kind of system.** Any system with a declared gap against a fixed reference shape, recorded at regular moments. Examples are pore closure during sintering, relaxation of a deformed body toward a reference form, and contraction of an open area toward closure.

This sharpens HY1 into a single observable: ℓ per window.

### Nearest prior work

- Log returns (continuously compounded rates) in finance: additive over time and unit-free.
- Grönwall's inequality, which E4 already uses.
- Rapidity in special relativity: it adds, and velocity 1 lies at infinite rapidity.
- The Hilbert and hyperbolic metrics, whose boundary lies at infinite distance.
- Decibel and Weber–Fechner log scales.
- Decreasing relative entropy (PW13).

**Where it differs.**
- It is tied to a volume gap against a fixed cone.
- It is proved to agree in sign with every admissible n.
- It makes H1 exactly its domain of definition.
- It turns E4 and HY1 into a linear speed limit.
- It adds a spatial mediant law across regions.

### Why it could be a breakthrough

Will's hypothesis becomes geometry: the surface is the boundary at infinity of the one unit-free reading that composes across windows. Readings then compose across windows, regions and nested agents with no container. Dynamics can be classified by a single observable speed.

**Self-score: 7.5.**

---

## L09-windows-c. The verdict class is local; L2 is the only obstruction to gluing

### Plain statement

Cover a window by chained sub-windows (pieces).
- **A glues.** A window lies in one invocation (A3), so A is the same on every piece.
- **L1 glues.** "L1 = 1 throughout" holds on the whole exactly when it holds on every piece, and the same is true of "L1 = 0 throughout".
- **The whole is a window only if L1 agrees across the pieces.** Windows are cut at every change of L1 (A4).

So the verdict class of the whole (Absent, Inoperative, or operative, where operative means Reading or Unsigned) is the class of every piece. In the language of sheaves, the class is locally constant.

Raw change glues by sum and L3 glues by the n-sum (candidate a). **The only datum that does not glue is L2.** It is received per window and never computed (S44), so the whole's L2 is unconstrained by the pieces'. It follows that any disagreement between readings at different window lengths comes from L2 or from the records, and from nothing else.

With one stated condition, **L2 betweenness** (when every L2 is known, the whole's L2 lies between the least and the greatest of the pieces' L2), two things follow:
- V glues within bounds: min L2ᵢ · L3(W) ≤ V(W) ≤ max L2ᵢ · L3(W) when L3(W) ≥ 0, with the inequalities reversed when L3(W) < 0.
- A whole-window L2 outside the pieces' range becomes **cross-scale contradictory data**: no verdict, flagged as G02 does within one window. The theory still never computes L2.

### Formal statement

```
Cover: t₀ < t₁ < … < t_k,  Wᵢ = (t_{i−1}, tᵢ],  W = (t₀, t_k]      chained pieces
A(W) = A(Wᵢ) ∀ i                                  one invocation (A3)
OpThroughout(W) ⇔ ∀ i, OpThroughout(Wᵢ)           L1 = 1 glues                  [proved for two pieces: throughout_glue]
OffThroughout(W) ⇔ ∀ i, OffThroughout(Wᵢ)         L1 = 0 glues                  [same lemma]
W is a window (A4) ⇔ L1 agrees across the pieces  the cut rule decides gluability
⇒ Class(W) = Class(Wᵢ) ∀ i,  Class ∈ {Absent, Inoperative, Operative}
                                                  the verdict class is locally constant
raw(W) = Σᵢ raw(Wᵢ);  L3(W) = ⊕ₙ,ᵢ L3(Wᵢ)          when the shared records agree
L2(W) is free relative to (L2(Wᵢ))ᵢ               S44: the sole obstruction to gluing
sign V(W) = sign L3(W)  (T4)                      V's sign glues as L3's does   [proved: V_glue_nonneg]
ADDED (betweenness): all known ⇒ L2(W) ∈ [minᵢ L2(Wᵢ), maxᵢ L2(Wᵢ)]
⇒ V(W) ∈ L3(W) · [min L2ᵢ, max L2ᵢ]                V's magnitude is bracketed by the pieces' L2
CrossIncompatible(W; cover) :⇔ all L2 known ∧ L2(W) ∉ [min, max]
                                                  flagged, no verdict (extends G02 across scales)
Refinement: Reading(W) ∧ cover ⇏ Reading(Wᵢ)      pieces may be Unsigned (missing L2 or records)
            Reading(Wᵢ) ∀ i ⇏ Reading(W)          the whole may lack L2
```

### What it adds

- Exact bookkeeping of what the State Law's verdicts do across scales. The class is a sheaf; the numbers glue except for L2.
- The diagnostic that every cross-scale disagreement traces to L2 or to the records.
- An optional rule that extends G02's contradiction flag from one window to a cover, without computing L2.

### What it requires

- Chained pieces whose records agree at shared moments.
- For the bracket: betweenness (ADDED).

### ADDED

1. L2 betweenness.

### Rulings touched

- S44/G14: L2 is never computed. Betweenness constrains L2 and does not compute it, but it is close to the line and Will must judge it.
- G02/S44: this is a new contradiction flag.
- S48: L2 is never computed from agents; this is the cross-window analogue.
- A3 and A4 (S42): used as given.
- S28 item 2: a reading requires time.

### Open items served

- Measurement: L2 measured at several window lengths.
- Receptor scope, only indirectly: the bracket is free of any population.

### Theorem it enables (Lean)

```lean
theorem verdict_class_glue {M Ax : Type*} [LinearOrder M] (D D₁ D₂ : WindowData M Ax)
    (hA : D.axiomA = D₁.axiomA ∧ D.axiomA = D₂.axiomA)
    (hL1 : D.L1 = D₁.L1 ∧ D.L1 = D₂.L1)
    (hW : D₁.W.start = D.W.start ∧ D₁.W.stop = D₂.W.start ∧ D₂.W.stop = D.W.stop) :
    (D.OpThroughout ↔ D₁.OpThroughout ∧ D₂.OpThroughout) ∧
    (D.IsAbsent ↔ D₁.IsAbsent)
```

**Target.** It follows directly from the proved `throughout_glue` and `mem_glue`. Also, under betweenness: 0 ≤ y ∧ x ∈ [min x₁ x₂, max x₁ x₂] ⇒ min·y ≤ x·y ≤ max·y.

### Falsifier (HYPOTHESIS HY-c: L2 betweenness holds for the system's declared L2)

**Kind of system.** Any system whose application declares an L2 measurement that can be run both on a window and on its halves.

**What counts against it.** The whole window's L2 lies above both halves' L2.

**Why this is a real test.** It happens naturally for a reach-type measurement, such as "the fraction of a lattice's sites active at some moment in the window", which is a union over the window. It does not happen for a mean-type measurement. The test therefore forces each application to declare which type its L2 is, and it may show that betweenness fails for natural L2 measurements.

### Nearest prior work

- Sheaves and presheaves on the intervals of a line: restriction and gluing.
- Consistency of finite-dimensional distributions (Kolmogorov extension).
- Quasi-arithmetic means (Kolmogorov–Nagumo), which satisfy betweenness.
- Switched systems (PW16), for windows cut at switches.

**Where it differs.** It identifies the one non-gluing datum of a specific verdict calculus, and it turns that datum into a contradiction flag rather than a computation.

### Why it could be a breakthrough

It is modest. It makes the State Law scale-aware and isolates L2 as the only scale-sensitive input. It is useful bookkeeping more than a new law.

**Self-score: 5.**

---

## L09-windows-d. The gap current: raw change over windows and regions at once

### Plain statement

Split the slab 0 ≤ h ≤ 1 into fixed regions. Examples are the four quarter-turn sectors centred on global, output, local and input, or bands of height. The residual space in each region has a volume, and volumes add. So:
- each window's raw change splits exactly into per-region raw changes;
- each per-region raw change splits exactly into its sub-windows' raw changes.

Raw change is therefore additive in moments and in space at once: a **current** of gap across regions and windows. Coarse-graining is exact:
- merging regions or windows sums the raw changes;
- at the level of L3, merging applies the n-sum;
- at the level of ℓ, merging regions takes the start-weighted mean (candidate b).

Nested regions, such as those of nested agents under some declared assignment, coarse-grain by plain summation.

**Every reading carries a four-pole profile** (Δ_global, Δ_output, Δ_local, Δ_input), which sums to its raw change. Direction plays no role in L3 itself; here it says *where* the change happened. Relabelling which pole sits at 0° permutes the profile cyclically and leaves raw change and L3 unchanged.

**Witness.** Take a positive L3 on W, any partition into regions and any cover by sub-windows. Then some region shrank on some sub-window.

### Formal statement

```
ADDED: a fixed measurable partition P = {C₁,…,C_m} of the slab, and end records that show the residual
       space itself (not only its volume)                        region-resolved records
gap_C(σ) := vol((stateSpace σ \ cone) ∩ C)                       the residual volume in region C
Σ_C gap_C(σ) = gap(σ)                                            volume adds over disjoint regions
Δ(W, C) := gap_C(t′) − gap_C(t)                                  region raw change
Σ_C Δ(W, C) = raw(W)                                             additive in space          [proved, as an identity: raw_regions]
Δ(W₁ ∪ W₂, C) = Δ(W₁, C) + Δ(W₂, C)                              additive in moments        [raw_glue]
Q_θ := {direction ∈ [θ − 45°, θ + 45°)}, θ ∈ {0°, 90°, 180°, 270°}   the four pole sectors
prof(W) := (Δ(W, Q_0°), Δ(W, Q_90°), Δ(W, Q_180°), Δ(W, Q_270°)),  Σ prof(W) = raw(W)
rotation by 90° (relabelling 0°) permutes prof cyclically; raw(W) and L3(W) are invariant
Witness: L3(W) > 0 ⇒ ∀ P, ∀ cover (Wᵢ), ∃ C ∈ P, ∃ i, Δ(Wᵢ, C) > 0
```

### What it adds

- A role for direction in readings: where the gap moved.
- Exact coarse-graining across regions and windows.
- A spatial and temporal localization of every reading.
- A home for stigmergy-type persistence ("the gap shrinks where it shrank before").

### What it requires

- Region-resolved records.
- A fixed partition, chosen by the application.

It works under any drawing rule (§12 stays open).

### ADDED

1. Region-resolved end records with a fixed partition. This is one condition.

### Rulings touched

- G16/S44: L3 is still read from the two end records only; this needs richer content in those same records.
- S49/G29: direction is a true scale; the sectors are a placement and claim no independence.
- S45: L3 is unchanged.
- §12: the drawing rule stays open.
- §8: the partition is a measurement choice.

### Open items served

- The input/output and local/global axes, which currently play no role in readings.
- Stigmergy.
- Internal motion (with E6).
- Measurement.

### Theorem it enables (Lean)

```lean
theorem witness (P : Finset ι) (k : ℕ) (Δ : ℕ → ι → ℝ)
    (h : 0 < ∑ i ∈ Finset.range k, ∑ C ∈ P, Δ i C) :
    ∃ i < k, ∃ C ∈ P, 0 < Δ i C
```

This is a pigeonhole over a double sum. **Target**, routine.

### Falsifier (HYPOTHESIS HY-d: spatial persistence of shrink)

**Hypothesis.** In a system where stigmergy is independently established, a region's shrink in one window is positively correlated with its shrink in the next window.

**What counts against it.** Zero or negative correlation, after correcting for a common trend by shuffling windows.

**Kind of system.** Collective construction coordinated only through the built structure. Any lattice deposition process in which deposition favours sites of earlier deposition would also serve.

### Nearest prior work

- Continuity equations and currents: a conserved density with a flux.
- Bimeasures and signed measures on products.
- Block-spin coarse-graining, which is exact for additive quantities.
- PW23 (stigmergy).

**Where it differs.** It applies to the residual against a fixed cone. The four poles give a canonical four-sector profile tied to the theory's own axes.

### Why it could be a breakthrough

It gives the direction axes their first role in readings, and it makes coarse-graining exact at the raw level. Its mathematics is elementary.

**Self-score: 5.**

---

## Cross-candidate note

Candidates a and b are the two exact exits from one trilemma:
- **S45:** L3 is n of a difference.
- **Additivity** over chained windows.
- **A11:** a global bound.

Candidate a gives up the global bound by declaring a container. Candidate b gives up the difference and keeps L3 untouched as a separate quantity. Wave 2 may want to merge them into one object: "how readings compose", with the n-sum as the general law and with the container route and the log route as its two additive coordinates.
