# Cancellation over the actual block

The unrestricted 1/e bound remains open. The exact block identity isolates two quantities that must be controlled together. The cancellation product alone is insufficient to identify the block gain.

Write a_t for the complete signed Pauli coefficient array at time t. For each output endpoint v let p_{t,v} and n_{t,v} be the sums of positive and absolute negative surviving Jordan-transfer contributions. Define
  S_t = sum_v (p_{t,v}-n_{t,v})² = ||a_{t+1}||²,
  U_t = sum_v (p_{t,v}+n_{t,v})²,
  C_t = sum_v p_{t,v}n_{t,v}.
The surviving terms depend on a_t, so U_t is recomputed after each signed step. It is not an unsigned walk propagated from the initial identity.

If every norm and U_t is positive, the normalized actual gain over M steps is
  R = product_t [S_t/(N²||a_t||²)]
    = (product_t [1-4C_t/U_t]) (product_t [U_t/(N²||a_t||²)]).
The first factor is in [0,1]. The second is nonnegative and may exceed one per step. Their product telescopes to ||a_(k+M)||²/(N^(2M)||a_k||²). The identity also holds in a zero-gain case by its unnormalized form. The explicit fractions require positive denominators. For the actual Hermitian K powers, λ>0 guarantees nonzero norms.

For k=Mr, the parent study proves the M-th root of R differs by at most a factor 2^(1/r) from (||K||/N)². Proving r R^(1/M)≤1/e+o(1) would close the uniform-edge ceiling and, using the inherited law comparison, the optimized ceiling. No such bound is proved here.

## Finite results

All 32 r=3 signings use the actual K^12 prefix, followed by four extensions. Exact rational products give:

| Signing | Cancellation product | Unsigned-gain product | Actual gain |
|---|---:|---:|---:|
| 0 | 0.8062730751 | 0.0149906491 | 0.0120865567 |
| 1 | 0.5636363139 | 0.0095325756 | 0.0053729058 |
| 10 | 0.6860917304 | 0.0104197147 | 0.0071488801 |

![Block factorization](overview.png)

verify.py checks the product identity with exact fractions for each signing, reconstructs the parent actual-gain record and validates adjacent squared norms. Inputs are the parent's independently computed signed endpoint records. It does not independently regenerate those records. In the parent, verify.py checks both endpoint norms against direct integer matrix powers.

## Lean and Obelisk

The pending Lean check in the parent failed. Its aggregate sum rewrite and nonnegativity proof contained errors. This folder fixes both in a new Probe.lean without changing the parent. Single-file Lean 4.36.0 passes with warnings as errors. The output in lean.txt lists only propext, Classical.choice and Quot.sound. Lean proves the aggregate identity and its nonnegativity, a ratio identity, the finite-product factorization and the abstract recovery collision. The Pauli realization, telescope with nonzero denominators, asymptotic conclusions and finite data are external arguments and checks.

Obelisk-local and Obelisk-core identify a collision when the observed record is the fourth moment and the target is the full block cancellation product. Signings 1 and 10 have the same record and different products. On this finite menu one supplied target-class probe is necessary and sufficient. This is an abstract record, with no physical measurement cost claim. Core's receipt was replayed. See native.txt and native/.

## 1. What the record forced

Given the full incoming arrays and signing, the two products and the gain are fixed. The endpoint identity and block product are universal finite algebra.

## 2. What it did not force

The fourth moment does not determine the actual block cancellation product. Finite cancellation products do not furnish an asymptotic bound. Signings 1 and 10 exhibit the collision. A zero-cancellation individual step remains compatible with block cancellation.

## 3. Exact minimum repair

One supplied target-class probe suffices and is necessary for the finite 32-signing menu. Physical query cost and an optimal repair for arbitrary dimensions are open.

## 4. Next foundational reduction

For a maximizing sequence of signings, bound the joint logarithmic sum
  (1/M) sum_t log(1-4C_t/U_t) + (1/M) sum_t log(U_t/(N²||a_t||²))
at t=Mr,...,Mr+M-1. A bound of log(1/(er))+o(1), interpreted at the level required by r R^(1/M), would prove the ceiling. Bounds on the two terms separately may be too weak. Construct an actual family violating the bound to prove an advantage.
