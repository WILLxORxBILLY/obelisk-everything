---
title: Four-level anchored core closure and independent spacing certificates
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-four-saturated-gram.md
  - theory/acquisition/critical-three-budget-closure.md
  - theory/acquisition/critical-budget-completion-schur.md
  - theory/acquisition/critical-signed-scalar.md
  - engine/coherent_bridge/verify_critical_four_anchored_bernstein.py
---

# Four-level anchored core closure and independent spacing certificates

Use $\eta=2\sqrt2$, normalized spectrum in $[-1,1]$, the critical gauge, and $1/2\le s\le2/3$. On every endpoint-anchored negative spectrum $(-1,a,b,1)$ the half-budget core test satisfies $T_f\ge1/750$. Consequently at $\chi\ge1/2$ every compatible positive completion satisfies
$$
 \mathcal P(\chi)\ \le\ (2\chi-1)\mathcal P(1)-\frac{1-\chi}{750}.
$$
Here $\mathcal P(1)$ uses the same normalized core direction and negative port. This direction is well defined for $\chi\ge1/2$. The established low-budget cut covers $\chi\le1/2$. Thus any quartic violation on an anchored positive-spare ray would give a saturated violation on the same ray.

The saturated sign is certified throughout the independent-spacing rectangle
$$
 a\in[-5/6,-1/6],\qquad b\in[1/6,5/6].
$$
The same sign holds on the same-side rectangle $a\in[-2/3,-1/2]$, $b\in[-1/3,-1/6]$ and on the asymmetric straddling rectangle $a\in[-7/8,-5/6]$, $b\in[1/12,1/6]$, including both reflections. This closes these rectangles for arbitrary masses, complex coherences, budgets and finite-dimensional compatible completions, with $F\le\mathcal P\le-(1-\chi)/750$ for $\chi\ge1/2$. Previous symmetric, collision and vanishing-mass results retain their stated scopes.

## A separated physical numerator

A largest negative amplitude serves as pivot. The raw negative amplitudes are $(1,B,C,K)$ and the raw positive direction is $(-BZ-CT-K,Z,T,1)$ on the same signed order of axes. The three raw ratios are in $[0,1]$, with ties retained. For an endpoint pivot place the opposite endpoint last. Normalize by $\sqrt{n_v},\sqrt{n_u}$ respectively and write $M=n_v n_u$. The phase coordinates are dense in the projective positive port, so continuity retains a vanishing last coordinate and all compatible complex directions.

Let $L_K=\prod_{i<j}(1+2(y_i-y_j)^2)$ and $C_s=\prod_i(9-4y_i^2+4y_i^4)$. Both are strictly positive for all spacings. Write $c_i=c(y_i)$ and $J=i\sqrt2$. For a path $(i_0,\ldots,i_d)$ of $d$ edges use the spectral polynomial
$$
 C_s\bar c_{i_0}c_{i_d}L_K^3
       \prod_{j=0}^{d-1}K(y_{i_j},y_{i_{j+1}}).
$$
On the diagonal end pair the overlap factor uses $|c_i|^2=(4+2y_i^2)/(9-4y_i^2+4y_i^4)$. Off the diagonal it uses the two distinct factors of $C_s$. Kernel numerator factors use $1-J(y_i-y_j)$ times the quotient of $L_K$ by the corresponding gap denominator, or $L_K$ on the diagonal. The remaining powers of $L_K$ account for paths with fewer than three edges.

For saturation multiply each path by its raw port factor built from the entries $n_v(u_0)_i\overline{(u_0)_j}-n_u(v_0)_i(v_0)_j$, the two end amplitudes of $v_0$, and $M^{3-d}$. The quadratic paths carry $1/3$. The minus sign accounts for certifying $-F$. With scale $C_s L_K^3 n_v M^3$, the remaining numerator terms encode $-2\kappa\widehat D_3-\varepsilon m$, where $\kappa=11/2700$, $m$ is the total interior mass of the two ports, and $\varepsilon=1/100000$. The gauge majorant is the same one as in the [symmetric certificate](critical-four-saturated-gram.md#saturated-phase-matrix). At $g\ge37/200$ it bounds the actual $D$, and the established two-sided transfer turns the inequality into $-\mathcal P(1)\ge\varepsilon m$. Below that gauge the dimension-independent low-gauge theorem supplies the endpoint sign.

The half-budget polynomial expands
$$
 w^*\left[2B_{\rm p}^3-\tfrac23 B_{\rm p}^2
 -(U_{\rm p}B_{\rm p}^2+B_{\rm p}^2U_{\rm p})
 +\tfrac13(U_{\rm p}B_{\rm p}+B_{\rm p}U_{\rm p})-B_{\rm p}U_{\rm p}B_{\rm p}
 +\tfrac34 U_{\rm p}^3\right]w-4w^*H U_{\rm p}H w
$$
with $H=3U_{\rm p}/4-B_{\rm p}+5I/12$ and unfiltered port matrices. With scale $C_s L_K^3n_v^4n_u^3$, a word with $j_B$ negative factors and $j_U$ positive factors contributes $n_v^{3-j_B}n_u^{3-j_U}$ times its raw port products and the same path weight. Subtracting the diagonal and upper defect charges and the target margin $1/500$ gives the numerator for $T_{\rm p}^{+}-1/500$. This uses $a_d^+$ as in the [three-level closure](critical-three-budget-closure.md#exact-bound-for-the-filter-cost).

The code separates the spectral-only factors from the mass and phase factors before expanding the product. The defect numerator uses the same separation by collecting its spectral powers before multiplying by $L_K^3$. Apply exact bivariate Bernstein transforms to the spectral factors, then contract each pair of controls over $\mathbb Q(J)$. Each control is a mass polynomial valued in Hermitian matrices of order ten. At the balanced endpoint corner of the saturated endpoint charts use the established three radial sectors and divide the constant monomial row and column by the radius with exact remainder checks. The core test has a strict margin and uses no radial factor. The checker bounds the tensor mass controls by the integer roundoff and Schur method of the symmetric proof. The proof checks coefficients over the closed cubes and does not interpolate the sign from sampled spectra.

## Uniform anchored half-budget proof

For an endpoint pivot reflect and conjugate to place the pivot at $-1$. The signs of the two remaining interior positions are covered by the two nonpositive, mixed and two nonnegative boxes, swapping the names of the interior axes and masses if needed. For an interior pivot place it at the first variable position and reflect it to nonpositive. The other interior position can have either sign. This gives five boxes in all, including ties, arbitrary mass ratios and collisions as parameter limits. Each passed 529 spectral controls without mass subdivision. Hence $T_{\rm p}^{+}\ge1/500$ on the entire anchored geometry. The dimension-independent filter error is below $1/1500$ for $s\le2/3$. The half-budget chord retains the term $(2\chi-1)[-\mathcal P(1)]$ and gives the inequality stated above. Its one-axis proof extends by convexity in the positive marginal to arbitrary compatible completions, including coincident completion energies.

On the central rectangle $a\in[-2/3,-1/3]$ and $b\in[1/3,2/3]$, the $2\kappa\widehat D_3$ transfer passed 841 spectral controls for each pivot. It used 4,050 accepted mass boxes for the endpoint pivot and 841 for the interior pivot. Reflection and conjugation swap the interior positions on this rectangle, so one endpoint pivot and one interior pivot suffice. The larger rectangle uses the separate tail charge below.

## Exact obstruction to one transfer Gram

At $(a,b)=(-7/8,1/12)$ take the endpoint pivot and the radial chart with $C$ the largest radial coordinate. With radius $\rho$ and multipliers $p,q$, set $B=\rho p$, $C=\rho$, $K=1-\rho q$. At the exact values
$$
 (\rho,p,q)=(691/1000,\ 1/100000,\ 79/5000)
$$
the unfiltered certificate for $-F-2\kappa\widehat D_3-m/100000$ has a negative quadratic form in the lifted phase basis. In the checker's ascending monomial order an exact vector is
$$
 (-167,\ 162-125J,\ 0,\ 82+15J,\ 0,\ 0,\ -51+41J,\ 0,\ 0,\ 0).
$$
It is a vector in the ten-dimensional lift. The direct filtered certificate gives a positive contraction in this direction. With the same physical levels and mass ratios, the actual complex port given by $Z=1/7+J/11$ and $T=-1/8+J/13$ has certified values
$$
 \mathcal P\simeq-0.0104649394881,\quad
 F_9\simeq-0.0107317563301,\quad F\simeq-0.0107317598120 .
$$
Thus the Gram obstruction concerns a sufficient transfer certificate. It does not give a positive quartic.

A narrower transfer charge addresses the obstruction. For certified bounds $\beta_a,\beta_b$ on the squared filter-tail moduli at the two interiors and zero costs at the endpoints, the elementary operator estimate gives
$$
 F_9-F\le\frac{22}{9}
  \left[\beta_a(|u_a|^2+|v_a|^2)+\beta_b(|u_b|^2+|v_b|^2)\right].
$$
This follows from the bound of the norm of the discarded operator by the displayed occupation sum before its factor $22/9$, and cubic telescoping with $s\le2/3$. Thus charge only $\kappa\widehat D_3$ and these two exact diagonal port costs. The checker proves the two caps by a rational Sturm count of $\beta_i\prod_j(1+2(y-y_j)^2)-\prod_j2(y-y_j)^2$ on the corresponding spectral intervals, with $y_j$ denoting the nine filter nodes. This keeps the physical spectral degree. The repaired Gram gives a positive contraction on the exact obstruction vector above. In direct filtered mode the common kernel denominator uses one tail denominator for each interior. On a diagonal entry $|\tau_i|^2$ already has just one denominator after taking norms. On the inner cross block the two denominators multiply. This avoids squaring the product of the two denominators in the kernel formula.

## Independent spacing coverage with the diagonal tail charge

With both caps $\beta_i=1/42000$, the separated physical Gram with the diagonal tail charge certifies $a\in[-5/6,-1/6]$, $b\in[1/6,5/6]$. It passes all 841 spectral controls for each of the endpoint and interior pivots, using 4,643 and 841 accepted mass boxes respectively. This proves the full anchored-ray bound on that rectangle, since its half-budget test was certified on all spacings independently. The two pivot checks suffice by the same reflection of the rectangle. No sampling or symmetry assumption on the mass profile enters the certificate.

On the same-side rectangle use the ordinary $2\kappa\widehat D_3$ check for each interior pivot and the diagonal tail charge with both caps $1/42000$ for each endpoint pivot. The four pivots pass 841 spectral controls each. Their accepted mass-box counts in increasing pivot order are $3561,841,841,6790$. Reflection and conjugation transfer the certificate to the positive same-side rectangle. The actual direction and masses may be arbitrary in both rectangles.

On $a\in[-7/8,-5/6]$, $b\in[1/12,1/6]$, the exact Sturm checks give caps $\beta_a=3/1000000$ and $\beta_b=1/3000000$. The repaired Gram passes all 841 spectral controls for each pivot, with accepted mass-box counts $9203,841,841,9377$. This closes a full two-dimensional spacing rectangle containing the exact obstruction to the uniform defect-scaled transfer Gram. Both the original asymmetric rectangle and its reflection have the all-budget sign.

## Replay

Run the following from the repository root.

~~~sh
p=engine/coherent_bridge/verify_critical_four_anchored_bernstein.py
.venv/bin/python "$p" --identities-only
for pivot in 0 1; do
  .venv/bin/python "$p" --pivot "$pivot" --depth 9
  .venv/bin/python "$p" --mode saturated-tail --pivot "$pivot" --box=-5/6,-1/6,1/6,5/6 --depth 10
done

# Same-side independent spacings and their reflection.
for pivot in 1 2; do
  .venv/bin/python "$p" --pivot "$pivot" --box=-2/3,-1/2,-1/3,-1/6 --depth 9
done
for pivot in 0 3; do
  .venv/bin/python "$p" --mode saturated-tail --pivot "$pivot" --box=-2/3,-1/2,-1/3,-1/6 --depth 10
done

# Asymmetric straddling rectangle containing the transfer obstruction.
for pivot in 0 1 2 3; do
  .venv/bin/python "$p" --mode saturated-tail --pivot "$pivot" --box=-7/8,-5/6,1/12,1/6 --tail-caps=3/1000000,1/3000000 --depth 10
done

# Complete anchored half-budget test.
.venv/bin/python "$p" --mode core --pivot 0 --box=-1,0,-1,0 --margin 1/500 --depth 8
.venv/bin/python "$p" --mode core --pivot 0 --box=-1,0,0,1 --margin 1/500 --depth 8
.venv/bin/python "$p" --mode core --pivot 0 --box=0,1,0,1 --margin 1/500 --depth 8
.venv/bin/python "$p" --mode core --pivot 1 --box=-1,0,-1,0 --margin 1/500 --depth 8
.venv/bin/python "$p" --mode core --pivot 1 --box=-1,0,0,1 --margin 1/500 --depth 8
~~~

The identities check binds the separated path numerator to the earlier symmetric polynomial over the exact pair field. It also checks direct saturation numerators and their integer rescalings at an off-symmetric complex port, and separately reports its $\mathcal P,F_9,F$. At the obstruction point it checks the signs of the unfiltered, filtered and tail-capped lifts and independently verifies the tail-capped polynomial value. A floating search returned a positive value at roundoff scale near endpoint equality. The exact rational reconstruction in the checker gives $\mathcal P\simeq-8.34757\cdot10^{-18}$, with $F_9$ and physical $F$ separately negative. Positive integer contraction scales do not affect the Gram checks. The interval slicing options permit independently verifying disjoint ranges of the same fixed tensor. They do not establish full-box coverage without all indices. The checker SHA-256 is 20d5671628957680ecb3be5f60f50a9f5cff55c6cb09e6c5e93a699d373470d0.

General endpoint-anchored saturation outside the certified regions is the remaining implication $\mathcal P(1)\le0$ on actual admissible ports. There is no remaining positive-completion or budget extremum to control on an anchored ray once its saturated sign is known. Arbitrary outer ingress and unrestricted support are separate open domains. No counterexample to the sufficient quartic or the physical witness was certified. No commits or tags were created.
