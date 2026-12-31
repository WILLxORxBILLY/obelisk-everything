# 107 · One finite-rank lower comparison with both contact geometries

[Compactification, 72](../../consistency/charge/README.md) · [Second variation, 17](../../support/split/README.md) · [Certified contact matrices, 51](../../hinge/width/README.md) · [Two-sided obstruction, 106](../../matching/harmonic/README.md) · [Global alternative, 108](../minorant/README.md)

**Theorem.** An explicit rational polynomial $P_0$ in two compact matrices and their nonnegative determinant square roots, of degree at most 96 in each augmented argument, lies below the actual price. It is invariant under common unitary conjugation and symmetric. It is exact on every W pair and every D pair. Both laws are strict local minima modulo common unitary on sufficiently small clouds of freely varying weights, orientations, radii and splits. A fourth trace power at the defective products pays for the curvature lost by smoothing.

This is a local starting comparison. Its integral elsewhere can be very negative. [108](../minorant/README.md) builds a monotone global family and a finite stopping theorem from it.

## 1. Six nodes

Use $\tau=\operatorname{tr}/4$, $\|z\|^2=\tau(z^*z)$. Work on Hermitian matrices with $\|z\|=1$, $t_z=\tau z\ge0$ and at most two strictly positive and two strictly negative eigenvalues. Write $Z=zw$, $x=\tau Z$, $L=\tau Z^2$, $G=\sqrt{\det z}\sqrt{\det w}$. The four nonleading coefficients $c_j$ of $\det(uI-Z)$ in descending order are real by adjunction and reversal of a product. Average over all four roots $\lambda$ with multiplicity, $r=|\lambda|$, $M=E r$. Use
$$
 C=.86 E r^2-.72 M^2,\qquad K=C-.94t_z^2t_w^2 ,
$$
$$
 v=(t_z^2,t_w^2,b_z,b_w,c_1,c_2,c_3,c_4,G),\qquad
 b_z=\tau\left(((z-t_z I)^2-(1-t_z^2)I)^2\right).
$$
Each coordinate has degree at most four in each augmented argument. The coefficients alone determine C even at defective products.

The six nodes $v_i$ have $t_z^2=t_w^2=1/\ell$, $b_z=b_w=0$, $G=(q/\ell)^2$, where $q=a-1,\ \ell=1+a$, and characteristic polynomial $(u^2-2xu+G)^2$. Take the three x values in each row.

| Model | $a$ | Self | Contact edge | Other | $\theta$ |
|---|---:|---:|---:|---:|---:|
| W | 2 | 1 | $1/3$ | $-1/3$ | $17/40$ |
| D | $5/2$ | 1 | $3/7$ | $-1/7$ | $67/150$ |

These follow from [16](../../support/codes/README.md). The scalar $h=x+(t_z^2+t_w^2)/100$ separates the nodes with gap at least $1/1050$.

## 2. Three formulas

With $T=\tau((Z-xI)^4)$ use the following $B_i$ around each node. The terms involving Z are polynomials in the $c_j$ by Newton's identities.
$$
\begin{array}{ll}
 \text{self} & .86 L-.72 x^2,\\
 \text{edge} & .14 G+(\theta/2)(L-G)+10^{26}T(1-10^{60}T),\\
 \text{other} & .14 G.
\end{array}
$$
All are exact at their node. Each satisfies $B_i\le C$ whenever $\|v-v_i\|_2\le10^{-12}$.

**Self.** The small b implies every eigenvalue of z lies within $10^{-5}$ of one of $t_z\pm\sqrt{1-t_z^2}$ by taking the difference of squares, bounded by $2\cdot10^{-6}$. The centers have opposite signs, magnitudes exceeding $.2$, and difference of squares exceeding 1. Also $\|z-w\|_{\rm op}\le\sqrt{8(1-x)}\le3\cdot10^{-6}$. Each unit eigenvector of $zw$ is an approximate eigenvector of $z^2$ with residual at most $6\cdot10^{-6}$. Its eigenvalue lies within that radius of a positive cluster, and the relative norm of its component in the other cluster is below $10^{-4}$ by the spectral theorem. The form w is nonzero on this vector by definiteness of z on the first cluster and closeness of w. Self-adjointness in the w form forces a real eigenvalue, hence a positive one. This proves exactness without simplicity.

**Other.** AM–GM gives $M^2\ge G$.

**Edge.** The root bound $|\lambda|\le4$ and substitution in the node polynomial give $|\lambda-q/\ell|^4\le85\cdot10^{-12}$. Thus $\Re\lambda>1/4$. Write $V=\operatorname{Var}r$ and $U=E(\Im\lambda)^2$. The [four-root estimate](../../support/rank/README.md) gives $0\le M^2-G\le3V$. Consequently
$$
 S=C-.14G-(\theta/2)(L-G)
 =(.86-\theta/2)V+(.14-\theta/2)(M^2-G)+\theta U
 \ge .2(V+U).
$$
Indeed $1.28-2\theta>.2$. Since $r-\Re\lambda\le2(\Im\lambda)^2$,
$$
 E|\lambda-x|^2=V+M^2-x^2\le V+16U\le80S,\qquad
 |T|\le4(E|\lambda-x|^2)^2\le25600 S^2 .
$$
The added polynomial is nonpositive unless $0<T<10^{-60}$. In that interval it is at most $10^{-4}\sqrt{T}\le .016S$. This includes the hinge.

## 3. Global interpolation

Let $H_i$ be the degree at most 23 cardinal Hermite polynomials in h, equal to $\delta_{ij}$ at $h_j$ with derivatives one through three zero. Put
$$
 D=\prod_{i=1}^6\left(\|v-v_i\|_2^2/10^8\right)^2,\qquad
 P_0=\sum_i H_i(h)B_i-10^{900}D . \tag{1}
$$
D here denotes a distance polynomial on pairs. Each $|c_j|\le256$ by the root bound, $b_z\le100$ and $G\le1$. Thus $0\le D\le1$. Its only zeroes in v are the six nodes. The per-argument degrees of the interpolation part and D are at most $46+8$ and $6\cdot16=96$. The construction uses exact rational coefficients.

The huge subtraction in (1) is for an explicit existence proof. The sum of absolute Taylor coefficients of $H_i$ at any node is at most $10^{140}$. Indeed start with $\prod_{j\ne i}((h-h_j)/(h_i-h_j))^4$, of shifted coefficient sum at most $(5\cdot1050)^{20}$. Multiply by the degree-three Taylor truncation of its reciprocal at $h_i$. Before shifting variables the coefficients at degree k are bounded by $\binom{19+k}{k}1050^k$ for $k\le3$, then a shift costs at most $5^3$. In particular $|H_i|\le10^{160}$ on $[-2,2]$. Also $|B_i|\le10^{120}$ since $|T|\le5^4$.

Outside the six neighborhoods each distance is at least $10^{-12}$, so $D\ge10^{-384}$. Inside one let d be its distance. All other distances exceed $10^{-4}$ by the scalar gaps and $|\Delta h|\le2d$. Thus $D\ge10^{-176}d^4$ there. The interpolation differs from $B_i$ by at most $10^{265}d^4$ by the three vanishing derivatives. These inequalities give $P_0\le C-D$ globally and preserve the full second-order expansion at each node.

## 4. Why the smooth lower comparison works on clouds

Transfer a compact comparison P to trace-four shapes by multiplying by $\tau(X^2)\tau(Y^2)$ and using $z=X/\sqrt{\tau(X^2)}$ and analogously w. Omitting the fourth trace correction on edges, the table then gives exactly the smooth comparison of [51 §4](../../hinge/width/README.md). The determinant roots are smooth locally. Use the notation there for independent clouds, mass perturbations, the tuple $z_*=(R,w_*)$ of perturbations, $\delta=\|z_*\|$, orbit tangent projection $\Pi$ and edge compression map $\mathcal A$. Write $A=\|\mathcal A R\|$.

On a contact edge the fourth trace of the **unscaled** product centered at q has quadratic part $8q^2\operatorname{tr} A_{ij}^2$ by the alternating-word calculation of [51 §3](../../hinge/width/README.md). Centering instead at the moving product mean leaves that part unchanged. The unperturbed nilpotent has square zero and the centered first-order increment differs only by a scalar, which gives zero in either alternating trace by cyclicity. In the trace-four price the compact fourth trace therefore contributes $8q^2\operatorname{tr} A_{ij}^2/\ell^2$ before its coefficient. The $T^2$ term does not enter at this order. Using $2/N^2$ for the mass of an unordered edge, $N=10,16$, this adds at least $10^{23} A^2$ to the quadratic form.

Apply [51 (4)](../../hinge/width/README.md) and Young's inequality. The new quadratic term is at least
$$
 .001(\delta^2-\|\Pi z_*\|^2)-10^9\delta A+10^{23}A^2
 \ \ge\ .0009\delta^2-.001\|\Pi z_*\|^2+10^{22}A^2 .
$$
The same holds for $P_0-D$ because D vanishes to order four. In both cases the constant is $.94$ after averaging and the linear term vanishes.

Use a single least-squares unitary alignment of the cloud means. Then $E\|\Pi z_*\|^2$ is at most the total within-cloud variance, which is at most $2 E A^2$ by the certified single-vertex gap of 51 and independence. As in 51, two different draws from the same cloud on a self pair require a check. Locally $B_i$ there is the exact smooth self formula. Replacing independent draws by one repeated draw changes the average by at most $10^8$ times the total within-cloud variance, by bounding the mixed second derivative. For instance $\|X\|_{\rm op},\|Y\|_{\rm op}<4$ and $\|R\|_{\rm op}\le2\|R\|$ give a bound below $10^4$ by differentiating the two trace products. Average the four-term difference on two iid copies. The self interpolation errors of order four are uniformly $o(E\delta^2)$ after integration by the same bound on pair displacements and finite N.

All other Taylor errors are uniformly $o(E\delta^2)$ as the maximum displacement and weight error vanish. We obtain on sufficiently small clouds
$$ E P_{\rm shape}\ \ge\ .94+.0005 E\delta^2 \tag{2} $$
for **any** comparison between $P_0-D$ and C. This controls arbitrary independent distributions inside each cloud. The alignment, anchor probabilities and supplied price are essential.

[Generator](check.py) · [Independent reader](replay.py) · [Contact data](nodes.csv) · [Lean](Jets.lean) · [Log](check.log) · [Replay](replay.log) · [Dependencies](lean.log). These checks cover finite identities and scalar estimates. The geometric argument uses the cited contact calculation and is written mathematics.
