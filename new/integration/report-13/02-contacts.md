# 02 · Uniform separation and two new exact contacts

## Every degree, including unbounded degree

Use $t=\sqrt{(1-\beta)/(1+\beta)}$ so $4t^2(r-1+v)=(1+t^2)^2$. The offsets below all give $0<t<.341$ by the inequality at $r=3,v=.8$. For the nonconstant offset there is a unique crossing because $4t^2/(1+t^2)^2$ is increasing here and the reciprocal target decreases.

| Shape | Offset at test | Certificate |
|---|---|---|
| $2+2$ | $.9015+.034t^2$ | [strict primal](certificates/fan22.json) |
| $2+1+1$ | same | [strict dual](certificates/fan211.json) |
| $2+2+1$ | $.88$ | [strict primal](certificates/fan221.json) |
| $2+2+2$ | $.831$ | [strict primal](certificates/fan222.json) |

Use the forms of [12 §04](../report-12/04-certificates.md) replacing $u_i$ by $\sqrt{l_i-1+v-\lambda_i}$. Here $l_i$ is internal degree. The incidence at hub $i$ on edge $e$ is $f_e+\sigma_i t z_e$, where $\sigma_i$ alternates from $+1$ at the center. In the primal Gram prescription the path formula for the off-diagonal of the $f$ block becomes
$$
 U_{eg}=t^2\left(-Q_{eg}+
 \sum_{i\in e\cap g}\sigma_i(J_{eg}+J_{ge})\right).
$$
Set $J_{eg}+J_{ge}=0$ for disjoint edges. Indeed the block from $f$ to $z$ is $tJ$. For a common vertex the required opposite incidences have sign $-\sigma_i$, so the displayed formula kills their inner product. For disjoint edges it kills both required inner products. The same-color bank zeros and the cross block to $W_i=-\sigma_i w_i$ are as in that proof. They give the bank tests there with sums over all incident links.

[The verifier](fans.py) uses 35 knots in thousandths, from 1 through 341 in steps of ten. Coordinates are integers in units of $10^{-11}$. On each interval, starting the first at zero, interpolate at four nearby knots by cubic polynomials. For each varying $u_i=\sqrt{a+.034t^2}$ use its secant upper bound for primal tests or its midpoint tangent lower bound for dual tests. Convexity follows from the norm of an affine vector. Both substitutions strengthen the certificate requirements. In the primal this uses positivity of the resulting Gram matrix. The dual variables are ordered as in [fork.py](../report-12/fork.py) with the stated bipartite signs.

All coefficient matrices and scalar tests now have degree at most six. Convert seven values to Bernstein coefficients by directed rounding and verify strict positivity of all scalar coefficients and positive definiteness of all matrix coefficients by interval congruence and strict diagonal dominance. This proves each test on the entire parameter interval by convex combination. The proof covers $4\cdot34\cdot7=952$ matrices. Strict feasibility persists in a neighborhood at each finite degree. The singular change of variables at zero is never used for execution.

## The contacts at fourteen and sixteen

At $r=3$ define $p_{14},p_{16}$ by the algebraic prescription below. Their strict bounds are
$$
\begin{aligned}
 .65444098884139388540748817445160 &<p_{14}<.65444098884139388540748817445161,\\
 .64880150947181256414936873528910 &<p_{16}<.64880150947181256414936873528911 .
\end{aligned}
$$
For $n=14,16$ let $k=n/2-1$. The minimum charged dimension is $2n-k$ for $1/2<p\le p_n$. Immediately above $p_n$ it is $2n-k+1$. Indeed higher savings are impossible in this band by counting. The next step is strictly higher. At fourteen, saving five is saturated by pairing. At sixteen, saving six is possible at least through offset $.88$ by padding the fourteen-case construction.

Take the polynomial equations and the two complementary positive matrices of [12 §01](../report-12/01-cones.md) in the original charged coordinates. The exact integer vectors [fourteen](certificates/fourteen-contact.json) and [sixteen](certificates/sixteen-contact.json) specify centers after division by $10^{76}$. Use the closed maximum-norm ball of radius $10^{-55}$ around each center. The number $p_n$ is the square of the first coordinate of the unique real zero in that ball. [Variable order and equations](fancontact.py) use the root first and then each arm from near to far, with internal edges before private leaves in vertex order. The smaller side comes first, with the root side first on a tie. In order, take bias, all but the first weight, upper off-block entries of $P$, upper within-block entries of $B$ except the first diagonal, then $W$ row by row. The first weight and first diagonal are one.

[Directed interval verification](contact13.py) bounds every row sum of $I-Y DF$ by $10^{-46}$ over the ball and every coordinate of $YF$ at the center by $10^{-68}$, where $Y$ is the dyadic midpoint preconditioner. Thus $x-YF(x)$ is a strict contraction mapping the ball into its interior. $Y$ is invertible by the first bound. Derivatives are exact by the degree-four imaginary interpolation formula of [12 §02](../report-12/02-five.md). Positive leading minors of $P,B,A$ exceed $10^{-6}$, weights exceed $.15$, and squared incidence norms exceed $.7$ before common scaling. The 198 and 247 equations therefore give both equality witnesses and upper certificates. The [first](certificates/fourteen-bounds.json) and [second](certificates/sixteen-bounds.json) boxes also enclose the prices and offsets.

The physical read has cross block $A^{-1/2}CB^{-1/2}$, a coisometry of sizes $11\times11$ and $12\times13$ respectively. Load the normalized endpoint lines with relative sign and equal amplitudes. Root-to-vertex parity masks give one diagonal sign action per command. The same observable works on every word by the adjacent mask differences. This uses exactly 22 and 25 dimensions. [Replay receipt](certificates/cuts.log).
