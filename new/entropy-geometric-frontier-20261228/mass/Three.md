# The smallest record for the original answer

[Report 27](README.md) · [All settings](three.json) · [Checker](three.py) · [Ranks](three.log) · [Lean](lean/Three.lean)

## 1. A sharp inverse with three outputs

Hold the **answer** fixed. At any initial delay $j$ use the original four-slide sign on the active part and the original 269 plus and 17 minus flat signs. Retain the original name and this one answer long enough to form a record. Allow deterministic functions of this pair for the conditional projection. Each new record below has just three outputs. No test changes a sign, reads the private phase, moves a flat, selects the event law or uses a mass as input.

**Theorem.** On strictly positive laws the counted law is the only one for which the 4,381 specified scalar crossings hold. With the source's conditional fairness just the first 286 suffice. Neither assertion needs an additional original crossing. Three is the smallest output alphabet of any single record that can cross at the target, even allowing the whole raw word and finitely many extra fair bits. The numbers of scalar readings are sharp for a locally Lipschitz inverse on the respective open probability simplices. Removing any one reading in either square construction leaves nearby positive alternatives satisfying all the others exactly.

A record is a partition used for $P$ in the signed compression. All residuals are exact population quantities. The outcome may be used in making the partition. This is an analysis of a retained joint observation, with no claim of advance prediction. Physically, keep the name and the [two address readings](native/Native.md) yielding the four-slide answer, or the original flat answer. Designate some name and answer pairs for one common cell. Outside it disclose only the sign. This is finite grouping of already distinguished results. It uses neither a native probability operation nor irreversible erasure as a free reversible turn. If the experiment admits only the pre-answer register, this access is extra.

There is a precise need for both splitting and merging. At the count, coarsening just the original name can only raise the unresolved variance, and refining that name can only lower it. At fixed depth a crossing fixes the variance uniquely. Equality for nested records is equivalent to agreement of their conditional means by orthogonal projection. Thus a crossing coarsening can join only identical means. A crossing refinement must keep every subcell of an address balanced. Either property persists at **every** fair active law, with arbitrary flat weights. Consequently even all such nested records passing at the count still admit the 285-parameter family of Appendix A. The new records generally split a name by its answer and merge across names.

## 2. The arithmetic lower bound

At the counted point the mean sign is $6/7$, the negative share $1/14$. For any record with unresolved variance $U$, $d^2+U\le1$. The crossing residual
$$
 R(d,U)=3(d^2+U)^2-64U
$$
decreases in $U$ with derivative at most $-58$. Hence crossing at this depth forces $U=4/147$ and the variance of the conditional means is $1-16/21=5/21$. A constant record fails.

Give the counted law integer units with total $T=294\cdot2^k$, using $k=9$ on the raw packet. With a two-cell record let one cell contain $s$ units including $q$ negative. The variance of the two conditional means is
$$
 \frac{4(q-s/14)^2}{s(T-s)}=\frac5{21}
 \quad\Longrightarrow\quad 3z^2=35s(T-s),\qquad z=s-14q .
$$
There is no integer solution with $0<s<T$. While $4$ divides $T$, odd $s$ would give $1$ on the right modulo four, impossible. Thus $s,z$ are even. Divide the three lengths by two and continue down to $T=294$. When $7$ divides $T$, first $7$ divides $z$, then $7$ divides $s$ by cancelling a seven in the equation. Divide the lengths by seven twice, reaching $T=6$. Reduction modulo three forces $s=3$, hence $z^2=105$, impossible modulo nine. This proof is [kernel checked](lean/Three.lean) for all $k$. Finite dyadic randomization simply increases $k$. The bound concerns the record alphabet, not the binary answer or the physical memory used to prepare the record.

## 3. Only the mixed cell costs area

If the mixed cell contains positive mass $p$ and negative mass $q$, the two outside cells are pure. Its contribution is the entire area divided by $\pi$,
$$
 H(p,q)=(p+q)\left(1-\frac{(p-q)^2}{(p+q)^2}\right)
       =\frac{4pq}{p+q}.
$$
This $H$ denotes unresolved variance here. It strictly increases in each argument. At one delay all partitions of this same answer share the same depth. Consequently two successful crossings have **equal mixed-cell costs**. This is the geometric comparison used below. No cross-delay equality of depth is presumed.

**First 285 records, delay zero.** Choose four positive flats and four negative flats for the mixed cell, with everything else disclosed by sign. To compare all positive weights, replace the first positive by each outside positive in turn. Then replace each of the other three originals, one at a time, by the same first outsider. Use the analogous negative substitutions from the original list. Including the initial list gives $1+268+16=285$. Strict increase forces equal masses within each sign class, say $x$ and $y$.

**Record 286, same delay.** Put six positive flats and three negative flats in the mixed cell. Equality $H(4x,4y)=H(6x,3y)$ gives $96xy(x-y)=0$ after clearing denominators. Thus every flat weighs $x$ and the common variance is $8x$.

Under the conditional fair signs the depth is already $252x$. Crossing becomes
$$
 3x(252^2 x+8)^2=512 .
$$
The left side increases strictly on $x>0$. Its unique solution is $x=1/294$. This determines the entire fair law. For unknown signs keep $x$ free.

## 4. The remaining 4,095 records

Let $n_i(j)$ be the **unconditional** probability that the active address is $i$ and answers minus after delay $j$. Use the eight edges of a triangle on addresses $0,1,2$ together with the five edges from 0 to addresses 3 through 7. For each edge $il$ the mixed cell contains four positive flats, three negative flats and exactly the negative answers at addresses $i,l$. Use these eight records at all 512 delays, omitting just edge $07$ at delay 511. The old answer at the selected delay is unchanged.

At delay zero the common cost gives
$$
 H(4x,3x+n_i(0)+n_l(0))=8x,\qquad n_i(0)+n_l(0)=x .
$$
The triangle forces all three entries to $x/2$ and the leaves follow. Total negative mass is now $21x$. The remaining equation is
$$
 3((1-42x)^2+8x)^2=512x .
$$
For $0<x<1/286$ the inner expression is positive and strictly decreasing. The unique solution is $x=1/294$. This determines the scale from the shell without supplying either aggregate.

At each delay 1 through 510, equality between the eight costs forces all $n_i(j)$ equal to some $n$, by the same triangle. Here $0<n<x$ since total active mass is $8x$. The depth $1-34x-16n$ stays positive and decreases, and $H(4x,3x+2n)$ increases. Hence the residual strictly decreases. It vanishes at $n=x/2$.

For the last delay, use the identity
$$
 \sum_{j=0}^{511}\sum_{i=0}^{7} n_i(j)=256a .
$$
It holds for every measure since each phase has 256 minus answers across the list. It is a column sum, with no visit frequencies assumed. Thus the last negative active total is $4x$, fixing depth $6/7$. Each of the seven remaining records must have variance $8x$. The triangle with four leaves fixes the first seven entries. Subtraction fixes the eighth.

Finally the negative indicator $(1-f)/2$ gives an invertible $512$ by $512$ real matrix of translates. Indeed the signed trace supplies all nonconstant frequencies by [Report 26](../triangle/Transport.md), and the indicator has sum 256. Each address therefore has the unique raw solution $x/512$ at every phase. Conversely this solution gives $H(4x,4x)=H(6x,3x)=8x$ and depth $6/7$ throughout. Every one of the three cells is occupied.

## 5. Stability, necessity and the actual size of the experiment

The 286 flat masses and 4,096 numbers $n_i(j)$ are invertible linear coordinates before normalization. Use the normalization equation in section 4, with $a=1-\sum x_i$. Adjoin it to the 4,381 residuals. The resulting square derivative at the counted law has trivial kernel.

* At delay zero subtract residuals. The depth terms cancel and the same nonzero variance derivative multiplies each cost difference. Single replacements force equal differentials inside each flat sign class. The asymmetric comparison forces their equality across signs since the factor $96xy$ is nonzero. Write the common differential as $dx$.
* The edge differences against the anchor give $dn_i(0)+dn_l(0)=dx$. The triangle fixes $dn_i(0)=dx/2$. The strictly negative derivative of the scale equation gives $dx=0$. In the fair-only construction the strictly positive derivative of the divided scale equation has the same effect.
* In each complete later block, differences first give equal differentials across addresses. The common residual has strictly negative derivative along that line. In the last block normalization fixes the sum differential at zero. Thus depth has zero differential and the edges followed by subtraction give zero on all eight coordinates.

The inverse function theorem gives a smooth local inverse, hence a local Lipschitz bound after restriction. In particular every sufficiently small change of a single residual with the others zero is attained by a nearby positive normalized law. Removing that test loses exact uniqueness. Conversely, for a differentiable measurement map a local Lipschitz inverse at the target requires an injective derivative. Otherwise moving a distance $t$ along a kernel direction produces only $o(t)$ change. This proves the stated minima for stable scalar recovery. An isolated zero of a singular system need not have this property.

The [exact control](three.py) checks the negative indicator by modular polynomial division and the derivative by modular elimination. In order the diagonal blocks have sizes $294$, then 510 blocks of size 8, then one block of size 8 including normalization. They have full rank modulo $1{,}000{,}003$, hence over the rationals. All nine test laws are evaluated at all settings. The theorem prices exact real readings locally. It gives no finite sample guarantee or global condition number.

The smaller output alphabet uses many different partitions. In exchange for retaining the original 294-name projection as well, one can use just the first 286 flat tests, eight edges at delay zero and the **one mean residual** on that projection. The first 294 tests fix the aggregates. Then Appendix A forces uniform conditional phases, and $n_i(0)=x/2$ fixes the address masses. The mean is computed from the delay list. This last procedure is an exact zero test with a quadratic step, outside the stability lower bound.
