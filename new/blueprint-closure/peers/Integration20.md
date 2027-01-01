# Integration 20 · The price of a reusable decision

[Offline interactive atlas](index.html) · [Joint theorem](02-joint.md) · [Small exact solution](04-full.md) · [Fresh replay](data/replay.log)

A future answer table can be a sufficient statistic and still fail as a reversible state. On the measured rank-six service a point merger must respect whole calibration cycles. A quantum encoding can identify individual Fourier directions of different cycles. A contribution monitor then forces copies of the surviving record, including copies that will ultimately be rejected. The distinction matters even after the final side input has been removed.

## What is exact

Let $N$ be the number of distinguishable successful values, $b$ the independent payload size, $d$ the optimal live record in units without payload, and $M=2^n(h+1)$ for an exact roster of $n$ roles with up to $h$ extra opportunities. Under the [stated finite contract](01-contract.md) the least closed dimension is

$$
                          b[N+(M-1)d].
$$

One successful bank expands to the whole answer. The $M-1$ other witness spans all pass through a common reversible failure transition. The live cost is a simultaneous invariant partition or Gram minimum, with exact same-reply separation, a public entropy constraint and a worst-case game. The guessing game attains the worst regret over all bounded payoffs on the declared variable.

| Example per payload unit, six roles and seven-event deadline | Classical | Quantum |
|---|---:|---:|
| 64 inputs, record 10, no late reply | 8,192 | 8,192 |
| One paid sign, sign regret at most 2/5 | 8,192 | 5,144 |
| Same, full-input regret at most 2/5 | 8,192 | 5,398 |
| 14-input fixed cell, four paid bits, exact sign | 1,792 | 649 |
| Same cell and replies, exact offline full input | 1,792 | 1,792 |

All rows require **exact** all-context late responses including refusals. Regret applies to the earlier interrupt. A valid finish closes the paid block before the question. Arithmetic, external source, monitoring alphabet, setup and buses are itemized separately. This is a mathematical model with deterministic histories and no private hardware lottery. Quantum terminal decision probabilities and optional classical terminal coins are explicit. The quantum optimum assumes exact phase-sensitive reissue, a pure encoding, arbitrary finite-dimensional unitaries and a common payload-preserving interrupt. No physical identification is claimed.

Change the access rule to independently testable additional rosters per reply as in [§06](06-episodes.md) and **zero extra replies uniquely minimizes memory** in both models. Thus the fixed-budget separation can coexist with no advantage at the optimum over budgets. The comparison depends on which checks can be demanded at the same cut.

## Proof and evidence map

1. [Inputs, legal language and installed arithmetic](01-contract.md) fixes the measured law and the resource ledger.
2. [Exact joint price](02-joint.md) gives necessity and construction for arbitrary finite side maps under this protocol. Pairwise compatibility can fail transitivity. Cancellation before a shared suffix can defeat a predictive merger.
3. [Fourier and decision theorem](03-modes.md) gives an exact spectral allocation test and a rational cut dual. With one paid sign the limiting live widths are 48 classical and 40 quantum for every one of the 17 nonconstant descending records.
4. [Full-input thresholds and seven panel lengths](04-full.md) solves the entire one-sign decision curve on all records. Two of 218 threshold calculations require a strict correction to uniform amplitude sharing. The 14-input sign game is solved for every installed panel length, including all breakpoints.
5. [Public information and paid legality](05-information.md) identifies the exact loss of the December crossing, and what a promised guard would give away.
6. [Separate episodes](06-episodes.md) proves when the multipliers compose. Requiring the individual verdicts is a substantive extra hypothesis.

~~~text
Weighted phases → six private taps → calibrated x → descending public f
                                      │                 │
                                protected code ← same weighted cells
                                      │
               issued D or inverse → code for current value
                                      │
                contribution word → reversible verdict banks → offline game
                                      │
                       valid paid block or common failure
                                      ↓
                          closed FINISH → late guard, reader and payload
~~~

[Joint prices](figures/01-game.png) · [Paid panels](figures/02-queries.png) · [Fourier modes](figures/03-modes.png) · [Roster](figures/04-word.png) · [512 phases](figures/05-info.png) · [Refusals](figures/06-guarded.png) · [Repeated monitors](figures/07-episodes.png)

## Pinned dependencies and corrections

* [Integration 19](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-19) separates learning a frame from verifying a proposal. The present unit calls are identical on E and U and cannot do either task. The parity-residue price uses a different alphabet from its noisy majority clock. [Integration 18 §02](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-18/02-borrow.md) gives the two-way suffix method.
* [Entropy 36](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked) supplies packet.csv and descent.json, copied by Git object. The replay reconstructs the tap schedule, exact covers and sign counts. The projected calibration is different from advancing the phase.
* [Blueprint 19](https://github.com/WILLxORxBILLY/obelisk-everything/tree/e847cb5957ee26e426e0e5ac0ec94edfcda7a272/new/blueprint-transport) supplies the exact chart, registered programs and assignment prices. Five turns are sharp on clean ingress, seven on the specified full map. We check both maps and the unit equations. Its body costs are source-reported.
* [Transport–Entropy](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2bbb6a3ee4647e70c859414db352a831e4e39982/new/joint-acquisition-frontier/Transport-Entropy.md) factors the defect. Uniform-input linear entropy formulas cannot replace the counted law. A subspace of dimension $u$ contains $2^u-1$ nonzero masks and only $u$ independent ones.
* [Papers 07](https://github.com/WILLxORxBILLY/obelisk-everything/tree/db0d13cc71836c320bbcb49ae11a5304748e7156/new/correspondences/07) supplies the conditional roster language and padded witnesses. Its numerical insertion counterexample rules out inferring the required event alphabet. Here the witnesses carry entire game subspaces and the common failing suffix forces them to coexist with an expanded success bank.

## Reproduce

Run from this directory in the repository or the distributed source archive.

~~~sh
bash replay-engine.sh --render
~~~

This checks the [engine source hashes](inputs/engine.txt), builds with Cargo and runs all controls. Without --render the atlas is checked byte for byte and no browser is needed. With an existing executable set OBELISK to its absolute path and use bash verify.sh. The isolated replay used Rust 1.90.0, Python 3.12.14, Lean 4.36.0 with Std, Bash and coreutils. The locked Cargo dependencies must be available. Python Playwright and Chromium on PATH regenerate the figures.

[Joint.lean](Joint.lean) checks 12 supporting statements including cancellation, period obstruction, normalized crossing, joint arithmetic and the 40-word small monitor. [Joint.obl](Joint.obl) checks the five-turn lift and inverse, conserved sign, nonlinear public label, guard and a two-role monitor. The nine original judgments pass, and reversing each individually gives exit 2 with only that rejection. The Rust compiler uses the collection's documented **obelisk-core stand-in** for receipt and comparison space. This replay does not validate an unavailable original core. [Python controls](audit.py) additionally exhaust the installed E/U unit arithmetic. [frontier.py](frontier.py), [thresholds.py](thresholds.py) and [witness.py](witness.py) verify cut inequalities, integral flows, rational brackets and exact cyclic constructions. General dimension, operator and measurement proofs are written arguments. The finite feasibility criteria cover arbitrary fixed panels. Compact evaluated curves here concern one paid sign on the full orbit and the seven nested sign panels on the fixed cell. No global optimum over arbitrary source alphabets or unbounded streams is claimed.
