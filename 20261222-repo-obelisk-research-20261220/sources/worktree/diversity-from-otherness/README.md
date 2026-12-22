# Diversity from otherness

[Interactive example](atlas.html) · [Lean](Reversal.lean) · [Checker](check.py) · [Results](results.log)

Two notions of an answer appear below. The first asks whether an operation moves each mark. The second asks the repository's original question B(x,Fx). They agree for individual Obelisk flips. They can disagree for composites. The results below specify which information is preserved.

## The Moving Witness Theorem

Let p and q be self-inverse operations on any set. Suppose q fixes exactly one of x and p(x). Then

    F = p ∘ q,      G = q ∘ p

are distinct, move precisely the same marks, and are distinguished at x by appending p to both.

Indeed F and G are inverse, so their fixed sets agree. But pF=q and pG=pqp. The latter fixes x exactly when q fixes p(x). This proves the claim. It is enough for one mark to move between two points already distinguishable by a fixed-point test. No separate readout, vector space, dimension, or comparison symmetry is needed. The Lean theorem minimal checks this implication. Three marks suffice, with p swapping 1,2 and q swapping 2,3. Two cannot suffice because their only permutations commute.

## The Reversal Theorem

For any group of permutations with a nonidentity element, if the fixed sets distinguish every two points, then distinct operations inevitably have the same fixed set. They can be separated by a common continuation.

If some F differs from its inverse, use those two. Appending F gives F² and identity, distinguished wherever F² moves a point. Otherwise all operations are involutions. Choose a moved point and a distinguishing fixed set. The Moving Witness Theorem applies (in fact it contradicts the all-involutions case, since all products would also be involutions). This proves the stronger conclusion that some element has order greater than two or infinite order. The proof works orbit by orbit when only a moved pair is separated. A lone swap on two points shows why bare inequality of marks is insufficient.

For any symmetric comparison B preserved by F, the inverse pair also satisfies

    B(x,Fx) = B(Fx,x) = B(x,F⁻¹x).

The same-signature claim is therefore independent of which invariant symmetric comparison is chosen. To expose the distinction with B alone, it suffices that the allowed group be transitive and B separate points. At a disagreement x transport a probe t separating Fx and Gx to x by h. Then B(x,hFx)=B(t,Fx), and likewise for G. This is a sufficient condition. The fixed-set argument by itself does not assert exposure by B.

## The Single Edge Theorem

Now specialize to a nondegenerate alternating binary space W with T_a x=x+B(x,a)a, and signature s_F(x)=B(x,Fx). For any available a,b pairing to one, T_a T_b and T_b T_a are different actions with identical signatures. Appending T_a yields T_b and T_(a+b) by conjugation. Their signatures differ by B(x,a), which is one at b. Thus a single interacting edge supplies two implementations and one executable test distinguishing them. Every basis in positive dimension has such an edge. In this case the shared signature is generally nonlinear. It is not the linear signature in the preceding [composition problem](../composition-forcing/README.md).

## The Three Pairings Theorem

For the original linear signature take distinct commuting directions a,b, so B(a,b)=0, and put c=a+b. Let D be closed under interacting sums, as is automatic for available flips by T_u T_v T_u=T_(u+v) when B(u,v)=1. An edge in its graph means pairing to one.

If the endpoints are connected, take a shortest path. Its interior sum h belongs to D by successive addition along the chordless path. It pairs to one with a and b. Then the following directions are already available by conjugation.

| First direction | Second direction | Sum |
|---|---|---|
| a | b | c |
| h | a+b+h | c |
| a+h | b+h | c |

Each row is an orthogonal pair. Each product has exactly the answer B(x,c). For any z with B(z,c)=1, exactly one member of each pair fires. Compare the three displacements with a and h. The resulting two bits are 01, 10 and 11 respectively, proving distinctness. One mark separates all three outputs.

Conversely if the endpoints lie in different components of a spanning D, the component spans are mutually orthogonal and form a direct sum by nondegeneracy. The projections of c determine both directions uniquely. Thus for **products of two distinct commuting available flips**, multiplicity exceeds one exactly when the endpoints are connected. There is no multiplicity two.

The three products above multiply to identity by the Three Product Theorem since the classes of a and h pair to one. The diversity is real, but this particular triple cannot generate the missing flip.

## The Fourth Implementation Theorem

Let D be the interacting-sum closure of a connected basis, or all directions whose flips are words in it. Let Q be the quadratic refinement equal to one on every basis vector. Every available direction has Q=1 since its flip preserves Q. For a fixed attainable commuting-pair signature c, put H=c perpendicular and V=H modulo the line of c. Then Q(c)=0, so Q induces a quadratic refinement q on V. Its polar form is nondegenerate.

**Either there are exactly three commuting-pair implementations or every possible q=1 class occurs.** If there is a fourth, D is the entire Q=1 set. The count in that case is

    2^(d−3) ± 2^((d−4)/2),

where d is the dimension of the connected component. The sign is determined by q. These are structural alternatives, not a claim that both signs occur for every d.

**Proof.** Write A for the nonzero classes v in V for which both lifts v,v+c belong to D. Each class is one unordered pair and gives one distinct action G_v. To see injectivity, evaluate at z with B(z,c)=1. The displacement modulo c is v. Write L for the span of A. The three pairings give a nondegenerate plane in L.

Every t in D intersect H projects either into A or into L perpendicular. Indeed if t pairs to one with any v of A, apply T_t to both lifts of v and then use the interacting sum of v and v+c+t to obtain c+t. Thus t has both lifts. By the [Silent Control Theorem](../composition-forcing/README.md) the projected controls span V. Consequently V=L + L perpendicular, and L is nondegenerate.

If L is a plane, its three nonzero classes exhaust A. Otherwise L has dimension at least four and contains a nonzero l with q(l)=0. For example take two independent orthogonal marks. Either one has value zero or their sum does.

Choose any odd direction z in D, meaning B(z,c)=1. Use representatives of V in the perpendicular complement of the plane spanned by c,z. Products of the available G_v, v in A, realize for each u in L the action

    K_u(x)=x+B(x,c)u+[q(u)B(x,c)+B(x,u)]c.

Indeed K_v=G_v for v in A, and direct expansion gives K_u K_w=K_(u+w) by the polar law. These actions send D to itself, since each available flip preserves D. In particular z+l belongs to D.

If L is proper, some even t in D projects to a nonzero element of L perpendicular, and we may arrange that such a t pairs to one with an odd z. To justify this, take the set of all such t. It is nonempty by spanning and has no edges to the other even controls. Connectivity gives an edge to an odd z. Choose this z in the preceding argument. Then z+t and z+l are in D and pair to one, since t is perpendicular to l and z is perpendicular to the chosen representative l. Their sum t+l is even and projects into neither L nor L perpendicular. This contradicts the split above. Hence L=V.

For each q(u)=1, z and K_u z=z+u+c interact, giving u+c in D. Choose w with B(w,u)=1. Then K_w sends u+c to u. Thus both lifts occur. The odd marks of Q=1 are exactly z+u+q(u)c, all supplied by K_u z. This proves the claim. The count follows by squaring the signed sum of q as in the [Sharp Abundance Theorem](../composition-forcing/README.md).

## The Diversity Ceiling Theorem

The generated diversity can reach the largest possible family compatible with its inherited Q. It can never defeat that same Q. Every word preserves Q, while T_c changes it. In particular ten implementations in dimension six can arise from ordinary closure, and the eleventh that would force the flip cannot. A path basis attains exactly three in every even dimension at least four. In the even-weight subspace of d+1 bits the adjacent two-bit directions act by adjacent swaps, generate all two-bit directions, and can only permute coordinates. A weight-four mark has exactly three partitions into two pairs.

For any fixed signature in the three-pair case, distinguishing implementations requires at least three records, hence two binary bits, whenever the one-flip extension tests of the [Single Extension Theorem](../reuse-boundary/README.md) are allowed. The dimension-six ten-pair case requires four bits. These count the indicated family only.

## Evidence and limits

Run `lean Reversal.lean` and `python3 check.py` in this directory. The checker imports the adjacent composition-plus-one/verify.py. It enumerates all labelled nonsingular alternating tables through dimension six, builds the interacting-sum closure and counts unordered commuting pairs by their sum. It checks the component criterion and saturation whenever there are more than three pairs. In one four-dimensional path example it independently enumerates the whole group and tests signatures and extensions. Counts for larger tables are for pair implementations, not a census of all group words.

Lean checks the moving witness, inverse identity, transitive exposure, a separated-neighborhood version and the three local Boolean computations. The graph and saturation arguments are handwritten. These theorem names are descriptive. No literature priority is asserted.
