# Protected Quantum Codes and Realization · What verifies S4?

**No hardware run. Zero of 2,048 shots.** No execution request, account, outreach, quantum simulator or substitute data. This increment preserves the [eight-batch protocol](../hz256/plan.json) byte for byte. It distinguishes control of the execution path, verification of the origin, and the information needed to recompute the two scores.

[Read-only observations](observed.json) · [Interactive arithmetic exhibit](explorer.html) · [Proof replay](replay.log) · [Reproducible packet](verification.zip)

## Access finding

The [HZMZ studio](https://spe.hzmusic.tech/quantum) exposes a 256-shot request and sets a hardware mode when an IBM target is selected. Its page advertises statevector failover. The public form inspected here does not document a way to ensure an unavailable QPU causes rejection or waiting instead of substitution. It passes an eight-qubit hint alongside the QASM. Its server-side effect on the four-site experiment is unknown. An active status and zero queue for ibm_marrakesh are compatible with more than one dispatch policy. They do not establish that a fallback would occur either. No undocumented parameters were tried.

The [activity feed](https://spe.hzmusic.tech/api/quantum/activity), [current receipt](https://spe.hzmusic.tech/api/quantum/receipt), [node status](https://spe.hzmusic.tech/api/quantum-node) and [explorer](https://spe.hzmusic.tech/explorer) are all published by HZMZ. The saved metadata has a node heartbeat of 2027-01-02 15:08:48 UTC. Those endpoints were read separately, without assuming synchronized updates.

| Record | What it supported |
|---|---|
| Node's last hardware receipt | A claimed eight-qubit, 1,024-shot ibm_fez job dated 2026-11-02. Its 10 sample labels sum to 53. It names no S4 circuit or source digest. |
| Current receipt | A separate entry marked Qiskit Statevector Co-Processor. |
| Activity feed | Two of fifteen rows were hardware-marked, both dated November 2026. No S4 job. |
| IBM provider documentation | The [authorization table](https://quantum.cloud.ibm.com/docs/en/ibm-quantum-platform/authorization-roles) lists quantum-computing.job.read for job details, metrics and results. The [jobs API](https://quantum.cloud.ibm.com/docs/en/api/qiskit-runtime-rest/tags/jobs) uses authorized requests. A job ID by itself is insufficient for anonymous readback. |

These observations do not assert that an unrelated job is false or representative. No measured counts enter the pilot. The sample coverage finding applies to that one historical summary only. The earlier [slot comparison](../hz256/HANDOFF.md) concerns a separate snapshot.

## Two independent obstacles

1. **Before submission.** Let a policy choose whether to submit based on the available observations. Consider two services identical on all those observations. One queues or rejects on quota exhaustion, the other silently substitutes a different engine. In the absence of another enforceable distinction the decision is the same for both. A positive submission probability cannot guarantee zero substitution risk in this model. Post-run rejection cannot undo use of a forbidden engine. A documented and trusted hardware-only route, or equivalent independent enforcement, is needed to resolve this uncertainty. An arbitrary client flag cannot establish the server's behavior.
2. **After submission.** Let P and Q be the laws of all available verification evidence in two cases, original provider execution and ungrounded reporting. If an acceptance rule has false rejection at most α and false acceptance at most β, then TV(P,Q) ≥ 1−α−β by applying the definition to its acceptance event. If every public field is controlled by one reporting party and the alternative can reproduce the same report law, P=Q is admissible. No such rule then has α+β below one. This is an information limitation under that model, independent of the apparent quality of the quantum statistics.

A provider-authenticated public export could close the second gap without a verifier account, given trust in that provider. It would need to connect each submitted batch to a fresh unique execution record, the original and compiled circuit, qubit and bit mapping, device identity and physical engine, timing, 256 shots and complete labeled outcomes. The eight receipts must cover ZXXZXZZX on the fixed backend without repeats or omissions. The original [calibration and drift conditions](../hz256/HANDOFF.md) remain separate. No such third-party export was located in these HZMZ records. A platform signature or ledger anchor from the same reporting party alone does not provide independent device provenance.

## Sharp information results for our circuit

Let a=c0 and b=c1 in the measured bit order. On Z the two contributions are (a, a xor b). On X they are (a xor b, a xor b). Add over all shots to get F and G. Limits are 400 and 391 respectively. All spectators are retained. No threshold or schedule changed.

### One erasure can reverse both decisions

![Analytical counterexample](boundary.png)

This is a proof about possible count vectors. It contains no experimental or simulated samples. Let the first four Z batches contribute 201 and 192. Those totals are attainable since the Z bit map is onto. Let the first three X batches contribute 150 to each. The subtotals are then 351 and 342.

For the remaining X batch take seven odd-parity labels with multiplicities 7,7,7,7,7,7,6 and seven even-parity labels with 29,29,29,29,29,29,31. Each remaining label has multiplicity one so far. Exactly 255 outcomes are specified, including 49 odd. Adding the undisclosed outcome to the remaining even label gives F=400 and G=391. Adding it to the remaining odd label gives F=401 and G=392. This pair preserves all 14 highest labeled frequencies, the support, the full unlabeled frequency multiset and Shannon entropy. The 2,047 disclosed outcomes can be identical. Thus even a single erasure can invalidate a worst-case guarantee of the verdict. It does not imply that every incomplete record is ambiguous. A separately authenticated labeled total could resolve it.

### Exact independent batch message size

Consider only recomputing both decisions with zero error for every possible input. Each of eight batch encoders independently emits a fixed-width binary string with no interaction. Its position and basis are already known. This cost excludes provenance, timing, calibration and the raw four-site evidence required by the actual protocol.

* A Z batch of 256 has 257² possible ordered pairs of totals. Any pair (a,b) of counts can be realized by two subsets of the 256 positions, overlapping in min(a,b) positions. On each position the bit map has inverse (u,v) ↦ (u,u xor v).
* An X batch has exactly 257 possible common totals.
* Suppose two local inputs have different totals x < y in one score with cutoff k. The other three batches of the same basis can supply k−x in that score, since 0 ≤ k−x ≤ 400 ≤ 768. Set the opposite-basis contributions to zero. Holding these other inputs fixed gives opposite decisions in that score. Thus the two inputs must have distinct messages. This proves the lower bound even for the ordered pair of Boolean decisions, without requiring exact totals as outputs.
* Encoding a Z pair by 257a+b needs 17 bits. An X count needs 9 bits. The matching optimum is **4×17 + 4×9 = 104 bits**. This bound is specific to the independent fixed-width model. It is not a minimum for an aggregator with direct access to all eight batches and it cannot replace the 2,048-shot evidence.

## Checks and scope

[Evidence.lean](Evidence.lean) checks the inverse, integer cell construction, distinguishing continuation, capacity, boundary arithmetic and equal-observation lemma. The probabilistic assurance argument is separate. [Counters.obl](Counters.obl) and [Reject.obl](Reject.obl) exercise the original reader on 16 four-bit labels. Both active bits are needed on the Z branch. [check.py](check.py) exhausts all 66,049 ordered count pairs, validates the fixed plan's source digests and checks the arithmetic counterexample. The frozen plan is a research manifest, not a provider-signed execution. Parent e550a8541a7ad94c29f1ff0ff1a859ea4c562ef7 · [heads](heads.tsv).

Run the offline replay with CPython 3.12, Lean 4.36, Matplotlib 3.10.8, Playwright 1.62, /usr/bin/chromium and the [historical reader](../HANDOFF.md). With the ZIP check SHA256SUMS at its root. Extended research links refer to the checkout.

```sh
cd verification
sh replay.sh "$scratch/out" "$reader"
python -B pack.py
```

Optional `python -B inspect_public.py --refresh` reads only the four published HZMZ resources via GET. It prints a reduced snapshot, never submits work and cannot certify a device. The original response digests identify the bytes seen in this session. Published live responses can change. The ZIP contains the reduced metadata, not copies of third-party pages or outcome histograms.
