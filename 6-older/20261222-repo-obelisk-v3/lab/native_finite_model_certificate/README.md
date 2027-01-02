# Native finite-model certificate

The fixed eight-cell A-enabled configuration has certified rank-62 and rank-60 charts on `[0, 1]`, with 200 steps and the same two declared classical observations. [Manifest](manifest.json) · [Theory and error accounts](../../theory/dynamics/port-supported-finite-model.md)

- **96→62.** The accepted [parent certificate](results.json) bounds the public port mean by `1.483e-6`. [Validator](run_native_verification.py)
- **96→62→60.** Signed Bernstein comparison and independent numerical enclosures give a composed public port-mean bound of `4.695e-4` and a conditional forecast KL sum of at most `3.064e-6`. The earlier scalar forecast refused at `1.080e-3` and remains in the record as a failed sufficient gate. [Paired certificate](paired_witness_62_to_60_results.json) · [Verifier](run_paired_witness_62_to_60.py) · [Replay receipt](paired-certificate-replay.txt)

The public [operating entry point](../../engine/coherent_bridge/certified_finite_model.py) requires the certified schedule for both ranks. The rank-60 path checks the archive, parent record, and regenerated witness fingerprints. Replay uses the accepted external package and the local resolved configuration. Reduction is relative to the declared finite model. Resolved-space and continuum errors require separate bounds.

The rank-62 runtime accepts the certified 200-step grid on `[0, 1]` and replays the two recorded observations at times 0.5 and 1. With the native proof package installed, run the schedule and replay tests from the repository root.

```sh
python -m unittest engine.coherent_bridge.test_certified_schedule lab.native_finite_model_certificate.test_certified_replay
```
