# Protected Quantum Codes and Realization · Public hardware records

**S4 status — 0 of 2,048 new shots.** No job was submitted. No pilot verdict. I found public experimental records for the exact angle and extracted an independently testable sign failure. These are other researchers' IBM jobs. They use a different preparation and cannot establish operation on a coherent control. No claim of a protected hardware implementation follows.

[Explore all pairs offline](explorer.html) · [Plate](sign.svg) · [Counts](quarter.csv) · [Sweep](sweep.csv) · [Archive and replay](laboratory.zip) · [Verification log](replay.log) · [Original protocol](../device/pilot/README.md)

![Measured scores from three public IBM job records](sign.png)

## An experimental warning about calibrating the first turn

On the same physical pair in two jobs about an hour apart, the one-gate signed score was large and negative. The two-gate correlator was close to its positive ideal value. This directly matters to the original actor with axis YX. Verifying the endpoint alone can miss a first-turn sign error.

| Pair on ibm_marrakesh | X failures, inputs 0 / 1 | Y parity failures, inputs 0 / 1 | S after one | Y parity failures after two, inputs 0 / 1 | D₂ after two |
|---|---:|---:|---:|---:|---:|
| 10,11 · M1 | 853 / 837 | 817 / 834 | −1.341 | 12 / 29 | +0.959 |
| 10,11 · M2 | 857 / 847 | 796 / 840 | −1.340 | 14 / 25 | +0.961 |
| 14,15 · M1 | 154 / 150 | 157 / 148 | +1.391 | 17 / 21 | +0.962 |
| 14,15 · M2 | 129 / 148 | 191 / 173 | +1.359 | 25 / 18 | +0.957 |
| Ideal expectation | | | +√2 | | +1 |

Each count has denominator 1,000. The CSV is authoritative. The informative comparison is between the two measured signs and their own ideal values. These are distinct observables. A near-unit D₂ does not certify a two-gate process. Original authors already flagged this pair and angle-dependent errors. Our analysis asks whether an endpoint check can validate the signed turn, and uses measured two-bit parity.

**Exact counterexample.** Let U be RZZ(θ), V = Z on target B followed by U. Since Z commutes with U, Vⁿ = Z_Bⁿ Uⁿ. All even powers are identical as operators for any input, measurement or reference. Both X_B and Z_A Y_B change sign after one application. Hence even perfect access to every even power leaves this orientation bit unidentified. A single odd, signed setting with nonzero contrast distinguishes those two hypotheses in expectation. No number of extra even-power shots does. This example is consistent with the observed direction. The records alone cannot diagnose a microscopic Z fault, frame convention, compilation issue or readout error.

## What the archive measures

A is the first physical qubit of each pair, B the second. Prepare A in c = 0 or 1 and B in +. Apply n native RZZ gates at angle θ. Read A in Z and B in X or Y. This is the circuit described by the source code. Its archived histogram uses little-endian classical indices with bit zero printed on the right. For pair j, A has index 2j and B index 2j+1. Average the two preparations equally. Never condition on measured A matching the programmed value.

For one gate count B = 1 in X and measured A xor B = 1 in Y. With four cells of 1,000 shots the total count f gives S = 2 − f/1000. This estimates ⟨X_B⟩ + ⟨Z_A Y_B⟩. After two gates use the two Y cells alone, D₂ = 1 − f₂/1000. In the ideal circuit these are cos θ + sin θ and sin 2θ. The source measures eight pairs in parallel. At π/4 the three jobs supply 12,000 distinct one-gate shots and 6,000 two-gate Y shots. The entire one-gate sweep consumes 144,000 distinct shots including those 12,000. The full archived jobs cover 900,000 shots with a reported aggregate 245 QPU seconds. No prorated resource estimate is assumed.

**Conditional statistical screen.** The two Pauli terms anticommute. In a stabilizer state a Pauli expectation is zero or ±1, and the two terms cannot both have nonzero expectation. Convexity gives |S| ≤ 1 for stabilizer mixtures. Each setting with total variation bias at most ε contributes ≤ 2ε to a signed mean. Thus the noisy interval is ±(1+4ε). Assume a common preparation across analysis bases within each control value, correct Pauli axes, calibrated measurement bias, independent shots within each estimate and stable operation. For simultaneous two-sided bounds over all 24 S and 24 D₂ values, Hoeffding and a union bound give

    d₁ = √(8 log(96/.008)/4000) = 0.137060 rounded up
    d₂ = √(2 log(96/.008)/2000) = 0.096916 rounded up.

S is twice the mean of 4,000 signed outcomes. Dependence across pairs sharing a shot is allowed. At ε = .02 the signed thresholds are ±1.217060. **18 positive, 2 negative, 4 inconclusive** among 24 pair-job rows. The two negative rows are both 10,11. These are retrospective sensitivity calculations. No independent calibration establishes ε here. The source chose some pairs using earlier data. No population inference or confirmatory p-value is claimed. A setting-dependent source could produce a maximal apparent score by separately preparing eigenstates of the requested observables.

## Why a single virtual phase is insufficient on this pair

At each of 12 angles kπ/24 and each programmed control c, form z = ⟨X_B⟩ + i⟨Y_B⟩ from the target marginal. This separate check uses no control-bit postselection. Divide out the expected rotation by setting u = z exp(i(2c−1)θ). Ideal u is 1. For any fixed complex number w, max |u−w| is at least half the diameter of the u values by the triangle inequality. This also bounds the best error after a fixed frame rotation since |exp(iφ)u−1| = |u−exp(−iφ)|. A diameter bound is sharp for two points with unrestricted w.

Allow simultaneous error √(2 log(2·1152/.002)/1000) per signed coordinate across 24×12×2×2 estimates. Hence each empirical complex value lies within 0.236280 of its mean under the sampling assumptions. The maximum observed separation may be selected after inspection. For c = 1 on 10,11 both maxima occur at k = 1 and 10. The diameters 0.971595 and 0.916742 imply **uniform error at least 0.2495 and 0.2220** respectively after subtraction of the radius from half the diameter. The two sampling families together use .01. This bounds the measured response under a rigid rotation model. A separately bounded per-setting TV bias ε can further weaken the latent-response bound by 2√2 ε. Angle-dependent calibration, drift and control-dependent dynamics remain possible. Inspect all pairs in the log. The sweep and the π/4 calculation overlap.

## What would transfer to S4

Use tensor order A,B corresponding to logical sites 1,0. Write H for Hadamard. Let L = H_A ⊗ [Rx(−π/2) Rz(−π/2)]_B. Then up to global phase

    L U |++⟩ = cos(θ/2)|00⟩ + sin(θ/2)|11⟩
    L† Z_B L       = X_B
    L† X_A X_B L   = Z_A Y_B
    L† Z_A Z_B L   = X_A X_B.

The local frames follow directly from the first [S4 circuit](../device/pilot/S4_Z.qasm). Rz(−π/2) on B and Z on A commute through a diagonal interaction. For a noisy channel this relocation requires covariance for those phases and matched local controls. Replacing coherent A by the equal classical mixture is dephasing A in Z. It commutes through ideal U. At the output in the pre-L frame it preserves both score terms and deletes X_A X_B. The same argument holds for channels commuting with that dephasing. Equivalently, for a particular observable O one needs the off-diagonal input contribution Tr[O E((I−Δ_A)ρ)] to vanish. Cross-talk from the seven other pairs, noise changes or coherent non-diagonal effects invalidate a direct transfer. No cross-device equality is assumed.

**Sharp limitation.** Even a perfect score √2 is possible for a separable state, namely the equal mixture above after L. It has ⟨ZZ⟩ = 0 and fidelity 1/2 with the intended coherent state. The coherent state has ⟨ZZ⟩ = 1. Identical joint statistics of the two score observables in their respective archived settings cannot recover this missing coherence. This is an obstruction to treating these records as the four-site experiment.

**No extra shots needed in a future pilot.** Preserve the original rule F ≤ 400 with its stated controls. Separately count G = odd parity in Z + odd parity in X. For any product state ⟨ZZ⟩+⟨XX⟩ ≤ 1 by Cauchy–Schwarz on the two Bloch projections. Convexity gives the same bound for separable states. With 1,024 shots each, the estimator is 2−G/512. Using .002 one-sided error and ε=.02 gives a debit √(log(1/.002)/256) = 0.155807 rounded up, hence **G ≤ 391** excludes separability under the original common-state and calibration assumptions. Together with the original .008 this costs at most .01 by union bound even with reused shots. Expected G is about 149.96 for the ideal coherent state and 661.96 for the separated mixture. This is a prospective secondary test and leaves the primary rule untouched. Neither test establishes full conditional K.

For exact population data a sharper target-fidelity bound uses just the Z histogram and x = ⟨XX⟩. Set a = cos(π/8), b = sin(π/8). The minimum compatible fidelity is

    a² p00 + b² p11 + 2ab max(−√(p00 p11), x/2 − √(p01 p10)).

Indeed x/2 is the sum of the real even and odd anti-diagonal coherences. Each is bounded by the geometric mean of its populations. The minimum allowed even coherence occurs at the displayed maximum and is attained by two positive 2×2 parity blocks for any feasible inputs. This bound ignores the other X marginals. Do not substitute noisy frequencies directly for a confidence limit.

## Source and claim ledger

The primary source is [Digital Fingers Team, θ-Aware, pinned tree](https://github.com/Digital-Fingers-Team/theta-aware/tree/90a7fce792c7a9db96905460c3a3de4352e41e8a). Its [research log](https://github.com/Digital-Fingers-Team/theta-aware/blob/90a7fce792c7a9db96905460c3a3de4352e41e8a/RESEARCH_LOG.md) reports the IBM executions, angle dependence and later calibration drift. The three untouched count files in data are redistributed with the [MIT license](data/LICENSE). Histograms, metadata, job IDs and randomized schedules are internally checkable. I have no independent access to IBM's private job service to authenticate the authors' execution provenance. The repeat shares the same day and machine. No recommendation for a current qubit layout follows.

| Record | Source program | Raw file with provider job ID | UTC start · 14 Oct 2026 |
|---|---|---|---|
| M1 | [05_confirm](https://github.com/Digital-Fingers-Team/theta-aware/blob/90a7fce792c7a9db96905460c3a3de4352e41e8a/05_confirm.py) | [db7sns0r1c5c738l7vm0](data/confirm_db7sns0r1c5c738l7vm0.json) | 18:37:38 |
| K | [13_sweep_kingston](https://github.com/Digital-Fingers-Team/theta-aware/blob/90a7fce792c7a9db96905460c3a3de4352e41e8a/13_sweep_kingston.py) | [db7td8or1c5c738l94d0](data/sweepK_db7td8or1c5c738l94d0.json) | 19:23:59 |
| M2 | [14_sweep_marrakesh_repeat](https://github.com/Digital-Fingers-Team/theta-aware/blob/90a7fce792c7a9db96905460c3a3de4352e41e8a/14_sweep_marrakesh_repeat.py) | [db7td8or1c5c738l94dg](data/sweepM2_db7td8or1c5c738l94dg.json) | 19:39:40 |

[archive.py](archive.py) checks hashes, all 900 randomized metadata entries and all histogram totals, then marginalizes by integer masks. [native.py](native.py) counts from printed characters using the historical Rust reader's [parity table](Parity.obl) and checks 1,200 weighted columns plus four [negative controls](Rejected.obl). Reader judgments cover the readout logic, with numeric weights summed externally. [Pilot.lean](Pilot.lean) checks parity and threshold arithmetic. [verify.py](verify.py) checks matrices, the separable counterexample and scoring boundaries. The proofs and statistical assumptions above remain separate from Lean. The source's conclusions about calibration and our parity analysis answer different questions. No priority claim is made.

The inherited [first-turn device derivation](../device/DEVICE.md), [signed basis](../device/model.py), [historical source trail](../SOURCES.md) and [pilot](../device/pilot/README.md) are pinned at aefbb5dcaa1ee457cae8d753ac0b8788f7bac0dc. [Branch heads](heads.tsv) were refreshed for this increment. Pauli observables, quantum probabilities, hardware gates and confidence calculations belong to the physical implementation layer. They add no primitive metric or probability law to the original comparison grammar.

## Public execution audit

Only public, account-free access was in scope. The search found no verified route supporting the full protocol. This is a bounded access finding. No account was opened, no charge incurred, and no guest workload submitted.

* [Quantinuum](https://docs.quantinuum.com/systems/user_guide/hardware_user_guide/workflow.html) requires authorized access. [IBM Open](https://quantum.cloud.ibm.com/docs/en/ibm-quantum-platform/cloud-setup) requires an account and instance. A free allocation alone does not give anonymous execution.
* [Quafu's guest job](https://quafu.com.cn/en/playground) is a fixed Bell circuit. [Custom hardware](https://quafu.com.cn/en/coding) requires sign-in. The [QuantumOS operator account](https://openwitness.net/p/9955) describes a limit of 100 shots per job and one real job per visitor per day.
* [HZMZ](https://spe.hzmusic.tech/quantum) advertised a hybrid fallback. Its public form listed 256, 512, 1,024, 2,048 and 4,096 shots, with no verified hardware-only option for 128-shot batches. The interactive browser failed to initialize. Only published information and the page's static form were inspected. Splitting larger histograms after execution would lose the requested acquisition order.

### Exact requirement for a future run

The remaining resource is a public processor accepting both four-site circuits, preserving the actor boundary and measured bit layout with independently calibrated controls. It must return a verifiable hardware job record and all outcomes for eight ordered Z,X pairs of 128 shots each. Preserve the executed circuit, backend, layout, batch order, times, shot records, control calibration and job metadata. Result array position alone does not prove execution order. A different processor is a replication. Simulator fallback, an averaged Bell demo or recycled archival shots are ineligible.

The original files in [pilot](../device/pilot/) require one variable-angle RZZ each. For a standard QASM 2 replication, [Z](portable_Z.qasm) and [X](portable_X.qasm) use CX–Rz–CX. That costs 4,096 CX applications over 2,048 shots instead of 2,048 fractional interactions. [Operator checks](qasm_check.py) verify all 16 columns up to global phase and four readouts on offline IBM topology snapshots. They use two CZ per shot after compilation. The counts exclude calibration and routing outside the chosen layout. No evidence about the noise of this different implementation is transferred from the raw archive.

The offline scorer accepts a JSON object with format S4-raw-v1, order c3c2c1c0 and a batches array. Each batch has a zero-based sequence, basis Z or X, unique record string identifying the job and batch, and shots as an array of 128 four-bit strings. Run `python pilot.py path/to/record.json`. The scorer has no live submitting or authentication capability. Auditing provenance and calibration is a separate step. No postselection or adaptive stopping is allowed.

### Replay

Extract laboratory.zip into an empty directory and check `sha256sum -c SHA256SUMS` there. The archive includes the parent pilot and reader model. The extended research links above refer to the checkout. Use the [reader build](../HANDOFF.md) from the checkout. Versions used were CPython 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, Playwright 1.62.0, Chromium at /usr/bin/chromium and Lean 4.36.0. The separate Qiskit interpreter uses Qiskit 2.6.3 and qiskit-ibm-runtime 0.53.0. No login, provider job or third-party submission script is used.

```sh
cd laboratory
sh replay.sh "$scratch/out" "$reader" "$qpython"
python -B pack.py
```
