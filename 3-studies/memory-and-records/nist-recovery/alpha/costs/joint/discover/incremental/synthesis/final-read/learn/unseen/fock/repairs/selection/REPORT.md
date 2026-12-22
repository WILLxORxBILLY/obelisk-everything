# One last read

[Open the interactive 3D experiment](Selection.html) · [How to check it](RUN.md) · [Frozen design](design.md) · [Exact loss tables](summary.json)

**Selection improved on both NIST-derived supports at the minimum repair cost. Both classical implementations reproduced every selected read.** Obelisk recovered 67.9% of the old rule’s avoidable tomography loss and 87.5% on transducers. The main remaining limitation is the timing of the target reveal.

## Identical inputs and budgets

I kept the earlier public codebook, observation menus, support and target law. I chose the ordering below as an experimental hypothesis and froze it before the draw. These are simulations on contexts derived from 13 [NIST tomography files](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and five [NIST transducer tables](https://data.nist.gov/od/id/mds2-2844). The interventions, labels and results belong to this study.

1. The source starts with nominal weights and either leaves them unchanged or moves one unit between distinct candidates. The exhaustive support contains 37,236 histories in 772 tomography contexts and 205 histories in five transducer contexts. The uniform history model used for each decision is public.
2. The reader sees the context and four private bits. It requests one legal count. The reply relative to nominal is −1, 0 or +1. Exactly one of 48 code and reply combinations is stored per trial. The no-read comparison drops the reply. This charges four bits **before** reading and one trit afterward. The public model, training records, and computation are additional resources.
3. All 20 shuffled source processes exited before the packet commitment and fresh OS seed. The decoder never received a trial identity. [Timeline](timeline.jsonl) · [Before](before.sha) · [Packets](packets.sha) · [After](after.sha). This is a local audit with no external time attestation.
4. Each target supplies an eight-bit label per candidate. Four bits use masks or their XORs with random polarity, four use random nonconstant subsets. Singletons use a random byte. The 248 earlier tasks, A–D, and all preceding vectors in this panel were excluded within each context. Individual bits can recur. Four draws covered everything. For the next 60 we omitted 240 one- and two-candidate tomography contexts with nearly exhausted alphabets. Their four-bit codes are injective. Every method had zero excess there. Omitted entries are null in the JSON and zero-padded for array processing. All 64 transducer draws were complete.
5. After reveal a common decoder chooses the optimal two-question adaptive classifier over candidate masks. These deployment questions do not reach the source. Excess is the sum of changed-count-weighted bit errors above an oracle knowing the transfer, with the same two-question limit. Each method faced the same panel, without updates between draws.

## How the native selector was forced

For each context and code let G be the histories still possible. A legal count partitions G into at most three reply cells. For each cell C, preserving any probability mixture given its normalization and signed first moments requires |C| minus rank of the columns (1, δ) in additional independent scalar expectations. A polynomial supplies one scalar linear in mixture weights. Fewer than the nullity cannot distinguish all mixtures. The native extension discovers separating monomials on unresolved directions and composes the parent repair into each reply cell. Total cost adds the three deficits per read, then sums over codes. This prices independently reusable branch records. The weighted prediction objective alone needs only conditional means.

The [native extension](Native.swift) uses Obelisk protection, partition classes, collision tests, decision programs and SAT, linked to the unchanged Swift engine sources. For each code it minimizes, in order,

1. additional polynomial moments,
2. total optimal deployment loss on the 248 historical tasks,
3. within-reply squared dispersion of signed changes,
4. sorted mask index.

The objective and historical loss routine are supplied by this experiment. The solver does not infer the utility function. [Historical fitting](nativefit.cpp) · [Common decoder](solver.hpp)

**Why pruning is safe.** Merge equivalent reply partitions, keeping the lowest index. Drop any strictly coarser partition at equal minimum cost. A refined reader can copy the coarse action on every subcell, so its optimal loss cannot increase for any target. Dispersion strictly falls because the splitting count is a linear function of the signed change whose mean differs across the new subcells. This preserves the ordered optimum even in a loss tie. A single surviving mask needs no loss fit.

| Decision count | Tomography | Transducers |
|---|---:|---:|
| Nonempty context and code pairs | 8,203 | 77 |
| Multiple minimum-cost masks | 7,770 | 77 |
| Multiple distinct partitions at minimum | 4,917 | 53 |
| Incomparable choices after pruning | 2,490 | 27 |
| Unique historical winner among them | 2,456 | 27 |
| Remaining ties resolved by dispersion or index | 34 | 0 |
| Full candidate scores → scores needed | 53,925 → 15,452 | 1,253 → 108 |

The [reader](choose.cpp) requires exactly one mask. Choosing any option implies selecting every strictly preferred rival. A worse option would force two selections, leaving only the minimum. The order is strict after the index tie breaker. Independent choices attain the sum optimum since no constraint couples classes. The native graph construction exceeded its deterministic work limit on a blocked example. A two-candidate phase-fold cross-check passed. The general selection path uses the native SAT operation. [Work limit](graph-limit.log) · [Pair test](pairs.log)

The 16, 64 and 248 training prefixes produced 7,551 contested decisions. The pinned executable checked all 3,121 distinct SAT systems, each with exactly one model and zero after blocking its winner. Another 17,289 had one survivor. [Receipt check](record.log) · [Choice audit](cert.log). The original engine also applied the compiled native routes to all live codes. The optimized classical control uses a weighted graph rank computation, bitset partitions and direct ordering. The exhaustive control scores every read. Both independently agreed with all 8,280 primary choices, plan files, context losses and total scores.

## Fresh predictions

| Reader | Moments | First | First four | Next 60 | Pooled excess |
|---|---:|---:|---:|---:|---:|
| Tomography · previous minimum then variance | 57 | 5,210 | 21,660 | 306,978 | 328,638 |
| Tomography · Obelisk and both matched controls | 57 | 4,995 | 20,715 | 295,921 | **316,636** |
| Tomography · unrestricted learned control | 498 | 5,003 | 20,707 | 294,747 | 315,454 |
| Transducers · previous minimum then variance | 0 | 32 | 105 | 1,491 | 1,596 |
| Transducers · Obelisk, both matched and unrestricted | 0 | 27 | 97 | 1,331 | **1,428** |

Against the previous rule, tomography won all 64 draws, saving 12,002 weighted errors (3.65%). Transducers won 43, tied five and lost 16, saving 168 (10.53%). On tomography the unrestricted learner saved another 1,182 errors with 441 more moments. On transducers the minimum imposed no penalty. With 16, 64 and 248 historical tasks the respective tomography totals were 326,321, 319,519 and 316,636. The transducer totals were 1,511, 1,436 and 1,428. These are paired finite-panel comparisons with a fixed codebook. They do not establish repeated-sampling performance on other target laws.

**Which decisions mattered?** Among 1,108 changed tomography decisions, 819 helped, 27 tied and 262 hurt. The 819 saved 13,994 and the 262 cost 1,992. On transducers 13 helped and one hurt. In tomography context 366, code 0101, switching M2 to M6 increased unresolved history pairs from two to three and saved 76 errors. In context 173, code 0011, M5 beat M3 by 16 in training and lost by 33 after reveal. Fewer unresolved pairs alone cannot order these choices. [Gain](counts.png) · [Reversal](counts-reversal.png) · [Cost barrier](barrier.png) · [Transducers](networks.png)

## What a better selector can still recover

The best fixed policy in hindsight chooses once per public context and code to minimize total panel loss. It is an exact lower bound within this observation menu. The early-target comparison may choose afresh for each target using the same code and repair budget. These are counterfactuals computed only after the reveal.

| Excess or difference | Tomography | Transducers |
|---|---:|---:|
| Previous fixed reader | 328,638 | 1,596 |
| Trained Obelisk | 316,636 | 1,428 |
| Best fixed reader in hindsight at minimum | 310,963 | 1,404 |
| Remaining selection loss | **5,673** | **24** |
| Best fixed reader without cost constraint | 308,186 | 1,404 |
| Cost of requiring the minimum for a fixed reader | 2,777 | 0 |
| Best with the target known at minimum | 233,844 | 651 |
| Irreducible timing gap at minimum | **77,119** | **753** |

For tomography the old fixed reader had 17,675 recoverable errors, of which the learned rule captured 12,002. Transducers recovered 168 of 192. The 2,777 cost penalty and the 77,119 timing penalty are **different comparisons** starting at the same fixed minimum-cost optimum. They must not be added together. [Decomposition](frontier.json) · [Per-draw obstruction](conflict.json)

### Two explicit contradictions

Mask indices and contexts are zero-based. Draw names below are one-based. Each example uses the same context and four bits in both draws. All displayed contenders have minimum cost.

| Context and code | First demand | Second demand | Least unavoidable excess on the pair |
|---|---|---|---:|
| Tomography 141 · 0000 | Draw 1 uniquely requires M1 (192) | Draw 4 uniquely requires M5 (252) | 1 |
| Transducers 2 · 0001 | Draw 3 uniquely requires M3 (17) | Draw 6 uniquely requires M4 (25) | 1 |

Each required mask attains zero on its own draw. Every single pre-reveal mask loses at least one across that pair, even when all legal reads are available. Randomizing cannot lower the average below the best fixed action under the same information. The native finite operation returned a collision on both examples. SAT accepted each single demand and rejected the conjunction. We found 2,417 tomography classes and 27 transducer classes with no common minimum-cost winner for all 64 draws. [Tomography conflict](counts-conflict.png) · [Transducer conflict](networks-conflict.png)

**Next test.** Keep four bits and one read. Jointly relearn the target-blind code and the mask for each code on a historical panel, explicitly penalizing within-code conflicts. Compare with a classical joint learner at equal cost and evaluate only on a new panel. The two contradictions bound the present code and menu. A different partition could move that bound.

## CPU and memory

| Dataset and reader | Fit ms | Choose + read ms | Decode ms | Sum ms | Peak MiB |
|---|---:|---:|---:|---:|---:|
| Tomography · Obelisk | 7,779.45 | 184.06 | 5.95 | 7,969.46 | 20.69 |
| Tomography · pruned classical | 8,628.22 | 2.36 | 5.79 | 8,636.37 | 13.33 |
| Tomography · exhaustive classical | 16,351.86 | 8.32 | 5.78 | 16,365.95 | 13.41 |
| Tomography · unrestricted | 16,351.86 | 4.26 | 6.09 | 16,362.21 | 13.41 |
| Transducers · Obelisk | 166.94 | 1.89 | 0.33 | 169.17 | 9.22 |
| Transducers · pruned classical | 154.75 | 0.029 | 0.32 | 155.11 | 1.66 |
| Transducers · exhaustive classical | 358.47 | 0.11 | 0.32 | 358.91 | 1.72 |
| Transducers · unrestricted | 358.47 | 0.038 | 0.33 | 358.84 | 1.72 |

The pruned classical selector is cheaper after scoring. Its median phase totals were 8.15 versus 190.01 ms on tomography and 0.352 versus 2.222 ms on transducers. Peak RSS was lower on both. The lower Obelisk sum of medians on tomography is sensitive to fit noise. With the fixed median downstream costs added to each paired serial round, native was slower in three of five rounds on each dataset. The median paired native minus pruned difference was +349 ms on tomography and +3.50 ms on transducers. The timing evidence does not establish a native computing advantage.

Process CPU on this arm64 Mac includes scoring the training panel, building the policy and traversing all histories, then decoding the first target. The four training prefixes were recorded together. Sums add phase medians and peak memory takes the largest phase median process high-water RSS. Training used five serial rounds after a warm-up, shuffled by method, with checksums matching the original fits. Seven measured runs followed a warm-up for each other phase. Hot loops repeat for resolution. Initial fit logs overlapped, so the comparison here uses the serial rerun. Parsing, codebook discovery, dynamic loading, compilation, transport, sender orchestration and proof or audit work are outside these kernel timings. [Serial fits](serial.csv) · [Readers](choose-cpu.csv) · [Decoders](decode-cpu.csv) · [Costs](costs.json)

## Verification scope

[Standalone Lean](Selection.lean) proved the abstract implication rule, uniqueness under a total strict order, additive minimization and both concrete incompatible pairs. All six declarations reported no axiom dependencies. Lean also executed a separate exact full-menu comparison on 24,840 decisions using arbitrary precision arithmetic. A changed choice was rejected. [Lean output](lean.log). The executed scan is distinct from the general proofs. It trusts the exported loss columns, costs and exact dispersion inputs. The proof does not certify Swift, C++, CPU timing, or future target performance.

[Audit](audit.log) reconstructs the first draw independently, verifies the source boundary, packets and target exclusions. [Full check](full.log) regroups by actual count and scores each history for all 64 slots and every reader. [Final check](final.log) reconciles committed files, losses and hindsight minima. The 3D model uses an orthogonal projection of actual signed occupation changes in a finite real Hilbert space. No quantum computation or physical advantage is implied.
