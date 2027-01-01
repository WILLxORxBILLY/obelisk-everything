# 160 · No invisible outliers, the sharp 26-site threshold and a second-order secant law

[Second-order theorem 159](README.md) · [Simultaneous contact expansion 156a](../slope/Localization.md) · [Global versus local multipliers 152](../../frontier24/primary/README.md)

Use C1 and exactly the problem and notation of 159. The conclusions here about **all support points** concern actual minimizers. Write $\gamma=128725/781488$, $H=(75/67)(1,1,1,0,0)$, $d=-\sqrt2 H$. After alignment and a choice of preferred axes and signs as in 159, for every sufficiently small $\delta>0$ the following hold.

* Every minimizer has trace one almost surely. Its **whole support** in trace-four units lies within $o(p)$ of
$$
 I+\Gamma(v_i+p d)\quad(10),\qquad
 I+\Gamma(\sqrt2\epsilon+3p d)\quad(16),
 \quad \epsilon_1+\epsilon_2+\epsilon_3>0.
$$
Every one of the 26 neighborhoods is occupied. The error is uniform over minimizers after best alignment. In particular, unbounded tails, additional isolated points far from these moving sites, and any support on just 25 points are impossible here. This does not prove the absence of smaller clouds inside the 26 neighborhoods.
* Twenty-six is the **minimum support cap for second-order attainment**. The cap is sufficient for $o(\delta^2)$ value error. At cap 25 or smaller the liminf value excess divided by $\delta^2$ is strictly positive, possibly infinite.
* The population first-variation multiplier is unique for each minimizer and
$$
 k_{\rm loc}=1/36-2\gamma\delta+o(\delta).
$$
For every $0\le b<c\downarrow0$ (no lower bound on their separation),
$$
 J(B_0+c)-J(B_0+b)=-(c-b)/36+\gamma(c^2-b^2)+o(c^2-b^2).
$$
In particular this multiplier lies **below** $7/172$, where W has already lost the global price comparison to D. It does not certify global price optimality of the budget minimizer.

## 1. A test that sees every support point

By 159, $J>0$ here. Since S is nonnegative, the trace-square normalization of 159 would strictly improve S at no greater T if $M>1$. Thus $M=1$ and $t=1$ almost surely. Split the law into $\mu=(1-p)\rho+p\zeta$ with fixed-small-ball core and exterior conditionals. Vary the exterior fraction in both directions. The T derivative is twice the difference of conditional potentials
$$
 2\big[T(\mu,\zeta)-T(\mu,\rho)\big]\to 9/10.
$$
Here and below a bilinear notation denotes the cross integral. The S derivative tends to $-2S_0<0$, so the budget is active. By (1) in 159 the C derivative is $O(p)$. Indeed core self has gap $O(p^2)$, exterior self is bounded, and on cross pairs the absolute gap averages $O(p)$ by 156a near contacts and the weighted exterior distance bound away from them.

Set $\alpha=-C'/T'$ for this variation and $k_{\rm loc}=1/36+5\alpha/288$. For every admissible trace-four Y,
$$
 G(Y)=(C+\alpha T)(\mu,Y)-(C+\alpha T)(\mu,\mu)\ge0. \tag{1}
$$
To prove it, mix in a small positive fraction of Y while adjusting the old exterior fraction to keep T fixed. The implicit function theorem applies to this quadratic mixture with nonzero derivative in the adjustable variable. Nonnegative first-order cost gives (1). Integrating yields zero, hence equality on the **entire support** by continuity (dominated on bounded Y by the finite second moment). Any multiplier with this property must give zero derivative on the two-sided variation, proving uniqueness.

Since $\alpha=O(p)$, (1) first confines the support to $O(p)$ of the original 42 sites. Indeed the core potential has the linear lower bound minus $O(p)$ near each contact proved in 159 §1. Away from them the gap is at least a positive constant times $1+\|Y\|^2$ after homogeneous normalization. The exterior C is nonnegative and $|\alpha|T(\mu,Y)=O(p)(1+\|Y\|^2)$. The subtracted constant is $9/10+O(p)$. These estimates are uniform, even for a point of arbitrarily small mass.

## 2. Resolve all 42 neighborhoods

Take any subsequence and align as in 159. At the core, the conditional displacements equal $p\Gamma(d)+o_{L^1}(p)$ by the variance estimate and equality in (2)–(3) there. No bivector velocity survives. Now all displacements on the support are $O(p)$ and the homogeneous first-order formulas of 156a are uniform. For a base site Y at a word or cube write $j=1$ or 3 respectively. Test the bounded perturbation $Y+p(j\Gamma(d)+U)$ with U traceless. On every matching row with inverse word $G_i=X_i^{-1}$ and projection $P_i$ in 156a,
$$
 P_i(\Gamma(d)+G_i\Gamma(d)G_i)P_i=0
$$
since the inner matrix is $2(v_i\cdot d)G_i$. Therefore the extra first derivative as U is turned on is just the **fixed W** directional function $D_Y(U)$ of 156a. It dominates $c\|U\|$. This uses the determinant derivative's linearity, smoothness at the word self pair and zero compression at the translated contact. Replacing actual core velocities by their limit costs $o(1)$ in the first-order coefficient by Lipschitz continuity of compression. On the exterior part continuity on the now bounded set suffices.

Pass to a further subsequence with $\alpha/p\to A_*$. For a word the resulting limit of $G/p$ is $D_Y(U)$. Indeed the translated determinant and self excess give $(1/5+8/10)v_i\cdot d$, canceled by $8w_i=-v_i\cdot d$. The translated orthogonal compressions vanish. The exterior interaction is a at leading order and the word T potential equals $B_0$. For a cube site with $y=\sqrt2\epsilon$, the limit is
$$
 D_Y(U)+\tfrac35 y\cdot d+36/5+40\pi_\epsilon+(9/20)A_* . \tag{2}
$$
The second term is the translated cross derivative in 159. The last terms use the actual cube diagonal probability and $9/16-B_0$. The mean C gap is $O(p^2)$.

For any active cube label there are support points, with bounded scaled displacements. Test also the admissible point $U=0$. By (1), the constant in (2) is nonnegative. Equality at support points forces it to be zero and their limiting U to vanish. Since the selected probabilities satisfy $40\pi_\epsilon=(6/5)(t+\epsilon\cdot H)_+$ with $t=325/804$, this gives
$$
 A_*=-\tfrac{20}9(36/5+6t/5).
$$
Each inactive constant is at least $(6/5)(75/67-325/804)=115/134>0$. Thus even points of vanishing mass are excluded. At the words $D_Y$ alone forces $U\to0$. The subsequence argument proves the uniform assertion by contradiction, and $p\sim10\delta/9$ gives the stated multiplier expansion. For the support cap, 159 already forces the 26 occupied disjoint neighborhoods on every $o(\delta^2)$-optimal sequence. If the cap-25 liminf were zero, such a sequence would exist. The matching 26-site paths in 159 prove sufficiency.

## 3. Secants at arbitrary separation

J is continuous here by compactness from below and the two-sided mixture construction from above in value, including right continuity at $B_0$ by 159. At every interior budget the mixture yields a differentiable feasible upper curve in budget that touches J and has slope $-k_{\rm loc}$. Given $\varepsilon>0$, for all sufficiently small $u>0$ every such slope lies between $-1/36+2(\gamma\pm\varepsilon)u$ with the smaller endpoint first. Subtract the upper comparison parabola. The resulting continuous function has upper right derivative at most zero, so is nonincreasing. For the lower parabola apply the same argument in reversed time using the left-hand upper curve. For completeness, a continuous function with upper right derivative at most zero cannot increase on a compact interval. Subtract a small positive linear function preserving the increase, then a minimum occurs before the right endpoint, contradicting the strictly negative upper right derivative. Apply on closed interior intervals first and use continuity at zero. This sandwiches the secant residual by $\varepsilon(c^2-b^2)$ and proves the claim.

The first-variation test is an infinitesimal feasibility statement on laws. It gives neither a physical time evolution nor an instruction for sampling a source.
