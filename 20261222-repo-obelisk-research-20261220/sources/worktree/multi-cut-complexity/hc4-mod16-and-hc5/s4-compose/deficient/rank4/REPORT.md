# Sharp raw rank-four bound

For any odd-weight 32-input, 31-AND circuit with raw rank four in the first three gates, the raw profile rank is **at most 12**. This improves the previous bound of 13 and is attained even when the centered pair matrix is exactly H₃₀(S₄). It does not imply that the displayed rival computes S₄.

## Proof and fibre refinement

Use GF(2) parity and the formal accepting-execution model of [the preceding study](../../fifth-joint/REPORT.md). The 62 operand rows are invertible. Hence the first six are independent, and by the rank-four assumption they span exactly the four raw directions x and the first two formal product coordinates. Thus r₁ and r₂ have zero exterior coefficients, leaving only the third insertion row. Each exterior profile therefore belongs to the span of at most six columns of C. The six selected operands add at most six columns. This proves 12 for any raw embedding.

More explicitly, choose x as four coordinates of a linear change of basis. Write W for span(1,x₁,x₂,x₃,x₄,y₁,y₂) on the 16 cells, where y are actual product values. The third product y₃ also depends only on x. Write p, S and Q for conditional parity, XOR of raw vectors and sum of raw outer products over accepting inputs in each cell. Then for W-valued L,M and W-valued matrices B,C,

    p ∈ y₃ + W,
    S = pL + M,
    Q = p(LLᵀ+C) + LMᵀ + MLᵀ + B.

Indeed, after fixing x and evaluating the first two products, change the 56 remaining formal variables (the other 28 inputs and products 3 through 30) to the 56 exterior operands. The change is invertible by block triangularity, and its offset belongs to W. Temporarily omit the third product constraint. The remaining acceptance polynomial in these 56 coordinates is the product of one quadratic plus an affine tail per exterior gate. Each tail has fixed slopes and W-valued constant. Its conditional parity sum is 1 by the top coefficient. Distinct-gate operand moments are independent of the constants by the same determinant argument. Every moment of order at most three is W-valued, since a repeated wire reduces by idempotence, and a same-gate pair can be replaced on the accepted graph by one plus its affine tail. At order three the constant in that substitution only multiplies a singleton mean, which is independent of x.

Center the exterior coordinates h by these constant singleton means. In this chart raw inputs are L+Rh for a constant matrix R, and restoring the gate-3 constraint multiplies the weight by y₃+w+α·h, with w in W. Summing gives p=y₃+w. First and second moments now give the displayed formulas, with M from the centered second moments against α and B from the centered third moments against α.

For any minimal dependency among the W evaluation rows supported on one p-fibre, the number q of cells is 4, 6 or 8. At least one exists because one fibre has size ≥8 and W has dimension at most seven. At p=1 the sum of Q+SSᵀ along it equals the sum of MMᵀ and has rank ≤q−2. At p=0 the sum of Q is the sum of LSᵀ+SLᵀ and has rank ≤2(q−2), vanishing bilinearly on the common orthogonal complement of the S vectors in the dependency. These bounds use that each coordinate row of L and M is perpendicular to the q-dimensional all-ones vector, which is itself in its own perpendicular space. This test is stronger than rank alone in the sense that it imposes additional equations.

## Attainment and collision

[sharp.json](sharp.json) gives a degree-14 factor from [tight.py](tight.py), trial 953 with seed 42. Its mass is 8,205. XOR-shifting by 3860 centers its inputs. Multiply by nine disjoint factors 1+(1+x)(1+y), each centered with mass three. This yields 13+9+9=31 ANDs and odd mass 161,499,015. The profile X is extended by zero columns because all new means vanish. Its pair matrix is block diagonal with the centered 14-bit matrix and nine hyperbolic pairs. All are nonsingular. Symplectic basis reduction gives L with L H₀ Lᵀ=H₃₀(S₄). Feeding L⁻¹ z into this product therefore gives the exact desired matrix and preserves both the first-three raw rank and the entire profile rank.

[circuit32.json](circuit32.json) contains the compiled gates, matrices and pinned 256-input native check. [compile32.py](compile32.py) independently evaluates the first factor on all 16,384 points and compares the actual selected test profiles. [circuit32Twin.json](circuit32Twin.json) has the same pair matrix, odd mass and zero raw means, but rank 11. On this two-circuit domain, the observation consisting of the top three layers and first-three raw rank fails to predict whether profile rank 12 is attained. At least one binary reading is necessary and the bit indicating rank 12 suffices. [repair.json](repair.json) contains the native and local checks. A later observer requiring different targets may need a richer record.

Run `bash core.sh` here for the exact checks. [Probe.lean](Probe.lean) checks the main packed truth word and its projected moments, transported pair matrix and profile, rank reductions on the literal lists, a same-gate identity and the finite collision argument. The twin truth-table extraction is checked in Python. The general theorem, validity of the packed representation and elimination method, and transport from the original target file remain written deductions or executable checks. No Lake command was used.
