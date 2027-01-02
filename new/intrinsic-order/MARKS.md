# What if the original ports are retained?

The [inner reversal theorem](README.md) treats H as a family of acts without a separate mark on the generating subset. Retaining the unnumbered eight-port cube changes its symmetries. It still does not supply a chronology.

## Maximum possible intrinsic precedence

For a finite symmetry group G acting on a finite carrier, no invariant strict partial order relates two members of the same orbit. If x < gx, iteration gives a strict cycle. This excludes at least Σ choose(|O|,2) unordered pairs over the orbits O. It is sharp as an upper limit on expressible orientation. Put the distinguishable orbits into any total order and compare all elements of different orbits accordingly. That external choice achieves the bound but does not identify a preferred order.

[clock.py](clock.py) acquires the port graph from the previous native runs and tests all 8! permutations. Exactly 48 preserve the table. Their actions extend to all profiles because the eight ports are a basis.

| Carrier with the generating set marked | Orbits | Pairs that must remain incomparable | Maximum comparable pairs |
|---|---:|---:|---:|
| 120 generated acts | 8 | 1,044 | 6,096 |
| 255 nonzero acts | 21 | 2,103 | 30,282 |

Only 255, the sum of the eight basis profiles, is fixed among nonzero profiles. It is absent from the positive closure. In the full carrier this gives a possible invariant first label, with no intrinsic implication that it must precede anything. There is no invariant total order on either carrier.

There is a stronger open-input obstruction even for a rigid raw graph. Suppose a rule on raw F2 comparison tables is isomorphism invariant and all its strict precedence decisions survive arbitrary induced extensions. For any two ports u,v, form two copies of the table, gluing them just on that pair with the pair reversed. This is consistent by self-silence and symmetry. Set all remaining cross edges to zero. The resulting extension has an involution interchanging the two copies and swapping u,v. Any old decision u<v would persist there and force v<u. Thus an extension-stable strict rule orients no raw pair. This argument is on raw tables. It does not assume that every old profile equality survives when the probe set grows.

## How expensive is a total order?

Suppose an external hint enables an equivariant deterministic choice of a strict total order on a finite carrier. Its stabilizer must fix every point, since an order-preserving permutation of a finite chain is trivial. For a faithful action each such hint has at least |G| versions. A freely moving label for the group element suffices by transporting a reference order. With the cube marked, exactly 48 versions suffice, costing six fixed-length bits. Without marks in the full rank-eight symplectic space, the corresponding cost is 47,377,612,800 versions or 36 bits. Indeed any comparison automorphism of the full family extends by zero to a linear isometry, by testing addition against all probes. Count symplectic bases by choosing a nonzero first vector in dimension 2j, then its partner among 2^(2j−1) possibilities, then recursing on their orthogonal complement. The product for j=1,…,4 gives the stated number. These are prices for choosing one equivariant family of orders. Recovering an *arbitrary* unknown order has N! alternatives.

## Exact physical question menu under a restricted promise

As an explicit control, suppose an order of the eight ports is promised to be lexicographic after unknown coordinate permutation and independent bit flips. This is precisely the 48-element orbit of a reference order under cube symmetries. Each paid yes/no question asks which of two named ports precedes the other. This oracle supplies chronological data explicitly. B alone has the same readings for all 48 cases.

**Adaptive minimum six.** Three comparisons between 000 and the three unit neighbours reveal each preferred bit, hence the minimum corner. Comparing the three neighbours of that minimum against each other suffices to recover coordinate priority. The lower bound is the binary tree capacity since 2⁵<48. [Native coverage on the six policy answers](data/Adaptive.obl) · [Core](data/AdaptiveCore.json).

**Fixed minimum nine.** In d dimensions the minimum is d² for this lexicographic promise. Each coordinate needs its own single-coordinate comparison since its sign otherwise goes undetected if placed last. For every pair of coordinates i,j, place them in the final two priority positions. To detect swapping them the question must differ precisely on i,j. It detects the swap only if the two preferences disagree about which endpoint wins. There are two relative sign patterns, requiring two orientations of the diagonal. Conversely, knowing all signs and both diagonal answers for each coordinate pair determines every priority comparison. The count is d+2 choose(d,2).

The 28 questions reduce to 13 classes up to complement. Nine are indispensable even given all twelve other classes. [Fixed.obl](data/Fixed.obl) supplies a collision after deleting each. Swift Core has a documented twelve-probe cap. The initial 13-column request was rejected for size. Splitting the search into [omit the thirteenth](data/OmitCore.json) and [pay for it as a retained record](data/KeepCore.json) covers all policies exactly. The minima including the initial payment are 9 and 10. The adaptive Core calculation checks the six transcript columns. The decision-tree proof establishes the adaptive minimum. [All 48 frames, orbits, policy answers and negative controls](data/frames.json).
