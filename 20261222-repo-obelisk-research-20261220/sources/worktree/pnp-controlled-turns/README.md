# When one decision pays the full cost of preparing the family

[Lean theorem](Scalar.lean) · [Axiom log](scalar.log) · [Finite checks](results.json) · [Diagram](cost.svg)

## Contract and actual turns

Reorder the previous matched state as x,y in F₂ᵐ. The reading is Q = x·y. Let E be any subset of pairs i < j. For each edge allow the reversible shear yᵢ ← yᵢ + xⱼ. In the [previous connected menu](../pnp-port-reduction/README.md) these are words in the original turns and rotation. Indeed conjugate by powers of rotation to get both shears along adjacent edges, compose three to swap neighbors, then conjugate by permutations. These shears commute because x stays fixed.

For each edge supply an independent bit aᵢⱼ specifying whether to execute that shear. Read exactly one bit

    F(x,y,a) = Σᵢ xᵢ ( yᵢ + Σⱼ aᵢⱼ xⱼ ).

The input is the entire Cartesian product, including simultaneous activations. XOR and constants are free. Binary ANDs cost one. Arbitrary mixing, fan-out and cancellation are permitted throughout. The circuit can use the whole input from its first gate. It need only reproduce F. Neither the updated state nor the individual products have to appear as wires.

## One-output theorem

Write r = |E|. Any fixed setting a costs m products by an invertible linear change of variables and the [sign-sum argument](../pnp-port-reduction/README.md). Jointly preparing all fixed settings as outputs from x,y costs exactly m+r. Computing F from x,y,a also costs exactly m+r.

**Scalar lower bound.** Group z=(y,a). Each nonzero shift d=(v,b) changes F by

    F(x,z+d) + F(x,z) = v·x + Σ bᵢⱼ xᵢxⱼ.

The change vanishes at zero. A nonzero linear coefficient is witnessed at its singleton, and if all linear coefficients vanish a nonzero quadratic coefficient is witnessed at its pair. Thus every nonzero shift changes F differently on two x rows, uniformly over z. There are 2^(m+r) separated settings. The theorem below forces m+r gates. Evaluate the displayed grouped formula directly to attain it.

**Joint lower bound.** The fixed family spans Q and all r edge products by taking differences with the empty word. Eliminate y variables from any joint circuit. At the earliest product with y-dependent operand, that operand is affine in the remaining y with a nonzero constant coefficient and offset computable from x and the earlier wires. Solve it to zero for one y bit. This removes a gate and leaves the r edge products unchanged. The Q output retains m−1 independent linear coefficients in the remaining y, since the substitution is a constant full-column-rank linear embedding plus an x-dependent offset. Repeat. Such a gate must exist while any coefficient varies with x, since otherwise y enters only the final affine readout. The remaining circuit still computes r independent monomials modulo affine functions, requiring r gates. Conversely store Q and all r products. This proof charges a shared gate only once.

## General separated-shift theorem, kernel checked

Allow a state x in any nonempty set and a control z in an additive commutative group. Choose a finite S of controls. For differences d of members of S assume each free input reading changes by a constant bit under z ↦ z+d. For each nonzero such difference and each proposed constant c there must be a row x where the change of the target differs from c at every z. Then a scalar Build using k crossings satisfies |S| ≤ 2^k.

The Lean proof imports the prior [Descent](../hc4-one-01a29159/Descent.lean) and [Build](../hc4-one-01a29159/Rec.lean). If both operands of the first product are invariant under these shifts, carry that product forward as a free reading in the remaining circuit. Otherwise pick a difference flipping an operand. Partition S by that operand at one reference row. Within each half, all differences preserve the operand. Translate z by the chosen flipping difference precisely where the operand is one. The gate vanishes. Each old raw reading pulls back to itself or its XOR with the operand. The translation commutes with the within-half shifts, so their uniform witnesses survive. Induct on each half with one fewer crossing. At zero crossings at most one setting survives. This proof also works for some targets nonlinear in the control.

## A control against overgeneralizing

Split m positions into L and R with L first, and take E = L × R. Supply aᵢⱼ = bᵢ cⱼ from two binary vectors. Every singleton shear remains selectable. The fixed-output span and simultaneous preparation cost stay identical. The allowed combinations shrink to rectangles. One decision now has the circuit

    Q + (Σᵢ bᵢ xᵢ)(Σⱼ cⱼ xⱼ).

This uses at most 2m+1 gates. For balanced even m the independent version needs m+m²/4. The cost gap is unbounded even with identical span and identical single-edge access. For m=16 the comparison is 80 versus at most 33. The number of control inputs differs. No lower bound for arbitrary compressed addressing follows.

## Reproduce

Run bash check.sh, python3 -B verify.py and python3 -B plot.py here. The theorem RecCost.bound is kernel checked. The specific polynomial application and the joint lower bound are written deductions. The compiled Core DAG is replayed with expected hashes for m=2,3,4 on complete E. The two .obl files cover all 512 inputs at m=3 in two batches and compare all entries directly. No claim of a general circuit separation follows. In particular the scalar lower bound is linear in total input length 2m+r. The independent switches are part of this target. No assertion is made that HC₄ supplies them.
