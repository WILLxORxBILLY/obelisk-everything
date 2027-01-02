---
title: Certifying Nonsymmetric Four-Level Witness Spacings
status: proved-theorem
layer: acquisition
sources:
  - engine/coherent_bridge/verify_four_level_spacing.py
  - theory/acquisition/four-level-witness.md
  - theory/acquisition/three-level-witness.md
  - theory/acquisition/prescribed-witness-spectrum.md
---

# Certifying nonsymmetric four-level witness spacings

**Theorem.** Let $h=\eta/2$, $\eta_0<\eta\le2\sqrt2$, and $\varepsilon=1/14000000$. The prescribed sign holds for the endpoints $\pm h$ and any number of interior levels with $x/h$ in the two closed bands of radius $\varepsilon$ around either pair of centers $(-1/3,1/2)$ or $(1/3,2/3)$. Reflection and conjugation give the reflected pairs as well. The ports are arbitrary orthonormal complex vectors and the level multiplicities are arbitrary.

On the reference grid itself the exact inequality is stronger. With $w=c(G)v$ unnormalized, $F=(Xw)^*(X+aI)Xw$ and $P$ the projection on the interior levels, put $m=\|P u\|^2+\|P v\|^2$. Then
$$
                              F\le-m/100000 .
$$
For example, on the grid with both inner levels positive at $\eta=2\sqrt2$ take $v=(1,1,1,1)/2$, $u=(1,i,-1,-i)/2$ in increasing level order. Both interiors are coherent, $m=1$, and the deficit $(1+a)/2-\|w\|^2$ is $14341/246738>0$. The overlap cutoff alone does not give the sign here.

The argument uses the [equispaced certificate's phase matrices](four-level-witness.md) with general rational level gaps and the interior-mass term included in the polynomial. The integer checker takes the two normalized interior locations as inputs. A failed check is inconclusive. [Integer checker](../../engine/coherent_bridge/verify_four_level_spacing.py)

## The two phases and exterior mass

Choose one axis in each eigenspace along the projection of $v$. The [convexity in the exterior mass of $u$](three-level-witness.md#coherence-confined-to-the-endpoints) bounds the form by its largest value when the component of $u$ perpendicular to these four axes occupies one extra axis at one of the four levels. Choose the largest component of $v$ as the first coordinate, make its components nonnegative by diagonal phases, and scale that component to one. The remaining amplitudes $b,c,k$ range over $[0,1]$. If the first coordinate is an endpoint, put the opposite endpoint last among the four. Up to separate normalization the ports now have coordinates
$$
 v_0=(1,b,c,k,0),\qquad u_0=(-b z-c y-k,z,y,1,\sqrt E),\qquad E\ge0 .
$$
Orthogonality gives the first component of $u_0$. A phase on the extra axis makes its amplitude real. These coordinates are dense, so vanishing projections and a zero coefficient in the fourth coordinate of $u_0$ follow by continuity. A missing axis can be padded. At a symmetric reference spacing, reflection and conjugation reduce the four choices of the largest component to two.

## The gap polynomial

Let $p$ be the positive solution of $h=\sqrt2\,p/(2-p^2)$. The certificate uses $3/4\le p\le 1$. At $p=1$ one has $\eta=2\sqrt2$ and at $p=3/4$ one has $\eta=24\sqrt2/23<3/2<\eta_0$. The gap polynomial defining $\eta_0$ is increasing and negative at $3/2$. Hence the certified range contains the entire requested interval.

For the reference levels write $x_i=h m_i/L$, with integer endpoints $\pm L$ before reordering and adding the extra axis. The four $m_i$ are any strictly increasing integers with endpoints $\pm L$. Set $U=2-p^2$, $V=2+p^2$ and take the product over distinct nonzero absolute integer gaps $d$:
$$
 D=V\prod_d \left[(LU)^2+2p^2d^2\right].
$$
Then $a=U/V$, and $D$ clears every entry denominator of $K(x_i,x_j)=1/(1+i(x_i-x_j))$. The overlap has the exact expression
$$
 4c(x)=(2+i\sqrt2\,p)K(x,-h)+(2-i\sqrt2\,p)K(x,h).
$$
With $n_u=\|u_0\|^2$, $n_v=\|v_0\|^2$, form $Y=Dn_un_vX$, $w_0=4Dc(G)v_0$, $\phi=Yw_0$. Write $s_u,s_v$ for the squared unnormalized masses on the inner levels. Since the negative port in $w_0$ is unnormalized, the polynomial for the strengthened sign is
$$
 -100000\,\phi^*(Y+aDn_un_v I)\phi
 -16D^5 n_u^2 n_v^3(n_v s_u+n_u s_v).
$$
This is $16D^5 n_u^3n_v^4(-100000F-m)$. In particular the fifth coordinate contributes to $s_u$ precisely when its level is interior. The checker uses integer coefficients for the two components of a number in $\mathbb Z[i\sqrt2]$. Weighting the fifth coordinate by $E$ in inner products avoids square roots of the mass.

Let $m_j$ list $z^\alpha y^\beta$ for $\alpha+\beta\le j$, starting with $1$. Extraction of the phase powers gives the polynomial
$$
 \sum_{e=0}^3 E^e\,m_{3-e}^* H_e(b,c,k,p)m_{3-e}.
$$
The Hermitian matrices have sizes $10,6,3,1$. The block at $e=0$ is independent of the extra axis. The checker removes common positive factors by exact division and checks Hermitian symmetry. To cover the gap interval it puts $p=(3+4d)/(4+4d)$ and clears a common positive denominator for each matrix. It proves positivity of every coefficient matrix in $d$ on the mass cube. Equivalently these are the Bernstein coefficient matrices on the closed gap interval, up to positive constants.

## The balanced endpoint corner

At an endpoint pivot and $e=0$, the phase column for the constant monomial is singular at $(b,c,k)=(0,0,1)$. Set $\rho=\max(b,c,1-k)$. On each of three cubes, one of these quantities is $\rho$ and the other two are $\rho$ times numbers in $[0,1]$. After substitution, divide row and column zero by $\rho$, checking exact divisibility. This is a congruence for $\rho>0$. At the corner use continuity of the original form.

## Exact matrix checks and the neighborhood

On each cube the checker converts every entry from powers to tensor Bernstein coefficients, using a common multidegree for the whole matrix. In degree $d$ the conversion weights are $\binom{i}{j}/\binom{d}{j}$ for $j\le i$. When needed it bisects the first cube coordinate by de Casteljau subdivision. On each subcube a Hermitian polynomial matrix is a convex combination of its Bernstein matrices.

The sign checks use integer enclosures. Shifts by powers of two scale all entries by the same positive number and bound the discarded bits. Nonnegative conversion weights propagate the entrywise error by at most $d+1$ per axis, with one additional unit for division. Bisection averages add at most one unit of error per step. For an $n$-by-$n$ Hermitian coefficient, errors of at most $\delta$ in each real component and each coefficient of $i\sqrt2$ have operator norm at most $2n\delta$ by the row sum bound. The checker subtracts this amount from the diagonal before testing pivots. At a positive pivot it forms an integer lower bound on the Schur complement by the same rule for the division remainders. Positive pivots down to the final scalar certify strict positive definiteness. The array operations use integers with explicit magnitude bounds before multiplication.

The run with arguments `-1/3 1/2` passed 2,750 matrix charts. The run with `1/3 2/3` passed 2,527. For every accepted spacing the coefficient matrices are strictly positive definite on their subcubes. Undoing the radial congruence yields positive semidefiniteness at $\rho=0$ by continuity. Summing the phase forms and applying the exterior-mass reduction proves the claimed margin. That reduction preserves the bound because $m$ is affine in the exterior mass measure for fixed $v$ and fixed projection of $u$ onto its four axes.

## Explicit bands, uniform in dimension

Take any accepted reference spacing. Replace each interior level of a new symbol by the center of its band to form $G_0$, leaving the ports and the endpoints fixed. Suppose each normalized location moves by at most $\varepsilon$. Then
$$
 |F(G)-F(G_0)|\le(48+64\sqrt2)\varepsilon m<140\varepsilon m .
$$

To obtain the constant, expand $w^*X^j w$ for $j=2,3$ into $2^j$ port terms and telescope the difference in each term over its $j$ kernel factors and its two overlap factors. All these factors have modulus at most one. Since $c(x)=\langle k_x,g\rangle$ and $\|g\|=1$ in the exponential time measure, $|c'(x)|\le(\int_0^\infty t^2e^{-t}\,dt)^{1/2}=\sqrt2$. A changed overlap costs at most $\sqrt2 h\varepsilon$ on a band vertex. For a kernel factor, $|[1/(1+i x)]'|\le1$, so the cost is at most $h\varepsilon$ times the sum of the two band indicators at its endpoints.

In each telescoping term, the absolute port weights factor over the vertices of the index path. They are products of two amplitudes at each vertex. Their unrestricted sum at that vertex is at most one by Cauchy–Schwarz. With a band indicator the sum is at most $m$, also for a mixed product $|u_i v_i|$. Thus a port term costs at most $(2\sqrt2+2j)h\varepsilon m$. Summing with weights $1$ and $a\le1$, and using $h\le\sqrt2$, gives the inequality. This quantifies the [band-splitting argument](four-level-witness.md#splitting-both-inner-levels).

Consequently the prescribed sign holds for both band half-widths $\varepsilon=1/14000000$ in normalized location, throughout $\eta_0<\eta\le2\sqrt2$. This permits arbitrary numbers of levels per band and unrestricted coherent mass on them. The argument gives no general sign for interior spacings outside certified bands. The eigenvalue floor has an independent proof. [Pure-state readout](negative-eigenvalue-floor.md)
