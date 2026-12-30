# 05 · Solve the competition on all 52 atoms

[Source geometry](../../range/README.md) · [Exact checks](neighbors.py) · [Output](neighbors.log) · [Ordered pairs](pairs.csv) · [Interactive atlas](../atlas/index.html)

Fix one five-generator frame. Let W be the ten signed axes at radius $\sqrt2$, P the ten at radius 1, and C the 32 vectors with every coordinate $\pm\sqrt2$. Allow **arbitrary** weights simultaneously on these 52 operators $(I+v\cdot\Gamma)/4$.

* The optimal multiplier interval for W on this union is **exactly** $[1/36,1/6]$. At $1/6$ the minimizers are W and P separately. Below $1/36$ the unique optimizer adds a uniform cube component. Above $1/6$ it is P.
* The constrained optimum on the union stays flat at $3/160$ for budgets $3/40\le B\le29/320$. It follows the P–W curve to $9/80$, then the W–C curve until the minimum action on that curve. The P–W branch admits additional nonuniform laws, characterized below.
* The unrestricted result is the [global certificate](../README.md). A different frame, a new radius or a non-Clifford operator can lie outside the present finite problem. In particular these exact endpoints remain **necessary** for the global W interval.

## Reduction

Use $s=256S$, $t=256T$. Write $w,p,c$ for total masses on W,P,C respectively and $d=w+9c$. These variables are local to this proof. Write $w_i,p_i$ for unsigned axis masses and $x_i,y_i$ for corresponding positive-minus-negative masses. Write $r_a$ for cube masses, $m=\sum_a r_a a$ for their sum of sign vectors with weights. The [pair formula](../../range/README.md#a-pair-computation) gives $t=16d^2+4s$ and
$$
 s=4p^2+8pw+4\sum_i(2w_i+p_i)^2
 +8\|y+\sqrt2 x\|^2+160\sum_a r_a^2+24pc+16\sqrt2\, y\cdot m.
$$
For instance the W–C cross action vanishes. The P–C cross action in these units is $12\pm8\sqrt2$. The [check](neighbors.py) expands every ordered pair.

Complete the signed square as $8\|y+\sqrt2 x+\sqrt2 m\|^2-32x\cdot m-16\|m\|^2$. Use $\|m\|_\infty\le c$, $\|x\|_1\le w$, and Cauchy on both sums of unsigned squares. This gives
$$
 s\ge f(d)+165c^2,\qquad f(d)=(24+8d-16d^2)/5 .
$$
Indeed $4p^2+8pw+4(2w+p)^2/5+24pc=f(d)+32wc+240c^2$. Thus equality in $s\ge f(d)$ requires $c=0$, $2w_i+p_i=(2w+p)/5$ and $y=-\sqrt2 x$, which also suffice. In particular uniform conditional laws realize all $0\le d\le1$.

## The cube and low multipliers

Minimize $s+z d^2$ with $z=16\kappa/(1+4\kappa)$, which differs from the requested objective by a positive factor. Suppose $0\le z\le2/5$. On W and C alone the optimum is
$$
 D=41/5+64z,\qquad q=(16/5-8z)/D,\qquad F=16/5+z-Dq^2.
$$
The formula comes from uniform conditional masses and completing the square in cube mass. To rule out *all* admixtures of P let $u=w+c=1-p$ and $v=c-qu$. Bound each P–C cross cost below by $2/3$. The minimum W–P cross cost alone is smaller than its uniform average. Keep the combined nonnegative signed square $8\|y+\sqrt2 x\|^2$ and the combined unsigned square from the exact formula above. Dropping only the excess of this combined unsigned square over $4(2w+p)^2/5$ gives the requisite $56wp/5$ cross term. Hence
$$
 s+zd^2-F\ge Dv^2+(24/5-F)p^2
 +2p[(28/5-F)u-(28/5-2/3)c].
$$
The bracket is $Au-(28/5-2/3)v$ with $A=28/5-F-(28/5-2/3)q>0$, since $F\le18/5$ and $0\le q\le16/41$. For $v\le0$ the conclusion follows. For $v>0$, $u\ge v/(1-q)$, so the bracket is at least $-(F-2/3)v/(1-q)$. The remaining quadratic is positive definite because
$$
 D(24/5-F)=584/25+43z >
 ((18/5-2/3)\cdot41/25)^2.
$$
Thus equality forces $p=0,v=0$. The W–C equality conditions give uniform conditional masses. In multiplier units the optimizing cube fraction is $(16-576\kappa)/(41+5284\kappa)$.

At $z=2/5$ this gives W uniquely. For $z>2/5$ any $d>1$ loses to W by subtracting the value at $2/5$. For $0\le d\le1$ use $f(d)+zd^2$. It is strictly concave up to the switch $z=8/5$, where its endpoints tie. For larger z add $(z-8/5)d^2$ to the tie estimate. The endpoint equality conditions above force the stated minimizers.

## Every inequality budget on the union

For $d\le1$, $t\ge(96+32d+16d^2)/5$, increasing on $[0,1]$. If $d>1$, strict comparison at $z=2/5$ implies $t>144/5$. Therefore below $3/40$ there is no feasible law on this union. Between $3/40$ and $9/80$, put $d_B=\sqrt{80B-5}-1$. The minimum is $\min\{f(0),f(d_B)\}/256$ by concavity. The crossing at $d_B=1/2$ gives $29/320$. At that crossing both endpoints work. On the descending segment the equality conditions on the axis masses and signs are exhaustive. For example the [exact nonuniform law](neighbors.py) has $S=21/1280$ and $T=129/1280$.

Above $9/80$ the W–C optimizers sweep every budget up to the unconstrained action minimum. Their sizes $1280T=144+1152q+5284q^2$ increase strictly with q. Choose the positive root for $T=B$, capped at $16/41$. Optimality at the corresponding nonnegative multiplier proves constrained optimality. Globally the unrestricted frontier can be lower away from the proved regions.
