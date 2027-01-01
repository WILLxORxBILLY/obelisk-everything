# 142 · The lower transition is attained and discontinuous

[Reduction, 15](../../support/mixed/README.md) · [W and D](../../support/README.md) · [Compactification, 72](../../consistency/charge/README.md) · [Isolation, 51](../../hinge/width/README.md) · [Local margins](../../cells/README.md) · [Exterior margins, 120](../../closure20/extend/README.md) · [Certified interval, 139](../../contact22/transfer/README.md) · [Scalar checks](Jump.lean)

Let $F(k)=\inf(S+kT)$ in the unrestricted problem of 139. Take independent draws from one Borel probability on Hermitian four by four matrices with at most two eigenvalues of each strict sign and integrable trace of mean one. Use the moduli $r_i$ of product eigenvalues with algebraic multiplicity, $s=\sum r_i$, $T=E s^2$ and $S=E(\sum r_i^2-s^2/4)$. Put $k_*=7/172,\ U=1/8,\ B=U-2^{-26}$. Let $\lambda$ be the first multiplier in $[k_*,U]$ at which the uniform ten words W minimize. Write $T_W=9/80$.

**Theorem.** $k_*\le\lambda<B$. At $\lambda$ a second unrestricted probability actually minimizes alongside W. Every minimizer has trace one almost surely. Every minimizer other than W up to common unitary has
$$
 T-T_W>10^{-1033}.
$$
In particular $F'_+(\lambda)=T_W$ and $F'_-(\lambda)>T_W+10^{-1033}$. If $\lambda=k_*$ then $F'_-(\lambda)\ge23/128$. For every $T_W<b\le T_W+10^{-1033}$ the constrained infimum at $T\le b$ **strictly exceeds** $F(\lambda)-\lambda b$. This is a gap even to the best multiplier bound. The width estimate is deliberately conservative.

The sixteen signs D and W tie at $47/2752$ for $k_*$. They either both minimize, or neither minimizes. In the latter case the new phase at $\lambda$ necessarily has a different spectrum law from both and strictly beats them at $k_*$. The proof neither decides this alternative nor presumes the identity or finiteness of the new phase.

## Compact prices and existence

Use $\tau=\operatorname{tr}/4$, compact shapes $\tau(z^2)=1,\ t=\tau z\ge0$ with the same inertia, and $P_k=\sum r_i^2-(1/4-k)s^2$. On a probability q there write
$$
 A=E_q t^2,\quad I_k(q)=E_{q^2}P_k-\tfrac{16}5(1+9k)A^2,\quad \Delta(q)=E_{q^2}s^2-\tfrac{144}5 A^2 .
$$
For $t>0$ almost surely, the trace-four shape law $\mu$ puts weight $t^2dq/A$ at $X=z/t$. Actual matrices are $X/4$. Thus $I_k=256A^2(S+kT-(1+9k)/80)$ and $\Delta=256A^2(T-T_W)$. Conversely tilt the shape law by $\tau(X^2)$ and normalize. This moment is finite at any finite price for $k>0$. Indeed $s\ge|\operatorname{tr}(XY)|$ and the second moment matrix in real dimension 16 gives $E P_k(X,Y)\ge k(E\tau(X^2))^2$ by truncation. For compact q the same estimate gives $E P_k\ge k$. Also $0\le s\le4$ by triangularization and Hilbert–Schmidt Cauchy. Inertia gives $t^2\le1/2$.

For an original trial set $m=E(\operatorname{tr}x)_+^2\ge1$. On its positive part, normalize each x to trace one and weight by trace squared divided by m. The resulting $S,T$ are bounded individually by the original values divided by $m^2$. Finiteness of m follows by truncating first and applying the preceding rank bound. Equality of the optimal positive price forces $m=1$, hence constant trace one. Thus minimize $E P_k/(256A^2)$ on compact probabilities with $A>0$. A bounded price keeps A uniformly away from zero locally in $k>0$. The kernel is jointly continuous including repeated roots. A minimizing weak limit exists and has no mass at $t=0$, since deleting such mass leaves the quotient denominator unchanged before renormalization and removes at least k times the square of that mass from the numerator. These arguments also show that every sequence approaching the optimum at fixed or converging positive k has, after reduction and subselection, convergent S and T to those of a genuine optimizer. Indeed the infimum is finite and concave hence continuous there, $m\to1$ and both nonnegative discarded contributions tend to zero since k stays positive.

## A one-sided quantitative separation

At U the [kernel comparison](../../closure20/audit/README.md) yields the following linear estimate for every q as above. Write the spectrum of X as $1+R\pm p,1-R\pm q_0$ in sorted sign groups padded by zeros. Set
$$
 b_W=\int\min\{1,(R-\sqrt2)^2+(p^2+q_0^2)/2\}\,d\mu .
$$
We claim $I_U\ge2^{-26}A b_W$. In [ordered coordinates](../../geometry/README.md) put $Y=4(1-t^2)$ and write $z/\sqrt Y=wI/2+X_0$, $w=2t/\sqrt Y$, with traceless part of ordinary Hilbert–Schmidt norm one. Denote its eigenvalues by $h/2\pm s_0,-h/2\pm k_0$ and set $z_0=s_0+k_0,d=s_0-k_0,\xi=hz_0$. Thus $h^2+z_0^2+d^2=1,\ h\ge z_0\ge|d|$ and $h^2\ge1/3$. Write $\rho=\max(|w-1/\sqrt2|,\xi)\le1$. The unshifted normalized pair slack above the PSD comparison is at least $2^{-24}\max(\rho,\rho')^2$. Outside the delegated region this is the floor in 120 before shifting. Inside it follows from the two $2^{-17}$ quadratic strip bounds and the central $1/64$ bound in the contact proof, including the negative pole. Integrate against $Ydq$ twice, keeping the first site's square and using $E Y\ge2$. The PSD part above baseline has nonnegative integral.

Now $a=1/w^2=Y/(4t^2)$, $R=h/w,\ p=2s_0/w,\ q_0=2k_0/w$. Hence the unclipped integrand equals
$$
 a[(h-\sqrt2w)^2+z_0^2+d^2]\le a[4(w-1/\sqrt2)^2+3(z_0^2+d^2)]\le22a\rho^2\le32a\rho^2 .
$$
Here $(1-h)^2\le1-h^2$ and $z_0^2\le3\xi^2$. It follows that $A b_W\le8E Y\rho^2$, as claimed.

Take any non-W trace-one trial at or below the word line for some $k\in[k_*,U)$. Uniqueness at U forces $T>T_W$ and hence price at or below W at $k_*$. By 51 it has $b_W>10^{-1024}$, since otherwise $b_{I_-}\le b_W$ would force W or D, and D itself has $b_W>1/100$. Consequently
$$
 T-T_W\ \ge\ \frac{2^{-26} b_W}{256 A(U-k_*)}>10^{-1033}.
$$
This estimate also applies to defeating sequences, independently of how close their prices get to W. At a tie above $k_*$ both spectral distances of Report 51 must exceed its threshold.

## The kink and the budget gap

The winning set in $[k_*,U]$ is a closed interval containing $[B,U]$ by affine comparison. D beats W below $k_*$. Strict uniqueness holds from just above $\lambda$ through U by interpolation. If $\lambda=k_*$ take D. Otherwise approach $\lambda$ from below with actual minimizers. Compactness as above gives an optimizer at the endpoint, and the displayed estimate has a constant strictly larger than $10^{-1033}$ even after taking limits. This rules out $\lambda=B$ by 139. The one-sided slopes are the minimum and maximum T among the optimizers. Testing an optimizer gives one inequality, and testing minimizers at nearby multipliers against the endpoint and taking compact subsequences gives the reverse. This proves the derivative assertions.

For the stated b the supporting line at $\lambda$ maximizes $F(k)-kb$ over $k\ge0$, directly by testing the two attaining laws on opposite sides. Equality in the budget infimum, even along a sequence, would force $T\to b$ and convergence of price at $\lambda$ to its optimum. Compactness would give a minimizing law with $T=b$, impossible. Randomly choosing a whole experiment once for both draws would interpolate the two lines. Mixing the underlying populations and drawing independently also prices their cross interactions. The budget gap proves these two procedures have different attainable boundaries without imposing any new observation or execution rule.
