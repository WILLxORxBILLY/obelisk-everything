# Idea: the lattice-chiral reading (Witten, arXiv 2611.05051)

Agent-written 2026-11-08, in answer to Billy's question "What about applying something like this", pointing at https://www.emergentmind.com/papers/2611.05051. Advisory only; not a ruling. Read at abstract level today through the Emergent Mind API and the arXiv abstract page.

**The paper.** Edward Witten, "A Note On Lattice Definition of Gauge Theories With Chiral Fermions", arXiv 2611.05051 (hep-lat), 3 November 2026. The fermion doubling problem: a chiral (handed) fermion cannot be put on a lattice without spurious mirror modes. Witten's variant of Craig's algorithm keeps the gauge field on the lattice, interpolates it over the continuum, and couples the interpolated field to continuum chiral fermions (the same variant proposed by Hsu). Implementable in principle for any anomaly-free representation; not by Monte Carlo, because the chiral path integral is not positive.

## What transfers

1. **Doubling is the model's Theorem 2.** PROOF-DYNAMICS.md Theorem 2 (Barato and Seifert 2017): probability moving between the four compass cells cannot cycle coherently, at most about one radian per e-fold of decay. The loop drive outer → input → inner → output is a handedness, and a handed dynamics does not survive a coarse lattice. Witten's problem and the model's are structurally the same; the model's cure was a second layer (activation), Witten's is a different split.
2. **Witten's split, in the model's terms.** Lattice object: the activation network's weights, defined cell to cell on the compass. Interpolate them to a smooth field over the space, which is already continuous (Minkowski inside, hyperbolic levels, de Sitter outside). Handed matter in the continuum: the facts' probability clouds, evolving under the interpolated field at finite speed (P6). A gauge reading is available because standing is invariant under Lorentz maps fixing A (THE-SPACE Theorem 4.4) and the compass phase is a circle over each point: the directed drive is a connection, and the holonomy once around the loop is the cycle. "Where in the cycle" would then be geometric.
3. **The non-positivity cost.** The chiral path integral is not positive, so equilibrium sampling fails. The directed part of the model's weights breaks detailed balance in the same way (PROOF-DYNAMICS Theorem 4: symmetric weights give an energy and no cycle). Warning for `../cone-model/dynamics-test/ml_pipeline/`: an energy-based or equilibrium likelihood fit recovers the symmetric part only and washes out the cycle. The directed part must be handled analytically.

## A check this suggests

Run the finite-speed cell walk in `../cone-model/py/dynamics.py` and look for a doubler: a spurious mode rotating the opposite way round the compass. Present means the discretisation fights the law and the interpolation route is the fix; absent means the two-layer design already avoids it.

## What does not transfer

Anomaly cancellation as a consistency condition, the particular interpolation construction, and anything about four-dimensional gauge groups or Monte Carlo practice.

## Recommendation

For the session that owns the model: the doubler check first (cheap, standard library). The gauge reading is a research item, not a next step: it would restate the loop drive as a connection with holonomy, and it should be attempted only if the doubler check shows the lattice walk is losing the cycle.
