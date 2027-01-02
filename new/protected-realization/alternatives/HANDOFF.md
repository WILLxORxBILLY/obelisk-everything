# Protected Quantum Codes and Realization · Alternative hardware for S4

**0 of 2,048 shots. No submission.** I found no documented anonymous route combining custom circuits, guaranteed physical execution and independent verification. No account, payment, outreach or simulation was used for the experiment. There is no pilot verdict. This is a finding about the services checked. Other services may exist.

[Access ledger](#access-ledger) · [Interactive bound](limit.html) · [Plate](limit.svg) · [Proof log](replay.log) · [Archive](alternatives.zip)

## What would qualify

1. The guest interface must accept our [Z](../laboratory/portable_Z.qasm) and [X](../laboratory/portable_X.qasm) programs and permit all eight ordered batches. If the QPU is unavailable the request must wait or fail. A service that can silently substitute another engine fails this condition before submission.
2. An independent reader must be able to bind each result to its specific request and physical backend, for example by anonymous readback from the QPU provider or a verifiable hardware-specific signature over the job record. Require unique executions, schedule positions, circuit digests, physical layout, shot totals, raw four-bit counts or lossless records, and calibration context. For repeated circuits, check for replay of earlier jobs. This model trusts the QPU provider's hardware assertion. A brokerage receipt alone cannot establish it.
3. Retain the [plan](../hz256/plan.json) and [experimental contracts](../hz256/HANDOFF.md). The plan names ibm_marrakesh. I also considered other devices. Changing devices requires a versioned plan and checks of routing, controls and calibration before collecting data. Neither circuit nor the plan changed here.

## Access ledger

Public documentation reviewed on 2027-01-02 UTC. These are documentation claims. No service below was tested by dispatching a job.

| Public source | What prevented an eligible run |
|---|---|
| [Open Quantum public compute](https://www.openquantum.com/partners/qbittensorlabs) · [MCP](https://www.openquantum.com/mcp) · [certificate authority](https://ca.openquantum.com/) | Free public compute requires an account. MCP requires an SDK key. The CA issues keys to QPUs, simulators and edge services. A valid chain alone leaves the device class unresolved. |
| [BB84 Quantum Gateway](https://docs.bb84.sh/docs/quantum-gateway) | Describes wallet-funded USDC escrow and circuit and counts commitments. Its trust section explicitly leaves physical origin to the relayer. The documented on-chain checker uses classical circuit simulation. |
| [TensorGrid FAQ](https://tensorgrid.run/faq) · [QGrid](https://app.tensorgrid.run/models/qgrid-qpu) · [docs](https://docs.tensorgrid.run/) | Wallet payment and private job records. I found no independent public QPU record for these jobs. |
| [QForge](https://www.qforge.live/) | A paid Solana marketplace. I found no documented independent device attestation for guest submissions. |
| [QuantufAi access](https://www.quantufai.com/trust) · [receipt](https://www.quantufai.com/verify-receipt) | Anonymous building stops before hardware dispatch. Platform signatures verify the issuer. |
| [ZKSF console guide §§1.1, 2.4](https://zksf.org/docs/) | Public certificate viewing is useful. Submitting custom hardware jobs requires a verified account and credits. The documentation describes a Hellinger score versus an ideal reference. The mathematical convention below is explicit and conditional. |
| [Qubix](https://docs.qubixquantum.com/get-started) · [Light Rider](https://docs.lightriderinc.com/platform/getting-started.html) · [RQM](https://www.rqmtechnologies.com/llms.txt) | Sign-in, wallet authorization or prepaid access applies to the hardware paths reviewed. |
| [TillDev](https://tilldev.dev/docs/quantum/provenance) · [AWS Braket](https://docs.aws.amazon.com/service-authorization/latest/reference/list_braket.html) · [IonQ](https://docs.ionq.com/api-reference/v0.4/jobs/get-job) | TillDev uses the customer's AWS access and a workspace signature. Braket task retrieval uses IAM. IonQ's job endpoint requires an API key. A task ID by itself does not grant independent access. |
| [Tollvex quantum.run](https://tollvex.com/market/quantum.run) | OpenQASM and 4,000 shots fit. The documented endpoint uses a bearer key and checks transpilation with a simulator before IBM submission. |
| [Quantum Inspire](https://www.quantum-inspire.com/kbase/hello-quantum-world/) · [TyxonQ SDK](https://github.com/QureGenAI-Biotech/TyxonQ) | Quantum Inspire explicitly excludes anonymous use. TyxonQ directs users to register for an API key. |
| [Qubitech](https://qubitech.io/quantum-testbed) · [WAI](https://wai.transaction.science/quantum/) | Qubitech offers supervised access. WAI offers anonymous signed answers computed classically. |
| [Quafu](https://quafu.com.cn/en/playground) · [custom coding](https://quafu.com.cn/en/coding) · [earlier public hardware survey](../laboratory/HANDOFF.md) | Fixed guest demonstrations cannot implement these two programs. The earlier records from other researchers carry zero weight here. |

A public result viewer may solve readback while leaving submission closed. Wallet submission may solve access while leaving hardware origin unverified. Paying a broker would not resolve that gap. The [previous verification analysis](../verification/HANDOFF.md) gives the indistinguishability argument for identical transcripts from different engines.

## A sharp limit on fidelity receipts

![Analytic envelope and strict threshold for the two screens](limit.png)

For this particular test, identical fidelity scores can accompany opposite verdicts. Nevertheless, a sufficiently high score in **every** batch forces both numerical screens. This theorem addresses counts only. No score authenticates a QPU, verifies calibration or replaces the raw data requirement.

### Assumptions and event map

Use ZXXZXZZX, 256 shots per batch. On reset, the calibrated implementation of exp(−iπ Y₀X₁/8) prepares cos(π/8)|00⟩ + sin(π/8)|11⟩ on the active pair. Two spectators start at zero. X analysis rotates each active site by Ry(−π/2). This is a quantum device assumption beyond the primitive comparison language. The [construction](../hz256/HANDOFF.md) uses two CX per shot before routing, or 4,096 CX and 8,192 recorded bits for the planned run, excluding calibration.

Use c3c2c1c0 labels. The primary event is c0=1 in Z and c0 XOR c1=1 in X. Its total is F. G counts odd parity on the active pair in both bases. The screens are F ≤ 400 and G ≤ 391. The ideal primary event probability is

$$p=\sin^2(\pi/8)=(2-\sqrt{2})/4.$$

In Z only 0000 and 0011 have weight, respectively 1−p and p. In X the odd probability is (1−sin(π/4))/2=p. Each active odd label has weight p/2 and each even label has weight (1−p)/2. Spectators remain zero in the ideal distribution. All labels count in the empirical distribution.

Take P as this basis-specific ideal and Q as a raw empirical distribution on all 16 labels. Use the squared classical overlap defined in [Qiskit's Hellinger fidelity implementation](https://github.com/Qiskit/qiskit/blob/main/qiskit/quantum_info/analysis/distance.py). No conditioning, mitigation or rounding up is allowed.

$$ B=\left(\sum_i \sqrt{P_i Q_i}\right)^2. $$

### Proof and extremizers

For k primary events, apply Cauchy–Schwarz separately inside and outside the event. Sum the resulting upper bounds before squaring.

$$ B\le h(k)=\left(\sqrt{p k/256}+\sqrt{(1-p)(1-k/256)}\right)^2. $$

The positive square root of h increases until k=256p and decreases thereafter, by differentiation. Thus if B strictly exceeds h(51) in every batch, each has at most 50 primary events, forcing F ≤ 400. In Z the ideal odd probability is zero. Applying the same inequality there to r odd observations gives B ≤ 1−r/256. Since h(51)>254/256 each Z batch has at most one odd observation. Hence G ≤ 4+200=204. The exact cutoff satisfies

$$0.995112009448969 < h(51) < 0.995112009448970.$$

A certified lower bound strictly above the exact cutoff also works. A rounded score alone can leave the comparison undecided.

**Optimality.** Consider integer allocations, purely as a proof. Put 51 on 0011 and 205 on 0000 in one Z batch. Use 50 and 206 in each remaining Z batch. In each X batch allocate 25 to each odd label and 103 to each even label with spectators zero. These allocations attain equality in both Cauchy–Schwarz steps. The minimum score is h(51) because h(50)>h(51), yet F=401 and G=200. This rules out any weaker common strict cutoff, and rules out including equality. High fidelity is sufficient for the screens under these hypotheses. It is not necessary.

**Identical scores, opposite decisions.** Keep the other seven allocations fixed. In the exceptional Z batch put 205 on 0000, 50 on 0011 and one on 0010. Move just that last unit from 0010 to 0001. Both labels have zero ideal weight and odd parity. Every exact B stays fixed while F changes from 400 to 401 and G stays at 201. Thus no function of even the eight unrounded scores alone can always recover the pilot decision. These are algebraic counterexamples, with no generated shot records.

## Verification and replay

[Events.obl](Events.obl) exercises the historical Rust reader on the sixteen labels, proving parity coverage and testing loss of each active bit. [Transport.lean](Transport.lean) proves the integer aggregation, pigeonhole, support and boundary steps. [proof.py](proof.py) checks the fixed plan digest and eight source references, checks native masks independently, and encloses all 257 h values by integer square roots with rational endpoints. The real inequalities are proved above. The numerical panel is for exploration. It never runs a circuit.

Use Python 3.12, Lean 4.36, Matplotlib 3.10.8, Playwright 1.62, /usr/bin/chromium and the [historical reader build](../build-reader.sh) in the checkout. Set reader to the absolute binary path and scratch to a fresh directory. Check SHA256SUMS from the extracted archive root. Extended research links resolve in the repository. The archive includes the plan and both source programs.

```sh
sha256sum -c SHA256SUMS
cd alternatives
sh replay.sh "$scratch/out" "$reader"
python -B pack.py
```

Parent b96ad09109e77231cdd5bab660ddcf7caf0fe202 · [branch heads before this increment](heads.tsv)
