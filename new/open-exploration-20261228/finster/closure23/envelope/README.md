# 148 · The sharp paired-root price and two actual populations at the dimension boundary

[Root pairing](../../geometry/README.md) · [Earlier scalar optimization, 129](../../cubic21/iid/README.md) · [Star and planes, 16](../../support/codes/README.md) · [Four-space certificate, 145](../four/README.md) · [Rational controls](check.py) · [Direct matrix replay](replay.py) · [Scalar identities](Roots.lean)

**Results.** The seven scalar bounds of 145 fail together in dimension five even with every true self price and every true pair price except **one undirected edge**. The failure survives the complete joint geometry of an actual independent population. We solve the paired-root relaxation retaining both the exact determinant and the sharp ordered product cap. It recovers the entire Clifford-star price including arbitrary radius dependence. In dimension six even this optimal relaxation fails on eleven actual sites. It forgets how two non-anticommuting directions meet. Neither population is a counterexample to the actual conjecture.

## 1. Exact price with retained determinant and ordered cap

Use trace-four X,Y as in 142 and the crossing price C in L units. Write $h=\tau(XY)$, and form $r_i(X)=a_i b_i$ from the two positive and two negative magnitudes, each group sorted in decreasing order with zero padding. Put
$$
 A=\sqrt{r_1(X)r_1(Y)},\quad B=\sqrt{r_2(X)r_2(Y)},\quad S=AB,\quad H=\max(|h|,\sqrt S).
$$
Here S is the determinant product mark, distinct from physical action. A and B have the units of an eigenvalue modulus. The product lemma used in 129 groups the moduli into two pairs with geometric means $P\ge Q$ satisfying $P\le A$, $PQ=S$. Use arithmetic means $M+u,M-u$ in that order. Their overall mean is $M\ge H$ and
$$
 C=.14M^2+.86\,\operatorname{Var}(|\lambda|)=
 M^2+1.72u^2-.43(P^2+Q^2).
$$
Consequently the exact population identity with $v=X-I$ and $\Sigma=E(v\otimes v)$ in the real space with inner product $\tau(vw)$ is
$$
 L=1+2\|Ev\|^2+\|\Sigma\|_{HS}^2-.43[(E r_1)^2+(E r_2)^2]
 + E\{M^2-h^2+1.72u^2+.43(A^2+B^2-P^2-Q^2)\}.
$$
Every term in braces is nonnegative. The last follows by monotonicity at fixed product on $P\ge\sqrt S$, including zero product. This identity integrates the same independently drawn X,Y everywhere.

**Optimization.** Subject only to the stated pairing, trace and determinant constraints, the sharp lower price is obtained as follows. If $H=0$, take all moduli zero. Otherwise let z be the unique root in $[H,4H/3]$ of
$$
 3z^4-4Hz^3+S^2=0 .
$$
Set $P=\min(A,z), Q=S/P$ (take $Q=0$ when $P=0$). Then
$$
 \boxed{ C_{\min}=H^2+1.72[P-H]_+^2-.43(P^2+Q^2). }
$$
All boundaries are included. The optimizing operation here is on root lists, without asserting that a given pair of matrices can attain it.

Fix M first. At given P choose $u=[P-M]_+$ if $P+Q\le2M$ by minimizing the squared displacement between the two means. This is equivalent to minimizing the variance
$$
 M^2+2[P-M]_+^2-(P^2+S^2/P^2)/2
$$
on $\sqrt S\le P\le\min(A,M+\sqrt{M^2-S})$ with the limiting convention above. It decreases up to M. Above M its derivative is $3P-4M+S^2/P^3$, nondecreasing and strictly increasing beyond $\sqrt S$. The signs at M and $4M/3$ give the asserted unique root with H replaced by M. At $P=M+\sqrt{M^2-S}$ the derivative is $P(1-S/P^2)^2\ge0$. Thus capping only at A suffices. The minimized variance is nondecreasing in M. On the smooth branches its derivative is $2M-4[P-M]_+\ge 2M/3$, since the P derivative vanishes at an interior optimizer and otherwise P is constant. The formulas agree at switches, which are finite by the quartic equation, including the limiting case $M=\sqrt S$. Hence use $M=H$.

This is exact even requiring conjugation symmetry, real trace $4h$ and nonnegative determinant on the relaxed root list. If $H=|h|>0$, take all real roots of the appropriate sign. Each pair with mean m and geometric mean g uses magnitudes $m\pm\sqrt{m^2-g^2}$. If $H=\sqrt S>|h|$, use two conjugate pairs of modulus H with cosine $h/H$. These choices also verify the limiting formulas at singular products.

For balanced $X=I+\sqrt a\,U$, $Y=I+\sqrt b\,V$ with traceless involutions, $A=B=\sqrt{(a-1)(b-1)}$. Thus
$$
 C_{\min}=.14 A^2+[h^2-A^2]_+ .
$$
By 16 this is the actual cost throughout a common Clifford star. For general balanced orientations the missing term is exactly the Jensen gap of that positive part at the two principal cosines, plus $.72$ times the two-value variance of the corresponding clipped magnitude means. Both are nonnegative. The next examples separate the two losses.

## 2. A single edge defeats the seven bounds at the first possible rank

Use the W axes in the five-dimensional Clifford span, $a=2$. Split the mass at $e_1$ into $1/20$ at the original direction and $1/20$ at
$$
 v=(c,s,0,0,0),\qquad c=(1-t^2)/(1+t^2),\quad s=2t/(1+t^2),
 \qquad 0<t\le1/100 .
$$
All other weights stay $1/10$. On the changed edge put $h=1+2c$. The maximum of the seven lower prices of 145, converted back to L units, is $h^2-1.72$. Indeed $p=q=S_*=1$ in the rescaled root bounds here (the geometric cap is one), $h>2.99$ and the fourth polynomial dominates. The actual pair price is $h^2-.86$. Every other pair may be given its true value.

Relative to W, the only new nonzero hinge besides the split edge is against $+e_2$. Consequently
$$
 L-.94=\frac{h^2-9}{200}+\frac{(1+2s)^2-1}{100}
       =\frac{2t(2+t+2t^2-t^3)}{50(1+t^2)^2}
$$
where the rational expression is checked by expansion. This is positive and tends to zero. Replacing only that one edge by the old maximum takes away $43/10000$. At $t=1/100$ the estimate is strictly below target. Even any fixed positive fraction of this discount fails for small enough t. Thus a lower bound computed with that single replacement cannot be rescued solely by requiring the input to extend to an iid law of arbitrary order. No pair of distinct sites can be omitted this way in rank four to give the same failure, by 145. The new extremal price repairs the full missing amount.

## 3. The exact envelope still needs relative orientation

Add $U_6=i\Gamma_1\Gamma_2$ to the five generators. It is a traceless Hermitian involution orthogonal to the five, anticommuting with the first two and commuting with the last three. Use the ten W directions and $+U_6$, each with mass $1/11$, again at $a=2$. The sharp scalar envelope is $.14+8/11<.94$ on this population because all distinct cosines are zero or minus one. On the six commuting edges the true price is $4.86$, by simultaneous diagonalization with all four sign pairs once each. The other entries are exact. Therefore
$$
 L=.14+8/11+12(4.72)/121>.94 .
$$
In particular exact scalar root minimization combined with perfect knowledge that the population is iid still leaves a gap. One must charge a feature of the actual product or a consequence of the common matrix realization. On aligned rays the determinant and pairing repair the first gap, while the second example needs the relative planes.

## 4. Sharp dimension and cardinality thresholds

For **common balanced radius**, the largest real span dimension on which the optimized envelope always proves the crossing is **five**. Indeed isometrically embed the traceless span of dimension at most five into the five real generator coordinates of one Clifford star. Replace each direction by the corresponding linear combination of generators. This preserves all h values, caps and weights. Now the envelope on the original population is exactly the true price on the replacement, so [Report 14](../../support/triples/README.md) gives the target. Equality in the envelope means the embedded law is W or D up to isometry. Equality in the actual matrix problem also requires zero orientation loss, and is classified in 14. The replacement argument allows arbitrary orientation laws in the original span, without declaring them jointly anticommuting.

At the particular common radius $a=2$, the least possible number of sites for a strict failure of this optimized envelope is **eleven**. For n sites the diagonal alone gives $.14+8\sum p_i^2\ge .14+8/n$. The six-direction example attains the diagonal estimate at eleven sites. Thus its dimension and cardinality are simultaneously minimal for the respective failures just stated. In contrast, the seven-bound relaxation with exact diagonals has the sharp dimension ceiling **four** on this class by 145 and §2. These are obstructions to specific lower bounds, each tested on a full independent law. No dimension or cardinality threshold for failure of the true price follows.
