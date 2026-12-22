# A smaller unrestricted ceiling, with a check against earlier work

**For all odd incidence cubes of dimension at least five, every signing and every state, the scaled amplitude is below 1.60576.** This improves the previous 1.647639. The conjectured asymptotic value is about 0.606531. The gap is still substantial.

[Mathematical proof](Proof.md) · [Exact limitation of the Gram relaxation](Barrier.md) · [Interactive moment table](explore.html) · [Lean](Probe.lean) · [Verification](verification.txt)

![Joint moment and amplitude bounds](figure.png)

## What was already there

I went back to the [main transcript](/Users/will/.codex/sessions/2026/12/17/rollout-2026-12-17T03-21-19-01a2834e-58cd-7ca2-867e-e532748e250a.jsonl) and its [continuation](/Users/will/.codex/sessions/2026/12/20/rollout-2026-12-20T00-11-08-01a2834e-58cd-7ca2-867e-e532748e250a_01a29213-4f45-7760-8471-68ef60729314.jsonl). The [chronology](lineage.txt) records their final-answer line numbers and short content digests. The [broader screening](scan.txt) used public-message keyword matches in 1,129 plain and 354 compressed files under the December and archived-session roots. It was a search for prior work, not a full manual review of every file. The two segments of the principal thread share the same initial session identifier. I indexed [72 existing Lean files](declarations.txt) from the leading-constant subtree and inspected the relevant arguments, without recompiling that corpus.

| Prior record | Already established | Consequence for this attack |
|---|---|---|
| Main lines 4927 and 5828, Upper.lean | Row spectral clipping and uniform incident-edge optimality | Clipping by itself is old. |
| Main lines 10311 and 11204, Conditioning.noCancellation and farSandwich | Square signs, conditioning and the leading commuting-pair contribution | Merely isolating commuting exchanges does not close the gap. |
| Continuation line 1434, [alignment](../../../../../Proof.md) | A signed moment witness, four-bit endpoint reduction and an amplitude ceiling of 1.64847 | Use the existing signed adjacency instead of claiming it as a new object. |
| Continuation line 2923, [residual](../../../Pruning.md) | The harmonic squared-response budget and the 1.647639 bound | This is the numerical baseline that must be beaten. |
| Continuation lines 3251 and 3605, [character](../../Proof.md) and [middle layer](../Proof.md) | Single histogram and fixed alternating layer comparisons | These change the representation. They did not lower the upper endpoint. |

The new ingredient is a **joint restriction** on the fourth, sixth and eighth signed walk losses. It lowers the trace cost of a clipped operator. The proof uses both the old cross-Gram budget and the joint restriction. This is an advance relative to the checked local record. No literature-priority claim is made.

## Checks and proof boundaries

Run `bash verify.sh` from this directory with the existing local environment. The script runs [canon and fixture replay](setup.sh), the [Obelisk language model](Joint.obl), [native recovery](face.py), the second enumeration, the single-file Lean check and the visualization checks. The engine is the existing obelisk-lang executable referenced by the HC4 study. It is separate from the 549,248-byte native Obelisk Core executable. No Lake build, shared cache write or external upload is required.

* [Language verdict](run.json) and [Core checked receipt](face-native/eighth-replay.out.json) test exact loss and repair of the finite moment record. [The local recovery request](face-native/local-eighth.in.json) can be compared with [the Core output](face-native/eighth.out.json). The [local verdict](face-native/local-eighth.out.json) lists the 11-symbol minimum.
* [Integer Walsh enumeration](moment.py) and [independent matrix inclusion-exclusion](independent.py) agree on all switching classes, including multiplicities. The exact integer comparisons are independent of the [floating-point diagnostics](extra.txt).
* [Lean axiom audit](audit.txt) verifies 22 new statements plus two imported checks. The kernel checks the 306-row list, the inequality over the entire real half-line, the finite-dimension aggregation and the final scalar implication in FaceBound.certified. It also checks support propagation and the scalar impossibility at a balanced star. The walk-to-list correspondence, matrix realization, trace inequalities, weighted rotation, binomial limit and physical interpretation remain written or computational arguments. This is a partial formalization.
* [Figure](figure.svg) and [calculator](explore.html) expose all 91 possible old records. The display samples the polynomial on a bounded interval. The Lean proof includes the infinite tail. [Test log](visual.txt) uses a simulated DOM.

## 1. What the record forced

The support of the signed adjacency, the old squared-response budget, and the joint moment restriction imply
$$
 1.442287\,B\le1+\sqrt{e\,(0.637081)}.
$$
The immediate improvement is in the unrestricted norm, including arbitrary entanglement. The same numerical upper endpoint transfers asymptotically to the earlier equivalent objectives.

## 2. What it did NOT force

The counts 384 and 1,920 at lengths four and six admit eleven eighth counts from 4,480 to 6,528. The old statistics cannot recover that statistic exactly. For the all-positive objective the relaxed cross-Gram optimum is exactly the reciprocal of the normalized first absolute moment of ordinary cube adjacency. Its limit is $\sqrt{\pi/2}$. Even separately classical within-side correlation matrices allow this obstruction. It does not provide a physical advantage.

## 3. Exact minimum repair

For the finite table eleven auxiliary symbols, or four fixed binary readings, are necessary and sufficient. Rank the eighth count inside its own fibre starting at zero. The maximal fibre supplies the lower bound. This is the cost of exact eighth-count recovery under arbitrary additional binary functions of the table. It is not a lower bound on the information needed merely to prove the ceiling.

## 4. Next foundational reduction

The [flat-case calculation](Barrier.md) exhibits where physical compatibility first enters the new argument. Equality would require the same state to satisfy all star flips simultaneously. Propagation then reaches a configuration with a star sum of one, where the equations contradict each other. The strict finite gap need not be uniform. The quantitative challenge is to bound the common-state defect from below across overlapping stars for adversarial signings. Better Gram-only certificates cannot reach $1/e$ even for the flat objective.
