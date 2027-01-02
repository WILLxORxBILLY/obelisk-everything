# Core concordance XXXVI — sign-clean native product from a calibrated reference and conditional order-three memory

2027-01-02. Follow [XXXV](JOINT-CARRY-AND-NATIVE-PRODUCT.md). We now explicitly resolve the signed inverse/unknown operand-sign weakness of its three-turn initialized-output grade product. The original E/U otherness algebra yields a six-quarter conditional trit cycle whose first write is independent of both input signs, with both input slots restored exactly. This is a native signed-word calculation plus grade-level dictionary verification, not a claim of physical source calibration.

## 1. Signed convention and the three-turn correction

Use J_a J_b=(-1)^eta(a,b) J_(a+b) in the original eight ordered skew-word basis, where eta(a,b)=Σ_i a_i b_i + Σ_{j<i} a_i b_j B_ij mod2. The original quadratic q describes J_a²=(-1)^q(a); positive production from two nonsingular other grades stays nonsingular. A signed quarter-conjugation by ε J_a acts trivially on a silent recipient. For a hit it sends δ J_b to εδ(-1)^eta(a,b) J_(a+b). Its true inverse is conjugation by the quarter with actor sign reversed; two forward signed quarters are NOT an inverse on a positive hit, even though the grade turn is involutive.

Use XXXV's a_0=1, a_1=2, b_0=192, b_1=8, r_0=48. The two setup productions use 64,128 and 16,32, with positive canonical signs in both E/U. Encode arbitrary actor and second operand signs as bits α,β, and output sign γ, where sign (-1)^bit multiplies the grade word. The three-turn gadget must apply the true inverse at the last step. On input (1,1), c=10 has sign α+β, output grade58 has sign γ+α+β, and the inverse restores the exact original β sign of b. Other inputs remain unchanged. The original three-turn grade result is correct, but the signed output depends on the input relative sign. Merely reporting the grade hides this one bit.

## 2. Six-quarter conditional three-cycle, clean first product write

The existing original actor e=1 satisfies these exact comparison rows in both historical conventions:

    B(e,b0)=B(e,b1)=0,
    B(e,10)=1,
    B(e,48)=1.

Fix e as a calibrated reference (its sign is ε). The reference must be independently supplied where the physical interpretation needs it; equal numeric grade to another resident does not identify a physical source. Use an output trit menu 48,49,58. Execute chronological signed quarters on the named slots:

    c  = R_a(b)
    r1 = R_c(r)
    c1 = R_e(c)
    r2 = R_c1^(-1)(r1)
    c2 = R_e^(-1)(c1)
    b2 = R_a^(-1)(c2).

Actor a, reference e and output r are distinct working roles; the b slot is the only modified input. Because inverse steps restore c then b, both input slots and the reference return exactly, including their signs. No externally selected Boolean branch enters the six-quarter program.

If pq=0, c=b unchanged and e is silent on c. Then the two output quarters are exact inverses, even when their individual comparisons are positive. Thus the entire output trit and sign remain unchanged for every allowed initial trit. If pq=1, c=10 (sign ζ=α+β), c1=11 (sign ζ+ε); these are both charged and other to each other. The actual grade cycle is 48 -> 49 -> 58 -> 48. The suffix inverse quarters restore inputs before every next use. Exact output signed transition:

| initial grade | next grade, true input | change of output sign bit |
|---:|---:|---|
|48|49|ε|
|49|58|ζ+ε+1|
|58|48|ζ+1|

The eta values giving this table agree exactly in E and U. In particular when e is calibrated positive, a fresh initialized r=48 becomes 49 on true input with **no dependence whatsoever on α or β**; false input leaves it exactly unchanged. If e's sign is not calibrated, that one fixed reference sign controls the fresh output orientation. The paired reference-conjugated output touches are load-bearing: one positive output touch by the uncorrected c carries ζ, while two cancel it in the fresh case. All six quarter attempts are charged; the true branch starting at48 has six effective hits. False branches from the initialized state are silent; from other trit states they may have two canceling output hits. Actual occurrence and physical attempt counts remain separate.

This is a clean initialized-output AND write in the signed algebra of the original eight, independent of both operand signs provided the reference is calibrated. It is NOT an arbitrary-output binary Toffoli: the two later trit steps depend on the operand relative sign, as explicitly shown. The entire three-cycle with fixed ζ,ε returns the original sign after three increments. With variable input signs it need not. Physical inverse access or a correctly priced implementation is still required; replacing a true inverse by three same forward quarters establishes the same conjugation action but a central unitary phase may be relevant to coherent alternatives, so it is not free.

## 3. Conditional trit memory and the precise extra history bit

For a succession of prepared inputs p_t,q_t, the grade trit increments by p_t q_t modulo3, and running the true inverse of the complete controlled operation decrements it. It is a conditional local ternary accumulator without a separate numeric count register. The first increment from a blank trit has a sign-clean output; arbitrary repeated increments with unobserved variable ζ require the current relative output sign for a complete signed continuation state.

For three true-input increments with reference ε fixed, the sum of orientation changes is ζ_2+ζ_3. Thus two histories can agree on every trit grade and on every unsigned operand profile yet finish with opposite signs. One retained binary sign suffices and is necessary for that query under the declared observation contract. If signed inputs are already retained, their parity computes it, so it is not an independent storage lower bound in that different contract.

This ties precisely to [Entropy 52](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a14ff3aa40fd28aabfecf6d5cff0d50abea5e1c2/new/entropy-geometric-frontier-20261228/attach52), where a different six-state monitor needs an additive order-three reading F=(#X−#U) mod3 under actual-use evidence. The present trit implements modular conditional increment/decrement in the original grade algebra, not the claimed identity of those monitor states. The physical guard still needs genuine consumption and persistence; uncontrolled repeated attempts can update more than once. The signed extension shows why numeric monitor return does not certify oriented return and why one extra relative bit can matter.

Also compose with the just-published [whole-change comparison](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f2ed104814e688e6263467f8389e148dd897cde7): a complete generated linear comparison panel separates every proposed third intermediate that would appear to partially accomplish a whole change while preserving all its invariant readings. Here the six-quarter implementation has intermediate 58 yet its blank-to-output grade change is 48→49, not a claim of a partial geometric interpolation. The extra intermediate loses and regains comparisons. In fact 48+49=1; find a generated probe orthogonal to 1 but other to 48+58=10. Both independent differences exist, so by nondegenerate comparison there are exactly 2^(8−2)=64 such probes in each original rank-eight chart (provided the complete linear probe set is admitted). This concretely links algebraic indivisibility and multi-turn implementation, not physical indivisibility of a region or event.

Latest Blueprint 37 derives a local dynamic actor enabling successor without a mutable selector under its effective-interaction contract. Here the c,c1 chain is obtained from actual changed native profiles and uses a fixed short sequence, not proof it autonomously schedules. The installed expression and operational installation law still must be composed with the local product/accumulator without hiding a scheduler. Papers 25 supplies a heralded coherent comparison under a closed hidden-qubit model and phase cleanup from marked signed pair operations. We have isolated the exact calibrated signed reference and true inverse this product gadget needs, so the physical path can test them directly.

## 4. Exact replay and next step

All 192 signed cases per chart (all binary input values, both independent operand signs, reference sign, output sign and initial trit), including exact input restoration, false-case signed identity and threefold exact cyclic return, pass direct eta arithmetic. Two dictionary grade-level fixtures explicitly perform all six operations across twelve input/trit cases each: 48 force judgments pass, their 48 inversions all rejected, zero skips. For the grade-only fixture inverse has the same grade expression as forward; the signed replay separately specifies the actual inverse orientation. This is not a fresh Rust or Lean run.

The signed gate prototype is the concrete native input to the core34 product compiler: map arbitrary linear-form inputs to its two prepared grade encodings, perform sign-clean fresh product writes with a fixed calibrated reference, reversibly collect and restore products, and price every prepared slot, output transfer and reference. This is a more falsifiable physical/complexity target than merely supplying abstract AND gates.
