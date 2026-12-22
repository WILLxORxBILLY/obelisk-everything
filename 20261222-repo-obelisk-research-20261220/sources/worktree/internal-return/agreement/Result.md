# Can agreement generate its own interactions?

[Diagram](Agreement.svg) · [Exact census](audit.txt) · [Native Obelisk results](native.log) · [Lean lemmas](Probe.lean) · [Replay](replay.sh) · [Earlier seven-cycle study](../permissions/Result.md)

**The smallest system satisfying the return conditions below has seven positions. Its interaction pattern, common sign reversal, 64 distinguishable product classes and 28 negative-square classes follow. A simultaneous agreement condition on the unknown active classes then gives a unique completion up to relabeling and choice of representative coordinates. Its reliable products separate into two complementary fields.**

Equality alone cannot do this. Every set of positive word equations admits the one-element semigroup. Even a populated system can suppress comparisons and retain consistent but different answers. The construction below identifies which requirements rule those possibilities out. It is a statement about algebraic possibilities. It provides no physical mechanism for firing a permitted interaction.

![Complete and selective agreement](Agreement.svg)

## 1. Start with unassigned places in words

One may work with formal nonempty words, concatenation, and equality that is preserved in every surrounding word. Taking equivalence classes is exactly a semigroup. This supplies associative composition in principle and stable comparison. It supplies no multiplication table, generators with prescribed different values, zero, identity, inverse, central sign, binary coordinates, geometry, interaction graph or time evolution. In particular this is still more than bare equality.

Look for a smallest nonempty finite list of positions satisfying the following conditions. Positions can initially denote equal elements. Sizes refer to positions, not a pre-existing dimension.

* **Detectability.** At each position some other position gives a different result when their order is exchanged.
* **Two independent returns.** A block is a subset whose factors commute pairwise. Require at least two different unordered splits into two nonempty groups of factors, equivalently at least three positions. If its product is $t$ and the other factors besides $x$ multiply to $h$, require $th=x$ for every member. Every position belongs to two such blocks sharing only that position. Both the blocks and their sizes are unknown. This is redundancy under independent support. Mere repetition of the same path is insufficient.
* **A common production.** The product of one such block equals a word using all remaining positions once each, in some order. No order is specified. This requires one comparison joining the entire support and is stronger than merely asking for a central total product with an arbitrary ordering.

The use of a smallest realization is an explicit selection criterion. These are proposed premises for this calculation. Agreement has not been shown to imply them.

## 2. Identity and inverses follow inside the generated semigroup

In a block, $t=xh=hx$ and $th=x$. Hence $t^2=x^2$. The squares of all members coincide. Each connected component of intersecting blocks uses at least five positions, by the two disjoint supports. For a candidate of at most seven positions there is only one component. Call the common square $s$. It commutes with every generator because it is that generator's square.

In a block of size $m$, $x=xh^2=xs^{m-1}$. Thus $s^{m-1}s=s$. All the powers $s^{m-1}$ obtained this way coincide, since multiplying two such powers gives each of them. Their common value $e$ acts as a two-sided identity on every generator, hence on every word. The inverse of $x$ is $x s^{m-2}$ for any incident block. This justifies cancellation without assuming it.

## 3. The graph and the seven blocks are forced together

Draw an edge only when exchanging two positions changes the product. Each vertex has degree at least one. Degree one is impossible. Move the common production equation into a word equal to $e$ using inverses. The element at that vertex commutes with the whole word and with every factor except possibly one. Cancellation implies it also commutes with the last factor, a contradiction.

Each position has at least four distinct commuting partners from its two returns. Thus

$$n\ge 1+4+2=7.$$

At seven every degree is two and every block witnessing the requirement has size three. The only possible graphs are a seven-cycle or disjoint cycles of lengths three and four. On the four-cycle a vertex has just one commuting partner on its own cycle. The three other partners belong to a triangle and cannot pair with one another. Two disjoint returns are impossible.

On the seven-cycle a vertex $i$ can use helper pairs $(i+2,i+4),(i+2,i+5),(i+3,i+5)$ modulo seven. Only the first and third are disjoint. Taking these for every position forces the entire set of seven commuting triples. Every position is now distinguishable by its comparison profile. No symmetry axiom or independent list of these interactions was used.

## 4. The sign follows, even for an initially arbitrary semigroup

Since block size is three, $s^2=e$. Each inverse is its generator times $s$. The common production therefore gives a central word containing all seven generators once, beginning with a commuting triple.

A small finite step handles the unknown order. A central product remains the same under cyclic rotation and exchange of adjacent commuting factors. Every order with a commuting triple prefix can be taken by these moves to one of the orders
$(0,2,4,6,1,3,5)$ and $(0,5,3,1,6,4,2)$.
[The executable proof](audit.py) starts at these two orders, closes under the moves and checks membership of all $7\cdot 3!\cdot4!=1008$ orders. It assumes neither the desired signs nor a matrix representation.

For each $x$ its two cycle neighbors $a,b$ are adjacent factors in either circular order. All remaining factors commute with $x$. Centrality and cancellation give $x(ab)=(ab)x$. Since $a^2$ is central this implies $axa^{-1}=bxb^{-1}$. With $[a,x]=axa^{-1}x^{-1}$, consecutive directed edge commutators are inverses. Going around an odd cycle forces them to be the same involution $z$. It is nontrivial by detectability. It is central since for each generator an edge exists whose endpoints both commute with that generator.

Square the entire word. It equals $e$ after squaring since it was a power of $s$. Moving matching factors together crosses each of the seven edges once. Thus $e=s^7z^7=sz$, giving

$$\boxed{x_i^2=z\ne e,\qquad x_i x_j=z^{[i,j\text{ adjacent}]} x_j x_i.}$$

The two-valued sign has emerged here. No scalar value for it was an initial condition.

## 5. Deriving the product classes and realizing the minimum

Modulo $z$ the generators are commuting involutions. The full word gives one dependence, so the quotient dimension is at most six. The matrix of order reversals is the seven-cycle adjacency matrix over binary scalars. A kernel vector satisfies $a_{i-1}=a_{i+1}$, so only constant vectors lie in the kernel. Its rank is six. Therefore there are no further identifications, the quotient has 64 elements, its comparisons are nondegenerate, and the generated group has 128 elements.

For reproduction, label the positions in cyclic order by
$38,15,29,57,50,44,19$. Write $x=u+8v$ with three bits per block. The explicit model has representatives $W_x$ with

$$W_xW_y=(-1)^{v_x\cdot u_y}W_{x\oplus y}.$$

The crossing exponent is bilinear, giving associativity. The seven labels have rank six, sum to zero, square to the central minus and give precisely the required cycle. In this model

$$ W_{38}W_{29}W_{50}=W_{15}W_{44}W_{19}W_{57}=W_9.$$

All seven blocks satisfy the return equations. This realizes the bound. To see that the coordinates lose no cases, match the sign of the cyclic total product in any solution by changing all seven representatives simultaneously if needed. Sorting words, removing squares and eliminating the seventh factor by that total relation gives at most $2^7$ normal words. Both models attain this number, so the matching defines an isomorphism. The global reversal transports odd products and leaves even reports fixed.

The negative-square classes have $q(x)=u\cdot v=1$, giving $7\times4=28$ classes. The nonzero positive-square classes number 35. The seven compulsory triples yield seven new negative-square classes $9,23,51,26,37,46,60$. The two collections together fix 14 signed values. The 28 possible classes have been derived. Which ones are present still needs solving.

## 6. A simultaneous test including absent distinctions

Let $P$ consist of negative-square classes with one signed lift each, including the fourteen values just obtained. For every other candidate the alternatives are absent, positive representative and negative representative. Do not supply the other parents, the fields or a list of valid pair routes.

For a nonzero positive-square class $h$, collect the signed products over every unordered pair of distinct members of $P$ whose product has class $h$. Such pairs automatically commute. Write $H(P)$ for precisely the outputs with at least two routes and unanimous signed value. These routes are disjoint since one input and the result determine the other input.

For any set $H$ define $D(H)$ to contain the **classes of products of pairs in $H$ for which exchanging order changes the answer**. Either order gives the same class. The orders give opposite lifts, so at least one matches any prescribed sign there. Impose the simultaneous equations

$$ H=H(P),\qquad \operatorname{classes}(P)=D(H). $$

The first equation admits every independently confirmed agreement. The second admits every distinction exposed by exchanging agreed products, and requires every present parent to be exposed this way. These conditions define a closure rule. They do not posit a particular active pair or the shape, size or number of fields. They do require every candidate pair to be comparable in the algebra. No conclusion about an actual schedule of comparisons follows.

[Exact enumeration](fixed.cpp) ranges over $3^{14}=4,782,969$ assignments. A mask records presence separately from sign. Each assignment is evaluated directly, with no choice of initial iteration or tie breaker.

| Requirement on the disagreement products | Assignments surviving with two reports required |
|---|---:|
| Cover the 14 compulsory signed positions at the level of classes | 18,296 |
| Cover every present class, allowing additional outputs to be ignored | 12,603 |
| Give exactly the present classes | **1** |

The unique fixed point in these coordinates contains all 28 parents with their positive representatives. Each of the following fourteen outputs receives six agreeing products. All other positive labels have conflicting reports.

$$\{1,2,3,4,5,6,7\},\qquad\{8,16,24,32,40,48,56\}.$$

Adjoining zero makes each side a three-dimensional binary subspace. The two sides intersect only in zero and span the quotient. They commute internally. Cross-side disagreement has a connected bipartite graph, since any two distinct nonzero points on one side have two common neighbors on the other. Thus the split is intrinsic up to exchange. The 28 disagreement pairs each give a distinct parent. The 84 routes into the fields and 28 returns are thereby identified. The term “fields” here means the two complementary Obelisk families, with no field multiplication postulated.

## 7. Removing premises one by one

* **Bare agreement.** Identifying all nonempty words preserves every positive equation, including the return equations. Without some detectable failure of agreement, no nontrivial distinction is forced.
* **No covering comparison.** Use six positions on three separate binary cells. On cell $j$ take the two negative-square generators $iX_j,iZ_j$, with disagreement only within a cell. Choose one from each pair for a block. Each vertex has two returns with disjoint helpers. No word using all six positions once can be central, as each position has degree one.
* **Two-factor blocks allowed.** Two disjoint triangles of disagreements on six positions work with square positive. All cross-triangle pairs commute and give reversible binary returns. Each vertex has three possible helpers. This removes the need for a product with two genuinely different unordered splits.
* **Overlapping helper sets allowed.** On seven positions use a triangle and a four-cycle of disagreements, with square negative. Each triangle vertex has two helper pairs, the two diagonals of the four-cycle. Each four-cycle vertex uses its opposite vertex and any triangle vertex. All its returns rely on the same opposite vertex. This rival has no independent return if that vertex is lost.
* **No size selection.** A nine-cycle works for the initial return and covering requirements. Use eight generators of square minus with the reversal signs of an eight-vertex path, obtainable by ordered binary words with bilinear crossing sign. Take the ninth as their product. It squares to minus because the path has seven edges and eight vertices, and it disagrees only with the endpoints. Its overall sign can be chosen for a covering equality. The helpers at offsets $(2,4)$ and $(3,5)$ work. The smaller system is a minimum, not the only possible size.
The [three finite controls](controls.py) use binary normal words on the first $n-1$ generators with the prescribed square and exchange signs. The last is their product up to a sign chosen to make the displayed covering comparison exact. Bilinearity guarantees associativity. The checks verify the full comparison graph, all squares, covers and recovery equations [directly](controls.txt).

* **One report allowed.** With both fixed point equations exact there are 36 completions. Seven have 19 parents, 28 have 20, and one has 28. Two is the least uniform report threshold that selects the unique completion in this family.
* **Positive agreements may be suppressed.** Keep the exact disagreement equation, but allow any subset of $H(P)$. There are **29** solutions. The extra 28 each have 24 parents. Seven retain 12 outputs, fourteen retain 13 and seven retain 14. For instance one retains $1,2,3,5,6,7,8,16,17,24,32,40,45,48$ while suppressing 4 and 56. The [independent search](omit.cpp) first rules out 14 labels already contradicted by the forced parents, enumerates all subsets of the remaining 21, constructs their disagreement products, and checks all remaining sign assignments. [Witnesses](omit.txt) are rechecked in Python.
* **Disagreement products may be suppressed.** Even insisting on rotation symmetry leaves two 21-parent rivals alongside the full solution. They retain all fourteen field outputs. [Rotation check](rotation.txt). In the unrestricted test, requiring at least five reports per field output still leaves 15 assignments under the coverage-only rule. Six suffice. [Counts](thresholds.txt).
* **Execution.** Even if a solution is known, deleting one of the six computations for an output leaves five identical reports, with every parent still used elsewhere. The actual execution history is underdetermined. An empty population is also a fixed point of the equations when the initial return requirement is dropped.

The principal deduction is a conditional one. In the minimum system, the locations of the first interactions and a common sign are consequences of reversible independent agreement. To select both fields and all remaining parents, we used a further completeness principle about which agreements and disagreements count. The explicit rivals show why merely asking for consistency cannot replace it.

## Verification scope

Run `./replay.sh` in this folder using the local pinned Core, the sibling `order/init.py` launcher and the read-only Lean libraries. [Native receipts](native.log) verify the unique allowed block family given the cycle and the independent support condition, comparison rank, the original fourteen profiles, 37 seed products, 210 unordered pair reports and 56 ordered disagreement products. [Lean 4.36.0](lean.txt) checks four algebraic steps, including the local unit for a triple. The general semigroup argument, graph proof and group identification are written deductions. The permutation normalization and fixed point classifications use exact finite calculations outside Lean. This study adds no live registry claims. [Replay results](replay.txt).
