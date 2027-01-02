# 170 · The crossing on the complete charged sign and axis family

[26-ray predecessor](../../structure/probes/README.md) · [Actual origin of the 42 labels](../charged/README.md) · [Projection to arbitrary matrices](Transfer.md) · [Matrices](matrices.txt) · [Certificate](ledger.csv) · [Reconstruction](replay.py) · [Lean scalar checks](Bridge.lean)

## 1. What is forced

**Theorem.** At $\kappa=7/172$, for the full **42 rays** of one Clifford star, independent sampling from any common probability, with arbitrary dependence between radius and direction, has
$$
 S+\kappa T\ \ge\ 47/2752 .
$$
The only optimizers in these coordinates are W and **either** uniform demicube separately. This includes arbitrary Borel laws, singular points, arbitrarily large radii and the mean trace condition. No choice of parity before sampling is necessary. Consequently W is uniquely optimal on this family for $7/172<\kappa\le 7/50+2/(5\cdot2^{35})$ by interpolation with [155](../../advance25/global/README.md). D beats W for every smaller multiplier. The first W multiplier on this family is exactly $7/172$.

This extends the 26-ray theorem across the missing parity. One cannot simply apply that theorem twice. The independent product of a mixture includes odd Hamming distances one, three and five. For instance putting the old character formula on a sign and its opposite at nominal radius would demand a positive hinge of $15/4$ where the true hinge is zero. We give an explicit payment for **all** mixed interactions. The much larger cube sites of [167](../rigid/README.md) start on these rays too, but their general boosts leave them. See [169](../boost/README.md) for the other exclusion.

## 2. What is supplied

Use [the primary model and normalization](../../frontier24/primary/README.md), spin two, dimension four, probability, mean trace one, no bound on T in this price problem. The positive-trace shapes normalized to trace four are $I+\Gamma(\sqrt h\,d/x)$ in one common five-generator Clifford representation, with $d=\pm e_i,\ h=2$ or $d=\epsilon/\sqrt5,\ h=5/2$, $\epsilon\in\{\pm1\}^5$. Allow $0<x\le\sqrt h$. On a second draw use $(k,e,y)$ and put $o=\sqrt{hk}\,d\cdot e$. By the actual product formula in [10](../../structure/probes/README.md), including double roots, the trace-normalized kernel C in 168 satisfies
$$
 x^2 y^2(C-47/50)=[H]_+-L,\quad
 H=kx^2+hy^2+2oxy-hk+o^2,\quad
 L=\tfrac{47}{50}x^2y^2-\tfrac7{50}(h-x^2)(k-y^2).
$$
The binary bank supplies the labels and orthogonality under the specified counted read. Neither the realization nor this comparison of prices is a native occurrence rule.

## 3. Minimum repair of the old pair certificate

Use $v(x)=(1,x-1,(x-1)^2,(x-1)^3)^t$. Read [matrices](matrices.txt) in order $U,W_2,a,b,p,r,z,X$, four lines each, divided by 100000. For a pair define $K=L+v(x)^t J v(y)$ as follows (axis first if mixed).

| Relation | J |
|---|---|
| Two axes, signed dot s | $4sU+4(s^2-1/5)W_2$ |
| Axis and sign, sign on that signed axis s | $sX$ |
| Two signs, dot $s=\epsilon\cdot\epsilon'$, parity product $\tau$ | $\tfrac58[s(a+\tau b)+\tfrac12(s^2-5)(p+\tau r)]+\tau z$ |

The new degree-four and degree-three sign features are the products of parity with the old single and double signs respectively. Same-parity data alone cannot see the split of the corresponding matrices. The degree-five channel z vanishes at nominal radius, so incurs no cost in either uniform demicube. The full squared norm paid by this construction is
$$
 \mathcal N=E\frac{v(x)^t Jv(y)}{x^2 y^2}\ge0.
$$
To see this, integrate each angular feature times $v(x)/x^2$ and use the corresponding matrix on its squared mean. $W_2$ acts with factor four on the centered axis indicators, as their dot is $s^2-1/5$. The sign character sums of orders one through five give $s,(s^2-5)/2,\tau(s^2-5)/2,\tau s,\tau$. All separate blocks are positive definite, except z which is positive definite after deleting its zero initial row and column. The joined block on each signed axis and sign coordinate is
$$
 \begin{pmatrix}4U&X\\X^t&5a/8\end{pmatrix}\succ0.
$$
These signs are checked by exact principal minors and independently by rational symmetric elimination. For finite price, the determinant floor implies finite mean squared radius, hence the features are integrable. The pair product **must** come from the same law for this calculation.

**Pointwise part.** Call the families axes, even signs, odd signs. Put $E_{xy}=(x-1)^2+(y-1)^2$ within a family, one across families. Then
$$
 \boxed{[H]_+-K\ \ge\ E_{xy}/1000.} \tag{1}
$$
The complete exact certificate covers **2,267 closed rectangles** in eleven disjoint relation types (closed spatial boxes can share endpoints). Indices 0,1,2 are identical, opposite and orthogonal axes, 3,4 positive and negative mixed, 5 through 10 are Hamming distances zero through five. Upper endpoints 1.41422 and 1.58114 exceed the two possible square roots and the lower bound is zero even in the infinite-radius limit. Digits of the path encode x as the low bit and y as the high bit on each bisection. The verifier checks prefix freedom and area exactly one in every relation, hence no gaps even on the boundaries.

Each leaf lower-bounds the hinge by H or zero, or by $mH$ with the affine m in [replay.py](replay.py) checked in $[0,1]$ throughout the cell. Tensor Bernstein coefficients of the resulting bicubic minus K and the reserve are nonnegative. Local leaves within $1/4096$ of $(1,1)$ in both coordinates instead use centered monomials. The constant and both linear coefficients vanish. The smaller pure quadratic coefficient exceeds half the absolute mixed coefficient plus the sum of all higher absolute coefficients times $(1/4096)^{\deg-2}$. This proves the sign even at exact tangencies. [Discovery of the ledger](check.py) uses polynomial expansion and integer half-splits. [The independent reader](replay.py) builds the angular features from actual labeled pairs and reconstructs every polynomial by evaluations at a four by four unisolvent grid. Both fail on missing obligations. No floating comparison enters (1).

**Conclusion and equality.** The independent price exceeds or equals
$$
 47/50+\mathcal N+ E\big[E_{xy}/(1000 x^2 y^2)\big].
$$
Equality requires a single family and $x=1$ almost surely. Centered axis indicators and signed means then force W, or the single and double signs force the uniform law on one parity by 164. Direct products give the claimed prices. For general traces discard nonpositive traces and reweight the positive part by squared trace on trace-normalized shapes. By homogeneity the lower bound is multiplied by the square of this total weight, at least one by Jensen. Infinite weight is handled on increasing truncations. Equality requires trace one almost surely.

## 4. Actual frontier and search cost

[Transfer](Transfer.md) gives an all-spectrum necessary restriction on any strict improvement. This discrete angular theorem alone gives no unrestricted endpoint. The choice of harmonics is an instance of finite-group positive-kernel programming. [Optional search](discover.py) uses CVXPY and Clarabel with arguments 18 and 4. The eight blocks have 86 independent scalar entries before linear constraints. This solver is a heuristic and reported an accuracy warning. Two earlier proposals failed the axis-to-cube test at the edge $y=0$, leading to explicit hinge endpoint tests. Only the published rational matrices and exact proofs below them are used. Finding the matrices afresh is unnecessary. Verification is linear in leaf count times fixed-size rational transformations, with bit costs depending on depth. A full sign basis in dimension n has $2^n$ labels. This success does not imply tractability as dimension grows.
