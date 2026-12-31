# Exact comparison under a bound on shared returns

[Receiver](receive.py) · [Finite audit](price.py) · [Costs](checks.json) · [Origin 47](../resident/peer/Origin47.md) · [Back to the reduction](../REPORT-41.md)

## 1. What is independently checkable?

Fix the calibrated binary cubic contract of [Certification-gap](../resident/peer/Certification-gap.md). Work in a paid orthonormal chart of dimension $r$. The extra physical class here is a list of $N\le r+k$ actual shared contributions $w_i$, with repeats allowed. It is held fixed across the relevant calls. Let $W$ have columns $w_i$. In this chart
$$
WW^t=I,\qquad M_xy=W D_{W^t x} W^t y,\qquad D_b=\mathrm{diag}(b).
$$
The unit is $c=\mathbf1$. Check $M_c=I$ separately. Positivity is optional here. The list budget counts every slot before cancellation.

These conditions have a structural verification distinct from testing associativity. On a specified installation count the independent paths including every bypass, check common incidence of the two outer turns and inclusion once before summation, check the transfer on a basis and the unit action on a basis. The latter two gross bills are $r$ vector launches each, up to $2r^2$ scalar readings, plus access, chart and arithmetic. With an even number of lanes the three-turn correction is as in [the native construction](Positive.md). An odd population has an additional known middle term. This check uses the actual echo law and a continuing wiring constraint. A signed ticket merely asserting the list or its length does not establish it. [Contact](Contact.md) treats fresh delivery. A noninvasive observer with only cubic values cannot count actual contributions, since adding two identical contributions is invisible. Giving the table to the receiver would change the query problem too.

## 2. Quadratic deterministic certificate for every fixed excess

**Theorem.** For fixed $k$, a proposed orthonormal frame can be verified exactly against the full product in deterministic polynomial time and $O_k(r^2)$ scalar calls. No prior basis-reuse test is required. It suffices even to have the following weaker mathematical constraint. For each tested selector whose full multiplier is the proposed projection, every cross matrix below has rank at most $h=\lfloor k/2\rfloor$. The installed bound above implies it without assuming the verdict.

**Cut lemma.** Suppose $M_x$ is the orthogonal projector onto $P$ along $Q$. Partition $W=[A,B]$ by whether $w_i^t x$ is one or zero. Thus $AA^t=P$ and $BB^t=Q$, using the same symbols for subspaces and their orthogonal projectors. Let $A$ have $\dim P+t$ columns. By the rank inequality for a product,
$$
\dim P\le\mathrm{rank}(A)\le\dim P+\lfloor t/2\rfloor.
$$
Indeed $2\,\mathrm{rank}(A)-\#A\le\mathrm{rank}(AA^t)$. Since the image contains $P$, $\mathrm{rank}(QA)\le\lfloor t/2\rfloor$. Similarly $\mathrm{rank}(PB)\le\lfloor(k-t)/2\rfloor$. For every $z$,
$$
P M_z Q=P A D_{A^tz} A^t Q+P B D_{B^tz} B^t Q
$$
has rank at most $h$. There is no hypothesis that $M_z$ itself projects. Compare the complementary rank budget of Origin 47 §1. Here a **successful** split also restricts how much coupling can remain invisible.

**Verifier.** Validate the proposed chart first. Begin with all its coordinates in a cell. Work inside a cell of size $s>3$ that has already been proved an orthogonal ideal with zero cross products to the exterior. Bisect the proposed axes as evenly as possible.
1. Let $x$ sum the left axes. Verify its multiplier equals the proposed projection inside this cell. The alternating difference from the proposed cubic kills the cell unit and, in this contraction, $x$. The unit in an isolated cell is the projected $c$. Thus $\binom{s-2}2$ pairs in a complement suffice. The global $M_x$ is now known, zero on the exterior.
2. For $z$ in a basis of this cell, test whether $C(u,v,z)$ vanishes for $u$ on the left and $v$ on the right. Its matrix is a restriction of the cut lemma matrix, with the rest of the world in $Q$. Use the hitting list below. The two half-units annihilate the cross readings in every leg by step 1 and the unit identity, so one can omit one axis on each side. Each of $O_h(s)$ pairs needs at most $s-2$ probes. Any mismatch refutes equality to the proposal.
3. If all pass, every mixed triple vanishes by symmetry and linearity. Hence the two cells really are orthogonal ideals. Recurse. At size at most three the alternating difference on the quotient by the cell unit is identically zero.

This induction applies the *original global* budget at every cut. No budget is silently transferred to a truncated list. The sum of squared cell sizes in the balanced tree is $O(r^2)$. The choices on the agreement path are fixed given the proposal. Thus a nonadaptive certificate also works.

**Explicit hitting lists.** For rank one, the cross form is the product of two unknown nonzero linear forms, extended by zero to the other side. Choose binary rows meeting every two nonzero forms simultaneously at one. On $n$ bits one construction groups blocks of $m$ bits as coefficients of a polynomial over $\mathbb F_{2^m}$ of degree at most $d=\lfloor(n-1)/m\rfloor$, with smallest $m$ such that $2^m>2d$. Evaluate at $2d+1$ distinct points. Any two nonzero polynomials are both nonzero somewhere. At each point compose with a greedy list of binary linear functionals hitting every pair of nonzero symbols. A random functional hits at least a quarter in expectation, so greed uses $O(m)$ rows in time polynomial in $2^m$. Total $O(n)$. Transpose these composite functionals into probes. [receive.py](receive.py) implements this for $k\le3$, including a shorter direct greedy version at small size.

For fixed higher rank, write a nonzero cross form as $\sum_{i=1}^d a_i(u)b_i(v)$ with $1\le d\le h$ and independent families on each side. It suffices to hit any consistent pattern on up to $2h$ independent binary linear forms on $n$ joint coordinates. Choose $m$ with $2^m>(2^{2h}-1)\lfloor(n-1)/m\rfloor$ and take one more evaluation point than this right side. The nonzero sums of the forms, encoded as polynomials of coefficient blocks as above, cannot collectively vanish at every point in the sense of covering all points by their roots. At some point **all** nonzero sums survive. The symbols are then binary independent, so the desired pattern is attainable by a functional. Greedily cover all independent tuples and patterns at this inner dimension, removing at least $2^{-2h}$ of the remaining conditions each step. There are $2^{O_h(m)}$ conditions and $O_h(m)$ steps. This gives $O_h(n)$ probes, with a polynomial construction for fixed $h$. Rank zero needs no probes. This generalization is a proof, the executable specializes to $h=1$.

**Discovery without a supplied frame.** Use any untrusted proposal once, then on discrepancy discard it. Run $2\lceil\log_2(r+1)\rceil$ independent full reuse trials (skip below five), refusing on a witnessed failure. Use [the recursive split decoder](../resident/peer/Quadratic.md) as a candidate generator with idempotence, nontrivial split and nonalternating child checks. Verify the result by the balanced cuts above. On a true frame, every step succeeds and the potential argument of that paper bounds expected generation by $r(r-1)$. On an invalid product the probability of reaching the $O(r^3)$ generator is at most $(37/64)^{2\lceil\log_2(r+1)\rceil}\le 1/r$. Verification is exact regardless of the random choices. This yields a **zero-error, expected quadratic, polynomial-time** combined receiver even on invalid instances. Information from the included true frames gives the matching $\Omega(r^2)$ in worst-input expectation. This lower bound concerns discovery, not checking a given frame. Randomness is an explicit resource for this efficient expected bound. The seeded replay demonstrates paths. Adversarial choices still give exact answers but can cost cubic.

For comparison there is a fixed deterministic $O_k(r^2)$ acquisition panel with potentially exponential preprocessing and decoding. There are at most $\sum_{i=r}^{r+k}2^{ri}$ lists. Each distinct pair of calibrated products differs on at least $21/64$ of uniform scalar triples by successive contraction of a nonzero alternating form. Repeatedly choose a triple separating at least this fraction of surviving unequal pairs. This extends the peer finite-panel argument to invalid lists. The efficient cut verifier requires no catalogue.


## 3. The sharp whole-selector price with two or three spares

Here a question compares **one entire multiplier** to the proposal. The rank cost above counts individual trilinear scalar readings instead. No charge restriction is imposed on columns in this section.

**Normal form.** At most three excess shared columns allow just the following alternatives.

* A frame.
* Free coordinate lines and one core obtained by compressing ordinary multiplication on three odd groups $A,B,C$ to the subspace of equal group parities. At least two groups have size at least three.

To prove it, separate even-weight columns. The unit implies the odd columns alone have transfer identity. The at most three even columns have outer products summing to zero and their matrix has rank at most one by the rank inequality. They cancel even in the cubic. For the odd columns $W$, the projection $W^t W$ fixes the all-ones word, so $\ker W$ is nondegenerate alternating of dimension zero or two. At dimension zero the list is orthogonal. Otherwise take a symplectic basis $k,l$ of the kernel and group slots by $(k_i,l_i)=10,01,11,00$. The first three sizes are odd by the two self-pairings and one mutual pairing. The fourth group supplies free lines. Conversely these constraints give exactly such a projection. The row space is the equal-parity space, and any orthonormal chart of it gives an admissible list since it contains the all-ones vector.

Write a core selector as $t\mathbf1+(a,b,d)$, with the residuals even on the three groups. In the isometry $W^t$ these alternating even spaces are orthogonal to each other and the common unit line. With $D=D_{W^t x}$,
$$
K_x=W D (kl^t+lk^t)D W^t.
$$
The two projected vectors are represented by $a+d,b+d$ in the orthogonal sum. Hence $K_x$ vanishes exactly when at most one residual is nonzero. With at least two nontrivial groups one can therefore violate reuse. Otherwise the product is a frame by rigidity.

**Exact signature test.** Let $m$ proposed selectors label each candidate axis by its $m$-bit signature. A panel forces equality iff

* every signature appears at most twice, **or**
* precisely one signature occurs three times, all others are singletons and after deleting two copies of the triple, the remaining signatures are affinely independent over the binary field (no nonempty even submultiset with zero sum).

A block of four already permits a different genuine frame by the four-axis complement change. At sizes at most three another genuine frame is impossible by joint diagonalization, since every binary orthogonal basis in those dimensions permutes the axes. For a passing nonframe each selector is constant on the core except possibly one group. Any two such nonconstant groups must coincide. Indeed every linear combination of the tested multipliers is a projection because all are the proposed diagonal masks. Two distinct groups violate this for their sum. If all are constant the core itself has dimension at least five in one block.

Call the active group $A$. Split the core into a standard $|A|$-space
$$
u\mapsto (u,\mathrm{parity}(u)\mathbf1_B,\mathrm{parity}(u)\mathbf1_C)
$$
and the two remaining even spaces. On the first space each tested operator acts as the ordinary coordinate mask $u$. This follows by pairing against another vector in the display, since the two parity contributions cancel. On the two even spaces it acts by parity of $u$. Their common signature $T$ is therefore the XOR of the odd list of active axes. At least two dimensions at $T$ belong to these nonzero-in-total alternating spaces. The joint $T$ block must also contain a line to be nonalternating in the proposed chart. Under maximum multiplicity three this forces one inactive group of size three and the other of size one. Delete the alternating pair. The remaining signatures contain an odd sublist of size at least three with XOR $T$. This supplies a nonempty even dependence by appending the surviving $T$ or deleting it if already used.

Conversely given such a dependence after deleting two copies of $T$, toggle the surviving $T$ to obtain an odd active list of size at least three and XOR $T$. Use the displayed model with that list, inactive sizes three and one, and all other lines free. The inactive alternating plane together with the surviving norm-one $T$ line is a standard three-space with scalar tested action. Match an orthonormal basis of it to the three proposed axes. All tests agree and the product is invalid. A second repeated signature always gives a dependence. This proves both directions.

Thus at $m\ge1$ the maximum size is $2^{m+1}$, since the exceptional triple case has at most $m+3$ axes. For $r\ge4$ the optimum is
$$
\boxed{\lceil\log_2\lceil r/2\rceil\rceil}.
$$
Use paired equal signatures. Adaptation cannot improve the approving path. For zero or one spare the corresponding denominator is three. With no structural bound the price is $r-3$, by the quotient dimension criterion in [learned](learned/README.md). At six the paired masks are 12 and 48. Product **432** from the actual positive ten-slot bank agrees with both masks of the identity. The cutoff cannot be extended by even one further slot at this rank.

## 4. Six dimensions, sharp scalar prices

Under at most three spares, a nonframe at six must have group sizes $3,3,1$ and one free axis. This is precisely the five-dimensional exceptional algebra plus a line by the even-space computation, so the list population comprises **32 frames and 320 nonframes**. [audit.py](audit.py) constructs real lists by isometric changes of chart, starting from one such core. Counting distinct results meets the independent [orbit upper bound](detect/README.md). The 20 basis-passing false products form only a subset.

In the lexicographic ten independent defect bits of the peer chart, use these decomposable scalar rows, decimal with low bit first.

| Contract | Fixed rows | Price |
|---|---|---:|
| Is the product the standard frame? | 507, 759, 893, 990, 998 | 5 |
| Return its frame or refuse | 7, 56, 448, 217, 75, 512 | 6 |
| All calibrated forms, frame or refuse | ten coordinate rows | 10 |

[price.py](price.py) checks every row against a realizing triple ([explicit numbers](checks.json)), every candidate, and all three-row prefixes among the 155 nonzero admissible rows for equality. For each such prefix it intersects the rows hitting **all** still-confusable rivals. This intersection is always empty. Repeats and shorter panels cannot help. Adaptation follows the standard proposal transcript. Chart conjugation gives the same price for any proposed frame. The combined task needs at least 33 distinct leaves, giving six even adaptively. The fixed six answers reserve 32 distinct labels for frames, each disjoint from all nonframes. They need not identify every invalid input.

The signature checker also searches all sorted signatures with a zero first entry through three selectors at five and six. It compares the theorem to the actual products, without exploiting a promised successful basis test. The generic algorithms are tested separately from these optimal small panels.
