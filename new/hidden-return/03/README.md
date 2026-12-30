# Hidden return 03 · What can a record do?

[Report with Appendix A, 23 pages](Report-03.pdf) · [Main proofs](REPORT-03.md) · [Gate and receipt proofs](FAULTS.md) · [Ledger](LEDGER.md) · [Earlier studies](../README.md)

**A finite closed classical outcome machine either fits at predictive rank or fails at every finite size.** See Theorem 03.7 for the contract and two exact tests. Theorem 03.10 gives the sharp storage rate for a finite pulse transcript. Appendix A separates bounded deterministic faults, bounded stochastic machines and mixtures whose persistent type is uncharged.

## Open the atlas

Save the [standalone HTML](atlas/index.html) and open it locally. Everything is embedded. The [five print plates](atlas/Atlas-03.pdf) can be read alongside it.

1. **Two-phase delay.** Play to tick six. The state advances on a call even when the sign stays still. Switch between call parity and actual move parity. Compare the calibrated recovery ratio and the minimum closed copies. With actual parity, U alone eventually achieves 3/2. For ratio 1 select all seven. In the calibrated example the private phase starts at zero for either sign.
2. **Twelve-phase cancellation.** Choose U. Watch its entire measured contrast vanish. Add V. Change the call law to 47/100 or 49/100. The chance of advancing on a call changes, and its product with the call probability stays at the exceptional rate. The Gram here only tests the specified one-dimensional perturbation.
3. **Four pasts.** Start at tick zero, then install the second panel by advancing once. Turn on the third inquiry at tick two. The Gram gains a direction, the number of point types stays eight and the forced answers split. Panel times here schedule calibration, with separate fresh trials.
4. **Eight states.** Toggle pulses and vary the error probability. The rank and type diagram for the selected word differ from the cost of supporting the whole switch menu. At six attempts with q = 1/4 the observer needs 300 records. The closed transcript control gives a state interval from 129 to 512 for zero tolerance and 66 to 272 for TV at most 1/10. At full refresh the exact answer is 128.
5. **Signed return.** Alternate forward and backward views. The mark returns while the original actor remains. Rotate the scalar chart and switch to its fold. Compare the extra linear dimension with the three reachable live configurations.

Gold follows one possible trajectory selected by terminal conditioning and successive maximum backward probabilities, with first-index ties. It is an illustration and does not enter the inference. A stationary actuator edge is illustrated by an agreeing matched guest. The command and receipt rows give a consistent choice, not a unique inference. The posterior uses the specified initial past and final sign. The calibration panel uses separate fresh runs on the displayed extreme laws. A highlighted cell locates the history's indices, even if its weight under an extreme law is zero. Exact TV ratios concern the full perturbation space with fixed margins.

## Figure and data index

| Plate | Export | Source |
|---|---|---|
| 01 · Delayed call and sign | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Native path](native/Delayed.obl), [256 maps](data/actuators.csv) |
| 02 · Forecast, smoothing, intervention | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [168 paths](data/paths.json), [posterior generator](panels.py) |
| 03 · Receipt loss and cancellation | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Envelopes](data/bounds.csv), [phase](data/phase.csv), [response](data/resonance.csv), [interpolants](data/dictionary.csv), [mixtures](data/types.csv) |
| 04 · Observer and reversible execution | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Memory](../02/data/memory.csv), [copies](data/capacity.csv), [permutations](data/permutations.json), [tapes](data/tapes.csv) |
| 05 · Defect and fold | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Grams](data/gram.csv), [ranks](data/ranks.csv), [algebra](gram.py) |

[Template](atlas.template.html) · [Builder](build.py) · [Plot source](plates.py) · [Calibrated multipliers](data/signals.csv) · [Fixed-phase minima](data/receipts.csv) · [Reduced processes](data/realization.csv) · [Guest sign languages](data/guest_language.csv)

In the phase and resonance tables a pair of integers denotes the coefficients of 1 and √3. The indicated quantities are multiplied by three. The paths JSON stores rational arrays of forecasts, smoothed laws, backward likelihoods and forward and reverse conditional rows. In contrast to the column convention of the paper, a path transition array is indexed by source then destination. In the tape file n counts transitions. Bank and mass are left empty beyond n = 12 where only combinatorial bounds are computed. The realization file tests the exponent in §5. A dash indicates a singular action for which the mask is undefined. CSV fractions and algebraic formulas are the exact source. The display rounds and uses floating-point geometry and binary logarithms.

## Replay

Use a working copy. In the portable archive start at the directory containing PUBLICATION.txt. The archive includes the historical compiler, stand-in core and Lean source dependencies under inputs. The three checksum levels refer to different roots. They verify the download before regeneration.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 03
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-build-03"
~~~

In a checkout start in this 03 directory and use the last two commands with a fresh absolute scratch path outside the repository. The [replay](replay.sh) rebuilds from sources and regenerates data, logs, native receipts and graphics in place. The Python computations alone can be run from this directory with the following commands.

~~~sh
python3 -B recovery.py
python3 -B stochastic.py
python3 -B machines.py
python3 -B gram.py
python3 -B realize.py
python3 -B tape.py
python3 -B panels.py
~~~

The replay used Python 3.12.14 with [these packages](requirements.txt), Lean 4.36.0, Rust and Cargo 1.91.1, Chromium on PATH, Pandoc, XeLaTeX with Latin Modern and the packages in [report.sh](checks/report.sh), Poppler and Linux command line tools. The archive includes source inputs, with no browser binary, registry cache or platform SDKs. With crates cached set CARGO_NET_OFFLINE=true. Versions and system paths can change diagnostic or rendering bytes. [Run log](checks/run.log) · [Browser receipt](checks/browser.log) · [Proof output](proof/Retention.log).

**Certificate boundary.** The pinned compiler emits Lean but its raw certify step exits 2 at the unavailable StandardComplexity import. [Native checks](checks/native.sh) require precisely that diagnostic, retain the raw outputs and remove only that import in the separately checked copies. All 18 adapted judgments and 17 independent Lean lemmas check. The universal mathematical arguments are written proofs. See the [ledger](LEDGER.md) for what each test covers.
