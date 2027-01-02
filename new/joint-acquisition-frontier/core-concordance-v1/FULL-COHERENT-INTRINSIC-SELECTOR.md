# Core LII — Full coherent real selector, exact absolute sign, no hidden commutant remainder

## Breakthrough
Core LI established the common issued signed selector on the raw D grade algebra while explicitly leaving a possible global scalar, residual commutant action, or larger coherent extension unverified. Here the **same words**, in the canonical real representation of the full doubled 16-bit grade algebra, are evaluated exactly as whole coherent operators.

In each repair:
    E word = +I_256,
    U word = +P_C (the same full 256-level permutation).

This holds on every basis vector of the **entire** label representation, not merely D or its quotient. The scalar is exactly +1 in both charts. The shorter common word has 86 positive quarters, and the other has 120; both implement exactly the same pair of full operators. In this canonical representation the 86-quarter word therefore suffices for the complete chart calibration independently of which of the two repaired quotient domains is subsequently used.

## 1. Explicit representation, not a free physical assumption
For x=(a,b)∈F₂⁸×F₂⁸ define on the real orthonormal 256-label space
    J_(a,b)|y⟩=(-1)^B_R(a,y)|y+b⟩.
The ordered product gives J_x J_y=(-1)^β_R(x,y) J_(x+y), with β_R(x,y)=B_R(a_x,b_y) and Q_R(x)=β_R(x,x), exactly the signed algebra of LI. For charged s, J_s²=−I and the stipulated coherent quarter is R_s=(I+J_s)/√2. The replay does not presume arbitrary unitary matrices or approximate numerical rotations.

The full address map C comes directly from the actual masks:
    C=I+B_E^{-1}(B_E+B_U).
It is block diagonal (same 8-bit map F on both banks), involutive, and preserves β_U. The exact columns of F are
    (14,13,11,7,224,208,176,112).
Thus the real permutation P_C|y⟩=|F y⟩ implements the designated sign-clean U address map on all grades, not only the quotient. The basis identity and β preservation are independently checked.

## 2. Whole coherent operator evaluation
Each positive quarter updates an integer amplitude vector w by w→w+J_s w, and introduces one factor √2 in the denominator. After an even n-quarter word the final denominator is 2^(n/2). No floating-point phase, rounding, or eigenvalue tolerance is involved.

The exact replay uses the literal words of LI. For each of 256 basis vectors, in each chart, it executes the entire sequence, then compares all 256 integer amplitudes with the exact predicted permutation amplitude. Results:

| word | denominator | E action | U action |
|---|---:|---|---|
|120 quarters|2^60|+I|+P_C|
|86 quarters|2^43|+I|+P_C|

All 1,024 full basis action checks, i.e. 262,144 exact amplitude coordinates, agree. Both words send the canonical reference |0⟩ to +|0⟩ in both charts. This is stronger than matching all signed adjoint grades on D. In particular no hidden J_v factor or unexplained scalar survives in this concrete real representation.

This proves the selector's coherent operator identity, not just its classical adjoint label map. It is a conditional implementation theorem: if the actual specified charged quarter operations are coherently enacted in this representation with the prescribed phase convention, issuing this common word gives a deterministic chart selector. Its inverse is the same pair of operators, since C²=I. Accordingly the algebraic controlled address correction can use the same full positive word before and after the addressed comparison, with no scalar sign error on the reference path.

## Consequence for the full program
This composes the previous native derivations rather than introducing a free chart switch:
1. Actual charge and hot/silent relations produce the common issued word.
2. Quaternionic sign correction cancels raw and signed defects.
3. The explicit real signed representation now certifies the entire coherent operator and absolute sign.
4. The same correction permits the full common paired phase/translation alphabet derived in XLVII–L on either installed quotient, without an external chart-choice flag.

**What remains:** the 256-level real label representation and its canonical quarters must be actually installed or faithfully lowered to a physical carrier. This result does not identify a named physical bearer, guarantee a midpoint, authorize a controlled operation on arbitrary hardware, or prove categorical higher-center actions have been simultaneously corrected under a different representation. A whole signed operator replay is not a new physical experiment or a proof of a global research priority claim. The live independent-anchor theorem's conditions still apply.

## Reproduction
`node core52-full-coherent-selector.js`. Uses arbitrary-precision integer amplitudes, exact denominators and the original E/U rows. Validates beta preservation, block address map, and all full basis vectors for both full words. No floating approximation, new Lean compilation, native Rust run, or hardware assertion.

Pinned LI `fd67121c48210eade8cf57982dc80eb46d98eca2`; L `086ac90ec72a49aaaa04eeea8e058846813cbffd`; XLIX `77bc5abca0b6be1d49cbc07d57becf8e7caab4ee`; XLVII `9145913da884ef7895187bd2d356e895a5ffd72c`; independent physical anchor b84c4eef7eb3814eacf2364d138c9019d543bf6c.
