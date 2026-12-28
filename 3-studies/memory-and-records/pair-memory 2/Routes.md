# When the wiring itself is unknown

[Overview](README.md) · [Shared-probe premise](../shared-probe/README.md)

There are three different costs. A flag retained beside a pair already held in place can be one bit. A device asked to remember how the answers were paired can need many bits. A device that must accommodate future relabelings can need even more.

## A. One decision versus an unknown route

Take N named positions. An association π sends each earlier position i to a later one π(i). For two bit columns a,b the requested number of simultaneous successes is

    H = Σᵢ aᵢ b_{π(i)}.

If a is given before storage and π is known to the encoder, store the transported subset of hits. For a of fixed weight h, allowing all permutations and any later b gives exactly binomial(N,h) different records. A singleton b separates any two distinct subsets. For arbitrary a, N bits suffice and are necessary. With both columns arriving later and the route gone, every permutation needs a distinct record. Singleton columns detect each entry of the permutation matrix. Hence the cost is ceil(log₂(N!)) bits. The same proof applies to a quantum program with zero error, since a separating request forces orthogonal supports.

For example at N=16 these three tasks can require one retained comparison bit for a single pair in place, 14 bits for a routed subset of eight hits, or 45 bits for a route awaiting both questions. The first task does not include a row address or storage for the pair itself. If the route is inaccessible and no information about it reaches the device, the latter two tasks can become impossible. A fixed known physical wire is not an unknown program.

## B. The route can be reconstructed even from linear questions

Use a different index convention here. There is one position for each profile p in V, including zero. Put r=2n and m=2ʳ. Suppose π is an unknown permutation. The future request is the **exact disagreement count** for linear questions x,y,

    Lπ(x,y) = Σₚ [ B(x,p) ≠ B(y,π(p)) ].

These are promised exact integers. The program must return the requested count after the route is discarded. This is a stronger output contract than producing one random answer with the right probability. Converting to signed sums gives

    Wπ(x,y) = m − 2 Lπ(x,y) = Σₚ χₓ(p) χᵧ(π(p)).

This is the Walsh transform of the graph of π. See [Carlet on vectorial Boolean functions](https://www.math.univ-paris13.fr/~carlet/book-fcts-Bool-vect-crypt-codes.pdf#page=474). Orthogonality gives

    [q=π(p)] = (1/m²) Σ_{x,y} Wπ(x,y) χₓ(p) χᵧ(q).

Thus the full table distinguishes all m! routes. With zero anchored to zero the count is (m−1)!.

**Only different questions.** If two permutations have identical off-diagonal data, subtract the inverse formulas. Only terms x=y remain, so the difference of their permutation matrices depends solely on p+q. If the difference is nonzero, one row has a +1 and a −1. Every row must then have those two entries in the same two displacement classes. Both permutations have to be translations. Conversely every translation has zero signed sum on x≠y. The exact record count for one use is

    m! − m + 1.

With zero anchored there is only one possible translation, so even the distinct-question menu still requires all (m−1)! anchored records. If later composition with one fixed nonidentity transvection is permitted as an option, the m translations separate by the exposure theorem. The full m! cost returns. This is the operational reason a one-use equivalence can fail after composition.

## C. Counting only a residue

Ordinary XOR of all the disagreement bits is always zero for a permutation when r≥2. Each individual question has either zero or m/2 hits. Retaining the count modulo four instead extracts the parity of the joint hits, since

    Lπ = weight(left) + weight(right) − 2H.

The individual weights are known. In dual coordinates the resulting response is the binary bilinear form with matrix Mπ = Σₚ p π(p)ᵀ over F₂. The following count uses the full question menu and a fixed zero.

For r≥3 **every binary r by r matrix occurs**. The identity has matrix zero because squares occur 2^(r−1) times and distinct coordinate products occur 2^(r−2) times. Swapping two identity outputs at a and a+eᵢ toggles exactly eᵢeᵢᵀ. Choose disjoint such pairs for every coordinate. At r=3 use (2,3), (4,6), (1,5) in binary notation. At r≥4 there are 2^(r−1) edges of each direction. The forbidden zero and previously used endpoints meet at most 1+2(r−1) of them, strictly fewer. Any diagonal rank is therefore possible. Independent invertible linear relabelings on the two sides multiply the matrix on the left and right by arbitrary invertibles, yielding every matrix of each rank. These relabelings describe allowable permutations here. They need not preserve B. The exact memory for this residue is r² bits.

For r=2 the six zero-fixing permutations are all linear. The identity moment matrix has ones off the diagonal and zeros on the diagonal, so its six invertible translates are distinct. The [finite check](verify.py) also tests all 40,320 permutations for abstract rank three using the full dual space. Odd rank in that control is a linear algebra example, not a native symplectic cell count.

## D. Restrict the route to preserve otherness

If π preserves the comparison and is invertible, it fixes zero and is linear. This follows by testing a join against every profile, as [Origin.respects](../shared-probe/input/Origin.lean) proves. Then B(y,πp)=B(π⁻¹y,p). Thus Lπ is zero for y=πx and m/2 otherwise. Even knowing only which counts vanish recovers the full symmetry. Each symplectic basis image is a possible symmetry. There are

    2^(n²) ∏_{j=1}^n (2^(2j)−1)

choices. Choose a nonzero first vector, a partner pairing to one, and continue in the orthogonal complement. Compare the [standard symplectic basis count](https://www.maths.usyd.edu.au/u/don/papers/gcg.pdf#page=78). In contrast, for n≥2 all these exact counts reduce to zero modulo four. The same hardware interface can therefore demand the entire symmetry or reveal no information about it, depending on what is retained.

All record counts in this note are zero-error counts of distinguishable program states for later deterministic requests. They do not price wires, fabrication, elapsed time, thermal dissipation or approximate sampling. Fixed sample accuracy can be cheaper. For example sample a uniform row, retain the input and output labels in 2r bits, and answer a requested pair of questions on that row. This gives an unbiased estimate of Lπ/m. Averaging t independent such records gives standard deviation at most 1/(2√t) for a fixed request.
