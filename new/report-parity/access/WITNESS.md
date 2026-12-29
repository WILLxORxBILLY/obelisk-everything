# How many extra markings respect a witnessed comparison?

With one positive comparison distinguished, the answer depends on the attained geometry. **In the pair geometries, specifying the values on both witnesses gives a unique invariant extra marking. In a full nonzero space of rank at least six there is none**, even with ordered witnesses.

The [symmetry study](SYMMETRY.md) gives the example with five mutually positive starting positions. This note classifies the possible extensions of that example. It uses automorphisms of attained profiles preserving comparisons and positive products. It asks which individual markings are fixed. The extra class modulo old additive queries is a different object.

Let $p,q$ compare positively. Their triangle is $\{p,q,p+q\}$. The entries count invariant extra markings under the full group preserving the indicated data.

| Attained geometry | Nothing named | Only $p$ | $p,q$ individually | Unordered $\{p,q\}$ | Triangle as a set |
|---|---:|---:|---:|---:|---:|
| Pairs on even $m\ge6$ sites | 0 | 0 | 4 | 2 | 1 |
| All nonzero, rank $d\ge6$ | 0 | 0 | 0 | 0 | 0 |

The six-site case is also the full nonzero rank-four case. The [envelope calculation](../before/ENVELOPE.md) and [domain classification](../before/QUESTIONS.md#all-connected-finite-starts) exhaust the possibilities with an extra marking for connected finite starts. If no extra class exists every entry is zero.

The stabilizers here retain only the stated data. No additional invariance, selection rule or execution requirement follows. If an entire named starting list or a derivation is preserved, fewer symmetries may remain. Conversely every table entry applies also to the attained **parities** with their own positive products when the marking factors through the attained profiles. A parity automorphism descends since equality of profiles is equality of all comparisons on the spanning attained set. In the other direction use the [splitting](../before/ENVELOPE.md#derivation) into profiles and translation coordinates. Every profile automorphism lifts by leaving those coordinates alone. For a named positive pair choose the linear section taking the two independent symbols to the two named lifts. This places both and their sum at translation coordinate zero, so swaps and triangle permutations lift too.

## Pair geometry

Automorphisms are exactly site permutations. A clique of incident pairs with no common endpoint lies in a triangle, so the largest cliques are precisely the stars of size $m-1$. These recover every site and each pair is recovered by intersecting its two stars. Conversely every site permutation works. A turn by a pair exchanges its sites.

By [the cut description](../before/QUESTIONS.md#pair-domains), extra markings are odd site colourings up to global complementation. A swap fixes the marking exactly when the swapped sites agree in colour. Indeed it leaves other sites fixed, so cannot complement the entire colouring. With one named pair, swaps within that pair and within its complement force the two even blocks to be monochromatic. The total cannot be odd.

Write $p=01,q=02$. Their pointwise stabilizer permutes freely the remaining $m-3$ sites and fixes $0,1,2$. Normalize by giving the remaining sites colour zero in an invariant colouring. The marked sites must form an odd subset of $\{0,1,2\}$. Here are all possibilities.

| Value on $p$ | Value on $q$ | Sites coloured one |
|---:|---:|---|
| 0 | 0 | $0,1,2$ |
| 0 | 1 | $2$ |
| 1 | 0 | $1$ |
| 1 | 1 | $0$ |

Allow exchanging the two witnesses and only the equal-value rows survive. Allow all triangle permutations and only the first row survives. Thus even a distinguished unordered positive pair allows two representatives. The triangle alone singles out one by symmetry. The last row is the centre-site formula of [the five-start example](SYMMETRY.md#a-fixed-pair-can-preserve-an-extra-marking).

More precisely, fix values $\alpha,\beta$ on the two named witnesses. Normalize now by setting the centre colour to zero. The tips have colours $\alpha,\beta$. On the remaining $t=m-3$ sites take any $j$ ones with $j+\alpha+\beta$ odd. Each such $j$ gives one orbit of size $\binom tj$. Exactly one permitted $j$ is either zero or $t$, explaining uniqueness **among invariant representatives**. Without invariance the two values leave $2^{m-4}$ choices.

For any list of individually fixed actors, draw their edges. In every connected component of at least three sites an incident pair fixes its three sites and this propagates along all edges. The other components are isolated edges or unused sites. Each isolated edge can be flipped independently, and the unused sites can be permuted freely. Hence invariant colourings are constant on each of the following blocks.

* Each site of a component of size at least three is a singleton block.
* Each isolated edge forms one block.
* All unused sites together form one block if present.

If there are $c$ blocks and at least one has odd size, exactly $2^{c-2}$ invariant extra markings result by odd parity and complementation. Otherwise there are none. In particular, an incident pair is necessary and sufficient among any list of individually named actors.

For a **specified** marking with smaller colour class of odd size $a$, the fewest individual actor names making it invariant is $\max(2,(a+1)/2)$. The unused sites must be monochromatic, so at least $a$ sites must be touched. One name never works. For $a\ge3$ use two incident edges on three smaller-class sites and disjoint edges pairing the rest of that class. For $a=1$ use two incident edges covering that site and two others. This is a symmetry count, distinct from the [cost of asking questions](ACTORS.md).

## Full nonzero domain

Write $P$ for the nondegenerate symplectic space over $\mathbb F_2$. The automorphisms here are precisely $\operatorname{Sp}(P)$. Extend a comparison-preserving permutation by fixing zero. Compare the image of $x+y$ with every image point. The answers equal those of the sum of the two images. Nondegeneracy gives linearity, which also proves preservation of positive products.

Every extra marking on the nonzero points is $1+Q$, where $Q$ is a quadratic refinement with polar form $B$, by [the dual calculation](../before/ENVELOPE.md#where-the-extra-bit-comes-from). For any individually fixed list of actors let $W$ be their span and $U=W^\perp$. The following criterion is exact.

$$1+Q\text{ is invariant}\quad\Longleftrightarrow\quad Q(t)=1\text{ for all nonzero }t\in U.$$

In fact the full orbit of $Q$ under the pointwise stabilizer consists of precisely

$$Q+B(t,-),\qquad t\in U,\quad Q(t)=0.$$

To prove this, another refinement agrees on the named actors exactly when its difference from $Q$ is $B(t,-)$ for $t\in U$. When $Q(t)=0$ the turn by $t$ fixes the named actors and pulls $Q$ back to this refinement. Use the identity for $t=0$. When $Q(t)=1$, the new refinement has the complementary number of zeros, since $Q(x)+B(t,x)=Q(x+t)+Q(t)$. The two counts differ. Indeed for $G=\sum_x(-1)^{Q(x)}$,

$$G^2=\sum_u(-1)^{Q(u)}\sum_x(-1)^{B(x,u)}=|P|,$$

as only $u=0$ contributes. A permutation cannot implement this change. This proves the formula and the criterion. The moving transformations here are all single turns by attainable actors.

A restriction constantly one off zero on $U$ exists exactly for $U=0$, a line, or a nondegenerate plane. An independent orthogonal pair would force zero at its sum. Every space of dimension at least three contains such a pair, as does a degenerate plane. In each allowed case the stated restriction is a quadratic refinement, and it extends by assigning arbitrary quadratic values on a complementary basis. Thus there are exactly $2^{\dim W}$ invariant extra markings in those cases.

For a positive pair $W$ is a nondegenerate plane. At rank four the complementary plane has its unique refinement equal to one off zero, and each choice of the two witness values determines one refinement on $W$. Swapping the witnesses or permuting their triangle gives the same counts as in the first table. From rank six onward the complement is too large. More sharply, at rank $d=2h\ge4$ and for **each** choice of witness values there are precisely two orbits of sizes

$$2^{h-2}(2^{h-1}-1),\qquad 2^{h-2}(2^{h-1}+1).$$

These are the two zero counts of refinements on the nondegenerate complement by the preceding sum. Both occur since translating by a vector of quadratic value one switches the counts. Equivalently, at rank six even the smallest possible orbit has six representatives for the same two values.

For a specified extra marking in rank $d\ge4$, exactly $d-2$ individually named actors suffice and are necessary to make it invariant. The lower bound follows from $\dim U\le2$. For the upper bound choose $v$ with $Q(v)=1$ and choose $w$ pairing positively with it. If $Q(w)=0$, add a vector of value one from the nondegenerate complement of their plane. Such a vector exists since an identically zero function has zero polar form. Now the plane of $v,w$ has value one everywhere off zero. Name a basis of its orthogonal complement.

## Verification

The classifications and proofs above are by hand. Run `python3 -IB witness.py | diff -u logs/witness.txt -` for [the finite checks](witness.py) and [their output](logs/witness.txt). The script computes orbits of odd colourings modulo complement using site permutations through 16 sites. Independently it pulls all quadratic refinements back by actual turns on full domains of ranks four, six and eight. It checks the table, the ordered orbit sizes, and further coordinate subspaces including an isotropic complement of dimension two. The six-site and rank-four computations use different representations.
