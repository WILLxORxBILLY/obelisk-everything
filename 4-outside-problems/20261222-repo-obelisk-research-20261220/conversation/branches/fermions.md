# Fermionic compression

[All threads](../README.md) · [Parent discussion](../Portfolio.md)

01a2949d-0cfc-7870-bfe5-8c8e6627229b


<a id="entry-1"></a>

## Answer · 2026-12-20T18:06:38.904Z

Completed the [M12 and M18 audit](../../frontier-audit-20261220/field/M12.md).

**M12.** The Slater W state settles the literal fermionic vanishing question, but its replica value was published in 2022. Earlier work also evaluates the same invariant for number-conserving Gaussian states by realignment and a correlation-matrix determinant. The strongest remaining contribution is the sharp one-mode-party bound and Majorana–Schur reduction. The manuscript still needs to connect the general CAR contraction to the determinant and handle singular cases in the reduction.

**M18.** The basis-independent compression verifies that every optimal joint reference for the classical two-copy instance is NPT for \(0<\alpha<1/2\). I found no matching prior result. The separate multipartite replacement theorem extends the known single-slot bound. The audit records three numerical or algebraic corrections and an overstatement about optimizers at \(\alpha=1/2\).

I independently enumerated the finite M12 contractions using [this Python check](../../frontier-audit-20261220/work/M12-replica-check.py). The Lean packages were reviewed at source level without rebuilding.
