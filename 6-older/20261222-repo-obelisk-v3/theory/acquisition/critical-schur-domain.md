---
title: Direct Schur tests and a spectral polynomial sector for the zero-spare quartic
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-inward-schur.md
  - theory/acquisition/critical-collision-gram.md
  - engine/coherent_bridge/verify_critical_schur_domain.py
  - engine/coherent_bridge/verify_critical_spectral_bernstein.py
---

# Direct Schur tests and a spectral polynomial sector for the zero-spare quartic

Work at $\eta=2\sqrt2$ with three ordered normalized negative levels in $[-1,1]$, zero spare mass, critical gauge and $1/2\le s\le2/3$. All the previous certificates retain their scopes. The direct matrix test gives strict positivity of both the actual lower block and the cleared Schur numerator on the complete five-dimensional box
$$
 [-0.925,-0.895]\times[0.195,0.225]\times[0.925,0.955]
 \times[0.685,0.715]\times[0.935,0.965],
$$
where the last two coordinates are the raw negative ratios $b,k$ in $(1,b,k)$. A separate exact spectral polynomial certificate gives positivity for **all spacings** throughout the mass rectangle
$$
 |b-2/3|\le1/50000000,\qquad |k-1|\le1/50000000.
$$
Both statements concern the degree-four Hermitian Gram for the saved physical cap. The two-sided transfer and the low-gauge result give the sufficient quartic on the physically admissible parts of these regions, uniformly in phase.

## Direct certification with the actual matrix

Partition $G$ into its constant mode $a$, its coupling column $c$, and its lower block $B$. The exact polynomial identity
$$
 N=a\det B-c^*\operatorname{adj}(B)c=\det G
$$
retains the signed cancellation. Order the constant mode last. Four positive interval LDL pivots establish $B\succ0$. A positive fifth pivot proves $N>0$ via the product of all five pivots. The implementation can also use a directly enclosed determinant when it has already proved $B\succ0$. Both calculations use one outward-enclosed physical Gram coefficient array. They avoid comparing a detached upper bound on the coupling to a detached lower bound on the constant mode. The preceding inward checker supplies the polynomial evaluator and its source binding.

The stated box was covered by 1024 dyadic leaves using the direct test alone. Its least certified numerator in the checker's raw phase normalization exceeds $7.99$. The normalization divides by $n_0^3n_v^4$, with $n_0=1+k^2$, $n_v=1+b^2+k^2$, and leaves the positive diagonal phase rescaling out of the determinant. At the center with $g/\sqrt V=0.88$, phase $-0.45$, one physical symbol separately gives $\mathcal P\approx-0.00515040577$, $F_9\approx-0.00547200536$, and physical $F\approx-0.00547196964$.

For the full shape search, one may scale the largest occupied negative amplitude to one. If it is on the right, reflect the levels and conjugate the ports in the fixed critical gauge to use the left-largest chart. If it is in the middle, reorder the three coordinate axes for the Gram construction and keep the physical levels ordered for the overlap and moment tests. Both resulting charts have $0\le b,k\le1$. The permutation or reflection induces a congruence on the degree-four phase basis. The low-gauge requirement enters the signed scalar pruning only as $g\ge37/200$, since the signed scalar lower bound increases with $g$. The other prunes use strict order, the saved collision and anchor sets, overlap, $V$ and the actual filtered $\mu_2$. A pending subdivision box is always reported as uncovered. Singular $B$ outside the established PSD regions still requires the exact range condition and pseudoinverse criterion.

## An all-spacing spectral coefficient certificate

Write $A,R,C\ge0$, $h=1+A+R+C$, and set the normalized levels to
$$
 \left(-1+2A/h,\ -1+2(A+R)/h,\ 1-2C/h\right).
$$
This chart divides the four spectral gaps by the right adjacent gap. It represents every ordered triple with positive right adjacent gap. The zero-gap limit is covered by continuity and the saved collision theorem. Let $Y_i$ denote the three numerators in this formula. Use the common positive factor
$$
 \mathscr D=h^6\prod_i(9h^4-4Y_i^2h^2+4Y_i^4)^2
                 \prod_{i<j}(h^2+2(Y_i-Y_j)^2)^3.
$$
The exact polynomial generator constructs the raw Gram $P=\mathscr D G_{\rm raw}$ using the actual physical cubic and the actual cap $\widehat D_3$. The construction verifies Hermitian coefficient matching and binds rational specializations to the existing physical checker. Its total spectral degree is 48. For $b=2/3,k=1$, every one of the 20825 coefficient matrices of
$$
 P-\frac{\mathscr D n_0^3n_v^4}{2500}\operatorname{diag}(1,n_v,n_v^2,n_v^3,n_v^4)
$$
is positive definite by the outward Hermitian LDL test. Consequently the orthonormal-frame Gram satisfies $G\succeq I/2500$ for all ordered spacings at that profile.

The uniform mass rectangle follows from $\|\Delta G\|\le4800(|\Delta b|+|\Delta k|)$ in the orthonormal frame, with levels held fixed. The columns are $v=(1,b,k)/\sqrt{n_v}$, $e_0=(k,0,-1)/\sqrt{n_0}$ and $e_1=v\times e_0$. The changes in them are bounded by $L,L,2L$ for $L=|\Delta b|+|\Delta k|$. In the coefficient norm of the phase polynomials the unlifted $X$ has bound six and change at most $16L$. The input has norm at most one and changes by at most $L$. Hence the physical $Xw$ has bound six and changes by at most $22L$. The physical cubic changes by at most $[2\cdot6\cdot22(6+2/3)+36\cdot16]L$. For the cap, use the same one-vertex terms as in the collision proof. The coefficient changes in $U_m,D_d,A_d,B_d$ are at most $20L,18L,38L,880L$ and their coefficient norms are bounded by $4,7,8,188$. The products in the cap consequently change by at most $[4\cdot18+(188\cdot38+880\cdot8)/8+3\cdot36\cdot20/20]L$. Including the factor $2\kappa$ and the outer degree lift gives the bound 4800. On the stated mass rectangle the retained eigenvalue exceeds $1/5000$.

## Obstruction to an unsplit global coefficient test

At $b=1/10,k=1$ the coefficient of $R^{24}$ with zero ingress powers has a strictly negative determinant, even though the actual Gram on that anchored spacing line has the established sign. The matrix obstruction is exact and pertains to testing every unsplit coefficient separately. The natural exact reduction is
$$
 P(A,R,C)=P(0,R,0)+\sum_{i+j>0} A^i C^jP_{ij}(R),
$$
whose first term is the entire already-certified anchored polynomial with its own positive denominator. At $b=1/10,k=1$, all 20776 coefficient matrices of positive ingress degree pass the same outward LDL certificate. This gives all spacings at that profile despite the raw coefficient obstruction. The ingress coefficients keep the original spectral and mass dependence. Their uniform matrix sign over the remaining masses is a separate sufficient condition for closure. The executable `spectral_polynomial(b,k,ring=...)` also accepts symbolic mass variables in an extended rational polynomial context, with its first five variables in the usual spectral and phase order.

## Replay and remaining scope

Six off-anchor floating searches targeted the actual margin and a defect-normalized margin, with minimum search ingress between $0.02$ and $0.30$. All six exact decimal reconstructions satisfy the overlap and retained moment cuts, and the 192-bit replay certifies $\mathcal P,F_9,F<0$ separately on each. The smallest reconstructed raw margin exceeds $0.00021645$. The search found no physical counterexample.

The full zero-spare interior remains open. Keep the original admissible information and the prior exclusions, and remove the proved regions above. The remaining exact test is $B\succ0$ and $N\ge0$ on this complement, or the singular PSD block criterion when appropriate. The full chart subdivision is executable. The 30000-iteration breadth-first runs left 24745 and 23717 pending boxes in the left and middle charts. These are unfinished covers. The coefficient reduction avoids treating the previously certified anchor as an independent sign problem.

Replay from the repository root:

```sh
.venv/bin/python engine/coherent_bridge/verify_critical_schur_domain.py --direct --box -0.925 -0.895 0.195 0.225 0.925 0.955 0.685 0.715 0.935 0.965
.venv/bin/python engine/coherent_bridge/verify_critical_schur_domain.py --receipts
.venv/bin/python engine/coherent_bridge/verify_critical_spectral_bernstein.py
```

The direct checker accepts `--chart left` and `--chart middle` without `--box` to start the full compact chart. An incomplete cover exits with status two. The direct and spectral source SHA-256 fingerprints are `e4a9d9480d3b4ed56fdded870a2f0bd0c3873ace548c0664d6b05890b6fe6def` and `664f349ad4718403cb45a5f7298a734d89e5002d9244a4ceb8487208e1d3b5cf`, respectively. The prior anchor, collision, inward-loss and inward-Schur artifacts were preserved. No commit or tag was made.
