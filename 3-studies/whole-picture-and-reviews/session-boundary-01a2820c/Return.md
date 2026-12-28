# The cost of returning after a record

This calculation joins the opening storage problem to the closing motion. It is a written deduction in this study. Its inputs are the [delayed instrument argument](/Users/will/Developer/obelisk-v7/research/v7/record-future/Instrument.md) and the [classification of the orbit of a diagonal configuration](/Users/will/Developer/obelisk-v7/research/v7/pair-motion/Signs.md). The proofs below can also be read independently by taking the displayed state as the preparation. We make no claim of priority.

## 1. An experiment with four answers

Start with three distinct marks. Let D pair each mark with itself. Use the allowed phase reversal on the alternating line of the six matchings. In the order identity, three transpositions, two three-cycles, its output is

> ψ = (2, 1, 1, 1, −1, −1) / 3. The probabilities are w = (4, 1, 1, 1, 1, 1) / 9.

Indeed v is the signed sum of the six basis kets divided by six. The reflection sends D to D − 2v. Exchanging fields inverts each permutation. Each of the first four is fixed and the last two are exchanged. The vector is fixed. Perform a projective record of a partition of the basis, keep coherence within each part, and set the record aside. Apply the inverse motion and test D. A part of probability b contributes b² to the return, since its unnormalized projected ket has overlap b with ψ.

| What is printed at the midpoint | Part masses in ninths | Return |
|---|---|---|
| A constant | 9 | 1 |
| Did the pairing change? | 4, 5 | 41/81 |
| The pairing up to field exchange | 4, 1, 1, 1, 2 | 23/81 |
| The complete oriented pairing | 4, 1, 1, 1, 1, 1 | 21/81 = 7/27 |

[See the four matrices of surviving terms](Interference.svg)

The penultimate line is the sharpest deterministic label fixed by field exchange on each orbit. The final refinement costs exactly 2/81. It resolves the two directions of a three-cycle. A covariant measuring device can do this if exchange also permutes the two names on the device. A register whose individual names must all be fixed cannot print those two names separately.

All four instruments have the same midpoint populations. The only changed operation is what gets copied. These are predicted probabilities. The last row reproduces the earlier six-matching witness. The two intermediate rows isolate what the earlier all-or-nothing comparison combined.

## 2. The exact task

Choose an orthonormal basis indexed by i. Prepare ψ = U D with weights wᵢ = |ψᵢ|². Store the system through a finite quantum instrument before the next question. A visible flag f includes every classical memory and public output. At most K coherent levels may be used per flag. There is no quantum bypass. A trace-preserving decoder, allowed to depend on f, restores a system on which U† and then the D test are performed. The total restored channel Φ must fix every basis state. This is a calibration on separate trials. Equivalently require the returned basis label to be correct with certainty for every basis input in this same restoration.

That calibration matters. An unconstrained decoder could prepare ψ on every trial and score one. Requiring some other decoder to identify the original basis while letting the echo decoder reset would have exactly this defect. No success filtering or access to a purifying reference is allowed.

Let p(f|i) be flag probabilities and aᶠᵢ = √p(f|i). Distinct inputs present in f have orthogonal encoding supports, by certain discrimination. Therefore each active set Sᶠ has at most K members. More general allowed supports will be useful. Until a label budget is specified, any finite number of flags is available.

### A sharp bound for a prescribed record

> R = ⟨ψ|Φ(|ψ⟩⟨ψ|)|ψ⟩ ≤ Σ_f (Σ_i wᵢ aᶠᵢ)² = wᵀ C w, Cᵢⱼ = Σ_f aᶠᵢ aᶠⱼ.

Every composite Kraus operator in branch f sends |i⟩ into its own line. Otherwise positive leakage out of that line would survive the sum. Write its coefficient as cᶠᵅᵢ with α labeling hidden Kraus alternatives. The exact score is Σ_f ‖Σ_i wᵢ cᶠᵢ‖² and ‖cᶠᵢ‖ = aᶠᵢ. The triangle inequality proves the bound. A single nonnegative diagonal filter per flag attains it. Pack the supported basis states into K levels and unpack isometrically. The restored map multiplies matrix entry ij by Cᵢⱼ. This one choice attains the bound for all input vectors at once for that flag law.

The same expression is the entanglement fidelity on a purification with reduced diagonal w for this channel. For the input Σ_i √wᵢ |i,i⟩ the upper bound even tolerates a general recovery, given exact basis readability at storage. Take the diagonal coefficients of its Kraus operators. Their norms are at most aᶠᵢ and precisely these entries enter the overlap with the purification. This yields a control against a decoder that knows the preparation.

In the initial experiment a future swap selects one off-diagonal entry Cᵢⱼ. Here the tested operation weights every entry by wᵢwⱼ. The same table of amplitudes answers both questions. A single visibility number does not specify the table.

### Two branches

For s distinct depths let N = s!, let η be the normalized signed sum over nonidentity matchings, and write z = exp(iφ) for the relative phase. The allowed orbit starting at D has probabilities 1−p on D and p on η in their two-dimensional span, where

> p = 4(N−1) sin²(φ/2) / N².

If a binary distinction D versus η is all that is protected, and a public law has columns P and Q, their overlap A = Σ_f √(P_f Q_f) gives the best calibrated echo with sufficient storage

> R = 1 − 2p(1−p)(1−A).

This is an optimum. A hidden phase kick can lower the echo with a completely uninformative record. At p = 1/2 a sign reversal of η without any copied information makes the echo zero. Observing poor return by itself does not establish a record.

With symmetric crossover ε on a balanced split the best echo is 1/2 + √(ε(1−ε)). The complementary loss is exactly the [one-sign disturbance curve](/Users/will/Developer/obelisk-v6-wt/01a2820c-untracked-v7/boundary-return/Disturbance.md). For two sites and φ = π/2 one may also apply U a second time and test the exchanged configuration since U² interchanges the two configurations. The general protocol uses U† and tests the original D. At ε = 1/50 the two values are 16/25 and 9/25. That is the same numerical tradeoff as the 98% and 64% channel example under its own calibration.

## 3. Optimal storage for a chosen motion

Here is the general reduction. Let F be a finite family of allowed nonempty branch supports covering all input names. A row may use any allowed support, with no additional constraint on its amplitudes for now. Define P to be the convex hull of their zero-one indicator vectors. A point q in P is the vector of inclusion probabilities of a random allowed set. With unlimited flags the sharp value is

> R*(w,F) = ( max over q in P of Σ_i wᵢ √qᵢ )². (1)

Proof. Write the square root of the nonnegative-filter score as ‖a w‖. Take its inner product with a nonnegative unit vector y on the flags and maximize over y. For each i, Cauchy–Schwarz gives Σ_f y_f aᶠᵢ ≤ √qᵢ where qᵢ = Σ_{f containing i} y_f². These q belong to P. Conversely take any distribution r_f on allowed sets yielding q and choose

> y_f = √r_f, aᶠᵢ = √(r_f/qᵢ) on Sᶠ, zero elsewhere.

Each column has norm one and attains its own bound. If qᵢ = 0 at an optimum then wᵢ = 0, since mixing in a set covering a positive omitted weight gains order √δ at cost O(δ). With unrestricted flags, unused zero-weight names may be covered by extra branches. For the examples here every weight is positive. With a fixed list of at most m supports the same proof works on its convex hull when all weights are positive and it covers the basis. Optimize over such lists for a finite alphabet. If rows are required to include every listed entry this formula applies directly for positive weights after dropping zero-mass rows.

A prescribed public output g can be included. Let W(g|i) be its law and allow any private refinement within g. Apply (1) separately to weights wᵢ√W(g|i), then **sum the squared values**, one per g. Conditional private columns have norm one wherever W is positive. With ordinary size constraints zero columns may simply be omitted. For invariant flags W must itself be constant on the relevant orbits. Shared private names may be reused across g when the decoder sees g.

### A certificate that avoids numerical optimization

Put H = Σ_i wᵢ√qᵢ. A feasible positive q is optimal if every allowed support satisfies

> Σ_{i in S} wᵢ / √qᵢ ≤ H. (2)

For each row apply weighted Cauchy–Schwarz to (Σ_i wᵢ aᶠᵢ)². Bound it by H Σ_i wᵢ√qᵢ (aᶠᵢ)² and sum over f. This gives H². The construction already attains it. The bound is also necessary at a positive optimum by taking a directional derivative toward each vertex. [The verifier](certify.py) uses exact radicals for every support and builds the attaining table.

For all sets of size at most K, P is given by 0 ≤ qᵢ ≤ 1 and 1 ≤ Σ qᵢ ≤ K. To see integrality, perturb two fractional coordinates oppositely. A single fractional coordinate can move unless the total is an integer bound, which would make that coordinate integral too. For positive w, the maximizing q has qᵢ = min(1, c wᵢ²), with the sum equal to K up to the total number of names. This follows by equalizing wᵢ/√qᵢ on unsaturated coordinates, or directly from (2).

For s ≥ 3 at phase π the weights are h = (N−2)²/N² and N−1 copies of b = 4/N². For K ≥ 2, h ≥ b√(N−1) already at N = 6 and the ratio only increases. Include D in every support and choose K−1 other names uniformly. The optimum becomes

> R* = ( h + b √((K−1)(N−1)) )² for 2 ≤ K ≤ N. For K = 1 the value is h² + (N−1)b².

The large return for many marks reflects small departure. It should always be compared with the K = 1 control.

## 4. What exchange symmetry costs at three marks

The following four questions concern different input spaces or calibrations. The public report is free to be constant here. Flags count toward the storage operation and may be discarded after restoration.

| Required basis | Allowed flag law | K for exact arbitrary future on that space |
|---|---|---|
| D and η on the accessible plane | Any | 2 |
| The five normalized inverse-orbit sums on the exchange-even space | Any | 5 |
| All six oriented matchings | Exchange may permute the flag names | 6 |
| All six oriented matchings | Every individual flag is unchanged by exchange | 6 |

For the third case, the optimizer can be averaged over inversion by storing the random choice in the flag. The dimension cap is unchanged and the motion weights are invariant. For the fourth case each support is a union of inversion orbits. The bound (1) remains sharp because q and the constructed amplitudes are constant on each orbit. Each flag can carry the exchange action by permuting its internal levels, which is an explicit allowance. No invariant one-level branch can carry and distinguish both directions of the three-cycle.

| K levels | Plane | Even space | Six oriented | Six with fixed flag names |
|---|---|---|---|---|
| 1 | 41/81 | 23/81 | 21/81 | Impossible |
| 2 | 1 | (4+√7)²/81 | (4+√5)²/81 | (23+8√3)/81 |
| 3 | 1 | (6+√3)²/81 | (4+√10)²/81 | (4+√10)²/81 |
| 4 | 1 | (6+√6)²/81 | (4+√15)²/81 | (4+√15)²/81 |
| 5 | 1 | 1 | (4+√20)²/81 | (6+√6)²/81 |
| 6 | 1 | 1 | 1 | 1 |

For example at K = 2 with fixed names the two three-cycles must share an entire row. Together they contribute 4/81. With the four self-inverse names, store D together with a random transposition, contributing (4+√3)²/81. At K = 5 one can instead store D, both three-cycles, and two of the three transpositions. These two constraints produce a strict price at K = 2 and 5, and none at K = 3 and 4. Exchange symmetry of the law alone does not entail fixed names.

### Why an exact question can cost six levels when motion uses two

On the plane compare the projectors onto D and ψ. Their sandwich coefficient is |⟨D|ψ⟩|² = 1−p. For 0 < p < 1 the off-diagonal compression gives a nonzero matrix unit, hence the generated algebra is M₂. The two bases are unbiased iff p = 1/2. This can be attained at s = 2 or 3 and never at s ≥ 4, since then the maximum departure is at most 23/144. This gives a two-projector instance of the half-return identity. Extending it to an entire Temperley–Lieb chain requires additional relations.

Instead retain all the oriented basis projectors Pᵢ and just one extra exact test Q = |ψ⟩⟨ψ|. Then Pᵢ Q Pⱼ = ψᵢ conjugate(ψⱼ) |i⟩⟨j|. Every weight is positive for s ≥ 3 and z ≠ 1. Thus the algebra is M_N and every flag must be input-independent on the entire matching space. The same calculation on the exchange-even space gives M_((N+I)/2) where I counts involutions including identity. This does not assume that every individual matching is reachable from D. It states which calibration inputs must be protected. At s = 2 a complete transfer gives only a basis state and this extra test alone adds no incompatibility.

## 5. An unknown future and the complete index

A more demanding experiment requires restoration on arbitrary inputs entangled with arbitrary untouched references. Retain exact basis readability. Take F to be all size-limited sets, or the sets invariant under a group of relabelings subject to the same limit. Suppose every orbit fits. There is no flag count limit. Define

> τ = max over q in P of min_i qᵢ = min over probability vectors u of max over S in F of Σ_{i in S} uᵢ.

The equality is linear programming duality for the finite game of choosing a set against choosing a point. Its reciprocal is the fractional covering number, since dividing a probability distribution by its smallest coverage makes a feasible fractional cover and conversely. For these families an optimizing distribution can cover every point with **equal** probability τ. Starting at optimal q, retain each included orbit with probability τ/qᵢ independently. This thinning preserves admissibility, and any mass left on the empty set could be removed and the remainder renormalized to improve τ. Thus none is left at the optimum.

Three optimal quantities follow for the calibrated storage and restoration problem.

| Criterion | Best value |
|---|---|
| Worst pure-state return including any untouched reference | τ |
| Worst half diamond distance to perfect restoration, minimized over designs | 1−τ |
| Least r achievable with r Φ − id completely positive | 1/τ |

For the upper bound choose the dual prior u and a purification Σ_i √uᵢ |i,i⟩. For every branch use (Σ_i uᵢ aᶠᵢ)² ≤ u(Sᶠ) Σ_i uᵢ (aᶠᵢ)². Sum to obtain at most τ. A test for that purification gives half trace distance at least 1−τ. Complete domination with coefficient r would require return at least 1/r.

For attainment take the equal-coverage distribution and the filter of section 3. The flag vector y obeys aᵀy = √τ 1. Hence

> C − τ 11ᵀ = aᵀ(I − yyᵀ)a ≥ 0.

Factoring this positive matrix gives diagonal Kraus operators for Φ − τ id. Its trace multiplier is 1−τ. It follows that Φ = τ id + (1−τ) Ψ for a channel Ψ when τ < 1. This proves all three matching bounds, also with references. At τ = 1 use the identity. With fixed flag names, the distribution on whole orbits and the packing in section 4 meet the symmetry constraint.

On an unrestricted N-name alphabet, τ = K/N for K ≤ N. For six names with each flag fixed, τ is 1/3, 1/2, 2/3, 4/5, 1 at K = 2,…,6. The exceptional case at K = 5 has five orbits and every row must omit at least one. Equal prior mass per orbit upper-bounds the guarantee by 4/5. Omit one uniformly chosen orbit to attain it. The supplied certificate checks every bound, including the Gram factorization. The distribution optimizing this guarantee may differ from the one optimizing the known echo.

### The exact join to the guarded result

For a projective partition into b nonempty sectors, simultaneous pinching E deletes inter-sector blocks. Its complete domination constant is b. Average b unitary conjugations by successive powers of the diagonal operator assigning the b distinct b-th roots to the sectors. Identity has weight 1/b. Conversely an equal superposition of one unit vector per sector has return 1/b. This works for arbitrary sector sizes.

In the balanced word-algebra inclusion S ⊆ T the [guarded complete index](/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Substrate/CliffordCompleteIndex.lean) for the specified expectation on the specified input algebra is 2^(dim T−dim S). When a complete basis record is pinched inside one irreducible 2^q-dimensional block, both descriptions give 2^q. For the general optimized channel above the same order inequality makes sense, but the channel need not be idempotent. The value 5/4 at K = 5 with fixed flags is a domination constant for a channel. It does not assert a fractional dimension for a Clifford word space.

There is a direct formula linking the two sides of this session. A fixed preparation sees wᵀ C w. A worst-case reference can choose the prior that makes sparse storage hardest. Its best guarantee is a fractional cover. Exact sharp tests require full blocks. These answers refer to three different quantifiers on the future.

[Exact checker](certify.py) · [Machine-readable values](results.json) · [Full synthesis](Obelisk.md)
