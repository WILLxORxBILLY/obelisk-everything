# Sharp coherent horizon

Read [Proof.md](Proof.md) for the mathematical proof. [FifthTick.svg](FifthTick.svg) displays the monitored d=2 example. The orange branch first reaches a fourth site at depth five.

Run `sh verify.sh` inside the study directory with the existing toolchain and neighboring read-only Lean objects. The single new mathematical source is Horizon.lean. Probe.lean is a separate guarded continuation check. Running `exact.py` regenerates the native inputs and results, while verify.py checks the stored expected digests. No build step is used.

## Levels of verification

* The complete argument is in Proof.md. Every additional hypothesis of the compressed model is derived there, including phase regularity and scalar compression when spectral multiplicities persist.
* In Horizon.lean, Sharp.bondSeparation checks the implication from vanishing of the finite mixed tests to a decomposition with permanent one-sided invisibility. Its hypotheses include the spectral data, response identities and operator alphabet. Sharp.split is the spectral argument. ReturnBudget.ticks certifies the splice count from its linear data. Small.minimum and Small.attained use the concrete d=2 pair. The file imports ClockReduction, whose local object depends on ConfinementClock in the neighboring lean-clock study. Those dependencies are identified in imports.sha256.
* The native core receipts cover the exact rotation and conditional probabilities, the two-Kraus monitored process, and the finite probe repair. The local replay covers recovery, memory and analyze. All digests and checks are in verified.log. The Python replay separately builds the full twelve-slot matrix and computes word effects using fractions. It checks the general lower family for d from 2 through 100. The general lower proof is symbolic.
* The prior study's request replays are in rechecks. The three neighboring arithmetic fixtures matched their stored outputs. No inference here depends on a neighboring source audit or the exploratory numerical searches.
