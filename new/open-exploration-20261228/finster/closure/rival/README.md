# 58 · Recovering the contact graph without labels

[Normalization, 15](../../support/mixed/README.md) · [Actual pair and harmonic lift, 16](../../support/codes/README.md) · [Rounding, 51](../../hinge/width/README.md) · [Marked fixture, 53](../../hinge/wide/README.md) · [Finite alternative, 55](../../hinge/capacity/README.md) · [Graph theorem, 56](../contact/README.md) · [Proof calculations](check.py) · [Independent controls](replay.py) · [Lean](Rival.lean)

## 1. The theorem

Use the positive-trace shape probability of 15. Shapes are balanced $I+\sqrt a\,U(X)$ where X is an oriented unit simple bivector in six real dimensions. Set
$$
 h=3/2,\qquad z=\sqrt{a-1}=\sqrt h(1+x),\qquad v=\sqrt a X .
$$
Price L is the normalized price of independent draws at $7/172$. Write the law on **sixteen slots** of arbitrary probability, allowing repetitions and zero masses. Smaller supports are included by repeating shapes. The following averages over slots use weight $1/16$, regardless of the actual probabilities.

* With one shape per slot and $|x|\le1/2500$, put $U=E x^2$. Then
$$
 \boxed{ L\ge .94+.02 U .} \tag{1}
$$
* With one direction per slot and **any conditional distribution** of $|x|\le1/50000$ (signed x), the same inequality holds using the mean conditional second moment for U.

Equality requires the uniform demicube D, up to common unitary, in either case. There is no orientation, contact, separation or graph assumption. In particular these results do not require angular support in one star. A key input is the quantitative price theorem of 56 on a given graph. The task here is to force that graph from the actual price.

In the sign fixture of Report 53, $x=\sqrt{(1+(5/6)s)/(1-(5/4)s)}-1$ for signed mark $s=.8-2/a$. Thus $|s|\le.00038$ suffices in the first assertion. The radius of that assertion is also large enough for axis boosts of Report 54 with parameter $p\le.00019$ in absolute value. These checks use the two fixtures for which a previous sufficient criterion fails. The new proof permits freely moving all the directions.

## 2. Forcing the graph from a cheap tuple

For now take the first radius bound. Use E for uniform label averages, including independent copies. Let $M=Ex$, $P_i=16p_i$ where $p_i$ are actual probabilities, and $E_{\ne}$ denote the same ordered average over distinct indices with denominator **256**. We prove a stronger implication useful below. Suppose
$$
 L\le .94+.5U . \tag{2}
$$
Write $c=v\cdot v'$, $D_0=|v\wedge v'|$, $u=zz'$, $e=1+c-u$ and $F=C-.14 z^2(z')^2$ where C is the actual pair price. By [16 §1](../../support/codes/README.md),
$$
 F\ge u[(e+D_0)_++(e-D_0)_+],\qquad F_{ii}=4a_i .
$$
Indeed the two half sums are $1+c\pm D_0$ and the excess dominates the mean of their squared excesses above $u^2$, clipped separately. We have $2.498\le a\le2.502$, $1.498\le u\le1.502$.

Expand the determinant square at h retaining the tangent. Write $g=z^2$ and $P^0=(4/a)(.625-.42(g-h)/2)$. Completing the mass square gives
$$
 L-.94\ge 2.01M-2.05U+.624 E(P-P^0)^2+E_{\ne} PP' F. \tag{3}
$$
In fact the diagonal and linear terms after subtracting the constant and a multiple of $E(P-1)=0$ are $aP^2/4-2(.625-.21(g-h))P+.625$. The minimum is $.625-(.625-.21(g-h))^2/(a/4)$, bounded below by $2.01x-2.05x^2$ throughout the interval. Also $|P^0-1|\le.001$. These elementary inequalities are checked after clearing positive denominators in [check.py](check.py).

From (2)–(3) the last two terms of (3) total at most $.000805$. Thus $P_i\ge .85$ by the bound on a single square, and $F\le .144$ on all distinct pairs by symmetry. Consequently $e_+\le .049$, $(e+D_0)_+\le .097$, $c\le .551$ there.

### A weighted comparison and its slack

Choose $\omega=1-9x/4$ and put
$$
 \Phi=e(c+h)^2+\left(c+(4-u)/3\right)D_0^2,\qquad H=1.5 F-\Phi.
$$
On every distinct pair $H\ge0$.

* For $e\ge0$ let $A=c+(4-u)/3\le1.39$. Use $D_0^2\le e^2+(D_0-e)_+(D_0+e)$. The coefficient $(c+h)^2+A e$ is less than $3u$ and $A(D_0+e)\le 1.5u$, as needed.
* For $e<0$ put $r=-e$. Then
$$
 H\ge r[(c+h)^2-A_+r]+(D_0-r)_+[1.5u-A_+(D_0+r)] . \tag{4}
$$
The second bracket is positive. For active excess $D_0+r\le 2r+.097$, and $A+r=(1+2u)/3\le1.335$. If $A\ge0$ the first bracket is at least $.4$ by completing the square in c. If $A<0$ it is simply $(c+h)^2$.

Our crucial global estimate, proved in §3, is
$$
 T:=E_{\ne}\omega\omega'\Phi
 \ge -6M+2U+.1\|E\omega v\|^2. \tag{5}
$$
The diagonal has been subtracted exactly. No regularity of the off-diagonal contact graph is assumed in (5).

Since $\omega\omega'\in[.998,1.002]$, first use $T\le2.1(2.55U-2.01M)$ by (2)–(4). This gives $M\ge-2U$ and (3) gives $M\le1.27U$. Now the last two terms of (3) total at most $6.57U$. Thus $P_i\ge.99$, $E_{\ne}F\le6.71U$, and
$$
 E_{\ne}\omega\omega'H+.1\|E\omega v\|^2
 \le1.55(2.55U-2.01M)+6M-2U\le5.7U . \tag{6}
$$
For a single distinct pair this gives $F\le860U$ and $H\le732U$. In particular
$$
 e_+\le288U,\qquad (e+D_0)_+\le575U .
$$

**Classify every pair.** For $c\ge0$, $e<0$, the first bracket in (4) is at least 1.8 (its minimum on this range is at zero). Therefore $r\le407U$. Returning to the second bracket gives a lower bound 2 there whenever active, since $D_0+r\le(575+814)U$. Thus (4) gives $D_0\le407U$ also. Including $e\ge0$, every $c\ge0$ has $|e|,D_0\le575U<10^{-4}$. In particular $c=0$ is impossible. If $c<0$ and $A\ge0$, (4) would give $H\ge .498\cdot .4$, impossible. So $A<0$, $r>.498+(4-1.502)/3>1.33$ and $|c+1.5|\le\sqrt{732U/1.33}<.01$. The two classes therefore have unit cosines $m=X\cdot X'$ within $.005$ of .2 and $-.6$ respectively.

**Extract the graph.** Equation (6) implies $\|Ev\|\le\sqrt{57U}+(9/4)\sqrt{2.502 U}<.0045$. In each row $\left|\sum_j c_{ij}\right|\le16\sqrt{2.502}\cdot.0045$. Replacing the diagonal by $5/2$ and the two classes by $.5,-1.5$ alters this sum by at most $.002+15\cdot.01$. Since the rounded sum is $10-2n$ for n negative pairs, every vertex has exactly five negative neighbors.

Pick a vertex X and its five negative neighbors $X_1,\ldots,X_5$. No negative triangle exists by the norm of its sum. These five form a positive clique, and $\|\sum X_i+3X\|^2\le50\cdot.005$. For each remaining Y, take the inner product with Y. Rounding the cosines gives $1.6-.8k$ if k of the five are negative to Y. The error is at most $.04$. Thus $k=2$. Each pair occurs only once. In the canonical even-sign model (unit vectors), the five negative neighbors of the all-positive vector are a basis with Gram $(4I+\mathbf1\mathbf1^\top)/5$. Each remaining ideal label is uniquely specified by two negative incidences to this basis, by listing the two changed signs. Express it in the basis with coefficients of one-norm at most $5/2$ by the minimum Gram eigenvalue. Using the same coefficients on the actual five gives a vector of squared distance at most $(5+25/4)\cdot.005$ from any label with those incidences by Gram expansion. Two distinct labels with those incidences would have distance less than .5, impossible.

Finally two of the ten remaining labels with disjoint negative-incidence pairs must be negative to each other. Indeed using the two coefficient expansions, their inner product differs from the ideal one by at most
$$
 (2\delta+\delta^2)+(25/4)\cdot.005<.57,\qquad
 \delta=\sqrt{(5+25/4)\cdot.005}.
$$
Thus the two cosine classes cannot be interchanged. This identifies all 80 positive pairs and all 40 negative pairs. The [replay](replay.py) also verifies the labeling directly. This is a finite version of the rounding argument in [51 §7](../../hinge/width/README.md#7-rounding-the-angular-support-including-multiple-planes).

Apply [56 §1](../contact/README.md#1-a-graph-theorem-without-an-initial-frame), since the opposite G entries are below $-1/2$. Its lower bound gives at least $.015h(U-M^2)\ge .022U$ above .94. This proves (1) for atomic slots, with equality possible only at $U=0$ and D. If (2) fails the claimed inequality is already strict.

## 3. Proof of (5)

With m and $d=|X\wedge X'|$ the [harmonic lift of 16 §3](../../support/codes/README.md#3-harmonic-lift-in-every-degree) makes the three kernels
$$
 m,\qquad m^2+d^2/3-1/5,\qquad m^3+md^2-3m/7
$$
positive semidefinite. Call the feature of the second one Q, so $\|Q\|^2=.8$. Put
$$
 B_j=E\omega x^j v,\quad S=E\omega aQ,\quad Y=E\omega axQ,\quad s=\|S\|.
$$
Expand $\Phi$ as the angular average of $(1+t-u)(t+h)^2$ with t taking $c,c\pm D_0$ at probabilities $2/3,1/6,1/6$. The third harmonic, weighted by $\omega a^{3/2}$ each side, has nonnegative contribution. The remaining terms giving a lower bound for T are exactly
$$
\begin{aligned}
 T_0&= E\omega\omega'\left[(4-u)aa'/5+h^2(1-u)\right]-E\omega^2(a+h)^2/8,\\
 T_1&=(3/7)\|2.5B_0+3B_1+1.5B_2\|^2+5.25\|B_0\|^2-4.5\|B_0+B_1\|^2,\\
 T_2&=4s^2-1.5\|S+Y\|^2 .
\end{aligned}
$$
Here the last term of $T_0$ is the entire self contribution because $e_{ii}=2$. In the scalar bivariate polynomial for $T_0$, subtracting the two diagonal halves symmetrically, the terms through degree two are
$$
 -3(x+x')+(27/8)(x^2+(x')^2)+(93/8)xx'.
$$
Higher coefficients have sum of absolute values below 107. Their total expected error is at most $107U/2500$ by removing two factors first and applying Cauchy. Hence $T_0\ge-6M+6.7U$.

By the positive leading minors of the residual form, $T_1\ge .1\|B_0\|^2-1.25\|B_1\|^2-100\|B_2\|^2$. We have
$$
 \|B_1\|^2\le1.001U\sqrt{(E\omega a)^2/5+s^2}\le1.001U(1.13+s),\qquad
 \|B_2\|^2\le 2.51 U/2500^2.
$$
Indeed the squared Hilbert–Schmidt norm of $E\omega vv^\top$ is the weighted angular second moment, bounded by the same moment including the nonnegative wedge correction. Test any linear functional on $B_1$ and use Cauchy. The second bound follows directly by Cauchy.

For $T_2$ we use the **actual row sums** of the entrywise nonnegative kernel $m^2+d^2/3$. They give
$$
 \|Y\|^2\le E\omega ax^2\left((E\omega a)/5+\sqrt{.8}\,s\right)
 \le 2.51U(.502+.9s).
$$
Indeed drop the negative constant times the square of the signed mean, and then bound $xx'\le(x^2+(x')^2)/2$. Completing the square gives $T_2\ge .1s^2-2.44\|Y\|^2$. Together these yield
$$
 T_0+T_1+T_2\ge -6M+.1\|B_0\|^2+2.18U+.1s^2-6.8Us .
$$
As $U\le 1/2500^2$, completing the last square proves (5). This use of row sums avoids any assumption that the directions already occupy a common star.

## 4. Clouds of radii on sixteen arbitrary directions

Here $|x|\le1/50000$. Use the same U averaged over the conditional laws in each slot. Suppose $L\le.94+.02U$. For fixed direction the exact excess F within a slot at radii R and $R'$ equals $(R+R')^2$, $R=\sqrt a$. Thus
$$
 L\ge .14\min(g)^2+4\min(a)\sum p_i^2 .
$$
Using the lower endpoints, this implies $|p_i-1/16|<.0025$ by expanding the sum of squares about uniformity. In particular all masses are positive.

Choose one realization from each slot independently. On this transversal let $U_*$ be its uniform second moment and $L_*$ its price using the original masses. Only the diagonal terms change in expectation. Therefore
$$
 E L_*=L+\sum_i p_i^2\big(2\operatorname{Var}_i R+.14\operatorname{Var}_i g\big)
 \le L+.21U .
$$
Use $|R'_{\!x}|\le .95$ and $|g'_{\!x}|\le3.001$ on this smaller interval, and $16\cdot.065^2(2\cdot.95^2+.14\cdot3.001^2)<.21$. If $U=0$, apply the atomic theorem. Otherwise some transversal has $L_*\le .94+.5U_*$. Its extracted graph has $|e|,D_0\le575/50000^2$ on edges. The same graph applies to **every** transversal. Indeed the directions are fixed. The opposite cosines remain below $-.595$, and $D_0$ increases by a factor less than 1.01. On an edge $|m-.2|<.001$ by the sharper mark and e bounds for the selected transversal. Differentiating e with respect to either x gives
$$
 -1.21 \le h(1+x)\sqrt{a'/a}\,m-h(1+x')\le-1.18 .
$$
Consequently $|e|\le575/50000^2+4\cdot1.21/50000<10^{-4}$ throughout.

Apply 56 on every transversal. On each edge, conditioning on j and using an independent replicate of i in the variance identity shows
$$
 10^{-4}E|e_{ij}|\ge E e_{ij}^2\ge 1.18^2\operatorname{Var}_i x .
$$
Average the two versions of this inequality and sum over the degree-ten graph. The edge contribution in 56 is therefore at least $40\sum_i\operatorname{Var}_i x$, which covers the entire diagonal difference in the transversal formula with strict reserve if any variance is positive. To retain also the atomic second moment, average the two valid lower bounds $L_*-.94\ge.02 U_*$ and $L_*-.94\ge .015\operatorname{Var}_{16} z+.0008\sum |e|$ as follows. Use the latter alone on transversals satisfying (2), where $\operatorname{Var}_{16}z\ge1.49U_*$. On the others the latter bound can be averaged equally with $L_*-.94>.5U_*$. In both cases at least $.02U_*$ and half of the edge payment are available together. This proves the cloud assertion, including strictness.

The argument uses independence within one law when drawing the transversal. A common hidden variable coupling the two price samples is outside its hypotheses.

## 5. A spectral restriction including open contacts

Here dispense with all restrictions on the number and radii of balanced points. Set $R_{ij}=1+v_i\cdot v_j-z_i z_j$, and $P_0$ its **entrywise** positive part. Choose any nonnegative weights w for which $P=W^{1/2}P_0W^{1/2}$ has operator norm at most one **and** $\operatorname{tr}P^2\le\operatorname{tr} P$, with $W=\operatorname{diag}(w)$. Let $K=W^{1/2}R W^{1/2}$, with eigenvalues k counted with multiplicity. Then
$$
 \boxed{\sum_k f(k)\le0,\qquad
 f(k)=
 \begin{cases} k^3/4-k&0\le k\le2,\\ k(k-1)(k-2)&\text{otherwise}.\end{cases}} \tag{7}
$$
There is at most one negative k by the representation of R. At most six eigenvalues are positive in one star, sixteen for arbitrary planes. Equality is attained for both W and D at constant weight $1/2$.

For the actual balanced pair, convexity gives $F_{ij}\ge (P_0)_{ij}^2+2 z_i z_j(P_0)_{ij}$. Thus when $g_i=z_i^2\le7$ for every label, every positive diagonal comparison $\operatorname{diag}(d)-F\succ0$ in [55](../../hinge/capacity/README.md) allows **simultaneously**
$$
 w_i=2 z_i^2/(d_i-4).
$$
Indeed $d_i>4a_i\ge4$. Subtract $4I$ using the diagonal of the entrywise square (each diagonal $R_{ii}=2$). Entrywise domination by $F-4I$ and testing the absolute value of any vector yield the norm condition by positive diagonal scaling. To see the trace condition, discard indices with $z_i=0$ as their w vanish. Apply the actual diagonal comparison to $w_i/z_i$ keeping the full pairwise square. This gives
$$
 \sum_{ij} w_iw_j (P_0)_{ij}
 +\sum_{i\ne j} w_iw_j (P_0)_{ij}^2/(2z_i z_j)\le\sum_i w_i.
$$
On each off-diagonal pair $(P_0)_{ij}(1-1/u)\le2$ where $u=z_i z_j$. This is immediate at $u\le1$. Otherwise
$$
 (u-1)(\sqrt{a_i a_j}-1-u)\le
 \frac{u-1}{2(1+u)}(z_i-z_j)^2\le\frac38\frac{36}7<2 ,
$$
since both z lie between $1/\sqrt7$ and $\sqrt7$. Use $(P_0)_{ij}\le1+\sqrt{a_i a_j}-u$ to conclude. Twice the preceding sum thus dominates $\operatorname{tr}P^2$, proving the trace condition. This uses the second-power reserve in the actual price. A spectral norm bound alone would not justify that condition.

This covers all balanced failures after reduction to stationary finite supports, since [19](../../support/rank/README.md#consequences-for-a-search) gives $a_i<54/7$ there. It is a necessary test without a prescribed contact graph.

**Proof of (7).** The complement $P-K$ is entrywise nonnegative and has diagonal zero, so $\operatorname{tr}(P-K)^3\ge0$. Also $\operatorname{tr}P=\operatorname{tr}K$, $\operatorname{tr}P^3\le\operatorname{tr}P^2\le\operatorname{tr}P$. Expanding inside the trace yields
$$
 \operatorname{tr}(K^3-3K^2+2K)
 \le 3\operatorname{tr}\{(P-I)K^2+(I-P^2)K\}.
$$
In a K eigenbasis the contribution on the right for eigenvalue k is an average of $3(k^2 p-kp^2-k^2+k)$ over eigenvalues $-1\le p\le1$ of P, with squared changes of basis as weights. Outside $[0,2]$ each such scalar is nonpositive by factoring $3k(1-p)(1+p-k)$. Inside it the maximum is $3k(1-k/2)^2$ at $p=k/2$. Subtracting this from the cubic on the left proves (7). The difference retains the nonnegative complement triangle trace, which vanishes only when no three distinct positive-weight vertices have all three R entries negative. One must use the same support for all three slots.

At W the nonzero eigenvalues of K are five copies of 2. At D they are five copies of 4 and one of $-4$. Thus both realize equality in (7), with triangle-free complement graphs, as checked by the [independent reader](replay.log). As a further consequence for a common star with no negative k, $\sum_i w_i\le5$ if K has at most five positive eigenvalues. Indeed f is convex on $[0,\infty)$ by its two derivatives agreeing at 2. Jensen on five nonnegative slots and $\operatorname{tr}K=2\sum_i w_i$ prove the assertion. More generally, with one negative $-b$ and at most r positive eigenvalues, $r f((2\sum_i w_i+b)/r)\le b(b+1)(b+2)$. This does not by itself exclude every scalar violation in 55. No claim is made that a split product satisfies the balanced entrywise majorization used here.

Run both exact readers with Python 3 and SymPy. The [direct check](check.log) covers the polynomial and scalar reserves, [replay](replay.log) checks the recovery, harmonic arithmetic and both equality graphs, and [Lean output](lean.log) records the dependencies of six scalar controls. The graph, measure and spectral arguments are mathematical proofs in the text.
