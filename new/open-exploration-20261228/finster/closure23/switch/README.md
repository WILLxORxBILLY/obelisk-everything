# 147 · Exact information cost of attaining the two-phase price

[The six frames and F18](../../frames/README.md) · [26 rays](../../structure/probes/README.md) · [Actual balanced products](../../support/codes/README.md) · [The true endpoint](../phase/README.md) · [All ordered entries](table.csv)

**Observation model.** Fix the original aligned star. Use the ten trace-four shapes on $u=\pm\sqrt2 e_i$ and the sixteen on $u=\epsilon/\sqrt2$ with even parity of minus signs. A shape is $I+u\cdot\Gamma$ in the five anticommuting generators. Divide by four for physical prices. Let Z be a shared variable and make two conditionally independent draws from the **same** conditional probability on these 26 points, with arbitrary conditional weights. Z may carry a record. No assertion about physical access to Z is needed. Let $r=\Pr(W\mid Z)$ be the conditional probability of the first carrier, $p=E r$, and $d=E[r(1-r)]$. The site itself determines its carrier. Price here means the mean pair reading in L units at $k_*$; it is the original population functional only when the trials really follow its independent-product rule.

## A sharp cost identity allowing site bias

Write x,y for the two blocks of conditional masses, of totals r and $1-r$, and X,Y for their centered parts obtained by subtracting uniform masses of those totals. Set $B_{(i,s),\epsilon}=s\epsilon_i$. Then
$$
 L-.94=\frac{26}{25}d+E\left[8\|X\|^2+10\|Y\|^2+\frac52 X^T B Y\right]. \tag{1}
$$
Indeed the two diagonal blocks are $.14J+8I$ and $.315J+10I$. Each cross price is $.21+2.5\,1_{s=\epsilon_i}=1.46+1.25B$. Both row and column sums of B vanish. On the five antisymmetric row pairs $BB^T$ has eigenvalue 32, and it vanishes on their complement, by orthogonality of the sign columns. Thus the least eigenvalue of the bracket on centered masses is $9-\sqrt{51}>0$, attained on a singular-vector pair with a suitable ratio. At any interior r small such displacements preserve positivity. Conditional bias cannot pay for switching. Equality at $.94$ requires selecting exactly W or exactly D given Z, with uniform sites in each. Under independent draws at fixed p the sharp excess is $26p(1-p)/25$.

## Two different information budgets

For $0<p<1$ and an allowed excess e between 0 and $26p(1-p)/25$, put $d_0=25e/26$, $a=(1-\sqrt{1-4d_0})/2$. With binary entropy H in bits the sharp minimum of the shared information between Z and a single site A is
$$
 I(Z;A)_{\min}=H(p)-H(a).
$$
Indeed retention of the carrier by A gives $I(Z;A)\ge H(p)-E H(r)$. As a function of $v=r(1-r)$ the entropy is increasing and strictly concave. For example with $s^2=1-4v$ it equals
$$
 1-\frac1{\log 2}\sum_{j\ge1}\frac{(1-4v)^j}{2j(2j-1)} .
$$
Integrate the power series for the derivative in s and extend by continuity at the endpoints. Jensen and (1) prove the bound. Use only the two posteriors $a,1-a$, mixing them to give p and drawing uniform sites within the carrier, to attain it. At $a=1/2$ take the constant posterior. At zero excess a carrier choice of entropy $H(p)$ is necessary and sufficient. This does not price constructing a sample or enacting a turn.

For the two sites A and A′ themselves the sharp minimum $I(A;A')$ is the mutual information of the binary table
$$
 \begin{pmatrix}p-d_0&d_0\\d_0&1-p-d_0\end{pmatrix}.
$$
Projection to the two carriers gives this table with d in place of $d_0$. Its mutual information is decreasing to zero since the derivative in d is $\log_2[d^2/((p-d)(1-p-d))]$. The same construction attains both minima. For $p=0,1$ the minima are zero at the attained price.

## Exactly what transport implements

Start at the distinguished frame, take N independent uniform F18 actors including zero, with N independent of the actors. Use the **declared** reading “returned to that frame” to choose W, otherwise D, and fresh uniform sites in the selected block. From the transition $(10I+J)/16$, its return probability at count n is $z_n=(1+5(5/8)^n)/6$. Write $p=E z_N$. Independent histories with independent counts give $d=p(1-p)$. Sharing just N and using fresh actors gives $d=p(1-p)-\operatorname{Var}(z_N)$. Retaining the actual return bit gives $d=0$. With finite N the second reduction is strict precisely for a nonconstant count and reaches zero d only for $N=0$ almost surely. Revealing the count after drawing has no such effect on unconditional price.

More sharply, for fixed p strictly between $1/6$ and 1, choose neighboring levels $b=z_{j+1}\le p\le z_j=c$. For the shared-count experiment
$$
 (1-p)/6 < d\le p(1-b-c)+bc.
$$
Indeed $(z-b)(z-c)\ge0$ on the levels, with equality exactly on the indicated pair. The lower endpoint uses $(z-1/6)(1-z)\ge0$ and is approached by mixing count zero with a count tending to infinity. It cannot be attained with finite counts. Thus the exact excess in (1) identifies a second count moment under this protocol. Tested values are in [counts.csv](counts.csv). This is a supplied map between experiments. Neither the sign, the choice of spectra nor the source of independent draws follows from the frame permutation.

## General endpoint consequence and scope

For any distinct actual phase P of 142 tied with W at the true endpoint, fix the two conditional site laws W and P. If only the conditional coin r varies, replace $26/25$ in physical excess units by twice the physical cross price minus twice the endpoint value. This coefficient is strictly positive. At $k_*$ use strict insertion of W against every non-W site by 34. P cannot live wholly on the ten W points since their same-block table forces uniformity at equality. At U first variation against P is nonnegative relative to the word line. Interpolate, using $\lambda<U$. At $\lambda$ the two within-phase prices agree, giving the coin identity. The information conclusion then holds for the **recorded phase label**. A general pair of optimizers may overlap, so a site alone need not report the label. The stronger assertion allowing arbitrary within-phase biases above uses the actual aligned 26-point table.

[Arithmetic](check.py) · [Independent coordinate replay](replay.py) · [Native comparison](Signs.obl) · [Native runner](native.py) · [Lean](Bias.lean). Native inputs supply the two signs on each of 160 cross pairs. XOR detects mismatch. Neither sign alone determines the opening. The runtime does not authenticate the sign sources or compute eigenvalues.
