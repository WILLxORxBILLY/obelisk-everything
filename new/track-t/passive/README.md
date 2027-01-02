# The passive odd-ring theorem

[MIXED](MIXED.md) closes the endpoint on mixed prime-power towers under an explicit congruence. [TRACE](TRACE.md) compresses the surviving odd prime-power relations and [PREDICT](PREDICT.md) bounds the remaining dyadic joint test after the value and slope prediction. [Interactive example](trace.html) · [plate](trace.pdf). The order-(n+1) line is still open in general.

[WINDOW](WINDOW.md) completes the high block over the rationals at every power of two. See the [interactive matrix](fold.html) and [plate](fold.pdf). This uses the exterior curvature together with the fast theorem below.

[FOLD](FOLD.md) proves the exact first nonunit fast pivots at every power of two. The first broken reflection gives a triangular minor of order n/2−1. One fast direction remains at this precision, and the combined residual is open.

[Joint proof](JOINT.md) · [Staircase](STAIRS.md) · [Path inverse](LIFT.md) · [Interactive atlas](atlas.html) · [Print plate](passive.pdf) · [Composite plate](composites.pdf) · [Source ledger](../LEDGER.md) · [Sibling handoff](../HANDOFF.md)

**For the actual Cone3D(n), every n≥2, g fixed at zero, the fine pooled time record determines the entire initial state.** The result concerns the exact mathematical model. It allows coincident sheet eigenvalues. It uses the odd-ring and average-face arithmetic in the original host. No extra readings, exchange changes or resets enter the proof.

**[Full staircase at every prime](PRIMES.md).** Rank equals min(n+k(n−1), n(n+1)) for all k. The order-(n+1) kernel is a line. For all odd prime powers and 3p^a with p≥5 prime the exact first recovery order is n+2 by [IMPULSE](IMPULSE.md). See [the fast comparison](REPAIR.md), [even grids](EVEN.md) and [slow cut factors](CUTS.md). For general composites the maximal staircase remains open. The [reflected polynomial test](PREFIX.md) proves maximal growth through at least n+1−ceil(2√n) for every odd size, and often further. The earlier bound n−(n/p−1)/2+1 still applies for odd composite n with smallest prime factor p. For every even n≥4 with odd part b the proof reaches n−max(2,(b−1)/2). See [the exact binary threshold](BINARY.md) and [the extra rational rung](RECOVERY.md). The [depth continuation theorem](MIRROR.md) gives full recovery by n+O(√n) for all n, improving the [older linear horizon](LINEAR.md). We also reduce the unsolved timing condition to an explicit small residual rank. No actual-grid counterexample was found. Numerical precision still matters, as shown in [the earlier conditioning report](../STABILITY.md).

## Composite theorem guide

* [TAIL](TAIL.md) proves the number of independent directions hidden at any precision r≥7 on the entire history of an odd grid, up to a single term determined by the given formula. [Precision plate](boundary.pdf) and panels 13–14 of the [atlas](atlas.html) show the native comparison at 33 and the exact tail at 129.

* [BOUNDARY](BOUNDARY.md) recovers all digits of the η by η+1 calculation from a single rational matrix and proves a cubic precision cutoff for deciding either outcome. The finite certificates include all odd sizes through 129 together with previous checks. At 33 rings the early record splits sixteen prepared alternatives into 1, 2, 4, 8 and 16 classes as precision rises. [Native comparison](boundary.obl) and [exact checks](check_boundary.py).

* [SEMIPRIME](SEMIPRIME.md) proves optimal final order n+2 on every odd semiprime by comparing the matched pair after interpolation. [Residual plate](residual.pdf) and [interactive atlas](atlas.html) show what the next digit tests.
* [RESIDUAL](RESIDUAL.md) derives the first digit at every odd n≥9 and computes the remaining matrix to higher precision. [IMPULSE](IMPULSE.md) proves the optimal final recovery order even on all the persistent odd prime-power towers. The number of directions arriving at that order is still open in general.
* [Residual.lean](Residual.lean) checks the finite jets of TRIPLE by kernel reduction and the resulting arithmetic counts under the stated rank premises. [Axioms](residual-lean.txt). Run the optional larger test with `python3 passive/deep.py` for 243 rings. Allow several minutes and several GB of RAM.

* [TRIPLE](TRIPLE.md) proves maximal growth through n at every n=3p, p prime ≥5. For n=3p^a, a≥1, IMPULSE sharpens its endpoint to n+2.

* [LAYERS](LAYERS.md) proves that η cannot decrease on any odd prime-power tower. A fixed-point failure at one level rules out the unit test forever above it.

* [TRANSFER](TRANSFER.md) computes the exact fast lattice codimension η through n−1 by a polynomial map on D bits, with [a smaller prime-square formula](SQUARE.md). A zero answer proves the whole staircase. This includes 13², 31² and 37².
* [CARRY](CARRY.md) reduces the remaining odd test to η rows on η+1 columns. Its second construction lifts either parity using a path system of width n−1+Σs_i. The [exact certificates](carry.json) include 25, 39, 49, 64, 81 and 105. For the first three of these η is positive. They disprove the necessity of a unit high determinant. [The native comparison](lastbits.obl) separates three bits at n=25, with [nine satisfied judgments](lastbits.json).
* [TOWER](TOWER.md) confines uncertain orders to a fixed-width interval at each fixed odd prime. [DYADIC](DYADIC.md) determines all binary fast gains at powers of two. Together they give maximal rational rank through at least n−1 on every power of each prime ≤19.
* [Composite.lean](Composite.lean) checks five arithmetic components ([axiom list](composite-lean.txt)). The algebraic reductions and finite linear maps are external to Lean.

![Prime rank and excess orders](primes.png)

[Print plate](primes.pdf) · [Interactive rank and eleven-ring fixture](atlas.html)

![Support obstruction, nine-ring rank and arithmetic prefix](passive.png)

## The binary precision limit

[The construction](PRECISION.md) and [the sharp converse](SHARP.md) use the actual two-sheet coefficients. For n=2^a b with odd b≥3 and a≥1 the largest Smith valuation on the fast summand is **exactly a+2**. For odd n all its nonunit elementary divisors equal 4 up to units. These concern integral bases and the complete derivative record. They are separate from real noise amplification. The proof also supplies a finite window for the fast test. [Combining it with the slow graph](LINEAR.md) gives the linear bound for the full state.

![Linear horizon and exact comparison table](horizon.png)

[Print plate](horizon.pdf) · [Interactive atlas](atlas.html) · [24-ring source directions](precision.json) · [Corrected preparations](reveal_data.json)

## Why joint cancellation fails

The one-sheet results and exact stationary test are inputs from [the original v6 proof bank](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/OPEN.md#L2100). The old implication through SheetsDisjoint is unnecessary for the new proof. Work directly on a hypothetical invisible eigenvector and embed its algebraic coordinates at a place above 2. The arithmetic is a proof technique. It imposes no binary approximation on the physical state.

* [Unit eigenvalue](UNIT.md). Reduced depth paths permit simultaneous activity on a sparse residue class. The first nonzero reflecting-boundary term can reach at most one extra partner for each active row. The actual split-diagonal forcing requires a nonzero entry at every complementary row. The supports contradict each other.
* [Positive valuation](SMALL.md). The exterior mass equations first restrict λ to 8w with integral w. The mean-face condition forces a one-dimensional recurrence on the interior diagonal jumps. Subtracting an alternating array built from those jumps isolates a wall correction. The exact row sum at the final wall is −t+K z_K. The outer departure at that site is absent.
* [Last wall case](WALL.md). In the even-size calculation, an alternating convolution has an extra divisibility factor. Neighboring differences then cancel in pairs, leaving two incompatible valuations on the last occupied pair. The odd-size calculation uses the exterior total and the parity of the remaining depth interval.

The [irregular ascending counterexamples](../COUNTEREXAMPLE.md) survive. The argument here uses their missing arithmetic premise. It also leaves the separate sheet spectral separation question open.

## The last two orders

The [new bound](PREFIX.md) is 1+D/2 at order n+1 for every odd n. [The earlier period proof](PERIOD.md) bounds the rational order-(n+1) kernel by 1+D+e(n) at every odd n. D is the noncentral binary overlap count and e(n) is floor((n+1)/8) except e(7)=0. The proof uses a repeating subgroup state, with a 32-ring induction step. The [higher precision quotient](quotient.py) gives full staircase certificates at 41, 43, 97 and 257. The atlas combines general bounds with separate finite certificates. Panels 09 and 10 show the digit lifts and the eight preparations at 25.

## What the staircase still needs

Since an incomplete stall is now impossible, the proposed staircase holds exactly when the order-(n+1) kernel has dimension one. In particular the last step from one dimension to zero is forced. For odd prime n the rows of orders 2 through n+1 already determine every off-diagonal coordinate once the 2n diagonal coordinates are given. [LIFT](LIFT.md) constructs the inverse using reflected depth paths and reduces the final question to a (2n−1) by 2n matrix. The new checkerboard basis proves the required rank for all odd primes. For general n see [STAIRS §4](STAIRS.md).

## Checks and scope

| Check | What was tested |
|---|---|
| [slowbasis.py](slowbasis.py) | Both subgroup loops for PRIMES and independent slow graph agreement through 25. |
| [mirror.py](mirror.py) | All local identities of MIRROR. The 64-site reduction bounds the finite obligations by 264. |
| [Prime.lean](Prime.lean) | [Arithmetic components](prime-lean.txt) of PRIMES and MIRROR, including the separated gap and valuation threshold. |
| [repair.py](repair.py) | Actual shifted host rows, early index failure at n=25, the final binary obstruction at powers of two and exterior cut divisors. |
| [prefix.py](prefix.py) | Reciprocal polynomial test, root count by polynomial gcd and shifted actual host checks. |
| [period.py](period.py) | All odd residue classes of the repeating state, counter increments and both boundary regions. |
| [Loop.lean](Loop.lean) | Counter splice, arithmetic induction from the checked premises, and nullity accounting. [Axioms](loop.txt). |
| [quotient.py](quotient.py) | Quotient dimensions with arbitrary higher terms. [Exact results](quotient.json). |
| [test_unit.py](test_unit.py) | Actual half-diagonal link corrections and the reflecting recurrence at n=3…13, pairing and scaled power arithmetic |
| [test_wall.py](test_wall.py) | 187 rational transfer profiles at n=3…13, including exact zero coefficients and restarted profiles. An independent constant-row subtraction reconstructs the data. Both checkerboard choices, every forced stencil and the predicted congruences are checked. The alternating sum bound is tested at even n through 130. |
| [recovery.py](recovery.py) | Binary first loss on the full host through 22, paired slow tests through 41 and the small polynomial bases. |
| [residue.py](residue.py) | Direct binary identity and rank comparisons on the pinned hosts at n=3…19. The curves in [stairs.json](stairs.json) evaluate the proved formulas. |
| [wedge.py](wedge.py), [lift.py](lift.py) | Exact full staircase at all odd primes through 53. The small sufficient test fails at 41 and 43. The actual lifted residual succeeds at both. The direct lift also cross-checks 3 and 7. |
| [line.py](line.py) | Exact rational last line at n=9 and eight positive preparations. |
| [Passive.lean](Passive.lean) | Nine Lean 4.36.0 Std components, including the local current identity, wall polynomial, final sum, telescope and persistence of a stall. [Axiom output](lean.txt). The full proof is hand mathematics. |
| [test_atlas.py](test_atlas.py) | Offline controls, widths 360, 768 and 1280, support and all eight preparations. |

All actual arena inputs pass the previous hash pin for [hosts.py and evaluate.py](../arena.py). The [original source ledger](../LEDGER.md) records the earlier results, classical eigenvector criterion and limitations. The paired-support proof tests the observed vector within the actual two-sheet eigenspace. No attempt to separate the polynomials by their root valuations is made.

## Native 24-ring last-digit test

[precision.py](precision.py) constructs six independent integer directions invisible at every order modulo 32. [reveal.py](reveal.py) advances them by three powers to remove any slow component modulo 64, then adds 32 times fast residue corrections so that all six still vanish through order 21 modulo 64. The code solves the digit constraints by column pivots and verifies the resulting readings separately. The corrected columns W are in [reveal_data.json](reveal_data.json), in the site order of [precision.json](precision.json). Prepare densities 64·ones + Wb for the 64 binary columns b. These densities are positive. The uniform baseline is known and stationary. At order 22 bins 3,4,5,7,8,10 return an invertible binary matrix times b after extracting the 32 bit. This describes a particular choice of lifts and imposes ideal arithmetic comparisons. The 64 actual rational readings can differ sooner.

The historical Rust interpreter checks the attained table in [reveal.obl](reveal.obl). Its [18 judgments](reveal.json) include sufficiency of the six bits and the loss when any one is removed. The arithmetic and passive transport are checked outside the interpreter. The [independent fast check](check_sharp.py) uses the original host columns with a time shift and no polynomial projection.

## Native 35-ring precision test

Here the two sparse pairs are (10,24) and (3,31). [digits.py](digits.py) prepares four positive density vectors with baseline 32 and two integer directions from the lifted slow graph. The initial pooled readings agree **modulo 32**. With Y and clock units as in STAIRS, let q and r denote the slopes summed over the first and second pair respectively. Summing the actual rational host currents gives

| bits | q | r |
|---|---:|---:|
| 00 | 0 | 0 |
| 01 | −96 | 20656 |
| 10 | 12312 | −46080 |
| 11 | 12216 | −25424 |

The residues q/8 and r/16 modulo two recover the bits. In particular reducing both slopes at the first precision misses the second distinction. [Exact directions](digits_data.json), [native comparisons](digits.obl), [Rust receipt](digits.json). The historical interpreter checks eight judgments on the attained table. The calculation of the currents and the supplied exact residue comparisons are external. These are arithmetic probes of a proof step. The full initial read can already distinguish preparations in characteristic zero.

## Native eleven-ring replay

[prime.py](prime.py) constructs eleven rational amount directions X in host order. All are invisible through order 11. Bins 0 through 9 at order 12 and bin 0 at order 13 read out the identity matrix on X. The directions are obtained by an exact right inverse on these specified rows together with all earlier independent rows. The code separately pushes them through each link using the original volumes, splitting each amount evenly between its two bins. This construction illustrates the theorem at n=11. It contributes no size induction.

Take the amount background of all ones, and add any subset of the eleven directions divided by one plus the largest absolute row sum of X. The result is positive and of unchanged total. The full binary family of 2048 cases has 1, 1024 and 2048 distinct records through orders 11, 12 and 13 respectively. The background evolves. Its known contribution must be subtracted before multiplying by the scale. [Data](prime_data.json) include that scale and hashes of the directions. The [native table](prime.obl) takes the background and the eleven single additions. The original Rust interpreter confirms [13 judgments](prime.json), including failure on removal of each one of the eleven selected readings. Minimality refers to this selected table. The remaining bin and other order-13 readings are excluded from that deletion test. The arithmetic is exact, with no finite signal floor guaranteed.

## Native nine-ring replay

The 90-state stack has rank 89 through order 10. Choose its unique kernel line u normalized by (R L¹¹u)₀=1. Let W have columns L²u, Lu, u and let J contain bin zero at orders 9, 10, 11. Then T=JW is unit lower triangular. For bits b prepare the amount vector

    ones + W T⁻¹ b / scale.

[The exact data](line_data.json) give the host order, u, T and a common rational scale exceeding the sum of the absolute entries of W T⁻¹. The preparations are strictly positive and have identical total. Subtract the matching evolution of the all-ones background. The complete records have exactly 1, 2, 4 and 8 attained values through orders 8, 9, 10 and 11 respectively. The scaled bin-zero derivatives return the three bits in order. Only the specified finite family has this three-bit tariff. Ideal initial preparation, reference, clock and derivative precision are supplied. The original Rust interpreter evaluates [line.obl](line.obl) with the documented core stand-in and returns [12 satisfied judgments](line.json). It checks the attained comparison table. The transport and derivative identities are independently established outside the evaluator.

For replay and ZIP export use [the common instructions](../README.md#reproduce). For a passive-only mathematical replay inside the extracted track-t directory use

```sh
export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 SOURCE_DATE_EPOCH=1798848000
sha256sum --quiet -c SHA256SUMS
python3 passive/test_unit.py
python3 passive/test_wall.py
python3 passive/prefix.py
python3 passive/tower.py
python3 passive/transfer.py
python3 passive/layers.py
python3 passive/triple.py
python3 passive/impulse.py
python3 passive/residual.py
python3 passive/check_residual.py
python3 passive/pulse.py
python3 passive/dyadic.py
python3 passive/carry.py
python3 passive/lastbits.py
python3 passive/boundary.py
python3 passive/check_boundary.py
python3 passive/boundary_fixture.py
python3 passive/tail.py
lean passive/Boundary.lean
python3 passive/residue.py
python3 passive/recovery.py
python3 passive/period.py
python3 passive/repair.py
python3 passive/slowbasis.py
python3 passive/mirror.py
python3 passive/precision.py
python3 passive/check_sharp.py
python3 passive/reveal.py
python3 passive/quotient.py
python3 passive/digits.py
python3 passive/wedge.py
python3 passive/lift.py
python3 passive/line.py
python3 passive/prime.py
lean passive/Passive.lean
lean passive/Loop.lean
lean passive/Prime.lean
lean passive/Composite.lean
lean passive/Residual.lean
python3 passive/plate.py
python3 passive/test_atlas.py
sh native.sh . "$(mktemp -d "$PWD/.runtime.XXXXXXXX")"
sha256sum --quiet -c SHA256SUMS
```

The shared Rust replay byte-compares the historical receipts as well. None of their separate experiments enters the passive theorem.

## Native impulse replay

At n=27 the exact [positive preparations](pulse_data.json) use density baseline 4096 on every site. Add any subset of the three integer columns, which are the second derivative, first derivative and original representative of the same slow difference, reduced modulo 4096. The representative uses interior endpoint coordinates from the kernel of P, with exterior value cancelled by the cut inverse. A factor of 16 clears those denominators. [pulse.py](pulse.py) independently steps each direction on the actual rational links and verifies the entire record in residues through order 29. After subtraction of the stationary baseline, bin 1 returns the bit of weight 2048 for each successive direction at orders 0, 1 and 2. Its reflection, bin 25, is silent. All bins are silent modulo 2048 and after order 2 through the checked window modulo 4096. The [native input](pulse.obl) lists those three extracted bits and the silent comparisons. The historical evaluator checks [nine judgments](pulse.json) with the documented core stand-in. It does not implement the arithmetic, the preparation or the derivative read. These are mathematical inputs with specified units. They give no real noise floor.
