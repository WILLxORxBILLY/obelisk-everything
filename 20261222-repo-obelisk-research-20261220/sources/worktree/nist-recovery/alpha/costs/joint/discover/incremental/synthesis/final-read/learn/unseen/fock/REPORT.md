# Four bits, one final read, then a new target

[Interactive 3D replay](Fock.html) · [Tomography](scene.png) · [Transducers](transducers.png) · [Same mean](moments.png) · [Reproduce](RUN.md)

**Quadratic moments helped choose among equally good variance reads on tomography. Classical arithmetic obtained exactly the same benefit at lower cost.** On a new 64-target validation panel, this tie rule saved 660 excess bit mistakes over variance and 214 over unrestricted quadratic scoring. It changed no transducer read. Across both panels, the strongest tested classical reader for accuracy learned from 64 earlier tasks. No native runtime or accuracy advantage survived the algebraically matched control.

## Two experiments

The [first design](design.md) set cubic scoring as primary and linear and quadratic scoring as ablations. The primary endpoint was the first unseen draw. Further draws used the same closed packets without feedback. Each draw defines an eight-bit target for each candidate in every context. Loss is the number of bit errors, weighted by changed counts and summed across all histories, above an oracle that knows the changed weights but has the same deployment questions. Lower is better. These are totals rather than percentages.

| First experiment | Tomography draw 1 | Tomography all 64 | Transducers draw 1 | Transducers all 64 |
|---|---:|---:|---:|---:|
| Four bits alone | 12,509 | 789,011 | 218 | 12,703 |
| Count remaining pairs | 5,290 | 334,924 | 37 | 2,429 |
| Native linear and exact variance | 5,138 | 319,571 | 29 | 1,708 |
| Native quadratic and classical quadratic | 5,108 | 318,973 | 29 | 1,708 |
| **Native cubic and classical cubic** | **5,087** | **319,647** | **29** | **1,708** |
| Fixed mask trained on 64 | 5,956 | 391,156 | 56 | 3,830 |
| Adaptive training on 16 | 5,151 | 318,531 | 24 | 1,617 |
| **Adaptive training on 64** | **4,830** | **309,567** | **22** | **1,547** |

Cubic beat variance by 51 errors on the first tomography draw. Across all 64 it won 32, lost 32 and cost 76 more errors. Quadratic won 46, lost 18 and saved 598. Every native method matched its classical counterpart byte for byte in selected routes, first-draw policies, context losses and per-draw losses. The trained adaptive reader beat cubic on all 64 tomography draws and on 43 of 64 transducer draws with 5 ties. [First results](summary.log) · [All draws](summary.json)

**The reason for a second test.** Of 390 quadratic changes to tomography reads, 294 picked another variance minimizer and saved 714 errors. The other 96 cost 116. Cubic changed 540 reads, saving 774 on 303 variance ties and spending 850 on 237 departures from the variance minimum. The trained reader's entire 161-error transducer improvement over cubic came from 15 choices tied under cubic. [Breakdown](decompose.log)

**Validation.** These observations motivated a [second frozen design](validation/design.md). Minimize variance, use quadratic dispersion only to break ties and choose the first remaining mask. This rule was developed using the first panel. The second panel excludes it, with another cutoff, another seed and no refitting. [Second event sequence](validation/timeline.jsonl) · [Exact fractions and exclusions](crosscheck.log)

| Validation reader | Tomography draw 1 | Tomography all 64 | Transducers draw 1 | Transducers all 64 |
|---|---:|---:|---:|---:|
| Variance | 5,081 | 318,860 | 29 | 1,631 |
| Unrestricted quadratic | 5,044 | 318,414 | 29 | 1,631 |
| **Variance then quadratic, both implementations** | **5,042** | **318,200** | **29** | **1,631** |
| Adaptive training on 64 | 4,889 | 309,207 | 25 | 1,502 |

The tie rule changed 298 of 8,203 tomography classes and none of 77 transducer classes. On tomography it won 45, tied 3 and lost 16 against variance. Its reduction was 0.207% of variance excess loss. It beat unrestricted quadratic 38 times with 2 ties. Training won every tomography draw against the tie rule and won 36 transducer draws with 9 ties. These are two panels on the same finite supports, with exclusions across panels. They provide no generalization guarantee beyond this task law. [Validation results](validation/summary.log)

## What was available when

1. Use the previously learned, target-independent four-bit encoding and the same nominal weights, codebook and legal masks for all methods. There are 772 contexts from 13 [NIST tomography tutorial files](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and 5 [NIST numerical transducer tables](https://data.nist.gov/od/id/mds2-2844). In each context of dimension d, the equally weighted histories are unchanged or one directed transfer of one unit among the supported candidates. This gives 37,236 and 205 histories respectively. These changes and tasks are synthetic. The study uses published supports and counts, with no new instrument measurements.
2. At capture the sender sees the changed block and emits a packed nibble. An adaptive reader takes only the public context and this nibble as arguments. It requests one aggregate count over a legal mask. A constant total is charged in 159 singleton contexts. Training controls optimize actual deployment loss over public earlier tasks, per code or per context. Nontraining rules ignore those earlier labels. All have identical private inputs and read budgets. Controller computation and public storage are measured separately.
3. Each isolated sender shuffles the histories in its own context, accepts one request per history, returns the counts and exits. The stored record is one of 48 symbols, encoded in one byte as 3k + 1 + Δ, where k is the nibble and Δ is the count change in {−1,0,1}. Only four private bits are available **before** the read. The response adds one trit afterward. No identity is retained. No-read erases the reply. Public nominal weights and codebooks remain available. Each trial is decoded separately.
4. Only after all 20 first-panel processes exited and the packets were hashed did the coordinator request a 256-bit OS seed. The second panel repeats this sequence with 10 processes. See the [first timeline](timeline.jsonl), [controller commitments](before.sha), [packet hashes](packets.sha), [target commitments](after.sha) and [cutoff code](cutoff.py). This is a local process record without independent attestation.
5. Four target bits per context use masks or pairwise XORs with random polarity. Four use random nonconstant subsets. Singleton contexts use a random byte. The [generator](task.py) excludes whole previously used vectors per context, including A–D, 16 training labels, 64 historical labels and any earlier draw. Individual bits may recur. All 128 new vectors per context passed a distinctness check. The common [decoder](decode.cpp) infers the surviving set, then optimizes up to two binary questions about a candidate, predicting eight bits per leaf. Neither question reopens the source. Every surviving history is counted once. For any fixed plan its cost is linear in the changed weights, so the sum of the weights in the cell suffices for choosing the optimal plan.

**Ceilings for the given code.** Optimizing over every legal mask separately for every context and code with retrospective knowledge of the entire first panel gives 298,565 and 1,496 excess errors. Giving the reader the current target before the read reduces these to 203,886 and 713. The timing penalties against the best single policy fit to the realized panel are 94,679 and 783. Neither hindsight calculation is an admissible competitor. The trained control minimizes training risk exactly within the read menu. There is no claim that it minimizes the unknown population risk. [Hindsight check](final.log) · [Validation check](validation/final.log)

## The sparse polynomial calculation

Model an occupation by the normalized monomial \(z^n/\sqrt{\prod_i n_i!}\) in the fixed total-number sector. Its occupation vectors are orthonormal. From nominal w, the normalized operation \(z_b\partial_a/\sqrt{w_a(w_b+1)}\) gives the history \(w-e_a+e_b\) for distinct a,b. The unchanged history is an identity. The inputs fix a uniform classical prior. Ladder amplitudes do not change probabilities. This is a classical computation in polynomial Fock space, with no physical quantum processor, relative phases or interference experiment.

The supplied metric uses diagonal normally ordered counting correlations. For an ordered r-tuple of mode indices with multiplicities \(m_i\), the coordinate of \(F_r(n)\) is \(\prod_i(n_i)_{\underline{m_i}}\), using falling factorials. Cap r by the total occupancy N. Sum over the last index to get \((N-r+1)F_{r-1}\). Thus lower orders are available in a fixed sector. The [Swift extension](Native.swift) stores just the changed indices and computes the Gram matrix by truncating

\[
 K_r(x,y) = r! [t^r]\prod_i \sum_{h=0}^r (x_i)_{\underline h}(y_i)_{\underline h}\frac{t^h}{h!}.
\]

Grouping ordered tuples by multiplicity proves the formula. No array of all degree-N monomials is constructed. For a code group G and a possible read q, let B range over its nonempty reply cells. The supplied score is

\[
 S_r(q)=\sum_B \frac{1}{|B|}\sum_{x<y\in B}
 \left(K_r(x,x)+K_r(y,y)-2K_r(x,y)\right).
\]

This equals total squared error about the cell means by expansion of the squares. At degree one it is ordinary variance times cell size, summed over cells. The [classical implementation](contraction.hpp) uses closed contractions. Put \(p_i=x_i y_i\), \(q_i=(x_i)_2(y_i)_2\), \(s_i=(x_i)_3(y_i)_3\) with falling factorials. Set \(A=\sum p_i\), \(B=\sum(q_i-p_i^2)\), \(C=\sum(s_i-3p_iq_i+2p_i^3)\). Then \(K_2=A^2+B\) and \(K_3=A^3+3AB+C\). Only four coordinates can differ from the precomputed reference for a pair. This explains how a classical program can reproduce every score.

For fixed order through three, group size g and m legal masks, the native score construction takes \(O((d+m)g^2)\) arithmetic work and \(O(g^2+d+m)\) workspace per active group beyond public records. The contracted control takes \(O(d+(1+m)g^2)\). Direct variance takes \(O(m(g+d))\). These are polynomial bounds for the given single-transfer model with \(g\le 1+d(d-1)\). They exclude the earlier search for a code and do not give a polynomial bound for general Fock-state evolution.

## The minimum degree and an exact repair

A degree sufficient to identify **any distribution** on a frozen code class can differ from the best metric for choosing a read. Include normalization in the moment map. The following counts are exact integer ranks from [two independent calculations](identifiability.py).

| Minimum degree for arbitrary mixtures | Tomography classes | Transducer classes |
|---|---:|---:|
| 0, singleton | 2,739 | 24 |
| 1 | 4,664 | 53 |
| 2 | 800 | 0 |
| 3 | 0 | 0 |

To see this, let δ be the occupation change. First moments give directed flow imbalance. The cross moment \(-E[δ_i δ_j]\) for distinct modes gives the total mass on the two directions of that edge. Single-direction edges are now determined. On edges allowing both directions, a leaf of the remaining graph has one unknown imbalance. Total and imbalance uniquely fix the two masses. Eliminate that edge and repeat. The bidirectional graphs in all these classes are forests. Normalization fixes unchanged mass. The rank check includes a row of ones, the incidence rows and one row per unordered edge. Diagonal squares follow by summing incident edge masses. A rank defect yields two different probability vectors by perturbing a strictly positive distribution in opposite directions along a zero-sum kernel vector.

Without this support restriction a directed three-cycle and its reversal with equal edge weights have identical first and second moments. Cubic recovers the mass of any ordered move \(i\to j\) as \(E[(δ_i^2-δ_i)δ_j]/2\) for distinct indices. No two coordinates can both be −1. [Lean proof](Probe.lean) · [Exact rank and cell witnesses](identifiability.log)

**A collision in actual legal read outcomes.** Of 70,347 distinct uniform posterior cells within tomography classes, three classes have two different cells with the same first moment. There are no such duplicates among 518 transducer cells. In h4, total 49, code 0101, masks A ≥ 31 and A ≥ 25 can return 5 and 21. Both changes are zero. Each leaves 12 histories with ten in common. The two remaining histories in one cell are transfers 8→2 and 2→12. In the other they are 8→13 and 13→12, indexing modes from zero. Both sums telescope to the same change. But \(E[δ_8δ_2]\) is −1/12 versus zero. The distance of their quadratic means is 1/3. Zero further bits cannot distinguish the two distributions. One bit testing that cross moment suffices. The collision occurs if only a mean is kept. The actual record retains its mask through the public policy. [Pair proof in Lean](Quadratic.lean) · [Axioms](quadratic.log) · [View](moments.png)

**First-draw policy collisions.** Each strict shared-policy gap below proves that zero extra bits fail for that pair. A single bit choosing between the two separate optimal decoders attains the minimum. The alternative read already supplies the distinguishing information within the allowed budget. These are local repairs, with no assertion of one bit sufficing for a whole class.

| Class | Merging read | Separating read | Best shared → separate cost |
|---|---|---|---:|
| h3, total 59, code 1011 | Variance A ≥ 35 gives 27 twice | Cubic A ≥ 26 gives 157 and 158 | 338 → 335 |
| h3, total 59, code 0001 | Cubic A ≥ 33 gives 44 twice | Variance A ≥ 31 gives 71 and 72 | 343 → 340 |
| N_vs_Ea_opt, code 0100 | Pair count over columns 1,4 gives 2 twice | Cubic over 1,3,4,5 gives 3 and 5 | 15 → 13 |
| Nth_vs_Da_opt_Db_small, code 0001 | Cubic over 1,4,8 gives 4 twice | Training over 1,3,4,8 gives 4 and 5 | 7 → 4 |

[Full witnesses](witness.json) include the two histories, mask indices, surviving pair counts and realized errors. In the transducer examples, both candidate reads leave exactly one pair. Which pair remains determines the result.

## Native execution, proof and cost

The pinned 549,248-byte Obelisk engine compiled the finite comparator. The isolated library uses the unchanged Swift decision code plus a separate polynomial extension. It encodes, compares at the highest differing hexadecimal digit and compiles the chosen mapping. The original pinned binary replayed all 140,694 primary score comparisons and 112,323 primary native routing decisions with expected digests. Lean checks the proposed selections before a command is sent. Each rational denominator is at most 2,028 in the actual data. Since \(2028^2<2^{22}\), the integer part of \(2^{22}S_r\) preserves strict ordering. The gate also checks the unscaled fractions by cross multiplication and rejects inconsistent ties. [Lean output](lean.log) · [Refused worse read](challenge/refusal.log) · [Native replay](certify.log) · [Independent verification of 165,534 mask scores](fverify.log)

The Lean kernel proves the stated recovery, timing, comparison and moment identities. The finite input traversal executes in Lean. Native score formation, numerical ranks, measured timings and recovered NIST examples are checked computations. Lean does not certify the Swift or C++ implementations. In validation, the gate checks a constrained score with nonminimizers excluded by a sentinel. A separate exact rational check verifies the full lexicographic choice, including uniqueness, on every class.

### First experiment

Apple M4, process CPU in milliseconds. Total is the sum of two medians over seven shuffled rounds following a warm-up. Before includes preparing the existing encoder, constructing the policy and a normalized acquisition traversal. After includes rebuilding possible cells and planning and looking up the first target. These are per-dataset costs for one target, while the prediction totals above cover 64. Peak RSS is the larger of the phase medians in MiB.

| Controller | Tomography before + after = total ms | MiB | Transducers before + after = total ms | MiB |
|---|---:|---:|---:|---:|
| Native cubic | 43.558 + 5.530 = 49.088 | 9.67 | 0.759 + 0.345 = 1.104 | 8.63 |
| Classical cubic | 9.821 + 5.702 = 15.523 | 2.19 | 0.041 + 0.342 = 0.383 | 1.47 |
| Native quadratic | 36.357 + 5.744 ≈ 42.100 | 9.67 | 0.700 + 0.344 = 1.044 | 8.63 |
| Classical quadratic | 9.744 + 5.617 = 15.361 | 2.19 | 0.040 + 0.343 = 0.383 | 1.47 |
| Native linear | 31.199 + 5.679 = 36.878 | 9.72 | 0.760 + 0.342 = 1.102 | 8.63 |
| Variance | 2.524 + 5.648 = 8.172 | 2.20 | 0.036 + 0.345 = 0.381 | 1.47 |
| Pair count | 2.117 + 5.537 = 7.654 | 2.19 | 0.035 + 0.345 = 0.380 | 1.47 |
| Adaptive training on 64 | 2,524.280 + 5.748 = 2,530.028 | 4.95 | 67.083 + 0.344 = 67.427 | 1.55 |

### Validation

| Controller | Tomography CPU ms | MiB | Transducers CPU ms | MiB |
|---|---:|---:|---:|---:|
| Native variance then quadratic | 32.850 | 9.83 | 1.392 | 8.75 |
| Matched classical rule | 9.108 | 2.19 | 0.387 | 1.48 |
| Variance | 8.181 | 2.19 | 0.374 | 1.48 |
| Adaptive training on 64 | 2,808.657 | 4.98 | 71.624 | 1.55 |

Training risk is recomputed when constructing the controller. A deployed reader may cache that work. The largest active public acquisition payload was 12,660 bytes for native cubic versus 609 for its classical match on tomography, and 1,808 versus 301 bytes on transducers. The decoder uses 48 slots of seven bytes. RSS includes language runtimes, calibration tables, caches and temporaries. Public storage and source-side computation are outside the private nibble. These measurements characterize specific implementations, including a Swift and C++ boundary.

CPU excludes initial discovery of the fixed four-bit code, input parsing, dynamic loading, external replay, process isolation, file transport and the separate Lean gates. The primary [joint Lean check](gate-time.json) spent 1.255 CPU seconds and peaked at 1,528 MiB. The [validation check](validation/gate-time.json) spent 1.447 seconds and peaked at 1,529 MiB. Each includes startup and elaboration across both datasets and multiple native readers. They are not per-event charges. [Primary acquisition](choose-cpu.csv) · [Primary decoding](decode-cpu.csv) · [Validation acquisition](validation/choose-cpu.csv) · [Validation decoding](validation/decode-cpu.csv)

The useful finding is an ordering rule for ambiguous reads. At the next decision point the practical rival is the classical tie rule. It captures the same gain for about 0.93 ms above ordinary variance in the tomography validation run. A future native advantage would have to improve the objective or its cost under equal information.
