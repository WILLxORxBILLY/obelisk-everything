# The cubic obstruction under mixing

[Audit](audit.py) · [All gates, slice errors and witnesses](audit.json) · [Native receipts](receipts.json) · [Slice figure](slices.svg) · [Cross-check](cross.py)

## Counterexample for a fixed family of slices

Use the [previous coordinates and cost model](../hc4-frontier-cut/README.md). All products are Boolean ANDs with free XOR, constants and reuse. Let y=z+r. In edge-mask order the z bits are 512,128,8,2048,64,1024 and the y bits are 4,16,1,256,2,32. Put

    Q(z) = z₀z₁ + z₂z₃ + z₄z₅
    B(z,r) = Q(z+r) + Q(z) + Q(r).

Group the pairs as 01,23,45. For each two groups the [six cycle masks](../multi-cut-complexity/hc4-kernel-and-scaling/HC4Nine.lean#L849) give exactly two monomials. In index order on each four-set their choices are

    0123    zyyy    yzzz
    0145    zzyy    yyzz
    2345    yzzy    zyyz

After substituting y=z+r the pure quartics cancel. Each omitted index contributes exactly once as r times the other three z bits. This is precisely the cubic part of Q(z)B(z,r). Terms with repeated Boolean variables reduce to degree at most two in z.

For any binary 6 by 6 matrix L put a=z+Lr, b=a+r. Then

    Q(a)Q(b) = Q(a) + Q(a)Q(r) + Q(a)B(a,r).

Only the last term contributes cubic terms in z. Translation preserves its cubic part. So H+Q(a)Q(b) has z-degree at most two. This proves equality of all third differences along the z directions at every base point, under every reparameterization within those slices. There are 2^36 choices of L, possibly giving repeated functions. Every such product costs at most seven ANDs.

For an explicit mixed circuit take the following raw linear forms as masks, with bit zero the first directed edge. Each mask denotes a parity.

    a = (1126,1775,517,3620,3515,758)
    b = (1634,1663,524,1828,3577,1750)

Use the six paired products and their seventh product Q(a)Q(b). XOR in (3762·3211) and (3400·1243), where each dot multiplies two mask readings. This costs nine ANDs in the displayed DAG. Both added terms have degree at most two. The nine product wires are independent even modulo raw affine forms and all functions of r. No minimality claim for the auxiliary function is needed.

The mixed seven and nine both reproduce every one of the 1,280 cubic entries, hence every one of the 651 variation ranks. Their minimum coordinate cut ranks are six and eight respectively. The nine-product circuit differs from H on 1,948 inputs and misses all 4,096 Walsh comparisons modulo 64. It defeats the cubic and coordinate rank tests together. The older spectral test distinguishes it.

## A certificate against every two-product continuation of this prefix

Take the four-dimensional raw input space spanned by masks 3517, 211, 1718 and 322. Only a₀,a₂,a₄,b₃ can be nonzero there. All seven products vanish. H is one exactly at masks 3517,3438,1718,3327,2036. Odd weight on 16 points forces degree four. Two further ANDs from affine inputs have degree at most three because the square of the first product equals itself. This covers both operands of the last gate reusing the first product and arbitrary affine readout. Retaining this seven-gate prefix costs at least ten in total. The argument also works for the unsheared prefix on the coordinate face with mask 1290.

## Changing which directions define the slices

[18 coordinate six-sets](cover.json) cover all 220 triples. None contains a cycle mask, so H has degree at most three on every parallel translate of each. For any Boolean output f, the following are equivalent.

1. On every one of these translated six-sets, f has degree at most three and its cubic coefficients equal H's.
2. The global Boolean degree of f+H is at most two.

Indeed, for each triple choose a containing six-set. The corresponding third difference of f+H vanishes everywhere since its restriction has degree at most two on every translate. Any monomial of degree at least three survives differentiation by some triple with a unique residual monomial. Conversely, restriction never raises degree. No global degree assumption on f is needed. With only changes in cubic coefficients relative to the zero slice, the analogous equivalence is degree at most three, since each third difference is then constant. Ranks alone do not give coefficient equality.

The first six-set already catches the mixed example on the four-face 0,1,2,5. Across all 495 four-subsets its quartic coefficients disagree with H on 201. These tests constrain the same scalar output without charging products separately. They give no exclusion of every nine-product DAG.

## Reproduction

Run python3.12 -B audit.py, python3.12 -B cross.py and python3.12 -B chart.py from this folder. The [existing driver](../hc4-frontier-cut/verify.py) uses the pinned Obelisk kernel on all inputs in 16 batches with digest replay and an independent packed check of every wire. Python checks the coefficient tables, ranks, parity witnesses and cover. No Lean proof is claimed.
