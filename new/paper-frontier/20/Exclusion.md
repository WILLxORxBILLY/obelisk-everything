# B · The two-coordinate cross term is impossible

## 1. What is forced

**Theorem 20.1 (computer assisted).** For the actual six mounted charts of [17](../17/Construction.md), suppose an arbitrary real orthogonal four-dimensional controller gives inverse transitions and negative square returns on every input. On the charge-zero product of the two five-letter cells its two lifted cross commutator matrices must have ranks at most one. In either slot the bit on a core and residual triangle depends on **only one** of those triangles, with a single choice of side throughout. This eliminates **all 5,888** ordered rank-two signatures allowed by the [product and cube theorem](../18/Product.md). The argument imposes no finite subgroup hypothesis on the original actions.

**Start with the real solution.** The [orientation proof](../18/Spin.md) applies to its active edges. In oriented coordinates the first projected sign on a cross pair is $F$, the second is $F+L\otimes L$, with $L$ length parity on each factor. Suppose the first has rank two, swapping the slots if necessary. By [18](../18/Product.md) and [19.2](../19/Axis.md) we may take projected tags $k_x$ depending only on the actor throughout the first slot, preserving square signs everywhere. **No replacement is made in the second slot.** For pairs of letters in the core and residual lists, triangle sums of these first tags have the form

$$
(A_i,1),\qquad(1,H_j)
$$

where each pattern is nonconstant and is the set of ten triangle sums of binary edge labels on five letters. Bits are encoded low bit first. The second cross pairing is $A_i H_j$. One side in the second projection is an actual two-element group. On that side a zero entry of its pattern gives the identity, and its surface bit is zero. The corresponding first surface bit must therefore be one.

Subtracting a grade-linear map from the tags is a vertex gauge. The four star pairs on each side together form a basis of the eight grades. Set their tags to zero. Now the six free pair labels per side are exactly its six root-triangle tags. The surface bit of a side in the first slot is the sum of the six variable bits. To see this, use increasing lexicographic order on the ten pair positions. Opposite copies of the same replacement are traversed in opposite numerical directions. Thus only the commutator of disjoint replacements contributes. Each actor occurs three times in the fifteen pairs of disjoint actors. For tags $(a,1)$ and $(b,1)$ the commutator is $a+b$. The length coordinate here can be taken as one on every replacement by a vertex gauge on the product. [All 64 evaluations](geometry.py) check this convention.

The two letter permutation groups are $S_5$ and $S_3\times S_2$, the latter preserving the early three-set. The verifier checks their action on the actual menu. There are five and fourteen orbits of nonconstant patterns, three and eight respectively with surface bit one. Choosing the side that supplies the two-element group leaves $3\cdot14+5\cdot8=82$ tests. Overlap is intentional. Each eligible ordered signature falls under at least one test after the possible slot exchange.

### From the second quaternion to finite constraints

For a triangle $a$, put $k(a)=\sum_{x\in a} k_x$. At every linked pair of triangles $a,b$, nine negative squares force their real returns to anticommute. Their second lifts therefore anticommute exactly when

$$
R_{ab}=1+[k(a),k(b)]=1.
$$

Otherwise those lifts commute. An anticommuting pair of unit quaternions consists of perpendicular pure imaginary units. A unit commuting with both belongs to $\{1,-1\}$. These assertions follow by separating scalar and vector parts of quaternion multiplication.

1. **Carry the triangles.** Group occurrences of a triangle by rebasing through one of its own edges or sliding over a compatible edge. Both conjugation and inversion preserve identity and half-turn status in the projection. The [enumeration](geometry.py) groups 28,815 linked occurrences into 385 components. In **each** component every neighbor occurs with the triangle somewhere, and each mutually linked pair of neighbors occurs with it simultaneously somewhere. Thus $R_{ab}=1$ forces a half-turn throughout every component of $a,b$. A triangle commuting in the second lift with two mutually anticommuting neighbors is projectively identity on every component. In particular a side known to be projectively identity on the product cannot pick up a forced half-turn elsewhere. One product placement is enough.
2. **Close tetrahedra.** At an actual four-vertex clique with all four boundary triangles linked to some partners, use the component of each particular face. Around the boundary, its four returns transported to one base have product identity in suitable order and orientations, by cancellation of the six edges. If three project to identity the fourth does too. If two project to identity the other two agree on half-turn status. The verifier uses 1,105 component tuples. It never identifies disconnected components by fiat.
3. **Test directions in three dimensions.** Take triangles at one grade whose tags belong to $\{0,3\}$. Every linked pair among them must be perpendicular in the second slot. Isolated vertices may be assigned arbitrary lines. [219 explicit subsets](sets.json) are verified impossible by [the branching proof](../18/arena.py). For two lines either they coincide or all common perpendicular neighbors coincide. Merge each allowed alternative, inheriting incidences. A loop on a merged vertex is impossible. The verifier accepts a subset only if all branches contradict nonzero length. It also verifies a common grade before applying the 1,440 symmetries. Each such set must contain a triangle with unequal tag bits. This yields 315,360 clauses counting repeats between templates.
4. **Test angles.** For every core triangle with tag 3 apply [the cylinder obstruction](Cylinder.md). Guard the equations by that tag, the residual pattern, the complementary core pair tag and the twenty mixed actor bit sums. These determine the actor data used by the elimination apart from the twenty low bits that remain variables. In particular the pure residual tags are determined by the residual pattern and the star gauge. The resulting affine restrictions are necessary on the **entire guard**, so can be retained across searches.

### Exhaustion

[The Boolean verifier](solver.py) uses the 140 actor bits, derived triangle tags, the second commutator flags, a forced half-turn flag per triangle and possible half-turn and nonidentity flags per component. It imposes implications, allowing extra Boolean models. The actual statuses of a real solution would satisfy every one. All XOR definitions are encoded in both directions. A concrete assignment surviving this stage is tested by integer row elimination. If it violates a guarded equation, that equation and its companion rows are added, then the search resumes. An assignment escaping all these tests or an unfinished search aborts the proof.

[The log](solver.log) has 82 unsatisfiable exits and 136 candidate examinations. These are counts for this ordering, with consequences shared across tests. Case zero alone has six candidates before its final exclusion. Exhaustion is a finite SAT computation, with the solver and translations in the trusted base. No inference of geometric existence is made from satisfiability of a relaxation. This proves the rank assertion. By the [product classification](../18/Product.md), if both remaining matrices have rank one then their common factor on one side must be length. This follows also by noting that a sum of two nonzero rank-one tensors can have rank one only if one pair of factors coincides. If one matrix is zero the other is the length product. On triangles length is one, proving the last assertion.

## 2. What is supplied

The ordered spin bits require an oriented mathematical frame. The proof uses only the existing negative interchange specification, even at a single common occurrence. A bare reading that the two orders are opposite sees the sum of the bits, which is constant. Inferring a measuring instrument for the individual bits would be circular.

## 3. Minimum repair

A search carrying just product consistency misses the obstruction. All 5,888 rejected signatures have product realizations before extension. Even the direction and tetrahedron tests leave a candidate that needs the phase test to reject at this level. [The explicit signed relation](relation.json) exhibits the parity failure. The [measurement law](Stripe.md) prices the effect on the surviving product records.

## 4. Remaining obligation

There are **254 remaining product signatures**, 248 with ranks one and one, and six with a zero factor. These are an upper bound on the global image. The proof no longer licenses an actor-valued four-group replacement there. The global [semilinear reduction](../19/Price.md) still applies. Excluding both remaining families on charge zero would force dimension eight. A four-dimensional upper bound instead requires actual compatible maps on both charges. Neither follows from the count.
