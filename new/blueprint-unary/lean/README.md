# Kernel checks for identifying the contributing terms

Run `python3 -B check.py` in this directory with Lean 4.36.0 on PATH. No Mathlib or network is used. The script works in a temporary directory, rejects placeholders and unapproved dependencies, checks all 17 printed theorem dependencies and compares the two source digests and the normalized toolchain header with [receipts.log](receipts.log). Use `--record` only when intentionally updating the receipt.

[Budget.lean](Budget.lean) treats each component as a quadruple of nonnegative integers. Here v counts actors, w counts occurrences, d counts lost free positions from identifications, and u is the number of possible denominator units. The hypotheses require positive v and w, connectedness cost d ≥ v−1, available space pu+d ≤ w, the bound 5w ≤ (2p+3)v, and p > 5. The theorem `fromComponent` builds these hypotheses from actor caps and u = ⌊(w−d)/p⌋. The separate inequality `smallFactorials` proves (p+2)r < p² when r < p−1.

The key local inequality is p(5u−2v) ≤ 5−2v. For u ≥ 1 it forces v ≥ 3 and then 5u < 2v. This yields d ≥ 2u and w ≥ (p+2)u. Equality in the second bound requires v = 3, d = 2, u = 1 and w = p+2. For u = 0 equality is impossible because w is positive. Therefore under just the single global weight condition Σw = r(p+2), at least r units force exactly r qualifying triples. Every violation entails a strict shortfall. The declarations `isolate` and `shortfall` prove these claims for every finite list.

[Uniqueness.lean](Uniqueness.lean) proves that a bounded integer is unique given scaled modular values for a list of pairwise coprime moduli with product above the bound. Each factor may be different if it is coprime to its modulus. The last theorem specializes to powers of three.

These lemmas isolate the required arithmetic implications. The derivation of the collision expansion, interpretation of u as a denominator bound, choice of moduli, computation of triple coefficients and correctness of executable transducers have separate proof obligations.
