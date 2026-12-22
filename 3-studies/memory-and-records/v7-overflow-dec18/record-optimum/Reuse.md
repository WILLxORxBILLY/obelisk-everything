# Cost of a future product question

Use the [eight-position experiment](README.md) at t=1/5. For d=2,4,6,8 let C_d be the average sign bias available at distance d. Average uniformly over inputs and shifts. The reader may even be told the input pair and phase convention after storage. Thus these quantities upper-bound the respective average aligned entries for more restricted delayed readers. Write P_d=binom(8,d) C_d. A relative sign between two basis inputs is the observable being tested, rather than a request to enact a gate.

Let s* be the root from the [exact law](Proof.md), about 0.11034235985654. For s between s* and 0.111 put

    a = 1−7s,    b = 2s,    c = 1−3s,
    λ(s) = s (√(5/(ac))−2)/(1−2s),
    H(s) = Σ_j T_j / z_j(s) − 1,

where z₀=z₈=a, z₂=z₆=s, z₄=c/5 and odd prices are 1/8. Here b is a group sum, distinct from the lower-noise parameter in the exact law. Every encoder satisfies

    P₂ + λ(s) (P₄+P₆+P₈) ≤ H(s).                            (2)

In particular λ(s*)=0.52819492643… . It is the **largest possible coefficient** with the exact intercept H(s*). In visibility units one unit of mean weight-four contrast costs at least 70λ(s*)/28 = 1.3204873160… units of pair contrast. A single weight-four shift with common visibility v costs at least λ(s*)v/28 in mean pair contrast. The sharpness claim below concerns the all-weight-four average, not a single prescribed shift.

## Upper bound

For any branch the sign bias on a pair is at most the product of the stacked Kraus lengths. This follows by duality against an arbitrary binary contraction on the branch, with the relative phase absorbed into the matrix entry. Use the row representation in [Proof](Proof.md). Replace B there by the matrix with entries one at distance zero or two and λ at larger even distances. Sorting still applies as 0<λ<1. Odd supports satisfy the complete-graph bound. Four even sorted cliques satisfy their original inequalities.

The two additional equality supports are complements up to relabeling. One is

    {0,3,5,15,23,39,71,135}.

The three weight groups have sizes 1,2,5. All pairs are adjacent except those between the first and last group, which are at distance four. Denote amplitude sums by x,y,z in that order. Within-group Cauchy–Schwarz reduces the required inequality to

    (x+y+z)² − 2(1−λ)xz ≤ x²/a + y²/b + z²/c.

Write k=1/(1−b), D=1/a−k and L=√(5c/a). Then 1/c−k=D/L² and λ=D/L−b k. The slack is exactly

    (1−b)/b · (y−b(x+z)/(1−b))² + D · (x−z/L)².

Thus the support is tight for uniform amplitudes within each group and sums proportional to (1,R,L), R=b(1+L)/(1−b). The scalar implication is checked in [Price.lean](Price.lean).

For the remaining 587 supports [cost.py](cost.py) certifies strict positivity by integer elimination. It subdivides [0.11034,0.111] into twelve intervals. On each, replace every diagonal 1/z_j by its smallest value rounded down to a multiple of 10⁻⁹ and every λ by its largest value rounded up. The z_j are affine and λ increases there, as both positive factors in its formula increase. Integer square roots give outward bounds. This comparison is on nonnegative vectors, as required. Every resulting matrix after subtracting the weighted adjacency including identity has positive leading principal determinants. Fraction-free elimination computes those determinants exactly. This completes (2).

## Why this is the sharp cost, including the curved part

Put a single mixed row at the displayed support with group sums (1,R,L). Its squared layer totals are

    p₀=1,   p₂=R²/2,   p₄=L²/5,   p₆=p₈=0,

and p is zero on odd weights. Write D_s(U) for the derivative in [Proof](Proof.md) with masses U replacing T, **holding U fixed**. Assign the mixed row squared scale

    v = D_s(T) / D_s(p).

The residual T−v p now has zero derivative at s. Fill it with the four original even clique types using the mass equations, and keep the odd construction unchanged. This is legitimate because the cap on s is inactive here and all coefficients are nonnegative. In detail, [cost.py](cost.py) checks on the whole interval that D_s(p)>0, v≥0 for s≥s*, and T₀−v and T₄−v p₄ are positive. For the left interior clique check

    T₂/s² − 7T₀/a² > 0,       7/a² − p₂/s² > 0.

Adding v times the second expression to the first gives the residual inequality. The right interior clique keeps its positive coefficient. All these checks use monotone bounds on L,R, the individual denominators and D_s(T). No evaluation of the derivative of p is used.

Symmetrize the resulting instrument. Each surviving pair can be read by its own matched swap. The mixed row alone supplies every nonzero longer-distance term, and these all have distance four. Thus **the upper bound is attained** at

    C₄(s) = 2vL/70,   C₂(s) = [H(s)−2λ(s)vL]/28,   C₆=C₈=0.

The formula is an exact parametrization by supporting lines. For a required C₄ at that point, (2) excludes any larger C₂ even if longer questions are dropped. The curve is continuous from zero and reaches beyond 1/2000 at s=0.111. Consequently it solves at least the entire interval 0≤C₄≤1/2000. For s>s*, strict convexity of H gives v>0. The ratio [H(s*)−P₂(s)]/P₄(s) is at least λ(s*) by (2) at s*, and at most λ(s) by attainment and H(s)≥H(s*). Taking s down to s* proves sharpness without differentiating an optimized value.

## Imperfect instruments

With average basis guessing failure δ delete all but the eight largest input probabilities in each flag. The normalized total deleted mass is at most δ by the POVM trace bound in [Instrument](../record-future/Instrument.md). Each distance average loses at most 2√δ in the row upper bound by Cauchy–Schwarz. Since the prices 1/z_j−1 are nonnegative, the retained diagonal budget cannot increase. Therefore add

    2√δ (28 + 99 λ)

to the right of (2), where 99=70+28+1. When testing just distances two and four, 70 may replace 99 by dropping the other terms before truncation. These corrections are conservative.

If the public error histogram under uniform inputs differs from T, use that observed histogram in H at the original s. The inequality needs only layer masses. It does not require independence, and no reoptimization is necessary. If the public output does not constitute a classical flag, the row orthogonality premise must be checked afresh.

## Scope of the minimum repair

The strict collision for opposite signs is a statement about one stored system. The repair above is a redesign **before** storage. An operation after storage cannot distinguish identical outputs. The solved continuation menu is every weight-four shift on the same copy, requested one at a time. A joint instrument that must answer several requests on one preparation is a different constraint. Beyond the certified arc the remaining optimization is to maximize C₂ for each demanded common C₄ using the same eight-level and public-law constraints. The present mixed support need not stay optimal after another clique coefficient reaches zero.
