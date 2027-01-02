# 47 linear features require at least 50 paid products

[Peer interface](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-free/QUOTIENT.md) · [Raw source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-free/standalone/raw.bin) · [Recomputed data](cut.json) · [Audit](cut.log)

**Theorem.** Restrict to the 231 active keys. Start with the ten pins and unit. Produce one shared state bank from which every requested response bit for all eight commands is an affine readout, allowed to depend on the command. Arbitrary shared binary products and free affine recombinations need **at least 50 products**. This includes preprocessing into any choice of the optimal 47 features. A simple verified upper bound is 220. We do not price a program with command-dependent nonlinear operations, lookup hardware, inactivity detection or elapsed time here.

## 1. Derive the target

[cut.py](cut.py) hashes and decodes the same 8,192 little-endian 64-bit words. The within-answer address differences fill exactly the low three bits. The repeated request slice copies the key at the unique bit offset 48. Subtract that identity by XOR on every request. Keep the keys with some nonzero delta. Over these rows let P be the pin and unit span, U the span of the 512 delta columns and C their sum. Binary ranks are 11, 53 and 58. Thus 47 extra functions are necessary and sufficient for affine readout with unconstrained formation. For the idle slice plus pins the rank is 57. The four keys 67, 76, 115, 124 annihilate that span but XOR to 0x3c0f000000000000 at command 5. This is a linear obstruction even though the pin vector identifies the key. A direct construction extends P to rank 231 by multiplying current basis members by individual pins and retaining only independent products. Their ranks after successive passes are 53, 132, 201, 227 and 231. We replay all 220 multiplications and recover every target column.

## 2. First new target

For a space X containing the unit, write X^j for the span of products of j elements, including lower powers. Suppose X lies between P and C and is a proper subspace of C. If the bill is at most 49 the span of the final trace modulo C has rank at most two, since it contains C and has dimension at most 11+49. Stop at the first product after which the available span intersects C outside X. Before it, granting X for free, at most two products independent modulo C suffice to reproduce every wire. Indeed each dependent one is a combination of previous independent products plus an available element of C, which by minimality lies in X. Thus some column of C outside X is an affine readout after at most three products on X. This argument works for any nested P, X, C with a two-direction surplus. The grant is only a test on the original trace.

Starting from P, iteration of X ↦ C ∩ X² stabilizes at rank 12. The extra direction is attained by the product of pin 9 with the XOR of pins 1 and 8, numbering from zero. For this space even X³ intersects C only in X, already excluding a one-direction surplus. For the stronger test enlarge the rank-12 space by the first delta column and take the intersection of its cubic span with C. Use this resulting X for the rest of the proof. [planes.py](planes.py) checks

    dim X = 14        dim X² = 63        dim X³ = 144        dim X⁴ = 206
    C ∩ X³ = X        dim(C ∩ X⁴) = 33   dim(C + X²) = 107.

## 3. Three products force a cubic constraint

Any qualifying readout F has degree exactly four in the granted inputs, in the sense F belongs to X⁴ outside X³. Moreover there are four directions a,b,c,d independent modulo constants such that, writing V for their span,

    F + abcd ∈ X² + V² X.

Here V² X spans all products of two elements of V and one of X. For the proof let h=ab be the first product. If the second g=cd uses only X, the only degree-four contribution comes from hg, and every cubic correction has the displayed form. Otherwise by swapping or adding operands and absorbing affine adjustments into subsequent uses, put g=(h+u)c with u,c in X. This uses the Boolean square law. For a quartic term to appear the third gate must use g. Similarly normalize it to (g+v+εh)(m+δh), with m,v in X. Corrections may include h and g. Its quartic is abc(m+δu). Set d=m+δu. The cubic ucm equals ucd modulo X². Every other cubic has ab as a factor. This proves the assertion, including arbitrary dependence on earlier products. Dependence of a,b,c,d modulo constants would lower abcd to X³. A basis change in V modulo constants preserves the displayed inclusion, since row addition changes the quartic by a product involving at least two of these directions and one more linear factor, by idempotence.

## 4. Exhaustive obstruction with a positive reversal

The top image of abcd modulo X³ is alternating in its directions. The last direction e added in the cubic enlargement satisfies e X³ ⊆ X³, checked on a basis. Hence on the top image we can quotient X by the unit and e, leaving twelve variables. A nonzero image still requires four independent directions. Fix the lifted echelon representatives a,b,c,d of a projected four-plane, now using V for their span. The quartic must lie in C+X³ outside X³. Each plane has sixteen possible lifts modulo constants. All must satisfy the following necessary test for any lift to work. With H the span of V and e,

    abcd ∈ C + X² + H² X + span{eabc,eabd,eacd,ebcd}.

Indeed expanding the lifted quartic adds those four terms and corrections with repeated e that reduce into H² X or X². The cubic terms for each lift also belong to the allowed span.

[planes.cpp](planes.cpp) checks this on the actual relation. The first tensor tabulates multiplication of four directions modulo X³ using 19 low coordinates of (C ∩ X⁴)/X and 43 outer coordinates. The second tabulates cubic and quartic products modulo C+X² in 124 bits. Both are computed from basis decompositions on the active rows. We enumerate most-significant-pivot reduced echelon bases with increasing pivots. A first pair survives only if the span of its products with all pairs meets the low 19 coordinates nontrivially. For each third direction we solve the 43 homogeneous high equations on the fourth direction with prior pivot bits removed, carrying its coefficients through elimination. Gray-code enumeration of that kernel with increasing last pivot and nonzero low image tests every eligible plane once. Of 174,251 first pairs, 18,368 pass. The 5,411,328 tested triples leave 786,432 projected planes meeting the quartic condition. **Zero** satisfy the cubic inclusion. As a control, adding the genuine three-product answer (ab+e)cd to the allowed right hand side makes the first test pass, using its ecd correction. The unaltered target fails.

Thus at least three directions outside C are unavoidable, proving 58+3−11 = 50. The test is sufficient for exclusion and does not certify realizability for arbitrary surviving planes. This is a finite computer-assisted proof. The fixed small quotient permits exhaustive enumeration here. General echelon-plane counts grow exponentially with dimension. No uniform tractability conclusion follows. Run `bash replay.sh` here with Python 3.12 and GNU C++17. The fixture needs no network, synthesized peer circuit or timing data. The rank and plane census are executable checks outside Lean.
