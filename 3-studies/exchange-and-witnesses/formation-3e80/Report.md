# The empty history and the cost of reversal

[Interactive atlas](index.html) · [Formation](Formation.lean) · [Word algebra](Monoid.lean) · [Memory](Memory.lean) · [32 words](Words.md) · [Verification](audit.log)

**Formation determines a unique beginning if the full binary carrier consists of histories. Exchange symmetry then forces a deterministic anonymous actor selector to remain silent. The first active encounter is necessarily irreversible on visible states. The language permits it to remain unexecuted.**

## What the record forced

### The Empty History Theorem

Take the [three-actor Device](../first-orbit-3e80/Orbit.lean#L37) with nonzero endpoints a,b,c. Tᵤ fixes u and swaps the other two. Endpoint consistency, silence and crossing mean

    o(Uᵤx) = Tᵤ(o(x))     Uₒ₍ₓ₎x = x     UᵥUᵤ = U_{Tᵥu}Uᵥ.

These are implementation laws. F19 gives the rewrite, while equality on the entire implemented state is a further requirement. Use the previous [active image theorem](../quotient-3e80/Core.lean). The active image I consists of states with a predecessor under some u differing from the predecessor's endpoint. R = Uₐ²Uᵦ² projects onto I. From outside I every active actor merges x with Rx.

[F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) gives ε. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) give the residual Qₕ(t) = view(ht), with histories identified by equality of residuals. Every such state has a representative word from [ε]. This is the extra leverage of formation over the earlier arbitrary initialized machine.

**If the generated state set has size 2ⁿ, its size is exactly four, and [ε] is the unique state outside I.** No choice of which physical register value represents ε occurs in the proof. We label its endpoint a as in Device.

Proof. A word ending outside I must start there. Strip its last letter, which must have been silent, and repeat. The [binary carrier theorem](../quotient-3e80/Global.lean) forces some state outside I since otherwise all three updates are permutations, equating the three endpoint fibre sizes. Thus this state is [ε] and unique. Its first active update merges it with its return. The [four-history normal form](../first-orbit-3e80/Orbit.lean#L66) now makes ε, bb, c, b distinct and exhaustive. [Lean root, first and fourOnly](Formation.lean#L16)

This excludes a warm start as a generator of all four states. It also excludes every larger full binary history space under these same three-actor laws. A binary **encoding** of three states may leave one code unused. F22 alone permits that case.

### The Silence Language Theorem

Let Q be any faithful binary residual representation of those histories. Then

    other(Qε, Qbb)(w) = 1  iff  w ∈ a*.

Every initial a fixes both states. Either other actor merges them forever. If the current readings agreed, induction on word length would equate their entire futures, contradicting F22. Therefore even their empty-continuation readings differ. [Lean prefixLoss and defect](Formation.lean#L54)

This is a unique binary difference independent of the faithful reading selected. It is present before any active encounter and lost at that encounter. It describes a possible answer, without requiring the machine to evaluate it.

### The Missing Zero Theorem

[D2](../../../ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md) generates the zero query by self-disagreement. If this were the future of a state, all its prefix shifts would still be zero. Faithfulness would make that state fixed by every actor. Its endpoint cannot be fixed by all three transpositions. [Lean otherExcluded](Formation.lean#L39)

This resolves the same-domain, same-law version of the strong question in F22 against universal promotion. It leaves the spec's weaker question about changing the execution law separate. Zero as a raw profile and zero as an entire future function are different objects. The raw profile 0 in the example has a nonzero future.

### The Eight Query Theorem

The [native machine](Orbit.obl) has exactly eight word transformations represented by ε, a, b, c, ab, ac, bb, abb, written chronologically. The eight output tables are distinct. [Lean closed and projection](Monoid.lean) prove closure for all lengths and that R = bb = cc is the unique nonidentity idempotent word transformation.

Among all 16 binary readings on (0,a,b,c), exactly six are faithful. The triangle must be nonconstant and 0 must differ from a. These conditions suffice because the triangle realizes every permutation and the first active move followed by triangle permutations separates differing endpoints. The [exhaustive table](audit.json) checks each reading against the complete word monoid.

The three triangle futures have no one-term or two-term dependence. Their sole possible three-term dependence is the XOR of the three readings, constant by permutation. The silence difference lies outside their span because ε and bb act identically on the triangle. Thus the linear span of a faithful residual family has dimension 3 for even triangle parity and 4 for odd. Closing under recursive disagreement therefore requires **8 or 16 queries**. Both are attained. Complementing every reading preserves F22 equality yet exchanges these two costs. The count depends on the zero convention. This is a paper proof with exhaustive finite replay.

## What it did NOT force

### The Anonymous Silence Theorem

In the realized plane, the reflection turn(a,·) fixes 0 and a, exchanges b and c, and conjugates all three updates by the corresponding actor swap. Any deterministic actor selector commuting with that reflection must choose a at 0 and a. Its trajectory there is stationary. [Lean swapLaw, anonymous and silentForever](Formation.lean#L122)

Even without anonymity the constant silent continuation aⁿ exists for every n. A deterministic rule always choosing b at the initial state would act. It supplies a preference absent from the symmetry. Under the symmetric stochastic law (1−p,p/2,p/2), actor entropy is H₂(p)+p. Requiring activity with certainty forces a fair active choice and one bit of entropy. Symmetry allows p=0. For independent trials with p>0 the chance of silence through N trials is (1−p)ᴺ. Neither the trial sequence nor p follows from formation.

The anonymous composite bb = cc acts without distinguishing the two orientations at the level of its total map. The identity is also anonymous. No total-map equation executes its first factor. [F11](../../../ArkenOS/qntm-oblsk/obelisk/spec/F11/text.md) constructs programs, [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) supplies input expressions, and [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) distinguishes rewriting from admission. The three-state reversible [native control](Controls.obl) and the full four-state silent policy answer the unrestricted question negatively.

## Exact minimum repair

### The Reversible Memory Theorem

Suppose each actor has one fixed permutation or unitary, with no resets, discarded outputs, external clock or fresh environment. After every word of length at most N, the carrier must exactly give the visible state in (0,a,b,c). The four readings have mutually orthogonal sectors. Require correctness on basis preparations and classical words. Coherent lifts can retain which input produced an output. We do not require equality of hidden states for crossing-related words.

Let r=0 when only ε is supplied and r=1 when all four initial profiles must work. Then the sharp sector dimensions in order are

    (1, r + floor(N/2), r + ceil(N/2), r + ceil(N/2)).

The minimum total dimension is their sum. With a separate four-label register the minimum auxiliary dimension is their maximum, at least one. At N=56 the totals are 85 and 88, with auxiliary dimensions 28 and 29. Both auxiliary choices require five binary qubits if padded. At N=0 the total counts only populated sectors. A physically fixed four-label register still has its four slots.

**Lower bound.** Let Aₙ,Bₙ,Cₙ be dimensions of the spans reached in the three recurrent sectors through depth n. The initial 0 and the entire a span are orthogonal. Under b both enter c, and under c both enter b. Unitarity preserves the dimension of this direct sum. A return actor sends the b span into a. Hence

    Bₙ₊₁, Cₙ₊₁ ≥ 1 + Aₙ      Aₙ₊₁ ≥ Bₙ.

Induction gives the claimed numbers. This argument works for arbitrary exact unitary implementations, even if different histories in a sector occupy nonorthogonal vectors. Purity or restriction to a deterministic permutation is unnecessary for the lower bound under the stated closed unitary model.

**Construction.** Give each recurrent sector sites indexed from zero. Actor a exchanges bᵢ,cᵢ. Actor b takes 0 to c₀, aᵢ to cᵢ₊₁, cᵢ to aᵢ and fixes bᵢ. Actor c exchanges the roles b,c. Each map is injective. Restrict inputs to the depth N−1 budget. The outputs fit at depth N. Complete the remaining input sites bijectively to unused outputs separately for each actor. The permutation matrices give a unitary implementation.

[Lean](Memory.lean) proves the arithmetic lower bounds from the dimension inequalities, the injection, exact readout and both capacity estimates. The span argument and finite permutation extension are paper proofs. [Python](audit.py) constructs and checks every completion through 56 under both initializations. This horizon is a display and audit choice. The formulas hold for every finite N.

**Crossing boundary.** On hidden sites, b then c sends c₀ to b₁, while c then a sends it to b₀. Visible crossing survives. If silence and crossing must hold on the whole reversible carrier and its visible output commutes with every actor, even visible distinction between ε and bb is impossible. The earlier Device dichotomy forces an actual collision on the hidden carrier, contradicting injectivity. Memory can preserve a history only if equality of hidden implementations is relaxed here.

### The One Bit Separation Theorem

For one known merging encounter, the previous [return bit](../quotient-3e80/Core.lean#L147) restores the input. [Formation.noInverse](Formation.lean#L130) invokes Obelisk.recovery_iff_constant_on_fibres for the failed inverse. For a source concentrated on 0 and a with probabilities p and 1−p the lost Shannon entropy is H₂(p). The worst-case one-bit repair concerns cardinality. Repeated reusable reversible simulation costs growing dimension, even though the visible record stays fixed in size.

For the [indivisibility control](Formation.obl) prepare a or b. Apply actor a twice and read compare(b,·). The successive binary columns are (1,0), (1,1), (1,0). A stochastic postprocessing of equal columns cannot separate them. The hidden states remained different. Compare the [earlier stochastic and noninvertible symmetry study](../endogenous-285a9/Bridges.md). R is a singular idempotent in a finite transformation monoid. No physical defect fusion law is assumed. A genuine full-state merger followed by the same updates cannot revive the distinction.

## Next foundational reduction

### The Common Recovery Test

For a domain of possibilities, record and target, [D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) asks whether every record fibre is target-constant. [F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md) distinguishes forced, free and infeasible fibres. A selected actor, elapsed time, temperature and energy are separate targets. Each needs its own record.

* **Gravity lattice.** Using the [existing two-step interpretation](../house-29203/network/meaning/lattice/Read.md), the six moves ±x, ±y, ±z give six returns, six straight paths and 24 transverse paths. A minimum length of two does not determine multiplicity. The atlas redraws the actual [native table](two_continuations.obl). A cubic covering, conservative walk and continuum response require separate premises. The 6 × 6 walk table is distinct from the curvature array below.
* **Gravity from angles.** In the [five-velocity compass](../endogenous-285a9/Physics.md), the timelike frame reads Kᵢⱼ=R(eᵢ,u,eⱼ,u). Angular second derivatives supply off-diagonal entries and diagonal differences under the stated geodesic setup. The [rational audit](audit.py) constructs orthonormal Lorentz boosts for e₀, the three (5e₀+3eᵢ)/4 and 2e₀+e₁+e₂+e₃. On the symmetric 6 × 6 bivector matrix one Bianchi constraint leaves 20 coordinates. Trace-free scans give cumulative ranks 5,10,14,17,19. One volume acceleration restores rank 20. These are reconstruction ranks conditional on the metric and known frames.
* **Light and backreaction.** A constant-curvature increment K(g∧g), up to normalization, adds an isotropic timelike tide and zero transverse null tide since g(k,k)=g(k,e)=0. Thus even ideal null tidal data cannot remove that angular ambiguity. The [beam entropy derivation](../gravity-record-pulse/README.md) adds a focusing law. The [fusion countermodel](../gravity-fusion/README.md) separates conservation from geometric response. The [five-circle result](../gravity-five-circles/README.md) addresses a different response postulate. Neither a Shannon bit nor an orthogonal sector supplies a coupling constant. No Einstein equation or mandatory physical clock is inferred.
* **Complexity.** Explicit finite deterministic machines admit polynomial residual refinement. Mark pairs with different readings, then propagate marks backward over equally labelled edges. Each pair enters once, giving O(|alphabet|·|states|²) time with reverse adjacency. This does not bound an implicitly specified exponentially large machine by its description length. [Twenty catalog groups](../substrate-29078/Complexity.md). No P versus NP claim follows.

The remaining distinction is now precise. Full formation selects a generator. An exchange-invariant deterministic single-actor policy cannot leave it. Any candidate law claiming otherwise must change its symmetry, its available actions or its determinism. A symmetry-respecting operation on complete words has the nonidentity projection R available. Its occurrence is still free.

### Reproduction

[32 dictionary entries](Words.md) · [compiler receipts](run.log) · [Core and Force evidence](audit.json) · [session index](session.tsv) · [prior synthesis](../concordance-3e80/Report.md). The session script screened 196 user and final-answer records before the present request, excluding intermediate tools. Selected proofs and records were inspected directly. This is not a manual review of every archived line.

Run bash replay.sh or bash replay.sh --lean. Eight native models execute 117 judgments. The 32 words include controls reused from quotient-3e80. Only the control invokes produce. Formation and Feedback have separate compiler certificates. The native table, mathematical proofs and Lean model are cross-checks without a verified compiler equivalence. The SVG atlas uses a DOM stub test, without a browser screenshot. No repository build was run.
