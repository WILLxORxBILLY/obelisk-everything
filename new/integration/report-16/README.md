# Integration 16 · What survives the walk?

Continuing [Report 15](../report-15/README.md) at 2b3e1202d7 · [Interactive atlas](index.html) · [Isolated replay log](certificates/replay.log)

**A receiver can postpone distinctions until the next reading, provided the remaining legal suffixes can resolve them.** It also has to retain enough space to undo each actual input. These two conditions interact, even for three readings. In the six-bin experiment this produces a common closed observer in 15 bits or qubits, including rejection on protected failure. Demanding refusal of every invalid input word raises the price to 16. A bypass delivering a perfect copy can defeat either observer.

## Results and remaining gaps

| Question | Answer | Where the assumptions enter |
|---|---|---|
| Noisy receipt and six-step completion, sharp phase, known start | **1,044–1,092** quantum dimensions, nine multiples of six left. Classical 2,688 | [01 · One common Walsh clock and a quartic trace converse](01-clock.md). Joint error $2/11$, all stops through 36. No hardware selector |
| Reconstruction on the whole 21- and 24-unit fibres | 25,532 possibilities. **7** adaptive or **8** fixed captures. **10** for the prescribed service or an open real fibre | [02 · Physical measures and causal adversary](02-pairfold.md). Three stationary cumulative taps, order within a tick selectable, strict standard tolerance $1/(512Q)$ |
| Decide the last corner sign | **3** reads. **4** points or dimensions for the specified three-port order | [02 · Decision](02-pairfold.md). The installation receives actual numbers |
| Full table or rejection, 14 opportunities | **27,551–27,569** in either model. **64,086** exactly for full invalid-word refusal | [03 · Live spaces and the four-ray obstruction](03-service.md). The first interval assumes one common detected failure letter with arbitrary later packets |
| Independent 81-unit subfamily | **15** for completion, **2,344** for all signs or rejection, **5,759** with stage and live-prefix service | [03 · A matching construction](03-service.md). The source supplies actual ordered opportunities |
| Restore the physical preparation | **127,660** states for the whole-table trajectory through four, including six necessary hidden copies at $Q=21$ | [04 · Where inversion loses information](04-restoration.md). The plant has the input. A fixed age and fixed margins already make its update injective |
| Ask for a subset of signs before or after one measurement | Exact joint guessing laws. At dimension 32 the whole-word success is $1/512$ for the canonical spin state versus $1/32$ unrestricted | [05 · Projection, information and decision](05-spin.md). Clean addressed access and one declared preparation |

The quantum clock interval improves both endpoints of 720–1,152. At fixed binary width it settles the question at **11 qubits**. No equality claim is made for either open integer interval.

## Dependency and trust boundaries

~~~text
declared margins + preparation  →  deterministic mass bank  →  actual advances
                                                ↓
requested tick and tap   →   physical comparison with the actual pickup
                                                ↓
                        verified number, advance or detected loss
                                                ↓
                       one blank and a gate per delivered letter
                                                ↓
                    one final answer under the declared reward

separate alternatives
known initial phase + receipt  →  unmarked steps  →  joint noisy read
addressed binary captures      →  charged loader  →  one spin challenge
~~~

The issuer, progress, calibration and independent monitoring are interfaces in these prices. No universal apparatus price follows from the mass law. Removing the monitor admits the tied physical histories in Chapter 03. [Blueprint 15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f7cb29b157/new/blueprint-pairfold/ACCESS.md) supplies a concrete, separately charged realization on a declared bank. Its guarded program uses 1,318 profile slots, 99,924 forward operations including load and the same number in reverse. The independent pickup at the second contact can give 33, 17 or zero on numerically tied trials. Redirecting both the live item and its monitor breaks that independence. [Observer 38](https://github.com/WILLxORxBILLY/obelisk-everything/blob/783c560298/new/observer-composition/REPORT-38.md) separates route calibration from common routing. [Dynamical grounding](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1de3bbdb96/new/dynamical-grounding/Inverse.md) also allows the placement and preparation map to vary. Here both the physical coordinates and the test menu are fixed. Origin, historical, entropy and interchange pins are at their points of use. Branch surveys at [opening](opening.tsv), [interface review](interface.tsv) and [closing](closing.tsv) record provenance only.

## Replay

Use the pinned Rust engine, Lean 4.36.0 and Python with NumPy and SymPy. From this directory set B to the absolute path of the built obelisk-lang, then run

~~~sh
bash local.sh
bash verify.sh --render
~~~

The first runs this report. The second includes the earlier verification chain and adds Playwright with Chromium on PATH to exercise the offline atlas. The bundle root lists the additional dependencies for earlier reports. No server, solver, downloaded inputs or browser connection are needed for the local mathematical checks. Regeneration of HTML uses python3 -B build.py --write. Optional certificate search in [finddual.py](finddual.py) with argument 173/64 uses Clarabel and writes a certificate on a disposable copy. Verification takes only the delivered factors.

* [Exact clock](clock.py) and [dual verifier](cones.py) check Gaussian rational scores and 45 certificates, including every residual coefficient.
* [Mass](fold.py), [policy](game.py), [independent adversary](adversary.py), [cube](service.py) and [whole-fibre compiler](transport.py) use finite data and explicit witnesses. The 1,534-leaf adversary and gate tables are independently checkable without the searches. The signed Pauli checks use exactly representable small Gaussian integers.
* [PairFold.lean](PairFold.lean) is the original fold. [Price.lean](Price.lean) proves 14 supporting statements, including the integer decoder from its specified equations and the failed-space recurrence from its growth hypothesis. [Evidence.obl](Evidence.obl) uses native words for the delivered contact and the compiled sign decision on all 138 triples. [The generator](native16.py) supplies the finite rows. All 14 individual judgment reversals fail as required. [Log](certificates/finite.log).
* The continuum, operator, information, optimality and transport arguments are written proofs. The formal controls do not certify those full arguments or establish that a particular physical tap is trustworthy. No new primitive is assumed.

[Clock](figures/01-clock.png) · [Walk](figures/02-walk.png) · [Noise](figures/03-noise.png) · [Receipt](figures/04-receipt.png) · [Undo](figures/05-undo.png) · [Spin game](figures/06-spin.png) · [Four reads](figures/07-walk.png) · [Broken coincidence](figures/08-undo.png) · [Joint observer](figures/09-merge.png)
