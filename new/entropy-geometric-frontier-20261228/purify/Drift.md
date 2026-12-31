# The exact value of a reference comparison

[Original challenge](../sync/Reference.md) · [Formal upper bounds](lean/Lean.md) · [Probe test](Probes.md) · [Integer construction](Counts.md)

## 1. Three two-entry comparisons

Fix one old record. In coordinates with axial plus the more likely sign, let $p+q=1$, $\beta=p-q\ge0$, $g=\sqrt{pq}$. The old joint table $\psi$ has amplitude $\sqrt p,\sqrt q$ on $00,11$ and zero on $01,10$. Equivalently the two occupied blocks may be vectors of these lengths in larger spaces. Fix transverse gain $v=c^2$ with $0\le c\le 2g$. Take children whose system means are the old axial mean with transverse component $c$ along their own unit directions, averaging back to the old vector.

For a real plane and a fair split, reverse both signs of the off-diagonal entries on the negative branch, so the two transverse readings align. Write $A,B,C,D$ for the four columns of amplitudes in positions $00,01,10,11$, including all alternatives and their square-root weights. With a general real question bank, split the columns by the old axial question on the system and a matching binary question on the reference. A perpendicular involution exchanges only the system signs isometrically. Use this exchange for the cross terms within each reference sign. Averaging the four intensities gives
$$
          p-x,\qquad x,\qquad y,\qquad q-y .
$$
The new reference plus probability is $p+y-x$. The system plus probability remains $p$. Let $f$ be the pooled squared overlap with the old joint vector. Two applications of the pooled two-input inequality and one more on the matching blocks give
$$
 \begin{aligned}
 c&\le2\left(\sqrt{(p-x)y}+\sqrt{x(q-y)}\right),\\
 f&\le\left(\sqrt{p(p-x)}+\sqrt{q(q-y)}\right)^2 .
 \end{aligned} \tag{1}
$$
In the scalar case these compare $AC,BD,AD$. In larger blocks first project the matching entries onto the two old directions, which cannot increase their norms. In [Lean](lean/Lean.md) the two off-diagonal columns are named in the opposite order. If all old reference probabilities are restored then $x=y$. Only the one reference question enters. No knowledge of the dynamics between the two tables is used.

All the estimates are tight. For a given $x,y$ attaining the first equality, take the two equally weighted tables
$$
 \begin{pmatrix}
 \sqrt{p-x}&\pm\sqrt x\\
 \pm\sqrt y&\sqrt{q-y}
 \end{pmatrix}.
$$
They restore the system table on average. When $x=y$ they restore the full reference table too. This is an actual construction over real amounts. Finite integer counts require a separate test.

## 2. A sharp interpolation, including a one-sided test

Allow a declared error $\epsilon\ge0$ on a single reading, imposing only
$$
              y-x\le\epsilon.
$$
There is no restriction on a decrease of the reference plus probability. These tolerances describe alternative joint tables. They need not be attainable by touching the system alone. Write
$$
 \theta=\arcsin(c/(2g)),\quad
 \alpha_0=\operatorname{atan2}(\sqrt q\sin\theta,\sqrt p+\sqrt q\cos\theta),\quad
 \alpha_f=\operatorname{atan2}(q\sin\theta,p+q\cos\theta).
$$
For $0\le\alpha\le\theta$ put
$$
 x(\alpha)=p\sin^2\alpha,\quad y(\alpha)=q\sin^2(\theta-\alpha),
 \quad H(\alpha)=[p\cos\alpha+q\cos(\theta-\alpha)]^2 .
$$
Then the exact ceiling is $H(\alpha_f)$ if $\epsilon\ge y(\alpha_f)-x(\alpha_f)$. Otherwise it is $H(\alpha)$ at the unique root $y(\alpha)-x(\alpha)=\epsilon$ in $[\alpha_f,\alpha_0]$.

**Proof.** Parameterize any feasible pair by $x=p\sin^2\alpha$, $y=q\sin^2\gamma$ with both angles in the first quadrant. The first line of (1) says $\sin(\alpha+\gamma)\ge\sin\theta$. For $\alpha\le\theta$ lowering $\gamma$ to $\theta-\alpha$ retains feasibility, decreases reference drift and improves or preserves the score. For $\alpha>\theta$ the pair $(\theta,0)$ dominates. On this boundary $y-x$ is strictly decreasing for $\theta>0$, with zero at $\alpha_0$. The positive square root of $H$ is proportional to $\cos(\alpha-\alpha_f)$. As $\alpha_f\le\alpha_0$, the maximizer is as stated. The tables above attain it. Zero gain gives return one. If $q=0$ only zero gain is feasible.

**Sharpness of the premise.** For $p>q>0$ and $c>0$, even an arbitrarily small allowed positive drift increases the optimum strictly. Preventing movement in just that direction is sufficient for the original transverse bound. At $p=q$ or $c=0$ the extra comparison has no value. This characterizes precisely the least restriction among the one-sided tolerances just studied. Other bank restrictions can independently exclude the optimizing tables.

## 3. The missing amount is a product

Put $l=\sqrt{4pq-v}$. At zero permitted increase, $x=y=x_*=v/[4(1+l)]$. Indeed, at equal leakages put $z=\sqrt{(p-x)(q-x)}-x$. Squaring (1) gives $v\le4x(1+2z)=4pq-4z^2$. Thus $2z\le l$ and $x\ge x_*$. The lesser root at equality gives $2z=l$. Consequently
$$
 \begin{aligned}
 f_{\parallel}&=H(\alpha_f)=p^2+q^2+g l,\\
 f_{\perp}&=H(\alpha_0)=p^2+q^2-x_*+2g(x_*+l/2),\\
 f_{\parallel}-f_{\perp}&=(1-2g)x_*=(\sqrt p-\sqrt q)^2 x_* .
 \end{aligned}
$$
The advantage of moving the reference is precisely the least wrong-sign intensity in one off-diagonal block multiplied by the squared mismatch of the old amplitudes. In particular a temporal restriction on the reference can have a strict price even though the local conditional tables are identical throughout the curve.

The unconstrained value is the same as the free bound from Report 31. Here a transverse pair reaches it by moving the reference. A diameter split reaches it without that movement. These are distinct preparations.

At the counted coordinates $\beta=6/7,\ v=4/147$ the leak is $(1-\sqrt{5/21})/112$. The entire advantage becomes available when the reference plus probability is allowed to increase by approximately $0.005871929274$. The area and the local entropy of the transverse pair do not change as one moves along this curve. The single comparison is a statement about a pooled frequency or intensity. Inferring it from a finite number of sampled replies requires an additional statistical contract.
