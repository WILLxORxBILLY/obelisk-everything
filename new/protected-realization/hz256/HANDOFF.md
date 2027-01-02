# Protected Quantum Codes and Realization · S4 in eight batches

**0 of 2,048 shots. No submission or hardware verdict.** HZMZ offers 256 repetitions. Its public execution path did not establish that a request must fail when hardware is unavailable. No simulator, account, outreach or substitute data was used. The proposed device is ibm_marrakesh. A verified run there would replicate the coherent state experiment on a superconducting processor, with no claim about a Helios device, all eight actors, controlled K or protection.

[Fixed schedule](plan.json) · [Bound explorer](bounds.html) · [Public metadata](metadata.json) · [Replay log](replay.log) · [Archive](hz256.zip)

![Eight-batch drift balance and error bounds](schedule.png)

## What changed

Use the original [portable Z](../laboratory/portable_Z.qasm) and [portable X](../laboratory/portable_X.qasm) programs byte for byte. Apply 256 shots to each entry in **ZX | XZ | XZ | ZX**. The adjacent pairs are disjoint. Each contains both bases. This changes the order within two pairs as well as doubling the batch size. The design deliberately balances time trends. There are four Z and four X batches, 1,024 shots each basis, 2,048 science shots in total. The previous [128-shot specification](../device/pilot/README.md) had 16 batches. This design requires eight submissions on a one-circuit-per-call interface. Each shot has four readouts and two logical CX in the portable implementation, hence 8,192 measured bits and 4,096 CX before hardware compilation. Calibration and routing overhead are separate.

The two CX around Rz(π/4) implement RZZ(π/4). Conjugation by the fixed local wrappers gives exp(−iπ Y₀X₁/8). On reset this gives cos(π/8)|00⟩ + sin(π/8)|11⟩ with two idle spectators. The analysis rotations on the X circuit map X to the Z readout. The prior [signed-word derivation](../access/HANDOFF.md) identifies JXII. No change to the primitive comparison grammar is needed. This proof assumes calibrated Pauli controls and quantum measurement probabilities at the device layer.

Fix the same physical layout for all eight runs. Retain the barrier, verify the common preparation and analysis independently, reinitialize between shots, read all sites and retain all outcomes including spectator errors. Require complete histograms or lossless raw records for every batch. Four-bit labels are c3c2c1c0, so site zero is the rightmost bit. A global chart, top outcomes, approximate frequencies and entropy values are insufficient. Check timestamps and record any calibration changes. No retries selected by outcome, replacement batches, early success or postselection. A failed hardware check or an invalid calibration leaves the experimental interpretation inconclusive.

Let x be the number of odd parities on sites 0,1 in the four X batches. Let z count site 0 equal to one in the four Z batches, and let r count odd parity in Z. Use

* **F = z + x ≤ 400** for the primary stabilizer-mixture exclusion.
* **G = r + x ≤ 391** for the separate separability exclusion. This is the previously proposed [secondary test](../laboratory/HANDOFF.md) on the same shots.

The two estimators are 2−F/512 and 2−G/512. Their ideal means are √2 and 1+1/√2. The primary screen alone does not prove entanglement. In the stationary independent model, changing the partition of the same 1,024 outcomes in each basis leaves the count law unchanged. The Hoeffding debits √(log(1/α)/256) with α=.008 and .002 still give exactly 400 and 391 after allowing .08 measurement bias and demanding strict excess above 1. The stronger result below explains which departures from stationarity can also be allowed.

## Why these eight batches

Write sⱼ = +1 for Z and −1 for X with j from 0 to 7. For each test use A = Z₀ or Z₀Z₁ respectively and B = X₀X₁. At a shot let a and b be the two ideal conditional means on the same pre-analysis state, given the past. This assumes the preparation is common to both possible analysis settings at that shot. Index the shots within each batch in physical order. Let dⱼ be the batch average of a−b over its 256 shots. This contrast is a property of the hypothetical two-setting experiment. Neither the eight observed histograms alone nor the batch labels identify it.

The selected ideal signed mean per shot is (a+b+sⱼ(a−b))/2. In the sum estimator the bias from imbalance is therefore ∑sⱼdⱼ/8. Here

    ∑ sⱼ tʲ = (1−t)(1−t²)(1−t⁴)
             = (1−t)³ (1+2t+2t²+2t³+t⁴).

Thus the sums of j and j² match in both bases, 14 and 70. Any quadratic contrast in **batch index** cancels exactly. This also holds for equal-size blocks of a quadratic trend in shot index by averaging. Wall-clock drift does not automatically have this property when queues or calibrations intervene. Among all 70 balanced binary orders only this order and its reversal cancel both moments. Neither cancels the cubic term. The moment differences for the chosen order are (0,0,0,−48). Exhaustive integer enumeration and a Lean proof check the claim. This is the length-eight Prouhet–Thue–Morse construction, used here for measurement scheduling.

More generally assume on each possible history that the five quantities

    dⱼ − 3dⱼ₊₁ + 3dⱼ₊₂ − dⱼ₊₃

have magnitude at most L. The polynomial identity makes the imbalance a weighted average of them with weights (1,2,2,2,1)/8. Its magnitude is at most L. The constant 1 is sharp for this contrast norm because a scaled cubic makes all five differences equal. For example, dⱼ = L(3.5−j)³/6 attains +L. Ordinary ZXZXZXZX instead has a first-moment difference of −4. It need not cancel a linear trend.

## Finite confidence under bounded drift

Under the primary null, a+b ≤ 1 because the two anticommuting Pauli means in a pure stabilizer state are in {0,±1} with at most one nonzero. Use convexity, including after ignoring spectators. Under the secondary null a+b ≤ 1 follows from the scalar product of two Bloch projections on product states and convexity. These nulls are imposed on the conditional states at every shot. Exclusion of a null across the series does not certify every individual shot.

Assume independently justified total variation error at most ε per conditional setting. Each signed mean can shift by at most 2ε. The predictable sum estimator is at most 1+L+4ε. If pᵢ is the conditional probability of a failure in the selected basis, then for either null on every admitted history,

    ∑pᵢ ≥ n q,     n = 2048,     q = (1−L−4ε)/4.

For a binary failure Yᵢ and 0 < u < 1, the product of u^Yᵢ/(1−pᵢ+pᵢu) is a nonnegative martingale with mean one, by conditioning each factor. The product of the denominators is at most (1−q+qu)^n by arithmetic-geometric mean and monotonicity. On ∑Yᵢ ≤ k the martingale is therefore at least u^k/(1−q+qu)^n. Markov's inequality and u=k(1−q)/((n−k)q) for 0 < k/n < q give

    Pr(count ≤ k) ≤ (q/(k/n))^k ((1−q)/(1−k/n))^(n−k).

This proof needs the conditional failure budget on all histories. It does not require identical independent batches or independence between the two scores. With ε=.02 and L=.026, q=447/2000. Exact rational comparisons give the following upward-rounded bounds.

| Test | Cutoff | L=0 | L=.026 | Budget |
|---|---:|---:|---:|---:|
| F | 400 | .0007280 | .0079142 | .008 |
| G | 391 | .0000991 | .0015037 | .002 |

The sum is below .01 by the union bound. F=401 already exceeds the .008 budget **in this bound** at L=.026. These numbers are prospective type-I bounds, not p-values from measurements. The stated ε and L are sufficient assumptions, not estimates of HZMZ performance. If calibration bounds themselves carry failure probability it must be budgeted separately. The underlying methods are standard [Hoeffding bounds](https://doi.org/10.1080/01621459.1963.10500830), a conditional exponential bound and [Thue–Morse parity](https://oeis.org/A010060).

**Failure cases.** A basis-aware source can send |00⟩ on Z and |++⟩ on X, yielding F=G=0 from separable stabilizers. Its contrast changes with the schedule. A device copying the same latent X parity across every shot could give 1,024 marginally fair X parities but no independent information beyond one draw. For an otherwise perfect |00⟩ source this could pass both tests half the time. Marginal noise bounds or a count of eight batches do not imply the conditional hypotheses. For smooth drift the published .026 limit must cover each test's own contrast.

## HZMZ checks and why no job was sent

The [public studio](https://spe.hzmusic.tech/quantum) offers 256 shots. Its public request function uses a hardware mode for IBM menu entries and an emulator mode for the co-processor. It also sends a fixed numQubits value of 8 even for a user-edited four-site QASM file. The role of this field server-side is unverified. Require the executed layout and the four mapped output bits rather than silently truncating wider strings. The site advertises statevector failover when quotas or queues intervene. I could not establish a physical-only setting that rejects the request instead of falling back. The no-simulator requirement prevents testing the fallback by submission.

The studio refreshes an independent [latest receipt](https://spe.hzmusic.tech/api/quantum/receipt) and uses its sampleCounts to update the chart. The [public activity feed](https://spe.hzmusic.tech/api/quantum/activity) can retain mixed engine records. The recorded snapshot contains 14 statevector entries among 15, including entries labeled ibm_marrakesh. This is not an estimate of user job routing probability. In the same snapshot slot 19892418 occurs for two distinct jobs.

| Job identifier | Backend label | Engine label | Listed creation time UTC |
|---|---|---|---|
| dc20hcanj2vs73dfv3eg | ibm_marrakesh | IBM Heron QPU (Hardware Verified) | 2026-11-23 09:34:41 |
| ibm-qiskit-f2a558503dfd459e | ibm_fez | Qiskit Statevector Co-Processor | 2027-01-02 14:59:54 |

Sharing a slot is not itself evidence of wrongdoing. It proves that the slot alone does not uniquely identify an execution. The global receipt in the snapshot describes a separate 1,024-shot eight-qubit job, and neither entry is ours. [Metadata](metadata.json) contains selected public fields and source-response digests. No experimental outcomes were imported. The [node status](https://spe.hzmusic.tech/api/quantum-node) and queue depth do not attest to any submitted S4 circuit.

A usable route must commit to physical execution or rejection. For verification, each response must bind a distinct job identifier or provider subrecord to its circuit, backend, time, compiled mapping and complete 256-shot results, with independent provider provenance. The reference plan fixes ibm_marrakesh because HZMZ marked it recommended and active when checked. A different target or acquisition model needs a declared revision before submission. No credentials or communication with an operator are part of this packet.

## Reproduction

[protocol.py](protocol.py) creates the plan and checks a normalized eight-job record. Supply a local JSON file as its argument. The top-level fields are protocol S4-256-v1, order c3c2c1c0 and batches. For each batch include the plan index, basis, source_sha256, backend, provider_job, isHardwareQpu true, fallback false, status completed, engine physical, submitted, started and finished with time zones, shots 256, width 4 and a four-bit counts dictionary. These are normalization fields for a future verified export. No claim is made that HZMZ already offers this schema. The checker always marks input unverified. A label or digest supplied by the caller cannot prove provenance.

[verify.py](verify.py) certifies integer comparisons, all 70 candidate schedules, the drift identity's extremizer, score arithmetic and fail-closed checks with deterministic boundary cases. [Schedule.obl](Schedule.obl) runs the original reader on the ordinal parity selector, including field-level insufficiency for each two-bit projection. [Rejected.obl](Rejected.obl) inverts all five judgments. [Drift.lean](Drift.lean) checks the integer filter, budget, uniqueness and denominators. The martingale proof and physical assumptions are separate from these finite checks. No quantum simulator is needed or invoked.

Parent commit 03e2c2557798a53a9752c952459ec48ace935b97 · [branch heads](heads.tsv) · [original reader build](../HANDOFF.md). Use Python 3.12 with Matplotlib 3.10.8, Playwright 1.62.0, Chromium at /usr/bin/chromium, Lean 4.36 and the archived Rust reader. From an extracted packet check SHA256SUMS at its root. The historical research links are relative to the checkout.

```sh
cd hz256
sh replay.sh "$scratch/out" "$reader"
python -B pack.py
```
