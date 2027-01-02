# The one transformation the edge readings cannot see

**No actor or route is given.** Keep the connected independent port basis and ask for all readings at positive products of *two* ports. No need to assume these values are jointly read by a site. Invisibility means leaving each such reading unchanged for each possible probe. The [previous source study](../act-identity/SOURCES.md) identified one silent nonzero profile. We solve for the whole map on cases, without presuming it is a turn.

## A two-element group forced by the comparison data

Let V be a finite separated alternating binary space with connected port basis. The sum of the endpoint labels over each edge gives the corresponding product. Those labels span the hyperplane of even port sums, since summing a path gives its endpoints. Its perpendicular is the line through c satisfying B(c,p)=1 at every port. This follows from separation and independence. Equivalently a silent profile's port readings are constant on every edge.

Now allow **any** map F on V preserving comparison of every two cases and leaving each edge reading unchanged. The difference F(x)+x must lie on that line. Write it as h(x)c with h(x) a bit. Comparison preservation gives

    h(x) B(c,y) = h(y) B(c,x).

Take any port y. It follows that h(x)=h(y) B(c,x) everywhere. Both choices work. Thus the entire invisible comparison-preserving group is

    { identity, T_c }.

This forces the original F18 formula from the observation fibres alone once a nonidentity is requested. No linearity, bijectivity, turn ansatz, common activation flag or selected edge entered the proof. Every odd case changes under the nonidentity solution and every even case is fixed. A demand to move *every* case is inconsistent. The superficially attractive translation x ↦ x+c swaps every fibre, but fails to preserve B, already at zero and any port.

On the cube [hinge.py](hinge.py) gets 0 and 255 as the native [collision](data/Find.obl), then queries [all possible actors](data/AskSilent.obl). Only those two are silent. [Invisible.obl](data/Invisible.obl) checks the unchanged records, verifies the moving solution and rejects the translation. This includes zero among the admissible cases.

## Remove even the edge-fixing requirement

Retain only equivariance under permutations of the unnumbered cube and preservation of comparison. Any such map is injective by separation, hence onto by finiteness. Testing against its image proves linearity. For a d-dimensional cube with odd d, the adjacency matrix A satisfies A²=I over the binary field. Indeed each vertex has odd degree and every distinct pair has zero or two common neighbours. A commuting matrix is constant on pairs at each Hamming distance, since the cube group is transitive on these pairs. Conversely each such matrix commutes. Equivalently it is convolution by a kernel constant on Hamming weight on the translation group. These matrices are symmetric, commute with A and square to the identity for odd kernel weight, to zero otherwise. Cross terms in the square cancel, and each translation squares to identity. Thus exactly 2^d maps preserve comparison, all involutions or identity. Odd weight is one independent equation on d+1 binary coefficients.

On the actual cube the [complete search](data/hinge.json) tries every possible image of one port and transports it under the 48 symmetries. Eight maps survive. Nonidentity movement counts are 128 once, 192 twice and 240 four times. The minimum singles out T_255. More generally a nonidentity linear map fixes at most half the space. Equality for an isometry means rank one difference from identity, so write that difference as h(x)a. The same calculation above forces T_a. Equivariance forces a fixed by every port permutation in the cube group, hence a is the sum of all ports, which is c by odd degree. Thus **the unique least-moving nonidentity anonymous isometry is T_c** in every odd cube dimension. The minimum is an explicit optimization criterion.

## A charge barrier to its execution

Native [derive](data/Polar.obl) reconstructs the historical charge Q. The ledger checks its polarization against B on every ordered pair and Q(p)=1 on each port. Consequently

    Q(T_a x) + Q(x) = B(a,x) (1 + Q(a)).

Every positive product of unit-charge acts has unit charge. Every word of their turns preserves Q, even with repetitions and input-dependent routing. On the eight-port cube c has Q(c)=0. Its turn reverses Q on exactly the 128 odd cases. **No word using only the 120 positively generated actors can realize this update**, even if the word is chosen separately for every input. A linear expression in unrestricted other can form c, after which one turn suffices. This is a real change of the callable menu. A comparison-preserving silent map need not be a symmetry preserving a supplied charge function.

## The price of explaining c

For any odd d≥3 put n=2^d. The translation subgroup acts freely on every unordered positive parent pair of c. Indeed each pair consists of an odd subset and its complement since B(c,x)=1. No nonzero translation fixes an odd subset (its orbits are pairs), and it cannot take it to its complement either, since n/2 is even. Thus every nonempty invariant explanation menu costs at least n pairs. All pairs {p,c+p} attain n. They cannot form a cycle if no other output is assigned. This proves the exact threshold without numerical case search.

With a symmetry-breaking hint having M possible versions permuted by translations, a nonempty equivariant menu of size at most K requires MK≥n. Take the union across the hint orbit. For the translation group this bound is attained for dyadic K≤n by naming a coset of K ports. On the three-cube it is attained even for the full cube group, by using all ports, the two colour classes, four antipodal pairs or eight singletons. [Parents.obl](data/Parents.obl) verifies both hot routes for all 64 unordered decompositions of 255. Their four orbits have sizes 8, 8, 24 and 24. [Route.obl](data/Route.obl) and [Swift Core](data/IdentifyCore.json) independently check the three binary coordinates for identifying one port route in the cheapest orbit. A coordinate frame is granted for encoding. The lower bound counts hint versions, not intrinsic names.

For n ports and N=2^n cases, the explicit search tests N images of a representative using the given group. The charge check costs N² pair tests and the native replay has explicit case banks. The algebraic proofs avoid this enumeration.

## What remains undecided

No implication here removes identity. Even conditional movement of a port by T_c leaves the choice of execution open. If every actual step were required to be this same invisible nonidentity update, each moving trajectory would alternate x and x+c. It admits a two-sided repetition. Forbidding repeated states would allow at most one transition per trajectory. Neither convention independently compels a transition.
