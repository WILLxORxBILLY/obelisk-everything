# Eight-variable feedback benchmark

This is a finite analogue of the unrestricted 32-input, 31-AND question. It does not decide that question.

Let H₈=J₈+I₈ over F₂, with J the all-ones matrix. It is alternating, symmetric, invertible and satisfies H₈²=I. Its rows have weight seven. Moreover rank(H₈+I₈)=rank(J₈)=1. The actual S₄ pair matrix H₃₂ satisfies rank(H₃₂+I₃₂)=16, verified from `../s4-top-four/target.json` by binary elimination.

## The orthonormal-frame distinction

If H=K J_pair Kᵀ, where K is an orthogonal 2q×2q matrix and J_pair is the block diagonal matrix with q swap blocks, then

    rank(H+I)=rank(J_pair+I)=q.

Each 2×2 block J+I has rank one. Thus H₈ cannot arise from an **orthonormal** four-pair frame. This statement does not rule out a general affine pair-product circuit with a non-orthogonal frame. It is important when interpreting the screenshot's description of an eight-variable “orthosymplectic” benchmark.

`canonical.py` constructs a general invertible, non-orthogonal frame by alternating-form elimination. It compiles four pair products and their OR using exactly seven AND gates, and applies affine constants so the degree-seven layer vanishes. Its exhaustive eight-bit truth table has degree-eight coefficient one, degree-seven layer zero, and **exactly H₈** as its degree-six omission matrix. Core boolean verifies all 256 rows and replays its expected SHA-256. The explicit linear forms, shift and all degree-five omission triples are in `canonical.json`.

The constructed circuit does not have zero cubic pair-incidence: 24 of the 28 coordinate pairs have odd incidence. In particular pair {0,2} has odd incidence. As an explicitly supplied two-object record, core finite, local recovery and orthogonal_panel verify that one bit distinguishing that pair's incidence is necessary and sufficient. This is a repair for this finite comparison, not a theorem about all seven-AND circuits.

## Exact local feedback perturbations

For each pair-product gate after the first, `perturb2.py` XORs any one previously computed pair product into the left operand, the right operand or both. This gives 18 explicit modifications, each retaining seven ANDs and arbitrary fan-out of the reused gate. Every one produces exactly the original 256-bit truth table. The reason is the Boolean identity

    p ∨ ((a ⊕ p r) ∧ (b ⊕ p s)) = p ∨ (a ∧ b).

For p=0 both sides reduce to a∧b; for p=1 both are 1. Earlier pair products are already included in the final OR, so this identity applies even if they are reused in later operands. `Probe.lean` kernel-checks the identity for all five Boolean arguments using finite cases. Its log reports no axioms for the new theorem. This explains the 18 unchanged functions; it does not cover arbitrary feedback changes.

## Random unrestricted control

`search.py` samples 200,000 seven-AND shared XOR-AND DAGs with a seeded generator and a free affine output. It represents all 256 input values exactly as bits of a Python integer. Every full-degree output is translated to eliminate its degree-seven layer. Among the sample, 16,823 have full degree; 4,442 of those have full-rank degree-six omission matrices; none of those matrices square to I. No result is inferred about untested circuits. The generator and exact counts are saved in `search.json`.

## Remaining question

These results do not rule out an unrestricted seven-AND circuit whose normalized omission layers satisfy H₈=J₈+I₈ and the desired cubic pair and vertex incidence conditions. They do not establish a 32-input lower bound or a mod-16 contradiction for S₄. The identity in `Probe.lean` is kernel-checked, while the rank argument and affine elimination are written deductions backed by exact computations. Core boolean and finite, local recovery and orthogonal_panel were used; the full native Obelisk workflow was not completed.

To reproduce, run `search.py`, `canonical.py`, `perturb2.py`, and `repair.py` with `TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1 python3.12 -B`, and check `Probe.lean` with the read-only Lean 4.36.0 cache. No Lake build was run. Earlier receipts were checked after the work.
