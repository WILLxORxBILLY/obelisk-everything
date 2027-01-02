# An explicit rate through both transient thresholds

[Exact classification and contracts](README.md) · [Rational checks](checks.log) · [Arithmetic components](Sector.lean)

The eleven-call obstruction admits a quantitative version. This estimate prioritizes coverage of the entire forced region. Its constants are extremely conservative.

Use the two-group contract of [§1](README.md#1-what-the-data-force), including arbitrary mixed tags and imperfect conditional balance. Write B for the applicable threshold in the first or second row of the table. Let ε<1/4, h>15/16 and f>B. Use any t>0 satisfying

    t ≤ min{(1/4−ε)/32, (h−15/16)/8, (f−B)²/16},
    t ≤ (1/5−ε)/32         additionally if ε<1/5.

Put β=t², a=t⁴/1024 and η=a²⁴/2=t⁹⁶/2²⁴¹. **Every block of eleven performed contacts contracts traceless Hermitian inputs in trace norm by at most 1−η.** For k contacts the half diamond distance to stationary replacement in the fixed case, or to replacement by the prescribed sequence's output from a fixed initial state, is at most

    min(1, 16(1−η)^⌊k/11⌋).

Thus 11⌈log(16/τ)/η⌉ contacts suffice for target error τ∈(0,1), with natural logarithm. For example h=f=1 and ε=23/100 are in the transient regime. The threshold is below 19/20 by squaring. One may choose t=1/6400, giving η=1/(2²⁴¹ · 6400⁹⁶). An exact sufficient count for error 0.01 is 88 · 2²⁴¹ · 6400⁹⁶. This is an existence-scale budget. No physical feasibility or optimal exponent is claimed. Use a smaller-defect rate when available.

## 1. Quantifying a surviving binary distinction

Suppose some two output states have trace distance at least 1−η after eleven calls. By convexity some pure pair of initial states does as well. Every earlier pair ρ_i,σ_i on this trajectory has at least this trace distance. Consequently tr(ρ_i σ_i)≤2η. Indeed the Hilbert–Schmidt overlap is at most the squared root fidelity, and comparing purifications bounds trace distance by the square root of one minus that square.

Take R₀,S₀ their rank-one input projections. At step i, form R_{i+1},S_{i+1} by keeping eigenvalues ≥a of the two positive outputs Ψ_i(R_i),Ψ_i(S_i) and taking the corresponding support projections. Both ranks stay positive by trace preservation and a<1/16. Positivity gives ρ_i≥a^i R_i and σ_i≥a^i S_i inductively. Hence

    ‖R_i S_i‖₂ ≤ √(2η) / a^i ≤ a,   0≤i≤11.

Here the 2-norm is unnormalized Hilbert–Schmidt. Set P_i=R_i and let Q_i project onto (I−P_i)ran S_i. This does not change the latter rank because a<1. The omitted squared length of S_i is tr(S_i P_i)≤a², so ‖Q_i−S_i‖₂≤√2 a and ‖Q_i−S_i‖₁≤√32 a.

Suppress the time index and use primes for the next step. Then

    tr[(I−P′)Ψ(P)] ≤16a,     tr[(I−Q′)Ψ(Q)] ≤48a.

The second estimate sums the discarded tail ≤16a, the input change ≤√32 a by trace-norm contractivity, and an output projection change ≤16√2 a. The orthogonalization acts on comparison spaces in the proof. No intervention on a physical specimen is required.

## 2. The rank test with finite resolution

Let A_j and C_j be the ≥β spectral projections of F_j(P) and F_j(Q), with ranks r_j,t_j. Use L and M for their direct sums over the sixteen visible labels. Write K=U†(I⊗P′)U and J=U†(I⊗Q′)U. Then KJ=0. The preceding leak bounds imply

    tr[(I−K)L], tr[(I−J)M] ≤ 16·48a/β ≤ t².

This follows by retaining only the positive part above the cut, which dominates β times its projection. The extra 16 undoes the average over fresh labels. Since projection ranks are integral, the same capacity inequalities hold as in the [exact proof](README.md#2-start-with-the-surviving-distinction). If the first saturates then tr[(I−L)K]≤t² as well. The visible-pass preimage splits into two projections of ranks p,16−p on K and I−K. Compress them to L and I−L respectively. For the first such subprojection W, ‖W−LWL‖∞≤2‖(I−L)W‖∞≤2t. The second has the same estimate. These compressions are positive contractions with ranks at most the original ranks. The extreme eigenvalue score bound of the exact proof therefore holds with h replaced by h−4t, still above 15/16. The same argument applies to the second capacity.

Even without saturation, ‖A_j C_j‖∞≤2t. Indeed ‖LM‖∞≤‖L(I−K)‖∞+‖(I−J)M‖∞ by KJ=0. In particular the conditional Q output compressed to A_j has norm at most β+(1+ε)4t²≤6t², and similarly in reverse. Each discarded conditional tail has trace ≤16t².

For input rank k one has (1+ε)r_j≥k−16t²>4k(1+ε)/5 by the choice of t. The analogous inequality holds on Q. On the orthogonal complement of the span of A_j and C_j, of dimension at least 16−r_j−t_j, the transient image F_j(I−P−Q) is bounded below by (1−ε−2t²)I on that space. Its lower coefficient exceeds 3/4. Therefore every strict integer restriction in the rank argument still holds, giving either a 6+6 stall or a complementary 8+8 to 8+8 transition within eleven calls.

## 3. Ruling out both possibilities

For a stall, the five unused dimensions require 5(1−ε−2t²)≤4. This is impossible if ε<1/5 by the extra t restriction. Otherwise at most 5ε−1+10t² of the transient trace remains on the active spaces. The rank-six compression of F_j(P) is bounded below there by 2−6ε−16t², subtracting also the ≤6t² from Q. Measure the projection onto the other group's rank-five range. For its own state P/6 processed in that group the miss probability is at most 16t²/6. For the rank-six group the hit probability is at most 1−(2−6ε−16t²)/6 by dimension. Monotonicity under the common processor and measurement gives

    f ≤ √(2/3+ε+16t²/6) + √(16/6) t ≤ √(2/3+ε)+4t.

At a complementary transition both capacities saturate. Each conditional pair has total rank exactly sixteen since the transient input vanishes and the unused-space lower bound is positive. Each large-eigenvalue range has minimum weight ≥1−ε−6t² on its own image. If the tag ranks of P are seven and nine, the same binary measurement gives

    f ≤ √(1−2(1−ε−6t²)/8)+√2 t ≤ (7+ε)/8+4t.

If both ranks are eight, let c be the smallest principal cosine between their ranges. As in the exact proof c≤2√((h−4t)(1−h+4t)). In each purification of F_j(P)/8 the part outside its retained range has length at most √2 t. Project both purifications. Their inner product changes by at most 2√2 t, by telescoping and contractivity of projections. The squared row norms inside the retained principal frames sum to at most one and are each at least (1−ε−6t²)/8. Thus

    f ≤ 1−(1−c)(1−ε−6t²)/8 + 2√2 t
      ≤ b + √t/2 + 4t.

The last line uses that x(1−x) is 1-Lipschitz on [0,1], so moving the score by 4t increases the bound on c by at most 4√t. Every displayed bound on f contradicts f−B≥4√t, since t≤1/128. This proves the asserted eleven-call contraction by Jordan decomposition. The spectator estimate follows from the trace-norm expansion in the exact proof. All constants refer to true lower and upper bounds throughout the intended service, with any prior uncertainty already charged.
