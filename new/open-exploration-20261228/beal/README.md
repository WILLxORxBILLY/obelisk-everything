# December 21 Beal thread

The tail is the entire optimal error for every m. An independent count can match the infinite law conditioned on J≤m exactly. Even domination requires a maximum of 2m requests from m=5 onward. The proof first constructs a positive solution, then separates every shorter mixture with two signed expectations.

**[Exact attainment at every size](Proof.md)** · [Sharp minimum budget](Budget.md) · [Lean residual lemmas](Bounds.lean) · [Integer proof check](Windows.py) · [Output](proof.log)

[Recovering the F18 experiment and certificates](Experiment.md) · [Exact solver](Certificates.py) · [Replay through 40](certificates.log) · [Investigation log](../LOG.md)

[How much an exact selector must remember](Memory.md) · [Selection entropy and renewal clock](predictive/Clock.md) · [Minimum states, reversal and stationary stability](predictive/README.md) · [Periodic exceptions](predictive/Cycles.md) · [Rational moments and the prime restriction](prime/README.md) · [Decoder](prime/Decoder.py)

[Native checks and historical controls](Native.md) · [Two-pair count](Count.lean) · [Probe loss](Records.obl) · [Four phases](Future.obl) · [Moment collisions](Moments.obl) · [Native log](native.log)

Archive references use the December 28 consolidation at d92abba426b55635cc47e15e88d22c280556e9bf. The [midnight-to-morning synthesis](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) and [T03](../../../recovery-20261228/reports/RECOVERED-THREADS.md.parts) are evidence from recorded viewports. Concatenate the three numbered parts in order and search for each T03-B number. Capture offsets differ from answer times. The [December 23 work](../../../beal-pickup-20261223/LEDGER.md) is a separate source.

## Reproduce the F18 proof

Python 3.12.14 with python-flint 0.9.0 and numpy 2.3.5, Lean 4.36.0. Run `python3 -B Certificates.py` and `sh proof.sh` here. Both exited 0 locally. The inverse is only a proposal. All its decisive residuals and signs are checked with integers. The proof for unbounded sizes uses the explicit error estimates in §4 of [Proof](Proof.md). Kernel dependencies are printed in [proof.log](proof.log). No custom axiom or proof hole was added.

For the entire study, set B to the absolute path of the Rust evaluator built per [the consolidated recipe](../REPLAY.md) and run [sh replay.sh](replay.sh) from this directory. The [complete local run](replay.log) exited 0, including comparisons with the saved outputs. The evaluator uses the consolidated stand-in for the absent original v8 dependency. The archived decoder's Boolean type issue and the lossless replay adjustment are documented in [Native](Native.md).

## What remains open here

The minimum support of the independent selector lies between 3m/4−O(log m) and m+1. Exact entropy minimization over the selector family remains separate. The proof of positivity uses a finite verification and analytic estimates, with the final residual implications checked in Lean. A full formalization and an independent priority assessment remain open. Nothing in this experiment obliges the underlying expression to request a turn, choose a uniform actor, retain a particular clock, or minimize its predictive memory.
