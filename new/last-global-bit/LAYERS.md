# A complete hidden update that never uses its namesake

Take a finite set of different actors with pairwise silent comparisons. Their F18 turns commute and each sees exactly the same contact bit it would have seen before any others. Such a set specifies a map independent of ordering. Invariance means the set is unchanged by every relabelling of the input cube. This tests an alternative realization of a putative update. It assumes neither a performed round nor an order of the actors.

## Direct result from the archived interpreter

[layers.py](layers.py) uses the native movement table, computes the 48 cube symmetries among 8! permutations and their 21 nonzero profile orbits. Seven orbits are internally silent. Of the 128 unions of those orbits, exactly 32 are pairwise silent. Direct evaluation on all cases gives six distinct maps. Eight sets give identity and eight give the exceptional turn. In particular the unique smallest invariant commuting replacement **omitting 255** is

    60, 90, 102, 153, 165, 195.

Their composite equals T_255 on every one of the 256 inputs. On each of the 128 odd inputs precisely three of the six change the probe. Even testing the final map on every possible probe cannot establish that 255 was ever used. The original charge barrier survives. All six are outside the 120 positive-only actor family. They are available as unrestricted other expressions. All their gate bits can be derived from edge readings. No claim of actual access to those readings is needed for map equality.

[SameMap.obl](data/SameMap.obl) checks both serializations against the direct turn on every case by eight separating comparisons. It also verifies a nonempty eight-actor identity, the seven-actor identity obtained by adding 255, and the difference from doing nothing for T_255 itself. [Gates.obl](data/Gates.obl) · [Exhaustive ledger](data/layers.json).

## Sharp anonymous substitution theorem

Consider the port graph of a d-dimensional cube, d odd and at least three, with n=2^d independent basis ports. Let A be its adjacency matrix over the binary field. Then A²=I by counting common neighbours. Write c for the all-ones port mask. For pairwise silent actors L the composite on the profile space is

    x ↦ x + (Σ_{a in L} a aᵀ) A x.

Consequently the substitution problem is exactly Σ a aᵀ = c cᵀ. Among sets of distinct nonzero actors omitting c, invariant under the cube group and mutually silent, the minimum size is **2d**, and there is exactly one minimizer. No restriction on the number of sources enters this result.

**Construction.** Index ports by binary d-tuples v. For each coordinate i take both indicator masks of the two values of the parity of all coordinates except i. These 2d actors are permuted by translations and coordinate permutations. They are affine functions of v. A sends each to itself since its linear part has even weight and d is odd. Dot products of two affine indicators vanish modulo two for d≥3, by counting intersections. For fixed positions v,w the number of equal parities across i is odd. Indeed their differences sum to zero since each coordinate occurs d−1 times. This proves the matrix identity. The d actors meeting any individual port provide an additional check.

**Lower bound without assuming affine actors.** Split a proposed set into translation orbits on the binary port index space G. For representative indicator f let K≤G be its period subgroup and q its codimension. The orbit has 2^q members. At entry (v,w) the orbit contribution to the matrix sum is the correlation of f with its translate by v+w on G/K. It vanishes if v+w lies outside K, by pairing the terms under a fixed-point-free involution. Otherwise it is the parity of the number of occupied cosets.

Keep the contributing orbits. Constant actors are excluded, so q≥1. The multiset of their K is invariant under coordinate permutations. The required equation becomes

    Σ 1_K(t) = 1 mod 2 for every t in G.

There are an odd number of contributing orbits. For each K take a basis of its annihilator, evaluating q linear forms as one block. Stack those blocks into a linear map H with m=Σq output bits. The displayed equation says every image has an even number of nonzero blocks. Hence H is not onto.

The row span of H is invariant under coordinate permutations. If it contains any nonconstant vector, transposing two differing coordinates and adding produces a weight-two vector and hence the entire even-weight subspace. Otherwise each block is the one parity form, which fails the equation at any unit index. Therefore rank H≥d−1 and m≥d. The cost is at least Σ2^q≥2m≥2d.

**Equality.** There are no noncontributing orbits, m=d and the image has codimension one. No block can have size at least two, since a hyperplane would meet that block's coordinate subspace in a nonzero vector supported on just one block. Thus every contributing orbit consists of two complementary affine half-spaces. The row span is the even-weight subspace. Exactly d distinct nonzero even-weight normals must be closed under coordinate permutations. Weight d−1 gives exactly d choices and every other eligible weight has more than d choices for odd d≥5. For d=3 only weight two qualifies. These are precisely the displayed masks. This completes the argument.

[family.py](family.py) verifies the constructed matrices at dimensions 3, 5, 7, 9 and 11 without enumerating all 2^n probes. It also checks the small normal-orbit search. [Results](data/family.json). The native experiment uses d=3. Larger checks use external exact bit operations. Dense verification of the matrix identity takes O(d n²) bit operations with a direct outer product. The full actor search used on the small cube scales exponentially in n even before enumerating unions.
