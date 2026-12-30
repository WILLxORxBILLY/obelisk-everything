# Binary controller proofs

[Binary.lean](Binary.lean) imports only Init. With Lean 4.36.0 run

```sh
lean -DwarningAsError=true Binary.lean | cmp - Binary.axioms.txt
```

The [16 axiom reports](Binary.axioms.txt) use only standard Lean axioms. There are no admitted results.

## Conservation

A step takes one Boolean input and one source block. None means disabled. A policy picks one input fibre per destination for the pressure calculation. It supplies no new operation. On a duplicate-free list of blocks, `slots` counts how many selected fibres include each source. The count is at most two and equals two precisely when each input leads inside the list and is the chosen input of its target. The list can be an entire strongly connected component or any subset.

Theorem `pressure` bounds total internal pressure by twice the sum of the source capacities for every such policy. When all slots bind, `conservation` shows that every selected inequality at radix two is tight and all extra incoming loads on the selected fibres must be zero. A positive external predecessor on any such fibre precludes feasibility. The theorem places no additional restrictions on unselected fibres, whose own capacity checks remain required.

## Rounding and live bits

Represent a rational proposal by natural numerators C and a positive common denominator D. Scaling by a positive integer k and rounding up has total scaled cost at most k times the sum of C plus D−1 per state. Theorem `slack` proves sufficiency of the same D−1 allowance per source on each incoming fibre. The corollary `uniform_slack` requires only a lower bound on the available slack. Legal zero-mass sources count fully.

Theorem `dual_lower` checks weak duality. For source matrix L and radix-scaled target matrix U, a vector of nonnegative row prices y and lower-bound prices p is sufficient when p + Uᵀy ≤ D + Lᵀy componentwise. Then the sum of p divided by D is a lower bound on total capacity for any positive feasible integer vector. Given any such lower bound, `bit_certificate` proves the additive live-bit gap for a candidate by comparison to the next power of two. Theorem `factor_certificate` proves the corresponding guarantee for a multiplicative cost comparison. Feasibility of the candidate still needs its own checks. These are live-state costs and exclude receipt and input tapes.

## Ceiling arithmetic

For positive m, `increment` and `residue_jump` show that the rounded multiple m ceil((Y+h)/m) increases by m at the next argument precisely when Y+h is divisible by m. The recursive `weightedWindow` sums the rounded multiples at successive offsets beginning at zero. Theorem `full_window` gives m(Y+m−1) for exactly m offsets. The binary case in `split` also gives a decomposition into a rounded half and floor half. These lemmas prove arithmetic identities, independent of any complexity reduction or graph realization.
