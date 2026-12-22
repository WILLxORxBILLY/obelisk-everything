# What the next cut costs

[Interactive laboratory](Figures.html) · [Exact arithmetic](audit.log) · [Native engine](engines.log) · [Lean](Bound.lean) · [Recovery](Probe.lean)

**A counterexample for every finite horizon.** Use the original five commands, every adaptive continuation and the original stationary distribution of starting histories. Charge the initial history-conditioned hidden information, including all internal dimensions. For each finite N ≥ 1 there is a fixed finite-dimensional instrument family with conditional total variation below 1/5000 at every tested prefix and

    L₀ = log₂(2 − 10⁻⁸) = 0.9999999927865247 bits.

The saving exceeds 7 × 10⁻⁹ bits for every N. Even convergence to one fails uniformly over finite dimensions. Every step physically generates the prescribed successor on the finite tree. At each cut the propagated state is also within 1/5000 in trace distance of applying the same initial encoder anew to the current target ray. The simulator never performs that external operation.

**Where it pays.** This device uses an internal finite record and irreversible updates. Its actual cost is above one bit immediately after every nonempty prefix. It does not reproduce the original preparation exactly. For the stricter unmarked stationary equation see §7. For a fixed dimension cap there is a qualitative convergence result in §8. No exponential rate for that case is established here.

![The finite memory laboratory](Overview.png)

## 1. Record, operations and target

Two histories are predictively equivalent when their laws agree for every permitted future protocol. The [five-command experiment](../../../../REPORT.md) distinguishes each target ray already through the two tag contrasts of one command. We keep those response laws. They supply a real two-dimensional target model. There is no dimensional or amplitude ansatz for the class of rival memories. Our explicit rival uses many real two-dimensional blocks and classical slots. A universal lower bound on arbitrary finite-dimensional rivals must also hold for this example.

An input history supplies its target ray u once. Write ρ = uuᵀ = (I + z₁Z + z₂X)/2 for unit Bloch direction z and real Pauli matrices Z = diag(1,−1), X off-diagonal with entries 1. A command is U or W(φ,c), with φ = 0 or π/4, c = 0 or 1. The four outcomes are j = ±1 and s = 0 or 1. With α = atan(4/3), γ = atan(1/10), each target branch G is

    U         R(α)/2
    W         R(φ+π/4+(s+c)π/2) diag(32,1) R(φ+jγ+sπ/2)ᵀ / √2050.

All are invertible. For a word w of command/report pairs use chronological product G_w with the latest matrix on the left. Its likelihood P_z(w) = tr(G_w ρ G_wᵀ) is strictly positive. Child likelihoods sum to the parent's for any choice of next command. Conditional TV is half the ℓ¹ error in the next four probabilities, tested after every prefix of length < N. No lower cutoff on prefix likelihood is used. Choosing commands adaptively or randomizing them leaves the bounds intact.

A rival receives its current memory and one command. Each fixed completely positive instrument gives a classical report and its own updated memory. The assigned states σ(z,w) satisfy exactly

    E_{x,y}(σ(z,w)) = P̂(y | z,w,x) σ(z,wxy),      |w| < N.

P̂ is the simulator's branch probability. Substituting P here forces exact probabilities by trace. The start of the finite experiment is distinguished. Elapsed depth, stored labels and any branch information are internal and charged. The device gets no new ray, time, transcript, blank register or external control beyond x. The model permits general instruments including many-to-one updates. It does not charge work or entropy exported to implement a channel. A reversible closed-system requirement would change this model.

The inherited [initial cost](../../../REPORT.md) is L₀ = log₂ D − S(σ(z,∅)), averaged over starting histories, with uniform diagonal in the designated display at every cut. We also compute later costs. We do not optimize entropy of the mean. The exact reference ray and arbitrary fixed instrument parameters are supplied as in the preceding [nonlinear comparison](../REPORT.md). This initialization need not be a channel on one unknown physical copy.

## 2. How to share a memory slot safely

The previous encoder mixed in an opposite ray. A rare word could greatly amplify its probability. We instead build a single classical output process Qᵢ that can serve many possible initial rays, with a uniform upper bound on every prefix likelihood relative to each of them.

Place 32 centers at Bloch angles iπ/16. Assign each z the 17 consecutive labels centered on the nearest grid point, breaking ties toward the increasing index. The farthest selected center is at most 17π/32 away. Use the exact centers or truncate each coordinate toward zero to four decimals, as in [model.js](model.js). Each resulting cᵢ has norm between .999 and 1, with Euclidean error below .001. For each selected i,

    cᵢ · z ≥ −sin(π/32) − .001 > −.1.

Here sin t ≤ t and π < 22/7 suffice. Let a = 1/25, b = 7/50 and introduce an auxiliary signed matrix

    Hᵢ = a(cᵢ₁ Z + cᵢ₂ X − b I).

Hᵢ is a calculation for the fixed table. It is never a prepared state or an allowed effect. The trace of ρ − Hᵢ is 1 + 2ab, and its determinant is

    a(b + cᵢ · z) − a²(‖cᵢ‖² − b²) ≥ .04 × .04 − .04²(1 − .14²) > 0.

Thus Hᵢ ≤ ρ simultaneously for all rays selecting i. Put

    hᵢ(w) = tr(G_w Hᵢ G_wᵀ),        rᵢ(w) = max(0,hᵢ(w)).

Then rᵢ(w) ≤ P_z(w). Completeness gives Σ_y hᵢ(wxy) = hᵢ(w), so Σ_y rᵢ(wxy) ≥ rᵢ(w). The obstruction is that rᵢ(∅) = 0. The following first-step estimate supplies the missing positive mass.

### The first informative command

Before any W, let Qᵢ report uniformly, just as U does. After l rotations the signed matrix is 4⁻ˡ times a rotation of Hᵢ. In coordinates (x,y) of that rotated center relative to the chosen W frame, the four child scores divided by 4⁻ˡ are

    (a/2)[(−1)ˢ η(99x + j20y)/101 − b],        η = 1023/1025.

This follows by multiplying GᵀG. Flip c drops out. The average of (99x ± 20y)² is 9801x² + 400y² ≥ 400(.999)². Some tag and sign therefore give a child score of at least

    (a/2)(η × 19.98/101 − b) > 1/1000 = κ.

The positive child sum is at least κ times the probability 4⁻ˡ of the leading U word. Both tags matter. The argument does not assume a sharp test or a chosen tag.

### Every later report

At the first W and thereafter, for each next command choose the stochastic row

    Qᵢ(y | w,x) = rᵢ(wxy) / Σ_v rᵢ(wxv).

Use any normalized row if the denominator vanishes on an unreachable node. This is an ordinary nonnegative probability table. Its normalization is performed at design time. After the first W we have κQᵢ(w) ≤ rᵢ(w). Indeed the entry estimate starts the induction. If it holds at a parent then the positive child sum is at least rᵢ(w) ≥ κQᵢ(w). Multiplication by the displayed row proves the child inequality, including zero-probability paths. Before W we have Qᵢ(w) = P_z(w). In particular

    Qᵢ(w) ≤ 1000 P_z(w)     for every selected i, every z and every tested w.

This finite induction is the core of the counterexample. It works at arbitrarily small target probabilities. The positive-part normalization depends on the stored node, independent of the unknown input state at run time.

## 3. An autonomous finite realization

Fix M = 100,000,000 and let

    B = 32 Σ_{t=1}^N 20ᵗ,        R = (M−17)B,         D = 2R + 32B + B = (2M−1)B.

Each of the 20 possible edges is a command/report pair. The following orthogonal direct sum includes all available storage.

| Sector | Dimension | Preparation | Transition |
|---|---:|---|---|
| Exact | 2R | One copy of ρ in each of R alternative planes, each with weight 1/(MB) | Apply G separately in every plane |
| Initial shared labels | 32B | For each selected label occupy its B slots, each with weight 1/(MB) | Use the label's first row and move to its child |
| Later shared labels | B | Zero initial weight, counted in D | Slot (i,w) uses its row and moves to (i,wxy) |

The exact sector is a direct-sum mixture. There are no extra copies available in a run. The last sector contains one slot per (i,w) for 1 ≤ |w| ≤ N. At a leaf use a uniform self-loop to make the instrument total. The promise ends there. The matrices do not change with time. The device can discard which redundant initial slot was used. Its deterministic program is part of the specified channel, just as in any fixed instrument comparison.

Concretely dephase between blocks. On each exact plane take its embedded G as one Kraus operator. On each classical slot d take √Qᵢ(y|w,x) |child⟩⟨d| as a separate Kraus operator for that outcome. Summing K†K over all outcomes and operators gives I. Pooling many d into one child is allowed because they have distinct Kraus operators. No coherent addition of those probabilities occurs.

Here is the state assignment independently specified by word products. For nonempty w the unnormalized blocks are G_wρG_wᵀ/(MB) in each exact plane and Qᵢ(w)/M in slot (i,w) for every selected i. The other entries vanish. Its trace is

    P̂_z(w) = (1−p)P_z(w) + p Q̄_z(w),     p = 17/M,

where Q̄ is the average of the 17 selected processes. Normalize by this trace. The first transition sums B equal slots per label. Each later transition multiplies by its own stochastic row. These identities give the exact consistency equation in §1 at every finite edge. The running device only reads its current sector and command. The assignment depends on the marked history, not just the current target ray.

**Uniform display.** D is even. In a D-point unitary Fourier matrix pair columns j and j+D/2, multiplying the latter by i. Assign one such pair to each real plane and leftover columns to classical slots. Every entry has modulus 1/√D. In each row the paired entries have purely imaginary relative phase, so real off-diagonals give zero cross term. All reachable states thus give exactly 1/D in every display coordinate. Equivalently conjugate the entire device into a specified display once.

## 4. Accuracy and regeneration

The posterior probability of occupying the shared sector is

    λ(w) = p Q̄_z(w) / P̂_z(w) ≤ 1000p/(1−p).

The next distribution is the true distribution mixed with a valid law with weight λ(w). Its TV error is bounded by λ(w). This also bounds the TV of any full remaining adaptive transcript starting at this cut, since the exact component remains exact. No accumulation estimate over rare paths is required.

For the stronger comparison, let A(z_w) be the same initial encoder applied on paper to the updated target ray. At a nonempty w, both σ(z,w) and A(z_w) have the same normalized exact component. Their other components occupy disjoint sectors. Their trace distance is exactly max(λ(w),p) by block additivity, bounded even by the looser

    1000p/(1−p) + p < 0.000170171 < 1/5000.

The distance is zero at the root. Thus approximate physical regeneration holds against a single fresh rule at every cut, with no fresh preparation supplied. Any fixed future test of the two states has TV bounded by the same distance, by summing the outcome effects in the event attaining TV and using the positive part of their trace-zero difference. Comparing two separately conditioned rare events requires separate care. Each independently initialized run has the same per-prefix bound as above.

For any fixed positive prediction tolerance and positive reset tolerance one can increase the integer M until 17000/(M−17)+17/M lies below both. The gap depends on the tolerances, remaining independent of N. This does not cover zero error.

## 5. Cost and the finite counterexample

At the start there are exactly R+17B = MB equal nonzero eigenvalues. Hence

    L₀ = log₂ D − log₂(MB) = log₂(2−1/M),
    1−L₀ = −log₂(1−1/(2M)) > 7 × 10⁻⁹ bits.

This is pointwise, so it holds under the original stationary starting measure too. For any C < ∞ and 0 < r < 1, some finite N gives Crᴺ smaller than this fixed gap. Therefore the unrestricted infimum cannot obey L_min(N,ε) ≥ 1 − Crᴺ. The [common-amplitude bound](../../REPORT.md) has no contradiction here. The selected classical slots jump as the input direction changes. A fixed amplitude pair would have continuous affine occupation probabilities.

After any nonempty word the rank is at most R+17 < D/2 since B ≥ 640. The cost is strictly above one by the rank entropy inequality. After a first U no shared weight changes, while B equivalent slots per selected label collapse to one slot. The cost increase is exactly p log₂ B. At N = 7 the result is 1.0000059984610563 bits after U, from 0.9999999927865247 initially. This example spends storage and creates more concentrated later states. It is no counterexample for a maximum-over-cuts cost or a reversible memory.

| N | log₂ D | Initial saving in bits | Cost after U |
|---:|---:|---:|---:|
|1|36.897|7.213475 × 10⁻⁹|1.000001578|
|7|62.903|7.213475 × 10⁻⁹|1.000005998|
|32|170.951|7.213475 × 10⁻⁹|1.000024367|
|128|585.856|7.213475 × 10⁻⁹|1.000094901|

The proof counts space algebraically. The complete high-dimensional instrument was not allocated or run. [Audit](audit.py) and [laboratory](Figures.html) compute its reduced blocks.

## 6. Collision and exact minimum repair

Consider the preparation subtask of recovering all 32 slot membership answers from the flat display. Every input gives the same display. Two adjacent windows have different answers at the removed endpoint. Each window has a unique first selected label whose predecessor is absent. All 32 starts occur on open angular cells of the full-support target law. Thus every exact auxiliary record needs at least 32 symbols. Five binary answers attain it by encoding the start k and returning 1 iff (i−k) mod 32 < 17. This specifies the shared sector, without recovering the continuous ray.

[Probe.lean](Probe.lean) instantiates the irredundant pairs continuation theorem for the 32 tests and the exact decoder criterion. The engineered continuation game allows adjoining arbitrary remaining tests. It is a separate way to expose membership differences. The [native finite search](native-checked.json) and [local cyclic memory](local-result.json) check the five-probe decoder and future distinctions under cyclic addressing. Those probes are preparation diagnostics, not extra commands delivered to the simulator. There is no claim that five persistent classical bits are necessary for all predictive devices, or that our initial cost is optimal.

## 7. What exact reuse would force

There are two different equalities. Our device exactly realizes a preassigned state on each marked history (initial ray, word since the start). It only approximately returns to the *same fresh rule*. Even after U the initial slot sector and the reached slot sector are disjoint. Ignoring this would erase the essential resource difference.

Suppose instead a single map A(h) on ordinary stationary histories satisfies the physical equation for every command and branch almost surely, with next-step TV at most ε. For each finite word w the target predecessor-to-successor map sends the reference measure to a measure absolutely continuous with respect to that reference. Indeed, stationarity expresses the reference as the sum over all words of length |w| of these pushforwards weighted by strictly positive drive and target likelihood. Therefore preimages of null sets are null. Intersect the full-measure good sets over the countably many words. From any remaining start, every finite successor is again good. Iterating the exact equation gives all depths. This is true even if the original request used only a one-edge check. At our ε every rival branch is positive because the target minimum is 1/2050 > ε.

The [indefinite conditional argument](../../../REPORT.md#L80) then gives one bit, attained by the original real two-state system. This last lower bound is inherited written mathematics. The implication to indefinite depth explains why imposing an exact, unmarked restart equation at all stationary starts would silently defeat a genuinely finite test. Requiring equality only of a bounded list of future probabilities is weaker and the same iteration need not follow.

## 8. Fixed dimension changes the answer

**Qualitative corollary of the earlier written rank proof.** For the original nonatomic stationary ray law and ε = 1/5000, impose a constant dimension cap d ≥ 2 on the rivals in §1. Their optimal initial cost tends to one as N grows. This is a deduction about the limit of finite problems. It supplies no rate.

Suppose there is a fixed positive saving along unbounded depths. Pass to a subsequence of identical dimension D ≤ d and express each device in its display basis. The finitely many branch maps have a convergent subsequence. In finite dimension their Choi matrices are positive, obey a fixed partial trace sum and have bounded trace, giving closedness and boundedness. The limiting instrument is fixed. For a given starting history h, take a subsequence of its prepared states attaining the liminf of the pointwise costs and converging to σ. This second subsequence can depend on h. No measurable selection of limit states is necessary.

For each finite word, write every one-step TV test without division by multiplying by the rival prefix probability. These are closed inequalities in the initial density and the maps. Each eventually holds along the subsequence. Every fixed word remains positive by induction from 1/2050 > ε. All conditional tests hold from the limit state. Any reached successor also satisfies all such tests by concatenation. A countable intersection handles almost-sure qualifications across devices and words.

The [polynomial argument](../../../REPORT.md#L92) uses only this property of a good pair (ray, state). Its Fejér averages are formed from the one limiting instrument and target angles, independently of which states or histories converge. Its positive polynomial therefore annihilates every such support, including reached successors. The [covariant spaces and fourth harmonic proof](../../../../REPORT.md#L103) give rank ≤ D/2 outside a fixed finite exceptional set of rays determined by the instrument and polynomial. No identification of two successor states reaching the same ray is used. The stationary ray measure assigns those exceptions zero mass. Thus the pointwise liminf of initial cost is at least one almost surely, by continuity of entropy in this fixed dimension. Fatou's inequality for nonnegative costs contradicts the uniform saving. The original two-dimensional competitor gives the reverse bound.

This compactness argument uses the earlier infinite-depth theorem to deduce convergence. It plays no role in the finite counterexample. We have separated the order of quantifiers. Taking an infimum over all finite dimensions separately at each N allows a persistent saving. Holding a dimension cap fixed while N grows precludes it, subject to the written rank argument. The cap needed to retain a fixed saving must diverge, but the exponential size of our construction is only an upper bound.

## 9. Evidence and next question

- [Routes](routes.log) and [canon at review](canon.txt) record the read-only preflight. The Fisher-length warning concerns a geometric boundary, not these conditional probabilities. The previous nonlinear, common-amplitude, weak-register, finite-horizon, five-command and pinned monitoring checks are recorded in [replay.log](replay.log). The old [live source discrepancy](../../../../live.diff) remains distinct from the pinned replay.
- [Probe](probe.log) and [scalar proof](lean.log) contain 17 new Lean 4.36.0 theorem reports in total. They cover window injectivity, the guarded continuation game and decoder, scalar determinant and axis estimates, positive part, split and induction rules, posterior bound, dimension, rank arithmetic and logarithmic gap. The matrix identities, physical realization, cost and compactness deductions are written arguments. No complete Lean proof of the instrument theorem is claimed.
- [Exact audit](audit.log) covers all 269,440 nonempty labeled prefixes through depth three, including dead nodes, and 32,896 first-W calculations after rotations. The signed scores and likelihood recursion use integers and fractions. Coordinate selection and displayed logarithms are numerical. The analytic rounding margin covers the stated grid. [Engine checks](engines.py) include the signed difference of valid reference probabilities, a physical mixing test, uniform dynamics, the slot collision, minimum search and the local six-tool workflow. The engine receives small projections of the model.
- [Interactive tests](ui.log) cover 3,840 simulated steps plus horizon stops, first U, and undo. The rotatable view uses the real Hilbert space of symmetric 2 × 2 matrices with trace inner product. Its orthonormal coordinates are (Z,X,I)/√2. Each plotted arm is scaled to unit norm for display. Orange can show an inactive signed witness. See [first branch](Branch.png). Rounding and plotting do not certify inequalities.
- Run bash verify.sh in this folder. Add --prior to repeat copied ancestor fixtures. Historical sources and dependencies stay in their original locations. Zero Lake builds. No external novelty claim.

**Next reduction.** For the same five commands, finite horizon and arbitrary dimension, replace initial L by the largest charged cost over every cut with remaining tests. Determine whether an exponential deficit bound holds even with irreversible channels. The present witness loses immediately on that test. A distinct question is how the convergence rate depends on a fixed cap d. These are stronger resource requirements than the initial-cost problem.
