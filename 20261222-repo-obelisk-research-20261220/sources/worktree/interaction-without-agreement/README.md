# Interaction without agreement

**Obelisk · 17 December 2026**  
[Open the interactive comparison](Index.html) · [Exhaustive partitions](partitions.log) · [Direct checks](checks.log)

Two systems can each change the other's result while sharing no exact nonconstant fact. Even in the preceding binary model with full comparison symmetry, four binary dimensions permit this. There the two resulting states together necessarily lose a four-way choice. In dimensions six and above, the same symmetry forces a common result. We can now say what the result must be.

## What counts as interaction?

As in the [reciprocal record study](../reciprocal-records/README.md), take a finite binary vector space of even dimension $d\ge2$ with a nondegenerate alternating bilinear form $B$. Inputs are all ordered pairs $(x,y)$ with $B(x,y)=1$. Each side applies the same deterministic law with itself first. The two local states are $U=L(x,y)$ and $W=L(y,x)$. These are the entire surviving outputs unless explicitly specified otherwise.

* **Genuine interaction** means both arguments of $L$ are essential on legal pairs. Holding either input fixed, some change of the other input changes the result. This excludes simply exchanging inputs. Role sensitivity, when used, means $L(x,y)\ne L(y,x)$ somewhere.
* **Comparison symmetry** means applying the same invertible linear comparison-preserving transformation to all charges preserves the equality partition of $L$. No action on a numerical output alphabet is assumed.
* **A common distinction** is a nonconstant answer $f(U)=g(W)$ on every allowed input. Different reading rules are allowed. The earlier experiment required the same rule and variation within a triangle. This study also counts answers constant on each triangle but varying across them.
* **Joint retention** means the ordered output pair determines the ordered input pair. No such requirement is imposed in the main classification.

Join the two sets of output labels by an edge for each attainable pair. A common answer must be constant across each edge and hence each connected component. The component index itself is readable on either side. The number of components therefore counts the values of the finest common answer. One component means no nonconstant common answer. This does not imply statistical independence. For instance, two tips in the example below are always different.

The original inputs have one component. For any distinct nonzero first charges the two equations requiring a common partner are independent over the binary field. They have a solution. Thus a nonconstant common answer after the encounter really is a gain over the input pair. We only count exact answers from the resulting local state alone. Access to one's previous input is an additional resource.

## The Missing Pivot Theorem

In dimension four label the 15 nonzero charges by the 15 edges on six marks. Positive pairs are edges meeting at one mark. Write the two inputs as $\{a,b\},\{b,c\}$ with distinct marks. Return **$a$ and $c$**. Each side discards the shared endpoint and keeps its own outer endpoint.

With the first edge fixed, changing which endpoint is shared changes the first output. With the second fixed, changing the outside endpoint also changes it. Both sides are affected. Every distinct ordered pair of outputs is possible. Given any two first outputs, choose a second output different from both. This forces the same answer at the two first outputs, hence everywhere. All 120 inputs collapse to 30 ordered outputs with four possible pivots each. Under uniform inputs the unrecoverable pivot has exactly two bits of conditional entropy.

For example the inputs {0,1} and {1,2} yield 0 and 2. Replacing 1 throughout by 3, 4 or 5 leaves both outputs unchanged. No participant needed a goal or a later decoding task.

**Why these are the native charges.** Take the even subsets of six marks under symmetric difference and identify complements. The quotient has dimension four. Intersection parity descends to a nondegenerate alternating form. Indeed a vector pairing to zero with every two-element set has all coordinates equal, hence represents zero. Every nonzero class has a unique two-element representative. Paired bases identify this model with every nondegenerate alternating binary four-space. Permuting marks preserves the form. Conversely, any comparison symmetry permutes the six stars of five edges because these are all five-element pairwise intersecting edge families. Two adjacent edges share a center, and an edge avoiding that center and meeting both completes a triangle to which no fourth edge can be added. Each edge is the intersection of two stars. Thus every symmetry acts by permuting marks, and the tip rule respects the required symmetry.

## The Only Two Escapes Theorem

In dimension four, up to renaming the used outputs, the only genuine laws respecting comparison symmetry with no common distinction are the two projections to an outer endpoint, $L=a$ and $L=c$. Each output pair has four preimages. The two laws reverse the assignment of tips to participants.

**Proof.** The 120 inputs are ordered triples of distinct marks. Fix $(a,b,c)$ and let $K$ be the permutations carrying it into its own local equality class. Because permutations preserve the partition, $K$ is the subgroup stabilizing that class. Its orbit of the fixed input is exactly that class. It contains all permutations of the three unused marks.

Connect two marks when their transposition belongs to $K$. Along a path, conjugating transpositions gives the transposition of its endpoints, so $K$ contains every permutation within each component. It permutes the components. Let $C$ contain the three unused marks.

* If $|C|=6$, the output is constant.
* If $|C|=5$, the remaining mark is fixed and $K$ is exactly the symmetric group on the five. The record is one ordered position. The middle position is common, while either tip works.
* If $|C|=4$, the two remaining marks form an invariant set. The class specifies either this unordered pair or its ordered version, since $K$ already contains all permutations of the other four. The pairs $ab$ and $bc$ alone ignore one input. Their ordered versions reveal the pivot on both sides. The unordered pair $ac$ is shared even when its order is also recorded.
* If $|C|=3$, the partition into the used and unused triples is readable, possibly only as an unordered split. Indeed $K$ preserves $C$ or interchanges it with the other three. This split is unchanged on reversing roles and varies across encounters.

These alternatives exhaust the possibilities. The graph calculation above proves sufficiency.

## The Six-Pivot Theorem

With joint retention added in dimension four, the smallest possible number of common values is **six**. Return $(a,b)$ and $(c,b)$. The pivot is common, and knowing both sides gives the full triple. Each pivot gives one connected graph of unequal outer endpoints on the five remaining marks. There are six components.

For minimality use the preceding proof. Five or six marks in $C$ cannot retain the triple jointly. Four marks in $C$ permit joint retention only for the ordered versions of $ab$ or $bc$, both of which reveal the pivot. Three marks in $C$ reveal at least the ten unordered splits of six marks into triples. The cost here concerns the cardinality of the finest common answer, with no probability distribution stipulated.

## The Forced Plane Theorem

For every even $d\ge6$, a genuine comparison-symmetric law either reports exactly the sum $x+y$ up to renaming, or each local state determines the entire plane $\{0,x,y,x+y\}$. In particular both cases produce a common distinction. With role sensitivity the sum-only case is excluded. This conclusion does not force each participant to know the whole ordered pair.

**Proof.** Write the three ordered positions as $x,y,x+y$. Suppose two inputs on different planes $P,Q$ give the same local state. Choose $q\in P^\perp$ outside $Q$ pairing to one with some member of $Q$. Such a member exists since $Q$ is not contained in $(P^\perp)^\perp=P$. There are $2^{d-3}\ge8$ choices in $P^\perp$ before excluding the four members of $Q$.

The transvection $u\mapsto u+B(u,q)q$ fixes $P$ and preserves the form. It follows that the encounter on $Q$ and its transformed version agree locally. Their ordered triples agree at one position $v$ and differ at another position $a,a'$ with $B(v,a)=B(v,a')=B(a,a')=1$ and $a'\ne a+v$.

As in the earlier reciprocal proof this equality transports to all such triples at the same positions. Indeed $a'=a+v+w$ for nonzero $w$ perpendicular to $v,a$. Complete $v,a$ to a paired basis by choosing $w$ and a partner in the complement and continuing there. Matching bases gives the desired comparison symmetry.

For fixed $v$, choose independent orthogonal $e,f$ in the complement of $v,a$, possible in dimension at least four there. The entries

$$a,\quad a+v+e,\quad a+f,\quad a+v$$

give a chain of forced equalities by the transported rule. Thus $a$ can be replaced by $a+v$. For any other $u$ with $B(v,u)=1$, one of $a,a+v$ pairs to one with $u$. Unless $u$ already equals an endpoint, the transported rule gives equality to that endpoint. **Every encounter with the same entry in the fixed position has merged.**

Consequently $L$ factors through just one of $x,y,x+y$. An invariant partition of the nonzero charges is either discrete or constant. To verify this, positive pairs are transitive by paired bases, and distinct orthogonal pairs are transitive as well. For the latter choose a partner for the first vector orthogonal to the second by solving two independent equations, then pair the second in the complement. The positive graph is connected by common partners. The distinct orthogonal graph is connected because positive pairs have a nonzero common perpendicular. Thus any nontrivial identification propagates everywhere. Only the sum coordinate remains genuine. If there is no collision across planes, the plane itself is readable, proving the alternative.

## The Exact Common Capacity Theorem

Let $N=2^d$, $M=(N-1)N/2$. The table gives the minimum number of values of the finest common answer under comparison symmetry and genuine interaction. The last two columns impose separate additional conditions.

| Dimension | Genuine | Also role sensitive | Also jointly injective |
|---|---:|---:|---:|
| 2 | 2 | 2 | 6 |
| 4 | 1 | 1 | 6 |
| Even $d\ge6$ | $N-1$ | $M/6$ | $M/6$ |
| Example at 6 | 63 | 336 | 336 |

For large dimensions the forced-plane proof gives the bounds since each plane accounts for six ordered pairs. The sum attains $N-1$. Returning the plane and one's own input gives joint injectivity and exactly one connected component per plane. Within each plane the output graph joins unequal points of a three-element set. This law remains genuinely sensitive to the other input because the plane can change. At dimension four use the two tip results.

In dimension two the three nonzero points form a single triangle. The six encounters are acted on freely and transitively by all six permutations. A local class through a fixed input corresponds to a subgroup as in the four-dimensional proof. The full subgroup gives a constant. The three order-two subgroups give one of the three ordered positions, of which only the sum is genuine. The order-three subgroup records cyclic orientation. Swapping the sides reverses it. One participant can flip its bit, so the finest common answer has two values, even though requiring identical decoders would give just one. Only the trivial subgroup retains the joint input, giving six common values.

## The Six-Label Obstruction Theorem

Suppose the same two output labels must themselves make another positive pair in the original space. In four dimensions a shared-answer-free genuine rule would need six distinct nonzero output charges, every two of them positive. Their comparison matrix is zero on the diagonal and one everywhere else. Over the binary field this is $I+J$ with $J$ all ones. It squares to the identity since six is even. Its rank is six, whereas a comparison matrix realized in four dimensions has rank at most four. This is impossible.

The bound is sharp for embedding this output graph alone. In the adjacent-bit convention six-dimensional charges 1, 2, 7, 11, 31 and 47 pair to one across every distinct pair. This embedding does not supply a repeated fully symmetric law on the larger domain.

There is a stronger obstruction. For $d\ge6$ the sum gives equal outputs and a plane record requires more than $N-1$ nonzero labels. In dimension four the subgroup proof leaves only the tip rules, identical outputs, or at least 20 local labels, apart from one possible ten-label unordered split. That split is identical on both sides. To see the size claim when $|C|=3$, a fixed component specifies the used triple (20 possibilities). If components can interchange, both full three-point permutation groups are present by conjugation and the split is the entire record. Hence **no genuine deterministic same-law update under these symmetries closes on positive pairs in any even dimension at least four**. More state, weaker symmetries, restrictions of the input set or another carrier change the problem.

## The Reversible Counterexample Theorem

Drop comparison symmetry but keep both inputs essential and the same rule at each side. Exchange $(1,2)$ with $(1,3)$ and also exchange their reversals, fixing all other ordered pairs in adjacent-bit coordinates. The map commutes with swapping participants and is its own inverse. Both outputs depend on both inputs. For example fixing first input 2 and changing the second from 1 to 3 changes the first output from 3 to 2. With second input 1 the two first inputs 2 and 3 yield different first outputs.

This operation permutes the complete positive-pair set. Its output graph therefore has the same single component as the input graph. No common distinction is acquired and no joint information is lost. This rules out an unconditional time arrow. With comparison symmetry retained the four-dimensional tip rule does have an irreversible projection if the two tips exhaust the surviving state. Retaining a hidden pivot would change that conclusion.

## Verification

[partitions.py](partitions.py) independently enumerates the equality patterns invariant under all binary transvections in dimensions 2, 4 and 6. It extends the [earlier enumeration](../reciprocal-records/probe.py). At each size the generated action is checked to be transitive. Each possible merger with a fixed base encounter is closed under generator images and equivalence. A subgroup fixing the base reduces redundant seeds. Repeated joins generate every invariant equivalence since its base class determines every translate. For a local partition and its role reversal, intersect the base classes for the joint fiber and take the equivalence closure of their union for the common answer. Requiring the same decoder additionally identifies each pair with its reversal. The [log](partitions.log) has all 6, 17 and 10 patterns respectively. A local rule uses both inputs essentially exactly when neither fixed-input fiber is entirely inside the base class, by transitivity.

[checks.py](checks.py) checks the edge model, all 720 mark permutations on all 120 encounters, the direct component counts, the capacity witnesses, the maximum four-dimensional clique, the six-dimensional embedding and a symmetry violation for the reversible map. [Results](checks.log) · [Browser tests](browser.log). These are written proofs and finite calculations. No claim of scientific priority or physical measurement is made.

~~~sh
python3 -B partitions.py | diff -u partitions.log -
python3 -B checks.py | diff -u checks.log -
node browser.cjs
~~~

Python 3.9+ uses the standard library. The second script also rebuilds the explorer. The browser check requires Node, Playwright and Chrome and exports both projections.

[Outer endpoints SVG](tips.svg) · [16K PNG](tips.png) · [Pivot retained SVG](pivot.svg) · [16K PNG](pivot.png)
