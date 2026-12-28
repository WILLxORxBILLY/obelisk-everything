# Seventeen commuting classes and eighty-five triples

**The same eight-bit words admit a nested partition, 255 = 17 × 15 = 17 × 5 × 3.** Each class of fifteen is a maximal commuting Pauli class for the fixed adjacent-bit pairing B. The five triples within it are precisely orbits of the common linear map J₀ used for the entirely inactive spread. The [seventeen-class construction](../inputs/strength/Spread.md) L25–55 is the case n=8, r=0, s=4 of the residual-mask model.

## Explicit coordinates

Use K = F₂[t]/(t⁴+t+1), encoding coefficients with the constant bit first. The polynomial has no binary root and gives remainder 1 modulo the only monic irreducible quadratic. Thus K is a field of order 16. Put ω=t⁵=t²+t, integer 6. Then ω²=ω+1, so {0,1,ω,ω²} is its four-element subfield.

Send an integer word x with least significant bit x₀ to (a,b) in K². Its even bits x₀,x₂,x₄,x₆ are the coefficients of a in E. Its odd bits x₁,x₃,x₅,x₇ are the coefficients of b in F.

    E = (1,6,2,12)       F = (9,3,7,1)

For Tr(z)=z+z²+z⁴+z⁸ the sixteen pairings Tr(EᵢFⱼ) equal the identity matrix. Consequently

    B(x,y) = Σᵢ (x₂ᵢ y₂ᵢ₊₁ + x₂ᵢ₊₁ y₂ᵢ) = Tr(a b′ + a′ b).

In both E and F, entries two and four are ω times the preceding entry. On each such pair multiplication by ω sends (u,v) to (v,u+v). On the interleaved word this is exactly J₀ with basis images

    4, 8, 5, 10, 64, 128, 80, 160.

The [strength checker](../inputs/strength/Check.py) L12–23 and L45–53 uses the constant coefficient functional instead of the trace. It equals Tr(9z). Replacing F by F/9=(1,6,14,2) restores the same binary pairing in that convention. The finite slopes then reindex by division by 9.

## Why the refinement works

For every c in K take the graph (a,ca), and add the vertical line (0,b). They partition the nonzero vectors by slope. On each line the field determinant ab′+a′b vanishes, so B vanishes. Each has four binary dimensions, half the dimension of the nondegenerate space. Thus each equals its orthogonal complement. Multiplication by ω preserves the slope and partitions the fifteen nonzero words into five triples {x,J₀x,J₀²x}. Each sums to zero and is inactive.

In [groups.json](groups.json) rows 0 through 15 are the finite slopes and row 16 is vertical. [bases.json](bases.json) gives a binary basis u,J₀u,v,J₀v per class. [lines.json](lines.json) lists the fifteen nonzero words per class. Run **python3 -B tower.py** to test all 65,536 pairings, 256 operator images, seventeen complements and eighty-five triples. Providing the sibling spread directory as its argument also checks exact equality with the earlier two JSON witnesses.

## How much freedom remains?

Among four-dimensional binary subspaces that are unions of whole J₀ triples after deleting zero, exactly 85 are maximal commuting classes. Each triple belongs to five classes. There are **120 ways** to partition the fixed 85 triples into seventeen such classes. Each class occurs in 24 partitions. They are all equivalent by linear maps preserving B and commuting with J₀.

These are finite counts. [packings.py](packings.py) spans each compatible pair of distinct triples. This is exhaustive because their two disjoint planes already span four dimensions. It recursively covers the least uncovered triple by one compatible class at a time, listing each partition once. For equivalence it checks the linear maps

    x ↦ x + (a+b)w + a J₀w,   a=B(x,w),   b=B(x,J₀w),

for all nonzero w. Each map is checked on a binary basis for involution, commutation with J₀ and preservation of B. The orbit of the displayed partition under these maps exhausts the list. Run **python3 -B packings.py**. In [packings.json](packings.json) the blocks index the triples flattened in row order from groups.json, and the partitions index the blocks, all from zero.

## Operational limit

Here the 255 labels name question masks, elements of the dual input space. The [85-setting experiment](../inputs/clock/Labels.md) L35–46 groups nonzero error displacements in the primal space. The chosen B gives an explicit identification x ↦ B(x,−). It is extra structure. A change of error basis requires the dual change of mask coordinates to preserve evaluation. These counts exhibit a common geometry. They do not identify a retained setting with a commuting measurement class or turn strength 1/17 into an error probability.

## The actual 255 names, in both conventions

The acquisition study now supplies its own [subfield proof](../inputs/strength/Tower.md). There the field of 256 elements uses polynomial 285 in binary notation, α is encoded by 2 and the earlier [exponent array](../inputs/clock/Menus.json) is α⁰ through α²⁵⁴. In that encoding use t=152 in the embedded field of order 16 and u=18. Direct multiplication gives

    t⁴+t+1 = 0          t⁵ = α⁸⁵ = 214          u¹⁶+u = 1.

For a paired word with coordinates (a,b) defined above, send (a,b) to a+ub using this embedding of t. The eight columns, least significant first, are

    1, 166, 214, 74, 152, 66, 68, 18.

The determinant follows from expanding xy¹⁶+x¹⁶y and using u¹⁶+u=1. Multiplication by α⁸⁵ rotates each triple in the same order as J₀. For example, paired 1,4,5 becomes 1,214,215. This is the first setting in the original array.

[Lean](../input/Spread/Crosswalk.lean) checks the original exponent list is a permutation, all 85 indices occur once, and every oriented triple matches the actual array up to cyclic rotation. Within each outer class the indices agree modulo 17. The [independent calculation](identify.py) verifies linearity and the alternating pairings on all 65,536 word pairs and compares both source arrays. [All correspondences](labels.json) · [Replay results](../records/tower.log).

## The same incidence rule fixes the memory test

For these inactive orbits choose representatives x and y. The two bits p=B(x,y), q=B(x,J₀y) generate the three entries p,q,p+q cyclically. Each table entry in row i, column j depends just on i+j mod 3. The [general proof](../input/Plane/OrbitNotes.md) explains why every nonzero table has exactly six ones.

The v6 recovery criterion applied to the table tells you exactly which entries to keep. Any two distinct cyclic positions recover p and q. Two occurrences of one position can confuse the zero table with a nonzero table. For example, if the readout is p alone then (0,0) and (0,1) agree. This converse assumes all four bit pairs occur. It holds over the whole nondegenerate space for fixed nonzero x. It also holds for the particular set of ordered pairs of distinct triples using their least representatives, tested as an ensemble. If the identities of both triples are already known as inputs, the table is computable directly.

Of the 36 unordered pairs of distinct cells, 3 × 3 = 9 sample a repeated position. The remaining 27 succeed. [Lean criterion](../input/Plane/Answer.lean) · [Enumeration](recovery.py) · [Failed cases](collisions.json). The JSON indexes triples from zero in flattened group order and cells from zero in row order. Each failure lists two inputs, the two triple indices followed by their nine entries. These are counterexamples to that particular readout.

The [intersection proof](Intersections.md) counts the 120 partitions without relying on a search. The [quantum proof](../domains/Bridge.md) connects the same incidence to the capacity of a delayed reader. One triple is compatible with exactly 20 of the 84 other triples. Each of the other 64 gives a full-rank pairing between the two planes. Multiplying by 85 and dividing by two gives 850 and 2,720 unordered pairs. The same counts recur for intersections between maximal classes. A compatible pair of triples spans a unique class. Two distinct classes meeting in a triple determine that triple uniquely.
