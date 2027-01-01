# 149 · Global stability at 3/25 for arbitrary spectral dependence

[Starting theorem 142](../../closure23/phase/README.md) · [Peer source f25b2af8](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/FOURTEEN.md) · [Corrections 136–139](../../contact22/README.md) · [Directed replay](verify.sh) · [Coverage](assemble.log) · [Cost](effort.csv)

Let $\mu$ be a Borel probability on Hermitian four by four matrices with at most two strictly positive and two strictly negative eigenvalues, with integrable trace of mean one. For two **independent** draws use the four moduli $r_i$ of the eigenvalues of the product, with algebraic multiplicities. The supplied prices are $S=E[\sum r_i^2-(\sum r_i)^2/4]$ and $T=E(\sum r_i)^2$. The physics and the choice of multiplier are external to Obelisk. The [primary-source comparison](../primary/README.md) specifies the normalization.

**Theorem.** At $k=3/25$, $S+kT\ge13/500$ with equality exactly at the uniform ten signed words W up to common unitary. Consequently the first global W transition satisfies $7/172\le\lambda<3/25$. This removes over 5.9 percent of the formerly unresolved interval by itself. Interpolate to [139](../../contact22/transfer/README.md) for uniqueness all the way through $7/50+2/(5\cdot2^{35})$. The strict upper bound uses existence of a distinct optimizer at the first transition [142](../../closure23/phase/README.md).

## Three simultaneous stability measurements

On the positive trace part write $t=\operatorname{tr}x$ and
$$
 x=tN(wI/2+X)/4,\quad \operatorname{tr}X=0,\quad \operatorname{tr}X^2=1,\quad N=2/w .
$$
Use the [ordered spectral inverse](../../geometry/README.md) with variables $w,m,d$ and $2\xi=1-(w-d)^2-d^2-4m$. Put
$$
 d\nu=t^2N^2 d\mu,\qquad Q=(w-1/\sqrt2)^2+4\xi^2+d^2,\qquad
 \rho=\max(|w-1/\sqrt2|,\xi,|w'-1/\sqrt2|,\xi').
$$
Primes refer to the other draw. Take the degree-two feature U defined by its positive kernel
$$
 \langle U(X),U(Y)\rangle=
 \tfrac12[(\operatorname{tr}XY)^2+\operatorname{tr}(XYXY)]-
 \tfrac1{40}-\tfrac16\operatorname{tr}[(X^2-I/4)(Y^2-I/4)] .
$$
This is the level 84 remainder from the [Pauli expansion](../../kernel/README.md), obtained by setting both scalar variables to zero in the symmetric square. It depends linearly on the full real second moment of the fifteen traceless coordinates, including cross terms. It discards other components of that moment. It is distinct from the full covariance used in [150](../rank/README.md).

For $M=\int t_+^2 d\mu$, $H=\int Q\,d\nu$, $A=\int X\,d\nu$ and $B=\int U\,d\nu$, our stronger assertion is
$$
\begin{aligned}
256[S+kT-(1+9k)M^2/80]\ &\ge c_0H^2+c_{15}\|A\|^2+c_{84}\|B\|^2\\
&\quad+\iint \min(2^{-17}\rho^2,2^{-35})\,d\nu\,d\nu',\\
10^{14}(c_0,c_{15},c_{84})&=(529616172,3653673466,35276200881).
\end{aligned}
$$
Move the baseline to the right when needed. If the left price is finite then all these terms are finite. For instance $S+kT\ge k E|\operatorname{tr}(xy)|^2\ge k(E\|x\|_{HS}^2)^2/16$ by applying Cauchy to the eigenvalues of the real second moment matrix on each bounded restriction. Thus $\nu$ is finite since $t^2N^2=16\|x\|_{HS}^2-4t^2$. For infinite price use the extended inequality on bounded restrictions. No signed vector integral of infinite mass is required.

### Kernel and Gram part

For the normalized pair $P=wI/2+X,P'=w'I/2+X'$ use $K=(K_{23/200}+K_{1/8})/2$ from the exact JSON sources [fourteen](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/kernel_23_200.json) and [eleven](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/eleven/kernel_all.json). Take zero padding on missing rows. With $e_i$ the elementary functions of the eigenvalues of $PP'$ and $a=e_1$ the eight channels A through G and R multiply respectively
$$
 a^3-2ae_2+e_3,\ ae_2-e_3,\ e_3,\ a^2-e_2,\ e_2,\ a-ww',\ 1,\ \operatorname{tr}[(X^2-I/4)((X')^2-I/4)] .
$$
The normalized baseline subtracted in the scalar Gram block is $(1+9k)w^2(w')^2/5$.

[gram.py](gram.py) re-derives the Pauli polynomial identities, checks both digests and verifies all three contact values and their jets exactly. In the scalar, 15 and 84 blocks subtract respectively the rank-one matrices along Q and the constant monomial multiplying X and U. For each reduced block G and selected coefficient vector q the exact maximum payment within that block is $(q^\top G^{-1}q)^{-1}$ by Cauchy, with equality on $G^{-1}q$. In the scalar block first remove the known null direction by deleting a coordinate of nonzero null component. The vector q annihilates that null direction, so positivity and the maximum are unchanged. [Exact inverse solves](gram.log) in the two rational components give the displayed constants rounded **down** to $10^{-14}$. After the three deductions the [six blocks](levels.csv) pass strict characteristic polynomial tests at both rational endpoints bracketing $\sqrt2$ on their reduced spaces. For a real symmetric M, strictly positive coefficients of $\det(zI+M)$ exclude nonpositive eigenvalues. Affinity and convexity give the result at the true radical. This is a statement of optimal deductions from individual Gram blocks, without any claim of optimal constants over actual populations.

Integrate the resulting PSD expansion against $\nu\otimes\nu$, or first on bounded restrictions. The mixed terms of any Gram feature sum to a squared norm by independence. The baseline uses $\int w^2d\nu=4M$. Pair prices have scale $d\nu d\nu'/256$ by homogeneity and pairs omitted at nonpositive traces have nonnegative cost. This proves the claimed inequality once the following pointwise comparison is established.

## The directed comparison

Write $L_k(P,P')$ for the normalized pair price. On $\rho\le1/50$, [137](../../contact22/local/README.md) proves the requisite $L_{23/200}-K_{23/200}\ge2^{-17}\rho^2$. We applied the **same corrected tube proof** to the other kernel, at $1/8$, with [these signs, strip and face bounds](contact.log). The singular-value pairing, signed pole reduction, positive endpoint derivative and full series tail conditions in 137 are all needed. [tube.sh](tube.sh) regenerates both proofs, including the enclosing Arb coefficients, strict derivative inequalities on the enlarged tube and directed face interpolations. On the $1/8$ side there are 228,199 visited face cells. [local.py](local.py) checks the dyadic cover and independently computes vertex, curvature and tail charges with rational arithmetic on each reported weakest leaf. Its smallest lower floor is $7633593421/10^{15}>2^{-17}$ ([all three](contact/local.csv)). Affinity gives the same gap throughout the tube at the midpoint. We do **not** interpolate an unverified global endpoint.

Outside the tube the [full ledger](ledger) establishes $L_{3/25}-K\ge 2^{-35}$. Here are the analytic dependencies and the precise substitutions needed to audit it.

1. Use [the real-root bound and product pairing](../../geometry/README.md), [shape domain and pruning](../../residual/domain/README.md), [corrected sign and slab analysis](../../residual/proof/README.md), [the signed exterior cube](../../bridge/slice/Audit.md) and [opposite-pole reserve lemma](../../consistency/bulk/README.md). The four product magnitudes have sum $s$ between $4(qq')^{1/4}$ and $\sqrt{(1+w^2)(1+(w')^2)}$, where $q=m((1-w^2)/2-d^2-m)$. The bounds are closed at collisions. Uses of positive products and division in the strengthened tests are conditional, with the general bounds retained elsewhere. The pairing gives the singular case by closure. Truncated exterior or root estimates from the archived code are unnecessary.
2. With $E_j$ the magnitude elementary functions, absorb the pole sign $\sigma$ into A,B,C. The raw pole upper expression for kernel minus price is
$$
 G+F(\sigma s-ww')+(D-c)s^2+As^3+|R|ee'
 +(2-D+E-(2A-B)s)E_2+(A-B+C)E_3 ,
$$
where $e^2=\xi^2+d^2-d^4$ and $c=3/4+k$. This follows from $\sum r_i^2=s^2-2E_2$. Only $c$ changes in the common price subtraction. The sign correction, range of the signed moments, opposite-pole differences and admissibility conditions are price-independent. The upper bound, its pure s curvature and the low endpoint polynomial all use the **same** enclosing interval for $c=87/100$. [prepare.py](prepare.py) checks the SHA-256 of the proof sources and replaces exactly these three constants. It checks the new delegation inequalities imply $\rho<1/50$ even with the actual binary cutoffs. All tests of polynomial sign or margin inside the proof use the new interval coefficients.
3. [tensors.py](tensors.py) expands the forms at $2\xi$ in both arguments over $\mathbb Q(\sqrt2)$, with 160-bit radical isolation and conversion checked by back-substitution as rational endpoints. A [second implementation](coefficients.py) expands $1-(w-d)^2-d^2-4m$ by symbolic polynomial arithmetic and exact matrix congruences, then checks **every** interval with 250-bit radical isolation. It also checks the degree and downward-closed support conditions of the translation code. [Counts](coefficients.log). The degree-three translation keeps a uniform absolute allowance for **every** higher coefficient. The allowance acts pointwise as in [the proof of the Taylor remainder](../../residual/proof/README.md), with no assumed derivative bound on the discarded tail.
4. [read.cpp](read.cpp) reconstructs all 734 trimmed roots from the closed mesh and visits every unordered pair, including all 734 diagonal pairs. Split tags require both children at an exactly represented midpoint. A terminal tag is an interval exclusion, a verified tube delegation, or a successful bound on **both** signs and the full s interval. A refresh rebuilds Taylor coefficients. The checker ignores discovery splits as evidence of positivity and recomputes every inequality at accepted leaves using the same directed arithmetic library. It rejects empty trees, truncations, missing roots, paths deeper than 90 splits and mismatched margin records, and unsafe floating exceptions. It does not require a favorable root multiplicity. The original [rounding proof](../../residual/proof/README.md) applies unchanged. IEEE binary64 endpoints store minus-lower and upper with upward rounding, explicit downward square roots where required, round-mode and gradual-underflow checks on each worker, no fast math and no contraction. The verifier assumes this compilation and hardware model. The reported $2^{-35}$ is a **certified floor**. Several sufficient tests report that floor even when the true margin is larger.
5. [Assembly](assemble.log) and [replay](replay.log) agree on 6,689,377 accepted leaves, 451,822 excluded leaves, 7,974 tube delegations, zero missing pairs. Discovery including discarded capped attempts visited 20,975,771 nodes and made 239,279,661 slab calls. [effort.py](effort.py) combines the full accepted summary with [failed prefixes](ledger/retry.csv) and checks that each next pass was exactly the unresolved set. Counts measure this deterministic search policy, excluding exploratory pilots, replay and compilation. They are unrelated to the number of native comparisons or executed turns. See [discover.sh](discover.sh) for optional regeneration and [verify.sh](verify.sh) for the shorter replay and corruption test.

## Equality

$M\ge(\int t_+d\mu)^2\ge1$ forces $t=1$ almost surely at equality. Then Q vanishes almost surely, giving $x=(I+\sqrt2\Gamma)/4$ with $\Gamma$ a traceless Hermitian involution. For two such points take the two principal cosines of [the fixed orbit calculation](../../geometry/README.md), and put $x_i=1+2c_i$, $v_i=\max(1,x_i)$. At this normalization the signed elementary data are
$$
 e_1=(x_1+x_2)/4,\quad e_2=(1+2x_1x_2)/32,\quad e_3=(x_1+x_2)/256 .
$$
The normalized pair cost is $[4(v_1^2+v_2^2)-4+(4k-1)(v_1+v_2)^2]/64$. [orbit.py](orbit.py) evaluates both exact kernels separately on the four rectangles obtained by cutting at $x_i=1$. The difference is bicubic there, so inversion of the four-point Bernstein evaluation matrix on both axes is exact. [The coefficient floors](orbit.csv) have 58 strictly positive entries and six corner zeros **per kernel**. Thus only equal cosines in $\{-1,0,1\}$ allow contact. By continuity this holds on the whole support squared. Distinct axes anticommute. Six such axes would give 64 orthogonal words in the 16-dimensional matrix algebra by conjugation and the trace, impossible. Four generate the full algebra and the fifth is unique up to sign by the commutant. The same trace-orthogonal basis identifies any two sets of four generators by a star automorphism, hence by a unitary. For atom masses $p_i$ on at most ten signed axes the trace-four price is $16k+(32+128k)\sum p_i^2$, minimized precisely at ten equal masses. The five signed Pauli axes realize this. Equality is geometric and says nothing about the source history.

[Lean](Payment.lean) checks interpolation, physical scaling, the finite word price identity, the size implication and interval arithmetic. The matrix arguments are written proofs and the polynomial sign checks are separate computer-assisted proofs.
