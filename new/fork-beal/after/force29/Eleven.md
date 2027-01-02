# Two varying singletons rule out rank 2k+1 with one coupled pair

This consequence uses both [coarsening](DEFECT.md) and [the phase theorem](Spectral.md), including the latter's all-size version. It strengthens the rank test at the end of the former to **impossibility**. It concerns even an isolated line recovering one sign.

Let k=p+2 sites admit a rank 2k+1 layout whose coarsening has p singleton blocks S and one coupled four-bit block Z. Suppose the extra coordinate h varies within the fibres of at least **two** of the singleton blocks. The coupled block may or may not vary h. No k+1 products whose raw operands span this rank 2k+1 layout recover the sign up to free correction. Arbitrary recombination of earlier products is allowed. At k=5 this removes the one-pair, two-or-more-active-singleton case at rank eleven.

## 1. A lawful section with a small exceptional set

After subtracting affine corrections as in [DEFECT section 5](DEFECT.md), the desired sign is F(S,Z). It has every normalized Walsh coefficient odd after scaling by 2^(k+1). Here and below odd refers to this scaled integer. Write α(S,Z,h) for the decoder sign computed on the full cube with these corrections. It agrees with F on attained inputs only.

Choose the h coordinate by subtracting at each active singleton the affine rule matching the three unambiguous values. On its triple both residual values are possible. On a varying coupled block normalize the majority value of ℓ(x) on the six labels to zero. A nonzero linear functional splits them 4:2 by the difference property. Among nonzero Z of colour zero only the difference d of the two minority labels forces one, and Z=0 allows both. Opposite colours allow both. Therefore β=α(S,Z,0) agrees with F except possibly at **one** Z=d, and there only at S for which every active singleton avoids its triple. The set J of sign mistakes on this slice has size at most 4^p(3/4)^s with s≥2 active singles. Without coupled variation J is empty.


## 2. A quantized projection of a quadratic sign

For a sign circuit scaled by 2 to the product count, the odd spectrum is affine or empty. By [the path equation](Spectral.md) it is the parity pushforward of an affine solution set under the raw matrix. All nonempty fibres have the same size. It applies also after fixing h, regardless of wasted gates.

On the 2p bits S use the orthonormal Walsh transform W, with entries ±2^(−p). Let g(S)=F(S,d), f=g·1_J. Then Wg consists entirely of signs, by the product formula on the p quadratic pairs. Every entry of Wf is an **integer**. Indeed the 2^(p+3)-scaled normalized coefficient of F−β at an S frequency and Z frequency zero is exactly Wf there, since the difference is 2f on a single Z. Both spectra being subtracted are integral. At other Z frequencies the difference merely changes sign.

This forces an exact identity on each frequency. We have

    Σ (Wf)² = ⟨f,f⟩ = ⟨f,g⟩ = Σ (Wf)(Wg).

For integer b and sign a, b²−ab≥0, with equality just at 0 and a. So Wf is Wg restricted to a subset D. Since the scaled F is odd everywhere, the odd support of β is D-complement times the entire Z-frequency space, and therefore affine or empty. In particular W(g−f) is Wg restricted to an affine set.

Here is why the exceptional set cannot remain hidden. If D-complement is empty then every S is exceptional, impossible with an active singleton. Otherwise write D-complement as an affine space of codimension j. Invert its indicator by character orthogonality. With R the j-dimensional perpendicular and v any point of D-complement,

    g(S)−f(S) = 2^(−j) Σ_{r∈R} (−1)^(r·v) g(S+r).

Every point outside J must attain the maximal signed average. Hence for each r the sign ratio g(S+r)/g(S) is constant on the complement of J. For each nonzero r it is a nonconstant affine character by nonsingularity. But the complement includes two entire affine sets, one fixing each of two different singleton blocks at its triple. Together they affinely span all S, a contradiction. Therefore j=0 and **β=F identically**. With just one active singleton, R could only lie in the two directions paired to that singleton. In fact its dimension is at most one. For dimension two, comparing the ratios for r,r′,r+r′ at the same S forces the polar pairing of r,r′ to vanish, impossible on that plane. Thus any nonempty J in this last case must be a hyperplane, by the displayed average with j=1.

## 3. Separate the variables before toggling the extra bit

Assume β=F and at least one singleton is active. [Spectral §2](Spectral.md) forces exactly two reused products i,j on h=0, with i a product of two affine Z forms. The result there also shows that j has at least one mask-free factor Y depending only on Z after the possible XOR of the two factors. If j has no mask at all, both factors are pure Z by the radical argument. All changes of operand basis add only affine terms in available wires, so the same changes work for both h values. In particular the coefficient of each S variable is unchanged when h toggles. All other products are terminal.

Write the Boolean exponent on the entire cube as

    H₀ + i A + j(C + κ i),

where H₀ has degree at most two in S,Z,h, A and C are affine and κ is constant. This follows by expanding terminal products and using squares equal to themselves. The two factors of i involve only Z and h. In the nested case j=Y(i+B), B affine. Put P=C+κB. Then

    j(C+κ i) = i Y(P+κ) + Y B(P+κ).

At h=0 the top degree-four form is the volume of Z, since the five-set indicator is odd. Only i Y P can contribute. The four linear parts of the i factors, Y and P therefore span precisely the Z readings. Indeed their product in degree four is their exterior product, and the annihilating one-forms under wedge with this volume are exactly its four factors' span. This implies P has no S coefficient. For any S bit the two possible degree-three terms involving it have quadratic factors the leading parts of i and YP. They are independent by the same basis, while the required exponent has no mixed cubics. Thus A and B have no S coefficients and neither does C. In the unnested case κ=1 is necessary, the four factors of i,j span Z by the quartic argument and the same mixed cubic test eliminates S from A,C.

Consequently changing h adds an affine S form with fixed linear part plus a function of Z. For every Z both h values are legal when one active singleton is at its triple. Evaluating at a fixed such S proves the Z term constant. For two active singletons the affine difference vanishes everywhere. Even for just one, any remaining linear form can be removed by an invertible shear S↦S+h·v using the nonsingular quadratic polar of F in S, and a free correction linear in h. This coordinate change is used only after proving a full-cube equality. It preserves raw rank.

## 4. An unused raw direction is impossible

We now have a full 2k+1 cube, output F independent of h, and raw rank 2k+1. Its restriction h=0 is unchanged. In the path calculation the full paths are bijective onto base frequencies. Each has h-frequency zero including the final affine correction, since any lone full contribution would be odd there. Consequently the h column vanishes as a functional on ker Mᵀ. It is a nonzero combination of the two independent mask equations since the h column increases raw rank. For a skipped mask the resulting h-frequency is the value of that nonzero functional on the mask. Only one nonempty skip mask can contribute at h-frequency zero.

If that mask is the unit at j, the unit at i contributes at h-frequency one wherever permitted. Its contribution is ±2, the double skip contributes a multiple of four, and no other unit contributes there. This contradicts zero, since skip i is permitted on exactly one quarter of base frequencies by triangularity and the independent i pair. For either other possible nonempty mask at h-frequency zero, i is skipped. That covers at most one quarter, yet magnitude three requires a skipped term on 3/8 of the base frequencies. This proves the exclusion.

**Survivors with one coupled block.** At rank 2k+1 at least one block varies h. If the pair is inactive then β=F directly and the one-singleton argument already rules this out. Hence the pair must be active, with either no active singleton or just one and the hyperplane exception of §2. No complete classification at two coupled blocks, zero coupled blocks or rank 2k+2 follows here.

## 5. What was actually run

[Energy.lean](Energy.lean) verifies the integer gap, list rigidity and nested expansion. [wave.py](wave.py) reads the six historical cells from the four-turn reduction, checks the odd local sign and all 36 ordered coupled differences, executes a tight six-product positive control and excludes a coefficient deletion on 256 of 1,024 actual quotient words. [Tight.obl](Tight.obl) uses the paired input model of [Saturation §7](Saturation.md). The individual six-gate example is on the quotient, distinct from a full two-axis solution. At p=3 we also invert every possible nonempty affine spectral support against the six-bit quadratic sign. 2,467 survive the masking condition. Among proper supports, nine permit one fixed triple exclusion and none two. This checks the integer projection argument independently of any candidate seventh product. No step treats a formal missing input as an attained answer.

The spectral proof is symbolic in the size. Explicit sign enumeration has 2^(2k) entries on the base and a direct Walsh transform by butterflies takes O(k·4^k) integer additions with O(k) bits per value and O(k·4^k) bits of storage. The finite support stress test enumerates affine flats and is exponential even in that dimension. Coarsening a disclosed linear matrix uses the polynomial procedure in [DEFECT](DEFECT.md). No claim of polynomial synthesis of the full bank is made.
