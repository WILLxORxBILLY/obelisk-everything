# Joint recovery from two retained observations

18 December 2026 · Apple M4 · Independent executable replay and self-audit

[Interactive model](Joint.html) · [Per-context certificates](certificates.json) · [CPU and allocation samples](measurements.csv) · [Operator replay](waves/index.json)

**Result.** The native composition solver reached 197,875 of 203,024 detector answers and 251 of 264 network answers. It matched the reference optimum in every context and the reference score separately on every target. A second reconstruction using only the pinned executable for the four binary operations produced the same 777 policy words. The fastest matched classical controls constructed equally accurate policies at lower CPU cost. Retained policy size is identical.

## What was given

The test inherits the [NIST tutorial](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and [NIST numerical tables](https://data.nist.gov/od/id/mds2-2844) from the prior study. These are tutorial and model results. There is no claim of physical quantum advantage or extrapolation to other measurements.

Tomography has 772 known (setting, sum) contexts, 4,300 ordered count pairs and 25,378 shots, weighted by observed frequency. Binary tests are A ≥ t for each distinct nontrivial cut of the ordered counts. The four initial targets are A ≥ 6, B ≥ 10, A > B and A odd. The network problem has five known CSV contexts, with 4, 5, 8, 8 and 8 hidden configurations of weight one. Questions are T_j(x) > q for nonnegative q on complete published rows. Duplicate answer masks are collapsed. Four initial targets are the previously chosen numeric mask quantiles. Context and schedule are supplied. P, Q, R, S are followed by P XOR Q, P AND Q, R XOR S, and the AND of the two XORs. Each wrong bit costs one, so each leaf predicts eight separate weighted majorities, with ties zero. The result need not name an attained configuration.

One query is followed by at most one conditional query. The two-bit transcript is reused at all eight targets with no further access to the hidden candidate. Singleton branches stop early and may be padded with a dummy bit for fixed width. The builder has the known support and priors. The runtime needs only the known context, chosen probes and two answers. Offline evaluation simulates these answers using the masks. The trial used 44,822 informative queries over the shots and 65 over the 33 configurations. Predictions are scored in sample. Inputs counts.json and networks.json contain only weights, legal masks and four primitive targets. No previously optimal policy or score enters either construction.

## Why no complete-tree enumeration is needed

For any block S, let W be total weight and let d_t sum the weights signed by target bit t, positive for 1. The best eight-bit leaf has loss

    E(S) = (8 W − sum_t |d_t|) / 2.

This follows by choosing the heavier answer independently on each bit. Treat an empty block as zero. For each first query q and its two blocks X and Y, find

    L(q) = min_l [ E(X without l) + E(X intersect l) ]
    R(q) = min_r [ E(Y without r) + E(Y intersect r) ].

Only nontrivial second cuts are needed unless the block is a singleton. Refinement cannot worsen majority loss since the old prediction remains available on both subblocks. Every admissible continuation has loss at least L(q)+R(q). Joining one attaining left witness and one attaining right witness realizes that bound because the two continuations have no shared resource constraint. Minimize the sum over first probes. This fails to justify separation if a single second probe has to serve both branches or the decoder has coupled output constraints.

**Implementation.** In tomography, signed prefixes give every contiguous interval summary by subtraction. A middle interval between two cuts i < j supplies a possible left continuation for j and a right continuation for i. Each such interval is calculated once. In the network workload, score the subset lattice of at most 256 subsets, then process each unordered pair of question masks once. The four quadrants update both first-probe orientations. The two best branch summaries for each first question are all that is needed. The main in-process construction uses quadratic cut pairs rather than triples. The pinned vector replay batches independent branches and uses parallel pairwise reductions instead. No product of left and right continuation menus is built. The method still scans legal questions and their branch splits. It is not search-free.

The reference family has 62,092 detector and 1,962 network full policies counting a singleton as one trivial policy and identifying duplicate second masks on each branch. These counts are sums of products of branch menu sizes. They were not obtained by running the policies. The comparable separate menu counts are 30,952 and 1,000, including singleton placeholders. These are logical counts, not CPU instruction totals or an assertion that every previous classical solver explored all trees. The earlier cached optimizer also exploited separability.

## Native versus supplied operations

The engine provides finite closure, decision compilation, exchange and paired composition. The choice of finite algebras, margin statistic, ordered interval and subset layouts, reduction schedule and optimization objective are supplied in this study. This uses native binary composition, not a new geometric law or a claim that the unmodified cone heuristic is optimal.

1. Fuse two two-bit inputs into the four derived target bits.
2. Compose base-16 digits with an inbound carry encoded in the right operand's upper bit.
3. Compare digits, returning less, equal or greater.
4. Compose the order trits, using the lower digit outcome only when the higher digit is equal. This is associative and preserves first-winner ties.

The raw Swift package compiled each supplied table through finite.memory.compose with identity observations. It evaluated all 1,545 ordered operand pairs by apply and checked the returned SHA-256 again. The output graphs have 10, 145, 71 and 6 nodes. In [main.swift](main.swift), native Graph calls the actual Decision.run with the same packed keys, and Tabulated evaluates the same programs once on every attainable key. Both implement the target fusion, accumulation of leaf costs, comparison and tie order. Swift SIMD computes signed margins and leaf loss. The host routes the chosen arguments and retains the answers.

[replay.py](replay.py) independently rebuilt every policy from the primitive inputs using the pinned launcher for 244,197 actual composition applications in 39 checked batches. It reads plans.json only after reconstruction. All four setup receipts and all 39 replay requests, results and repeated outputs are saved. The host performs leaf counting, argument packing, scheduling and routing. This check is separate from timing the in-process code. At no time were saved optimal probe selections used as native inputs.

## Matched CPU and memory

All timings in this table are median thread CPU microseconds per full dataset in the same optimized Swift executable. Warm construction reuses the operators. Cold construction includes initializing them. Warm and cold medians are independent. The cold run is in an initialized process. No parsing, startup, receipt hashing, or rendering is charged to a policy. Heap is the retained allocator delta, not serialized model size.

| Dataset / implementation | Warm µs | Cold µs | Reusable operators B | Policy heap B | Peak process RSS MiB |
|---|---:|---:|---:|---:|---:|
| Counts · native graph | 13469.75 | 15770.88 | 6480 | 7168 | 8.02 |
| Counts · native tabulated | 507.58 | 2888.04 | 2032 | 7168 | 8.03 |
| Counts · matched arithmetic | 134.67 | 134.54 | 0 | 7168 | 7.27 |
| Counts · specialized | 191.36 | 180.21 | 0 | 7168 | 7.42 |
| Networks · native graph | 507.76 | 2869.58 | 6480 | 80 | 7.44 |
| Networks · native tabulated | 23.47 | 2565.96 | 2032 | 80 | 7.45 |
| Networks · matched arithmetic | 6.85 | 7.33 | 0 | 80 | 6.63 |
| Networks · specialized | 6.68 | 8.08 | 0 | 80 | 6.61 |

**Classical controls.** Matched arithmetic removes the native program calls and uses integer XOR, AND, addition and comparison on the identical frontier. Its policy words are bit-for-bit identical. The other control uses direct packed bit columns, contiguous threshold splits with lower-bound pruning and zero-loss exits for counts, and lazy cached subset popcounts with early exits for networks. The latter control can resolve ties differently. All context scores matched, including 61 detector contexts with different optimal words. Neither control intentionally enumerates complete trees. The strongest control here means best tested on each dataset, not a lower bound on classical CPU.

**Sampling.** Five interleaved processes per method and dataset, seven observations per process after warmup. Each warm sample averages multiple builds for short kernels. Swift uses CLOCK_THREAD_CPUTIME_ID. stats.json contains median and approximate 10th–90th percentile samples. Native tabulation vs arithmetic warm ranges were 242–631 vs 122–291 µs on tomography, 14.35–34.09 vs 6.76–15.16 µs on networks. The two leading network controls overlap considerably. These are empirical measurements under local load. Small differences in rank or submicrosecond timings are not robust claims. All builders emit the same format. The read pass simulates the two answers and looks up one byte containing all eight predictions. Native and matched arithmetic have identical deployed read code.

**Retention.** One UInt64 per known context stores three one-based probe indices (zero means stop), four eight-bit answer words, and one spare byte. The actual payloads are 6,176 and 40 bytes. This shared policy is distinct from the two retained bits per hidden sample. Heap includes allocation padding. Reusable operators can be discarded after construction. Active workspace snapshots were taken before the row loop and omit per-row temporaries. RSS includes the executable, all input fixtures, allocator, transient work and validation, and is reported separately. These timings do not cover memory for source data acquisition or external probes. All four implementations share that input.

## Two witnesses

**hist3, total 61.** The optimal first test is A ≥ 31. On no, ask A ≥ 30. On yes, ask A ≥ 34. The four leaves have weights 56, 17, 52 and 61. Their losses are 34, 0, 32 and 48. The optimum costs 114 wrong bits out of 1,488, against 164 for the previous balancing policy. 50 additional answers are correct.

**Small microwave cooperativity.** The optimal first mask is 68. Use 93 after no and 64 after yes. With response columns numbered from one, the first test isolates {3,7} from the rest, and the second test separates 3 from 7. The two no-side leaves have loss 3 and 0. Both yes-side leaves are singletons. The optimum costs 3 wrong bits out of 64, against 10 under balance. The scene lists row and threshold for each mask. The two branches use the fixed published grid.

## Hilbert projection

At each first query, each candidate i carries the number e_i of its eight mispredicted bits under the best conditional continuations. The real space has inner product sum_i w_i f_i g_i. Orthogonalize 1, candidate rank, and rank squared in this weighted metric. Draw the linear and quadratic coefficients horizontally, and the negative constant coefficient vertically. Rank is ascending A for counts and publisher column order for networks. Axes unavailable for supports smaller than three are zero-padded. The vertical coordinate equals −loss/√mass. The gold point is the vector sum of no- and yes-side error projections because those errors have disjoint support. Higher is better. Different candidates can project to the same point. The plot does not preserve all distances and does not represent a quantum wavefunction. The benchmark pane is a separate logarithmic cost view.

## Verification boundary

[audit.py](audit.py) independently computes majority costs and lower bounds for every first probe without pairing second-probe menus, then replays every policy and compares with the archived earlier optima. [Probe.lean](Probe.lean) checks the separability implication given attained minima, the root lower bound, the guarded binary selector and crossing, and trit associativity. [Lean report](lean.log) uses only permitted axioms. Parsing, finite minimization, data and timings are computational evidence. No independent human review was performed. The adaptive-fold warning concerns signature-table size, not this fixed two-probe calculation. The unrelated averaged-face resultant was not attempted. Previous tomography fixture and input validation are in fixtures.log and prev.log. No Lake build. Original engine and shared checkouts remain unmodified.
