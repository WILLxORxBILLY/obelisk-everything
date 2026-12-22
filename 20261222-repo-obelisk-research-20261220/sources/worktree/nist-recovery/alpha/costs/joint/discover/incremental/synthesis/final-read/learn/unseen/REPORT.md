# After disconnection

[Interactive 3D model](AfterExit.html) · [Tomography](counts.png) · [Transducers](networks.png) · [Equal collisions, different loss](same-count.png) · [Reproduction](RUN.md)

**Preserving distinctions transferred to a genuinely new task. Counting them equally missed which ones mattered.** Holding the known target B at its optimum, native Obelisk’s collision tie-break beat the first optimal read on all 64 unseen announcements in both datasets. The corresponding classical implementation produced identical routes and policies. A classical rule minimizing conditional variance beat the unconstrained pair rule on every announcement in both datasets, at lower CPU and memory cost.

## The cutoff

The [design](design.md) fixes the code from the [previous experiment](../REPORT.md), legal observations, task generator, first-draw outcome and 63 robustness draws. The archive uses 772 contexts from 13 [NIST tomography tutorial files](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and five [NIST numerical transducer tables](https://data.nist.gov/od/id/mds2-2844). The unit shifts and prediction targets are synthetic. Results measure recovery under this finite model. They are not new instrument measurements.

1. For each context, enumerate unchanged weights and all directed one-unit transfers among supported candidates. The prior assigns one unit of mass to each history. Each of the nine reading methods has a fresh source process per dataset. In its own random order each source compares the changed block to the nominal weights and emits only the learned four-bit code per trial. The encoder sees the block at capture. Temporary work space and public calibration are outside the four private bits.
2. The command for each code is fixed before the transfer is observed. The only live input to the read decision is the code, within a known context. A count over a legal mask is returned once. There are 159 singleton tomography contexts where only a total check is possible. Its cost is charged. No read is a separate ablation obtained by erasing the reply.
3. The child exits and the parent stores a symbol 3k + 1 + Δ, where k is the code and Δ is the count change in {−1, 0, 1}. This gives 48 possible symbols, stored one per byte. No transfer ID, changed block or future label is carried through. A routing table and nominal weights remain public. [Packet digests](packets.sha)
4. After waiting for **all 18 exits**, the coordinator sealed all packets, drew 256 fresh bits of operating-system entropy, then generated the questions. The [ordered event log](timeline.jsonl), [commitment](before.sha), [generator](task.py) and [reveal digest](after.sha) document this local process test. Hashes permit replay. They are not independent remote attestation.
5. A new decoder receives the packet, public data and target. It reconstructs the set of admissible histories consistent with that symbol. The decoder may ask up to two binary questions about a candidate to predict eight bits. Neither question accesses the earlier source. Exhaustive posterior planning is common to every method.

Each announcement defines a fresh vector of eight-bit words in each context. Four bits use masks or XORs of two masks, with random polarities. Four use random nonconstant subsets. Singleton contexts receive one byte. Exact duplicates of prior A–D vectors, 16 calibration vectors and earlier draws within each context were excluded. Individual predicates may recur. Draw 1 was designated as primary. Draws 2 through 64 replay the same sealed messages without feedback. These are repeated task draws on the same supports, without replacement within context, not 64 new datasets.

## Native decisions and Lean

The [Swift extension](Native.swift) uses unmodified Obelisk Decision.compile and Decision.run to encode histories, select minimum scores with the pinned finite comparator, and compile code-dependent reads. [C++](choose.cpp) supplies partitions, integer scores and public bookkeeping. In the isolated run, the installed native executable replayed 93,796 score comparisons and both native routers on 74,882 events. The caller checked both outputs against the [Lean selector](Probe.lean) before sending its commands. [Receipt verification](certify.log) · [Lean axioms and counts](lean.log)

| Pre-reveal objective | Tomography unique among competing reads | Transducers unique among competing reads |
|---|---:|---:|
| Fewest remaining pairs | 1,757 / 7,801 | 3 / 77 |
| Best B loss, then fewest pairs | 1,878 / 7,801 | 4 / 77 |

Each objective has 8,203 attained tomography classes, 402 with one menu entry. The remaining minima may be tied. Lowest mask index is a supplied convention. Lean proves the chosen score is minimal and a strict optimum is necessary. It proves the priority of B over the tie-break because a class has at most 38 members, so its pair count is below 1,024. The cardinality check is numerical. Kernel proofs, execution of the gate on the supplied scores and [independent arithmetic checks](audit.log) are separate.

The theorem **afterExit** places the read before the target. For each stored code there must exist a single read such that for every reply and every later target a shared good plan exists on that reply class. **strictTiming** gives a two-bit example where either coordinate can be retrieved if announced first, yet no single one-coordinate read works for both later questions. The proof imports Obelisk, uses the one-read criterion, and includes the recovery and continuation results. The Lean checker does not claim prior knowledge of the unseen optimum.

## Prediction scores

Excess weighted bit mistakes above an oracle that sees the changed weights and still has only two deployment questions. Each column counts the same contexts and histories for every method. One target covers 37,236 tomography and 205 transducer histories. The primary oracle losses are 2,277,570 of 18,959,072 and 1,114 of 12,200 bit decisions.

| Reader | Tomography draw 1 | Transducers draw 1 | Tomography sum of 64 | Transducers sum of 64 |
|---|---:|---:|---:|---:|
| Four bits alone | 11,302 | 188 | 789,551 | 12,610 |
| First B optimum | 5,958 | 41 | 424,025 | 2,899 |
| **Obelisk preserving B, then pairs** | **4,887** | **29** | **340,629** | **1,730** |
| Classical preserving B, then pairs | 4,887 | 29 | 340,629 | 1,730 |
| B with training tie-break | 4,728 | 23 | 331,646 | 1,545 |
| **Obelisk minimizing pairs** | **4,839** | **37** | **335,148** | **2,433** |
| Classical minimizing pairs | 4,839 | 37 | 335,148 | 2,433 |
| Classical minimum variance | 4,571 | 20 | 320,300 | 1,661 |
| Classical adaptive training | 4,649 | 18 | **318,479** | **1,514** |
| Best common mask on training | 5,768 | 58 | 395,779 | 3,922 |

The cleanest comparison holds B loss fixed. Among tied B optima, minimizing remaining pairs reduced future excess mistakes by **19.7% and 40.3%** relative to the first minimum. The training tie-break improved further. It beat the pair tie-break on 63 of 64 tomography draws and 47 of 64 transducer draws, tying six transducer draws. With no B constraint the 16-task training rule won the aggregate. It minimizes the empirical loss over the supplied training panel for each class. Its true distribution-wide optimality is open. [Raw results](summary.json) · [Paired comparisons](summary.log)

### The exact cost of ordering

For a code class k, legal read q and task t let L(k,q,t) be the smallest loss after observing the reply. Summing the possible weight vectors within a reply cell is sufficient to evaluate every policy by linearity. For each root, the two branch questions can be minimized independently, then each of the eight outputs is a majority decision at each leaf. This yields an attaining policy and a lower bound against every deterministic decoder under the budget. Random mixtures cannot improve the minimum.

An omniscient analyst allowed to optimize a **single frozen route** for the entire realized panel obtains the sum over k of min over q of the sum over t of L. Revealing t first allows taking the minimum over q separately for each t. Subtracting the same full-information reference gives the following exact finite bounds. These diagnostics used the test panel only after cutoff and are ineligible as competitors.

| Privilege granted after the experiment | Tomography | Transducers |
|---|---:|---:|
| Best single mask per context for the whole panel | 386,465 | 3,890 |
| Best frozen adaptive route for the whole panel | 299,333 | 1,430 |
| Best adaptive route with each target known first | 204,556 | 668 |
| **Unavoidable excess from committing before the target** | **94,777** | **762** |

This timing gap holds for the specified learned code, masks, history prior, uniform panel and decoder budget. It does not optimize alternative four-bit encoders. No reader was handed this panel during acquisition. [Exact retrospective scores](hindsight.log) · [Checks](final.log)

## Why counts fail in Hilbert space

For each trial let X be the zero vector or eᵦ − eₐ. In L² of the uniform history space with values in real ℝⁿ, the conditional mean is the orthogonal projection given the retained observations. For a cell G, total squared residual equals the sum of squared norms minus the squared norm of the vector sum divided by |G|. Equivalently it equals the sum of squared distances over unordered pairs in G divided by |G|. A raw pair count loses the distances and the cell-size normalization. [Exact rational verification](geometry.log) checked all variance choices. Relative to the variance minimum, the pair rule has strictly higher squared residual in 1,136 tomography classes and 11 network classes.

Two inspectable results from the first target are particularly informative.

- **Same number of collisions, different damage.** In histogram 5, total 41, code 0100, the moves (0,41) → (38,3) and (39,2) → (2,39) both return 10 for A ≥ 40. The best shared policy costs 35. For A ≥ 39 the replies are 11 and 10, and separate policies attain 16 + 15 = 31. Both reads leave exactly one pair in the entire class. The variance rule merges a less costly pair.
- **The same failure occurs on transducers.** In Nth_vs_Da_opt_Db_big, code 0101, counting columns 3,4,7 gives 3 on both histories. Adding column 1 changes one answer to 4. Both reads leave one pair. The best shared policy costs 16 and the separated histories cost 6 + 6. 

For either displayed two-history subproblem the strict gap proves zero additional bits cannot restore both individual optima. One bit indicating which history occurred attains them, or the alternate legal count separates them at the original budget. The one-bit claim is local to each pair. [Witness search](witness.py) · [All examples](witness.json)

**Where Obelisk wins.** In histogram 3, total 68, code 0111, its threshold 31 separates histories that variance threshold 27 merges. The separate cost is 265. The best shared cost is 271. The visualizer also shows the B-preserving switch on each dataset. The two conditional means, the code mean and truth form an affine subspace of dimension at most three. The interactive plot preserves distances between these four vectors and projects other histories onto their span. This is classical Hilbert geometry.

## CPU and memory

Apple M4 process CPU milliseconds, one warm-up and seven measured rounds with shuffled order. Before includes preparing the frozen mapping, constructing and applying the read controller, capture and a normalized one-count traversal. After includes rebuilding possible reply groups, planning for draw 1 and applying selected plans. Total adds the two phase medians. RSS is the larger of the two median process peaks, in MiB. Public input parsing, dynamic loading, file IO, process isolation, checks and initial discovery of the already frozen code are separate. [Before measurements](choose-cpu.csv) · [After measurements](decode-cpu.csv)

| Dataset and method | Before ms | After ms | Total ms | Peak MiB |
|---|---:|---:|---:|---:|
| Tomography · native pairs | 23.79 | 8.35 | 32.14 | 9.83 |
| Tomography · classical pairs | 2.35 | 7.11 | 9.46 | 2.22 |
| Tomography · native B then pairs | 76.71 | 8.59 | 85.30 | 10.00 |
| Tomography · classical B then pairs | 50.12 | 7.85 | 57.96 | 2.30 |
| Tomography · variance | 2.82 | 8.64 | 11.45 | 2.20 |
| Tomography · adaptive training | 708.02 | 9.05 | 717.07 | 2.94 |
| Transducers · native pairs | 0.883 | 0.590 | 1.474 | 8.75 |
| Transducers · classical pairs | 0.036 | 0.573 | 0.610 | 1.45 |
| Transducers · native B then pairs | 2.203 | 0.398 | 2.602 | 8.83 |
| Transducers · classical B then pairs | 1.198 | 0.343 | 1.541 | 1.53 |
| Transducers · variance | 0.041 | 0.345 | 0.386 | 1.45 |
| Transducers · adaptive training | 18.120 | 0.352 | 18.472 | 1.52 |

The largest active acquisition payload for native versus classical is 12,756 vs 609 bytes on tomography and 1,808 vs 301 on transducers. It counts compiled decisions or packed entries, routing, nominal weights, masks and reference counts. The decoder has 48 slots of 7 bytes each. Process RSS also captures runtime, temporary buffers and caches. The [one-time Lean gate](gate-time.json) checked both datasets and both native objectives together in 0.915 CPU seconds with 1,525 MiB peak RSS including startup and imports. An incorrectly selected command was [rejected](rejected.log).

The comparison supports preserving information within equivalent present-day decisions. It does not establish a native runtime advantage. The most promising next experiment is to freeze a geometry that uses the cost of merging particular histories and test it on another sealed panel, with the same variance and training controls.
