# A · The two relations and the state they force

## What the chart actually supplies

Start at the reversed four parents $P$ of [14, B](../14/Orders.md). Adjoin mutually hitting grades while keeping every pair hitting. Write $g_0=0$ and $g_i$ for the resulting list. Use **letters** for the $n$ indices including 0, to distinguish this count from the ambient rank. Target $ij$ is the unordered pair with grade $g_i+g_j$. Require these grades distinct. By bilinearity, different targets hit precisely on sharing one letter. A turn by actor $ij$ at $ik$ takes it to $jk$. A side is this transition with spectator $k$, written $(ij,k)$. Two disjoint actors $ij,kl$ compare orders on the ring

$$ik,\ jk,\ jl,\ il,\ ik.$$

Distinct rotations and reversals describe the same face with orientation chosen as needed. There are $D=\binom n2(n-2)$ sides and $F=3\binom n4$ faces. [Part C](Completions.md) constructs the actual panels. No drawing coordinates enter. The graph is the unordered two-point discrete configuration complex on a complete graph, restricted here to its vertices, sides and disjoint squares.

**Why ask for minus?** At each face choose a fifth letter $m$. Inside the supplied signed algebra of [14, Theorem 3](../14/Orders.md), the two parent sums with pairs $(im,jm)$ and $(km,lm)$ anticommute. Every cross pair hits and the terms have distinct grades. The parents depend on the requested face. We ask when a single reversible rule, given a side alone, can reproduce those relative signs for *all* faces, including after arbitrary prior transports. This forgets single-arm actions. The corresponding grade routes end identically. A symbolic minus demands no such outcome from an actual unsensed encounter.

## Theorem 1 · Scalar extension over any abelian group

Write the group $A$ additively. A side carries a value, the reverse its negative. The return on a face is the oriented sum. For $n\ge5$ a prescribed table is possible **if and only if** both tests pass.

1. On just one fixed set of five letters the sum of its fifteen returns belongs to $2A$. Orientations are immaterial modulo $2A$.
2. For every two vertex-disjoint triangles, the nine squares of their product, oriented as a torus, sum to zero. Take consecutive edges on both triangles and traverse first forward, second forward, first backward, second backward.

For finite nontrivial $A$, put $R=D-(n-1)^2$. The number of tables is $|A|^R |2A|$. With the promise of such a table, exactly $R+\mathbf1_{2A\ne0}$ direct face calls suffice in the worst case to know it. At four letters all three answers are free.

**Proof.** On five letters each side occurs twice. On a product of triangles the two occurrences have opposite orientation. These give necessity. For the base, the five-letter complex is the closed nonorientable surface of [14, B](../14/Orders.md). Its links are six-cycles, its Euler characteristic is $-5$, and its face adjacency graph is connected. Orient along a dual spanning tree so tree sides cancel. Some remaining side must then occur with equal directions, else the surface would be orientable. Give that side a value realizing the prescribed total as twice a value with the required sign. Set other off-tree values to zero. Solve toward the root, one tree variable per leaf. The root follows by the total. Fourteen entries are free, the last varies over one coset of $2A$.

Adjoin $v$ to $m\ge5$ old letters. Realize the old table, extend its side values by zero, and subtract the induced returns. Write $t_i(j,k)$ for the remaining value on
$(vj,ij,ik,vk,vj)$. The task is precisely
$$t_i(j,k)=u_{ij}-u_{ik}+w_{jk},$$
where $u_{ij}$ labels $vj\to ij$ and $w_{jk}$ labels $vk\to vj$. All are new sides. The row sum around a triangle $jkl$ is independent of the outside row $i$ by the torus with the other triangle $vii'$ and the vanishing old faces. Call it $\tau_{jkl}$. Its alternating sum over any tetrahedron vanishes, by choosing the same outside row for the four sums. Choose root $o$, put $w_{oj}=0$ and $w_{jk}=\tau_{ojk}$ elsewhere. The tetrahedron identity gives all triangle sums of $w$. Now $t_i-w$ has zero triangle sums in its complete row graph, so is a gradient. Take $u_{ij}$ as its value from $j$ to a fixed row base, with base value zero. This proves sufficiency without division.

Read a spanning star of each row, centred at $o$ unless $i=o$, then at any other available letter. Read one chord $jk$ per unordered pair avoiding $o$, in a row avoiding $o,j,k$. These readings determine all required triangle sums and gradients. Conversely choose them freely. First realize the resulting root triangle sums by $w$, then match the row stars by gradients. We added $m(m-2)+\binom{m-1}2=R(m+1)-R(m)$ free answers. Counting decision tree leaves gives the stated lower bound, including adaptation. For four letters each side belongs to just one square. This finishes the proof.

Consequently a fixed nonzero element of order two on every face needs a half on five letters. **At six it is impossible in every abelian group**, since nine copies still sum to that element. This persists on restriction at all larger sizes. Without a consistency promise, verifying an arbitrary purported table needs all $F$ calls at $n\ge6$. On the zero path change an unqueried face alone. Some product of triangles detects it. The promise thus has an exact operational price.

## Theorem 2 · Least signed state on the mounted panels

A side can now act by any signed permutation of $d$ indices, with inverse on reversal. There are $2d$ configurations, including the sign. Require return of *each* index with flipped sign on *each* face. A fixed orientation per side suffices. The exact minimum $d$ for $n=4,5,6,7,8,9$ is respectively
$$1,\quad 2,\quad 2,\quad 2,\quad 4,\quad 4.$$
For every $n\ge6$, $d=2^{\lfloor(n-4)/2\rfloor}$ suffices. No all-size optimality claim is needed.

**Construction.** For $b=\lfloor(n-4)/2\rfloor$ use bits $p\in\mathbb F_2^b$ and sign $s$. The side with tag $(x,y)$ and correction $k$ acts by
$$(p,s)\mapsto(p+x,\ s+k+y\cdot p).$$
The inverse adds $x\cdot y$ to $k$. Tags depend only on the actor. A square flips by the sum of its four corrections plus
$\beta((x,y),(a,c))=x\cdot c+a\cdot y$.
Use the $2b+1$ tags $(e_i,\sum_{j<i}e_j)$ and $(e_i,\sum_{j\le i}e_j)$ for each coordinate, followed by $(0,\mathbf1)$. Direct substitution gives pairing one on distinct tags.

In the letter order $0,\ldots,n-1$, colour the possible medians $1,\ldots,n-2$. Merge $1,2$ and merge $n-3,n-2$, keeping the others separate. There are $n-4$ colours, at most $2b+1$. Tag an edge by the colour of its lesser letter, taking zero for letter zero. On a triangle the two lowest tags in the edge list cancel, leaving exactly the median tag. Disjoint triples cannot share a colour. In particular two triples with low merged medians would each need two of the first three letters, and similarly for the high end.

Apply Theorem 1 in binary to the residual table $1+\beta$. Over a torus the nine pairings sum to the pairing of the two median tags, namely one. On $0,1,2,3,4$, for $i<j<k<l$ the three pairings sum to the pairing of tags at $i,k$ since the other two agree. Only $1234$ contributes and its medians used here, 1 and 3, have distinct colours. Both residual checks vanish. Thus one choice of side bits works on *every* input at once. [Part B](Memory.md) gives the actual XOR compiler. This is a reusable finite action. It makes the two paths equal up to the central flip, which commutes with any further signed permutation.

**Lower bound.** At five letters use [14, Theorem 5](../14/Orders.md). For $n\ge6$, the two loops around the factors of any triangle torus anticommute. Move one three-step path past the other by nine elementary square exchanges. Each contributes the central flip. Taking determinants as a counting device forces $d$ even.

At $d=2$ *every* signed permutation has the displayed one-bit form. Forget the central bit. Projected tags then add and each square sums to zero, even if the tags depend on the spectator. The projected sum around a triangle is independent of the spectator outside it. Slide between any two such spectators using the three squares along the triangle. Their transverse edges cancel. Hence each triple carries a well-defined two-bit label. Disjoint triples must pair to one by the loop exchange. Each label is nonzero and adjacent labels differ. This would three-colour the disjoint triples on eight letters.

That graph is $KG(8,3)$, of chromatic number four by [Lovász, Theorem on Kneser's conjecture](https://doi.org/10.1016/0097-3165(78)90005-X). A standalone [92-node refutation](state.py) fixes two adjacent colours by symmetry, chooses a remaining vertex with fewest available colours, and branches on every legal value until none is possible. This also excludes $d=2$ at nine by restriction. The one-index and two-index arguments are independent of the upper construction. At four use one private side on each face.

**General reduction.** For the displayed binary affine actions, even if tags depend on the side, the triangle proof gives a lower bound $2b\ge 2\lfloor n/6\rfloor$. Take $\lfloor n/3\rfloor$ disjoint triples. Their pairing matrix has zero diagonal and ones off diagonal, of full rank for even size and corank one otherwise. The upper and lower bounds are linear in index bits. The general permutation case need not have this additive projection.

## Context

The topology has substantial precedent. See [van der Holst on circuit pairs and symmetric two-cycles](https://doi.org/10.1016/j.ejc.2007.04.005), [Harrison, Keating and Robbins on graph statistics](https://doi.org/10.1098/rspa.2010.0254) and [Harrison et al. on configuration spaces](https://arxiv.org/abs/1304.5781). The derivations above give direct tests and a compiler in the stated interface. No claim of literature priority, quantum dynamics, Euclidean metric or physical state preparation is made.

## Theorem 6 · The exact reduction for arbitrary requested signs

Here is a stronger way to specify the remaining freedom. Let $n\ge5$. Prescribe **any** binary face table $q$. Allow the signed shifts of Theorem 2, now with all three parameters allowed to depend on the side. Count only internal index bits $b$ in addition to sign. Let $V$ be the ordinary binary cycle space of the graph on the letters, of dimension $m=\binom{n-1}2$ with basis the triangles $0ij$. For disjoint triangles $T,U$, set $\sigma_q(T,U)$ to the sum of their nine prescribed signs in bit notation. Form the following family of alternating bilinear forms on $V$.
$$\mathcal M(q)=\{M:M(T,U)=\sigma_q(T,U)\text{ for every disjoint }T,U\}.$$
It is nonempty. If $q$ passes Theorem 1, the minimum is zero. Otherwise it is exactly
$$\boxed{\max\{1,\ \tfrac12\min_{M\in\mathcal M(q)}\operatorname{rank} M\}}.$$
Thus one exceptional parity costs at most one bit and costs **nothing extra** once any nonzero pairing is needed.

**Necessity.** As in the two-index proof, projected tags add, triangle labels are spectator-independent and the torus sum is their symplectic pairing. The four labels on a tetrahedron sum to zero by using one common outside spectator. Hence triangle labels extend linearly to $V$, since the tetrahedron through 0 expresses every other triangle in the rooted basis. Pull back the pairing. Its rank is at most $2b$.

**Sufficiency.** On the full graph edge space put pairing $q_{ef}$ on disjoint edges and zero elsewhere. Restriction to $V$ witnesses nonemptiness. Factor an optimal alternating form through $b$ symplectic pairs by successively splitting off a pair of vectors pairing to one and passing to the orthogonal complement. Give actor $ij$ the image of $0ij$ if neither letter is zero, and zero otherwise. Their triangle sums are the specified images. Lift with zero central offsets and true inverses. The projected square sums vanish. The resulting central table has the required torus sums.

One five-letter parity may still be wrong. For an actor $ij$ with $i<j$ add a fixed vector $t=(x,y)$ to its tag exactly when $i<k<j$ for spectator $k$. This records whether an increasing move swaps the sorted order of the two occupied letters. It sums to zero on each square since the two labelled particles return to their starting slots. It also sums to zero around every single moving triangle with spectator fixed. Thus no torus pairing changes.

The change in the sum of the first fifteen central bits is $x\cdot y$ plus a linear function of $t$. Indeed composition and inversion in the displayed group law have degree at most two in tags, so compute the pure quadratic part with original tags zero. On four ordered letters $a<b<c<d$ the separated pairing has no swaps, the nested one has mutually inverse swaps, and $ac,bd$ has two increasing swaps in sequence. The square of that shift contributes $x\cdot y$. There are five four-subsets. The change takes both values whenever $b\ge1$ index bits are available, because its polar form is nonzero. Testing zero, one coordinate shift, its dual and their sum suffices. Finish with the scalar compiler of Part B. The construction works on all inputs and every concatenation of square comparisons.

**Six-letter collapse.** There are $2^{45-35}=1024$ inequivalent prescriptions modulo scalar corrections. Every one of the 1023 nontrivial classes needs exactly **one** index bit, even allowing arbitrary signed permutations in the comparison with one index. In [the exhaustive proof](syndrome.py) ten tori have rank nine. For a binary functional $x$ on the ten rooted triangles write $W(x)_{ij}$ for its sum on the three edges of the complementary triple among $1,\ldots,5$. Enumerate two functionals $x,y$. The strings $xW(y)+yW(x)$ with coordinatewise products exhaust 512 distinct possibilities, hence all possible torus strings. The swap step provides the last parity. [Replay](syndrome.log) verifies all 184,320 face and input returns for representatives, including the trivial class. Scalar additions propagate this to the entire $2^{45}$ domain.

**Worst case at large size.** For $n\ge6$ the torus map has rank $r=F-R-1$ by Theorem 1. Independence of the last check follows from the pure swap example. For $2j\le m$ the number of rank $2j$ alternating forms is
$$N_j=\frac{\prod_{i=0}^{2j-1}(2^m-2^i)}
{2^{j^2}\prod_{i=1}^j(2^{2i}-1)}.$$
Count surjections onto $2j$ coordinates modulo change of symplectic basis. Such bases are counted by choosing a nonzero vector, one of $2^{2j-1}$ partners and then a basis in the complement. Thus $\sum_{j=0}^b N_j<2^r$ forces some prescription to require more than $b$ bits. At eight and nine at least three and five bits respectively are sometimes necessary in this model, even though all-minus takes two. The exact integer comparisons are in [the log](syndrome.log), columns $n,m,r$, first budget passing the count, trivial upper bound and preceding count.

More generally $\log_2 N_j\le\binom m2-\binom{m-2j}2+O(1)$ since the denominator's normalized product stays bounded away from zero. As $\binom m2-r=O(n^3)$, the worst minimum lies between $m/2-O(n^{3/2})$ and $\lfloor m/2\rfloor$. The same counting lower bound holds for a fraction tending to one of all tables, taking the hidden constant sufficiently large. The leading term is **$n^2/4$ bits**, versus linear growth for all-minus. This counts a finite set of prescriptions. It assigns no physical probabilities. The large-size statements concern the abstract panels and affine controllers, without extrapolating the two original rosters or restricting arbitrary permutations by fiat.
