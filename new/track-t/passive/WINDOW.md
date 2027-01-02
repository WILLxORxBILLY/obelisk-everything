# Every n consecutive positive blocks are independent at powers of two

**Rational theorem.** Fix n=2^a≥4 and K=n−1. On the unaltered g=0 host, for **any** integer s≥1,

    rank [Y C^s ; … ; Y C^(s+K)] = nK = f.

This includes orders 2,…,n+1 of the target stack. At each positive order retain the first K bins. The only omitted tests are their conserved sums. Below we construct a rational square restriction of this actual high block with determinant valuation exactly

    (a+1)(n/2−1) + 6.

Thus at least one ordinary maximal minor of the high block has no greater valuation. The new step uses a slow exterior direction to complete the first variation of [FOLD](FOLD.md). No additional measurements or changes of generator enter. The proof uses the computer-assisted stencil theorem from MIRROR.

## 1. The absent functional

Use the coordinates of FOLD. For any binary high record let ℓ denote the coefficient of X in the mismatch of §2. It kills ordinary binary fast records and **all** first divided corrections by (4) and the degree bound. To evaluate it on a first-block impulse (w,0,…,0) with sum zero, choose radial sums w at the initial time and zero afterwards by the pooled recursion. The initial depth required on row i is then

    w_i Q_i(X)/P_i(X)   mod X^n.

Indeed at a node λ the unit depth is λQ_i(X)/(λ+X). The interpolation polynomial for λ/(λ+X) is (λ+X P_i(λ)/P_i(X))/(λ+X), evaluated here by extracting its constant coefficient in λ. The radial sum already supplies w. Thus

    ℓ(w,0,…) = τ w,      τ_i = Q'_{K−i}(0).

The path recurrence gives τ=(0,1,1,0) repeated since 4 divides n.

## 2. The missing bit is present in the host

On the slow exterior space write 8L for the generator in its pooled reading coordinates. It is integral after division by eight by [PRIMES §2](PRIMES.md), also for multiples of four. On this space a state with initial reading e₀ supplies high orders starting at two which after division by 64 reduce to (L²e₀,0,…,0). For clarity, [MIRROR §3](MIRROR.md) gives L modulo two on successive groups of eight as the binary reduction of the following rows

    30000000
    33320000
    21310000
    00232000
    00023200
    00001312
    00002333
    00000003

using the leading four by four with final diagonal 1 for n=4. Multiplication gives τL=(1,0,0,1) repeated and τL²=τL. Hence **ℓ=1** on this impulse. This is independent of all f−1 fast columns already obtained in residue after division. In particular it would be incorrect to discard the slow block simply because its curvature is divisible by 64.

## 3. A rational determinant witness

Here are explicit instructions requiring no irrational state coordinates. Write A for the f retained high rows at s=2. Take the ordinary off-diagonal coordinate columns, apply C^(a+2) and denote this N by f matrix by Z. Modulo 2^(a+2) their slow parts vanish by contraction. Their fast projections form an integral basis since the off-diagonal columns complement the slow space in residue and the shift is invertible on the fast space. Thus the unit column elimination and first division of AZ are exactly the ones proved in FOLD, up to integral changes of basis.

Keep f−m unit columns and complete the m unselected ones by subtracting their pivot contributions through modulus 4n, lifting those coefficients to integers. From these keep m−1 whose high images divided by 2n are independent modulo the unit columns. Such a selection exists by FOLD. Call the corresponding **undivided** f−1 rational state columns V.

For the last column use the ordinary density e at the exterior origin and the integer path polynomials Q₀=1, Q₁=T+1, Q_{i+1}=TQ_i+Q_{i−1}. Put

    z = (∏_{i=1}^K Q_i(C))^7 e.

On the fast space the product is zero in residue by the path decomposition. On the slow space it is the identity in residue. The origin is already slow in residue (the exterior row there has no off-diagonal depth cell). The slow component of z therefore has initial reading congruent to e₀, and the fast component is divisible by 128. Thus Az/64 realizes exactly the impulse of §2 in residue. The determinant of A[V,z] after the stated column divisions is odd. The valuation follows by restoring the divisions. The ordinary minor bound follows by the determinant expansion since all columns of [V,z] are integral at two.

The powers on the right specify test vectors in an algebraic rank proof. The observation window on each such vector is unchanged. Since C is similar over the reals to a symmetric matrix by the positive-volume scaling, every C^s with s≥1 has the same image. The rank assertion follows for every indicated starting order.

## 4. Exactly what this leaves

Let D consist of the n initial and K first derivative readings. Let W=[V,z]. Choose 2n ordinary coordinate columns J completing W to a rational basis. The order-(n+1) kernel is isomorphic to the kernel of the **rational** matrix

    D (J − W (A W)⁻¹ A J),         size (2n−1) by 2n.

Indeed the parenthesized columns give an explicit basis of ker A. The line requires full row rank here. This is a reduction to value and slope on exactly silent high records. The high determinant alone gives no such conclusion. In particular a dependence involving order zero or one could still exist. This resolves the consecutive positive window at powers of two only. It leaves the general odd composite residual and the full staircase open.

## 5. Independent replay

Run `python fold.py` then `python check_window.py` from this directory. The former computes the polynomial last column at modulus 128. The latter builds the whole high block directly from v6 volumes and links for the single n=16 illustration. It takes ordinary unit pivot columns, then the seven corrected fast inputs stored modulo 64 (integer representatives suffice) and the last column modulo 128. Their 240 by 240 determinant has valuation **41**, from 232 units, seven factors of valuation five and one of valuation six. These are factors of that restriction only. The full rectangular map can have cheaper minors. The selected off-diagonal inputs can be replaced by any unit basis with the same binary image for this comparison. The [interactive view](fold.html) includes the eighth fast direction even though the [plate](fold.pdf) omits it for the square restriction. Generate both with `python fold_plate.py`, then run `python test_fold.py` with Chromium and Playwright.

The second part of fold.obl combines the c₁₂, c₁₀ and c₁₄ fast bits and the slow bit. It checks that the first test reads the slow bit, the first three tests leave a collision, and the final test separates those cases. Fold.lean also evaluates the first component of the dual impulse on the full eight-site stencil. These checks do not certify the upstream stencil derivation, which uses MIRROR. Binary column divisions are arithmetic normalizations, with no interpretation as a real noise gain.
