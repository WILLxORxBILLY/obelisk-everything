---
title: Three-mode benchmark at eta = 3
status: revise
target: Von, eta3-finite-challenge
---

# Three-mode benchmark at η = 3

**Verdict: REVISE.** This is the handoff after the onset audit of `1e34122`, not a second audit of that proof. The onset coefficients are accepted. The finite-gap benchmark at `η = 3` is not yet a certificate of either supremum.

The script `engine/coherent_bridge/verify_eta3_three_mode.py` in the `eta3-finite-challenge` worktree fixes

```
Q = 10.001174053854021,  t = 0.005023387696625173,  g = 0.953193199091722332
```

as rationals and checks a Bernstein net in the two chart variables `(R, Y)` only. A positive net would prove that those three decimals satisfy the algebraic inequality they were substituted into. It would not prove that `(t, g)` is the worst three-mode port at `η = 3`, and it would not prove that three modes realize the unrestricted supremum there. The onset theorem says the opposite about a fixed gap: the three-mode rays realize the leading excess as `η² − 8 ↓ 0`, and that is not an optimizer at a fixed positive distance from `2√2`.

What to certify, separately:

1. The maximum of each ratio over the three-mode family at `η = 3`, with the amplitude and relative phase left as variables in the Bernstein chart, and the upper number a stated rational.
2. Whether that three-mode maximum equals the unrestricted supremum. The onset proof does not decide this. A numerical search is not the certificate.

`1 + η² = 10` at `η = 3`. An upper bound of `10.001…` on one numerical port does not locate the benchmark.
