# Verification and scope

[Derivation](Report.md) · [Interactive viewer](Study.html) · [Rebuild](reproduce.sh)

## Evidence used

* The [whole-computer synthesis](../../../Downloads/08-Whole-Computer-Multi-Agent-and-Frontier-Synthesis.pdf) distinguishes witnessed comparison, availability of generated questions, operational permissions and chart calibration. This study tests availability and calibration separately.
* The [ArkenOS transcript](../../../Downloads/arkenos%20.obl.pdf) and live files [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md), [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) establish the vocabulary. The arrow across two spaces, adjointness and the identification with three records are explicit hypotheses or constructions of this study.
* The [finite-label problem](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/POST.md) and [previous study](../otherness-01a290db/Boundary.md) provide the path incidence. Only the symmetric single component is used for the six-bit realization. The full spin-chain operator, lattice translation, braiding of particles and gauging are outside the conclusion. The three-record chart follows the [established numeric convention](../wiring-01a290db/Report.md). The old [action obstruction](../action-01a290db/Report.md) remains relevant to repeated sign and mark operations.

## Independent checks

1. [Replay](audit/replay.py) and [additional replay](audit/more.py) compare 376 and 8 earlier saved native requests with their stored replies. [Log](audit/replay.log) and [additional log](audit/more.log). This coverage is limited to the named studies in those scripts.
2. [Lean probe](proof/Probe.lean) imports the guarded modules and prints the dependencies of 19 results plus the library recovery criterion. [Dependency output](proof/check.log). The symmetric six-bit bound is an injection of three Boolean pairs. The two-sided result is stated directly on comparisons. The twist computation uses the actual B12 and B23 and the square theorem. The eligibility classification, rank generalization, stabilizer and program counts are written arguments or exhaustive calculations.
3. [Obelisk source](proof/Bridge.obl) uses the six-port comparison table. [Certificate](proof/Bridge.cert.json) and [generated Lean](proof/Bridge.lean) check 61 declarations. The comparison outcomes of each difference are evaluated against zero, with a separate unequal pair. This checks the three-turn implementation. It does not certify a scheduling law.
4. [Exact construction](native/experiment.py) uses integer bits for L,C,R,D,E,F in increasing significance. It tests all 4,096 input pairs, all 1,536 ordered pairs comparing positively after the map, all 8 and 1,024 self-adjoint binary maps in dimensions two and four, and the shorter turn words. [Braid search](native/braid.py) and [menu search](native/menu.py) enumerate the images and close linear spans by binary elimination. [Calculation log](audit/experiment.log) and [menu log](audit/menu.log). Every native finite request has both an expected-hash replay and a local core_compile result. [Final audit](audit/final.log).
5. [Viewer test](audit/visual.js) evaluates all inputs, probe combinations and seed pairs against the generated data. [Log](audit/visual.log) · [Static view](preview.png). The interactive view is offline. Colors mark changed outputs and surviving hypotheses. The lines depict algebraic order only.

Run `bash reproduce.sh` from this folder on the shared machine. The scripts require the existing native launchers and the previous study's cached Lean and language tools. All generated results stay here. No Lake build. Run `bash preview.sh` separately to regenerate the optional browser preview.

[Independent check](audit/independent.py) reconstructs the two placements from stored tables and verifies the common invariant quotient and the literal eight-term formula. [Result](audit/independent.log).
