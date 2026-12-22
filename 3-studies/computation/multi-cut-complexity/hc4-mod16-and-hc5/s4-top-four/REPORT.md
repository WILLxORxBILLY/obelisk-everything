# The actual S₄ top four ANF layers

S₄ is the satisfiability indicator for the complete four-variable 3-CNF sign template. Its 32 activation coordinates are ordered by the four lexicographically ordered variable triples, then by the three-bit restriction of an assignment to each triple, least significant triple coordinate first. The coefficient labeled by an omitted set D is the coefficient of the product of all activation variables outside D. Complementing S₄ changes only the constant term and therefore does not affect these top layers.

## Exact target

For each of the sixteen Boolean assignments x, let Cₓ be the four template coordinates whose clauses it violates. In the Boolean polynomial ring,

    S₄(A) = 1 + ∏ₓ (1 + ∏_{j∈Cₓ}(1+Aⱼ)).

For a nonempty monomial T, its coefficient is the parity of subsets X of assignments for which T is contained in the union of Cₓ over x∈X. This follows because (1+Aⱼ)²=1+Aⱼ. `target.py` enumerates all 65,535 nonempty X and calculates every omitted set of size at most three. Its exact layer counts are 1, 0, 432, 1504. The 32-by-32 size-two omission matrix H satisfies H²=I over F₂. The 1504 size-three omissions have incidence degree 141 at every variable. `target.json` preserves the complete lists and coordinate ordering. These counts are finite computations, with the displayed coefficient identity providing the derivation.

## Actual 31-AND orthosymplectic rivals

Choose an orthonormal basis of pairs (uᵢ,vᵢ) of F₂³² such that vᵢ=H uᵢ. The rank-two pair forms uᵢ·A and vᵢ·A are free XORs. The circuit

    F(A) = 1 + ∏ᵢ₌₀¹⁵(1 + (uᵢ·A)(vᵢ·A))

uses 16 ANDs for the pair products and 15 for the OR accumulator, total 31. The accumulator reuses prior AND outputs.

`rivals.py` constructs these frames by seeded sampling in successive orthogonal complements. Of 30 attempts, 19 produced full frames and 11 failed to extend. For the best of the 19, an exact coefficient check confirms that all 1+32+496 coefficients in omission layers 0,1,2 agree with the actual S₄ target. Among the 4,960 omission triples, 2,580 differ. In particular omission (0,1,3) has target coefficient 1 and rival coefficient 0. The best rival has 2,570 nonzero triple coefficients, and twelve coordinates have odd triple incidence. Each sampled frame and its score is in `rivals.json`. Sampling excludes those circuits only, not the entire frame family or arbitrary DAGs.

The cubic coefficient is evaluated without assuming the unverified cubic-tensor formula in the pasted material. For a set D of k omitted coordinates, put those original input coordinates to zero. Orthogonality makes the corresponding constraints in the pair variables y=K A into k linear equations. The rival's complement equals 1 exactly when no pair of y bits is 11. An exact dynamic program over the 2ᵏ possible constraint syndromes processes the 16 pairs, updating each state by XOR of its three allowed values 00, 01 and 10. The parity in syndrome zero is the required ANF coefficient. `verify.py` checks the best frame against every coefficient in the first three omission layers and compares the dynamic program with a direct four-variable Möbius control. It constructs the best 31-AND DAG and tests it on 256 inputs using the native core boolean engine, replaying the expected digest. This tests circuit implementation while the syndrome computation checks its top coefficients.

During this attack a previously proposed shortcut formula for the cubic layer failed on a four-variable test, so no result here relies on that formula. The syndrome calculation itself covers all 4,960 triples for each sampled frame.

## Collision and minimum repair

On the two-object population consisting of S₄ and the best rival, the record formed by the first three omission layers collides. Reading the degree-29 coefficient at (0,1,3) separates the two. One binary observation is necessary because the record is identical, and that specific observation attains one. Core `finite` and local `recovery` confirm this two-object calculation. This repair is not a proof that every 31-AND rival is excluded.

## Outcome and limits

Neither a matching 31-AND circuit nor an exhaustive impossibility proof was obtained. The search is restricted to an explicitly described orthosymplectic product family and 19 sampled frames. Other 31-AND circuits, and other frames in that family, remain. The target calculation and competitor comparisons are exact finite computations with written justifications, not Lean proofs. Native core boolean and finite and local recovery ran with the supplied finite records; this run did not execute all components of the full Obelisk algorithm. No claim of a full native or kernel proof is made.

Reproduce with `TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1 python3.12 -B target.py`, followed by `rivals.py`, `verify.py` and `repair.py`. Core expected hashes are saved in native requests. No Lake build was run. Earlier studies were not edited.
