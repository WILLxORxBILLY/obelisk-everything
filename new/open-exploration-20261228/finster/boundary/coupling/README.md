# 35 · Paying for the mixed spectrum with one pair of moments

[Four roots](../../support/rank/README.md) · [Cubic proof, Report 30](../../descent/interleaved/README.md) · [Ordered flags](../../descent/flags/README.md) · [Unrestricted insertion](../probe/README.md) · [Primary verifier](check.py) · [Independent verifier](replay.py) · [Lean controls](Coupling.lean)

## 1. A quantitative alternative on the full cone

At the supplied $\kappa=7/172$ use $L=64(S+\kappa T)/(1+4\kappa)$, so $c_*=47/50$ at W and D. Allow **any admissible probability law** with mean trace one. Use only the positive-trace points for the following expectations, weighted by their squared trace and renormalized to a probability. Divide each such matrix by one quarter of its trace to get a trace-four shape $X$. For the padded positive and negative groups write
$$
 1+R\pm p,\quad 1-R\pm q,\qquad R\ge1,\quad 0\le p\le R+1,\quad 0\le q\le R-1.
$$
Define
$$
 t=(p+q)/2,\quad s=(p-q)/2,\quad j=\min(t^2,1),\quad
 a=\operatorname{tr}(X^2)/4-1,\quad g=\sqrt{\det X},\quad G=\mathbb E g .
$$
Thus $j=1$ exactly on interleaving, $j=0$ on balanced spectra. We prove for finite price
$$
 \boxed{ L>19/50+(G-2)^2/40+\tfrac23\mathbb E j+\tfrac18\mathbb E[j(1-j)] . } \tag{1}
$$
The bound pays for cross interactions using the same two matrix moments across **all** strata. It requires neither stationarity nor any independence between variables on one draw. Two draws must be independent from one law. The scalar step is computer-assisted over a closed domain with analytic tails. The inequality is deliberately strongest near interleaving. At the balanced contacts the bound is too low to solve the global crossing.

In particular the interleaved class has $L>157/150$. Any law at or below $c_*$ must satisfy
$$
 \mathbb E j<21/25-3(G-2)^2/80-3\mathbb E[j(1-j)]/16 . \tag{2}
$$
Thus **more than 16%** of the weighted mass is outside interleaving and **more than $3/19$** has $t^2<399/400$. These conclusions hold also for the residual in §5.

## 2. Simultaneous symmetric powers

Work first on bounded trace-four shapes with one probability law. For a product $XY$, let Q and M be the means of the squared moduli and moduli, respectively, of its four eigenvalues, $w^2=g_Xg_Y$. Then
$$
 C=.86Q-.72M^2,\qquad F=C-.14w^2\ge0,\qquad L=\mathbb E C.
$$
Write $H=\operatorname{tr}(\mathrm{Sym}^3 X)$ and $D=24(1+a)+(29/2)\sqrt{e_2(X^2)}$ with $e_2$ the elementary symmetric quadratic. By [Report 30 §§1–2](../../descent/interleaved/README.md), including defective products, zero or nonreal roots,
$$
 \operatorname{tr}(\mathrm{Sym}^3(XY))-20w^3\le\sqrt{D_XD_Y} F .
$$
Also $\operatorname{tr}(\mathrm{Sym}^2(XY))\le 2Q+8M^2$ by triangularization. The [four-root inequality](../../support/rank/README.md) $4M^2\le3Q+w^2$ implies
$$
 [\operatorname{tr}(\mathrm{Sym}^2(XY))-10w^2]/25\le F .
$$
Assign each shape nonnegative functions $r,v$ subject to $20D r^2+v^2\le1$. Multiply the cubic inequality by $20r_Xr_Y$ and the quadratic by $v_Xv_Y$. By Cauchy–Schwarz the combined right side is at most F. Each expected matrix product trace is the squared Hilbert–Schmidt norm of the corresponding mean weighted Hermitian symmetric power. Bound it below by the square of its trace divided by dimension (20 and 10), using $\operatorname{tr}(\mathrm{Sym}^2 X)=10+2a$. This gives
$$
 L\ge .14G^2+(\mathbb E rH)^2+.016(\mathbb E v(a+5))^2
        -400(\mathbb E r g^{3/2})^2-.4(\mathbb E v g)^2 .
$$
Bound the two subtracted squares above by $G\mathbb E r^2g^2$ and $G\mathbb E v^2g$. Take tangents of the positive squares using common x,y and add $P(g-G)$ inside the expectation for a common P. Thus $L\ge\mathbb E B$, where
$$
 B=.14G^2-x^2-62.5y^2+P(g-G)+2xrH+2yv(a+5)-G(400g^2r^2+.4gv^2). \tag{3}
$$
Using distinct x,y chosen by stratum here would invalidate the proof. The local freedom lies in $r,v$.

## 3. A rational certificate for (3)

For $G\ge3$ already $.14G^2$ exceeds the right side of (1) by more than $10^{-6}$, by checking 3 and differentiating, with $j(1-j)\le1/4$. For $0\le G\le3$ interpolate x,y,P linearly on each interval in [supports.csv](supports.csv). Thus $0<x\le1$, $.02\le y\le.1$, $.075\le P\le.36$. Use the [Report 30 identities](../../descent/interleaved/README.md#3-split-geometry-and-two-scalar-budgets)
$$
 a=R^2+t^2+s^2,\quad g^2=(a-1-2t^2)^2-4(Rs-t)^2,\quad H=20+12a+8Rts,\quad
 e_2(X^2)=4a^2+104a+164+2g^2-8H .
$$
Since $a-1-2t^2=R^2-1-pq\ge0$, put $u=a-1-g-2j\ge0$. For $g\ge64$ take $r=v=0$. Then $B\ge.075\cdot61-1-.625$. For $g\le64,u\ge1024$ take $r=0,v=1/4$. Then $B\ge2\cdot1024\cdot.02/4-1.2\cdot64/16-1-.625-1.08$. Both exceed $19/50+2/3+1/32+1/10$.

For the compact box $0\le(g,j,u)\le(64,1,1024)$ write $h=t^2-j\ge0$. We have $2h\le u$ and
$$
 4(Rs-t)^2=(u-2h)(u-2h+2g),\qquad (j+h)(u-2h)\le m=ju+(u-2j)_+^2/8 .
$$
Since $Rts=t^2+t(Rs-t)$ we get $H\ge32+12g+32j+12u-4\sqrt{m(u+2g)}$. For any positive rationals Q and b (here Q is a certificate parameter), take
$$
 \widehat H=32+12g+32j+12u-2(Qm+(u+2g)/Q),\quad
 \widehat D=24(1+a)+\frac{29}{4b}(4a^2+104a+164+2g^2-8\widehat H+b^2).
$$
AM–GM gives $H\ge\widehat H,\ D\le\widehat D$. Separately in each coordinate $m$ is convex, so $\widehat H$ is concave and $\widehat D$ convex. For product interpolation weights $\lambda_i$ on the eight vertices of any rectangular box we therefore have
$$
 H\ge \sum_i\lambda_i\widehat H_i,\qquad D\le\sum_i\lambda_i\widehat D_i .
$$

Each row of the [ledger](ledger.csv) supplies $Q,b,D_0,v,R_*$ (columns Q,b,D,v,R), with $D_0>0$, $20D_0R_*^2+v^2\le1$, $v,R_*\ge0$. Set
$$
 r_i=R_*(3-\widehat D_i/D_0)/2,\qquad r=\sum_i\lambda_i r_i .
$$
All $r_i\ge0$ by the checks. Hence $0\le r\le R_*(3-D/D_0)/2\le R_*\sqrt{D_0/D}$ by the tangent inequality. This is a feasible local choice. On box boundaries take the first valid branch, giving a measurable prescription.

Subtract the pointwise target in (1) from B and replace H by the interpolated lower bound. All local terms are at most quadratic in the interpolation weights except the loss $-400G(gr)^2$. For two independent vertex draws i,k with probabilities $\lambda$ we have
$$
 gr=\mathbb E (g_i r_k+g_k r_i)/2 .
$$
Jensen allows subtraction of the mean of the squares instead. For every other local product use its symmetric polarization on i,k, e.g. $(r_i\widehat H_k+r_k\widehat H_i)/2$. The result is at most quadratic in the weights interpolating the **global** variables $G,x,y,P$. Polarize these independently on two interval endpoints in the same way. Thus the actual slack is bounded below by an average of $36\cdot3$ rational numbers per leaf.

Each path starts with the indicated G slab and full local box. Digits 0/1, 2/3, 4/5 and 6/7 take lower/upper halves of g,j,u and G respectively. [Primary replay](check.py) checks the prescribed bisections and direct polars. [Independent replay](replay.py) builds complete binary prefix trees, allows any consistent split dimension, and recovers polars by the quadratic identity $2q((x+y)/2)-(q(x)+q(y))/2$. Both reconstruct the exact minimum per leaf. The 1,774 leaves close all 191,592 tests with minimum greater than $0.000006306411$ ([coverage](coverage.csv), [primary log](check.log), [second log](replay.log)). Optional floating proposals in the generator play no part in acceptance.

## 4. Arbitrary measures and ordered flags

For finite L, applying the determinant lower bound on increasing bounded restrictions shows $G<\infty$. The square-only estimate
$$
 L\ge .016(5+A)^2-.26G^2,\qquad A=\mathbb E a \tag{4}
$$
follows by $v=1,r=0$ and gives $A<\infty$ by the same restriction. Apply the certified bound on bounded conditional laws, retaining the uniform $10^{-6}$ surplus. Multiply back by squared mass and let the restrictions exhaust the law. The nonnegative cost converges by monotone convergence, and $G,j,j(1-j)$ have converging expectations. In physical units the positive-trace contribution equals this normalized price times the square of the total squared-positive-trace weight. This weight is at least one by Jensen, with equality only for constant trace one. If it were infinite the bounded restrictions with (1) would already force infinite price. All discarded contributions are nonnegative.

Use $d=(\alpha_2-\gamma_1)_+/(\alpha_2+\gamma_1)$ for the smaller positive and larger negative magnitude, taking $0/0=0$. For $t<1$, $d=(1-t)/(R-s)$ and $1-j\le 2\sqrt{2a}\,d$. This last inequality holds everywhere. For $L\le c_*$, $G^2\le47/7$ and (4) gives $A<8$. Consequently $\mathbb E d^2>1/2500$ and for any $\epsilon\ge0$
$$
 \Pr(d>\epsilon)>4/25-8\epsilon .
$$
Indeed on $d\le\epsilon$ use Cauchy–Schwarz, elsewhere use $1-j\le1$. In particular **more than 8%** has $d>1/100$. On a positive definite witness these points have $\Delta\ge d$ for the [ordered-flag count](../../descent/flags/README.md), and fewer than $25600\cdot100^8$ can carry that mass by the [cap count](../../joint/cutoff/README.md). For $L\le209/200$ we likewise have $A<9$, so $d\le1/5600$ almost surely would imply $\mathbb E j\ge1-\sqrt{72}/5600$ and $L>209/200$, impossible. This improves the small-cap self-price used in [Report 34](../probe/README.md).


## 5. After removing complete populations

Let a normalized law decompose as $\mu=(1-r)P+rQ$ with $0<r\le1$, where P is an arbitrary mixture of complete W and D frames. Write $G_Q$ for the residual mean determinant root, $m_Q=\mathbb E_Q j$, $v_Q=\mathbb E_Q j(1-j)$. By [Report 34](../probe/README.md) the cross excess above $c_*$ is at least $m_Q/200$. Indeed distance squared from any balanced X of radius parameter b to Y is at least
$$
 (R-\sqrt b)^2+(p^2+q^2)/2\ge j
$$
by the ordered eigenvalue trace bound there. Each full frame also has nonnegative excess against every other. Put $w_Q=\Pr_Q(d\le1/5600)$. On those points the cross premium is greater than $1/50$ against D and $2/25$ against W. Use the larger premium point by point. If $\eta$ is the W fraction in P, then
$$
 \boxed{\displaystyle
 \frac{L(\mu)-c_*}{r^2}>
 -\frac{14}{25}+\frac{(G_Q-2)^2}{40}
 +\left(\frac23+\frac{1-r}{100r}\right)m_Q
 +\frac{v_Q}8+\frac{1-r}{100r}(3+12\eta)w_Q .} \tag{5}
$$
This uses (1) only on the residual. A nonnegative right side rules out even a tie. For instance at $r=1/10$ with only complete W removed, any residual at least $21/79$ interleaved is excluded since $(2/3+16\cdot9/100)21/79=14/25$. This works regardless of the remaining spectra, their dependence on orientation or how close their absolute eigenvalues are. The sufficient condition is monotone under decreasing r at fixed Q and P.

Conversely, for a strict improvement the residual itself must improve by the exact mixture expansion before using (1). Thus every such residual obeys (2) and the flag conclusions, even if one removes several populations at once. Finite witnesses of minimum cardinality have no such complete population. The unconditional alternative is still compatible with supports concentrated near low splitting and without any complete population. No argument here equates a necessary moment inequality with the existence of a realizing measure.

## Verification

Run in this directory with assertions enabled. The first program uses python-flint for exact rationals, the second uses only Python standard library fractions.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Coupling.lean
~~~

[Lean axiom report](lean.log) covers the scalar square inequality, allocation, spectral majorant, tangent, polarization, square tilt and basic mass gap. The derivation with Hermitian matrices, averaging, interpolation and tails is given above. The exhaustive rational comparison is external to Lean. All decimals in this proof are terminating rationals.


## 6. A count weighted by the actual mass

A refinement of §4 gives a stronger flag conclusion and an entropy bound. At $L\le47/50$ put $\phi=(1-j)(1-3j/16),\ B_0=\mathbb E\phi,\ \delta=(G-2)_+$. Then
$$
 \Pr(d>\epsilon)>4/25-23\epsilon/4,\qquad
 \mathbb E d^2>(16/575)^2 .
$$
Indeed $B_0>4/25+3\delta^2/80$ by (2). For $t<1$, $(1+t)(1-3t^2/16)$ increases to $13/8$ and $R-s\le R+1$. Hence $\phi\le13(R+1)d/8$. Set $K=13(1+\sqrt{\mathbb E R^2})/8$. Cauchy–Schwarz gives $B_0\le K\sqrt{\mathbb E d^2}$ and $B_0\le\Pr(d>\epsilon)+K\epsilon$.

We have $K<(23/4)B_0/(4/25)$. If $\mathbb E j\le3/4$, Jensen gives $B_0\ge55/256$ and $A<8$ gives $K<25/4$. Otherwise (4) gives $A\le49/8+(10/3)\delta$ by the value at 2 and derivative bound on $0\le G\le\sqrt{47/7}$. Thus $\mathbb E R^2\le A-3/4\le(7/3+5\delta/7)^2$ and
$$
 K\le65/12+65\delta/56<(23/4)(1+15\delta^2/64)
$$
by negative discriminant. This proves the claims by substitution up to $\epsilon=16/575$, with larger thresholds immediate.

In particular more than $41/400$ of the mass has $d>1/100$. On any positive definite witness with normalized masses $p_i$, Hölder and the cap count give
$$
 (\sum_i p_i^{4/3})^{-3}<25600(575/16)^8<2^{56}.
$$
This is a bound of 56 bits on the order-$4/3$ Rényi entropy of shape occupation. It does not bound support size, Shannon memory, or the cost to execute an update.

## 7. Stronger cross terms

With the [improved cone tests](../probe/plus/README.md), replace $3+12\eta$ in (5) by **$15+26\eta$**. Indeed on the small caps the uniform D and W premia now exceed $.08$ and $.21$ respectively, leaving at least $.075+.13\eta$ beyond $j/200$. For interleaved residual fraction $\pi$, both $m_Q,w_Q\ge\pi$. Thus a necessary condition to tie or beat the crossing, for $r>0$, is
$$
 \pi < \frac{14/25-(G_Q-2)^2/40}
 {2/3+(.16+.26\eta)(1-r)/r}.
$$
For example at $G_Q=2$, after removing 90% complete W, even $\pi=84/667$ rules out a tie. These are restrictions on moments, without a claim that the surviving moments are realizable.
