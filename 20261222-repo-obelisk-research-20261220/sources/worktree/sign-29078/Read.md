# A relative minus with no edge sign convention

[Interactive experiment](View.html) · [Lean over complex amplitudes](Sign.lean) · [Core](check.log) · [.obl certificate](Relative.lean) · [path census](loops.log)

## What the earlier work established

In the [December charge session](file:///Users/will/.codex/sessions/2026/12/12/rollout-2026-12-12T21-17-56-01a26d68-39e6-7261-bce5-6ed05c61e55f.jsonl#L5033) the question was whether histories ending in the same charge must still be distinguishable. [Orders.lean](../origin-survival/synthesis/Orders.lean#L76) separates a shared-start joint reading from an isolated reading. [Lift.lean](../charge-recovery/forcing/Lift.lean#L89) fixes a signed generator in its forced negative square result. Its next example shows the effect of relaxing that condition. The [boundary session](file:///Users/will/.codex/sessions/2026/12/16/rollout-2026-12-16T22-23-31-01a2823d-b1f8-7041-8944-644de39c94b9.jsonl#L2038) asks for comparison of orders itself, and [History.lean](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/History.lean#L33) distinguishes a cross-comparison from an individual effect.

The previous [3 × 5 test](../clocks-29078/compare.py) explicitly supplied both the phase rule and the plus/minus instrument. It showed sensitivity to a phase. Even requiring U and V individually unitary and commuting allows both relative lap signs. Replace U by −U. The paths U¹⁵ and V¹⁵ still meet, and their relative sign reverses. Bare associative composition permits a positive path weight on every history.

## An unavoidable distinction if the dynamics are closed

Retain the phase graph, with elementary moves U and V incrementing the two coordinates modulo 3 and 5. Require a stationary linear step preserving inner products on every input, with both outgoing moves available at every position and no other positions reached. Equip distinct positions with orthogonal subspaces. These are extra physical assumptions. No microscopic Hamiltonian is claimed.

At any target t the two parents t−U and t−V have exactly one common child, t. The matrix element of W†W between their input subspaces is therefore A†B where A and B are the two incoming blocks at t. It must vanish. Since both are nonzero, the target must hold two orthogonal ranges. A scalar per position is impossible. Two dimensions per position suffice, using a unitary mix followed by a shift on each port. The lower bound is pointwise. At minimal dimension those ranges are lines. The two outgoing scalar rows at each parent must form a two-by-two unitary in the incoming basis. Thus the incoming port is forced by closure at minimum dimension. The requirement that every arrival can continue in either direction additionally excludes zero entries. A deterministic routing permutation would otherwise remain possible.

Write the matrix at the origin as

    M = [ a  b ]     rows = next direction U,V
        [ c  d ]     columns = incoming direction U,V

Orthogonality gives a·conj(b)+c·conj(d)=0. In particular

    (ad)·conj(bc) = −|cd|².

The right-hand side is strictly negative for full mixing. The two products have a relative phase π for arbitrary complex entries. Rephasing any row or column gives both products the same phase. This is a relation between alternatives. Individual signs are not fixed.

## Two experiments with different assumptions

**Recorded outputs.** For the earlier instrument architecture use two operators K₀=aU+bV and K₁=cU+dV with commuting unitary shifts. In this paragraph the rows are recorded outputs and the columns are shift choices, distinct from the incoming-port model. Completeness requires the two coefficient columns to be orthogonal because I, U†V and V†U have disjoint support. They need not each have norm one. For the same two-click record 01 the routes UV and VU then have amplitudes proportional to ad and bc, with a common shift factor. The sign follows in two steps. If the two shifts have a nontrivial relative phase around a square, that extra phase multiplies the answer. No two-step universality is claimed for an arbitrary position-dependent network.

**Closed return.** Start at the origin with incoming U. Traverse U three times and V five times, in either order. The two histories agree on position at eight but retain different incoming ports. Append a common ninth send. All non-origin factors combine into the same nonzero scalar z because both histories traverse the same two loops and the same non-origin turns. No simultaneous spatial calibration is needed. For stationary gates, the amplitudes are

|Final send|U lap then V lap|V lap then U lap|First times conjugate of second|
|---|---|---|---|
|V|z a c d|z c b c|−abs(z c² d)²|
|U|z a c b|z c b a|abs(z a c b)²|

The two histories end at the same position and port within each row. Neither the two rows nor their endpoints are identified with each other. [Sign.lean](Sign.lean) proves strict negativity and vanishing imaginary part of the first comparison using just the orthogonality equation and nonzero factors.

For rings n,m ≥ 3 the same construction works at n+m+1. It is shortest for a pair with phase ratio independent of arbitrary stationary phases on the directed edges, at fixed starting and ending ports. Equal directed-edge counts are necessary because each outgoing row can be independently rephased. The final edge is common, so remove it. If the remaining length is less than n+m then either fewer than n horizontal or fewer than m vertical steps occurred. In the former case each visited column occurs in exactly one contiguous run, with its vertical count determined by the edge counts. The horizontal steps separate those runs, fixing the entire word. The latter case exchanges rows and columns. Thus no distinct pair exists earlier. This argument concerns the closed position-and-port experiment, not instruments with an external outcome record.

More generally, compare any histories with equal directed-edge counts and matching initial and final ports. At each vertex their differences in the four turn counts have zero row and column sums, hence form k times [[1,−1],[−1,1]]. Their amplitude ratio is the product of (ad/bc)^k over vertices. **The relative sign is (−1) raised to the sum of the k values.** The magnitudes may vary. This criterion is complete for stationary, fully mixing two-port networks with independently variable row phases.

## What could be observed

The unrestricted nine-step endpoint has other histories. A coherent filter can retain positions on either coordinate axis after each move and select return to the origin at step eight. It must preserve coherence within that union and must not store which loop was taken. A departure from the origin must then complete its lap. The only solution to 3r+5s=8 in nonnegative integers is r=s=1. [loops.py](loops.py) checks both orders by exhaustive enumeration. These projections are a proposed measurement protocol, separate from the unfiltered path identity.

Put p=|a|². Conditional on passing that filter the two output probabilities are 4p(1−p) for U and (2p−1)² for V. At balance V vanishes. The unconditioned survival probability is |z|²(1−p). Holding the route label in an external orthogonal record suppresses the interference. The diagram is a calculation, not a hardware measurement.

## Checks and failure cases

[check.py](check.py) uses Core on every sign assignment of a real 3/5,4/5 mixer. It derives the admissible rows by checking the Gram matrix. Exactly eight pass. [Derive.obl](Derive.obl) checks the four-bit parity against these labels. [Relative.obl](Relative.obl) allows either common route sign and checks relative constancy and individual ambiguity. Core needs four sign readings for membership before imposing losslessness, zero for the relative sign afterwards, and two for an individual diagonal product. On the 15-position instrument the two column weights are 5/13 and 12/13. The positive control has the same individual magnitudes but leaves an off-diagonal Gram entry of 288/845. The sixteenth computational coordinate is unused.

[loops.py](loops.py) uses a separate closed two-port calculation with a real orthogonal origin mixer and varying non-origin mixers. Core contracts the exact origin paths. The non-origin product cancels in the ratios. The census counts all pairs with identical directed-edge counts, common starting port U and common final port. There are none through eight moves, then one negative and one positive pair. The history search covers five ring sizes. The arbitrary-size bound is a written proof.

Losslessness with more output channels guarantees a zero sum of interference terms. No particular pair is obliged to oppose. Columns (1,2,2)/3 and (2,1,−2)/3 are orthonormal and give two positive cross terms followed by a compensating negative term. Bare invertibility also fails to force the sign, as the all-positive invertible matrix with rows (3,4)/5 and (4,3)/5 shows. Time-varying local phases, hidden path records, or zero routes can defeat the closed comparison. The scalar contact law alone does not entail lossless coherent evolution.

Run `bash replay.sh` in this folder. All generated files stay here.
