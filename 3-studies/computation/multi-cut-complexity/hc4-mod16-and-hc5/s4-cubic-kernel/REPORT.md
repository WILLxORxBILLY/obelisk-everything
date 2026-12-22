# Eight-variable counterexample to a universal pair-product collapse

## Result

For an explicit 8×8 matrix H, there exists a seven-AND shared-wire DAG with the following properties after the already-normalized degree-seven layer:

* H₈=1 and H₇=0.
* Its degree-six omission-pair matrix is exactly H.
* H is symmetric and alternating, H²=I, each row has weight 3, and rank(H+I)=4.
* Every degree-five omission-pair incidence is even.
* Its degree-five omission tensor is outside the orthonormal pair-product family associated with H.

The tensor's vertex-incidence parity is 10001000, not all ones. This is an eight-variable counterexample to a universal inference from the listed conditions to membership in the pair-product variety. It does not match the full S₄ layers and does not decide the unrestricted 32-variable problem. It does not refute the screenshot's 1,228 checks on its own fixed benchmark unless its exact H and perturbations are identified and match these.

## Exact circuit

Inputs are x₀,…,x₇. All additions below are XOR, products are AND, and linear forms yᵢ use the following eight little-endian masks:

    (171, 49, 14, 118, 176, 155, 74, 124).

Thus yᵢ is the XOR of xⱼ for each set bit j in mask i. Write:

    p₀ = y₀ y₁
    p₁ = y₂ (y₃+p₀)
    p₂ = (y₄+p₁)(y₅+p₁)
    p₃ = (y₆+p₂)(y₇+p₀+p₂)
    g₁ = p₀ p₂
    s₁ = p₀+p₁+g₁
    g₂ = s₁(p₂+p₁)
    s₂ = s₁+p₂+g₂
    g₃ = (s₂+p₁)(p₃+p₁)
    f  = s₂+g₃.

There are exactly seven products. Gate outputs feed later gate operands, and outputs are reused. The binary truth table, 24 omission triples, input masks, and construction trace are saved in `search2.json`. `verify_outside.py` independently rebuilds the DAG, sends all 256 inputs through native core boolean, checks every output against that truth table, performs a fresh Möbius transform, and checks all top, next, pair and triple-incidence conditions. The native expected digest is in `outside.request.json`.

The exact H rows as little-endian bitmasks are (42, 133, 50, 193, 196, 69, 56, 26). This H is generated from an orthonormal frame, so it has the same stated weight, involution and rank properties as the proposed eight-variable analogue. It is not identified with the screenshot's undisclosed concrete eight-variable matrix.

## Pair-product enumeration

If an orthonormal pair-product frame has pair matrix H, then each partner is v=Hu. The first vector u must have odd weight, u and Hu must be orthogonal, and Hu must be distinct from u. `decomposition.py` enumerates all 256 vectors, obtaining 64 distinct eligible two-planes, then all 512 orthogonal plane pairs. It exhaustively combines compatible plane pairs into four-plane frames and obtains 128 distinct cubic tensors. The candidate's cubic tensor is absent from this set.

For every one of those 128 tensor representatives, `verify_variety.py` independently checks all 56 cubic coefficients using the exact pair-syndrome dynamic program. Thus absence is an exact finite computation, not a random-frame test. The earlier written affine-frame reduction applies to the same full-rank H and zero pair-incidence conditions: a matching general affine pair-product frame could be reparametrized to an orthonormal one. This reduction is not kernel-checked here.

## A narrower failed inference

In 20,000 seeded feedback perturbations around the same baseline frame, 583 functions satisfied H₈=1, H₇=0, the target H₆ and zero H₅ pair-incidence. They had two cubic tensors. The less frequent one has a different orthonormal pair-product decomposition, recorded in `decomposition.json`. Thus changing the cubic tensor alone is not enough to leave the variety.

A second seeded search stopped at trial 82,988 after finding the displayed outside-variety circuit. It saw 2,342 functions satisfying the same filters before stopping. Neither sampled count is an exclusion of other circuits. The counterexample itself is verified independently of the sampler.

## Obelisk collision and kernel boundary

On the supplied two-object population containing the original pair-product circuit and the feedback circuit, the first three top layers and the all-zero pair-incidence record agree. Their cubic coefficient at omitted set {0,1,2} differs: 0 versus 1. Core finite, local recovery and local orthogonal_panel confirm that this bit is an attaining minimum one-bit repair for those two objects.

`Outside.lean` defines both explicit seven-AND circuits and kernel-checks that this cubic coefficient differs, using `decide +kernel` on the 256-point finite sum. `outside-lean.log` reports standard axioms. The complete enumeration of 128 tensors, the other layer conditions and exclusion from the family are exact Python/native calculations and written deductions, not Lean theorems. `force-replay.json` records a checked replay of the prior core force_compile/force_graph/phase_fold control. This study used selected native operations and does not claim every component of the full native Obelisk algorithm was run. No Lake build was run.

The remaining question is whether the extra condition of all-odd vertex incidence, together with the actual 32-variable S₄ matrix and unrestricted feedback, excludes every 31-AND DAG. This witness has only two odd vertices and therefore does not settle that question.
