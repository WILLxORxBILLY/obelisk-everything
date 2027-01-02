# The first answer cannot arrive at gate five

Use the six-cell restriction of Report 26, modulo free readings on each axis, with five sites on A and five on B. An answer parity means a nonzero linear combination of the two separate answers. A product's operand masks list its coefficients on earlier products. A free correction may be different on the two axes. The coefficients of earlier products are common. Keep the [slice and averaging results](../fives26/saturated/README.md), [rank-six conclusion](../fives26/saturated/README.md#4-remove-the-same-residuals-on-b) and [equality theorem](../price25/derivative/EQUALITY.md).

**Theorem.** In any seven-product solution, no answer parity is available after five products. More generally no five products with free operands, wherever placed, span an answer parity modulo free readings. This rules out a first answer at an optimal five-product sublist, including both coupled and uncoupled tails.

Before gate five this follows from the single-class bound. For the sublist claim, move the five free-operand products first. This preserves availability, allowing any later products to use them. Call the five G. Relabel the axes so their span computes $Q_A$ on A. The equality theorem forces their sum to be the given answer parity. If an original five-product prefix is assumed instead, rigidity on A forces its earlier-product masks to vanish there, hence on both axes by independence of the A restrictions. Thus it qualifies as such a sublist.

Each G has affine operands, normalized to zero at the common origin. For any mask l one can make $lG$ affine by fixing one operand of each selected gate to its value at a chosen point. The [inhabited-slice bound](../fives26/saturated/README.md#2-any-inhabited-affine-slice) implies that on A, if $lG$ is affine on a nonempty slice cut by j free equations, then $|l|\le j$. Indeed make the remaining $5-|l|$ pivots affine as well at a point of the slice. We use this bound even for nonzero right sides.

Let g and h be the two remaining products, in that order. Write R for the separate second answer, which is free on A and $Q_B$ modulo free on B. If h is unused in R or takes no g in either operand, the independent-tail proof of [Report 26, Section 5](../fives26/saturated/README.md#5-two-redundant-tail-positions-with-a-free-optimal-prefix) applies. Otherwise swap or XOR h operands to arrange that only the first contains g, correcting the product by XOR of an operand under idempotence. Thus, up to a final free correction,
$$
g=(u+aG)(v+bG),\qquad
R=(w+cG+g)(x+dG)+\epsilon g+\delta G.
$$
Letters u,v,w,x are free and initially vanish at the origin. Masks a,b,c,d and $\delta$ are five-bit vectors. We allow constants again whenever taking corners or making affine changes of operands.

## 1. The case d zero

If a,b are dependent, arrange one g operand free by the same idempotent operation. Then both tail gates have a free operand and [Report 26's three-weight bound](../fives26/corners/README.md) suffices. Assume a,b independent.

On $x=\epsilon$ the expression R reduces, modulo free, to $(\delta+\epsilon c)G$. If that slice is occupied on both axes the preceding slice bounds give weight at most one on A and at least four on B. This includes $\epsilon=0$. Otherwise $\epsilon=1$ and x vanishes identically on at least one axis. On A this is impossible because it would put g in the G span modulo free despite a,b independent. Indeed the averaged degree-four term of g is the nonzero wedge of the two masks, as in Report 26.

Suppose instead x vanishes on B. There $Q_B=g+\delta G$ modulo free. If $\sum G$ gives both signs, G is also optimal on B, and the same degree-four obstruction applies. If $\sum G$ gives the first separate answer, then $\sum G$ is free on B. Substitute the first four products and that free correction for the fifth G in g. These four products and g now form an optimal five-product circuit on B. Rigidity forces both masks of g to become zero under this substitution. Thus both belonged to the same line spanned by the all-ones mask, impossible.

## 2. Nonzero d forces an extreme corner

Set $D_0=x+dG,\ L=w+cG+g$, and use the four disjoint indicators $(D_0+i)(L+j)$ with i,j bits. Relative to R their g coefficients are $\epsilon+i$. The pair with $i=\epsilon$ therefore equals R plus respective masks $lG,(l+d)G$ and free corrections. On A the product of this pair is zero. Averaging at the optimal G coordinates as in Report 26, the degree-four term is the wedge of l and d interpreted as masks on the five coordinate pairs. The coefficient at two whole blocks p,q is $l_p d_q+l_q d_p$. Thus l is zero or d. One of these indicators, hereafter H, is free on A and equals $Q_B$ modulo free on B. Write it as
$$H=D(w+cG+g),\qquad D=x+dG,$$
where w,x may now contain constants. Its partner is $H+D$.

On B, if D attains zero, fix one operand of every G selected by d at that point, and then impose $D=0$ by one free test. This makes $Q_B$ affine on an inhabited slice, so $|d|\ge4$.

If D is identically one on B, then $dG$ is free there. Because G lies in the seven-gate list of projected rank six, the kernel on all seven coordinates is exactly one-dimensional. In the mixed case G already computes $Q_B$ optimally and is independent there, impossible. Otherwise d is the all-ones mask. In particular $|d|\ge4$ in either case.

On A the free H must vanish identically. Otherwise fixing $H=1$ makes D one, contradicting $|d|\ge4$ on a single free test.

We will repeatedly use the following conclusion. If on at most three free zero tests H becomes either zero on both axes or D on both axes, there is a contradiction. Zero violates the five-site bound on B. D violates the weight bound on A since H is already zero there. All these tests fix free expressions to their respective values at the common origin.

## 3. Dependent a,b

Write $g=(u+aG)v$ with v free, normalized to vanish at the origin, updating w,c if needed. Here c denotes the new mask. If $c\in\langle d\rangle$, fix v and the free part of $w+cG+\eta D$ at their origin values, with $c=\eta d$. Then H is zero or D simultaneously as required. If the plane spanned by c and d contains a unit mask e, write $c=\eta d+\nu e$ and impose the same tests and one further operand test killing $eG$.

The only remaining case would have c,d independent with no unit mask in their plane. Since H vanishes on A, so does
$$ (1+v)(w+cG)(x+dG). $$
The degree-five argument of [Report 26, coupled tail](../fives26/saturated/README.md#the-coupled-tail) applies with leading term $v(cG)(dG)$. Specifically, all other terms have formal degree at most four in the optimal coordinates and free readings. Comparing degree five after averaging forces the average of v constant. Varying a label in a local fibre would force the wedge of the two mask forms with that local coordinate pair to vanish, excluded there when the mask plane has no unit vector. Therefore v is identically zero on A. Degree four now forces $c\wedge d=0$, a contradiction.

## 4. Independent a,b

Since H vanishes on A, its degree-six term vanishes after averaging. Comparing three full blocks gives $a\wedge b\wedge d=0$. Hence d belongs to the mask plane. If that plane has no unit vector the coupled-tail proof of Report 26 applies directly. Otherwise let e be a unit mask in the plane. Since $|d|\ge4$, the pair d,e is a basis. Change the two factors of g accordingly by an invertible two-by-two binary substitution. The product changes by a linear combination of the factors, absorbed into w,c. Thus for new u,v,
$$g=(u+dG)(v+eG),\qquad
H=D\big[w+cG+(1+X)(v+eG)\big],\qquad X=x+u.$$
The second equality uses $D^2=D$. We claim $c\in\langle d,e\rangle$.

Use t for the ten optimal coordinates, so that $G_i=t_it'_i$. Identify each mask with its alternating two-form on these five pairs, denoting those for d,c,e by $D_2,C_2,E$. Write $T_{s1},T_{s2}$ for the two coordinates of site s, which are linear functions of t. Use the sum modulo two on each fibre as the averaging operator, denoted by a bar. All fibres have odd size and every free reading has affine average. The average of a product of j free readings has degree at most j, also when one local pair and label are held fixed. These are the coordinate facts of Report 26.

The only formal degree-five term in H is $X(dG)(eG)$. The linear part of $\bar X$ can involve only the two coordinates of block e. Indeed for each other block i there is a block of d outside e and i, and comparing its full pair, the e pair and one coordinate of i gives the corresponding coefficient zero.

If X varies on a fibre of site s, take the difference for two such labels, fixing that local pair and averaging on the others. All terms of degree at most four before differencing have degree at most three afterwards since every changed free reading changes by a constant. The degree-four term from the leading contribution therefore gives
$$ D_2\wedge E\wedge T_{s1}\wedge T_{s2}=0 .$$
Thus the local two-dimensional span must meet the e pair nontrivially. Otherwise quotient the space of linear forms first by the e pair. The projected $D_2$ still has rank at least six, because at least three of its pairs remain. Quotient by the images of the two local forms, independent by assumption. This reduces rank by at most four, since one basis deletion removes one row and one column. The final projection of $D_2$ is nonzero, contradicting the wedge identity by extension of the four independent forms to a basis.

Now average H and set both t coordinates of block e to zero. The factor $eG$ disappears. The restricted $\overline{Xv}$ has degree at most one. To see this, write each free form as a constant plus a sum of local forms. Then $\overline{Xv}+\bar X\bar v$ is a sum of local discrepancies, since the other terms factor by independence of the fibres. Each discrepancy vanishes if X is constant on every fibre of that site. Otherwise its quadratic term is a multiple of $T_{s1}\wedge T_{s2}$ and disappears on the e restriction just proved. The product $\bar X\bar v$ is affine on that restriction as well.

In the remaining averaged identity the degree-four term is now precisely $D_2\wedge C_2$ restricted off e. Indeed the only terms using two whole mask factors after dropping $eG$ are $(dG)(cG)$, the product $(dG)Xv$ has averaged degree at most three there, and the other terms are of degree at most three. Thus c off e is a multiple of d off e, proving the claim.

Finally write $c=\eta d+\nu e$. Fix X at its origin value, kill $eG$ by one free operand test, and fix the remaining free expression $w+\eta x+(1+X(0))v$ at its origin value. The bracket of H is then $\eta D$ plus a constant. This yields the simultaneous contradiction of Section 2.

This proves the theorem on the original six labels. For seven products at least one answer parity must still be available at product six by cancellation of the last product. The argument here does not show that this six-product parity has an optimal five-product sublist.
