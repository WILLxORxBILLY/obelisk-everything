# Conditional relationship write

One fixed apex (`apex_alpha = -2`) and `γ = 0.2`. Two contextual sectors are prepared by port clamps from the zero coherent state and from `z = 0`, returned to that same field, and read with one dual probe on the shared edge.

The independent-well arm uses the same writes at `γ = 0`. The reset arm uses the coupled writes and then puts `z` back to the start before the probe.

`run.py` writes `results.json`. `search.py` writes the direct-history readout and the conditional-memory benchmark. `acquire.py` checks that benchmark's homodyne update, the sampled tail estimate on the gap and the lasting shift, the matching controls, and the information per read impulse. The checked claims live in `engine/coherent_bridge/test_conditional_relationship.py`.

The original extrapolations held the sixth measured gap fixed for the hand-return protocol or used a sampled zero-mean slice for the observe cycle. Separate full-state Arb checks now certify both cycles on the exact resolved fixture with the declared binary64 inputs, zero covariance, fresh vacuum reads, and equal priors.

| Cycle | Sufficient reads | Outward error ceiling |
| --- | --- | --- |
| Observe–tap–settle | 337,496 | 0.04999981 |
| Hand return and settle | 344,748 | 0.049999821 |

Preparation and calibration uncertainty would require separate enclosures. See [the theory note, §§8–9](../../theory/dynamics/conditional-relationship-memory.md) and the [replay receipt](certificate-replay.txt). Run both checkers from the repository root with `PYTHONPATH=.` and a Python environment containing NumPy, SciPy and python-flint.

The saved [acquisition output](acquisition_results.json) records the sampled extrapolation and `uniform_certificate_established: false`. The prior output with the historical field names is preserved in Git at `0442e87`.

The [original clearing-drive variant](verify_original_hand_return.py) also encloses the initial clearing impulse at the start of each hand-return cycle. Its replay gives an error below 0.049999814 at 344,748 reads.
