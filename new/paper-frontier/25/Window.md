# 25.3 · Four stations control escape to infinity

**Theorem.** Fix the mounted signed problem. There is a single number $\gamma>1$ such that in **every** four-dimensional real solution at **at least 60 of the 130 stations** there is a closed word $w$ of one through five linked triangle occurrences or their inverses, based at that station, satisfying
$$\rho(M_w)>\gamma,\qquad \kappa_2(M_w^r)>\gamma^{4r/3}\quad(r\ge1).$$
Here each transition is divided by the positive fourth root of its absolute determinant. Each witness takes at most **15 hits**, and the same witness can be repeated indefinitely. The stations with such a witness hit **every** one of [24.2's 54,000 quartets](../24/Density.md), including 6, 26, 65, 194. The number is uniform over the unrestricted real parameter space. Neither a value for it nor the existence of a four-dimensional solution is asserted.

More strongly, on **any one** prescribed quartet, bounded traces of a specific menu of short words imply sequential compactness of the whole normalized charge-zero action modulo independent real frames. This addresses the noncompact escape left by [24.3](../24/Five.md). [21.3](../21/Stability.md) gave an existential length and location. The argument here localizes both. It does not use the split hypothesis.

## 1 · A singular matrix fills a missing trace

Fix a sequence of solutions. At one tested station use [two linked rigid anchors](../24/anchor.py) given by [the sheet proof](../22/Sheets.md). Multiply each by a unit complex scalar so both square to identity. Diagonalize one and use the other to match its two eigenplanes. In these coordinates the anchors are $X\otimes I,Z\otimes I$, with X exchange and Z diagonal of signs +,−. Write $P=(I,X,Z,XZ)$. For any linked letter write $M=\sum_a P_a\otimes M_a$ and let $u_a=\mathrm{tr}(M_a)/2$. Use normalized traces in the relevant dimension. The rescaled anchor phases affect data by unit factors only.

Require absolute normalized traces bounded by $T\ge1$ for the following fixed words.

1. For each M use the four insertions $P_i M$ (identity on the second factor understood). Then $|u_a|\le T$.
2. For each unordered pair M,N including repetitions, in one fixed order, use $P_i M P_j N$ except the row $i=j=3$. These cost at most five letters. Reverse the pair by transposition of the resulting array of block traces.

Let $H_{ab}=\mathrm{tr}(M_a N_b)/2$. The sixteen possible traces are the transform of H by
$$F_{ij,ab}=\mathrm{tr}(P_iP_aP_jP_b)/2.$$
[Integer replay](window.py) and [Lean](Window.lean) verify $FF^t=4I$. The omitted row reshapes to $G=\operatorname{diag}(-1,1,1,1)$. Thus $H=H_0+kG$, where $H_0$ uses the fifteen known entries and zero for the last, and $\|H_0\|_F\le\sqrt{15}T/2$.

**Use the dimension before bounding k.** The traceless blocks pair in dimension three, so $H-uv^t$ has rank at most three, where v comes from N. Take a unit kernel vector. Since G is an isometry for the ordinary auxiliary complex Euclidean norm,
$$|k|\le\|H_0-uv^t\|_2\le\sqrt{15}T/2+4T^2.$$
This works even for a nonsymmetric cross matrix, with no positivity of the trace pairing. Dropping the identity-identity row as well permits the sum of rows zero and fifteen reshaped to a rank-two matrix invisible to all remaining rows. This control concerns the rank argument alone.

## 2 · Choose bounded real frames

All pairings of all traceless blocks are now bounded. Consider their span in the three-dimensional complex traceless space. Indeed a family of dimension at most one has a common eigenline. In dimension two, a degenerate plane has a nilpotent radical, giving a common invariant line in a basis with that radical strictly upper triangular. Both would contradict [absolute irreducibility](../24/Gluing.md) at the station. A nondegenerate plane is allowed and the argument below accommodates it. More precisely the span is **nondegenerate of dimension two or three**.

Here is a bounded-frame argument avoiding division by small minors. In trace-orthonormal coordinates collect the traceless vectors as columns of Y. The bounded complex symmetric matrix $Y^tY$ admits a unitary congruence to diagonal nonnegative singular values (Autonne–Takagi factorization). Taking their square roots and padding to three rows yields a bounded matrix Z with $Z^tZ=Y^tY$ and nondegenerate column span. Nondegeneracy identifies both kernels with that of the Gram matrix. The column correspondence is therefore an isometry. Extend it by orthogonal bases of the complements. If necessary negate Z to obtain determinant one. Every such three-dimensional isometry is induced by conjugation on the two-dimensional factor. Indeed it preserves the alternating volume $\mathrm{tr}(ABC)$ of traceless blocks, hence their commutator and the scalar part of multiplication, and the resulting matrix algebra automorphism is inner. Thus a complex frame bounds the original letters. Their inverses are bounded by determinant modulus one.

For real matrices the Hermitian norm supplied by this frame restricts to a positive real quadratic norm on the original real vectors, with the same bounds. Choose real orthonormal coordinates for that norm. Rescale the frame uniformly to determinant modulus one, which leaves the conjugated letters unchanged. These norms are proof devices only.

## 3 · Glue boundedness across every active edge

At each of the four centers use the bounded frames of §2, independently. Consider an ordinary edge joining two centers. **Its matrix between these frames is bounded.** Otherwise pass to convergent subsequences of both tuples and divide the diverging edge by its norm. The limiting nonzero matrix intertwines the limiting carried families with exactly the signs and inversions of [25.1](Transport.md). Each family is still absolutely irreducible by [24.1 §1](../24/Gluing.md), since the limit retains invertibility and all actual links. The intertwiner is invertible. But its determinant has gone to zero. This contradiction is the step where simultaneous reuse matters.

Repeat [the actual fold](../24/fold.py) with **classes of frame sequences** at each vertex. Two frames agree in this sense if their changes of coordinates and inverse changes are uniformly bounded. This is an equivalence relation. Transport along any given sequence of invertible maps is well-defined on classes, even for unbounded maps. A loop fixes a class precisely when it and its inverses are bounded in that class.

* Take each center's star separately by radial transport. All linked triangle chords carry the assigned class because their returns are bounded.
* Glue adjacent centers by the preceding intertwiner argument. Matching source classes carried along the same directed edge give matching destination classes. The inverse gives the reverse rule.
* Three-side completion is valid because the square is central negative. Select consistent copies, then introduce forest frames by transport and finish the closure exactly as in [the 53 transcripts](../24/fold.json).

For 6, 26, 65, 194 this retains 1,098 edges and uses 51 forest steps plus 1,364 completions. All 2,513 active edges now carry compatible classes. Pick representatives. The resulting bounded matrices have bounded inverses and a subsequence converges simultaneously to a genuine normalized solution on the whole active charge-zero graph. No singular degeneration is left. No conclusion is needed about the unused edges.

## 4 · From compactness to a uniform experiment

For a station define $D_t$ to be the maximum of zero and the following quantities, over all nonempty words of length at most five in its linked letters and their inverses. Write $\tau=\mathrm{tr}/4$.
$$|\tau(w)|-1,\qquad |\tau(w)-\tau(w^{-1})|/2.$$
For each quartet the infimum of $\max_t D_t$ over solutions is strictly positive if the domain is nonempty. Otherwise a sequence tending to zero has bounded traces on the menu in §1. By §3 take an actual limit. Every reversal test there agrees, so all four stations have common forms by [24.3](../24/Five.md), impossible by [24.1](../24/Gluing.md). Take a strictly smaller positive number $\eta$ simultaneously for the finite list of quartets. At least sixty stations satisfy $D_t>\eta$ by the transversal bound.

If all eigenvalue moduli of a real word lie in $[1/\gamma,\gamma]$, its normalized trace has modulus at most $\gamma$ and its normalized reversal difference is at most $\gamma-\gamma^{-1}$ by pairing reciprocals with complex conjugates in the sum. With $\gamma=1+\eta$ these bounds contradict $D_t>\eta$. Reverse the witness if needed. Determinant modulus one forces some eigenvalue modulus below $\gamma^{-1/3}$. Taking powers proves the condition bound. The corresponding uniform rate per hit is at least $\gamma^{1/15}$ for spectral growth. The condition number is independent of the positive scalar normalization.

**Why two observations?** A trace difference alone can miss growth. [Control](reach.log) multiplies two real plane involutions, tensored with identity, obtaining reciprocal eigenvalues $2^{100},2^{-100}$ with equal forward and reverse traces. All single-letter anchor insertion traces for the moving involution vanish. A separate basis change of size $2^{100}$ makes an anchor large with no change to loop spectra. Neither example claims a full solution. Bounding raw edge norms or using only small reversal differences would miss a step in this proof.

## 5 · Resource and precision boundary

With m linked maps, the compactness menu costs at most $4m+15m(m+1)/2$ scalar traces per station, at most 385,669. The full monitor in §4 can be much larger, at most $\sum_{j=1}^5(2m)^j$ oriented words if enumerated. The small menu controls escape and does not by itself certify all the reversal identities. Whole-map access costs at most 904 maps over a quartet. Products, inverses and tests can then be computed offline. With normalized trace errors at most $\epsilon$ the monitor error is at most $\epsilon$, including the factor one half for a difference. Thus $\epsilon<\eta/2$ would suffice with threshold $\eta/2$. No numerical value of $\eta$, instrument calibration or sampling law has been obtained. A lower bound on worst-case conditioning is compatible with exact invertibility. The remaining existence question requires an algebraic obstruction or a construction.
