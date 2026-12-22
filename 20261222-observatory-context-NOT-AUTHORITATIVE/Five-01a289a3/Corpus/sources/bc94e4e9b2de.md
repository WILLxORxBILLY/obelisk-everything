# Can otherness distinguish an operation from its reversal?

[Quarter-turn proof](Direction.lean) · [Nine-object proof](Nine.lean) · [Finite checks](direction.py) · [Replay](direction.log) · [8K figure](direction-8k.png)

The [foundational text](../otherness/OTHERNESS.md#L13) treats otherness D as symmetric and irreflexive, with at least one positive pair. Its [historical record](../unify-land/research/codex-studies/axiom-backend/EVIDENCE.md#L15) cautions against supplying dualities. The [earlier overlap result](../Otherness-Actuality/Orientation.md) distinguishes the roles of two endpoints. Here the issue is whether an entire operation can be distinguished from its inverse. A rule on a static table does not imply that the rule is executed.

![Local retracing and a definable rotation](direction.png)

## The Reversal Test Theorem

Take a finite table D and a permutation T. A relabeling h preserving D makes the two descriptions identical precisely when hT = T⁻¹h. In that case every name-independent test of the entire structure gives the same answer in both descriptions. Conversely, if no such h exists, enumerate all labelings, write the table and operation in each, and take the least string. The two least strings differ, since equality would give just such a relabeling. This is an existence test. The string ordering supplies a convention if used to pick a winner.

On plain inequality every permutation can be reversed. Number each cycle of T modulo its length. The map i ↦ −i on each cycle preserves inequality and reverses T. Even marking one point does not help here since that point can be numbered zero. Thus otherness does not universally force a direction. In particular the [six versus seven calculation](RECOVERY.md#the-first-asymmetric-inverse-theorem) retains the coordinate probes defining a dependency. Arbitrary renaming of the sixteen words need not preserve those probes.

## The Retracing Theorem

In the [witness model](../witness-independence/REPORT.md#source-and-scope), a quarter-turn I has fourth power identity and its square complements every answer. For every witness x, write s(x) = D(x,Ix). Then

    D(x,I⁻¹x) = D(x,I²(Ix)) = 1 − s(x)
    s(Ix) = D(Ix,I²x) = 1 − D(Ix,x) = 1 − s(x).

Thus the current witness distinguishes the two proposed moves by a single comparison. At the next witness that same answer points back. Choosing the positive neighbor everywhere gives an involution. Choosing the negative neighbor does too. In particular I itself cannot preserve D. These statements use no dimension bound. [Lean](Direction.lean) checks them under the stated hypotheses.

On the eight odd witnesses the comparison is 1 XOR the binary dot product. All 12 roots of the partner map admit exactly four reversing symmetries among the 48 table automorphisms. The positive and negative neighbor maps are two of those reversers. No reverser fixes a witness, since it would have to identify opposite answers there. A marked witness therefore suffices to distinguish the two global candidates on a given axis. The earlier [shared phase result](../witness-independence/REPORT.md#the-relative-orientation-theorem) supplies a pair of candidates only after the alignment is identified.

## The Overlap Anchor Theorem

For the [matching and square](previous.md#the-matching-and-square-theorem), the unique common link provides two distinguished singletons. For either compatible pair (I,K), the comparisons from those singletons to their turned images agree. Simultaneous inversion flips both answers. Thus one can specify the unique pair giving a positive answer at the overlap, using no extra named point. Choosing the negative pair is equally definable. This is a rule on the already supplied encounter.

To verify, identify matched names and encode each by its membership in the row and column supports a,b of the square. All four codes occur. Interchanging the two bits gives a permutation H between sides fixing the overlap code 11. The formulas in the earlier proof exchange a and b, hence HI = KH. This proves agreement because H preserves the local comparison. On the product the side exchange (x,y) ↦ (H⁻¹y,Hx) preserves both questions and conjugates (I,K⁻¹) to (I⁻¹,K). If the two roles are interchangeable, even this anchor cannot orient the product generator. With roles distinguished it supplies a reproducible choice by the positive-answer rule. The checker verifies all 576 labeled instances.

## The Nine-Object Rotation Theorem

Among finite simple undirected comparison tables admitting a **comparison-preserving permutation** T which no table symmetry conjugates to T⁻¹, the minimum size is nine. At nine the minimum number of positive unordered pairs is fifteen. These bounds do not concern arbitrary operations, marked points, directed graphs or the preceding quarter-turn, which changes comparisons.

**Construction.** Use three triples A, B, C indexed modulo three. Put all three edges within A. Add Aᵢ—Bᵢ, Bᵢ—Cᵢ, Cᵢ—Aᵢ and Cᵢ—Aᵢ₋₁ for each i. The degrees are 5, 2 and 3 respectively. Thus the table itself identifies the three sets. No colors or indices need to be supplied to the reader.

From a degree-five object find its only degree-two neighbor, then that object's only degree-three neighbor, then the other degree-five neighbor. This defines Aᵢ ↦ Aᵢ₋₁. The unique A–B and B–C matchings transport this rotation to B and C. It preserves every comparison. Every table symmetry preserves the rule and therefore commutes with the rotation. As its order is three, its inverse differs and no table symmetry reverses it. In fact the only symmetries are the three simultaneous rotations, since the image of one A determines everything. [Lean](Nine.lean) checks the table, order, preservation and degree rule. The inverse relation is also definable by interchanging the arguments of the rule. Neither direction is singled out as a physical future.

**Lower bound on size.** Write the cycles of T in modular coordinates. Within one cycle, invariance means edges depend only on differences, and symmetry makes the allowed differences closed under negation. Any reflection i ↦ c − i therefore preserves internal edges and reverses T. Between cycles of lengths m,n, the simultaneous shift has orbits indexed by the difference modulo gcd(m,n). Indeed simultaneous shifts preserve this residue and each orbit has length lcm(m,n), exhausting the pairs of that residue. A reflection on each cycle sends a difference d to c₂ − c₁ − d.

For up to nine vertices, unless the cycle lengths are 3,3,3, there can be at most one pair with gcd greater than two. Its gcd is three or four. Every subset of a triangle or square is preserved by some reflection (for two points exchange them, and use complements for larger sets). Choose the two constants accordingly. When the gcd is four the lengths must be 4,4 and at most one fixed point remains. When it is three the lengths are 3,3 or 3,6. For 3,3 all other cycles have length at most three and their mutual constraints are met by zero constants. For 3,6 no vertices remain. With no exceptional pair, zero constants work throughout since negation fixes residues modulo one or two. Thus the only outstanding case is three triples.

**Lower bound on edges.** In three triples the 36 unordered pairs split into 12 orbits of size three. An invariant table is any of 4096 subsets. Every possible reverser permutes the triples then reflects each independently, giving 6 × 27 candidates. The exhaustive [check](direction.py) finds 108 unreversed tables at 15 edges, 216 at 18 and 108 at 21, with no others. Counts use a fixed permutation and labeled vertices. This last bound uses enumeration. The size bound and construction are direct arguments.

## Scope and replay

Run **lean Direction.lean**, **lean Nine.lean** and **python3 -B direction.py** from this directory. Run **python3 -B direction_figure.py** to regenerate the vector drawing. The two Lean files cover the local identities and explicit nine-object witness. The lower bounds, symmetry arguments and encounter checks have the separate scopes given above.

The nine-object example proves possibility using only an uncolored relation as input. Its incidence pattern is additional information beyond bare existence of a difference. It is not derived from the eight-witness family and does not assert a physical time law. The next test is whether the existing witness comparisons can generate such an oriented configuration without choosing the initial incidence pattern or imposing a preferred ordering.
