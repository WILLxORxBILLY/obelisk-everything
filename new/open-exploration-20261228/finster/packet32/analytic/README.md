# 217 · A common reducing two-plane forces a strict price gap

[Normalization and finite witness](../../support/rank/README.md) · [Earlier four-space test](../../frontier24/rank/README.md) · [Earlier five sign planes](../../matrix30/counter/README.md) · [Common adjustment](../../demi31/fiber/README.md) · [Exact checker](check.py) · [Independent replay](replay.py) · [Lean controls](Block.lean)

## 1. Conclusion for independent populations

With the supplied $\kappa=7/172$, take the squared-positive-trace tilt of the physical average-trace-one law as in [15](../../support/mixed/README.md). Work on trace-four Hermitian shapes X with at most two eigenvalues of each strict sign. Write $\tau=\operatorname{tr}/4$, $|X|^2=\tau(X^*X)$ and $T_2=E|X|^2$. Take two independent draws. For the four product-root moduli counted algebraically write M and Q for mean and mean square. Use $C=.86Q-.72M^2$, $L=E C$. The crossing value is $.94$. A positive lower bound transfers to physical units by the factor $(1+4\kappa)/64$ times the square of the retained trace-square mass, at least one for that mass. By [19](../../support/rank/README.md), finite price implies finite $T_2$.

**Theorem.** If some fixed orthogonal rank-two projector P commutes with X almost surely, then
$$
 \boxed{ L\ \ge\ 1.3+.00075\,T_2^2\ \ge\ 1.303. }\tag{1}
$$
The last inequality uses $|X|^2\ge2$ by Cauchy on the at most two positive eigenvalues. The constants are sufficient. Nothing requires each block to have one positive and one negative eigenvalue. The decomposition into blocks is fixed, while the signs, traces, radii and eigenvectors inside both blocks can vary arbitrarily with the draw. Singularities, unequal masses and continuous laws are allowed. This covers traceless spans up to dimension seven, including continuously varying positive sign planes. For example, each block can range through $I+\sqrt2\,\mathbf u\cdot\sigma$ with $\mathbf u$ any unit vector in three dimensions, independently of the other block, giving a six-dimensional traceless span. Mixture with $\operatorname{diag}(2I_2,0_2)$ adds the seventh coordinate.

**Packet consequence.** For any number of the sixteen-site packets of [215 §4](../../demi31/fiber/README.md) with common adjustment v and the same reducing plane, their mixed kernel is strictly copositive whenever
$$
 10\|v-\mathbf1/16\|^2<.363 .
$$
Indeed on any normalized mixture of the packets the price subtracted is exactly $.94+10\|v-\mathbf1/16\|^2$. At the closed threshold the comparison gives copositivity. This includes arbitrary reweighting by the reference D through [211 §1](../../demi31/adverse/README.md), even if D has no such reducing plane. One must use two independent draws of the **mixture**. The proof uses a common linear moment across all pairs of blocks and all packet indices. A separate plane chosen for each packet is insufficient for this proof.

**Restriction on every cheaper stationary law.** In any fixed such decomposition the mass w of the commuting shapes must be
$$
 w<940/1303 .
$$
On a positive mass restriction, integrate the common mean price $c<.94$ against its conditional law and use nonnegativity outside. Then $c\ge w L_{\rm restriction}\ge1.303w$. For arbitrary nonstationary laws the same argument with the full price gives $w^2<940/1303$. The stationary restriction applies to every active finite witness after the reduction of 19. Section 5 gives a uniform version for approximate reducing planes.

## 2. A three-dimensional certificate on one complex block

Write a Hermitian two-by-two block in the Pauli basis as $B=cI+\mathbf v\cdot\sigma$, $r=\|\mathbf v\|$, with determinant $D=c^2-r^2$. Use primes for a second block and put $h=cc'+\mathbf v\cdot\mathbf v'$. The product has characteristic polynomial $\lambda^2-2h\lambda+DD'$. Let $C_2$ use the same price coefficients on the two root moduli. For $DD'\ge0$,
$$
 C_2=.14 DD'+[h^2-DD']_+ .
$$
Indeed the roots either have common modulus $\sqrt{DD'}$ or are real of one weak sign. For $DD'<0$ they are real of opposite signs, giving $C_2=h^2-.14 DD'$. These identities require no choice of eigenvectors of the product.

Here are bounds valid at all radii. All three retain the same term $.9 cc'\mathbf v\cdot\mathbf v'$.

* Opposite determinant signs, allowing equality, give $C_2\ge .6975 c^2 c'^2+.9 cc'\mathbf v\cdot\mathbf v'$ by completing the square in h.
* For $D,D'\ge0$ take $x=|cc'|$, $y=\operatorname{sgn}(cc')\mathbf v\cdot\mathbf v'$ (positive sign at zero). Then $|y|\le x$ and $DD'\le(x-rr')^2\le(x-|y|)^2$. Substitution in $(x+y)^2-.86DD'$ gives $C_2\ge.14 c^2c'^2+.9 cc'\mathbf v\cdot\mathbf v'$ by the two signs of y.
* For $D,D'\le0$ we obtain the following integrated inequality on **every** finite positive submeasure $\rho$ with finite second moments:
$$
 \boxed{\iint C_2\,d\rho\,d\rho
 \ge1.3\left(\int c^2d\rho\right)^2
 +.9\left\|\int c\mathbf v\,d\rho\right\|^2
 +.008\left(\int r^2d\rho\right)^2.}\tag{2}
$$

For the last bound, zero blocks contribute zero. Otherwise put $x=|c|/r$, $y=|c'|/r'$, $m=\operatorname{sgn}(cc')\mathbf v\cdot\mathbf v'/(rr')$ with sign implemented as the product of the two individual signs (each positive at zero), and $g=(1-x^2)(1-y^2)$. Let $Z(x)=(1,2x-1,(2x-1)^2,(2x-1)^3)$, $P_j$ the Legendre polynomials normalized by $P_j(1)=1$, and $G_j$ the five [integer matrices](grams.json) divided by $10^6$. On $0\le x,y\le1,\ -1\le m\le1$ we certify
$$
 .14g+[(xy+m)^2-g]_+\ge
 1.3x^2y^2+.9xym+.008+
 \sum_{j=0}^4 Z(x)G_j Z(y)^t P_j(m).\tag{3}
$$
Each $G_j$ is positive definite. Each $P_j(m)$ is a Gram kernel on the real two-sphere by the spherical harmonic addition theorem. Therefore after multiplying by $r^2 r'^2$ the harmonic sum has nonnegative integral on the same measure in both slots, by tensor products of features. This proves (2).

## 3. Exact certificate of (3)

Subtract the right hand side separately from the two polynomial branches $.14g$ and $(xy+m)^2-.86g$, using $m=2t-1$. The two differences are polynomials of tensor degrees at most $(3,3,4)$. Their maximum must be nonnegative. [check.py](check.py) expands the polynomials over the rationals, then converts both to tensor Bernstein coefficients with common denominator $18\,000\,000$. [replay.py](replay.py) instead evaluates the formulas at 80 rational tensor nodes, then independently inverts the three interpolation matrices. Both readers verify positive leading principal minors, with the second using signed permutations.

The [ledger](cells.csv) encodes a binary split tree with coordinates cycling through x, y and t, starting with x. At each split keep both closed half-intervals. At a leaf with integer weight w between 0 and 1024, certify the combination $(1024-w,w)$ of the two branch polynomials. The Bernstein subdivision replaces coefficients with nonnegative weighted averages and then rounds **down** by integer floor division. Thus they stay lower enclosures. For degree d, the left row i has coefficients $\binom ik/2^i$ for $0\le k\le i$. The right row i has $\binom{d-i}{k-i}/2^{d-i}$ for $i\le k\le d$. The 516 leaves have maximum depth 14. The least combined numerator is 183,384, divided by $1024\cdot18\,000\,000$. The independent reader checks full coverage, the weights and every leaf margin, rejecting changes of margin, path or out-of-range weight and a truncated ledger. Positivity follows by the Bernstein partition of unity and the maximum bounding any convex combination.

The auxiliary discovery SDP used a grid of 20 radial entries with 210 ordered-by-index pairs and 19 angle choices per pair, including both exact hinge locations before floating conversion. The chosen fit used five four-by-four symmetric matrices, target coefficient at least 1.3 and fixed linear coefficient .9, maximizing the margin less $.0001$ times the sum of traces. Low-degree trials did not close this bound. The chosen solver output was flagged inaccurate. Only the committed integer matrices and exact continuum proof are used. Each replay checks $516\cdot80$ final coefficient inequalities in addition to the two-branch tree arithmetic. The finite certificate is independent of the number of sites.

## 4. Assemble the two blocks, including changes of inertia

Fix the reducing P. Use subscripts $i=1,2$ for the blocks. Write $M_i$ for the block mean of the root moduli. The exact four-root price is
$$
 C=(C_{2,1}+C_{2,2})/2+.18(M_1-M_2)^2.\tag{4}
$$
The second term will be essential. Partition the law by spectra as follows.

* A consists of shapes with both block determinants nonpositive. Denote its mass by a.
* Otherwise one block is definite, forcing the other block to be weakly of the opposite sign by the full inertia constraint. Write $B_i$ if block i is positive semidefinite and the other negative semidefinite. On this set $c_i=2+s,\ c_{3-i}=-s$ with $s\ge0$ since $c_1+c_2=2$. Write $d_i$ for its mass and $d=d_1+d_2=1-a$. Use B for their union.

Let $A_i=\int_A c_i^2$, $F_i=\int_A r_i^2$, $D_i=\int_{B_i} c_i^2$, $T_A=\int_A|X|^2$, $T_B=\int_B|X|^2$, all unnormalized. Apply §2 on the three pair types AA, AB and BB in each block. All linear terms combine to
$$
 .45\sum_i\left\|\int c_i\mathbf v_i\right\|^2\ge0.
$$
This is why the identical .9 coefficient was imposed throughout. In the scalar terms on B one may drop the contributions of the negative block to $\int_B c_i^2$, leaving $D_i$.

On $B_i$ paired with itself, the block products have nonnegative roots, so $M_i=h_i$. With $\bar s$ the conditional mean of s on $B_i$, independence gives
$$
 E(M_i-M_{3-i}\mid B_i,B_i)\ge
 (2+\bar s)^2-2\bar s^2.
$$
Indeed the block with negative sign has $r_{3-i}\le s$, so its mean product trace is at most $2\bar s^2$. If $\bar s\le4$, the displayed difference is at least 4. By Jensen the last term of (4) therefore contributes at least $2.88d_i^2$. Since $D_i\ge4d_i$,
$$
 .07D_i^2+2.88d_i^2\ge 3.5d_i^2+.01D_i^2 .
$$
For $\bar s>4$, $D_i\ge36d_i$ by Jensen, and $.07D_i^2$ suffices alone. Null sets are omitted. Thus
$$
 L\ge .65\sum_i A_i^2
   + .6975\sum_i A_i D_i +3.5\sum_i d_i^2
   +.004\sum_i F_i^2+.01\sum_i D_i^2.\tag{5}
$$
Here the AB coefficient uses both orders in the independent product. Write the conditional block half-trace means on A as $1\pm t$, and $d_i=d(1\pm z)/2$ with matching sign conventions. Put t or z zero if its conditioning mass is zero. Then $A_i\ge a(1\pm t)^2$. The first three terms of (5) are at least
$$
 1.3a^2(1+6t^2+t^4)+2.79ad(1+t^2+2tz)+1.75d^2(1+z^2)
 \ge1.3(a+d)^2 .
$$
Use $7.8x^2+5.58xy+1.75y^2\ge0$ for $x=at,y=dz$. Finally $T_A\le\sum_iF_i$ by $|c_i|\le r_i$ there and $T_B\le2\sum_i D_i$ by $r_i\le|c_i|$ and $s\le 2+s$ on B. Thus the last two terms are at least
$$
 .002 T_A^2+.00125 T_B^2\ \ge\ .00075(T_A+T_B)^2 .
$$
This proves (1).

## 5. Quantitative exclusion without exact commutation

For a fixed rank-two orthogonal projector P let
$$
 \Delta_P=\frac{E|PX-XP|^2}{T_2}.
$$
With the same normalization, **every** law has
$$
 \boxed{L\ge 1.3+T_2^2\bigl(.00075-1002\,\Delta_P^{1/4}\bigr).}\tag{6}
$$
This is an explicit sufficient neighborhood, with deliberately conservative constants. Thus a law beating $.94$ requires $\Delta_P>((.00075+.36/T_2^2)/1002)^4$ simultaneously for every P. If the conditional law on a positive mass set has $\Delta_P\le(10^{-7})^4$, it has price at least $1.3+.0006498T_{2,\mathrm{cond}}^2$. The mass restrictions in §1 follow with this lower bound in place of 1.303, even if all remaining shapes are unbounded.

To prove (6), pinch X to $H=PXP+(I-P)X(I-P)$. Then $|X-H|=|PX-XP|$. Replace the four sorted eigenvalues of H by those of X without changing the eigenvectors, choosing the eigenbasis inside the two blocks. The result $\widetilde X$ is admissible, commutes with P and preserves the whole spectrum, including the trace. A Borel choice is obtained by sorting with a block tie convention and using the first independent projections of coordinate vectors followed by Gram–Schmidt inside each eigenspace. Weyl's bound on Hermitian eigenvalues gives
$$
 \|\widetilde X-X\|_{\rm op}\le2\|H-X\|_{\rm op}\le4|PX-XP|.
$$
Normalize each matrix by $|X|$, now using operator norm at most 2, and put $e_X=|PX-XP|/|X|$. The product Z of two such normalized matrices and the commuting-block product $\widetilde Z$ have norms at most 4 with difference at most $8(e_X+e_Y)$. Every matrix on the segment between them has the same norm and difference bounds. For any eigenvalue $\lambda$ on this segment the least singular value of $\widetilde Z-\lambda I$ is at most $8(e_X+e_Y)$ by testing its eigenvector from the segment. One two-by-two block has this bound and its other singular value is at most 8. Its absolute determinant is at most $64(e_X+e_Y)$, so $\lambda$ is within $8\sqrt{e_X+e_Y}$ of a block root.

The four closed disks of this radius around the reference roots contain all roots along the segment. The number with multiplicity in each connected component remains constant by continuity of polynomial roots. Thus one may match all four roots between endpoints within $56\sqrt{e_X+e_Y}$, by following at most three overlapping-disk links from a reference center and the final radius. This also holds at zero error and defective roots. All moduli are at most 4. The errors of Q and $M^2$ individually are bounded by eight times the matching distance, whence the price error is bounded by $708\sqrt{e_X+e_Y}$. Undoing normalization multiplies by $|X|^2|Y|^2$. Equivalently integrate in the probability tilted by $|X|^2/T_2$, where the mean of $e_X^2$ is $\Delta_P$. Jensen and Cauchy give the price loss at most $708\sqrt2\,T_2^2\Delta_P^{1/4}$, proving (6) since $708\sqrt2<1002$. The same argument applies to mixtures of packets using their **common** tilted second moment.

The estimate can be evaluated from the second moment of the shape matrices. For instance define the nonnegative quadratic form $H\mapsto E|HX-XH|^2/T_2$ on the real space of traceless Hermitian matrices. Every normalized involution $H=2P-I$ gives $4\Delta_P$. The test in (6) ranges only over such involutions. An exact common reducing line alone need not give a reducing two-plane.

## 6. Scope and controls

[Block.lean](Block.lean) checks the cross and definite inequalities, both B cases, the imbalance form, its use on the simplex and the moment payment. Run bash verify.sh here using Python with SymPy and Lean 4.36.0 with matching Mathlib on LEAN_PATH. The [transcript](verification.log) reports the Gram principal minors, tree statistics and selected Lean dependencies. The Pauli decomposition, addition theorem, arrangement of expectations and matrix perturbation argument remain written proofs. This is a geometric restriction on the common population. No projective measurement of the unknown samples or production of their entries by an elementary comparison is assumed. The unrestricted crossing, including mixtures of packets lacking a common approximate decomposition, is open.
