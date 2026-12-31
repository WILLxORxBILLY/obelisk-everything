# 62a · The obstruction survives exact matrix pairs

[Report 62, normalization and positive blocks](README.md) · [Coefficient family](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/wall/free.py) · [Traceless square convention](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/SEVEN.md) · [Positive-level expansion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/forcedcheck.py)

**Theorem.** For every $0\le\kappa\le39/500$, the eight-column family with the six positive block conditions of Report 62 cannot minorize the price at the W value even on **actual pairs of nonsingular unequal-cell matrices**. The obstruction uses two spectral types, six positive product spectra and at most ten unordered matrix pairs. Every column, including the signed inner product multiplying R, is evaluated on the same pair as the price. At $7/172$ at least one pair violates the required inequality by more than $363/10000$ in trace-two units, or $363/160000$ in trace-one units.

Thus perfect spectral bounds, improved exterior-cube bounds and exact coupling of the R column to the product spectrum still cannot close this proof. This result applies to the specific coefficient family and positivity test of Report 62. It does not cover arbitrary degree-three expressions or certify a cheaper population.

## 1. A rotation identity

Let $X$ be diagonal and $Y=U\operatorname{diag}(y)U^T$ with U a permutation followed by Givens rotations on distinct edges of a forest. Write $z_e$ for the squared sine of the rotation on edge e. For every k, $e_k(XY)$ equals the mean of $e_k(X\operatorname{diag}(y'))$ when the initial permutation of y is followed, in order, by independent swaps of the selected edges with probabilities $z_e$. In particular this expression is affine in each $z_e$ separately.

To see this, take the trace on the kth exterior power. Its summands are the products $x_A y_B\det(U_{A,B})^2$ over k-subsets. In the exterior basis a rotation fixes a subset containing both endpoints or neither, and otherwise it may keep or exchange the endpoint. For a fixed start and finish, the symmetric difference of those subsets after the initial permutation fixes the parity boundary of the traversed edges. A forest has no nonempty edge set with empty parity boundary, by taking a leaf. So at most one path occurs in each minor. Squaring therefore multiplies the transition probabilities exactly, including the unit probability of keeping both endpoints. This proves the identity. For a trace against two diagonal marks transported by the same U, use $k=1$. Random swaps in this argument evaluate the polynomial of a **single deterministic orientation**.

## 2. Realizing the rows and the signed mark

Use [actual.json](actual.json). The two types are $(a,f)=(63/25,.75999999),(93/20,2/25)$, with $m=(a-1+2f)/4$ and $n=(a-1-2f)/4$. In order take the positive m and n roots, then the negative m and n roots, of $y^2-y-m$ and $y^2-y-n$. In particular
$$
 E_X=(X-I/2)^2-aI/4=(f/2)D,\qquad D=\operatorname{diag}(1,-1,1,-1).
$$
For a second type $(b,g)$ with orientation U, the R column is $fg\rho$, where $\rho=\operatorname{tr}(DUDU^T)/4$.

In the notation of Report 62, all rows have $s=t$. Their target characteristic polynomial is
$$
 (y^2-(s/2+x)y+p)(y^2-(s/2-x)y+q).
$$
The readers verify four strictly positive roots, counting multiplicity, and the correct determinant. Row 3 is obtained by $Y=X$ since squaring the roots of $y^2-y-m$ gives sum $1+2m$ and product $m^2$, and likewise for n. For each other row take the permutation, three ordered edges and center c in [tree.py](tree.py). The permuted vector at position i has index given by the ith digit. Center entries are in units of $10^{-10}$, with radius $10^{-8}$ in each direction. All nine boxes lie in $(0,1)^3$.

Let F be the first three elementary functions from §1 minus their targets. Each box has a nonsingular rational matrix B such that $z-BF(z)$ maps the box into itself. In fact all eight corners are sent within $34\cdot10^{-11}$ of the center in sup norm. This suffices by separate affinity, since each value is the multilinear interpolation of the corner values. Brouwer's theorem gives a zero of F. The matrix B is chosen as the inverse of an approximate Jacobian. Nothing is assumed about the accuracy of this choice. The first reader encloses the eigenvalue radicals between adjacent rationals on mesh $10^{-25}$ by integer square roots. All subsequent bounds use exact rational arithmetic. This proves attainment of the entire product spectrum at each chosen orientation.

The following enclosures hold throughout those boxes by the same interpolation, as verified in [tree.log](tree.log). Endpoints are in millionths of $\rho$.

| Row | Types | First orientation | Second orientation |
|---:|---:|---:|---:|
| 1 | 00 | [−693340, −693339] | [677556, 677557] |
| 2 | 00 | [999999, 1000000] | same |
| 3 | 00 | [1000000, 1000000] | same |
| 4 | 01 | [−834446, −834445] | [814693, 814694] |
| 5 | 01 | [−838403, −838402] | [818895, 818896] |
| 6 | 11 | [−1195, −1194] | [999996, 999997] |

For each type pair ij, sum the first-orientation R columns with their positive dual weights. Repeat for the second orientations. Their two totals strictly bracket the specified $Y_{EE}^{ij}$, with margin greater than $1/5000$ on both sides. Consequently one convex mixing fraction per type pair gives that dual entry exactly. Each other column and the price remain unchanged since the two matrix products have the same characteristic polynomial and positive spectrum. These mixtures are weights on inequalities. They require no external source of randomness in the variational problem.

## 3. Contradiction and scope

Apply Report 62 §3, replacing the absolute R estimate by the equality just proved. All dual matrices are positive definite, so any coefficients satisfying the six positive block conditions give a nonnegative weighted sum after shifting the constant by the W price. The exact normalized right side is affine with positive slope and a unique zero in $(.0782127918,.0782127919)$. Both positions of the mixed block count. The normalized value is below $-2/10000$ at $39/500$ and below $-363/10000$ at $7/172$. This proves the claim.

The two-type weight matrix is **positive definite**. Under two independent draws from one law the corresponding matrix would have rank one. In particular these matrix pairs, even after normalization, do not themselves give an independently sampled law. The price obstruction and the actual phase boundary are different questions.

## 4. Independent replay

Run from this directory in Python 3.10+ with SymPy, with assertions enabled.

~~~sh
python3 -B tree.py
python3 -B tree_replay.py
~~~

[Second reader](tree_replay.py) · [Log](tree_replay.log). This reader checks the dual again in the source coordinates using the second reconstruction of Report 62. It shares the box data with the first reader. At all 72 corners it multiplies rotation matrices directly and evaluates characteristic polynomials. Each radical is truncated down on mesh $1/L$ for $L=10^{32}$, with rational square checks on both endpoints.

Here is a uniform error bound in operator norm. Each truncated rotation is a contraction and differs from the exact one by at most $2/L$, hence U has error at most $6/L$. Both diagonal factors have norm at most 2 and error at most $1/(2L)$. Telescoping gives product error at most $50/L$, with both product norms at most 4. Taking exterior traces costs at most $\binom4k k4^{k-1}$ by restricting tensor powers and telescoping once more. For $\rho$ the error is at most $12/L$. The reader uses the larger allowance $10^7/L$ for all four quantities.

It preconditions the three nonconstant coefficient residuals of degrees 3, 2 and 1 in y by the inverse of the three edge secants at one corner. After the error allowance each component is below $-1/3$ on its low face and above $1/3$ on its high face. The 216 corner checks suffice by separate affinity. Poincaré–Miranda now supplies a zero independently of the first reader's self-map. Both readers also check the diagonal row and the three aggregate signed brackets.
