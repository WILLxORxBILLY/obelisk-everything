# Rank eleven is impossible in the full bank

[Five-gate prefix](../dual27/FULL.md) · [Rank ten](../force29/Spectral.md) · [One extra](../force29/DEFECT.md) · [Checks](section.py)

**Theorem.** In a price-4,453 computation the first corrected product outside the initial five, on **each** line where it gives an odd class sign, has twelve independent free operand parts. This is a necessity for the simultaneous bank. Six products on one line alone can succeed at rank eleven, as the [two native controls](one/README.md#8-exact-positive-controls-and-the-next-obstruction) show.

## 1. From the bank to this question

Use exactly [Report 27 ``1–2](../dual27/FULL.md). Put the pure tensor bank first. Independent products modulo that bank consist of five excess products G followed by 43 directions. Remove the unique G mask of the first new direction. Relabel the axes so on the chosen A line it gives the five-site sign modulo free. These six products with their actual masks are our prefix. No product can be dead in the syntactic ancestor cone of that output. Otherwise the same sublist computes an answer parity at a crossing with the other line in five products, excluded by [TAIL](../dual27/TAIL.md). At any anchor on the chosen line take the first later corrected column giving an independent parity on the opposite line, subtracting the G mask and the appropriate multiple of the first new direction. Such a column exists since the completed bank contains both answers. Its earlier corrected predecessors are free on both lines and can be absorbed in free operand parts there, by agreement at their intersection. This gives a seventh product with the same first six, allowing completely arbitrary new raw parts and earlier masks. After free correction the second answer is zero on A and hard on B. **We may choose the anchor before choosing this seventh product.** No assumption of a common seventh across anchors enters.

Rank below eleven has already been excluded. Suppose eleven. By [coarsening](../force29/DEFECT.md) write the eleven bits as the optimal ten and one extra h. The hard answer on the attained domain, absorbing an affine correction, is a sum of disjoint pair products on singleton positions and a copy of F(Z)=[Z in Γ except 0] on each coupled position Z=x+y. Write b for the number of coupled positions, hence 5−2b singles. The correction is lawful because every raw difference is actual, so fibre-constant affine differences factor through the readings.

If b=0, subtract the singleton affine sections from h. Then h=0 occurs on the full ten-cube. This is a nonsingular quadratic with one spare product. [Report 28](../shared28/QUADRATIC.md) forces dependent earlier masks at every live gate. Specializing the raw forms leaves these written coefficients and the syntactic live set unchanged. [The dependent-prefix exclusion](sub/README.md) now contradicts the seventh product.

## 2. One coupled position

The [previous one-pair proof](../force29/Eleven.md) and [completion of the hyperplane case](one/README.md) imply that only the coupled pair can vary h while holding its optimal quotient fixed. Indeed two active singles are impossible. With one, only a hyperplane exception remained, now contradicted on the actual second section. Thus take h=ℓ(x) for a nonzero linear functional, up to affine correction. In what follows neither the h=0 completion nor its gate shape is needed.

Take an anchor with **ℓ(x+y)=1** and all three singles at their unambiguous values. Append the two raw slots of its seventh product as in `1. In these fourteen slots the opposite answer, after an affine correction, vanishes on the attained A image. This is [the mixed collision implication](../fives26/zero/MIXED.md). Its correction extends since each raw difference is attainable. No four points of that image at fixed prefix can supply every last pair, since the seventh product has odd four-point parity there and every correction and earlier product has even parity.

If the added variations within each singleton triple have rank at most one, their affine sections through the anchor furnish a six-flat. In the quotient by it the two coupled sites supply two embedded four-spaces. Both project identically and bijectively onto Z, and together they have dimension 5, 6 or 7 because h varies and only two slots were appended. In dimension five, fixing ℓ(Z)=1 gives an affine four-flat since both h values occur by swapping. Together this is the forbidden ten-flat. In dimensions six or seven the anchor in the sum of the two six-sets has exactly one presentation. Indeed Z is nonzero with just two orders, distinguished by h. Apply the [overlap theorem](cap/Overlap.md) with intersection two or one respectively.

If some singleton supplies rank two, it gives three different last values at the triple. Any variation in either other single or in the coupled block at fixed (Z,h) would give all four values by adding two translates, impossible. Thus those contributions factor affinely through their local prefix coordinates by the actual-difference property. After subtracting them the two remaining singles give four flat bits, and the coupled block four more by ℓ(Z)=1. The full singleton gives an embedded Γ independent of them. This contradicts [one-block CAP](../fives26/zero/CAP.md). This proves the one-pair exclusion.

## 3. A common spectral constraint

For b=2 the ten coordinates are Z,W in four bits each and S in two bits. On a coupled block varying h, its contribution to h can be normalized to have four zeroes and two ones among Γ. Write ℓ for its linear part, L=ker ℓ and d for the difference of the two minority labels. Among differences in L except zero, only d forces one and all others force zero. At zero and off L both are available. A singleton always admits the zero section after affine subtraction. Use that section throughout.

For the six-product circuit let M be the 12 by 6 matrix of earlier masks in its operands, R the 12 by 11 raw matrix. Restrict the eleven inputs to an affine section with direction matrix J of rank n. Count signed Walsh coefficients as averages multiplied by 64. They are integers. By [the full paths calculation](../force29/Spectral.md#1-reverse-expansion-with-missing-gates), the odd frequencies are empty or an affine flat of dimension **12−rank M**, the same for every nonempty such set on every section. Indeed all skips give even contributions and the full paths form an affine translate of ker Mᵀ. Mapping by (RJ)ᵀ with the output shift either makes all nonempty fibres even or is injective. When every frequency is odd, the columns of RJ form a basis modulo im M.

The ideal target F(Z)+F(W)+S₁S₂ on the full ten-cube has half-integral, nonintegral coefficients at this scale. Each F has odd weight and contributes odd numerators at denominator eight, the singleton denominator two. Thus h=0 cannot be everywhere correct. In particular at least one coupled position varies h.

## 4. Exactly one varying coupled position

Say it is Z. Choose **any** linear hyperplane P in Z other than L. On D=P∩L, a plane, choose h to be affine, matching the three forced nonzero values. This assigns at zero the XOR of those three, which is available. Extend to P arbitrarily. All W,S remain free to vary. This actual nine-cube has every scaled coefficient odd. Indeed Γ meets P evenly by the six-label relation and contains zero, so F restricted to P has odd weight, denominator four.

The same M therefore has rank three. The map from the eleven directions to the twelve slots modulo im M has a two-dimensional kernel N disjoint from the direction of every such nine-cube. Pick a nonzero vector of N with h coordinate zero. If its Z coordinate differs from d, some hyperplane P through that coordinate avoids d. It is different from L, and h=0 is an allowed section there. This contradicts disjointness. If the coordinate is d, choose P through d different from L. The section then has h(0)=h(d)=1, so once again the vector lies in its direction. This rules out exactly one varying coupled position even with singleton variation.

## 5. Both varying coupled positions

Write d′ for the exceptional W difference. For each plane D in L choose P and the affine Z section of `4, keeping **all** W,S, and use the Z section as the total h bit. The only possible mistakes occur at

    Z in D except 0,     W=d′,     S arbitrary.

Indeed the W summand can be zero except at d′. At d′ its forced one can be compensated precisely when the Z summand has both choices, or when the singleton can supply the missing bit. This is a bound on mistakes, without requiring them on any unoccupied inputs.

On these twelve positions the ideal sign, up to an affine character and a common sign, is (−1)^(S₁S₂), since any assignment on three nonzero plane positions is affine there. For any subset E of mistakes the change of the scaled Walsh coefficients, up to a sign and a shift of frequency, is

    (1/4) Σ_{(z,s) in E} (−1)^(s₁s₂ + u·z + v·s).

There are sixteen effective frequencies (u,v), each repeated 32 times. The ideal coefficients are all odd. The sum must always be divisible by four, and the set where it is divisible by eight must be affine or empty by `3. [The complete 4,096-case check](section.py) leaves exactly four subsets. The empty one gives the full odd spectrum. In the other three, precisely two nonzero z rows are mistaken at **all** four s, and the odd spectrum is half. No subset gives the empty spectrum.

The rows being tested are the same actual circuit values across different P. At nonzero z∈L and W=d′, h is the forced Z contribution alone. Thus there is one error bit per nonzero z, independent of S, taking even parity on each plane by the check. Extend it by zero at the origin. It is linear, since any two distinct nonzero vectors span one of the tested planes. Some plane lies in its kernel. On that plane the full odd spectrum forces rank M three. Hence no other plane can give the half spectrum, which would require rank four. Every tested row is exact.

Exchange Z and W. The same conclusion holds. On the full h=0 section the only possibly incorrect rows have both contributions forced and exactly one of Z=d, W=d′. These are precisely among the rows just certified. This contradicts the half-integer requirement in `3. Thus b=2 is impossible on **even an isolated line**. Together the three cases prove the theorem.

**Boundary.** The two-coupling argument uses all six written products and one fixed matrix across sections, with no constraint on order or depth. Its four-row census uses one remaining single site. A fresh decoder chosen independently on every section avoids this particular inference. The rank-eleven exclusions for b=0 and b=1 use the simultaneous bank hypothesis. Neither a rank test nor a Walsh sign on unoccupied words is used as a positive Force judgment.
