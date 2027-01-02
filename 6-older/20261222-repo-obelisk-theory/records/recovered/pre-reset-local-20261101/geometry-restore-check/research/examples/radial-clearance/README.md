# Two positions, two distances

This first local slice calculates two geometric quantities for two explicitly supplied synthetic positions. It does not simulate a motion law or calculate an Obelisk progress reading.

## Question and expected result

Use a fixed unit cone: A is at height 1; the cone's radius at height h is 1-h. Both positions are shown in one radial half-plane, using equal coordinate scales.

| Quantity | Before | After |
| --- | --- | --- |
| Supplied height | 0.3 | 0.5 |
| Supplied distance from the axis | 0.9 | 0.6 |
| Cone radius at that height | 0.7 | 0.5 |
| Horizontal surface clearance | 0.2 | 0.1 |
| Squared distance from A | 1.3 | 0.61 |

Horizontal clearance is r-(1-h). Distance from A is the Euclidean norm of r and 1-h. Horizontal clearance is not the shortest Euclidean distance to the cone surface.

The [input](input.json) is a declared construction, not observed data. The [independent fixed targets](expected.json) are used by tests, never by the calculation runner. [Provenance](provenance.json) identifies the retained reference relations and their original Git blob identities. No legacy module is loaded at runtime.

## Reproduce locally

From this workspace root:

```bash
python3 -I -B -m unittest discover -s tools -p 'test_*.py' -v
python3 -I -B tools/run_geometry_example.py
```

The runner prints its content-identified folder under ignored `.local/runs/radial-clearance/`. Open that folder's `view.html` directly in a browser; it is self-contained and makes no network requests. The sibling `report.json` holds exact computed outputs and implementation/input fingerprints; `config.json`, `events.jsonl` and `status.json` preserve the run as it happens.

An unchanged configuration reuses a completed intact record without rewriting it. An incomplete or altered record is refused. Changed source/input fingerprints create a different run; old evidence is not silently replaced.

## Limits

The two positions and their shared plane are supplied for this example; their pairing does not adopt a general cell-identity rule. There is no inferred trajectory. No activation, exterior drawing rule, volume, L3 or combined reading is computed. A decrease in these two distances is not an empirical result or an automatically adopted progress score.

Linear arithmetic uses 50-digit decimal arithmetic on supplied decimal coordinates; the Euclidean norm uses binary floating point. The view displays rounded values. Its small equal-scale plot supports axis distances up to 1.25; it is not a general-purpose visualizer.

These checks verify this slice, not the full legacy package, proof corpus or measurement validity. Generated local records are not an off-machine backup. Nothing is uploaded by these commands.
