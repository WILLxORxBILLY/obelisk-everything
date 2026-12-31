# 94 · One polynomial mark replaces the regular test

[Uniform spectral isolation, 51](../../hinge/width/README.md) · [Physical sign reduction, 72](../../consistency/charge/README.md) · [Exact transfer and marked packets, 93](../door/README.md) · [Joint price enclosures, 92](../adversary/README.md)

This is an alternative to Report 93. It uses the much more delicate isolation theorem 51 in exchange for **one finite test at each order n, on just $2n$ priced matrices and one probe**. One common row suffices. No cap count, comparison with individual copies of W or D, or classification of finite equality tables is needed inside the tests. The cost is a very small separation scale. An exact population below shows why simply imposing a mean moment at that scale is ineffective. Neither version is an unrestricted proof of optimality.

## 1. A degree-eight invariant

Use compact Z, $K,I,\delta,t$ from 93. Define
$$
 D(z)=\tau\!\left(\big((z-tI_{\rm mat})^2-(1-t^2)I_{\rm mat}\big)^2\right)
       +[(1-3t^2)(2-7t^2)]^2,\qquad \epsilon=10^{-1028}.
$$
Here D denotes a scalar, not the demicube law. It is continuous and zero on the two model spectra. It sees neither the orientations nor their probabilities. Those are tested by K.

**Separation lemma.** Every global minimizer other than the two model families, including any cheaper one, satisfies $\int D\,d\nu>\epsilon$.

Indeed, by 72 such a compact minimizer has no zero-trace mass. For a negative minimum deleting that mass and renormalizing would strictly improve it. For a zero minimum the zero-trace self contribution would be positive and the remaining part nonnegative. Return to the shape law $\mu$ of $X=z/t$ by weighting by $t^2$. Write $A=\int t^2d\nu$. By 72, $L\ge (7/800) (1/A)^2$ so $A\ge\sqrt{7/752}>1/11$ when $L\le .94$.

Write the ordered eigenvalue groups of z as $t+r\pm p,t-r\pm q$. Thus $r\ge t$, $0\le p\le r+t$, $0\le q\le r-t$. Put $s=(p^2+q^2)/2$, so $1=t^2+r^2+s\le 2(t^2+r^2)\le4r^2$. The first term of D is $(p^2-q^2)^2/4+2r^2(p^2+q^2)\ge s$. Write $u=1-3t^2,\ v=2-7t^2,\ e=uv$. Since $7u-3v=1$, $\min(|u|,|v|)\le10|e|$. For $J=[\sqrt2,\sqrt{5/2}]$, put $d=\operatorname{dist}(r,tJ)$. Taking the closer bound from the two endpoints and factoring the difference of squares gives
$$
 d\le\frac{\min(|u|,|v|/2)+s}{r}\le2(10|e|+s),\qquad
 d^2+s\le800(e^2+s)\le800D.
$$
Thus the clipped mean squared deviation $b_J$ in 51 satisfies $A b_J\le800\int D d\nu$. If the asserted separation failed, $b_J\le8800\epsilon<10^{-1024}$. Report 51 implies $L\ge.94+10^{-515}d_2(\mu)^4$, where $d_2$ is distance to the compact union of the two model orbits. This contradicts the choice of minimizer. Only this implication invokes 51.

## 2. One finite decision sequence

Let $\beta$ be the minimum I on compact laws with one additional $y\in Z$ and
$$
 D(y)\ge\epsilon,\qquad D(z)\le D(y)\ \ (z\in\operatorname{supp}\nu),\qquad
 K(y,\nu)\le0,\qquad K\text{ PSD on zero-sum masses on }\operatorname{supp}\nu\cup\{y\}. \tag{1}
$$
The probe has no assigned weight. The feasible set is compact by the support argument in 93. Orthogonal pure rays give feasibility. Let $b_n$ be the minimum with these same conditions on at most $2n$ priced points, arbitrary weights. Product roots, including any multiplicities, can be encoded exactly. These are finite algebraic questions over the rationals. The key implications are
$$
 \boxed{ b_n-68/(25n)\le\beta\le b_n },\qquad
 \begin{array}{rl}
 \delta<0 &\Longleftrightarrow\ \exists n:\ b_n<0,\\
 \text{W and demicube alone minimize} &\Longleftrightarrow\ \exists n:\ b_n>68/(25n),\\
 \text{a third optimum at zero} &\Longleftrightarrow\ \forall n:\ 0\le b_n\le68/(25n).
 \end{array}
$$
For the bracket apply 93 §4 with the entire probability as the sampled part, preserving the mean row exactly. Each packet remains on the same closed support, so the upper constraint on D persists. For the sign equivalences any offending global minimizer admits y maximizing D on its support, and the first variation supplies its row. Thus in that case $\beta=\delta$. If the two known families alone minimize, continuity and compactness give $\beta>0$ since 34 excludes every probe with positive D from their rows. This proves all three statements. For lower certificates one can replace the objective by the 92 lower estimate at increasing depth without changing feasibility. It converges uniformly on Z, so eventual strict positivity is still equivalent.

## 3. A concrete obstruction to testing just the mean

Replace (1) by $\int D\,d\nu\ge\epsilon$ and the support condition on the priced points alone. The same bracket and sign alternatives hold using packets matching D instead of the row. **The uniform lower test in this variant cannot succeed at any $n\le2\cdot10^{1028}$**, even if the conjecture is true.

Take the compact W law and one pure shape $z=2P$ with P a line in the positive eigenspace of $\Gamma_1$. Give the pure shape mass $h=2\epsilon$ and the remaining probability to W. Here $D(z)=193/256$. All normalized shapes have positive trace and define actual physical populations after reweighting. The compact W block is $(8/9)(I_{\rm mat}-\mathbf1\mathbf1^\top/10)$. The cross vector a and self price d are
$$
 a_i=\frac{17}{75}(1+\sqrt2\,s_i)^2-\frac{47}{600},
 \quad s=(1,-1,0,\ldots,0),\qquad d=\frac{68}{25}-\frac{47}{800}.
$$
Indeed a rank-one product has just one possibly nonzero eigenvalue, and each other generator maps the positive eigenspace into the negative eigenspace by anticommutation. Hence with $m=\bar a=239/1000$,
$$
 d-2m-\tfrac98\|a-m\mathbf1\|^2=88853/100000>0.
$$
This is the Schur complement obtained by writing zero-sum masses as a centered vector on W, minus the pure mass spread uniformly over W, plus the pure mass. The support condition holds strictly. Yet
$$0<I=2h(1-h)m+h^2d<\epsilon .$$
For $n\ge6$ all eleven points fit, and $68/(25n)>\epsilon$ throughout the stated range. For $1\le n\le5$ retain only $2n-1$ W points uniformly in the W part. The price is at most $8/[9(2n-1)]+2h(68/25)<68/(25n)$, including the cross and pure terms. The mean constraint still holds. This obstruction is an actual iid population with **positive** excess, not a cheaper example.

By contrast (1) rejects the full eleven-point experiment immediately. A qualifying mark must have $D(y)\ge193/256$. For any compact y and any compact W point w, write $l=\|y-t_y\sqrt3\,w\|$. If $l<1/100$, then $|1-\sqrt3t_y|<1/100$, so $|1-3t_y^2|<.021$, $|2-7t_y^2|\le2$. Put $B=y-t_yI_{\rm mat}$ and $B_0=t_y(\sqrt3 w-I_{\rm mat})$. Then $\|B-B_0\|=l$, $\|B\|_{\rm op}\le3$, $\|B_0\|_{\rm op}\le1$, and $B_0^2$ is scalar. The distance of $B^2$ to scalars is at most $4l$. Thus $D(y)<.04^2+.042^2<193/256$. Every qualifying mark therefore has $K(y,W)\ge1/6{,}000{,}000$ by 34, which the pure component of mass h cannot cancel even at $K(y,z)=-.235$. This distinguishes a support row from an averaged penalty on exactly the same law.

[Symbolic check](check.py) · [independent reconstruction of the 121 products](replay.py) · [Lean controls](Scalar.lean) · [generator output](check.log) · [replay](replay.log) · [axioms](lean.log). The analytical dependence on 51 is separate from Report 93. No finite value of $b_n$ resolving the crossing has been certified.
