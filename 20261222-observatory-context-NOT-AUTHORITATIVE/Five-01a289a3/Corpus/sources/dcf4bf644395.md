# The price of erasing an interaction

The [bioelectricity exchange](codex://threads/01a26d60-a6d5-79f0-8a2f-cf87da16b292) L1255 reported the three-by-three correction formula below. Here is an independent proof by oscillation and an extension to unequal uncertainty bounds. The example is synthetic. The proof requires no biological assumption.

## The same subtraction in two settings

For any table F indexed from zero write Kᵢⱼ = Fᵢⱼ − Fᵢ₀ − F₀ⱼ + F₀₀ for positive i,j. Changes of the form uᵢ+vⱼ disappear. Conversely K=0 implies precisely such a representation, by rearranging that identity. Thus K records the whole table up to independent row and column offsets.

In the binary field subtraction is XOR. This is the four-corner comparison of [changes in distinguishability](codex://threads/01a26759-4efe-76b1-b0b8-2292d8568d7c) L6890. Symmetry and a zero diagonal make the binary change pairing alternating. In a rectangular real measurement table neither feature is automatic. Over either field, rank K is the least number of product terms wᵢsⱼ required in addition to the offsets. Each term contributes at most rank one after subtraction. A rank factorization of K, extended by zero on the anchor row and column, attains the bound.

## An exact formula with unequal uncertainties

Let F be m by n over the reals, m ≥ n ≥ 2. Give each raw cell a positive uncertainty scale Wᵢⱼ. Let ε be the smallest number such that corrections |Eᵢⱼ| ≤ ε Wᵢⱼ can lower the anchored rank to at most n−2. This tests loss of full column rank after taking contrasts. Only for n=3 is the target rank one.

    ε = min                     max     |(Fᵢ − Fₖ)x| / Σⱼ (Wᵢⱼ + Wₖⱼ)|xⱼ|.
        Σxⱼ=0, ‖x‖₁=1            i<k

Here Fᵢ is a row. The rank condition is equivalent to (F+E)x being constant across rows for some nonzero zero-sum x. Indeed eliminating x₀ by the zero-sum condition gives the anchored null-vector equation. Scale x to unit ℓ₁ norm. Row i can shift Fᵢx by any amount in the interval of radius εΣⱼWᵢⱼ|xⱼ|. To realize a desired amount d, use Eᵢⱼ = d Wᵢⱼ sign(xⱼ) / Σₖ Wᵢₖ|xₖ|. Since the rows can be corrected independently, their intervals need a common point. For real intervals this is equivalent to pairwise intersection, yielding the formula. Compactness and positive weights give attainment. Correlated or asymmetric errors require their own feasible set.

For equal unit scales the formula reduces to half the minimum oscillation, where osc(y)=max y−min y. A minimizing correction sends all entries of Fx to the midpoint of its range.

## Why the three-by-three answer has a four

Let K have rows (p,q) and (r,s), let D=ps−qr, and let M be the largest absolute mixed difference over all pairs of rows and columns of F. If D=0, the required correction is zero. Otherwise write x=(−u−v,u,v). The two components of z=K(u,v) are the last two entries of Fx minus its first entry. The condition osc(Fx) ≤ 1 is therefore

    |z₁| ≤ 1,   |z₂| ≤ 1,   |z₁−z₂| ≤ 1.

This hexagon has vertices ±(1,0), ±(0,1), ±(1,1). A convex norm reaches its maximum there at a vertex. At the three positive representatives, D(u,v) is respectively (s,−r), (−q,p), (s−q,p−r). Because ‖x‖₁ = 2 max(|u|,|v|,|u+v|), the nine quantities entering this maximum are exactly the nine absolute mixed differences divided by |D|. Consequently max ‖x‖₁ subject to osc(Fx) ≤ 1 is 2M/|D|. Homogeneity gives

    ε = |D| / (4M).

The result concerns simultaneous correction of all nine raw cells. The rank-one fit is a model condition. This radius by itself does not establish experimental truth, statistical significance or prospective predictive accuracy.

## Worked example

    F = [4   7   8]        K = [1  0]
        [6  10  10]            [0  1]
        [9  12  14]

Here D=1, M=2. With all nine cells adjustable, ε=1/8. Add 1/8 times the sign matrix below. The resulting anchored matrix has rank one.

    [−1   1   1]          K′ = [ 1/2  −1/2]
    [ 1  −1  −1]               [−1/2   1/2]
    [ 1  −1  −1]

If the anchor row and column are fixed, only the four entries of K can move. A bound δ<1/2 leaves the product of diagonal entries at least (1−δ)², larger than the maximum off-diagonal product δ². At δ=1/2 setting all four entries to 1/2 works. The correct radius in that experiment is 1/2, four times as large.

Run **python3 -B contrast.py**. The [checker](contrast.py) uses exact rational arithmetic on 625 synthetic tables. For all 496 nonsingular cases it constructs a rank-one correction and checks all 253,952 uncertainty corners. The determinant is affine in each raw cell because each induces a rank-one change of K. Corner signs certify the entire box by multilinear interpolation. Strictly inside the box all interpolation weights are positive, so the nonzero center sign cannot disappear sooner. The anchored example is checked separately.
