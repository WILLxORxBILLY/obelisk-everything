# 201 · Pricing a continuum by five approximate sign planes

[Collision identity 199](../counter/README.md) · [Aggregate comparison 177](../../coherence27/sectors/README.md) · [Native 32-record decoder](Encoder.obl) · [Lean](Tube.lean) · [Atlas](atlas/README.md)

## 1. The compression inequality

Use the admissibility, independent product, trace-four shape law and $\tau=\operatorname{tr}/4$ of 199. The supplied target at $\kappa=7/172$ is $L\ge .94$. It implies the physical lower bound $47/2752$ after trace reduction. The unrestricted assertion is open.

Assign a standard Borel label to each draw, with fresh randomness if needed. Within each atom of the label law choose any ordered sign decomposition for each draw, with null spaces padded measurably as in 199. Thus in its own frame each shape has blocks $(1\pm r)I+v_\pm\cdot\sigma$ with $|r|\ge1$. **Neither plane has to stay fixed.** Pick a center plane and let $\theta$ be the larger principal angle from the first plane to the center, in radians. With conditional expectations write
$$
 w=1+Er^2,\quad u=E(|v_+|^2+|v_-|^2),\quad m=Er,\quad h=E[(1+r^2)\theta^2],
 \qquad R=wu/25+m^2/10 .
$$
These are label-specific. The signed choice must be consistent between $m$ and the angle. The mark $x=w-2+E|v_+||v_-|$ and $U=E(X-I)$ use the actual law, including in nonatomic disintegrations. Set $b^2=B(x)+.08\|U\|_\tau^2$ with $B(x)=1.06+2x+.14x^2$. If the label law is $\rho$, put $A=\int b\,d\rho$, $d\pi=b\,d\rho/A$ and $\omega_i=\rho\{i\}$.

**Theorem.** For every such assignment and choice of centers,
$$
 L-.94\ \ge\
 \frac{A^2}{4}\big(5\Pr_{\pi\otimes\pi}(i=j)-1\big)
 +.85\|EX-I\|_\tau^2
 +\sum_{i:\omega_i>0}\omega_i^2 (R_i-563w_i h_i). \tag{1}
$$
In fact the debit may be reduced to $140.56 (E a)(E a\theta^2)$ with $a=\tau(X^2)$. The expectations in the debit are conditional. The label tilt is a test on moments. Both shape draws still come from the original common law.

Thus tilted collision at least $1/5$ and nonnegative total last term suffice, with equality only at W up to unitary. **Any five centers give the collision threshold automatically.** The simpler per-sector test is
$$
 14075h/w\ \le\ u/w+2.5(m/w)^2.
$$
This includes open full-dimensional populations with both blocks split, arbitrary dependence and nonzero angular noise. For example take any mixture near five strict interior shapes with $|r|=3/2$, both splits $1/4$, and their own sign planes as centers. The test has strict slack even for fair sign reversal within each group. Continuity permits small open balls in the trace-four Hermitian hyperplane. There is no constraint that the planes of distinct centers be close to a common Clifford star.

**Proof.** Suppress the label. Write $X=e^K X_0 e^{-K}$ where $X_0$ has its chosen blocks at the center, and K is skew Hermitian and off diagonal there, with $\|K\|_{\rm op}=\theta$. Rotate each principal pair through its angle. Use orthonormal completions at right angles and choose tied bases measurably, for instance by projected coordinate Gram–Schmidt. Absolute values undergo the same conjugation.

For two independent conditional draws with angles $\alpha,\beta$ use the paths from the aligned pair to the actual pair obtained by scaling both generators by $t\in[0,1]$. Set
$$
 F=.86\tau(XYXY)-.72\tau(|X||Y|)^2-.93(\tau(XY)-1).
$$
By 177 §3, $E F\le C_{ii}-.93\|U\|_\tau^2$ at the endpoint. At zero there is equality for the aligned law by common block signs, even under reversal. The first derivative vanishes there since every singleton derivative is off diagonal among block diagonals. This stationarity removes a first-order cost in the transport angle.

A derivative of order j on an X factor costs at most $(2\alpha)^j\sqrt{a_X}$ in normalized Hilbert–Schmidt norm by iterated commutation. This works also for $|X|$. A four-factor trace is bounded by four times the product of these norms by Cauchy and $\|Z\|_{\rm op}\le2\|Z\|_\tau$, and a two-factor trace by the product. The second-derivative product rule therefore bounds the first trace by $64(\alpha+\beta)^2a_Xa_Y$, the squared trace by $16(\alpha+\beta)^2a_Xa_Y$, and the last trace by $4(\alpha+\beta)^2\sqrt{a_Xa_Y}$. As $a_X,a_Y\ge1$, Taylor with $(\alpha+\beta)^2\le2(\alpha^2+\beta^2)$ gives
$$
 F(1)\ge F(0)-70.28(\alpha^2+\beta^2)a_Xa_Y .
$$
Independence gives the stronger debit. Since $a_X=1+r^2+(|v_+|^2+|v_-|^2)/2\le2(1+r^2)$ it is bounded by $562.24wh$. At finite price all integrals exist by 199. The diagonal bound (1) of 199 applies to the aligned law with the same $x,w,u,m$. All terms involving the conditional mean must travel inside F. The cross estimate of 199 §1 applies to arbitrary conditionals, so summing it and replacing the atomic diagonal gives (1) above. If the two sufficient conditions hold, equality forces every positive-mass h to vanish by $562.24<563$. The remaining diagonal reserves vanish and equality follows exactly as in 199 §1, including exclusion of nonatomic residual labels by the support argument.

## 2. Eliminate the center search

There is a finite matrix test for arbitrary orientations. For each ordered first-plane projector P put $Q=2P-I$, $M=E[(1+r^2)Q]$, and let $\lambda_1\ge\lambda_2$ be its two highest eigenvalues. Use
$$
 \delta=w-(\lambda_1+\lambda_2)/2.
$$
With the center projector C, $1-\tau(Q(2C-I))$ is the sum of the two squared principal sines. Its weighted mean is minimized at the top eigenspace of M, with value exactly $\delta$, since $\operatorname{tr} M=0$ and the diagonal of C in an eigenbasis lies in $[0,1]$ and sums to two. Thus $h\le(\pi^2/4)\delta$ there by the sine chord bound. In (1) we may substitute **$1390w\delta$** for the debit using $562.24\pi^2/4<1390$ (even $\pi<22/7$ suffices). No angles need be evaluated. This is a necessary dispersion restriction on every cheaper candidate for every assignment into five groups, even when exact sign-plane collision is zero. It does not provide an algorithm to find a favorable labeling. Given ordered spectral data, fixed labels and finitely many groups it uses one linear pass and one fixed-size eigensystem per group. Bit and measurement costs depend on the representation and required separation.

## 3. A sharp native obstruction for a fixed source

On ten calibrated W shapes, the full kernel is $.14+8\,1_{X=Y}$ by the same-axis and orthogonal products in 177. For N equally probable records and a deterministic encoder with ten output counts $n_i$, the independent price is $.14+8\sum n_i^2/N^2$. Transferring one record from a count at least two higher than another strictly lowers the sum. Hence the exact minimum gap over $.94$ is $8r(10-r)/(10N^2)$, $r=N\bmod 10$. Fixed-length fair bits cannot attain zero gap. For N=32 the minimum is **$1/80$**. A supplied stream of independent such records permits exact uniform output by rejecting two records and dividing the other thirty equally, at mean cost $16/15$ records. This changes the fixed-cost assumption.

[Replay](native.py) checks the original 32-token dictionary and builds the [175 comparison bank](../../coherence27/balanced/Six.obl) through its 112 charged productions. The five live comparisons give every five-bit record twice among 64 live grades. Use bit five for sign. Select the fifth axis for bits three and four both zero, otherwise use the first two bits as an address on the first four axes. This attains counts $4,4,3,3,3,3,3,3,3,3$. Nine native force and coverage judgments are individually reversed as negative controls. The 32 dictionary tokens and the 32 observed records are distinct objects. Calibration, fair sampling and actual repeated draws are supplied. Reusing one draw would cost $407/50$. No occurrence or execution law follows. [Lean](Tube.lean) checks scalar costs, transfer and Taylor constants. The integration, matrix transport and eigenvalue argument are written proofs, conditional on 199's independently replayed diagonal certificate.
