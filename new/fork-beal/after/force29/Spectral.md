# The six-product prefix must see at least eleven directions

Use [Report 27 FULL](../dual27/FULL.md) and [Report 28 PREFIX](../shared28/PREFIX.md). In the price-4,453 hypothesis take **any** line where the first post-five product, corrected by its common mask, has hard coefficient one. Its twelve raw operand parts, including the first five gates, span at least **eleven** directions modulo constants there. This removes the last coupled exception to the ten-direction prefix reduction. It does not exclude eleven or twelve.

The new invariant uses both parity and the phase modulo four of the *entire* signed Walsh transform. The proof works with arbitrary depth and earlier-product masks. All ranks below are over the binary field.

## 1. Reverse expansion with missing gates

On a full n-cube write m successive products as pairs of operands with raw matrix R (2m by n), earlier-product matrix M (2m by m, strictly earlier in each pair) and constants c. Take output λ on the products plus an affine correction. Its signed Walsh transform at frequency f means the average sign after adding f to the affine correction, multiplied by 2^m. Write f below after translating by the linear part of that correction. For x of length 2m let

    g(x) = sum_i x_{i,1} x_{i,2}.

Expanding backwards gives one contribution for each skipped-gate mask s and choice x satisfying

    Rᵀx = f,     Mᵀx = λ + 1 + s,     x_i = 00 for i in supp s.

Its value up to the overall constant sign is

    2^|s| (−1)^(g(x) + c·x).

Indeed at an active product uv use the four characters with pair coefficients 00,10,01,11 and signs +,+,+,−, divided by two. At a skipped product use only 00 with no division. The activation vector is λ + Mᵀx. Averaging kills precisely nonzero final linear parts. This refines the [bank expansion](../bank24/BODY.md).

Suppose every scaled coefficient is odd. The full paths (s=0) over each f form an affine solution set of odd size, so each is a singleton. With K=ker Mᵀ the map Rᵀ from K onto frequencies is bijective. Hence M has rank 2m−n. Also λ+1 belongs to L=im Mᵀ, and s must belong to L. For each such s the first two equations have a unique solution x_s(f) before imposing skipped zeroes. Each is a fixed translation of the full path x(f). Thus its permitted frequency set F_s cuts out fixed values on the pairs of x in s. It is empty or of density 2^(−r), where r is the projection rank of K onto those pairs. Density throughout is just exact finite cardinality divided by cube size.

## 2. A rigid pair of reused products

Take p independent quadratic pairs S and one coupled four-bit block Z. The target modulo affine is

    Q(S,Z) = sum_{r=1}^p S_{r,1} S_{r,2} + [Z ∈ Γ ∖ {0}].

Here Γ is the normalized six-set 0,1,2,4,8,15. Indeed use the odd label indicator at zero on each coupled site. For Z=x+y≠0 exactly one unordered pair realizes Z, and exactly one label is zero precisely for Z in the displayed five-set. Any odd site correction differs by a free even pattern. When the total answer factors through the quotient after free correction, the resulting difference is affine in quotient coordinates. This follows because all raw differences are realized and any fibre-constant linear reading annihilates the quotient kernel. Equivalently use [Report 25 equality](../price25/derivative/EQUALITY.md).

Assume m=p+3 gates and n=2p+4 bits. In the application p=3. At the four-bit frequency v the signed coefficient scaled by eight is

    8[v=0] + 1 − sum_{z in Γ} (−1)^(v·z).

For v nonzero the sum is ±2 by squaring and using each nonzero difference twice. The scaled coefficient is always −1 modulo four and has magnitude one or three. Magnitude three occurs at six of sixteen frequencies (by sum of squares or direct count). Each quadratic pair contributes sign (−1)^(f₁ f₂) at scale two. Thus the scaled Q coefficients are all odd, magnitude three on exactly 3/8, and their residues ±1 modulo four encode a quadratic phase of polar rank 2p with radical exactly the four Z-frequency directions. Translating frequencies and changing overall sign preserves this.

By Section 1, L has dimension two. Modulo four, only the full term and the skipped unit masks e_i in L matter. Each such skip changes the sign residue on F_{e_i}, regardless of its own sign. In full-path coordinates this indicator is a product of two affine pair literals, with quadratic part x_{i,1} x_{i,2}. Thus the polar of the phase on K is obtained by *removing exactly the pairs whose unit masks belong to L* from g, then restricting to K.

There must be a unit. Otherwise the restriction of a nonsingular 2m-dimensional polar to codimension two has rank at least 2m−4=2p+2. Suppose the only unit is e_i. The projection of K off i has dimension at least 2p+2 inside 2p+4 dimensions, and rank 2p there forces dimension exactly 2p+2 (restriction to dimension d in a nonsingular N-space has rank at least 2d−N). Hence the entire i pair is in K and varies independently. Write the other two nonzero masks as s,s+e_i with s_i=0 and |s|≥2.

Here F_{e_i} has density 1/4. The projection onto s has rank at least 2|s|−1. Indeed a linear relation on its pairs is a functional of Mᵀ supported on those pairs. At the largest gate index j in s, some later operand row of M has j coefficient one, since the j coordinate occurs in L. That row is outside s, so such functionals have dimension at most one. If the projection is full the union of all three skip sets has density at most

    1/4 + 1/16 + 1/64 < 3/8

using independence of pair i. Otherwise there is a nonzero functional of L whose pullback is supported on s. It annihilates that later row, whose j coefficient is one, hence is one on e_i. Thus F_s and F_{s+e_i} cannot both be inhabited. Their right sides for Mᵀ differ by e_i, and the functional must be zero whenever the s pairs are skipped. If only F_s is present its intersection with F_{e_i} has one quarter of its size by independence. The union then has density at most 1/4 + (3/4)(1/8). If only F_{s+e_i} is present its density is at most 1/32. All these bounds contradict magnitude three on 3/8, because outside the skip sets only the full term contributes.

Consequently **L is generated by exactly two units e_i,e_j**, i<j. Only those two gates ever feed later operands. Every other gate is terminal and has output coefficient one by λ+1∈L.

There is an additional alignment. Any vector of K supported on i,j belongs to the radical of the restricted phase polar and therefore Rᵀ maps it into Z-frequencies. The i pair is unrestricted by triangularity, so its gate depends only on Z. At j an invertible swap or XOR of the two factors arranges that at least one has no earlier mask. Its raw part is a Z-form by the same radical argument (take the corresponding mask-free combination of pair coordinates in K). XORing factors changes the product by a factor, so this observation can also be used without changing the written gates. For fixed Z the j gate is affine in S. Its S-linear part depends on Z only through the one affine bit y(Z) of the mask-free factor, including any linear correction from that XOR. Thus every terminal operand is affine in S at fixed Z, with S-linear part depending only on y(Z).

## 3. The seventh product loses at least two terminals

Now p=3. Apply Report 28 PREFIX to the putative ten-direction active A line. It already excludes the uncoupled case. In the remaining case choose the first independent corrected B coefficient on the specified unambiguous anchors. Choose one such anchor where that coefficient is one. The seven-product reduction has the first six just analyzed, plus a seventh giving the B sign modulo free, zero on A after free correction. Denote this last corrected result by F.

For precision about the coordinates, the last two raw operands add just one direction on A. By invertible changes of those two operands take one direction h, the other zero modulo the ten prefix readings. Adjust h by affine functions of prefix readings so that its coupled contribution is ℓ(x) with the majority value normalized to zero and its singleton contributions can each be zero at **every** singleton quotient value (the legal affine sections in PREFIX). Here ℓ is nonzero on the coupled four-space. Changes of operand pair add at most linear combinations of factors to the product. The free correction on A can be extended through the raw slots since all raw differences on the source are realizable and the corrected result before that free subtraction factors through the slots. Therefore, on the A span,

    F = V(S,Z) (h + W(S,Z)) + R₀(S,Z),

where V,W,R₀ are affine forms of the ten readings and six gates. An output h coefficient can be absorbed into V by adjusting R₀ by W. In this representation the same gate masks are used on B, with potentially different free parts. Indeed the operand changes, affine subtractions and output corrections extend to both lines as free forms plus the same masks. The operand with raw part zero modulo prefix readings on A may carry an extra free B input. It is never discarded when counting B costs.

For all S both h values occur at Z=0 and wherever ℓ(Z)=1, by the coupled exchange. Elsewhere one can always choose h depending only on Z using the singleton sections. Consequently

    V = R₀ = 0  on  Z=0 or ℓ(Z)=1,
    R₀ = V (W + h₀(Z))  for some section h₀ and all S,Z.

At each Z, the four terminal products have S-polars of rank at most two summing to the nonsingular rank-six polar of Q. Each polar depends only on y(Z). The subset selected by V must have zero polar at every Z, since Z=0 together with ℓ=1 affinely spans the four-space and therefore hits every attained value of y. The same holds for R₀. Such a subset has at most one member, since its complement must supply rank six. If both select a terminal it must be the same one (two zero polars are impossible). Both forms are affine in S for every Z.

V cannot vanish identically on A. The six prefix gates are independent modulo free by the denominator bound, so this would remove its gate mask entirely. R₀ would likewise have no mask. On B the corrected seventh would be a free factor times W plus free. The factor vanishes at the common anchor by agreement with A. One inhabited test would make the B answer free, impossible by [the slice bound](../fives26/saturated/README.md).

Pick a Z at which V is nonzero somewhere. On the inhabited S slice V=1, W equals R₀+h₀(Z), affine. Thus W's S-polar at this Z has rank at most two, since that slice costs at most one equation. If V or R₀ selects a terminal k, the other three terminal pairs together have nonsingular sum and hence are independent affine coordinates in S. The polar rank of any sum of these is twice their number. W therefore selects at most one besides k. If neither selects a terminal, W selects at most two because its complementary sum must have rank at least four.

In either case the corrected B answer uses only i,j, at most two terminals and the seventh product. Fewer than five gates contradict the single-class bound. Exactly five gates computing this answer require **zero** earlier masks at every gate by [Report 25 rigidity](../price25/derivative/EQUALITY.md). This is impossible since V vanishes on an affinely spanning set but is nonzero somewhere, so has a nonzero mask in the last operand. This proves the prefix exclusion.

## 4. Independent finite controls

Run [spectral.py](spectral.py) for the [receipt](spectral.log). On bits z₀ through z₃ in little-endian order, write Lₐ for parity against integer mask a. The explicit coupled example uses

    i = (1+z₂)(1+z₃)
    j = (i+L₅)(1+L₁₄)
    k = (i+L₁₄)(j+L₆)
    q = j+k+L₁₁.

Append the three S products. All 1,024 words and their signed coefficients are computed directly and compared with the expansion from all 4,096 path choices. Skipping no gates alone gives 512 wrong values. The three one-unit upper counts are 336, 352 and 288 against 384 required. For the terminal step enumerate all 10,795 six-planes in eight bits by reduced row bases. On each of the 5,440 with nonsingular sum, test every pair of zero-polar masks and every third mask with polar rank at most two. All 50,960 such triples touch at most two terminals. This checks the terminal counting step independently of Walsh phases. The finite replay does not enumerate all full circuits.
