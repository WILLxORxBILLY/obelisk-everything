# A common radical survives every linked rank-six example

We used the original S₄ and the 566 rank-six prefixes passing the linked product equations in the [prior study](../../fifth-joint/REPORT.md). Each row uses its saved directed table. All have connected support. For every basis element λ of the common left kernel of C and Z, set Aλ(i,j)=E[ℓλ zᵢ zⱼ]. Stack X and every Aλ **without restricting the 32 raw coordinates**.

| Rank of this stack | 16 | 18 | 20 | 21 | 22 |
|---|---:|---:|---:|---:|---:|
| Prefixes | 1 | 15 | 8 | 205 | 337 |

Thus all 566 admit at least ten common radical directions even in the full space, yet the earlier second-order test excludes all 566. The implication from existence of a radical to realizability fails. A more specific test that recovers the subspaces when [C Z] has rank 22 is outside this sample. The census is over saved examples, never over all embeddings.

## An exact collision on the nonlinear example

Use gates z₀z₇, z₉z₁₄, (z₁₈+z₀z₇)z₂₁. The packed table is [[3,3,3],[3,3,2],[3,3,3]] with diagonal 3 a placeholder. Ranks of X, Z, C, [C Z] are 6, 2, 16, 16. There are ten independent λ and the combined stack has rank 22. Its common kernel is the ten-row list K in [cert.json](cert.json).

Replace the Boolean target by its XOR with the indicator of the linear 4-face with basis masks [1,512,2566914048,199682]. Its last two directions miss all six local coordinates. Consequently all local functions and their first raw profiles are unchanged. The same Z, X, D and λ remain usable. The full ten-dimensional common kernel stays *identical*, checked by elimination, although the fourth basis matrix changes. The bit E[(z₀+z₇)(z₉+z₁₄) z₁₆ z₂₄] flips from 1 to 0. On this two-target domain at least one auxiliary bit is necessary for that observation, and reading the bit suffices. Both targets fail the complete earlier two-border test. No circuit is asserted here.

[certify.py](certify.py) checked all 64 × 42 × 42 entries of the lifted moment array against independent black/white evaluation. For each monomial mask every white vertex must have some edge absent from both the fixed mask and the selected black witnesses. Otherwise the two choices for that white witness cancel. The remaining white witnesses are forced. This gives the parity by counting admissible black subsets, with 22,528 distinct monomials queried. Native Boolean evaluation of the 16-point detector was replayed with SHA-256 d817d8876061b6f59cec926fb8e58f7bf63e2f6c02ff6cfc0113237faefcb9ad. The Boolean and recovery receipts are included in cert.json.

## Strengthening the joint rank inequality

Let J=K+F with F totally isotropic for each symmetric bilinear form Rᵢ. Here K denotes the subspace of local corrections of the earlier lift, separate from the raw kernel above. Stack all Rᵢ(J,J) vertically to form G, stack Rᵢ(K,J) vertically to form V and concatenate those local blocks horizontally to form H. Then

    rank G ≤ rank V + rank H.

Indeed all rows are sums of rows contributed by K and F. Those contributed by K span rank V. The F rows vanish on F so restriction to K is injective on their joint span. By symmetry, the transposes of these restrictions lie in the column span of H. This proves the inequality for any basis of the λ space, and the three ranks are invariant under changing that basis. [joined.py](joined.py) found strict violations in all 566 examples, including (18,0,0) for the nonlinear example above.

The stacked inequality is strictly stronger on unrestricted bilinear data than the complete list of individual rank inequalities. On J=GF(2)⁵ with K the first two coordinates, use the following symmetric alternating matrices as packed rows.

    A = [24,12,18,3,5]
    B₀ = [12,0,1,1,0]
    B₁ = [20,20,3,0,3]

For both choices the three pairs of ranks (full, local) for A, B, A+B are (4,2), (2,1), (4,2). Both V and H have rank 2. For B₀ the full stack rank is 5, ruling out a common isotropic complement. For B₁ it is 4, and span(4,8,19) is such a complement. The record consisting of all single-form ranks therefore loses the target of simultaneous feasibility. A single Boolean test for full stack rank 4 is an optimal repair on these two instances. This abstract pair is not claimed to arise from S₄. [gap.json](gap.json) stores the native finite recovery receipt and local confirmation.

## Verification

[Probe.lean](Probe.lean) checks the literal rank outputs, the 64 complement choices (two free bits for each lift of the last three basis directions), the collision and decoder, the future observation, and the reduced 22-row stacks against the common ten-row kernel. [lean.log](lean.log) shows only permitted standard axioms. The general stacked inequality is a written proof. Extraction and row reduction of the raw stacks, correctness of elimination as a rank algorithm and census coverage are executable checks. Shared prior replays are in the enclosing folder, including the controls, linked ledger and original determinant fixtures. Run bash reproduce.sh from this folder to recompute the new checks.
