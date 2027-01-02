# D · The form can be fixed before the experiment

**Corollary 22.5.** On the self-dual alternative of [22.4](Station.md), each of the four anchor choices admits one predetermined alternating matrix $J$ in the real regular basis. No continuous form parameter remains. All inverse seed entries can then be computed **linearly** as $-J X^T J$.

Indeed both left anchors are signed permutations. Invariance $X^T J X=J$ for these two matrices is equivalent to commutation. Every element commuting with left multiplication is right multiplication, by evaluating it at $1$. The right basis matrices are signed permutations with squares $1,a,b,-ab$ times identity. Each is skew exactly when its square is negative identity. Hence in all split cases there is just one skew direction. Multiplying the form by a nonzero scalar does not affect its invariance.

In the Hamilton case the skew space consists of right multiplication by imaginary quaternions. Scale to a unit. An orthogonal change of basis by right multiplication by a unit commutes with both anchors and can rotate the form to the first skew basis element. Explicitly for imaginary units $u,v$ with $u\ne-v$, $u(u+v)=(u+v)v$ gives a conjugator after normalization. For opposite units compose through a perpendicular unit. Thus we can use the first skew label in every case. All active edges are reconstructed from the reads in tree gauge by products, inverses and signs. They preserve $J$ iff the reads do.

In the coordinates $L_p R_q$ of [C](Station.md), the adjoint $X^*=-J X^T J$ is diagonal with signs, by the signed multiplication table. For each of the 16 rigid nonanchor seeds, branching on $X^2=sI$ forces $X^*=sX$. We can set every coefficient of the opposite eigenvalue to zero. Here are the two eigenspace dimensions (positive, negative), after trace and anchor link conditions, and upper bounds on scalar inputs after choosing all 16 signs.

| Anchor squares | Right label | No link | Only first | Only second | Worst inputs |
|---|---:|---:|---:|---:|---:|
| + + | 3 | 5,10 | 4,4 | 4,4 | 622 |
| + − | 2 | 5,10 | 4,4 | 2,6 | 628 |
| − + | 1 | 5,10 | 2,6 | 4,4 | 624 |
| − − | 1 | 5,10 | 2,6 | 2,6 | 630 |

[Exact computation](alternating.py) checks the skew basis, adjoint signs and counts. The four [additional exports](alternating.log) retain all 698 input symbols to avoid enumerating up to $2^{16}$ refinements. They impose $X(-JX^TJ)=I$ on every seed and substitute the linear inverse in the entire recipe. [Evaluation](altcheck.log) checks each adjoint even on inputs violating symplecticity, then checks both decoding directions and all nonpivot residuals as for the unrestricted export.

This reduction depends on exact self-duality. In particular the conjugation to fix the alternating form is made once, at the common station. Applying independent conjugations to the individual observations could invalidate the entire test. Neither a short trace mismatch nor a failure of this branch excludes the other alternative.
