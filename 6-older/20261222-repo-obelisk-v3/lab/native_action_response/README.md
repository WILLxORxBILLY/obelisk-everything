# Native Action-Response Pilot

**Status:** `explore` (BLOCKED). Verdict: `NULL`.

## Summary

This pilot investigated hidden actuator fault detection on a 12-oscillator network comparing native forecaster templates against ordinary models.

> [!WARNING]
> This suite is **BLOCKED** and does not constitute a valid Obelisk test:
> 1. `run.py` exits immediately because its simulator dependency was located in `lab/_invalid/` (quarantined).
> 2. The $L_2$ gate was applied outside `ObeliskSystem`, violating ruling `[R-037]` (activation must be read from state).
> 3. Historical `results.json` predate `[R-037]` and are preserved for provenance only.

See [`manifest.json`](manifest.json) and [`protocol.md`](protocol.md) for full protocol definitions and historical provenance.
