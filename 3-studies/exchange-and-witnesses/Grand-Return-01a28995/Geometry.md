# Recovering two fields from the list of possible returns

[Main synthesis](Synthesis.md) · [Seven versus nine](Census.md) · [Enumeration](incidence.txt) · [Dimensions six and eight](fields.txt)

**What can an observer recover from anonymous sets of four?** There are two ways to keep this record. Preserve the elementary encounters, or keep every four-parent equation they imply and forget which were elementary. These have exactly the same solutions. In the first record the origin, comparison and unordered pair of fields are recoverable. The second leaves 4,320 different elementary libraries on the same 28 named parents.

The word “field” here denotes one of the two complementary binary subspaces in J01–J04. No continuum or dynamics is being inferred. The promise is the split binary model with its full exact commuting multiplication rule. The following proof works for two m-dimensional parts, m ≥ 3.

## Which four can return one another?

Use the notation of [Census](Census.md), with m bits on each side. Write each parent as a vector u and covector v with v(u)=1. On four distinct, pairwise commuting parents summing to zero, the matrix Dᵢⱼ=vᵢ(uⱼ) is symmetric with ones on its diagonal and even row sums. Its off-diagonal graph has all degrees odd. It is a matching, a star, or the complete graph. The number of edges gives the multiplication sign of the fourfold word. Only the star has an odd number of edges. Precisely then the three others multiply to the fourth in every choice of output.

The three leaves of a star are dual frames, vᵢ(uⱼ)=δᵢⱼ. The center is their sum. Conversely every such frame gives a star. Extend its primal vectors by a basis of the common kernel of its three covectors. Thus changes of basis on the primal side, acting contragrediently on covectors, carry any star to any other. They also permute the three leaves arbitrarily. This establishes the exact symmetry used below.

## Why the elementary equations suffice in higher dimensions

Let f assign a bit to each parent and sum to zero on every star. Restrict to any paired three-dimensional subspaces with perfect pairing between them. All their stars are global stars, so by the rank-21 base case f there is affine.

For a nonzero increment p on the primal side and v(p)=0, consider

    f(u+p,v) + f(u,v)      where v(u)=1.

It is independent of u. Indeed p,u,u′ lie in a primal three-space and v restricts nontrivially, so we can complete v to a perfectly paired three-space of covectors. It is also independent of v. For distinct v,v′ killing p, take u evaluated to one by both. Add a vector distinguishing v and v′ to p,u. On this three-space the two covectors are independent and can be completed to a paired triple. Local affinity identifies the increments. Call the result α(p) and put α(0)=0. For any p,p′ choose a nonzero v killing both, possible because m ≥ 3. Telescoping gives α(p+p′)=α(p)+α(p′). Interchanging sides gives β(v) in the same way.

Subtract α(u)+β(v). The residue is constant on each row and column of the incidences v(u)=1. Two distinct nonzero primal vectors have a common covector evaluating to one on both. Thus the incidence graph is connected and the residue is a single constant. This proves that the space of solutions is exactly affine. The increments also show uniqueness of the coefficients.

## Reconstructing without coordinates

1. Form the free binary space on the parents and quotient by the sums of the four symbols in each elementary block. The previous result gives dimension 2m+1 by duality. Parity survives, so take the affine slice of parity one. The original parents are marked points in it. The map sending a symbol to (1,u,v) is an isomorphism by the same dimension and independence argument. This justifies working in coordinates to prove that the following intrinsic procedure works.
2. Collect differences W of two parents appearing in the same elementary block. These are exactly the singular directions with both components nonzero. In a star, primal and dual components are separately distinct, and commutation makes the difference singular. Conversely the basis group is transitive on pairs (p,w) with both nonzero and w(p)=0, by extending p to a basis of the kernel and adding a vector with evaluation one. At least one such difference occurs. W spans the whole direction space. For a nonzero p choose a different nonzero a and a nonzero w killing both. Then (a,w)+(a+p,w)=(p,0). Exchange sides for the other axis.
3. Find the missing affine point o for which o+W contains no parent. In true coordinates this is zero. Any missing point z satisfies q(z)=0, so q(z+w)=B(z,w) for w in W. Zero hits imply orthogonality to a spanning set, hence z=0. The rank-six check finds one point with zero hits, 21 with eight and 14 with twelve.
4. Now q(d) is the indicator of a marked point at o+d. Polarize it to recover comparison. The nonzero singular directions outside W are exactly the two pure parts with zero removed. A subspace contained in their union cannot mix them, since a cross sum has both components. The maximal subspaces are precisely the two fields. They remain unordered.

This construction needs neither signed observations nor a previously designated triangle. It cannot pick the calibration or distinguish a simultaneous reversal. It relies on knowing which blocks are elementary.

## What the full set of consequences forgets

The span of elementary equations equals the span of all four-point dependencies Q. Every possible origin outside the marked set accounts for a different pointed model. In true coordinates write a missing point as o with q(o)=0. The transvection Tₒ(x)=x+B(x,o)o followed by translation by o preserves the marked set and every affine dependence, and sends zero to o. At that origin qₒ(d)=q(d)+B(d,o). Its polar form on differences is unchanged. Comparisons between *parents based at that origin* can change.

There are 36 origins. For each, [direct enumeration](incidence.py) finds 120 unordered complementary pairs of maximal singular planes, by spanning every independent singular triple with singular span and checking disjoint nonzero parts. Every pair is related to the standard pair by choosing dual bases. All 36 × 120 libraries are therefore equivalent under affine relabeling. They are distinct on the named parents by the reconstruction above. Thus 13 fixed binary bits are necessary and sufficient as an arbitrary side label. This is a count of choices under the split-model promise.

The [enumeration](possibilities.json) records the origin, the two nonzero planes **before** transport by Tₒ and the block indices in lexicographic Q order. Each Q block occurs in 384 of the 4,320 libraries. Their intersection is empty, while every library implies all the same parity answers. This is a finite instance of R49's distinction between a capability in every realization and a common named operation.

## How much positive evidence identifies the library?

By transitivity it suffices to compare with the canonical library. A single certified elementary block leaves 384 candidates. Every pair leaves at least 18. Exactly 336 of the 3,276 triples identify the library. One shortest witness is

    (9,18,36,63)   →   (9,22,43,52)   →   (11,26,36,53)
        384                18                   1

[The native finite test](receipts/identify.json) checks that within the 384 models surviving the first report, the next report still confuses the true library with a rival and both remaining reports together isolate it. The exhaustive [intersection counts](incidence.txt) give a different worst case. Two distinct libraries share at most 12 elementary blocks and some share 12. **Any 13 distinct positive reports suffice.** As 315-bit indicator words the libraries have minimum distance 32, so nearest-library decoding corrects 15 arbitrary bit flips. These are positive certificates and error bounds, not the adaptive cost of locating three useful blocks.

## Does regeneration force permission?

**No, even with every parent replaceable and the same nine sufficient.** Delete (9,18,36,63). Every parent still has at least three replacement routes. Rank remains 21. The J04 nine still reach all 28. [Check](fields.py)

There is a precise conditional yes. Restrict the operation to plain products of three distinct, mutually commuting parents that always give the exact signed target. Require at least one allowed return, invariance under the paired basis changes above and permission to solve an allowed block for any member. There is just one orbit of eligible blocks, so the full E library is forced. Neither the split representation nor the availability of the first operation follows from this argument.

**Output symmetry matters.** With an output marked there are two orbits, center and leaf. [Exhaustive directed closure](directed.cpp) gives a minimum of 16 starters for center outputs only, and nine for leaf outputs only. [Witnesses](directed.txt) Thus even optimal nine-parent regeneration and basis invariance together fail to force unrestricted roles. Each directed library still touches every block as an equation. The geometry can be decoded from the supports without granting the reverse operations.

## Transfer to the 120 questions of T94

The additional split multiplication structure is a hypothesis on the 120-point model. With it, 3,360 elementary blocks among 9,450 commuting blocks already span the rank-111 space of all 32,130 four-point equations. The 105 mixed singular differences single out one of the 136 origins and leave two 15-point parts. This strengthens the bridge to T94 without deriving its population from otherness.

There is also a failure of transfer. In three bits per side a commuting block with no pure difference must have a star. Its four primal and four dual components separately span dimension three, so D has rank three. In four bits **1,260** commuting blocks with no pure difference have the wrong sign. For instance (49,68,178,199), encoded u+16v, has a matching. Thus merely excluding reliable pair sums does not characterize exact multiplication in the larger split model. The star criterion does. [Checks](fields.py)

## Choosing without a certificate

When a fixed hidden library can be interrogated by truthful membership queries, [the counting bound](Weave-Operations.md) gives at least 19 replies in the worst case. [A constructive policy](identify.py) supplies an upper bound of 31. At every branch choose a block that maximizes the smaller surviving side, breaking ties in Q order. [The saved tree](tree.json) stores a zero-based model index at each leaf and [block index, no child, yes child] at each internal node. All 4,320 hidden models arrive at their own leaves. The mean is 16.209 replies for the uniform distribution. The exact minimum worst-case depth remains open. [Checks](tree.txt)

Without any membership queries the optimal worst-case probability of picking an elementary block in one attempt is exactly **4/45**. Every fixed block works in 384/4,320 models, so any randomized first choice has that same average success against a uniform hidden model and cannot guarantee more. Choosing a uniform one of the 315 blocks works with probability 28/315 in every model. This result concerns a blind guess about permission. When ordered products are supplied, [the universal word](Universal.md) succeeds with certainty at the different task of returning a signed target.
