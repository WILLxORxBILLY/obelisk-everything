# What if information about the future reaches the cut?

[Original finite experiment](FINITE-CUT.md) · [Native comparison panels](outside.obl) · [Replay](outside.py) · [Lean arithmetic](Outside.lean)

**One advance bit can reduce the required changing system from 256 levels to 16 while preserving every ideal answer distribution of the 39-press experiment.** At 16 levels the unique binary disclosure that works, up to relabeling, is which of the two banks will be queried. This is a different leakage channel from [Alice's setting in the separated game](LEAKAGE.md).

Here is the exact tradeoff for every integer budget of forward qubits, with prior entanglement. Even a fully informed sender has to transmit the requested answer in this model.

| Forward qubits | Minimum advance alphabet | Worst-case binary width of disclosure |
|---|---:|---:|
| 0 | Impossible | — |
| 1 | 90 | 7 |
| 2 | 18 | 5 |
| 3 | **10** | 4 |
| 4 through 7 | 2 | 1 |
| 8 or more | 1 | 0 |

The sender here has free computation before the cut. The figures price what has to cross it. They do not charge a streaming controller that must fit inside the same budget during every letter.

## 1. Take the cut apart

Follow [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol). A uniform fresh t consists of two grade bytes. Its [39-letter code](finite_cut.py) is injective. The independently uniform late question z=(s,x) is one of the 270 single-slot nonzero singular grades. What must survive is just the native comparison b(tₛ,x), decoded from the reported byte and bit by the known signed correction. Every prefix has the same button counts. The sender may decode t from the order.

Allow an external scheduler to tell the sender h(z) **before** the state at the cut is fixed. There are at most L possible values. The receiver learns z and knows h. Indeed the 270 prescribed suffixes are distinct, since pulling the fixed stop back through the baseline and suffix uniquely determines the unsigned question. Shared classical randomness independent of both fresh choices is free, so h may be seed-dependent. This is a classical disclosure of a function of the question alone. It excludes question-dependent steering of the initial state, messages chosen adaptively using t, and any further route carrying t to the receiver. Count all timing and side information that violate these premises. In particular a trusted fresh draw physically made only after the prefix cannot signal this way in a forward-causal model. A transcript alone does not establish that premise.

A specimen in class h has a joint state ρₜ,ₕ on CF with dim C=k and marginal on F independent of t in each class. Conditional on h the state cannot depend further on z. The decoder may use any measurement for z on CF. The model includes arbitrary prior entanglement, local randomness and passive memory. A sufficient realization sends C to the receiver while F remains there. For the table take k=2^q with q the forward qubit budget.

**Class criterion.** Embed the questions as vectors of the 16-dimensional binary grade space, putting x in slot s and zero in the other. For a disclosure class J let r be their binary rank. Its minimum possible k for perfect play is exactly ⌈√(2^r)⌉.

* The native polar matrix is nonsingular. The answers on J therefore have exactly 2^r possible strings, all equally probable. If two strings differ, a fixed question distinguishes their cut states with certainty. Their supports are orthogonal. Thus a hypothetical joint decoder recovers the whole string. With common marginal ω on F, each ρ is bounded above by k I⊗ω by pinching into k blocks. Summing against the decoder effects bounds success by k²/2^r. Consequently k²≥2^r.
* Select a basis of J. Convey just its r comparisons by dense coding and reconstruct every remaining answer by binary addition. A maximally entangled k-level pair permits k² orthogonal messages using the cyclic shift and the diagonal phases at the kth roots of unity. In binary widths the usual paired sign and shift suffice. For the actual records, the joint receiver may draw a uniform byte and set the bit by the requested comparison and the fixed correction. This reproduces the full ideal joint answer law at each tested pair because the ideal byte is uniform and determines the bit. The decoder is free to cooperate after the cut as in [Finite cut](FINITE-CUT.md).

This proves an equivalence. The minimum L is the minimum number of rank-≤2q panels covering the 270 questions. Overlaps can be assigned to the first compatible panel. Conversely a perfect randomized protocol must work on all inputs simultaneously at almost every fixed classical seed. This is a statement about a specified information boundary, independent of any internal gate calibration.

## 2. The native covering calculation

Write Q for the original square bit and P for the 135 nonzero zeros of Q in one byte. Each class splits into panels in the two slots whose ranks add. Binary rank d allows at most 2^d−1 nonzero vectors. Hence ranks two and four require at least 90 and 18 classes. Both bounds are attained. The [replay](outside.py) constructs nine disjoint four-dimensional totally singular spaces covering P away from zero. Inside each it partitions the fifteen nonzero points into five two-dimensional spaces. The search adjoins a vector only if all its sums with the current space belong to the desired set, then partitions by branching on the first uncovered point. Successful explicit partitions suffice for the upper bounds.

At rank eight a whole bank fits in one panel. One class of rank below sixteen cannot cover all questions. At rank eight the largest single-bank proper subspace contains at most 71 points, by the character calculation below. A mixed panel then contains at most 72 points by the same bounds. Two panels reaching 270 must each cover a full bank. This proves the unique one-bit disclosure at the four-qubit minimum. Even if an arbitrary alphabet is allowed, the conditional disclosure entropy given a shared seed is at least one bit at this budget. Every class has mass at most 1/2, and equality of entropy requires two equal classes, necessarily the two slots. Likewise at one or two forward qubits the exact minimum conditional entropy is log₂ 90 or log₂ 18 bits, respectively, by the point maxima and equal-size partitions. These entropies are measured before conditioning on the receiver's final information.

At rank six, five spaces suffice per bank. Project the byte to its low four bits, partition the fifteen nonzero outputs into five binary two-spaces, and take their full inverse images including the common kernel. The hard direction is excluding nine classes even if they mix banks.

### One bank, up to four six-spaces

For a subspace U let n(U)=|U∩P| and A=U^⊥ for the original polar form. The native square sum is 136−120=16. Translating the sum by a grade gives the character sum 16(−1)^Q(a). Averaging over A yields, when dim U=d,

    n(U) = 2^(d−1) − 1 + 2^(d−5) Σ_{a∈A} (−1)^Q(a).

Thus the maxima for d=5,6,7 are bounded by 23,39,71. In dimension six the possible sizes are 27,31,35,39. The replay checks all 10,795 such spaces. Two six-spaces intersect in dimension at least four. A binary quadratic form on dimension m≥2 has at least 2^(m−2) zeros including zero. For nonzero polar form, split off a pair with polar value one. On each coset of that plane the four values have odd sum, so at least one vanishes. For zero polar form the function is linear.

We claim upper bounds of **39,69,99,127** points for a union of one, two, three or four six-spaces, respectively. Use the largest space by point count first. If that count is at most 31, each further space adds at most 28 by intersection. Otherwise call this first space U and a further one V. If the intersection has dimension at least five, at least seven points are shared. For two size-39 spaces the stronger bound of nine follows directly by the coset argument below. For a four-dimensional intersection note that (U∩V)^⊥=A+V^⊥, with A=U^⊥ as above.

* If n(U)=35, Q on A is a nonsingular binary plane with three zeros. Each coset contributes ±2 to the character sum, and the zero coset contributes +2. The sum on A+V^⊥ is at least −4, hence n(U∩V)≥5. No further space adds more than 30.
* If n(U)=39, Q vanishes throughout A. In the sum on A+V^⊥ the zero coset contributes four. Each other coset contributes zero or four times the sign of its representative in V^⊥, by linearity of the polar comparison. When n(V)=39 all representatives are singular, giving n(U∩V)≥9, also in the dimensions above four by the same formula. At n(V)=35 at most one representative is charged, giving n(U∩V)≥7. At smaller sizes the general three-point intersection bound suffices. Hence each further space adds at most 30, or at most 28 if its size falls short of 39.

Only four spaces all of size 39 could exceed 127. If their union reached 128 then every pair would have exactly nine shared points. Indeed one may start with any pair, and the possible intersection counts from the coset sum are nine or at least eleven. Each nine-point intersection spans its four-space. Two different such intersections inside a third space would together cost at least eleven points there, since distinct four-spaces meet in at most seven nonzero vectors. So all six intersections must be the same four-space D. The four annihilator planes then lie in D^⊥, are pairwise disjoint away from zero and are totally singular. Yet n(D^⊥)=n(D)=9 by the displayed formula, whereas those four planes require twelve points. This proves the claim.

### Why mixing the slots still fails

Charge a pure panel to rank six in its own bank by enlargement. A mixed panel has at most (23,1), (15,3) or (7,7) points up to reversing slots, according to the rank split. With i pure panels in one bank its coverage is at most both 9+30i and 15+28i, using the union bounds and the trivial ceiling 135. No combination of nine panels can pay for 135 in each slot.

For example five pure panels in one bank leave at most four panels for the other, which cannot suffice. At most five pure panels in total yield at most 18+30·5+24·4=264 points. With six pure panels the split 4+2 leaves at least 8+66 points missing, beyond 3·24. At 3+3 both banks need 36 points. All three mixed panels must be of type (23,1), leaving one bank short. At 4+3 the bank with three pure panels needs 36 more, forcing both remaining panels to give it 23 each, leaving only two for the other bank. At 4+4 one mixed panel cannot give eight to each side. [Lean](Outside.lean) checks the integer exclusion. [Python](outside.py) independently iterates all mixed contributions. This establishes the sharp ten-value requirement.

## 3. Quantitative consequence and physical scope

Below any alphabet threshold in the table, some class has rank r≥2q+1. Use r independent late questions from that class. Group the equiprobable inputs by their r answer bits. The common square-root decoder of [Finite cut §2](FINITE-CUT.md#2-one-hypothetical-measurement-suffices-for-all-the-bounds) guesses this string with probability at most 2^(2q−r)≤1/2. For each basis bit its disagreement with the true string is at most twice the observed bit error. Indeed the squared actual bias (1−2e)² is bounded by the square-root decoder correlation, giving disagreement at most 2e(1−e). Thus the sum of the basis errors is at least 1/4 by the union bound. Across the full 270 uniform questions the loss is at least **1/1,080**, even if the deficient class depends on the shared seed. This is a conservative gap, with no optimal noise claim.

Every observed perfect record is compatible both with a fresh schedule and with preselection plus disclosure. A law reproducing the records cannot demonstrate its own absence of advance information. If the link is independently limited to three qubits, perfect play actually forces some premise to fail unless at least ten advance values are available in the stated model. Hidden bypasses, a larger changing system, steering and a different ordering of events require different accounting. No identification of the physical source, parity, or scalar lift follows from this argument.

Run `python3 -B outside.py "$OBELISK_LANG"` and `lean Outside.lean`. The first invocation checks the complete 32-word dictionary in [the packed source](packed.obl) and executes its 36 judgments. It regenerates [the panel source](outside.obl) from the original native production, executes 69 further judgments and checks every comparison on the 256 addresses against the late-question decoder. The Lean lemmas concern the integer bounds. For the last scalar implication use the sum of basis errors divided by two as the variable named errors in badClass, scaling all quantities together for the integral statement. The analytic and finite-geometric arguments are written proofs. For prior context see the [dense coding and square-root measurement ledger](GROUND-SOURCES.md) and [one-way transmission model](CAUSAL.md). The physical deployments here are hypothetical.
