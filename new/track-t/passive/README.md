# The passive odd-ring theorem

[Joint proof](JOINT.md) · [Staircase](STAIRS.md) · [Path inverse](LIFT.md) · [Interactive atlas](atlas.html) · [Print plate](passive.pdf) · [Source ledger](../LEDGER.md) · [Sibling handoff](../HANDOFF.md)

**For the actual Cone3D(n), every n≥2, g fixed at zero, the fine pooled time record determines the entire initial state.** The result concerns the exact mathematical model. It allows coincident sheet eigenvalues. It uses the odd-ring and average-face arithmetic in the original host. No extra readings, exchange changes or resets enter the proof.

**The maximal staircase remains partly open.** We prove it through order n for every odd prime, and through n−(n/p−1)/2+1 for every odd composite n with smallest prime factor p. For every even n≥4 with odd part b the proof reaches n−max(2,(b−1)/2). See [the exact binary threshold](BINARY.md) and [the extra rational rung](RECOVERY.md). We prove eventual saturation by order O(n τ(n)) for all n, where τ counts divisors. We also reduce the unsolved timing condition to an explicit small residual rank. No actual-grid counterexample was found. Numerical precision still matters, as shown in [the earlier conditioning report](../STABILITY.md).

![Support obstruction, nine-ring rank and arithmetic prefix](passive.png)

## Why joint cancellation fails

The one-sheet results and exact stationary test are inputs from [the original v6 proof bank](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/OPEN.md#L2100). The old implication through SheetsDisjoint is unnecessary for the new proof. Work directly on a hypothetical invisible eigenvector and embed its algebraic coordinates at a place above 2. The arithmetic is a proof technique. It imposes no binary approximation on the physical state.

* [Unit eigenvalue](UNIT.md). Reduced depth paths permit simultaneous activity on a sparse residue class. The first nonzero reflecting-boundary term can reach at most one extra partner for each active row. The actual split-diagonal forcing requires a nonzero entry at every complementary row. The supports contradict each other.
* [Positive valuation](SMALL.md). The exterior mass equations first restrict λ to 8w with integral w. The mean-face condition forces a one-dimensional recurrence on the interior diagonal jumps. Subtracting an alternating array built from those jumps isolates a wall correction. The exact row sum at the final wall is −t+K z_K. The outer departure at that site is absent.
* [Last wall case](WALL.md). In the even-size calculation, an alternating convolution has an extra divisibility factor. Neighboring differences then cancel in pairs, leaving two incompatible valuations on the last occupied pair. The odd-size calculation uses the exterior total and the parity of the remaining depth interval.

The [irregular ascending counterexamples](../COUNTEREXAMPLE.md) survive. The argument here uses their missing arithmetic premise. It also leaves the separate sheet spectral separation question open.

## What the staircase still needs

Since an incomplete stall is now impossible, the proposed staircase holds exactly when the order-(n+1) kernel has dimension one. In particular the last step from one dimension to zero is forced. For odd prime n the rows of orders 2 through n+1 already determine every off-diagonal coordinate once the 2n diagonal coordinates are given. [LIFT](LIFT.md) constructs the inverse using reflected depth paths and reduces the final question to a (2n−1) by 2n matrix. Its nonvanishing for all primes is unproved. For general n see [STAIRS §4](STAIRS.md).

## Checks and scope

| Check | What was tested |
|---|---|
| [test_unit.py](test_unit.py) | Actual half-diagonal link corrections and the reflecting recurrence at n=3…13, pairing and scaled power arithmetic |
| [test_wall.py](test_wall.py) | 187 rational transfer profiles at n=3…13, including exact zero coefficients and restarted profiles. An independent constant-row subtraction reconstructs the data. Both checkerboard choices, every forced stencil and the predicted congruences are checked. The alternating sum bound is tested at even n through 130. |
| [recovery.py](recovery.py) | Binary first loss on the full host through 22, paired slow tests through 41 and the small polynomial bases. |
| [residue.py](residue.py) | Direct binary identity and rank comparisons on the pinned hosts at n=3…19. The curves in [stairs.json](stairs.json) evaluate the proved formulas. |
| [wedge.py](wedge.py), [lift.py](lift.py) | Exact full staircase at all odd primes through 53. The small sufficient test fails at 41 and 43. The actual lifted residual succeeds at both. The direct lift also cross-checks 3 and 7. |
| [line.py](line.py) | Exact rational last line at n=9 and eight positive preparations. |
| [Passive.lean](Passive.lean) | Nine Lean 4.36.0 Std components, including the local current identity, wall polynomial, final sum, telescope and persistence of a stall. [Axiom output](lean.txt). The full proof is hand mathematics. |
| [test_atlas.py](test_atlas.py) | Offline controls, widths 360, 768 and 1280, support and all eight preparations. |

All actual arena inputs pass the previous hash pin for [hosts.py and evaluate.py](../arena.py). The [original source ledger](../LEDGER.md) records the earlier results, classical eigenvector criterion and limitations. The paired-support proof tests the observed vector within the actual two-sheet eigenspace. No attempt to separate the polynomials by their root valuations is made.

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
python3 passive/residue.py
python3 passive/recovery.py
python3 passive/wedge.py
python3 passive/lift.py
python3 passive/line.py
lean passive/Passive.lean
python3 passive/plate.py
python3 passive/test_atlas.py
sh native.sh . "$(mktemp -d "$PWD/.runtime.XXXXXXXX")"
sha256sum --quiet -c SHA256SUMS
```

The shared Rust replay byte-compares the historical receipts as well. None of their separate experiments enters the passive theorem.
