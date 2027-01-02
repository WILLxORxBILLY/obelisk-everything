# Any number of coincident full planes

[Three planes spanning three dimensions](Three.md) ·
[Two full sites](../cap/README.md) · [Anchor and graded support](../cap/Overlap.md) · [Switching](../../shared28/PREFIX.md)

## 1. The actual sums

Use a singleton coarsening of the raw slots with the common anchor chosen unambiguous as in [the overlap proof §5](../cap/Overlap.md). After subtracting the affine interpolants through the three unambiguous values, every site where the triple has rank ≤1 admits the zero section, at **all** four pair values. At each full site i, write bᵢ for the indicator of the triple value of its pair. When bᵢ=0 the residual contribution is zero. When bᵢ=1 the contributions are precisely the three nonzero vectors of a plane Pᵢ. Indeed their sum vanishes by the local six-label relation, and they are distinct. Every site can be chosen independently.

**Theorem.** If all m≥1 full sites have the same plane, no seven-product saving is possible at this anchor. The residual three-site obstruction below works for arbitrary m. In a larger layout with k≥m anchor sites, ℓ≥3 opposite sites and 2k+ℓ−1 slots, replace 2(5−m) by 2(k−m) and suppress ℓ−3 outside directions. The proof uses only the collision requirement with the opposite corrected sign.

Quotient out the 2(5−m) free flat coordinates. The support under consideration lies in the space of m pairs and a common two-dimensional residual h. Its codimension in the quotient of the fourteen slots is two. Use the [switching construction](../../shared28/PREFIX.md) to suppress those two outside directions at two opposite sites. The remaining three independent sites carry odd signs f₁,f₂,f₃ vanishing at the anchor. Their m pairs and h are arbitrary free linear readings. Their sign H=f₁+f₂+f₃ must vanish whenever these readings belong to the actual support.

Set b₀=[h≠0], and w equal to the **integer** number of set bits among b₀,…,bₘ. All bᵢ have degree at most two in raw linear readings. A point lies outside the support **exactly** when w=1. With no active pair only zero is possible, one active pair supplies exactly the nonzero residuals, and any two or more supply the whole plane.

By the collision condition H(1+Σbᵢ)=0 over the binary field. The [three-site graded argument](../cap/Overlap.md) and the value one of 1+Σbᵢ at the anchor give

    H = Σ bᵢ  mod 2.

Consequently w must be one or even. In either case the cubic elementary symmetric polynomial E₃(b)=Σ_{i<j<k} bᵢbⱼbₖ equals zero modulo two. Indeed its value is the parity of the number of three-element subsets of w marks. Pairing off the marks for w even gives a fixed-point-free involution on those subsets by interchanging partners.

## 2. Divided powers force the opposite parity

Here is a general useful form. Take n independent six-label sites Γ={0,1,2,4,8,15} and arbitrary quadratic-or-lower functions bᵢ of their raw bits, each with decomposable polar ηᵢ (rank at most two). All indicators above qualify. If their XOR is an odd sign per site summed up to free terms, then **the XOR over Γⁿ of Eₙ(b) is one**. In particular even a very large number of such quadratic marks cannot avoid all w with odd binomial coefficient (w choose n). For n=3 this contradicts §1.

Write Ω=Σηᵢ. In the 4n raw coordinates Ω has zero mixed blocks. Indeed each mixed coefficient is the rectangle difference on the zero and corresponding unit label in each of two different sites. Within any one block the sum of its six entries above the diagonal is one. Taking parity across that site's six labels kills every affine term and evaluates each distinct coordinate pair to one.

In Eₙ(b) only squarefree monomials with two raw bits at every site can contribute to total parity. Each site needs at least two, and the total degree before squarefree reduction is at most 2n. Hence the desired coefficient on any 2n-set is the one in the exterior sum

    Σ_{i₁<⋯<iₙ} ηᵢ₁ ∧ ⋯ ∧ ηᵢₙ.

It is the binary Pfaffian of Ω on this set. To see this directly, expand the perfect matchings with every edge coloured by one of the ηᵢ. For a fixed allocation of vertices to colours the matching sum factors by colour. A colour used on four or more vertices gives zero. For η=ℓ∧u, expand each edge into its two orientations from ℓ to u. For fixed choices of which vertices receive ℓ and which receive u the coefficient is the number of bijections between the two equal groups, even for group size at least two. The allocations using each colour at most once are exactly the exterior sum. This avoids division by factorials in characteristic two.

For a selection of two bits per site, block diagonality leaves just one matching that can contribute, the local pair at every site. Summing over all such selections gives the product of the n local entry sums, one. This proves the claim without imposing any distribution on the inputs.

The sign parity hypothesis is essential. Repeating the same mark twice gives zero for the XOR and for E₃. Conversely the parity condition alone permits an actual three-mark violation, as checked in the replay.

## 3. Counting residual triples

For comparison take m≥3 full planes anywhere in the four residual directions, assuming the singleton pairs already belong to the twelve prefix slots. If their total span is four-dimensional then **all but one must be the same plane P, and the exception a complementary plane**. Indeed when any three distinct planes span four, their nonzero sets sum to 15 or 16 points, by the finite table below. This includes a full vertical quartet for some fixed prefix. Such a quartet is impossible by the [last-product parity argument](../../shared28/PREFIX.md). If there are at least three distinct planes and every triple spans at most three, all lie in a common three-space (take the span of two distinct ones). With just two distinct complementary planes, having both repeated covers all sixteen. This proves the assertion. At span three, two distinct planes alone give seven sums in that span, omitting just the nonzero common vector. In particular if the prefix only sees one dimension of that span a full vertical quartet again occurs.

| Distinct planes in three | Span dimension | Number of residual sums | Unordered triples |
|---:|---:|---:|---:|
| 1 | 2 | 4 | 35 |
| 2 | 3 | 8 | 630 |
| 2 | 4 | 12 | 560 |
| 3 | 3 | 8 | 525 |
| 3 | 4 | 15 | 5,460 |
| 3 | 4 | 16 | 560 |

## 4. Replay

[check.py](check.py) enumerates the 7,770 unordered plane triples with repetition. It tests all 32,768 alternating six by six matrices, comparing the matching parity to the divided cube via star decompositions and to the matching parity under a dense basis change. [Weight.lean](Weight.lean) proves the binary cubic coefficient vanishes for every allowed weight by the Pascal recurrence. The general exterior argument is written mathematics.

[Weight.obl](Weight.obl) runs all 216 actual label assignments on three sites, using a local even pair with values 0,1,2,3,3,3 and zero h. It computes each trigger with one paid product and the cubic with two further products. Here H is the trigger parity. Its vanishing on the odd-presentation support passes, yet 27 assignments with three triggers violate vanishing on actual support. Thus retaining just the parity test in §1 would lose the obstruction. Five opposite-polarity reversals check the judgments. [Data](cases.json) · [Native log](check.log) · [Lean log](lean.log)

    lean -DwarningAsError=true Weight.lean | diff -u lean.log -
    python3 -IB check.py "$BIN" | diff -u check.log -
