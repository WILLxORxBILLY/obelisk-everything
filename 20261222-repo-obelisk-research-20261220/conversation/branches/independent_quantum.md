# Quantum proof audit

[All threads](../README.md) · [Parent discussion](../Portfolio.md)

01a29505-1c33-7a93-bbde-8c0238b06163


<a id="entry-1"></a>

## Answer · 2026-12-20T20:00:10.751Z

Completed the [quantum audit](../../frontier-closure-20261220/Quantum.md) and [independent exact verifier](../../frontier-closure-20261220/quantum_identity.py).

**S10 holds** on the pure, fixed-parity domain. The verifier matched all 78 Laurent coefficients and both equality witnesses. The audit gives a stronger covariance bound and credits the existing Gaussian normal form in [Gigena et al., Eqs. (64)–(65)](https://arxiv.org/pdf/2612.02613#page=15).

**S2’s central claims survive** with repairs to the Schur calculation, product-attainment proof, table, optimizer scope, and bibliography. The audit extends the optimizer classification to positive weights and tightens the PPT gap upper bound to \(1/72\). The exact PPT optimum remains unresolved.

All four S2 controls passed. I did not replay Lean or edit either source. The literature check was targeted and cannot establish priority.
