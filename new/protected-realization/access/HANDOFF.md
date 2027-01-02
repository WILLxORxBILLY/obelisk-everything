# Protected Quantum Codes and Realization · Anonymous S4 execution

**Unrun. No provider job, no experimental counts, no decision.** Only anonymous self-service is in scope. No request was posted to an operator, no account was created or used for quantum access, no charge was incurred and no other circuit's data was substituted. This is a bounded finding about the services checked.

[Offline circuit selector](guest.html) · [Exact Z](tile_Z.qasm) · [Exact X](tile_X.qasm) · [Original pilot](../device/pilot/README.md) · [Checks](replay.log) · [Portable packet](guest.zip)

![Verified logical circuit, including spectators](tile.png)

## What blocks execution

The original [four-site program](../device/pilot/S4_Z.qasm) and [X analysis](../device/pilot/S4_X.qasm) require a coherent gate, a retained actor boundary, four-site readout and eight alternating Z,X pairs of 128 shots each. Every shot counts. The original device target is Helios. Other processors would give replications. A provider may use one ordered job or several. An unordered aggregate of 1,024 shots per setting cannot demonstrate the requested schedule.

| Anonymous candidate | Public capability | Missing condition |
|---|---|---|
| [Quafu](https://quafu.com.cn/en/playground) | Fixed Bell demonstration | [Custom hardware requires sign-in](https://quafu.com.cn/en/coding) |
| [QuantumOS](https://github.com/kannaka-labs/QuantumOS/blob/f320c589018052a688221ca556b1b482919bcf69/tools/qpu-broker/README.md) | Bell, GHZ3 and Grover3, at most 100 hardware shots per job and one real job per visitor per day | Neither S4 circuit is on the guest menu. Even ignoring the menu and batching, ≥21 jobs would be required. |
| [HZMZ](https://spe.hzmusic.tech/quantum) | Editor lists 256, 512, 1,024, 2,048 and 4,096 shots and advertises co-processor fallback | No verified 128-shot, hardware-only path. Its [status API](https://spe.hzmusic.tech/api/quantum-node) shows other workloads. |
| [ProvideQ](https://github.com/ProvideQ/toolbox-server/blob/e3a89f9b3ba4c4e154f32acdfd55dc8ed84adfcc/toolbox/solvers/circuitprocessing/circuitexecution/executor.py) | Custom OpenQASM | The listed execution backends are Aer, Qulacs and noisy Aer. |
| [Tollvex](https://tollvex.com/market/quantum.run) | Custom OpenQASM on IBM, advertises free calls | [Execution requires a key](https://tollvex.com/docs/authentication) and the public form requires sign-in. |
| [Brion](https://brionquantum.com/api-docs) | Fixed public demo | The programmable endpoint requires a key. |
| [Quantum Inspire](https://www.quantuminspire.com/kbase/hello-quantum-world/) | Hardware access | Explicitly excludes anonymous use. |
| [IBM](https://quantum.cloud.ibm.com/docs/en/ibm-quantum-platform/cloud-setup), [Quantinuum](https://docs.quantinuum.com/systems/user_guide/hardware_user_guide/workflow.html) | Programmable QPUs | Require authorized access. |

The missing resource is an anonymous physical job endpoint accepting the two programs with this schedule and retrievable results. There is no mathematical premise in the pilot that forces a provider to make such an endpoint available. The previous [archive analysis](../laboratory/HANDOFF.md) supplies no shots for this experiment.

## A minimal programmable gate extension

The original signed word is JXII with J = XZ = −iY. [Axis.obl](Axis.obl) uses the original comparison matrix. The archived Rust interpreter evaluates (XXII)(ZIII) as JXII and the opposite order with sign reversed. Its square is negative identity. Embedding this word as a Pauli generator and supplying the phase gate T are explicit physical assumptions.

On sites 0,1 write C = S₀ CX₀₁ H₀ in matrix order. Conjugating Z₀ gives X₀, then X₀X₁, then Y₀X₁. Thus

    C T₀ C† = exp(iπ/8) exp(−iπ Y₀ X₁ / 8).

This implements the entire S4 actor up to global phase on every input, including entangled inputs with spectators. The global phase must be tracked if coherently controlling this circuit in another program. In chronological order apply S†, CX, H, T, H, CX, S with all local gates on 0. The X setting adds H then Z on each active site after the barrier since ZH = Ry(−π/2). T† instead of T produces the same Z populations on the reset input but changes X disagreement from (2−√2)/4 to (2+√2)/4. The negative control is checked in [check.py](check.py).

**Sharp costs.** Under exact unitary synthesis with arbitrary local Cliffords, CX and T or T†, with no ancillary resource states, this uses the minimum one T and minimum two CX. A Clifford sends a computational basis input to a stabilizer state, whose Pauli expectations lie in {0,±1}. Here Z₀ has expectation 1/√2. Across the two active sites the target's operator Schmidt coefficients are 2 cos(π/8) and 2 sin(π/8) by orthogonality of the identity and Pauli factors. Local products have rank one and one CX has coefficients √2,√2, invariant under local input and output unitaries. Neither suffices. A one-CX preparation from reset does not implement this operator. The proof compares full unitaries in the stated gate model only. An analog fractional RZZ instead needs one entangling pulse plus wrappers.

**Even a finite menu of dyadic Grover composites is insufficient in general.** For circuits built from H, Gaussian-integer monomial gates, controlled sign flips and standard uniform Grover reflections on powers of two, a common amplitude denominator of the form 2^k √2^h exists after each fixed sequence. Here h counts individual Hadamards. A reflection has dyadic entries. Thus every computational output probability is dyadic. Finite branching with those measurements and rational classical mixing still yields rational probabilities, even conditioning on a nonzero-probability event. The target Z failure probability (2−√2)/4 is irrational. A reduced fraction a/b for √2 would require a² = 2b² with at least one of a,b odd, impossible modulo four. [Access.lean](Access.lean) verifies this residue step and job arithmetic. No approximation lower bound or claim about physical noise follows. Randomizing recorded outputs cannot create the required coherent state.

The digital pilot totals 2,048 T gates, 4,096 CX, 12,288 further one-qubit Clifford gates (four per Z actor, eight per X circuit, equally many Z and X), and 8,192 measured bits. The per-shot Clifford average is six. A native RZZ implementation uses 2,048 entangling pulses. Counts exclude reset, compilation overhead, controls and readout calibration.

## Evidence and reproducibility

A frequency match alone cannot certify a provider. A classical sampler drawing from the same finite joint distribution produces identical statistics under every outcome-only acceptance test. Hardware provenance needs independent evidence from the executing system. Retain original receipts, backend and mapping, timing, settings, all bits and compiled gates plus calibration evidence. For one serial job per batch, [audit.py](audit.py) checks a normalized local folder for internal consistency. It cannot authenticate the provider, infer the executed gate from its name or prove measurement validity. It always labels scores unverified.

Use record.json in the [original scorer format](../laboratory/pilot.py) with execution equal to hardware, backend, layout of four physical indices, variant native, portable or tile, original containing the two portable reference SHA-256 values keyed by Z and X, and compiled containing SHA-256 values for Z.qasm3 and X.qasm3. Add timezone-aware ISO created, running and finished under timestamps for each batch. plan.json contains the same metadata with empty batches, schedule ZX repeated eight times and shots 128. Files 00.job.json through 15.job.json contain sequence, basis and record. Corresponding .raw.json files hold each complete batch. This optional adapter is stricter than the scientific protocol. No synthetic files are delivered as results.

The original rule remains F ≤ 400 with valid controls. The separate G ≤ 391 entanglement check uses the same readouts. [Earlier derivation](../laboratory/HANDOFF.md) gives the measurement assumptions and failure cases.

[Replay](replay.sh) uses Python 3.12, Matplotlib 3.10.8, Playwright 1.62, system Chromium, Lean 4.36.0 and a separate interpreter with Qiskit 2.6.3 and qiskit-ibm-runtime 0.53.0. Use the [archived reader build](../HANDOFF.md). The mock topology with an added RZZ is a compiler test only. No sampler or network call is used in replay.

```sh
cd access
sh replay.sh "$scratch/out" "$reader" "$qpython"
python -B pack.py
```

Parent research commit 23840d131e6fe777732f9742613f476d7703b056. [Refreshed remote heads](heads.tsv). The source [S4 protocol](../device/pilot/README.md) and portable files are included in the ZIP. Larger historical references are in the checkout.
