# Sharp coverage thresholds for the ten roles

Use the two [ten-role tables](TEN.md). Call either one $G$ and use its companion to name coordinates. An appearing parity is the vector of which of the ten original roles occur oddly in a tree. Count distinct vectors over all individuals, including the ten originals.

| Alternatives to the true table $G$ | Most distinct parities in a shared history | Minimum fraction of all ordered positive parity pairs of $G$ failing the alternative |
|---|---:|---:|
| Any different symmetric zero-diagonal table | 448 of 480 | $1/5$ |
| Any different table still possible after every one of the 15 true meanings has acted | 400 of 480 | $1/4$ |
| The specified opposite table from the ten-role example | 225 of 480 | $17/32$ |

The first two rows have no advance relation or ambient-realization promise for the rival. In each row the two bounds are attained together. The last column tests each **individual equation** on formal parities, including equations whose antecedent trees would have been impossible on the rival. It is a finite fraction under equal weights, independent of any particular run or sampling law.

In particular, **449 distinct parities force the full table**, and 401 suffice with coverage of all true meanings. For the support bound alone, appearance suffices even without participation. The thresholds are sufficient in the worst case. Fewer can suffice in particular histories. The real-valued entropy of an empirical distribution supported on a common history is also bounded above by the base-two logarithm of its row's support bound. This is just the finite support inequality, with frequencies defined by counting the individuals.

## The 480 vectors and the common 225

A ten-bit vector is equivalent to a pair $(x,y)$ of five-bit masks. XOR its chosen roles as assigned in the true world for $x$ and in the companion world for $y$. This change of coordinates is invertible. The [225 jointly attained values](Data.lean) contain the full product of the two edge sets. Holding one coordinate fixed and adding two such values yields every edge in the other coordinate alone, since each edge splits into two incident edges. The five singleton masks are edges, so the image spans all ten dimensions.

In these masks the edge set $E$ consists of all five unit vectors and all ten sums of two different unit vectors. Site zero is implicit. The actual comparison depends only on $x$. The attainable set is $E\times\mathbb F_2^5$. A positive product preserves the edge condition. Conversely split any edge into two incident edges and split the first once more. The three required inputs may independently carry arbitrary edges in the other coordinate. Three site pairs can sum to any even site subset. Use a triangle for zero, repeat a pair twice to cancel it for size two, split one edge for size four, and use a matching for size six. This realizes all $15\cdot32=480$ parities. For the two specified worlds together, both coordinates must be edges, and [the shared history](BALANCE.md) attains all 225. This also shows why measuring just the 15 meanings on each side misses the obstruction.

## Why the support bounds hold

For another table $H$, let $D=q_H+q_G$ be the difference of the [two charges](SUPPORT.md) in these coordinates. It is a binary polynomial of degree at most two with zero constant. It is nonzero because the original role coordinates recover all table differences as quadratic coefficients. Every shared appearance must be a zero of $D$.

1. If the quadratic part in $y$ is nonzero, choose two $y$ directions with nonzero polar pairing. Every four-point coset of their span contains an odd number of discrepancies by cancellation of linear and constant terms. Each fibre therefore loses at least eight vectors. At most 360 remain.
2. Otherwise $D(x,y)=d(x)+\ell_x(y)$ with $\ell_x$ linear in $y$ and its coefficients affine in $x$. If any coefficient is nonzero as a function, it is nonzero on at least five edges. Indeed a linear functional on the six-site edges marks a cut of sizes $s,6-s$, of weight $s(6-s)$. Adding a constant complements this cut. The smallest nonzero weight is five. At least five fibres lose half their vectors, leaving at most 400.
3. In the remaining case $D=d(x)$. If zero on every edge, it vanishes on the units and pair sums and hence has zero linear and quadratic coefficients. Thus **at least one entire fibre is lost**. This gives the bound of 448 and rules out this case after all 15 true meanings have appeared.

## Why the pair fractions hold

A positive pair has the form $(x,y),(a,b)$ with $x,a$ meeting and $y,b$ unrestricted. There are $120\cdot32^2=122{,}880$ ordered pairs. The discrepancy in the equation is the alternating polar form of $D$.

1. If the $y$ polar form is nonzero it has rank at least two, by restriction to a positive two-dimensional plane. For fixed $x,a$ the coefficient of $b$ as $y$ varies is a translate of a map of rank at least two. It is nonzero on at least three quarters of the $y$ values. For each such $y$ half the $b$ values fail. The fraction is at least $3/8$.
2. Otherwise write $\ell_x=\ell_0+Kx$. If $K\ne0$, some component of $Kx$ marks a nonempty cut. At least 60 of the 120 ordered incident pairs touch this cut. For a five-edge star the count is $2\cdot5\cdot8-20=60$. For a larger cut there are at least eight marked edges and the first operand alone gives at least 64 pairs. For each pair touching the cut, the discrepancy is a nonconstant affine function of $y,b$. Half the choices fail. This gives $1/4$.
3. If $K=0$, only the alternating form in $x$ contributes. It must be nonzero because the original tables differ. Every site triangle contributes six ordered comparisons with the same discrepancy, the XOR of $d$ on its three edges. At least one triangle is marked since the star pairs at site zero test every basis coefficient. On any four sites the four triangle marks sum to zero. Completing a marked triangle with each of the other three sites therefore gives at least three further distinct marked triangles. The bound is $4/20=1/5$.

There is a further restriction when **every true meaning acts**. Four marked triangles would have to share a common edge. Indeed, name a marked triangle $ABC$. Each of the three remaining sites $z$ must supply exactly one further marked triangle on $ABCz$. These use the same base pair for all three sites. For instance if $ABz$ is marked, on $ABzw$ the two triangles containing both $z,w$ are unmarked, so $ABw$ must be marked too. Thus all four site triangles through one edge are marked. Every positive contact of that edge lies in one of the four and fails on the rival, precluding its participation. The number of marked triangles is even, since each edge belongs to four triangles. With all meanings participating it must be at least six in case 3. This proves the $1/4$ lower bound across all cases. This argument also handles a linear fibre term $\ell_0$ in $D$, which cancels in the comparison discrepancy.

For the specified rival, the test is simply positive comparison of the two other masks. Exactly two of 32 masks are radical and the other 30 meet 16 masks each. Thus $480/1024=15/32$ pass and $17/32$ fail.

## Sharp examples and checks

Use $x_i$ for mask bits numbered 1 through 5 and $p(y)$ for their XOR in $y$.

* $D=x_1(1+x_2+x_3+x_4+x_5)$ singles out the missing edge 01 on $E$. It marks exactly the four triangles containing that edge.
* $D=x_1 p(y)$ gives the five-edge star and attains the 400 bound. The discrepancy on ordered pairs has weight $1/4$.

Both vanish on the original ten units in either ordering of the two worlds. Thus adding either to the actual charge gives a genuine table by polarization. [census.py](census.py) verifies the charge expansion on all 1,024 vectors, connectedness of the resulting tables and the exact shared positive closures, including attainment of every allowed parity in the first two examples. New vectors are produced only from already present ones. In the cross example every true edge can participate. For each $x$ the value $(x,0)$ is present and can meet any $(a,0)$ for $a$ meeting $x$. Append those contacts if needed. The parents are positive in $G$, and charge one on the three vectors ensures positivity on the rival. A new vector implies a fresh tree. These finite histories can be extended indefinitely by the [common-act theorem](BOUNDARY.md). [Finite results](logs/census.txt).

[Weights.lean](Weights.lean) checks the cut weights, incident counts, radical-table tally, vanishing on the actual seeds and the four-point identity used above. The dimension arguments, bounds and their connection to the enumerated examples are by hand.
