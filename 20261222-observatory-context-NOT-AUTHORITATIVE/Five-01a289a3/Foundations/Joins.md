# One closure law for CLOCK and COPY

C001 and X012 look unrelated. One asks when a cohomology class becomes observable on a group. The other asks when calibrated experiments exceed a price. Both give a partially observed join operation. Here is their common reduction and a quantitative transfer.

## 1. Derive the completed record

Let $L$ be a finite join semilattice with bottom, $h$ any report, and allow every join $x\mapsto x\vee u$. It suffices to have a generating alphabet. At unlimited horizon every context is one join because join is associative, commutative and idempotent.

Write $x\sim y$ when $h(x\vee u)=h(y\vee u)$ for all $u$. It is a congruence because adding a common $v$ merely replaces $u$ by $v\vee u$. If $x\sim y$ then $x\vee y\sim x$, by testing $y$ against $x$ with $x$ already supplied. Hence every class has a greatest element $c(x)$, the join of its members. The map is extensive and idempotent. If $x\le y$, then $c(x)\vee y\sim y$ by congruence, giving $c(x)\le c(y)$. Thus it is a closure operator, and

$$
 c(c(x)\vee c(y))=c(x\vee y).
$$

This explains why the individually computed records can themselves be reused as inputs. It also proves minimality. Merging any two unequal closures loses an actual common context. Conversely the closure answers today and updates by the displayed formula. The equivalent set of cost-free additions in X012 is the principal ideal below $c(x)$, since $x\vee u\sim x$ iff $u\le c(x)$.

For the binary report of reaching the top, there is a sharper formula. List the maximal proper elements, or coatoms, containing $x$. Any proper join lies below one of these. Hence failure to reach the top is equivalent to a common containing coatom. Testing $x$ against a coatom $M$ returns failure precisely when $x\le M$. So the list is a complete minimal record up to recoding. In a lattice its intersection is $c(x)$, taking the empty intersection as the top. Indeed it contains $x$ and has exactly the same coatom list. For any monotone multivalued price, repeat this construction for each threshold using the maximal affordable elements. A context meets a budget iff both current and added elements lie below one such maximal element. Querying a maximal affordable element itself tests membership in its principal ideal. Intersect the resulting equivalences over the budgets. This proves the extension-catalogue construction of X008 from the order alone.

For example X012 has 32,768 menus. The report has just three values. The closures have 23,713 values. The all-context calculation needs neither a chosen Pauli realization nor a claim that the fully unrestricted physical optimizer is central. One must know the report table.

## 2. Apply to the clock

C001–C004 take $G=Q_8\times C_2$, $z=(-1,0)$. Under the cited restriction theorem the class is visible precisely on the whole group. In $G/\langle z\rangle=V=\mathbb F_2^3$, a subgroup with full image has two independent quaternion directions. Their commutator is $z$, so this subgroup contains the kernel and is all of $G$. Conversely $G$ certainly has full image. The image of a generated union is a subspace sum. Consequently the whole report problem descends to $V$.

For distinct subspaces choose a vector in one outside the other, extend a basis of the other by it, and choose a functional taking value one there and zero on the other. Add its kernel. Exactly one result is full. This proves that the complete predictive state is the image subspace. There are $1+7+7+1=16$ such possibilities. In the original subgroup lattice $c(K)$ is the inverse image of that subspace, namely $K\langle z\rangle$. The quotient erases the central kernel for this question even though a separate coherent exchange test in C033–C034 uses a central sign.

Now consider two ways to generate the same futures. The small alphabet adds a single nonzero direction. The large alphabet adds any subspace. They have the same stable sixteen classes and the same current two answers. Define a simulator exactly as in the reversible proof, initialized at any subgroup, one fixed reversible operation per command, terminal report through horizon $T$, no discarded output. These are additional conditions. They do not describe the dimension of the physical boundary carrying the cocycle.

## 3. Solve both reversible costs exactly

On a layer that still sees every stable class let $(1,b,c,d)$ be the slot counts **per subspace** of dimensions 0, 1, 2, 3. Symmetry makes them constant within a dimension. Initially $b=c=d=1$. Adding a line inside a target space fixes the target and sends each complementary hyperplane there. In dimension $k$ there are $2^{k-1}$ hyperplanes omitting the line, one kernel for each functional taking value one on its generator. No lower dimensional source reaches the target in this step. Therefore the simultaneous updates are

$$
 b'=b+1,\qquad c'=c+2b,\qquad d'=d+4c.
$$

With arbitrary subspace additions, adding the target itself collects every subspace contained in it. No other command can do better. Thus

$$
 b'=b+1,\qquad c'=c+3b+1,\qquad d'=d+7c+7b+1.
$$

These are simultaneous recurrences. In particular the coefficients of the highest successive differences of $d$ are respectively $1\cdot2\cdot4=8$ and $1\cdot3\cdot7=21$.

**Small alphabet.** With one step left all spaces of dimension below two have identical responses. Each plane is distinguished by which lines complete it, and the top is already visible. With two steps left every hyperplane can be supplied, so the partition has stabilized. Use $s=T-2$ full updates. For the next update the low block retains $1+7b$ slots under forgetting, more than any one added line sends there. Each plane needs $c+2b$, and the top $d+4c$. The last step sends at most four plane classes to the top with any line, and this maximum is attained. Keeping all non-top slots in place maximizes non-top demand. The total is

$$
 D_1(T)=d+15c+29b+1
 =46+63s+38\binom{s}{2}+8\binom{s}{3},\qquad T\ge2.
$$

**Large alphabet.** The partition stabilizes at depth one. Use $s=T-1$ full updates with the second recursion. Addition of the whole space sends everything to top. Forgetting retains all non-top slots. The total is

$$
 D_*(T)=d+2(1+7b+7c)
 =31+85s+77\binom{s}{2}+21\binom{s}{3},\qquad T\ge1.
$$

For both expansions use $\binom{s+1}{j}-\binom{s}{j}=\binom{s}{j-1}$ in the recurrences, starting at $(1,1,1,1)$. In the first case $b=1+s$, $c=1+2s+2\binom{s}{2}$ and $d=1+4s+8\binom{s}{2}+8\binom{s}{3}$. In the second case $b=1+s$, $c=1+4s+3\binom{s}{2}$ and $d=1+15s+35\binom{s}{2}+21\binom{s}{3}$. These substitutions prove the expansions for all indicated deadlines.

| Deadline | One direction per command | Any subspace per command |
|---:|---:|---:|
| 0 | 2 | 2 |
| 1 | 13 | 31 |
| 2 | 46 | 116 |
| 5 | 357 | 917 |
| 10 | 2,062 | 5,332 |
| 20 | 13,522 | 35,162 |

For the remaining short case $D_1(1)$, the initial classes are the low block, seven planes and the top. Eight non-top slots and five possible simultaneous top predecessors give thirteen. Both empty horizons read only two reports.

## 4. What the transfer proves

The ratio tends to $21/8$. Both alphabets have the same possible accumulated joins, the same stable predictive information, and the same maximum length of a strict chain. The attainable simultaneous mergers per step still differ. Matching horizons here means equal numbers of commands, not equal laboratory time. A bundled subspace command can stand for several elementary commands. Making that timing convention explicit is the point of the comparison.

The [native computation](receipts/subspace.json) checks both stable partitions. The [independent recursion](subspace.py) evaluates both finite-horizon machines through 24 and constructs attaining permutations through five. The source restriction theorem is imported from CLOCK. The two polynomial formulas follow from the counting proof above. The analogous all-join counting on the calibrated COPY table has height eleven, with its own alphabet and weights. It is developed in [the price proof](studies/Copy.md).
