# Does comparing relationships force movement?

[Lean](Relations.lean) · [Finite checks](relations.py) · [Replay](relations.log) · [8K comparison](relations-8k.png)

The [relational starting point](../otherness/OTHERNESS.md#L13) asks for some positive difference. It does not ask that every comparison return yes or that an operation occur. Here we grant the [recursive comparison of terms](Terms.lean#L13). Write + for disagreement of rows and B for their comparison. The [uniqueness result](Terms.lean#L92) specifies how a relationship is compared once evaluation against a common probe is required. There are two different experiments.

## The Middle Cancellation Theorem

Represent the two relationships incident at y by x+y and y+z. A common probe p distinguishes them exactly when it distinguishes x and z.

    B(x+y,p) + B(y+z,p) = B(x+z,p).

Hence different relationship profiles exclude a return to the same profile. They do not force two moves. Setting x=y and taking a distinguishable z already passes this test. With the full row language, requiring both relationships to be nonzero and different is equivalent to requiring three distinct profiles. It is a way to test the condition, not a reason it must hold. In particular a positive link x,y traversed back to x still gives two positive endpoint comparisons.

## The Incident Comparison Theorem

Instead apply the existing comparison directly to the two relationships. Bilinearity and alternation give

    C(x,y,z) = B(x+y,y+z) = B(x,y) + B(x,z) + B(y,z).

This is the parity of the three pairwise answers, invariant under every permutation of the three positions. A repeated profile gives zero. Consequently a positive C forces two changes and excludes immediate retracing. If B(x,y) and B(y,z) are already positive, C is exactly B(x,z). No clock or time index is needed to evaluate this property of a triple. The predicate does not distinguish an incoming from an outgoing edge.

There is a positive existence result with no search for a third primitive. Given B(x,y)=1, z=x+y compares positively with both. Thus C(x,y,z)=1. Closure generates the whole triangle at once. It does not select a walk through it. For instance, at the level of unordered pairs the map {x,y} ↦ {x+y,y+z} is one possible use of the construction only after choosing the shared endpoint y.

## The Silent Lines Theorem

Apply C to three groupings of the same three distinct witnesses as in the [Fano plane calculation](MEMORY.md#the-fano-plane-theorem). Their possible inner rows form a line {e,f,e+f}. All three pairwise comparisons equal B(e,f). Thus, on such a line, C on three distinct points has that same value.

On the space of even masks B is ordinary binary dot product. Its radical, the vectors orthogonal to the entire space, is {0,1111}. Indeed testing against every two-bit mask forces every coordinate equal. The quotient by that radical is a nondegenerate alternating plane. Two distinct nonzero points on a line avoiding 1111 have independent images in the quotient and therefore compare positively. On a line through 1111 every internal pairing vanishes.

| Groupings for a fixed final witness | Lines | Constructions | Direct incident test |
|---|---:|---:|---|
| Original partner family | 3 | 9 | Always zero |
| Remaining family | 4 | 12 | Positive exactly on three distinct points |

For the original nine, the zero comparison persists between any two terms built solely from the points of a single such line, at every depth. Their span is still orthogonal to itself. This is a limitation on internal probes. Their full profiles against the original witnesses remain distinct. Two appropriately chosen original probes separate a known line, while three fixed probes suffice for all seven points. One and two respectively cannot suffice by counting. The checker enumerates all probe sets.

Even allowing a reader to see the final answer and every recursively composed whole-term answer cannot recover the original grouping by the [Final Answer Theorem](MEMORY.md#the-final-answer-theorem). Feeding two inner rows to a test already gives it access to structure that the final answer discarded.

## The Three-Position Theorem

What if one requires positive comparisons at every level of a list? This section tests a stronger condition. A list is a mathematical arrangement of slots. It is extra structure, even when the slots are supplied simultaneously.

For a finite list x form its adjacent differences Δx. At each level k test B between every two neighboring entries of Δᵏx. **All tests are positive if and only if**

    B(xᵢ,xⱼ) = 0 for i ≡ j modulo 3, and 1 otherwise.

Proof. A reference list repeats a,b,a+b for any positive pair a,b. Differencing shifts this triple cyclically, so every test passes. The tests determine the whole comparison matrix. For a gap m ≥ 1, compare the entries of Δᵐ⁻¹x starting at i and i+1. The first includes xᵢ once and the second includes xᵢ₊ₘ once. Their pairing contains B(xᵢ,xᵢ₊ₘ) with coefficient one. All other terms have smaller gaps, already known by induction. Therefore the reference matrix is the unique one giving all yes. Conversely bilinearity makes every test determined by that matrix. This proof works at arbitrary finite length, and applies to infinite lists by taking finite windows.

In particular, three residue classes of **internal answers** are forced when there are at least three slots. No orientation is selected. Reversing the slots preserves the test results. A sequence need not exist physically for these statements to hold.

## The Eight-Witness Return Theorem

For the original eight odd witnesses the first three levels alone suffice. On four slots a,b,c,d the base tests demand positive adjacent comparisons. The next level then gives B(a,c)=B(b,d)=1. The last test gives

    B(a+c,b+d) = 1 + B(a,d).

The witness graph consists of two four-cliques with a matching between them. Every positive triangle is internal to a single clique since a matching edge has no common neighbor. Both triangles share b,c so a and d are in the same clique. The last test requires B(a,d)=0, hence a=d. Conversely every repeating positive triangle passes all levels by the preceding theorem. The counts below enumerate ordered lists, including both senses and every starting point.

| Tests imposed on four slots | Original eight | Completed sixteen |
|---|---:|---:|
| None | 4,096 | 65,536 |
| Base only | 512 | 7,680 |
| Through first differences | 96 | 1,920 |
| Through second differences | 48 | 1,200 |
| Passing all with different endpoints | 0 | 720 |

A fourth distinct member of the clique passes the first two levels and fails the last. Thus the second differences matter. The three original witnesses on a passing triangle have three distinct pairwise differences on an active Fano line. This conclusion does not turn a silent partner line into an active one.

## The Hidden Bit Theorem

![Two comparison matrices with identical answers and different entries](relations.png)

In the completed four-bit space, fix the first two entries a,b of a passing list of length n ≥ 2. Their plane is nondegenerate because B(a,b)=1. Let s repeat a,b,a+b. Then every solution has the form

    xᵢ = sᵢ + εᵢ h

where h is any one of the three nonzero vectors orthogonal to both a and b, the first two bits ε are zero, and the remaining bits are arbitrary. To prove this, the comparison matrix fixes the projection onto the plane of a,b to be sᵢ. The residuals lie in the orthogonal plane and pair to zero with one another. This second plane is nondegenerate by [nondegeneracy of the four-bit comparison](CLOSURE.md#the-ninth-record-theorem). In a binary alternating plane any two distinct nonzero vectors pair to one. Thus all nonzero residuals coincide. Conversely any such choices leave every internal answer unchanged.

There are 15 × 8 choices of the first positive pair. Counting the all-zero residual only once per pair gives 120 × (1 + 3 × (2^(n−2) − 1)) lists. The enumeration checks the formula through length seven. In the diagram the repeating triple 0001,0010,0100 already includes a residual relative to its first two entries. Toggling 0111 at any positions is invisible internally because it is orthogonal to all three. External probes need not agree.

## Boundary and replay

The original comparison allows both a static table and a device that answers once and [archives the result](../Otherness-Reuse/README.md). For an actual traversal, a memoryless deterministic next-step rule can work on a previously oriented triangle. To allow both incoming paths and continue without returning, the [one-bit lower bound](MEMORY.md#the-one-bit-continuation-theorem) still applies. Nothing here chooses the orientation, supplies simultaneous access to the two relationships, or demands that a positive test be performed or maintained.

Run **sh check-relations.sh** with the included Lean toolchain and Python 3. Lean checks the expansion, endpoint cancellation, distinctness of terms under a positive test, silence, reversal, the second-level identity and the finite witness implication. The general gap induction and hidden-bit formula are written proofs with finite checks. Run **python3 -B relations_figure.py** to recreate the vector diagram.
