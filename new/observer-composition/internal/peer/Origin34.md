# 34 · What all the makers of one mark can identify

[Known table](REPORT-31.md) · [Count](REPORT-32.md) · [Lean](partition/Star.lean) · [Exact enumeration](partition/stars.py) · [Native specimens](partition/Stars.obl)

**One output can have every possible authenticated fresh maker and still leave exactly $r-2$ bits of ambiguity in the comparison law and its partition. Two distinct outputs with complete sets of such makers determine both.** No test of unseen negative encounters is needed. The distinction between bare and authenticated receipts is essential.

## 1 · The experiment

Work in disclosed binary coordinates of even dimension $r$. Both the nondegenerate alternating comparison $B$ and its plus refinement $Q$ are unknown. The coordinate sum is known. A bare successful production $(x,y,z)$ tells us $z=x+y$ and $B(x,y)=1$. Even all such receipts cannot select among the plus refinements of $B$ by [31](REPORT-31.md).

An **authenticated fresh receipt** additionally guarantees that the inputs were members of one common safe preparation attaining the maximum of [29](REPORT-29.md). Equivalently for this inference problem, take the plus prior and the two genuine zero-class labels. It suffices to have the roles at the time of the call in that common chart. Old marks in an untyped pool cannot be presumed fresh. A copy of a receipt adds no equations.

One such receipt is exactly the three constraints $Q(x)=Q(y)=0,\ Q(z)=1$, since polarization gives the hit. For any sample the general test is to keep the quadratic polynomials with no constant term satisfying the labels, then impose nondegenerate polar form and positive Gauss sign. Before that last filter these are linear equations in the $r+\binom r2$ coefficients, using squarefree monomials of degree one and two. Uniqueness after the filter is necessary and sufficient. This neither prescribes a sampler nor assumes that every possible label eventually appears.

For $z$ marked, call the collection of its distinct unordered fresh pairs a **star**. It is complete at exactly $k/2$ different unordered pairs, $k=(2^r+2^{1+r/2})/4$. The first-maker set $E_z$ then has size $k$, by [32](REPORT-32.md). Counting both inputs of one pair uses the known symmetry and does not assert that the reverse ordered encounter occurred. This is an algebraic certificate from distinct positive labels, with no external completion flag. It says nothing about other outputs or separate instances with identical labels.

## 2 · The exact remaining ambiguity

Put $b(x)=B(z,x)$ and $H=\ker b$. Every first maker satisfies $b(x)=1$. Since $k>2^r/4$, these points affinely span the entire hyperplane $b=1$. Thus that row is known. Within the hyperplane the observed set is exactly the zero set of $Q$ by the count. It determines $Q$ on the whole hyperplane, including its complement there.

**Theorem.** The compatible laws are exactly

$$Q_h(x)=Q(x)+(1+b(x))h(x),\qquad
B_h(x,y)=B(x,y)+b(x)h(y)+b(y)h(x),$$

where $h$ is linear, $h(z)=0$, modulo adding $b$. Equivalently the free parameter is a linear functional on $H/\langle z\rangle$, dimension $r-2$. All these choices give different comparison tables.

*Proof.* Take another compatible pair $P,G$, hence $G(z,-)=b$. Pick any $a$ with $b(a)=1$. For $x\in H$, $a+x$ and $a$ both lie in the known hyperplane. Polarization yields

$$P(x)+Q(x)=G(a,x)+B(a,x)=h(x).$$

This linear difference vanishes at $z$. Off $H$ the difference is zero. Conversely $x\mapsto x+h(x)z$ is an involutive linear map, and $Q$ precomposed with it is precisely $Q_h$ because $Q(z)=1$. This preserves sign and nondegeneracy. It leaves the first star intact. Polarizing gives the displayed $B_h$. Two parameters agree exactly when their restrictions to $H$ coincide. Comparing any $a$ outside $H$ with $x$ in $H$ detects every difference in these restrictions. This proves the claim. [Lean](partition/Star.lean) verifies the shear, its inverse, the polar formula, the converse and the label test.

**Residual test.** Given any further genuine class labels in this chart, take the span $W$ of the images in $H/\langle z\rangle$ of just the labelled points lying in $H$. Then exactly

$$2^{r-2-\dim W}$$

laws survive. This is the annihilator count from the formula above, written relative to one compatible solution. Each additional scalar comparison supplies at most one linear constraint, read from $B_h$. The remaining choices are an exact worst-case bit count for specifying a law. No probabilistic assumption enters.

## 3 · Sharp additional costs after one complete star

These are **existence minima** for genuine receipts with suitable operands, not worst-case numbers of requests to find them. For $r=2$ one unordered receipt already suffices. For $r\ge4$ the quotient $H/\langle z\rangle$ is symplectic, since $H^\perp=\langle z\rangle$.

| Additional evidence | Minimum | Reason |
|---|---:|---|
| Scalar comparison outcomes, even if required positive | $r-2$ | One linear equation each |
| Fresh pairs allowed to produce any further marks | $(r-2)/2$ | Two independent labels per pair can be attained |
| Fresh pairs all producing the same $w$ with $B(z,w)=1$ | $r-2$ | Exactly one input lies in $H$ |
| Fresh pairs all producing the same $w\ne z$ with $B(z,w)=0$ | $r-3$ | The output gives one common direction |

* Scalar attainment uses one fixed $a$ outside $H$ and representatives of a quotient basis. Add $z$ to each representative as needed to make its comparison with $a$ positive.
* For unrestricted further pairs take a symplectic basis of the quotient. Each class has a unique fresh representative because adding $z$ toggles the charge within $H$. Pair those representatives along the basis planes. Their comparisons remain positive. Each pair contributes two independent classes and the output is their sum.
* For a hitting mark $w$, every pair has one input in $H$ and one outside. Every possible input in $H$ projects to a quotient class. These classes span by the two-star argument below. Select a basis.
* For a silent second mark $w\ne z$, the quotient class $\bar w$ is nonzero. A pair contributing two inputs in $H$ supplies $\bar x,\bar x+\bar w$. The others supply only the output class. Thus $j$ pairs give dimension at most $j+1$. All quotient classes hitting $\bar w$ have a unique fresh lift in $H$ and give valid pairs with that sum. These classes span the quotient because a nonzero linear functional's one-set spans. Choose $r-3$ whose images form a basis modulo $\bar w$. This attains the bound.

**Why two distinct complete stars suffice.** The difference of two compatible quadratic polynomials vanishes on both known affine hyperplanes. If nonzero, its support would have to be in their common silent subspace, of size $2^{r-2}$, and omit zero. The two rows are independent by nondegeneracy. A nonzero degree-at-most-two Boolean polynomial cannot have support smaller than $2^{r-2}$. If it has a quadratic cross term, fix the other coordinates and sum over the remaining square. That sum modulo two is one. An affine nonzero function has weight at least half. This contradiction proves the claim and the spanning assertion for the hitting case. Equivalently the second star exhausts the remaining linear ambiguity.

## 4 · Native countermodel and acquisition boundary

In rank four, $z=3$ has the three unordered pairs $(1,2),(5,6),(9,10)$. Take the four shifts $h=B(v,-)$ with $v=0,4,8,12$. The [native file](partition/Stars.obl) gives four orthogonal specimens, with lifted tags and a shared probe restricting to the reference on each. Comparisons are internal to each specimen. A separate positive test uses the first maker against the produced value. This matters because the native silent result is zero and a zero probe response alone would be ambiguous.

| Extra pair | Sum | Surviving $v$ |
|---|---:|---|
| None | — | 0, 4, 8, 12 |
| 4 and 8 | 12 | 0 |
| 4 and 9 | 13 | 0, 4 |
| 5 and 8 | 13 | 0, 8 |
| Both pairs making 13 | 13 | 0 |

The pair 4 and 8 hits in all four specimens. Its **freshness** singles out the reference. [Native outcomes](evidence/fresh-star-native.txt) check roles and positivity separately. [All 280 rank-four law and chart combinations](evidence/fresh-stars.txt) give 1,680 complete stars with exactly four alternatives each and 4,200 unordered pairs of distinct complete stars with unique answers. The fixed-coordinate constructions and every possible distinct second root were checked through rank ten.

The [positive certificate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb/new/positive-receipt-certificate/README.md) costs $c=\binom r2-r/2$ successful scalar equations for a specified nondegenerate law. [Observer 30](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6a28edef/new/observer-composition/REPORT-30.md) prices obtaining that delivery at $2c$ worst-case complete-address scalar requests for an unknown specimen. The present experiment gets extra role facts and restricts the output geometry. Its counts cannot be substituted for either scalar cost. The star can itself be exponentially large.

Finally, the completion question of [30](REPORT-30.md) survives unchanged. With $b$ independent repeatable labels, a reusable all-seen test costs $2^b$ states, or $\binom{T+b}{b}$ visited through $T$ for injective updates that work indefinitely. A retained unordered set and its count can certify a star. A single marked value cannot assert that all its possible creators actually occurred. Nor do the equations require a star to fill.
