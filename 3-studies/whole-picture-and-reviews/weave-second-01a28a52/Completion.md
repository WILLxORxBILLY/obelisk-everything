# The missing bit can act

The [signed completion theorem](Forced.md) began with reversal of order changing the sign every time. Now drop that premise. Allow a mixture of order-sensitive and order-insensitive encounters. Require instead that on every legal pair, either participant's two forms give different outputs when the other form is held fixed. With exactly two forms this is separate cancellation. Keep exactly the same legality and reassociation tests. In particular no silent product is supplied.

**Result.** Every such partial law still extends to a group. At most one binary coordinate beyond the comparison row and one sign is necessary. But it need no longer be a central phase. There is a test using only active order reversals for whether the extra coordinate actually changes the commutation of completed words.

## The object that must be reconstructed

Use the full nondegenerate binary space V of dimension d≥4 and the paired coordinates from [Gluing](Gluing.md). Put

    W = V ⊕ F₂,     r=(0,1),     h(a)=1+q₀(a) for a≠0,     j(a)=(a,h(a)).

Here q₀(x,z)=x·z. On active pairs j(a)+j(b)=j(a+b). On independent silent pairs the difference from j(a+b) is r. Thus the j values span W. The choice of refinement q₀ changes coordinates by a linear shear and does not change r. The [cancelling-record theorem](../Otherness-Actuality/TriangleParity.md) supplies precisely the linear universal property needed below. Any map on charges into a binary vector space adding on active pairs extends uniquely to a linear map on W. Indeed the scalar single-defect argument in [Forced](Forced.md) expresses each target coordinate as a linear functional on V plus a multiple of h.

Choose the two signs at each charge arbitrarily. Write F(a,b) for the sign bit of the product of the chosen representatives. Separate cancellation makes general output sign the XOR of both input signs and F(a,b). Legal reassociation becomes

    F(a,b)+F(a+b,c)+F(b,c)+F(a,b+c)=0
    whenever B(a,b)=B(b,c)=1 and B(a,c)=0.                     (A)

The directly measurable order bit k(a,b)=F(a,b)+F(b,a) does not depend on conventions.

**Extension lemma.** There is a unique alternating bilinear K on W with K(j(a),j(b))=k(a,b) on all active pairs. In particular K need not equal the supplied eligibility pairing B.

### Two finite checks for the lemma

For fixed a the j(b) with B(a,b)=1 span W. The affine hyperplane of such b spans V. Its graph cannot lie on a linear functional of V because the parallelogram difference of h along u,v in a-perp is B(u,v), which can be one. Hence these lifted neighbors span the extra bit too. This proves uniqueness and injectivity of restriction for every d≥4.

Every alternating K occurs. Use its strictly upper triangular part as a bilinear multiplication sign on W. Its symmetrization is K and bilinearity implies (A). For dimensions four and six, exact row elimination gives the reverse inclusion. Let M have one column per ordered active pair and one row per equation (A). Let R have one row per reversal test. The dimension of R(ker M) is rank([M;R])−rank(M).

| d | columns | legal triples | rank M | stacked rank | difference | dim alternating W |
|---|---:|---:|---:|---:|---:|---:|
|4|120|480|95|105|10|10|
|6|2,016|32,256|1,932|1,953|21|21|

Thus the two spaces coincide. These are the only finite base cases. [Reproducible elimination](patch.py) · [Independent rows, d=4](independent2.json) · [d=6](independent3.json). The check enumerates the given ordered triples, reduces by highest nonzero bit using XOR, then inserts reversal rows. All nondegenerate alternating spaces of a fixed dimension admit paired coordinates by successive orthogonal splitting. A different refinement on a subspace is handled by the shear above.

### Why the checks suffice in every dimension

Work inside nondegenerate four- and six-dimensional subspaces, retaining the same restricted q₀ and r. Their K values agree on nested subspaces by uniqueness.

1. Fix a. The value β(a)=K(j(a),r) is independent of which four-space through a is used. Inside a four-space choose b positive to a. With a,b fixed, all possible complements of their plane are nondegenerate planes in its perpendicular. Those planes are connected by steps sharing a nonzero point. Indeed they are the spans of edges of the connected positive graph there. Two successive planes span at most three dimensions containing a nondegenerate plane. Their span fits inside four nondegenerate dimensions by pairing the possible remaining radical vector with one partner. Adding back the plane of a,b yields at most six dimensions, so the two β values agree. To change b to another b′ positive against a, put a,b,b′ together in a nondegenerate four-space by the same argument. This joins all choices.
2. On the neighbors of a subtract β(a)h(b) from k(a,b). The result is affine linear on their hyperplane. For any parallelogram there, its points together with a span at most four dimensions including an active pair. They fit in a nondegenerate space of dimension at most six. To see the bound, split off nondegenerate pairs in the span and supply one partner per remaining radical basis vector. Inside that space the corrected function is the restriction of a linear functional, so every parallelogram sum vanishes. Translating to a basepoint now gives additivity on a-perp. There is a unique linear extension to V since the affine hyperplane excludes zero and spans V.
3. Restore the extra coordinate with coefficient β(a), obtaining a functional Kₐ on W. Its restriction on any four-space through a, with r adjoined, agrees with the local functional by the lifted-neighbor spanning argument. For active a,b and any t, a,b,t fit together in a nondegenerate four-space. Consequently Kₐ+Kᵦ=Kₐ₊ᵦ on j(t) and on r. By the universal property, a↦Kₐ extends linearly on W. The resulting bilinear form is alternating. Any two j values can be placed together in a four-space, even for a silent pair, so they pair symmetrically and have zero self-pairing. They span W.

This proves the lemma.

## From order to the full signed multiplication

The same double-use experiment A(AB) from [Forced](Forced.md) defines a partner-independent bit q(a). Its independence proof uses separate cancellation and (A), so does not require k=1. On the line a,b,c=a+b, (A) with equal outer letters shows k(a,b)=k(a,c), and cyclically k is constant on the line. Directly adding the six directed signs of the line gives

    q(a)+q(b)+q(c)=k(a,b).

Choose any quadratic form Q on W polarizing to K, for example the diagonal evaluation of its strictly upper triangular matrix. Then q(a)+Q(j(a)) adds on positive pairs, so extends to a unique linear correction on W. Add that correction to Q. This gives the unique quadratic refinement on W with those q values.

Choose an upper triangular bilinear form C with C(w,w)=Q(w), using the cross terms of Q above the diagonal and the linear terms on it. Define

    (u,s)(v,t) = (u+v, s+t+C(u,v)).

Bilinearity proves associativity by expansion. The identity is (0,0) and the inverse of (u,s) is (u,s+Q(u)). The common sign is (0,1). Assign charge a the lift (j(a),0). Its active products have the required order bits and squares. Their sign difference from F is symmetric because k agrees, and constant on each line because q agrees. [The four-line lemma](Gluing.md) now supplies point conventions making every product agree. Thus the entire active table has been realized.

## The three possible answers

Any realization in a group with a nontrivial common central sign has these same data. Squares follow by cancellation. For silent distinct a,b choose t positive against both. The factorization of a using t and a+t forces the commutator of a,b to be a sign, even though we never initially prescribed their product. Consequently the generated group modulo sign is binary abelian. Its actor assignment extends linearly from W. Its commutation pairing and square function pull back to K and Q by uniqueness.

The kernel of that linear map can contain no vector other than 0 and possibly r. Indeed, for v≠0, j(v) cannot map to zero because it would map both other charges of an active triple to the same class modulo sign. And j(v)+r is the sum of two different j values from a silent pair summing to v. Killing this vector also identifies distinct charges. We require the original signed participants to remain distinct.

| Data on r | Consequence in a faithful completion | Smallest order |
|---|---|---:|
| K(r,−)=0 and Q(r)=0 | The bit can be dropped | 2^(d+1) |
| K(r,−)=0 and Q(r)=1 | The bit is central and its lift squares to the sign | 2^(d+2) |
| K(r,−)≠0 | The lift changes order against some original participant | 2^(d+2) |

In the first case quotient the constructed group by the order-two central subgroup generated by (r,0). No two actors coalesce since their V coordinates differ. In either other case killing r modulo the sign would contradict the measured commutator or square. The full constructed group is generated by the two forms of the actors since their j values span W. An extra central involution generated by products but absent from the original actor list can be retained in the first case, so this is a minimum.

## How to detect the extra coordinate without multiplying a silent pair

For fixed a choose b positive to a. In a-perp choose u,v with B(u,v)=1. The four partners b,b+u,b+v,b+u+v are all legal against a. Their j vectors sum to r by polarization. Therefore

    β(a) = k(a,b)+k(a,b+u)+k(a,b+v)+k(a,b+u+v).

Four tests suffice. They are also necessary for this fixed target among single active order-bit queries, even allowing different tested actors and adaptivity. Here is a proof. Each query is a linear functional on arbitrary alternating K, represented by a wedge j(x)∧j(y). The target is j(a)∧r. On the all-zero answer branch it must be in the span of the queried wedges, or two K assignments agree there and differ on the target. Project the wedges to V. Every projected wedge evaluates to one against B, whereas the target projects to zero. An even number of selected tests is necessary. A pair can cancel only if its projected wedges are equal. A nonzero simple wedge determines its plane, and that binary plane has exactly one active triple. Its three lifted wedges are identical because j adds on that line. Thus a pair also cancels upstairs and cannot yield the nonzero target. This lower bound concerns one-bit tests of reversal, not oriented answers with extra information.

One can reconstruct more than that single bit. The k values determine K in dimension (d+1)d/2 and double-use bits fix the remaining d+1 coefficients of Q. In fact q alone determines k by the line identity and therefore determines Q. Exactly (d+1)(d+2)/2 independent binary tests of q suffice and are necessary to determine the entire active law up to point conventions. Independence follows by choosing a basis of the evaluation rows, which span by uniqueness. Necessity follows because every quadratic Q occurs. These are questions on named inputs, with an equality comparison to the returned partner, not a grant of direct access to a silent product or to absolute signs.
