# December 21 Beal thread

**[Exact attainment at every size](Proof.md)** · [Sharp minimum budget](Budget.md) · [Lean residual lemmas](Bounds.lean) · [Integer proof check](Windows.py) · [Output](proof.log)

[Recovering the F18 experiment and certificates](Experiment.md) · [Exact solver](Certificates.py) · [Replay through 40](certificates.log) · [Investigation log](../LOG.md)

[How much an exact selector must remember](Memory.md) · [Selection entropy and renewal clock](predictive/Clock.md) · [Minimum states, reversal and stationary stability](predictive/README.md) · [Periodic exceptions](predictive/Cycles.md) · [Rational moments and the prime restriction](prime/README.md) · [Decoder](prime/Decoder.py)

Archive references use the December 28 consolidation at d92abba426b55635cc47e15e88d22c280556e9bf. The [midnight-to-morning synthesis](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) and [T03](../../../recovery-20261228/reports/RECOVERED-THREADS.md.parts) are evidence from recorded viewports. Concatenate the three numbered parts in order and search for each T03-B number. Capture offsets differ from answer times. The [December 23 work](../../../beal-pickup-20261223/LEDGER.md) is a separate source.

## Reproduce the F18 proof

Python 3.12.14 with python-flint 0.9.0 and numpy 2.3.5, Lean 4.36.0. Run `python3 -B Certificates.py` and `sh proof.sh` here. Both exited 0 locally. The inverse is only a proposal. All its decisive residuals and signs are checked with integers. The proof for unbounded sizes uses the explicit error estimates in §4 of [Proof](Proof.md). Kernel dependencies are printed in [proof.log](proof.log). No custom axiom or proof hole was added.
