# Unrestricted onset: independent hand-proof audit

**Verdict: PASS.** Read-only audit of these four Git blobs (referee run `conv-d83a74f0-b2bd-4a91-b61f-d901aa4dd9e7`). The reviewer rechecked the hashes after validation. This verifies the hand argument and accompanying calculations; it is not an end-to-end Lean proof. The hashes identify the exact reviewed text even on a different branch.

| Proof | Git blob |
|---|---|
| [Threshold](../theory/acquisition/unrestricted-threshold.md) | `9d5eac7bd722420f90f5943c430e78cc31074862` |
| [Attaining rays and exponent](../theory/acquisition/quadratic-threshold-onset.md) | `42f539a446b7fa06ec4b9e79abb3375758a13ea3` |
| [Riccati cost](../theory/acquisition/riccati-onset-coefficient.md) | `1e3ee4d9f9c65dfa7c11c887f766031b2579a995` |
| [Sharp unrestricted coefficients](../theory/acquisition/sharp-unrestricted-onset.md) | `9d80c2953092bd5014f20ae411bf39a66320b08b` |

**Findings.** The PSD flow is trace-bounded with PSD velocity; the difference of two PSD stationary solutions decays under the stationary congruence and must vanish. The three-mode lower bounds allow near-maximizers within `δ³` to be restricted to positive excess. The resulting bound on the negative eigenvalue forces `C>w` with no compactness assumption across dimensions. The separation of the first eigenvalue of `Y` from its tail aligns the other port uniformly, even when `d=o(ε)`.

The rotation uses the **actual** block `B=Xta` in `BA⁻¹`, not its approximation `kb`. The leading off-diagonal block cancels and the weak block is `−kk†` up to `O(ε^(3/2))` in trace norm. The two anchor eigenvalues remain separated. Ordered eigenvalue comparison controls the *sum* of the weak eigenvalue errors, so taking the trace and squared trace costs no dimension factor. For common power the trace is computed **before** rotation: the projector's off-diagonal error pairs with `Xta=O₁(√ε)`; diagonal errors cost `O(ε²)`. This gives `t=5d/9+o(ε)`.

Separate maximizations give `d=ε/24` and `d=ε/49` at leading order, hence `1/384` and `1/784` in `δ=η²−8`. Both lower rays match. The larger `1/96` is the squared probe-cost coefficient only.

The referee and the author independently ran the nine tests without skips. The [verbose targeted test transcript](20261123-sharp-onset-tests.txt) is tracked alongside the tested files. Reproduce from the revision root with NumPy, SciPy and SymPy installed:

```sh
python3 -m unittest -v engine.coherent_bridge.test_sharp_unrestricted_onset engine.coherent_bridge.test_riccati_onset_coefficient engine.coherent_bridge.test_quadratic_threshold_onset engine.coherent_bridge.test_unrestricted_threshold
```

The [separate integration incident record](20261123-onset-integration-failures.md) concerns the concurrent primary checkout, not these test results.
