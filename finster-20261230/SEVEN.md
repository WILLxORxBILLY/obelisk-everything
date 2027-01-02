# The whole space, proved to 62.5%

This follows `SIX.md`. Labels: [Lean] = machine-checked proof. [exact] = checked in fractions, no rounding. [paper] = my hand proof. [script] = numerical.

## Result

Take two cells, any finite set of points, and let all four eigenvalues of every point be free. Then:

| κ | Action is at least | Value of the ten words | Share |
|---|---|---|---|
| 3/25 | 12688/3125 | 832/125 | 61% |
| **1/8** | **17/4** | **34/5** | **62.5%** |
| 1/6 | 11/2 | 8 | 68.75% |

The action is linear in κ, so the share is at least 61% for every κ from 3/25 to 1/6. [Lean: `between`]

Before this, the floor for all points was about 41% at κ = 1/8, and its last step used a grid. This one has no grid and no sampling.

**This does not prove that the words are least among all points.** The gap from 62.5% to 100% is open. The words are proved least only among points of the form 1 + σU (`SIX.md`).

## How the algorithm gave it

**1. Admissible.** Write the eigenvalues of a point as a₁ ≥ a₂ ≥ 0 ≥ −b₂ ≥ −b₁, with sum 4. Put m₁ = a₁b₁, m₂ = a₂b₂ and P = ½(tr x² − 8).

**2. What survives.** There is an exact identity [Lean: `coord_O`]:

> P = m₁ + m₂ + d², where 2d = (a₁ − a₂) − (b₁ − b₂).

So three numbers, all ≥ 0 and with sum 1, describe the shape of the point. The size P, and the sign of d, are the only other data:

- T = 2m₂/P
- H = (m₁ − m₂)/P
- O = d²/P

Every point sits in a triangle. The corners have a meaning:

- **T:** two equal cells.
- **H:** two cells, one of them at radius 1.
- **Side T–H (O = 0):** exactly the points that are two one-cell points side by side.
- **O:** how far the point is from that.

**3. The collision.** The inequalities contain products such as m₁m₁′ + m₂m₂′ and √(det x · det y). These are not positive kernels, so they blocked a proof for the whole space.

**4. The repair.** In the triangle these products are bounded by simple expressions in T, H and O:

- s·(μ·μ′) ≤ s/2 + HH′/2, where μ = (m₁, m₂)/P [Lean: `weight_A`, `weight_D`]
- T/2 ≤ √(m₁m₂)/P ≤ 1/2, and √(m₁m₂)/P ≤ ½(m₁/4 + 4m₂)/P [Lean: `root_lower`, `root_upper`]
- (1−s)·√(m₁m₂m₁′m₂′)/(PP′) ≥ ¼(TT′ − s) [Lean: `weight_E2`]
- With w = 2/|X|, where X = x − 1, and E the traceless part of X²/|X|²: |E| ≤ (1+w)/√2 · (H + O) [Lean: `E_bound`]

**5. What is left.** The infinite problem becomes six finite matrices of fractions, the largest 39 × 39. All six are positive definite, by exact elimination. [exact]

## What stops it at 62.5%

The best value of this exact setup is 63.0%. I looked for the cause. [script]

- **The weights.** Higher powers raise the value on the side T–H from 65.5% to 70.3%, and it was still rising when the problem got too large.
- **The inequalities.** With free weights, seven points near one composite (two cells with radii 1.74 and 1.47) allow only 86.7%. The inequalities in that test cannot do better, whatever the weights.
- **The rule that mixes the inequalities.** So far the mixing weight is linear in the angle between two points. If it may be any function of the trace of xy, single composite points improve a lot:

| Composite (2+β, 2, −β, 0) | Linear weight | Free weight | Free weight, plus Schur's inequality and the earlier family |
|---|---|---|---|
| β = 0.5 | 98.7% | 100% | 100% |
| β = 0.7 | 89.6% | 97.1% | 99.9% |
| β = 0.9 | 98.1% | 98.1% | 98.8% |

**This corrects `SIX.md`.** There I said that a new inequality between t and e₃ is needed. At these points most of the gap was the linear weight, not a missing inequality.

## The four questions

- **Forced:** the triangle, and its corner and side as one-cell points side by side.
- **Supplied:** Finster's action, κ, ℂ⁴ and the trace. The points are free.
- **Minimum repair:** a mixing weight that is not linear in the angle.
- **Next irreducible step:** two cells side by side with different radii. The hardest points found are there.

## Checks

- `python3 wholecheck.py certificate_all_1_8.json`: about 3 seconds, fractions only. It does not use the program that found the certificate. It rejects a false value (22/5) and a changed weight.
- Add `wholefloat.py` as a second argument for a test on 4,000 random pairs. No violation at any of the three κ.
- `python3 blockcheck.py wholecheck.py certificate_all_1_8.json`: tests the split into pieces of U(4). The ranks are 84, 20, 300 and 265, as the theory requires.
- `Whole.lean`: 15 theorems, exit 0, no `sorry`, standard axioms.

**Not machine-checked:**

- The split into pieces of U(4). It is a paper argument plus the rank test.
- The pair inequality from `FOUR.md`. It is a paper proof, and three of the eight inequalities use it.
- The step that joins the parts.

Nobody else has checked these. The repository is unchanged.
