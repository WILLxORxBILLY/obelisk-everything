# What one encounter can force

Take a set of nonzero binary vectors in an alternating space, closed under a+b whenever B(a,b)=1. Work on one connected component of that positive graph with at least one edge. Two forms lie over each vector. Give every ordered positive pair of vectors an arbitrary deterministic two-input, one-output bit table, producing a form of the sum. Bits are local names. The inferred normal forms below allow one swap per vector.

Impose just the following test for all choices of forms, including independent forms at repeated charges.

    (A B) C = A (B C)   whenever B(a,b)=B(b,c)=1 and B(a,c)=0.

These are exactly the triples on which both bracketings are legal. We supply no products on silent pairs. The two-form assumption, unsigned geometry, availability of these tests and output charge rule remain inputs.

## Classification

Precisely one of the following occurs throughout the component.

1. **Both inputs transmit.** Every table is i XOR j XOR F(a,b). The four offsets around each legal reassociation sum to zero.
2. **Only the first transmits.** Every table is i XOR T(a,a+b). The transport bit T on graph edges sums to zero around each triangle of the positive graph.
3. **Only the second transmits.** Reverse the preceding law.
4. **There is a preferred form at each charge.** Call that form zero. Every table is
       
       e(a,b) i j,       e(a,b) ∈ {0,1}.
       
   The directed permission bits satisfy
   
       e(a,b)e(a+b,c) = e(b,c)e(a,b+c).
       
   In particular the two orders need not have the same permission. Zero propagates. With every table onto, e is identically one.

Thus one observed checkerboard forces separate cancellation everywhere. One balanced table of any kind excludes every unbalanced table in the component. Neither conclusion assumes that every pair is onto. Reassociation alone allows irreversible laws.

## A finite lemma with two independent checks

An active line is {a,b,a+b}. It is closed under encounters. Its legal triples have equal outer charges. Number the charges 0,1,2 and put the six ordered tables in lexicographic order, first one least significant. Within a table, bit 2i+j is the answer at i,j. Testing the 48 equalities on each 24-bit word gives the following exhaustive list.

| Local behavior | Count |
|---|---:|
| XOR with offsets | 16 |
| First input, possibly complemented | 4 |
| Second input, possibly complemented | 4 |
| Marked product with 0, 1, 2, 4, 6 enabled orders respectively | 8, 48, 72, 24, 8 |

Here is a compact proof of exhaustiveness by counting. The 20 six-bit permissions satisfying the displayed multiplicative equation on one line give 160 laws after the eight independent name choices. Each zero name is recoverable as the strict majority output for its charge. The four first-input laws arise by independently renaming the three bits, modulo simultaneous reversal. Similarly for second-input laws. The offset equations admit 16 assignments. The families have distinct dependency or balance patterns and pass substitution. Their total 184 exhausts the count.

[Direct loop](line.cpp) · [All survivors](solutions) · [Native SAT and decoding](census.py) · [Counts](census.log). For the independent upper bound, fix i,j,k. Guess the two inner answers u,v and a left outer answer w. Forbid exactly those four cells taking u,v,w,1−w. The clauses forbid every failure and only failures. Splitting by the first table gives 16 disjoint cases, each evaluated twice with the pinned executable. This avoids the unsplit run's residual-state limit. [First case](receipts/line00.json)

## How balance spreads

Suppose a line through x has a table permuting its first input for each fixed second input. By the lemma the whole line does. Take any other line through x and a partner y on it. Choose t on the first line other than x with B(y,t)=1, possible since the two choices differ by x. Set z=y+t. Then x,y,z is legal for reassociation. In

    (X Y) Z = X (Y Z)

the right side changes whenever X flips. The first gate on the left must therefore change for both choices of Y. This propagates the property to the second line. Reverse the argument for the second input. Any two lines are connected by a chain of intersecting lines. Consequently each permutation property holds everywhere or nowhere. The first three cases follow when at least one holds.

For first-input transport let x,d,f be successive input, intermediate and output charges. A legal triple gives a positive triangle on x,d,f and conversely any such ordered triangle gives the triple x,x+d,d+f. Reassociation says T(x,d)+T(d,f)=T(x,f). This also forces symmetry on each edge by comparing the reverse step within the triangle. Every edge belongs to a line. Second-input transport follows by reversal.

## Why the preferred names agree

In the remaining case each line has its own preferred zeros. Take any two lines through the same result f. Write the first as {f,d,c} and choose a on the other, distinct from f, silent to c. This is possible since the two candidates differ by f. Put b=d+a and t=f+a. The legal triple a,b,c now has outer gates (d,c) and (a,t), with precisely the two prescribed output lines.

Of the eight input triples, at most four produce the minority form of either outer line. Indeed that requires a particular value of the free outer input, c on the left and a on the right. If the two majority labels disagree, the common answer must be split exactly four to four. The left answer would then be a nonconstant function of c alone, the right of a alone, impossible for independent inputs. So the preferred names agree. They can be chosen globally, even at charges whose output is always constant. Substitution now proves the permission equation and sufficiency. This completes the classification.

## What full geometry buys

With every nonzero vector present and B nondegenerate, the first-only transport can be made exactly i by renaming. Fix a root p and assign each neighbor x the potential T(p,x), with potential zero at p. For a silent x distinct from p choose y positive to both and assign T(p,y)+T(y,x). The two linear constraints are independent. Adjacent choices y,y′ agree by two triangle equations. For distinct nonadjacent choices, y+p is another choice adjacent to both. Hence potentials are well defined. On an edge x,z away from p choose a common neighbor of p,x,z if they are independent. Potentials at both ends can be evaluated through that neighbor by definition or by a triangle, and their sum is T(x,z). In the dependent case p=x+z, so the triangle already suffices. Reversal handles second-only transport.

In the both-input case the [completion theorem](../weave-second-01a28a52/Completion.md) applies in full dimension at least four. In the preferred-form case an arbitrary support satisfying the permission equation is exact. For instance enable only one directed pair anywhere. Neither side of any triple can use it twice, so both sides vanish. Swapping that pair can change one answer. Thus even a witnessed order effect alone cannot imply cancellation.

## What a single table costs to diagnose

Four binary answers on one ordered pair detect a checkerboard. Even if all 24 cells of a single line are available for adaptive queries, three do not guarantee a verdict. [Decision recursion](decision.py) filters the 184 candidates by each possible answer. A set is solved if uniform in verdict, otherwise a query must solve both children with one fewer question. Empty branches are harmless. This is a worst-case guarantee for one line with fixed form names. It assumes the law passes reassociation. A larger menu or a different observation model calls for its own bound.

## A symmetry criterion without choosing sign names

Call a charge reversible under renaming when some symmetry of the entire multiplication fixes that unsigned charge and exchanges its forms. In the preferred-form case the strict majority output defines an invariant section at every charge. Thus no charge is reversible under renaming. In the both-input case, flipping the forms at exactly those vectors on which a binary linear functional is one preserves all products, by additivity. For any particular nonzero vector one can choose such a functional taking value one there. In either one-sided family simultaneous reversal everywhere works.

Consequently the following two observations together are equivalent to the both-input family under the theorem's assumptions.

* At least one charge is reversible under renaming.
* Each input place matters somewhere, possibly on different encounters.

The first observation excludes the globally marked alternative. The second excludes the two one-sided alternatives. Neither alone suffices, as projection and ordinary AND show. This is a symmetry of the supplied law. Mere inability to discover a preferred name from available readings cannot replace it.
