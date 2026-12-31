# 90 · A first failing denominator forces a deficit across every cut

[Trace reduction, 15](../../support/mixed/README.md) · [Stationary supports and four roots, 19](../../support/rank/README.md) · [Ten-point threshold, 23](../../joint/rank/README.md) · [Symmetric square, 35](../../boundary/coupling/README.md) · [Compact hierarchy, 72](../../consistency/charge/README.md) · [Adaptive bound, 83](../../survivors/adaptive/README.md) · [Mixed interface, 87](../../survivors/interface/README.md) · [Joint payment, 88](../../survivors/fourier/README.md)

**Theorem.** Suppose a Borel law on admissible Hermitian four-by-four matrices of mean trace one saves at least $\eta>0$ below $c_*=47/50$ in the normalized price $64(S+\kappa T)/(1+4\kappa)$, $\kappa=7/172$. Then there is a strictly cheaper **equiprobable** multiset of n physical trace-one matrices $X_i/4$ satisfying
$$
 11\le n\le 1+\lceil168/\eta\rceil,\qquad
 \ell_i=\operatorname{tr}(X_i^2)/4 < \sqrt{(2n-1)47/7}.
$$
It may save less than $\eta$. Sampling is iid **with replacement**, including the genuine diagonal. In this one multiset **every nonempty proper cut** has mean cross price strictly below $c_*$. Every proper submultiset has internal price at least $c_*$. Thus a certificate finding just one sufficiently expensive cut per candidate suffices. For example, a saving of $.001$ requires such a multiset with $n\le168001$ and every spectral radius parameter $R<39$ in $1+R\pm p,1-R\pm q$. The statement permits arbitrary radii, splitting, orientations and dependence inside one draw.

This supplies a compact finite falsification threshold at any positive saving, explicitly in the physical shape variables. Report 83 has the stronger asymptotic exponent for continuously weighted lists. Here numerator control, cuts and the physical cutoff hold together. No uniform stopping order as $\eta\to0$ is claimed.

## 1. A diagonal budget from simultaneous reweighting

Normalize the squared-positive-trace law as in 15. This can only increase the saving since the total squared-positive-trace weight is at least one. On trace-four shapes write $M,Q$ for the mean modulus and mean square modulus of the four roots of XY, $C=.86Q-.72M^2$, $g_X=\sqrt{\det X}$, $G=E g_X$. Minimize the shape price on the original closed support. By 19 there is a compactly supported minimizing law $\mu$ there, with row price $E_Y C(X,Y)=c\le c_*-\eta$ at every support point. This compactness need not come with a uniform radius. Everything in this section also holds for a finite list minimized over its weights. Take X,Y independently under that law and write $F=C-.14g_Xg_Y\ge0$ and $T_X=Gg_X$. Thus $.14T_X\le c$ and $G\le\sqrt{47/7}<2.6$.

We will prove **$E C(X,X)<168$**, even on a non-atomic law. This quantity charges the true price when the same sampled representative is used twice. Put $\ell=\tau X^2$, $\tau=\operatorname{tr}/4$. For every bounded nonnegative f,
$$
 (E f(\ell+4))^2\le 62.5 E[(c-.14T) f^2]+25(Efg)^2
 \le 62.5 E[(c+.26T) f^2]. \tag{1}
$$
Indeed $\operatorname{tr}\operatorname{Sym}^2(XY)\le 2Q+8M^2\le25F+10g_Xg_Y$ by triangularization and the four-root inequality of 19. Multiplying by $f_X f_Y$ gives the squared Hilbert–Schmidt norm of $E f_X\operatorname{Sym}^2 X$ on the left after integration. This is at least $4(E f(\ell+4))^2/10$ by its trace and dimension ten. On the right $E F f_X f_Y\le E (c-.14T)f^2$ by nonnegativity and symmetry. Cauchy gives $(Efg)^2\le E Tf^2$. All occurrences of f test the **same** population. Use $f=(\ell+4)/(.94+.26T)$ to get
$$
 E A_X\le1,\qquad A_X=\frac{(\ell+4)^2}{62.5(.94+.26T_X)}.
$$
An additional exact dual is $\min_{b\ge0}\{b^2+E(\ell+4-5bg)_+^2/[62.5(c-.14T)]\}\le1$, where the denominator is inside the expectation. In fact $c-.14T$ is positive on the compact support by strict self excess and continuity. At the minimizer set $f=(\ell+4-5bg)_+/[62.5(c-.14T)]$. The derivative gives $b=5Efg$, including a possible zero boundary. The minimized expression is $E f(\ell+4)$ and its square is bounded by itself by (1). This dual retains the Cauchy defect.

The [exact box certificate](cells.csv) establishes
$$
 C(X,X)+92<260 A_X. \tag{2}
$$
It follows immediately that $E C(X,X)<168$. In addition $E(\ell+4)^2\le1175/7$ by $T\le47/7$. The actual high-norm mass obeys $\Pr(\ell\ge B)\le1175/[7(B+4)^2]$. Removing a part of mass t from a stationary law increases price by at most $ct/(1-t)$, since the new numerator is $c-2ct+t^2L_{\rm removed}\le c-ct$ by row nonnegativity. This gives a separate truncation option.

## 2. Complete spectral certificate

By the diagonal identities of 23,
$$
 C(X,X)=\ell^2-.86g_X^2+6.88R(p^2-q^2),\qquad
 \ell=1+R^2+(p^2+q^2)/2.
$$
Replace $g_X$ by the lower bound $T/2.6$ in this formula. For fixed $T,R,p$, the slack $260A_X-C(X,X)-92$ after this replacement increases in $q^2$, as $260/[62.5(.94+.26T)]>1$. Thus set $q=0$. Necessarily $(T/2.6)^2\le ((R+1)^2-p^2)(R-1)^2$. These relaxations only enlarge the domain.

Use $x=1/R$, $y=p^2/(1+R)^2$, $z=7T/47$, each in $[0,1]$. Write $l=1+x^2+(1+x)^2 y/2$, $b=5T/13$, $d=62.5(.94+.26T)$. The requested polynomial is the slack times $dx^4$,
$$
 P=260(l+4x^2)^2-d(l^2+6.88x(1+x)^2y-.86b^2x^4+92x^4).
$$
On every leaf of the closed cube either $P>0$ or $b^2x^4-(1-x^2)^2(1-y)>0$. The latter excludes the leaf by the necessary inequality. The x-zero boundary is checked too.

The [generator](check.py) computes tensor Bernstein coefficients of multidegree $(4,2,3)$ by exact power conversion and integer midpoint subdivision. Branch digits choose lower or upper halves with cyclic coordinate order x,y,x,z,y,z. All 350 leaves have strictly positive minima for their stated tests. The [second reader](replay.py) reconstructs the entire binary partition, reevaluates each reduced price or exclusion in the original variables at the 60 interior tensor nodes $(i+1)/(d_j+2)$ in the respective intervals, and inverts the Bernstein collocation matrices over the rationals. It checks every stored minimum. No interpolant approximates the physical pair root function here. The certified functions are the displayed polynomials.

## 3. From the budget to one simultaneous multiset

Take $N=1+\lceil168/\eta\rceil$ iid samples from $\mu$. The expected price of the equiprobable empirical law, with all ordered pairs, is
$$
 \frac{N-1}{N}c+\frac1N E C(X,X)<c_* .
$$
Hence some actual realization is strictly cheaper. One can instead stop at any N satisfying $(N-1)\eta\ge E C(X,X)-c_*$ with strict slack. At the other end at least eleven distinct points are needed by 23.

Take the **first** n with a strictly cheaper equiprobable multiset and minimize its cost over all choices of n shapes. A minimum exists because diagonal cost is at least $.14\ell^2$ and all pair prices are nonnegative, so bounded-price sublevels are compact at fixed n. Put $H_{ij}=C(X_i,X_j)-c_*$, $\Delta=-\sum H_{ij}>0$. For each proper nonempty set A of slots with complement B, denote ordered sums by H with subscripts. Then
$$
 H_{AA},H_{BB}\ge0,\qquad 2H_{AB}=-\Delta-H_{AA}-H_{BB}\le-\Delta . \tag{3}
$$
These tests include splits of multiplicities. For a singleton i, deleting it gives
$$
 .14\ell_i^2\le C_{ii}\le C_{ii}+2\sum_{j\ne i} C_{ij}\le (2n-1)c_*-\Delta.
$$
Since $R_i^2\le\ell_i-1$ this proves the stated simultaneous radius cutoff. For a class of k repeated copies the same deletion gives $k^2 C_{ii}\le k(2n-k)c_*-\Delta$. The multiset cannot be a common repetition of a smaller multiset.

The actual replacement test is stronger. For **any** admissible trace-four Y,
$$
 C_{ii}+2\sum_{j\ne i}C(X_i,X_j)
 \le C(Y,Y)+2\sum_{j\ne i}C(Y,X_j).
$$
It follows by minimizing at this n. In particular replacing i by j and conversely bounds the absolute difference of the two unnormalized row sums by $(C_{ii}+C_{jj}-2C_{ij})/2$. This is an integer-occupation condition. The selected multiset need not have constant rows. Conversely the stationary law used in §1 need not be equiprobable or satisfy (3). It would be invalid to impose all those properties on a single witness by this proof.

## 4. A cut dual including the joint payment

For every real mark h on the slots,
$$
 \sum_{ij}H_{ij}|h_i-h_j|\le -\Delta(\max h-\min h). \tag{4}
$$
Integrate (3) over all threshold cuts. Taking indicators recovers the cut inequalities $2H_{AB}\le-\Delta$. Thus *any* nonzero nonnegative combination of cut distances whose cost-weighted sum is nonnegative rules out a first witness. This includes Euclidean distances by averaging absolute one-dimensional projections and permits actual spectral, angular and conditional markers on the same slots. In particular the graph of edges with $C<c_*$ must be connected.

One may insert lower bounds on the two within-group prices directly in (3). For example, if an A of k slots fits the hypothesis of 88 with imbalance v and split moment $Q_*$ under its actual conditional weights, every first witness must have
$$
 \frac1{k(n-k)}\sum_{i\in A,j\in B} C_{ij}
 \le c_*-\frac{\Delta+k^2(3v+2Q_*)/16}{2k(n-k)}.
$$
The remainder on B uses minimal denominator, so no neighborhood assumption on B is involved. The transported form of 88 works by replacing the quadratic gain with the larger of zero and its transported lower bound. Independently, an A and its complement satisfying the two interface tests of 87 are impossible by the cross bound alone. Neither implication justifies assuming such a cut exists in general.

**Finite decision scope.** Given a positive proposed saving, one may now check exact bounded equiprobable systems from 11 through N, adding (3), (4) and any finite list of replacement tests. Matrix spectra and product roots are encoded by polynomial coefficient matching with multiplicities as in 72. A single passing assignment with strict negative total is an actual iid violation. Excluding all these systems rules out that saving. No denominator-independent cutoff and no unrestricted sign conclusion have been obtained. Disjoint pair estimates without the self term in §3 remain insufficient at any fixed order.

[Budget data](budget.csv) · [Primary log](check.log) · [Independent log](replay.log) · [Six Lean scalar checks](Threshold.lean) · [Axiom log](lean.log). Run both Python readers with assertions enabled and Lean 4.36 on the named file with Mathlib on LEAN_PATH.
