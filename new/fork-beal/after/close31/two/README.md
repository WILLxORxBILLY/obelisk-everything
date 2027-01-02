# Two coupled pairs lose even before the crossing

[Exact reductions](tables.log) · [Remaining supports](tables.py) · [Three-product test](peel.cpp) · [Counts](peel.csv) · [Application to one coupled line](Drop.md)

**Claim.** None of the 30 unresolved two-pair descriptions in [Report 30](../../rigid30/Profiles.md) admits a six-product sign circuit on the specified five-site axis with twelve independent raw operand parts. This is an isolated-axis obstruction. Its application to a saving on the whole joint-question bank uses the prior rank-twelve requirement [on that bank](../../rigid30/Eleven.md). It is not a statement about cost per stored answer.

## 1. Remove the only singleton

Use the [singleton elimination](../Delete.md) on the two unambiguous nonzero base words of a transverse affine line. This uses only actual labels. An earliest sensitive factor is killed by substitution. The five surviving products compute the remaining four-site sign. Write Γ={0,1,2,4,8,15} with binary XOR, and F the indicator of Γ with 0 removed. The four labels x,y,u,v range independently over Γ. Up to affine correction the remaining target and readings are

    F(Z)+F(W),   Z=x+y,   W=u+v,   h=Lx+Mu.

The letters L,M here denote local colour maps of the [coupled tags](../../rigid30/Profiles.md). All remaining raw rows are combinations of these ten bits. Any affine correction originally defined on the four labels which is constant on these fibres extends to the reading space, since every displacement of labels occurs. If h spans the plane the raw rank is at least nine by deletion. If h spans just a line it is at most nine. The [reduction log](tables.log) maps each original zero-based profile to its four-site type using only pair exchange and a common relabeling of the three nonzero colours.

The raw rank is at least eight by [the reading bound](../../price25/derivative/PROBES.md). In any successful rank-eight or rank-nine case take a legal optimal quotient of rank eight inside the raw row span by [coarsening](../../force29/DEFECT.md). Its kernel contains

    K₀ = {(a,a,b,b) : La+Mb=0}.

The [equality classification](../../price25/derivative/EQUALITY.md) gives only local nonsingular planes and paired symplectic graphs. No cross pairing between the original pairs is possible because the projection of K₀ to any two such sites has rank at least six. For an individual site the projected rank is at least three unless one map vanishes and the other has rank two. Indeed the restriction on a has codimension rank(L mod im M), and conversely. In that exceptional case the inactive pair is still forced. If the active map has isotropic rows (tag 5), its kernel is an isotropic plane and cannot be a legal singleton plane. This leaves only (0,4) with any possible alternative to two coupled pairs.

If the optimal quotient has two pairs, eight raw directions are impossible. Every signed Walsh coefficient of F has exact denominator eight, so the joint sign on the full eight-cube needs denominator 64, whereas five products give at most 32. The next section excludes rank nine as well. For (0,4), rank nine with just the inactive pair and two singles is impossible by [Report 29](../../force29/Eleven.md) since the extra reading must vary on some singleton. Indeed there are just four pure readings on the inactive pair and the remaining quotient on it already has rank four. This handles all ranks below ten.

## 2. Two paired blocks at rank nine

Here is the four-site specialization of [Report 30 §§3–5](../../rigid30/Eleven.md), including the change in the error bound when the singleton is absent. Take the two coupled coordinates Z,W of the optimal quotient and a single extra bit h. An active pair reads a nonzero linear colour on one label plus a constant, translated so that four labels have colour zero and two have colour one. Write ℓ for its linear part, H=ker ℓ, and d for the difference of the two minority labels. At zero and off H both colours occur over the coupled word. Among nonzero words of H only d forces one. All the others force zero. The bit h is the sum of these local contributions.

Scale normalized signed Walsh coefficients by 32. By [reverse paths](../../force29/Spectral.md), on any affine seven-cube the coefficients are integers and the odd support is empty or a flat of dimension 10−rank B, where B is the ten-row matrix of earlier-product masks. In fact only unskipped paths contribute to parity. They form an affine space with direction ker Bᵀ, and projection to frequencies either has even nonempty fibres or is injective. Full odd spectrum requires rank B=3 and the seven input directions, mapped by the raw matrix R, must be independent modulo im B. These statements also hold on a formal section containing missing inputs because the same straight-line formula runs everywhere. Correctness is required only at actual inputs.

Suppose just Z is active. Take any linear hyperplane P of Z different from H. On the plane D=P∩H use the unique affine colour interpolating the three forced values off zero, then extend to P. All P×W is actual with this h. The weight of F on P is odd because Γ meets P evenly by the six-label XOR relation, and 0 lies in Γ∩P. Thus F restricted to P has denominator four at every frequency. Combined with W this gives full odd spectrum. The map from the nine input directions by R modulo im B now has a two-dimensional kernel, disjoint from each such seven-cube direction. Choose a nonzero vector in that kernel with h component zero. If its Z component differs from d, pick P through that component avoiding d. The zero section works. If it is d, choose P through d different from H. Then the interpolant takes the same value one at 0 and d. In either case the chosen kernel vector lies in a forbidden direction space.

Suppose both pairs are active. Use the preceding section of the Z block **alone** as h, for each plane D in H by choosing such a P. The only possible errors against the ideal target are at Z in D except zero and W=d′, the exceptional difference for W. At W=d′ the W contribution is forced one, but can be compensated at every Z with two colours. At any other W one can use zero.

The ideal section has all scaled coefficients odd. Each mistake changes any one coefficient by ±1/2 since there are 128 points. Integrality forces zero or two mistakes among the three candidates. Zero gives full odd support. Two give half, since the two signs agree at exactly half the frequencies. The error bit at each nonzero Z in H with W=d′ is independent of the section, because h is fixed there. Extended by zero to the origin these bits are linear on H by the even parity on every plane. Some plane in H lies in their kernel. That section forces rank B=3, ruling out every half-support section. All tested rows therefore agree. Interchange Z and W to get the reverse conclusion too. On the full h=0 section the only possibly missing words have both colours forced and unequal. Each has been certified in one of the two directions. The full eight-cube would now have nonintegral scaled coefficients, a contradiction.

## 3. The two cases with one inactive pair at full rank

**(0,4), type 93.** The two coupled labels in the active pair may be re-expressed as two full singletons. Let H denote its two-bit colour map. Its kernel is nonsingular. Each singleton uses H as base, translating its triple to zero. As Hx and H(x+y) are available, both singleton bases are available. The other two bits of x+y can be taken to be the sum of identical complementary coordinates on each label. Subtract the affine interpolant of those coordinates on the three unambiguous values. The triple now gives the three nonzero residuals by the six-label relation and injectivity. This is an invertible affine change of the six active readings. The odd answers differ from the singleton products by a free affine correction. [The exact coordinate check](tables.py) verifies these statements for the representative.

Delete one of those two singletons by the same substitution. The remaining eight formal coordinates span fully, so the four-product circuit has raw rank at least seven. At rank seven an optimal coarsening still has the forced inactive pair and one singleton. As in §1 the extra bit must vary on that singleton, impossible. At rank eight this is exactly case 40 of the [one-pair test](../one/), with zero solutions.

**(0,5), type 94.** Write the six-bit active record as e=4W+h in little-endian order. All Z occur independently. On every attained affine three-flat of e with odd F(W) weight, adjoining Z gives a seven-cube with full odd spectrum at scale 32. Hence im B pulled back by the invertible raw matrix is a three-space complementary to every one of these direction spaces. Its projection to the e coordinates is injective, and all seven projected nonzero vectors must avoid the three-flat directions. [Exact enumeration](tables.py) gives 24 such direction spaces. The only words missed are

    {0,24,32,56} + {1,2,3}.

Each has nonzero low two bits, whereas any three-space contains a nonzero vector with both low bits zero. This rules out the required common complement. For reproducibility the scan generates spans of independent triples a,b,c, keeping the sorted basis with the first five elements of its span 0,a,b,a+b,c. These are the two smallest nonzero elements and the least outside their span. It tests every attained offset and uses a direction only when all eight words occur and have odd answer weight.

## 4. Both paired colours present at full rank

For the remaining full-rank types 95–100 the paired kernels in §1 are forced in every optimal coarsening. Thus **four products cannot suffice**, by equality rigidity. All five products are live, since deleting one would yield four through the same readings. We extend [the terminal pair test](../../rigid30/Peel.md) by carrying forward the joint possible coefficients of all earlier gates.

For the last plane use its two smallest nonzero elements as basis, and as complement the words with both pivot bits zero. For either direction pair the pivots are the low bit of the first vector and the low bit of the second after clearing its first pivot. The packed complement coordinates preserve XOR. On each coset, enumerate triples (U,V,P) such that

    f = (z₁+U)(z₂+V)+P

at every attained slot z of the last plane. The triple's fields are affine combinations of the preceding raw coordinates and gates. All bases and complements are legitimate by [Report 30 normalization](../../rigid30/Peel.md). In particular, an affine correction in z is absorbed by adjusting the opposite factors and the remaining constant term.

For the penultimate product, its nonzero triple column c is a three-bit vector. For each displacement intersect the possible triple differences over all starting words, comparing modulo c. A penultimate plane needs all three of its nonzero directions to pass. For each such plane u,v and possible slopes a,b modulo c, also require slope a+b at u+v. Then the triple on a plane coset, parameterized by w, has the form

    Y(w) = P′ + a w₁ + b w₂ + c (w₁+r)(w₂+s).

Indeed the contribution from before this product is affine in the two new directions, and a change of slope representative by c can be absorbed by toggling the opposite factor and adjusting P′. Invertible basis changes on the two factors preserve their product up to affine terms by Boolean idempotence. All five bits of (r,s,P′) are therefore still affine in the previous raw coordinates and the first three gates.

For each coset try every j in the initial triple set and both values of r and s. Require the three triples

    j+a+cs,     j+b+cr,     j+a+b+c(1+r+s)

at the other three positions. Keep exactly the five-bit possibilities (r,s,j+c rs) passing these tests. If even one set is empty, reject this plane and slopes. Finally gate three must have some nonzero five-bit column, else the representation uses just four products. Each of the three displacements of its plane must have at least one slope modulo that column, common to all starting positions among the 64 remaining words. No candidate even passes this weaker cardinality test.

| Type | Attained words | Last planes | Plane/column pairs with ≥2 displacements | Penultimate plane and slope trials | Through penultimate | Through third |
|---|---:|---:|---:|---:|---:|---:|
| 95 | 625 | 6,864 | 34,128 | 64,968 | 2,880 | 0 |
| 96 | 667 | 2,208 | 6,288 | 13,488 | 0 | 0 |
| 97 | 660 | 2,704 | 6,176 | 13,584 | 0 | 0 |
| 98 | 757 | 0 | 0 | 0 | 0 | 0 |
| 99 | 754 | 36 | 0 | 0 | 0 | 0 |
| 100 | 751 | 0 | 0 | 0 | 0 | 0 |

Each last-plane scan starts from 174,251 planes. [The program](peel.cpp) encodes (U,V,P) as U+2V+4P and the five bits as r+2s+4P′. It accepts a full quadratic sum with the tested two terminal steps and rejects reversing one prescribed corner. It tests the parity rule for all sixteen complete two-bit tables. No missing entry is assigned a required value.

These tests are finite obstructions. With N explicit words, brute-force scan of two planes and their slopes and the last displacement test takes at most O(N⁶) word operations and O(N) temporary words at these fixed output arities. Indices take O(log N) bits. This is exponential in the number of input bits. Neither this count nor the quotient width proves a uniform complexity separation.

## 5. Replay

Run `bash run.sh` here, plus the sibling [one-pair endpoint check](../one/run.sh). The script recomputes the fourfold Cartesian products of six labels and verifies every reduced entry against the Report 30 supports. It includes the independent tag-4 coordinate conversion and the odd three-flat calculation. The reduction and mask reasoning are written proofs. The [Lean identities](Peel.lean) and [native witness](PairDrop.obl) support the algebraic and actual-input controls. They do not formalize the exhaustive scan.

    lean -DwarningAsError=true Peel.lean | diff -u lean.log -
    python3 -IB controls.py "$BIN" | diff -u native.log -

[PairDrop](PairDrop.obl) evaluates the six-product decoder from [Report 29 §4](../../force29/Spectral.md), once per pair, on all 1,296 Cartesian presentations. The answer is always correct and deleting the sixth term corrupts 360 presentations. Only label parities enter the decoder. This is a positive control on Z,W and does not presume minimality with additional readings. [Feed](Feed.obl) checks the erased term from [the rank-loss proof](Drop.md) at all eight Boolean assignments, reversing the coefficient to expose four errors. Its five written products evaluate both sides and the reversed alternative. All eleven native judgments are replayed with opposite polarities at unchanged values. The recorded tariffs belong to these controls, separate from the unrestricted lower-bound argument.
