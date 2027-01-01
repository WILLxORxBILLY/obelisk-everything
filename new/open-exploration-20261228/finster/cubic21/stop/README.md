# 132 · Eliminating sixteen weights, and a false positive through 270

[Compact normalization, 72](../../consistency/charge/README.md) · [Stopping rule, 113](../../partners/relative/README.md) · [Partner constraints, 114](../../partners/cavity/README.md) · [Previous factor, 117](../../partners/reduce/README.md) · [Simultaneous compression, 127](../round/README.md) · [Cubic cone, 131](../cone/README.md)

**Results at the original crossing.** The old 41-shape stopping test has false positives even on the true D sites, up to **270 priced sites allowed**. A single linear tilt removes the entire family. Separately, in the strict-defeat test we can fit all sixteen marked weights, reducing the principal table from 44 to **26 shapes** at the same variance factor $1/10$. The new fitted vector can be signed. The determinant and sharp cubic readings hold jointly in expectation on the original column. This changes the quantifiers, so we give both versions. Neither the short tests nor exclusion of every long survivor has been achieved.

## 1. A sharp obstruction for the old rule

Use compact excess K. The actual demicube of [16](../../support/codes/README.md) has
$$
 K=k(I-J/16),\quad k=40/49,
$$
where J is all ones. Indeed for two even five-sign vectors of dot product d the entry is
$(4/49)(63/200+[(1+d/2)^2-9/4]_+-47/50)$. Fix $0<e<1/16$, let $c=-ke$, $g=1/16-e$, $u=1-15g$. In every greedy order $G=K-cJ=k(I-gJ)$ is positive definite. Take weights q equal to g on A, the first fifteen, and u on the last site i. Direct multiplication gives
$$
 (Gq)_A=0,\quad r^2=k\,16e/u,\quad
 (Gq)_i=r^2u,\quad I(q)-c=r^2u^2,\quad I(q)=240ke^2>0 .
$$
Here r is the last pivot length. The long system in 117 §5, with allowance N, accepts when $(N-15)u^2\le1$. For $e=2^{-18}$ it accepts every $16\le N\le270$. For any positive e it fails at $N\ge271$. This threshold is exact **for this construction**. The negative c is fictitious. Changing weights never makes this table win.

## 2. A stronger equivalent finite rule for sign and equality

Retain the short part and all the long conditions of 113 with N priced sites and sixteen marks, replacing only its upper bound by
$$
 0\le I(q)-c\le\eta\left[\sum q_j h_j^2-(K(i,q)-c)\right],\qquad
 \eta=1/(N-15). \tag{1}
$$
Here $h_j^2=G_{jj}-G_{jA}G_{AA}^{-1}G_{Aj}$ and $r=h_i>0$. On the false family the right side **vanishes identically**. In particular this test removes it at $N=16$. One can require the existence of a packet for every fixed real coefficient in place of the 1 multiplying the last row. This includes the old bound at coefficient zero since $h_j\le r$. A single packet for all coefficients is not required.

**Necessity.** Use the global offending compact minimizer p of 113 in the long case. Its supported G is PSD with Gram mean zero. Apply 127 to p preserving mass and the first fifteen rows, with rank allowance 16. Then $E q=p$. The energy $I(q)-c$ is the squared mean of the residual vectors, so its expectation is at most $\eta\sum p_j h_j^2$ by the simultaneous covariance bound. For a continuous support this calculation uses finite-dimensional projections increasing to the separable Gram space and monotone convergence. The sixteenth row has expectation c. Thus some packet passes (1). For **any** chosen finite signed sum of supported row differences, the same expectation vanishes. In addition one can subtract from the left side any chosen nonnegative combination of $h(q)$ of 131 (2) and $K(Y,q)-c$ for external sites Y. The expectations are nonnegative by that theorem and first variation. These choices are made before extracting the packet. The same sixteen marks work for every such test.

**Converse.** Even with only (1), $z=\sqrt{I(q)-c}/r$ satisfies $z^2\le\eta(1+z)$ by Gram Cauchy against i. Thus $z\le(\eta+\sqrt{\eta^2+4\eta})/2$. This tends to zero. The entire collapse proof of [113 §3](../../partners/relative/README.md) applies with its b equal to the square of this bound. Hence if the conjecture including equality holds, some finite level passes. In the strengthened family include the unmodified test (1) as one choice. As before there is no known passing level. All probes here and below can be taken in fixed finite numbers and encoded by real algebraic conditions. In particular positive square roots of positive definite matrices have graph given by polynomial conditions with positivity.

## 3. A strict-defeat test with sixteen fewer exact rows

For a first strict defeat above $16+N$ shapes take the determinant-selected support of 114. Keep its sixteen greedy marks $B=A\cup\{i\}$. Use its notation $T,t,\rho,a,b,x,r,u_j,v_j,W$ and set $X=K_{BB}$, $C=K_{BT}$. Thus $x=a/r^2$, $\rho_i=b$, $K\rho=-a e_i$ and $t>N$. Suppose $N\ge2$. Eliminate **all of B**, not only A. Put
$$
 Y=K_{TT}-C^\top X^{-1}C,\quad s_j=\sqrt{Y_{jj}}=r\sqrt{v_j^2-u_j^2},
 \quad \sigma=\rho_T,\quad \Lambda=\sum_T\sigma_j s_j,
 \quad \Delta=r^2 x(x+b).
$$
Each $s_j>0$ since the block on B and j omits at least two sites. By completing the square or 131,
$$
 \sigma^\top Y\sigma=-\Delta,\qquad
 \Lambda^2\le r^2[W^2-(x+b)^2]. \tag{2}
$$
The last inequality is the triangle inequality for $(s_j/r,u_j)$ with weights $\sigma_j$, using $\sum\sigma_j u_j=-x-b$. Equality requires all normalized residual angles $u_j/v_j$ identical. Also $(Y\sigma)_j=a u_j$ by the block equations.

The crucial point is that Y is **indefinite**, but PSD on $s^\perp$. Every vector of negative K price has all coordinates strictly of the same sign. Indeed the mass cannot vanish by [91](../../population/correspondence/README.md). Rescale to mass one and join to the minimizing probability on the list. The quadratic is convex on that hyperplane, hence negative throughout the segment. It cannot meet a coordinate hyperplane by proper PSD. Now if $z^\top Yz<0$, the vector $(-X^{-1}Cz,z)$ has negative K price and thus z has a strict common sign. This proves the assertion. Independently, every proper principal block of Y is PSD by taking the corresponding Schur complement.

Apply 127 to $\pi_j=\sigma_j s_j/\Lambda$ with **mass alone**, $d=1$. Undo the tilt on each output by $q_j=\Lambda\pi'_j/s_j$. These q are nonnegative tail weights on at most N sites with
$$
 s^\top q=\Lambda,\qquad E q=\sigma .
$$
Their total mass can vary. The quadratic of their changes is PSD by the preceding paragraph. More explicitly put $D=\operatorname{diag}(s)$, $Z=D^{-1}YD^{-1}$. Its compression to the zero-sum space is PSD. Both covariance matrices compared by 127 are supported there, so the trace comparison against Z is valid. Since Z has diagonal one, we obtain
$$
 \boxed{0\le E\, q^\top Yq\le -\Delta+\eta(\Lambda^2+\Delta),\qquad
 \eta=\frac{t-N}{N(t-1)} .} \tag{3}
$$
The lower bound holds packet by packet since every retained table is proper. Equivalently the cost is the actual K quadratic on $(-X^{-1}Cq,q)$. The fitted marked coordinates are unrestricted in sign. **No such vector is submitted as an iid example.** Its use as a lower bound relies on full proper PSD.

There are two useful refinements.

* Apply (3) also with $N=t-1$. This gives the global restriction
$$ t(t-2)\Delta\le\Lambda^2. \tag{4} $$
With (2) this recovers 114 (1), sharpening it by the angular spread $r^2[W^2-(x+b)^2]-\Lambda^2$. The spread equals the sum over unordered pairs of $\sigma_j\sigma_k r^2v_jv_k$ times the squared distance between the unit vectors $(s_j/r,u_j)/v_j$ and $(s_k/r,u_k)/v_k$. One may therefore substitute $1+\sqrt{1+\Lambda^2/\Delta}$ for t in the increasing upper estimate (3), retaining $t\ge N+1$ as a necessary condition. At the zero diagonal $b=0$ the gain $\Delta=a^2/r^2$ is still positive.
* The **same packets** bound dispersion of the original marked equations. For any vector-valued reading f on T,
$$
 E\|f(q)-f(\sigma)\|^2
 \le\eta\left[\Lambda\,E\sum_j q_j\|f_j\|^2/s_j-\|f(\sigma)\|^2\right]. \tag{5}
$$
Use 127 before undoing the tilt. Thus known readings such as $C\sigma=-a e_i-X\rho_B$ admit quadratic tests as well as linear ones. Taking $f=X^{-1/2}C$ bounds the additional price of fitting the original marked weights $\rho_B$ instead of optimizing them, in expectation. The exact expected difference is $a^2/r^2$ plus this variance on the left by completing the square.

### What the finite test actually checks

First check strict improvements directly through size $16+N$ by 91. At a larger first size there must exist B, $\rho_B,a,b,W,\Lambda$ obeying the restrictions above and in 114, with $\sum_B\rho<1$ and $W\le1-\sum_B\rho$. For any chosen finite list of exterior Y-probes there must be original scalar readings $\alpha$ satisfying 114 (3). Fix these **before** choosing any linear multipliers. For every choice of the following combined score there must exist a single tail q as above on at most N additional shapes. Require proper PSD on the union, greedy order, $s_j>0$, $s^\top q=\Lambda$ and all pointwise geometric conditions on each retained shape. Do not require all the following individual scores to be nonpositive on that q.

1. Use any nonnegative multiplier on $q^\top Yq+\Delta-\eta(\Lambda^2+\Delta)$ and on the left side of (5) minus its right side with expectations removed for any predetermined f with known $f(\sigma)$.
2. Use arbitrary real multipliers for the differences between the readings of q and the original $\sigma$ for mass, W, $C\sigma$ and each $\alpha$. For example the probe difference is $-\sum_{j\in B\setminus\{i\}}\rho_j K(Y,j)-\sum_{j\in T}q_j K(Y,j)-\alpha$.
3. Add any finite nonnegative combination of the **right minus left** of [131 (3)](../cone/README.md) with $\rho_T$ replaced by q. This is where the sharp cubic, arbitrary splits and the inverse constraint have to be paid by the same tail. In this clause $\beta$ and the probe h are as in 131.

The total score must be at most zero for some packet because its expectation is at most zero. On the true finite support, existence for every combination is equivalent to existence of one mixture satisfying the corresponding closed average constraints for a fixed finite menu. This follows by separating the compact convex hull of the score vectors from the product of the zero spaces and nonpositive orthants. On arbitrary supports with $s_j$ approaching zero we only use necessity. Any found survivor still needs a common original support.

With $N=10$ the error factor is at most $1/10$ and there are **26 principal shapes**. Exterior comparison sites are additional universally chosen arguments, as in 114. Keeping all sixteen rows, mass and one exterior reading exact per packet instead costs 44 principal shapes as in 114. For that version apply 127 to the original tilt by $v_j$, preserving the same $d=19$ rows as there. The same derivation now uses the PSD tail after eliminating A. It proves 114 (4) in expectation, preserving those exact rows on each realization. Thus any of the linear cubic penalties can again be added to the energy score. At zero extra penalty the 44-shape test is recovered. The new 26-shape relaxation trades exact per-packet equations for simultaneous mean and variance bounds. We have not proved it excludes every large strict defeat.

## 4. Calibration

[Exact matrix calculation](check.py) · [Independent formulas](replay.py) · [False levels](false.csv) · [Tail compression](levels.csv) · [Formal scalar steps](Tilt.lean) · [Dependencies](lean.log).

The second control uses the same **raised targets only** as 114. The original-price control in §1 uses no target shift. On the raised D table all residual angles agree. With $g=1/15$ in $k(I-gJ)$ the Schur table on t partners is $k(I-J/(t-1))$. Uniform sampling of N distinct partners attains (3) for every N and (4) exactly. This verifies sharpness of these algebraic bounds even at a zero inverse diagonal. It does not transplant a winning list from a different price.
