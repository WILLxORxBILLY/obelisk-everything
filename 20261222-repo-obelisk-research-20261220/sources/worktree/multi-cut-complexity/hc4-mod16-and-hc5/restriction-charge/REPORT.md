# Multiple restrictions and high ANF layers

The input is an XOR-AND DAG with free XOR, constants and fan-out. The target-dependent rank charge is half the polar rank of the quadratic part of a chosen affine restriction. Each such charge is at most the number of AND gates, even with arbitrary cancellation and sharing. Summing the charges across restrictions can exceed the gate count because the same gate contributes to many restrictions.

## 28 restrictions, one shared circuit

The UNSAT function on a complete 3-variable sign template is P=x₀x₁⋯x₇. Compute it by a balanced seven-AND product tree. For each pair of the eight bits, hold the other six at 1. The restricted target is the product of the two free bits and has quadratic charge 1. The sum is 28 although the complete DAG has 7 AND gates. The final AND combines two four-bit block products. Its new quadratic contribution is nonzero on each of the 4×4=16 cross-block restrictions. On the other 12 restrictions the quadratic contribution is inherited from an earlier gate. This distinction avoids counting the entire restricted output as the terminal gate's new contribution.

For any collection of restrictions R and nonnegative weights wᵣ, the normalized sum Σwᵣρᵣ/Σwᵣ is a lower bound because each individual charge is. It cannot beat maxᵣρᵣ and is bounded by half the maximum number of free variables. A better result would need a proved upper bound on how much one gate can contribute jointly, tied to the actual target and earlier wire values. The product tree explicitly defeats a universal unit charge per restriction. Native core boolean checked the three product-tree output wires on all 256 inputs. Core finite and local recovery checked the separately supplied two-row record collision and one-bit repair.

## A 31-AND high-layer rival

The supplied screenshot proposes checking the top four ANF layers of the full 32-bit S₄ target against 31-AND shared DAGs. The following calculation is an exact test of what can be inferred from some of its stated structural conditions. It does **not** match the whole S₄ target.

Let

    a = x₀x₁
    b = (x₀+x₁+x₂)(x₀+x₁+x₃)
    tᵢ = x₂ᵢ x₂ᵢ₊₁  for i=2,…,15
    F = 1 + (1+a)(1+b) ∏ᵢ₌₂¹⁵(1+tᵢ).

There are 16 ANDs for a,b,tᵢ and 15 for their OR, total 31. XOR and constants are free. The OR accumulator reuses its earlier wire, so the dependency matrix is nonzero.

A complete enumeration of all 16 inputs of the first block gives the ANF of (1+a)(1+b) supported on masks

    0, 1, 2, 3, 5, 6, 9, 10, 12, 15.

Each later pair is disjoint and contributes either the constant or its pair product. Therefore, for any omitted set D of at most three of the 32 input variables, its top-layer coefficient is exactly zero unless each later pair is either entirely omitted or entirely present, and the remaining 4-variable mask occurs in the list above. This gives the exact counts for omission sizes 0,1,2,3 of **1, 0, 20, 2** respectively.

The size-2 omission matrix is block diagonal, with K₄ adjacency on the first four inputs and fourteen 2×2 swap matrices on the remaining pairs. Over F₂ every block squares to the identity. Hence the whole matrix squares to I₃₂. Nevertheless the degree-29 layer is nonzero. The two omitted triples are {0,2,3} and {1,2,3}. This is an explicit witness that the conditions H₃₂=1, H₃₁=0 and H₃₀²=I do not alone force H₂₉ to vanish, even in a 31-AND DAG with internal reuse. The full S₄ H₃₀ and H₂₉ coefficients must still be matched; this witness is not claimed to do that. In particular its omission-triple incidence counts are 1,1,2,2,0,…,0 and do not have the reported uniform odd-degree property.

`filter.py` exhaustively searches invertible linear substitutions on four variables. Of these, 192 satisfy the specified top, next and involutory pair conditions. The displayed local factor is a concrete member with a nonzero lower layer. The exhaustive local search is a finite computation, and the disjoint-block lift above is a direct proof. Core boolean checks the 31-AND implementation on 256 deterministic 32-bit inputs, replaying the expected digest. This finite sample checks the implementation; the ANF claim follows from the factorization.

## Limits and reproduction

Run `TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1 python3.12 -B attack.py`, then similarly run `filter.py` and `lift.py`. Their JSON outputs and native expected-digest requests are included. The exact finite checks and algebraic deductions here do not prove any lower bound beyond 31 gates for S₄ or any superlinear SAT bound. The transcript's claims about 141 incidence, orthosymplectic varieties and 1.10277d are cited as proposed context only and were not independently verified in this run. No Lean kernel verification is claimed.

The full local suite has 84 tools; this study uses core boolean and finite and local recovery. It does not claim the entire Obelisk algorithm was run. The candidate multi-restriction charge is falsified, and the particular high-layer implication above is refuted. The target-dependent signed-coset inequality that could prove a stronger gate lower bound remains open.
