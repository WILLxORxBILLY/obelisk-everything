# Executable `2031` Verification Scripts

All 21 standalone numerical/algebraic check scripts from `obelisk-v2/2031/` (`check_*.py`), preserved verbatim in `obelisk-v3` so every theorem distilled into [`../../theory/`](../../theory/INDEX.md) has its executable verification script in-repo:

- `check_adaptive_acquisition.py`
- `check_bit_fold.py`
- `check_cell_density_contrasts.py`
- `check_cell_quantum_structure.py`
- `check_certified_boundary_acquisition.py`
- `check_closure_rigidity_and_order_kernels.py`
- `check_entropy_binding_portfolio.py` — owning note: [`entropy-binding-portfolio.md`](../../theory/acquisition/entropy-binding-portfolio.md)
- `check_field_predictive_closure.py`
- `check_four_channel_symmetry.py`
- `check_geometric_dynamics.py`
- `check_information_map_transforms.py`
- `check_interval_acquisition.py`
- `check_memory_and_mediation.py`
- `check_optimal_small_folds.py`
- `check_order_capacity_and_sampling_volume.py`
- `check_persistence_bridge.py`
- `check_predictive_state.py`
- `check_scale_location_information.py` — owning note: [`scale-location-information.md`](../../theory/acquisition/scale-location-information.md)
- `check_setpoint_ledger.py`
- `check_shannon_seams.py`
- `check_small_mass_folds.py`
- `check_spectral_predictive_state.py`

## Maintained v3 suites (run by `python3 tools/check.py --strict`)

Two `unittest` suites here are maintained in v3 rather than archived. `tools/check.py --strict` runs them under the NumPy/SciPy interpreter (`MAINTAINED_CHECKS`) and fails on any skip:

- `check_missing_history_identities.py`: the missing-history theory items (13 tests).
- `check_mediated_acquisition_and_reflection.py`: the two-site acquisition theorem, the three-site loop-sign theorem and its limits, and the reflection/recovery propositions (23 tests). Owning notes: [`mediated-relations-and-reflection-memory.md`](../../theory/dynamics/mediated-relations-and-reflection-memory.md) §§1.10, 2.11 and [`stationary-identifiability-and-loop-sign.md`](../../theory/dynamics/stationary-identifiability-and-loop-sign.md).
- `check_fringe_backflow.py`: the three exact fringe curves (optimized visibility, Ohmic `s = 1` and `s = 3`, Hahn echo versus a nonnegative rate, fringeless classical revival). Owning note: [`fringe-backflow-witness.md`](../../theory/dynamics/fringe-backflow-witness.md).
- `check_turn_master_bucket2.py`: `unittest` runner executing the 5 self-contained `turn-master-1` Bucket 2 checkers ported into this directory (`check_shannon_binding.py` — 15 check groups; `check_shannon_selection.py` — 11 check groups; `check_operational_closure.py` — 8 exact-rational check groups; `check_boundary_response_discover.py`; `check_finite_acquisition.py`). Owning notes: [`shannon-binding-and-interior-obstruction.md`](../../theory/lenses/shannon-binding-and-interior-obstruction.md) and [`boundary-response-and-missing-observation.md`](../../theory/acquisition/boundary-response-and-missing-observation.md).
- `check_turn_master_crypt.py`: `unittest` runner executing the 4 self-contained `turn-master-1` `crypt/2031` context-engineering & validation checkers (`check_local_validation_certificate.py`, `check_observation_strategy_lens.py`, `check_organization_observation_bridge.py`, `check_shared_validation_economics.py` + `exp06_shared_validation.py`). Owning note: [`context-routing-and-validation.md`](../../theory/lenses/context-routing-and-validation.md).

Run either by hand from the repository root: `PYTHONPATH=. .venv/bin/python -m unittest engine.checks_2031.<name>`.

The archived scripts are not collected. Several import v2-only packages (`obelisk_canon`, `obelisk_fold`, `field_transport_closure`) and do not run in a v3 checkout: `check_bit_fold.py`, `check_cell_density_contrasts.py`, `check_field_predictive_closure.py`, `check_four_channel_symmetry.py`, `check_order_capacity_and_sampling_volume.py`, `check_persistence_bridge.py`.
