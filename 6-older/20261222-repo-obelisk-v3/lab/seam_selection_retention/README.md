# Seam selection and phase retention

The [sealed protocol](protocol.md) stages the first lab-only seam selector. It uses the [existing context-loss guard](../../engine/acquisition/shannon_seams.py) and the native Apex tap and checkpoint path. The same scored run compares full-history prediction against an instantaneous probability snapshot for the phase-collision test.

## Research records

The [Shannon source checkpoints](../../reviews/20261124-applied-shannon-closeout.md#source-checkpoints) identify the archive turns, Codex rollouts, Cursor composers, and prior experiments behind the selector. The [stochastic indivisibility provenance](../../theory/dynamics/coherent-polar-bridge.md#5-barandes-stochastic-indivisibility--canons-stateconfiguration-split) identifies the original bridge, the Claude review, the Cursor adoption, and the canon ruling. The [native phase-retention test](../../engine/coherent_bridge/test_apex_engine.py) connects those records to the tap and checkpoint path.

Run from the repo root in the scientific Python environment.

```sh
python -m lab.seam_selection_retention.run --phase smoke
python -m lab.seam_selection_retention.run --phase test
```

The default smoke uses fixed development inputs. The test command regenerates the sealed held-out draw. See the [scored result](RESULTS.md) and [3D Hilbert replay](replay.html). Run `python -m lab.seam_selection_retention.build_replay` to rebuild the replay from the pinned draw and the result.
