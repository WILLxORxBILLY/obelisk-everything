# Gate effects on a target-dependent rank

## Setup and invariant

Restrict a complete sign template with at least six Boolean variables to two disjoint triples. Give each of these triples its eight independent clause activation bits and set every other activation to zero. Let P and Q be the AND of the eight activation bits in each block. Because the two triples involve disjoint variables, the complete restricted formula is UNSAT exactly when U=P∨Q. Thus U=P+Q+PQ over F₂. All 16 activation bits remain free.

For any Boolean function h, let h₂ be its homogeneous degree-two algebraic-normal-form part. Its polar matrix is B(h₂), the alternating matrix with Bᵢⱼ equal to the coefficient of xᵢxⱼ. Define the target-dependent charge ρ(h)=rank B(h₂)/2. This is an integer. It survives any XOR-AND DAG with unrestricted fan-out and cancellation: if h is computed with s AND gates, then ρ(h)≤s.

To see this, induct over the gate list while treating inputs as degree-one polynomials in the Boolean quotient. For a gate ab, its degree-two part is a₀b₂+b₀a₂+a₁b₁, with linear parts a₁,b₁; the square terms in a₁b₁ are linear because xᵢ²=xᵢ. By induction the polar matrices of earlier quadratic parts belong to the linear span of one matrix per earlier gate. The polar matrix of the new contribution a₁b₁ has rank at most two. Thus the final polar matrix is a sum of at most s rank-two matrices, even when previous products are reused and terms cancel.

The same result applies after **any affine restriction**, because substituting affine forms into the circuit preserves the number of AND gates. Hence max over such restrictions of ρ(h restricted) is a valid lower bound. Its value is always at most n/2, however, because each polar matrix has n rows. That cap applies even when the target is the full SAT function.

## Exact test and competing lower bound

Fix six activation bits in each block to 1. On the remaining bits a,b,c,d, U=ab+cd+abcd. Its quadratic polar matrix has rank four, so every unrestricted shared-wire XOR-AND circuit requires at least two ANDs on this restriction. The script computes the algebraic normal form and matrix rank exactly.

On the full 16-bit slice, U=P+Q+PQ has algebraic degree 16. A circuit with s ANDs has degree at most s+1 even with sharing, so it needs at least 15 ANDs. The explicit shared circuit uses seven gates for P, seven for Q, and one for PQ. Therefore its multiplicative complexity is exactly 15. All 65,536 inputs are exhaustively checked. Core boolean separately checks 512 deterministic cases including edge cases, with a verified digest. Two independent blocks of t triples give a ρ lower bound t after the analogous restriction, while degree gives 8t−1 and a direct circuit attains 8t−1.

## What the continuation sees

Once P and Q already exist, the target U=P+Q+PQ takes one AND and free XORs. It is not in the affine span of the raw 16 coordinates, P and Q: at inputs where P=Q=0, the raw coordinates vary independently enough to force all linear coefficients and the constant to zero, whereas U is not identically zero. Equivalently, restricting each block to 0 or all-ones reduces the claim to OR(p,q), which is not affine. The final product therefore has exact additional cost one. Its new output can be reused arbitrarily. This example shows why the final gate can eliminate a large target degree deficit after the earlier gate costs have already been paid.

The rank ρ is a target-dependent invariant that accounts for total use of each gate in the quadratic component, rather than counting each direction it generates in W². It handles reuse and cancellation, but its n/2 cap makes it insufficient for superlinear lower bounds. The optimal remaining continuation cost would account for all future effects by definition, yet no tractable lower bound for it follows from this experiment.

## Native scope and reproducibility

Run `TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1 python3.12 -B experiment.py`. It replays core boolean using an expected SHA-256 and calls local recovery on a two-row collision with a one-bit repair. Recovery concerns that finite supplied collision, not all circuits. The algebraic gate argument and exact degree argument are written deductions, not Lean proofs. This run did not execute all 84 local tools or formalize the statements in Lean. All work was contained in this folder, and no build was run.
