# Where the dimensions enter

The [historical ideal example](../../../3-studies/exchange-and-witnesses/exponential-29199/Read.md#the-seven-state-witness-and-generalization) gives two whole binary axes after translation. The [six-state theorem](README.md) suggests two separate questions. Can we use other axis sizes? Can any larger binary space have one unordered explanation per nonzero gap, even without axes?

## One common law on two axes

Take positive dimensions $a,b$, set $m=2^a,n=2^b$, and allow every point on either coordinate axis in $\mathbb F_2^a\times\mathbb F_2^b$. Give all points off that union zero mass. Require independent draws with the same law and uniform **conditional** nonzero gaps, with collisions of probability less than one.

As for [the seven sites](SixLaw.lean), the mixed gaps force constant positive weights $x$ on the first punctured axis and $y$ on the second. Write $z$ for the weight at their intersection. Each nonzero pure gap has two ordered representations involving zero and $m-2$ or $n-2$ other ordered representations. Hence

$$2xy=2zx+(m-2)x^2=2zy+(n-2)y^2.$$

After division, $mx=ny=2(x+y-z)$. Normalization gives $1=z+(m-1)x+(n-1)y=3(x+y-z)$. The unique candidate is

$$x=\frac{2}{3m},\qquad y=\frac{2}{3n},\qquad z=x+y-\frac13.$$

It passes exactly when $1/m+1/n\ge1/2$. For powers of two this means $a=1$ or $b=1$ or $(a,b)=(2,2)$. A one-dimensional axis always leaves positive mass at zero. **Only the two planes of dimension two force the centre out.** At $(1,1)$ the three weights are all $1/3$. At $(2,3)$ the required centre weight is negative, even though every nonzero gap is available.

[Axes](Axes.lean) solves the scalar system. [AxesCounts](AxesCounts.lean) derives it from the full ordered convolution on two nontrivial finite abelian groups, using sums there. [AxesXor](AxesXor.lean) specializes to binary coordinates and proves the collision identity, existence, uniqueness and zero-centre test. [Different preparations](Different.md) examines the separate role of the common law in dimension four.

## Exactly one unordered pair per gap, with no axes assumed

Take a set $D$ of $k$ distinct points in $\mathbb F_2^d$, $d>0$. Suppose each nonzero word is the XOR of exactly one unordered pair in $D$. Then the **only** possibilities for $(k,d)$ are

$$ (2,1),\qquad (3,2),\qquad (6,4). $$

All three occur. Use the whole binary line, any three points in the binary plane and the six noncentral points [already checked](Incidence.lean). Thus six is the largest such set in any Boolean cube.

Counting ordered pairs gives $k(k-1)=2(2^d-1)$. To see why this arithmetic condition alone is insufficient, take a nonconstant parity character $\chi$ with values $\pm1$. Then

$$\left(\sum_{x\in D}\chi(x)\right)^2
=\sum_{x,y\in D}\chi(x+y)=k+2\sum_{g\ne0}\chi(g)=k-2.$$

The common absolute value $m$ of these integer sums is an integer. For $k=2$ the count gives $d=1$. Otherwise $m>0$ and the count implies $k<2^d$. Take a missing point $w$. Summing over all characters at $x+w$ and then over $x\in D$ gives

$$0=k+\sum_{\chi\ne1}\chi(w)\sum_{x\in D}\chi(x).$$

Thus $m$ divides $k=m^2+2$, so it divides two. This leaves $m=1,2$, giving the two remaining pairs. For example the counting equation also permits $k=91,d=12$, but $89$ is not a square.

[Perfect](Perfect.lean) proves the argument from finite sign-table identities. [PerfectCube](PerfectCube.lean) proves those identities by coordinate cancellation and starts `Perfect.perfect_sizes` directly from a finite subset and the ordered XOR counts for nonzero words. The theorem concerns **exactly one pair**. It places no such dimension ceiling on [saturation](../IDEALS.md) with repeated explanations or on arbitrary distributions. No preparation law is used in the counting theorem.
