# 145 · All four-dimensional traceless populations lose

[Compact and physical prices, 72](../../consistency/charge/README.md) · [Root pairing](../../geometry/README.md#products-in-indefinite-signature) · [Four-root inequality, 19](../../support/rank/README.md) · [Earlier three-dimensional theorem and obstruction, 129](../../cubic21/iid/README.md) · [Exact Gram coefficients](grams.json) · [Proof tree](ledger) · [Replay](replay.sh)

At $\kappa=7/172$, **every possible attaining or cheaper population must have more than $1/1225$ of its weighted traceless variance outside every four-dimensional real linear subspace.** This includes arbitrary orientations, traces, radii, sign bias and splitting, with arbitrary dependence within a draw. The dimension refers to the real traceless coordinates. The ambient complex dimension remains four.

The earlier rank-three result left an obstruction even for all sphere harmonics on a four-space. The missing datum is the determinant on **each member of the same independently drawn pair**. Its product imposes three simultaneous constraints on the root spread. They share the exact marks used in the harmonic correction. The new proof never requires the two marks or the direction to be independent within a draw.

## 1. Statement and normalization

Apply the positive-trace reduction of 72. For each positive-trace matrix of trace t use the trace-four representative X and weight by $t^2$, normalized to a probability $\mu$. For trace integrable of mean one, the original price $64(S+\kappa T)/(1+4\kappa)$ is at least the normalized shape price L multiplied by $(\int t_+^2)^2\ge1$. For finite price the required moments are finite by the rank-16 trace Cauchy estimate of 72 applied to increasing bounded truncations. Throughout, pair costs use independent draws including coincidences.

Write $\tau=\operatorname{tr}/4$, $a=\tau(X-I)^2$ (trace of the square), $X=I+\sqrt a\, U$, $A=E_\mu a$, $d\nu=a\,d\mu/A$. Cauchy on at most two positive eigenvalues gives $a\ge1$. The real traceless space has inner product $\tau(UV)$ and dimension 15. For any orthogonal projection P onto a real four-space set $e_P=E_\nu\|(1-P)U\|^2$. Let $\delta_4=\min_P e_P$, the sum of the eleven smallest eigenvalues of $E_\nu U\otimes U$.

Our unrestricted inequality is
$$
 \boxed{ L-47/50>A^2(1/500-49\delta_4/20). } \tag{1}
$$
In particular $\delta_4\le1/1250$ gives a strict gap above $A^2/25000$ in shape units. For the compact z of 72, equivalently put $z=t_z I+b U$, $b=\sqrt{1-t_z^2}$, weight by $b^2$ in the definition of $\nu$, and replace $A$ in (1) by the mean of $b^2$, and $L-47/50$ by the compact excess I. The compact statement allows zero traces. Both W and D have $\delta_4=1/5$, so (1) does not resolve the remaining unrestricted crossing.

## 2. Seven inequalities on one pair

Use $x=1/\sqrt a$ (or $t_z/b$), $0\le x\le1$, and analogously y. Let $g=\sqrt{\det(xI+U)}$. The positive and negative magnitude slots $a_i,b_i$ in descending order with zero padding obey
$$
 a_1 b_1+a_2 b_2\le 2(1-x^2),\qquad
 0\le g=\sqrt{a_1 b_1 a_2 b_2}\le1-x^2 .
$$
Indeed write the slots $a_i=R+x\pm f, b_i=R-x\pm h_0$ with $R^2+(f^2+h_0^2)/2=1$. The sum is $2(1-x^2)-(f-h_0)^2$. Put $g=(1-x^2)v$ with $v\in[0,1]$, taking zero if x is one. Use w in the other slot. Define
$$
 m=\tau(UV),\quad h=m+xy,\quad p=(1-x^2)(1-y^2),\quad
 q=1-(x^2+y^2)/2,\quad S_*=p v w.
$$
Here V is the second traceless direction. Use the four product eigenvalue moduli of $(xI+U)(yI+V)$ with algebraic multiplicity. Denote their mean by M and their variance by D. The normalized pair cost is $C=.14 M^2+.86 D$. The trace gives $M\ge|h|$. The three bounds involving products of roots are as follows.

* The [paired mean calculation of 129 §1](../../cubic21/iid/README.md) supplies arithmetic mean c of the two geometric means after pairing, $c\le\sqrt p\le q$. It proves $D\ge0$, $D\ge(\pm h-q)(3q\mp h)$ and $D\ge h^2-2q^2$. It also gives $D\ge(h^2-p)/2$. For the last claim subtract $(M^2-c^2)/2$ from the three-piece minimum there. In order of increasing c the differences are $(M^2-3c^2)/2$, $((13c-8M)^2+M^2)/26$, $(M-c)(5c-3M)/2$. They are nonnegative on their respective ranges.
* AM–GM gives $M^2\ge S_*$ since the product of the four moduli is $S_*^2$.
* The [four-root inequality of 19](../../support/rank/README.md) gives $3D\ge M^2-S_*$. Directly, for four nonnegative r, $3\sum r_i^2-(\sum r_i)^2+4\sqrt{\prod r_i}\ge0$. On the simplex the boundary follows by Cauchy. At an interior minimum the critical equations force at most two distinct r, since $6r_i+2\sqrt{\prod r_i}/r_i$ is constant. Two pairs give twice the squared difference. For $u^2,1,1,1$ the expression factors as $2u(u+2)(u-1)^2$.

Thus C is bounded below by the maximum of these seven polynomials, listed in certificate order,
$$
 .14 h^2+.86 F,\qquad
 F\in\{0,(h-q)(3q-h),(-h-q)(3q+h),h^2-2q^2,(h^2-p)/2\},
$$
$$
 .14 S_*,\qquad (32/75)h^2-(43/150) S_* .
$$
Singular spectra, ties and defective products are included by the pairing theorem and continuity. No eigenvalue derivative is used.

## 3. The inequality certified on the whole five-cube

Put $u=2x-1$, $Z=(1,u,u^2,u^3,g,ug)^T$ and use $Z'$ on the second site. Let $G_j$ be the six matrices in [grams.json](grams.json) divided by $10^7$. They are positive definite. Write $f_j=G_j^{1/2}Z$. The normalized sphere harmonics on a four-space are
$$
 B_0=1,\quad B_1=m,\qquad
 B_j=(2jm B_{j-1}-(j-1)B_{j-2})/(j+1).
$$
The following pointwise inequality holds for all $x,y,v,w\in[0,1]$, $-1\le m\le1$:
$$
 C-.94 x^2 y^2 >
 .002 + \sum_{j=0}^5 (Z^T G_j Z') B_j(m). \tag{2}
$$

**Exact finite proof.** In each of the seven polynomials subtract the target and the right side. Use $m=2t-1$, coordinates $(x,y,t,v,w)$ and tensor degrees $(4,4,5,1,1)$. [poly.py](poly.py) uses exact tensor interpolation at the full equispaced nodes and the harmonic recurrence. [source.py](source.py) uses the explicit Chebyshev polynomials of the second kind divided by $j+1$, power expansion and direct Pascal conversion. Both calculate 4,200 identical lower integers by multiplying the Bernstein coefficients by $10^{12}$ then taking floors. Positive definiteness is checked independently by leading minors and alternating characteristic coefficients. Symmetry makes all roots of the characteristic polynomial real, and the signs exclude nonpositive eigenvalues.

[cover.cpp](cover.cpp) uses nonnegative Bernstein interpolation. For a subdivision it bisects the specified coordinate, keeping both closed children by repeated averaging with downward integer rounding at each step. One nonnegative polynomial suffices, or any nonnegative convex combination of two. Each accepted leaf encodes indices a,b in byte $5+7a+b$ and weight $t_0$ in the next byte. The actual combination has weights $t_0/256$ and $1-t_0/256$, also allowing a=b. The five lower byte values specify splits in preorder, lower child first.

[read.cpp](read.cpp) independently consumes that tree with direct binomial half-interval transforms and one downward rounding per resulting coefficient. It checks the selected combination on all 600 tensor coefficients per leaf. The two readers use exact signed integers. The seed absolute bounds are below $2^{50}$, half transforms have weight at most $2^5$, and the final weighted sums at most $2^8$ times the seed bound. These fit signed 64 bits. The downward right shift in the writer uses C++20. The reader implements negative floor division separately. Both require full inputs. The reader rejects missing nodes, invalid selectors, negative coefficients and trailing data. The script tests a truncated tree as a negative control.

| Quantity | Exact count |
|---|---:|
| Visited cells | 42,643 |
| Accepted leaves | 21,322 |
| Mixtures of two distinct branches | 16,891 |
| Open leaves | 0 |
| Maximum depth | 25 |
| Final lower coefficients checked | 12,793,200 |
| Least final integer before division by $256\cdot10^{12}$ | 875,520 |

This proves strictness even on subdivision boundaries. The integer Gram matrices were discovered numerically by an exchange SDP. Search used sampled cuts and local optimization. No search result enters the proof except the displayed rational matrices, certified afresh.

## 4. The four-space projection and a universal remainder

At exact rank at most four, each $B_j(m)$ is a PSD kernel by the spherical addition formula. For example, take an orthonormal basis of degree-j harmonics with normalized surface area and average the products of evaluations over the basis. The rotationally invariant sum is one at identical arguments and satisfies the normalized zonal recurrence above. Multiplication by a Gram kernel preserves positivity. The sum on the right of (2) therefore integrates nonnegatively for iid samples on any such four-space, even when the radial and determinant marks depend arbitrarily on the direction.

For the general case fix P as in §1. Write $d=1-\|PU\|^2$, $e=1-\|PV\|^2$, $r=(1-d)(1-e)$ and $s=\langle PU,PV\rangle$. Then $|m-s|\le\sqrt{de}\le(d+e)/2$, $0\le1-r\le d+e$. The homogenized kernel
$$
 r^{j/2}B_j(s/\sqrt r)
$$
is PSD by the same addition formula, taking the polynomial continuation at zero. The leading monomial difference between $B_j(m)$ and this kernel is a positive coefficient times $m^j-s^j$. It too is PSD since it takes the inner product of the parts of $U^{\otimes j},V^{\otimes j}$ orthogonal to the projected tensor space. For degrees zero and one there is no loss. The absolute values of the remaining differences for degrees two through five are bounded by $b_j(d+e)/2$ with
$$
 (b_0,\ldots,b_5)=(0,0,2/3,3,46/5,71/3).
$$
Indeed for degree two the loss is $(1-r)/3$, for degree three at most $|m-s|+1-r$. For degree four the remainder times five is
$$
 -12(m^2-s^2)+(1-r)(1+r-12s^2),
$$
of absolute value at most $24|m-s|+11(1-r)$. For degree five the remainder times six is
$$
 (m-s)(6-32(m^2+ms+s^2))+(1-r)s(6(1+r)-32s^2).
$$
The factors in parentheses have absolute bounds 90 and 26, respectively.

For each single site,
$$
 \sum b_j\|f_j\|^2\le49/20.
$$
For fixed x the left side is convex in v. Check v=0 and v=1. [source.py](source.py) verifies each degree-six polynomial by its seven Bernstein coefficients on 32 equal x intervals, all strictly below the bound. [Rational coefficients](weight.csv). Cauchy thus gives $\sum b_j|f_j\cdot f'_j|\le49/20$. Integrating leaves the sum of the nonnegative PSD charges less a debit at most $49 e_P/20$. Multiply by $A^2$ to recover L since the trace-four product cost is scaled by $aa'$ and $aa'x^2y^2=1$. Optimizing the projection gives (1).

## 5. Reproduction and scope

With Python 3.12, SymPy, NumPy, GNU g++ in C++20 mode, Lean 4.36 and Mathlib, run here

~~~sh
sh replay.sh > reproduced.log
cmp reproduced.log replay.log
lean -j1 Four.lean > formal.log
cmp formal.log lean.log
~~~

[Runner](replay.sh) · [Ledger and verifier counts](replay.log) · [Six scalar lemmas](Four.lean) · [Printed dependencies](lean.log). The matrix-domain, harmonic and measure arguments are mathematical proofs. The five-dimensional positivity check is computer assisted. The extrapolation to rank four uses the determinant on the same two sites as the angular reading, without replacing independently drawn partners by an engineered pair law. The compact estimate is valid on every positive packet and every reweighted positive test, including the inverse-column laws. An unrestricted proof at higher effective dimension still needs further constraints.
