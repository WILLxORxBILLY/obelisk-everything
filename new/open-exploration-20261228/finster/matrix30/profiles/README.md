# 203 · Ten conditional populations, even for the pure action

[Single-site theorem and scalar inequalities 23](../../joint/rank/README.md) · [Ordered block notation 199](../counter/README.md) · [Twenty-site control 200](../operator/README.md) · [Upper supporting line](../../residual/README.md) · [Exact checks](check.py) · [Lean](Rows.lean)

## 1. A larger class than ten atoms

Normalize as in 23. Take an arbitrary mixture of **up to ten probability laws** on trace-four shapes of finite second moment. The two draws resample the entire mixture independently. In each component choose its own ordered positive plane and complementary negative plane in $\mathbb C^4$, allowing zero padding. Different components may have any relative orientation. In that component write the blocks
$$ X_\pm=(1\pm R)I_2+v_\pm\cdot\sigma,\qquad R\ge1,\quad |v_\pm|\le |1\pm R|.$$
Assume within each component
$$
 \operatorname{Var}R\le \min_{\pm} E|v_\pm-Ev_\pm|^2 . \tag{1}
$$
In particular one fixed radius per component works with **arbitrary distributions of the two internal matrices**, including biased directions, simultaneous maximal splits and singularities. The radius need not be common across the ten laws. Even unbounded variation is possible in (1), e.g. $v_\pm=(R-1)e$ for fixed unit e. The components can overlap. They need not coincide with a distinguished source decomposition.

**Theorem.** In physical units after trace reduction,
$$ \boxed{\quad S\ge1/80,\qquad S+\kappa T\ge(1+9\kappa)/80\quad(0\le\kappa\le1/8).\quad} $$
Equality anywhere requires the uniform W law up to one unitary. Thus this includes the lower crossing with price $47/2752$. This is a restriction on a decomposition of the actual measure. We allow many more than ten positive directions of its pure action matrix (§5). We also give an orientation-free moment test and remove the component count in favor of an index on the **averaged** matrix.

Use $s(X,Y)=Q-M^2$ and $d(X,Y)=2M^2-Q$ with M and Q the first and second moments of the four product-root moduli. Their iid averages satisfy $s=64S,\ s+d=16T$ for trace-one representatives. Work on the positive-trace-square reweighted law of [196](../../recovery29/dual/README.md). Nonpositive traces may be discarded since the physical pair costs are nonnegative, and the square of the positive-trace-square mass is at least one with equality only at trace one a.s. For the pure endpoint we assume finite second moment after trace reduction. For the positive crossing that assumption follows from finite price by [196 §2](../../recovery29/dual/README.md). In particular infinite pure action cannot improve the result.

## 2. The conditional diagonal test

For a component P draw two independent X,Y from P. Write
$$ V=E s(X,Y),\quad D=E d(X,Y),\quad G=E\sqrt{\det X},\qquad K=V-(D-G^2)/2.$$
Compare to any one admissible reference Z, writing $V_0=s(Z,Z),D_0=d(Z,Z),g_0=\sqrt{\det Z}$. The sufficient conditions are
$$
 V\ge V_0,\qquad G\le g_0,\qquad
 K\ge V_0-(D_0-g_0^2)/2-(g_0^2-G^2)/2. \tag{2}
$$
The last means $2(V-V_0)\ge D-D_0$. Only these within-component inequalities will be used. In particular we never replace a cross interaction by the price between two references.

**Proof of (2) from (1).** Use $Z=EX$, which is admissible by the common ordered sign spaces. The moduli of the product eigenvalues are the eigenvalues of $|Y|^{1/2}|X||Y|^{1/2}$ by the block order and the product characteristic identity, valid with zeros. Their variance is the normalized squared Hilbert–Schmidt norm of the traceless part. With Y fixed this is convex in X, since the block absolute value is linear in this sector. Successive Jensen in the two independent slots proves $V\ge V_0$.

Put $a_\pm=E\det X_\pm$, $a^0_\pm=\det Z_\pm$. By (1)
$$
 0\le a_\pm=a^0_\pm+\operatorname{Var}R-E|v_\pm-Ev_\pm|^2\le a^0_\pm.
$$
Consequently $G\le\sqrt{a_+a_-}\le g_0$. If $h_\pm=\operatorname{tr}(X_\pm Y_\pm)/2$, then exactly
$$
 D=\tfrac12(a_+^2+a_-^2)-\tfrac12 E(h_+-h_-)^2 .
$$
Indeed each block has sum of roots $2h_\pm$ and product $\det X_\pm\det Y_\pm$. By independence the mean half-traces are those for $(Z,Z)$. Jensen gives $D\le D_0$, as required. More generally (1) may be replaced by the two scalar comparisons $a_+a_-\le a^0_+a^0_-$ and $a_+^2+a_-^2\le(a^0_+)^2+(a^0_-)^2$.

**Arbitrary orientations.** For any P, even with no common sign spaces, let
$$ J=E\tau(XYXY),\qquad H=E\tau(|X||Y|)^2,\qquad \tau=\operatorname{tr}/4.$$
Here H averages the square. We have $V\ge J-H$ and $D\le 2H-J$ by $Q\ge\tau(XYXY)$ and $M\le\tau(|X||Y|)$ from [177 §3](../../coherence27/sectors/README.md). Thus a fully spectral sufficient test substitutes $J-H,2H-J$ for $V,D$ in (2). These contractions cost one pass over the two second tensor moments in fixed dimension. The expectation G is another scalar. This version allows moving sign planes. A reference may be chosen separately for each component.

## 3. Why a reduction in G pays for its own loss

For $0\le p\le1$ with $pV\le.8$, 23 gives $V\ge V_0\ge4(1+g_0)$, hence $p g_0\le.2$. For either triple
$$ (\alpha,\gamma,A)=(1.1,.4,.08),\quad (1.6,.8,.16) $$
23 (4) bounds $p(\alpha+\gamma g_0)\le p^2[V_0-(D_0-g_0^2)/2]+A$. Applying (2) therefore gives
$$
 p^2 K+A-p(\alpha+\gamma G)\ge p(g_0-G)\left[\gamma-p(g_0+G)/2\right]\ge .2p(g_0-G).\tag{3}
$$
This argument tolerates a smaller determinant mean despite its adverse sign in K. Discarding the simultaneous change of the linear term would lose the estimate.

Even (2) is optional. The exact test for this particular transfer with the last reserve omitted is $V\ge4(1+G)$ and, for each triple,
$$ \max_{0\le p\le.8/V} [p(\alpha+\gamma G)-p^2K]\le A.$$
Take the right endpoint or the concave vertex if present. The same lower and upper moment substitutions are sufficient here too. This does not characterize the actual optimum.

## 4. Averaging and index

First minimize **pure s** over mixture weights on the fixed components, retaining the active ones. Suppose $s\le.8$ at this minimum. Every used row equals s, and nonnegativity implies $p_iV_i\le.8$. With N active components and $G_*=\sum p_i G_i$, we have
$$4(1+G_*)\le\sum p_i V_i\le Ns\le8.$$
Off the component diagonal use $d(X,Y)\le\sqrt{\det X\det Y}+2s(X,Y)$ by [23 §1](../../joint/rank/README.md). The iid factorization gives
$$ s-d/2+G_*^2/2\ge\sum p_i^2 K_i . $$
The two versions of (3), combined with weights $1-G_*,G_*$, give
$$ s-d/2\ge.3+.08(1+G_*)(10-N)+.1G_*(1-G_*)+.2\sum p_i(g_{0,i}-G_i) .\tag{4}$$
Omit the last term for components using the optional test. The independently proved unrestricted $1/8$ comparison gives $1.5s+.5d\ge1.7$. Thus $s\ge.8$, and equality forces equality in that comparison, hence W. Any original weights attaining the pure bound also minimize and obey this argument. Interpolation gives the whole stated interval.

**Index extension.** On any finite list of components passing the test, it suffices that the matrix $[E_{P_i\otimes P_j}s]$ have positive index at most ten. A weight minimizer of smallest support has positive definite restriction, as in 23 §4. Indeed its row is constant, its mean is positive by the component diagonals, and a null vector on the zero-sum tangent would allow deletion without changing price. Thus a minimum uses at most ten. Any other minimizing weights are convex combinations of such minimal restrictions by successively moving both ways along a null vector until some weight vanishes (on a support larger than ten such a vector exists). For pure equality this argument alone could mix different copies of W. To rule that out, observe that every active component in an equality mixture is supported on the word spectrum, because it occurs in a reduced equality. On that spectrum $d\le1$ by the pairing theorem. Hence $s=.8$ forces equality in the global $1/8$ comparison on the entire law. The same index argument works directly at a chosen multiplier using the positive index of its conditional price matrix and the ten-component theorem. For this last assertion, any minimizing combination again has word spectra, and $s+\beta d=.8+\beta$ with $d\le1$ implies equality at $\beta'=1/3$ for $0\le\beta=4\kappa/(1+4\kappa)\le1/3$.

The index here depends on the chosen actual grouping. Ten real coordinates, ten comparison outcomes and ten spectral labels have no automatic equivalence.

## 5. Strict extensions and a sharp obstruction

1. **Index twenty.** Use the 20 sites of [200 §2](../operator/README.md) at $\epsilon=1/100$. They fit ten ordered components with fixed radius. Their pure action matrix has positive index **twenty**. Indeed for $l=\epsilon^2$ the four same-axis entries of s are $8+12l,8,4l,8l$ from the displayed traces. The odd split-sign block on each axis has diagonal $12l$ and off-diagonal $-4l$. On the even split-sign space the diagonal is at least 16, and the off-diagonal mass is at most $12l+16(.69)$ since $Q\le1.3^2,M\ge1$ across axes by 200. Both are strictly positive definite. The conditional theorem survives ten independent unitary conjugations of the respective groups, so by continuity small generic changes give ten different **unordered** sign planes too. Hence neither the old positive-index cutoff nor grouping into five common planes is required.
2. **Open sets with moving planes.** Use equal weights at two spectra in a component. In the order of the displayed blocks use the two diagonal matrices with entries $5/2\pm z/4,-1/2\pm z/4$ for $z=1,-1$. Rotate the second in coordinates one and three with sine $200/10001$, cosine $9999/10001$. For reference take unsplit $R=3/2$ in the original coordinates. The exact rational calculation gives $J-H>9,\ 2H-J<25/16,\ G^2=297/256<25/16$. All inequalities are strict. Thus small open neighborhoods in every traceless matrix direction work, including independent clouds at each of ten unrelated unitary images. Increasing the sine to $4/5$ fails this moment test with that reference. This is a failure of the test only.
3. **Why control the radial mix?** Balanced radii 1 and 2 (each with probability one half) on a common ordered plane give $V=19/2<4(1+G)=10$. A single ordered plane with varying radius cannot automatically be assigned one copy of the row inequality by this proof.
4. **Eleven labels evade even true two-site realization.** Give all eleven labels the balanced radius squared $a=103/50$ and equal weight. Use their correct self prices. Give every distinct pair
$$
 s_{ij}=23/1000,\qquad d_{ij}=(a-1)^2=2809/2500,
$$
the same d as on the diagonal. Each individual pair is realized in a Clifford star at cosine $c=(\sqrt{d_{ij}+s_{ij}}-1)/a\in(.034,.035)$. All the inherited pair inequalities hold, the s and crossing matrices are positive definite with constant rows, and $1.5s+.5d>1.7$. Yet the proposed averages are $s=.77$ and $L=115913/125000<.94$.

**There is no such joint population.** For two balanced shapes the two quadratic blocks have half-traces $h_j=1+a c_j$, determinant $(a-1)^2$, and mean root modulus $m_j=\max(|h_j|,a-1)$ by [16](../../support/codes/README.md). Thus $d_{ij}=(a-1)^2-2\operatorname{Var}_{j}(m_j)$ by averaging the two root squares. Equality in d and positive s force both $m_j>a-1$ and the two $h_j$ equal and positive since $h_j\ge1-a$. Both principal cosines are c. Consequently the traceless involutions obey $\{U_i,U_j\}=2c I$ for every distinct pair. The constant Gram with diagonal one and off diagonal c is positive definite of rank eleven. Orthonormalizing generates eleven mutually anticommuting involutions, impossible on $\mathbb C^4$ by [Clifford rigidity](../../geometry/README.md).

This makes ten sharp for the argument using conditional diagonals, unrestricted realizability of **individual** pairs, row optimization and the scalar supporting comparison at $1/8$. It does not show that eleven actual components can improve the price. D already gives $s=5/8$ on sixteen labels. A pure-action argument alone cannot reach all measures at the crossing.

## 6. Cost and interpretation

An assignment to components is part of this certificate. Given it and ordered block data, (1) takes linear work and constant storage per component. The moving-plane test uses fixed-size tensors, linear arithmetic for supplied $X,|X|,\sqrt{\det X}$. No search over centers is needed when references are supplied. Computing the optional index of an m-component matrix costs cubic dense arithmetic after forming its entries, potentially quadratic in the raw population size for the pair computations. These are arithmetic costs, without a precision or physical acquisition guarantee. The reference does not supply samples or change the law. Randomizing a component choice separately on each draw is legitimate. Sharing that choice would discard cross interactions and invalidate the proof.

[Exact checks](check.py) use fractions and rational matrices for the four controls. [Lean](Rows.lean) verifies the block identity, scalar transfer, combined payment and endpoint algebra. The Jensen, disintegration, positive-index and rigidity arguments are written proofs using the cited earlier theorems.
