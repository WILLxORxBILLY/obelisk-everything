# 218 · A shared-adjustment cone with maximally negative interactions

[Adjustment theorem 211](../../demi31/adverse/README.md) · [Packet criterion 215](../../demi31/fiber/README.md) · [Product pairing](../../geometry/README.md#products-in-indefinite-signature) · [Five-dimensional balanced theorem 16](../../support/codes/README.md#4-excluding-every-five-dimensional-hyperplane-with-stability) · [Algebra](check.py) · [Formal controls](Sector.lean)

## 1. Result

Use the trace-four iid price of 211. Fix any common Clifford frame of five Hermitian anticommuting involutions $\Gamma_i$ on $\mathbb C^4$. Expand each trace-four Hermitian shape uniquely as
$$
 X=I+\Gamma(v)+Z,\qquad Z=\sum_{i<j}z_{ij}\,\mathrm i\Gamma_i\Gamma_j,\quad
 a=\tau((X-I)^2)=|v|^2+|z|^2,\quad\tau=\operatorname{tr}/4.
$$
All coefficients are real by trace orthogonality. The spectral constraint remains at most two eigenvalues of either strict sign. For a common population write $A=E a$, $\epsilon^2=E|v|^2$. Then
$$
 \boxed{\quad A\le2.03,\quad \epsilon\le10^{-5}\quad\Longrightarrow\quad L>.941-22\epsilon\ge.94078 .\quad}
$$
There is no pointwise upper radius or split restriction. All internal dependencies are allowed. At $\epsilon=0$ this includes arbitrary split bivectors, where positive and negative group splits are equal but need not be small. In contrast the earlier five-dimensional theorem allowed every radius law but required simple bivectors. Here even the trace-four matrices **outside** the exact bivector subspace are allowed subject to the displayed mean conditions.

In particular take packets with one common clipped adjustment $w$ of 215 satisfying $10\|w-\mathbf1/16\|^2\le.0007$. If each packet satisfies the two moment tests in the same frame, their adjusted price matrix is strictly copositive, with margin at least $.00008$ on the probability simplex, for any packet count. The proof applies directly to their mixture. It even suffices for the tests to hold in aggregate for the weights tested.

**Sharp failure of cross-entry positivity.** Take $D_e=I+\Gamma(e)/\sqrt2$ on the even five-sign vectors and the two singleton packets $I\pm\mathrm i\Gamma_1\Gamma_2$. They are twice complementary orthogonal projections. The product is zero. For either packet and any e the product with $D_e$ has real roots (restrict the Hermitian compression to the projection), mean one and mean square five by Clifford multiplication. Thus its price is at least $.5\cdot5$ because at most two roots are nonzero and $M^2\le Q/2$. Both adjustments are uniform. The cross entry is $-.94$, the absolute minimum on that fiber. Yet the adjusted self entries are $4-.94$ and the midpoint actual price is 2. In particular all these negative contacts belong to the class just proved safe.

## 2. Pair cost via two scalar projections, arbitrary spectra

Use shape eigenvalues $1+R\pm p,1-R\pm n$ as in [25](../../joint/tube/README.md), and put
$$
 D=R^2-1+pn,\quad H=(R-1)p+(R+1)n,\qquad 0\le H\le D\le a-1 .
$$
Primes denote the second draw. For $0\le\alpha<.18$ set
$$
 u=.36-\alpha,\quad d=2\alpha^2/(.36+2\alpha),\quad b=u+d,\quad c=2\alpha-d,
 \quad e=b-c>0,\quad B=\max(b,(u^2+e^2)/(2e)),\quad F=B-e .
$$
For $P=\tau(XYXY)$ the following price bound uses one pair drawn from the actual law:
$$
 C\ge (.5-\alpha)P - B(DD'+HH')+ F(DH'+HD'). \tag{1}
$$

Write Q and M for mean squared modulus and mean modulus. Since $Q\ge P$, it suffices to lower-bound $\alpha Q-.36(2M^2-Q)$. By product pairing the four moduli can be partitioned into pairs of products $p_1\ge p_2$ lying between $(D-H)(D'-H')$ and $(D+H)(D'+H')$, with product equal to the two endpoints multiplied. Thus $h=(p_1+p_2)/2$ lies between $g=\sqrt{(D^2-H^2)(D'^2-H'^2)}$ and $M_0=DD'+HH'$. These weak inequalities include singular products by continuity and finiteness of the pairings.

If the pair half-sums are $x,y$, then $x\ge\sqrt{p_1},y\ge\sqrt{p_2}$, $Q=x^2+y^2-h$ and $2M^2-Q=h-(x-y)^2/2$. Minimize the scalar expression over these half-sums. For $\alpha>0$ the minimum is at $x=\sqrt{p_1}$ and $y=\max(\sqrt{p_2},.36\sqrt{p_1}/(.36+2\alpha))$, by minimizing first in y and then using monotonicity of the resulting minimum in x. At $\alpha=0$ the bound follows directly from $2M^2-Q\le M_0$.

On the branch $y=\sqrt{p_2}$ the value is $\alpha h-.36g\ge-u g$. The other branch starts at a threshold in h (the ratio $p_2/p_1$ decreases for fixed g). There the value is
$$
 -b h+c\sqrt{h^2-g^2},
$$
a concave function, so it suffices to use the switch value and the value at $M_0$, namely $-bM_0+cN_0$ with $N_0=DH'+HD'$. This argument includes $g=0$, where the branch extends continuously to zero. The common lower bound $-BM_0+FN_0$ follows from $M_0\ge N_0\ge0$, $B-F=b-c$, $B\ge b$ and
$$
 BM_0-FN_0\ge\sqrt{B^2-F^2}\sqrt{M_0^2-N_0^2}\ge u g
$$
by squaring. This proves (1).

## 3. New angular inequality on the full bivector space

Let z be any random real two-form on five-dimensional Euclidean space, normalized for this section by $E|z|^2=1$. Let $G=E zz^\top$ on ten coordinates, $K=E F_zF_z^\top$ on five, with $F_z$ the skew matrix of z, and $m=E*(z\wedge z)$ using the Hodge star. The required inequality is
$$
 |m|\le.508 \quad\Longrightarrow\quad
 1+2\|G\|_F^2-\|K\|_F^2-\tfrac12|m|^2
 \ge \tfrac14-r|m|^2,\qquad r=1/6-.143. \tag{2}
$$
This uses independence through a positive second moment matrix, without replacing the two-forms by simple ones.

Choose an oriented basis diagonalizing K. Regard $w_{ij}=Ez_{ij}^2$ as edge masses on the five vertices. Their degrees are the diagonal entries of K and sum to two. The diagonal part of the left side before subtracting the m term is
$$
 Q_0=1+2\sum w_e^2-\sum_i \deg(i)^2
 =\sum w_e^2+2\sum_{\{e,f\}\ {\rm disjoint}} w_e w_f .
$$
Of the omitted terms $4\sum_{e<f}G_{ef}^2$, those on disjoint edges already pay $|m|^2/3$ since each component of m is twice a signed sum of three such entries. We keep some of the other terms.

Let $1-s$ be the maximum degree, attained at vertex five. Write $z=e_5\wedge x+y$ on the complementary four-space and $T=E xx^\top$. Let $h_i$ be the degrees of the six y-edges. Put $J=T-\operatorname{diag}(h)-(1-3s)I/4$, so $\operatorname{tr}J=0$. Then
$$
 Q_0+4\sum_{i<j} T_{ij}^2
 \ge 1/4+s/2-3s^2/4+\|J\|_F^2 .
$$
Indeed the disjoint star-to-y sum with factor two is $2s(1-s)-2\sum T_{ii}h_i$. The y contribution minus $\sum h_i^2$ is $-s^2$ plus four times the unordered disjoint y-products. Completing the squares gives the inequality. All off-diagonal T payments are on adjacent edges.

For $s\ge.55$ the simpler bound $Q_0\ge1+.2-2(1-s)\ge.30$ suffices. For $.085\le s\le.55$ the concave quadratic above exceeds $1/4+.143(.508)^2$ at both ends. For the last range, $0\le s\le.085$, use $|m_5|\le s$ and
$$
 |m_\perp|^2\le4s(\operatorname{tr}T-\lambda_{\min}(T)).
$$
Indeed in any unit direction n of the four-space the mixed wedge contraction is twice the mean signed volume of $n,x,y$, bounded by Cauchy using $E|n\wedge x|^2=\operatorname{tr}T-n^\top Tn$. A traceless four-by-four symmetric matrix has minimum eigenvalue at least $-\sqrt{3/4}$ times its Frobenius norm by Cauchy on the other eigenvalues. It follows that
$$
 |m|^2\le3s+2\sqrt3 s\|J\|_F,\quad
 .143|m|^2\le s/2-3s^2/4+\|J\|_F^2,
$$
the last by completing the square and $.5-3(.143)>(.75+3(.143)^2).085$. Together with the disjoint terms this proves (2).

## 4. Actual traces and arbitrary errors transverse to the sector

Restore the actual masses, let $A_0=E|z|^2=A-\epsilon^2$, $\eta=EH$, and $m_0=E*(z\wedge z)$ before normalization. For $X_0=I+Z$ write $P_0=\tau(X_0Y_0 X_0Y_0)$ with independent draws. Clifford multiplication gives
$$
 E P_0=2+4|Ez|^2-(A_0-1)^2+
 2A_0^2(1+2\|G\|_F^2-\|K\|_F^2-\tfrac12|m|^2),\qquad m=m_0/A_0 .
$$
Here G,K use $z/\sqrt{A_0}$. Indeed $Z^2$ has scalar $|z|^2$ and vector $\pm*(z\wedge z)$ with fixed sign. Polarize to compute the squared norm of the anticommutator divided by two, then use $\tau(ZZ'ZZ')=2\tau(((ZZ'+Z'Z)/2)^2)-\tau(Z^2 Z'^2)$. Cubic traces of type $\tau(Z^2Z')$ vanish. In the mixed wedge norm use
$$
 |z\wedge z'|^2=|z|^2|z'|^2-\operatorname{tr}(F_zF_z^\top F_{z'}F_{z'}^\top)+(z\cdot z')^2,
$$
by antisymmetric expansion. Both identities are also checked by polarization on all basis pairs.

Each Z has eigenvalues $\pm(R_0+p_0),\pm(R_0-p_0)$ with $R_0\ge p_0\ge0$ by rotating the skew form to two orthogonal blocks. Hence $|*(z\wedge z)|=2R_0 p_0$ from its square. By Weyl, $R,p,n$ differ from $R_0,p_0,p_0$ respectively by at most $|v|$. Therefore
$$
 |2R_0p_0-H|\le(2p_0+2R)|v|\le4\sqrt a |v|,\qquad |m_0|\le\eta+6\epsilon .
$$
Since $\eta\le ED\le A-1$, the ratio $(A-1+6\epsilon)/(A-\epsilon^2)$ is below $.508$ throughout the stated range. Finally $|E(P-P_0)|\le8\sqrt{3.03}(3.03)\epsilon$ by telescoping in the four slots. In each term use operator norm $|v|$ for the changed factor, at most $2\sqrt{1+a}$ for its partner from the same draw, and the normalized Hilbert–Schmidt norms for both other factors. Thus (2) yields
$$
 E P\ge2+A^2/2-(A-1)^2-2r\eta^2-44\epsilon. \tag{3}
$$
Indeed replacing $A_0^2/2$ by $A^2/2$ costs at most $2.03\epsilon^2$, the negative scalar square needs at most $\epsilon^4$ extra at $A=1$, and replacing $|m_0|$ costs at most $12r(2.06+6\epsilon)\epsilon$. All these quantities are integrable by the moment bound.

## 5. Close the independent price

Write $x=A-1$. By monotonicity in $ED\ge\eta$ one can replace $ED$ by x in (1) after averaging, since $0\le F\le B$. For $0\le x\le.59$ take $\alpha=0$ and $\eta\le x$ to get
$$
 L+22\epsilon\ge1+(1+x)^2/4-(r+.5+.72)x^2>.941
$$
by the two endpoints. Otherwise put $t=\eta/x$. Equations (1) and (3) give
$$
 L+22\epsilon\ge
 (.5-\alpha)(2+(1+x)^2/2-x^2-2rx^2t^2)
 -x^2(B(1+t^2)-2Ft).
$$
This is separately concave in x and t since $B\ge F$. The four rows below each need only the four endpoint substitutions at $x=.59,1.03$ and the indicated t endpoints. Every value exceeds $.941$ by exact rational arithmetic.

| t interval | $\alpha$ |
|---|---:|
| $[0,.808]$ | .0741 |
| $[.808,.916]$ | .1469 |
| $[.916,.952]$ | .1604 |
| $[.952,1]$ | .1695 |

Run bash verify.sh with Python, SymPy and Lean 4.36 with Mathlib. [Sector.lean](Sector.lean) checks the scalar square identities, graph estimates and all sixteen endpoint prices with explicit rational B and F. [check.py](check.py) recomputes the coefficients, graph constants, Clifford trace controls and the negative packet example. The closed-form comparison, spectral theorem and integration are written mathematics. Search used sampled slopes and a numerical linear relaxation of the scalar majorization to discover the two-parameter form. The final certificate costs four rational endpoint tests per slope once the population hypotheses are given. A finite list requires one spectral and coordinate calculation per atom to test the hypotheses. The protocol for acquiring those data is separate.

This proves the claimed restricted copositivity, including exactly vanishing cross costs, without an upper bound on individual packet support. It leaves populations outside the specified moment region or with larger adjustment norm unresolved.
