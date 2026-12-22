# What survives a target change?

[Rotate the two experiments](Discovery.html) · [Tomography comparison](counts-comparison.png) · [Transducer comparison](networks-comparison.png) · [Reproduction](RUN.md)

**The discovered code was exact. The fastest tested classical methods also found it and spent less CPU.** Each of 777 known contexts was evaluated on four schedules. The recovered predictions achieved the direct joint optimum in every case. The strongest finding concerns what has to be remembered. Coarsening the classes of individual observations can still make a previously sufficient sum inadequate.

## Two collisions

![Two mixtures that were equivalent become distinguishable](counts-comparison.png)

In histogram 4, total 70, give one unit each to (29,41) and (33,37). Compare that block to one unit each of (27,43) and (35,35). Under B both blocks have signature **[8, 2, 6, 4, 6, 6]**. Their best losses are both 2. They remain indistinguishable after any common append. Under C their signatures are [7, 3, 3, 7, 9, 7] and [10, 8, 6, 2, 8, 2]. Their best losses are now 3 and 2. The minimum dimension stays six, yet the union requires eight. **Two extra independent numbers** are necessary if the old six are retained. Twenty-three singleton pairs merged in this context, and none split. See context 250, zero-based, in [examples](counts-examples.json) and [exact repairs](counts-repairs.json).

![Two columns with the same old word separate](networks-comparison.png)

In N_vs_Ea_opt, response columns 5 and 3 both have A word 01011011. Under B they have words 01010111 and 01010001. A single shared guess now costs two errors. An extra binary symbol suffices to separate this pair. Across that context the old six classes become eight and the additive rank grows from six to eight. See context 2 in [transducer repairs](networks-repairs.json). Bits are printed in target order.

## What the experiment supplied

The locally frozen [NIST tomography tutorial](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) contains 25,378 shots over 4,300 ordered count candidates grouped into 772 known (histogram, sum) contexts. The [NIST transducer model](https://data.nist.gov/od/id/mds2-2844) gives five CSV contexts containing 4, 5, 8, 8 and 8 configurations of unit weight. These are finite tutorial and modeled observations. All scores are in sample.

The [frozen contract](contract.md) supplies the family of tests and the objective. A block is an arbitrary nonnegative integer multiset in one context. Every further multiset in that context is an admissible append. The score is the minimum total number of wrong bits when a block must share eight guesses. The discovery interface exposes opaque shuffled candidate indices and **one scalar loss for a requested pair of unit observations**. The oracle knows the targets. Candidate names, words, weights, legal questions, rank, class count, margins, old summaries and solutions are withheld from the selector. This is an active identification experiment with access to a scoring oracle. The target semantics and the decision to search additive representations were supplied. With no target-dependent feedback, multiple incompatible schedules would have identical inputs.

A uses four primitives P,Q,R,S plus P XOR Q, P AND Q, R XOR S and the AND of the two XORs. The original predicates are A ≥ 6, B ≥ 10, A > B and A odd for detector counts A,B. Network primitives take rounded indices at 0, 1/3, 2/3 and 1 of the sorted distinct nontrivial question masks. B keeps the primitives and replaces the compositions by four new predicates. For tomography these are |A−B| ≤ 4, A divisible by 3, B divisible by 3 and A ≥ 12. Networks use the same quantile rule on previously unused masks. C uses those four new primitives plus their four compositions. D reverses C and complements all bits. These are experimental targets, not new publisher measurements.

### What ran natively

1. [Fully observed loss table](native.py). The pinned 549,248-byte Swift binary receives one initial record for all candidates, nine distinguishable loss terminals, and a product taking two candidates to their observed loss terminal. All other products go to the zero-loss terminal. The target argument is a constant dummy. The stable memory partition recovers interchangeable singletons. All 1,420 unique requests were executed twice in 38 checked batches. [Ledger](pinned/ledger.json). SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e.
2. [Rank discovery](basis.py). The unchanged local Obelisk core_krylov implementation is used with zero dynamics, powers zero and prime 1,000,003. Its sensors are the scalar loss rows. It chooses the independent coordinates. [Committed hashes](commit.sha) were written before calibration. Every rank, principal inverse, reconstruction and prediction was subsequently checked in exact integer or rational arithmetic.
3. [On-demand replication](adaptive.py). A new driver starts from one anchor and requests a row only when a candidate expands the span. The rank routine sees only the augmented principal matrix assembled from already requested rows. Zero-distance duplicates can be skipped. A sole anchor is discarded if all distances vanish. This replication, added after the first run, reproduced every committed dictionary byte for byte. Classical Gram and incremental Gram use the same driver and ask the same questions. Each receives a scalar callback, with no initial table. The query schedule and choice of rank algorithm are part of the adapter. The native engine did not invent this reduction.
4. [Calibration and optimization](certify.py). Only after selecting the basis, ask for the words at its pivots, or one example for a constant context. This names the coordinates. Ground truth for other rows is used only by the verifier. Deployment retains up to two binary answers, one first question and at most one conditional second question. These are distinct from offline discovery calls. Allowed questions are all nontrivial cuts of A or, within each CSV, all distinct threshold masks T_j(x) > q on complete rows with q ≥ 0. The menu and observed weights are given to the optimizer. All leaf guesses are unconstrained eight-bit words, ties zero. The two branch minima are independent for any fixed root. Minimizing their sum over roots attains the joint optimum without enumerating combinations of subtrees. This step is a shared exact Python solver.

## Results

Rank and class totals sum over independently known contexts. Extra is the minimum number of additional rational coordinates with the immediately preceding additive record retained. Frozen holds both probes and guesses fixed. Relabel keeps probes and recomputes the best guesses. The final column gives the optimum when both can change.

| Data | Set | Classes | Rank | Extra | New calibration words | Frozen correct | Relabel correct | Optimal correct |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Counts / 203,024 | A | 2,178 | 2,001 | — | 2,178 | — | — | 197,875 |
| | B | 3,958 | 2,660 | 932 | 2,819 | 141,455 | 194,393 | 195,755 |
| | C | 2,518 | 2,348 | 370 | 2,518 | 112,142 | 192,457 | 193,598 |
| | D | 2,518 | 2,348 | 0 | 2,518 | 94,302 | 193,598 | 193,598 |
| Networks / 264 | A | 26 | 26 | — | 26 | — | — | 251 |
| | B | 31 | 31 | 5 | 31 | 193 | 237 | 248 |
| | C | 26 | 25 | 0 | 25 | 160 | 245 | 252 |
| | D | 26 | 25 | 0 | 25 | 112 | 252 | 252 |

A → B splits 3,308 previously equal pairs on tomography and 7 on networks. The largest old class requires 5 new sublabels on tomography and 2 on networks. B → C merges 3,170 pairs on tomography and 6 on networks with zero splits. Nevertheless, 266 tomography contexts need more information for mixtures. In 168 of them two unit pairs already have different current losses with identical old summaries. The [upgrade check](repairs.py) constructs a separating append and an attaining extension for every positive rank gap across both datasets, 759 plus 4. D is the identifiability control. It preserves every measured distance, while frozen guesses lose 99,296 and 140 correct answers relative to recalibration. If the relabeling is disclosed it can simply be applied. Here the selector was blind to it.

A single record supporting all four *known* families has rank sum 3,226 (maximum 10) and 31 (maximum 8), respectively, by stacking their rows. This is retrospective. An arbitrary unknown future binary predicate can isolate any one candidate. For n ≥ 2 the family of all such predicates requires the full n-dimensional histogram for exact additive loss across appends, since the forced tests can recover each candidate count. No target-independent compression is promised.

## Why the minimum is exact

Let yᵢ be the hidden eight-bit word. The optimal shared loss for unit i and j is Dᵢⱼ = Hamming(yᵢ,yⱼ). Each disagreement costs exactly one. Two singleton indices are interchangeable exactly when this is zero. If positive, appending i gives zero for one and a positive loss for the other. The number of distinct rows therefore gives the smallest singleton alphabet. For updating a retained ID, the maximum number of new classes inside any old class is necessary by pigeonhole and sufficient by local indexing.

For a block z, the full vector Dz is an exact characterization of equivalence under all appends. Necessity follows by appending more copies of any i than either block's total weight. The unique majority is then yᵢ, revealing (Dz)ᵢ.

For sufficiency, put sᵢ = 2yᵢ − 1, v = z − z′, t = ∑vᵢ and r = ∑vᵢsᵢ. If Dv = 0 then sᵢ · r = 8t for every i. If t ≠ 0, a = r/t satisfies sᵢ · a = 8 and, by taking the affine combination with coefficients vᵢ/t, a · a = 8. Hence ‖sᵢ − a‖² = 0 for every i. Unless D vanishes, this is impossible. Thus t = 0 and r · r = 0 by summing the equations against v. Equal mass and equal signed sums give equal cost for every possible guess, also after any common append. If D vanishes, the optimum is always zero and one calibration word names the common answer.

The equivalence relation is therefore exactly equality of Dz. Any additive rational record on the free multiset monoid is a matrix map. If it has fewer coordinates than rank D, its rational kernel contains a vector outside ker D. Clear denominators and split into nonnegative positive and negative parts. Those blocks collide and a forced append separates them. A row basis attains the bound. With retained matrix A and desired B, the same argument gives rank([A stacked with B]) − rank(A) as the exact additional dimension. This is a coordinate minimum for unbounded integer appends. It is neither a byte bound nor a minimum for one fixed set of feasible leaves.

For selected pivots C put B = D[C,:] and K = D[C,C]. The record is Bz. The coefficient vector K⁻¹Bz defines a signed combination of calibrated pivots with the same full distance vector. For any guess g, its cost is the dot product of these coefficients with Hamming(yᵢ,g) over i in C. Invertibility follows because an affinely independent set of at least two distinct words on a sphere has distance rank equal to its size. Indeed the kernel argument above identifies ker D with the dependencies among (1,sᵢ), and applies to every principal subset. This also justifies the incremental test and the centered Gram controls. The finite run independently checks the inverses and all 256 guess costs on each nonconstant singleton. For constant panels the predicted word is the calibrated exemplar. No minimality claim is made for calibration count.

## Measurement

Apple M4, single-thread CPU time. Each stage starts empty in the on-demand and policy runs. The numbers below sum the four per-stage medians for a fixed implementation. Peak is the largest stage median of traced Python allocations, in bytes. It excludes the pre-existing input, oracle, interpreter, untraced allocations and process launch. Comparisons within each section use identical input representations and output bytes.

| Work and implementation | Counts CPU ms | Counts peak B | Networks CPU ms | Networks peak B |
|---|---:|---:|---:|---:|
| Discovery · local Obelisk | 476.960 | 145,067 | 4.601 | 9,759 |
| Discovery · incremental Gram | 22.204 | 137,915 | 0.177 | 3,327 |
| Through policy · local Obelisk | 805.592 | 109,373 | 10.073 | 23,942 |
| Through policy · Obelisk with cached minors | 512.488 | 821,093 | 10.090 | 33,970 |
| Through policy · incremental Gram | 293.358 | 103,797 | 4.771 | 20,414 |
| Through policy · cached Gram | 325.320 | 815,637 | 4.598 | 31,922 |

[Discovery](adaptive.csv) uses 11 shuffled rounds, [complete construction](deploy.csv) seven, each with three separate allocation probes. A complete build includes the queries, pivot selection, calibration, exact decoding, weighting, optimization and serialization. The oracle and calibration callback already exist in memory. The complete build streams output into a byte buffer, while discovery joins the per-context byte strings. These are separate runs and their peaks are not additive. Retained B dictionaries occupy 23,950 and 253 bytes respectively for **every method**, including one rank byte, pivot indices and row bytes. Complete B outputs add 20 bytes per context for loss, probes and guesses. Neither format includes the original inputs or a general calibrated decoder. To recalibrate independently, store the calibration words as additional bytes or query them again. The B runs used 12,876 / 18,232 and 100 / 100 possible distinct unordered pair calls. No across-stage reuse was assumed in those totals. No claim is made that the order minimizes oracle calls.

Two supplementary tests isolate implementation costs. [Full-table pivots](ranktime.csv) compare 15 rounds of the local adapter with exact Python Gram and compiled C++ Gram using the same distances. Stage B times in ms were 50.849 / 3.624 / 0.355 on tomography and 0.422 / 0.027 / 0.002 on networks. The compiled path starts from packed bytes and has a separate 5,000-byte stack array. [Singleton discovery](times.csv) compares optimized Swift closure, hashing, UInt128 packed keys and a direct first-zero scan. B took 23.794 vs 0.043 ms for closure versus first zero on tomography and 200.825 vs 0.330 µs on networks. The live ID heap deltas were identical, 5,120 and 80 bytes. Five processes per method, five post-warmup samples, whole-process peak RSS also recorded. The Swift harness checks the matching source kernel against the pinned outputs. Its timed path includes constructing the transition table and excludes engine startup, I/O and hashing. The reuse variant checks exact table equality before copying previous IDs. D permits that shortcut for both methods. Full-table tests exclude acquiring the table.

The results compare concrete implementations. Generic refinement and repeated audited finite-field rank calls cost more here than direct distance tests and reused fraction-free elimination. The same sufficient statistic is available classically. These runs establish no unique cone, memory, CPU or quantum advantage.

## Hilbert model and audit boundary

With H the centering matrix, −HDH/2 is the Gram matrix of the centered hidden binary words in a real Hilbert space. The [model builder](scene.py) computes its spectrum directly from loss observations, verifies the full squared distances and projects onto the leading three axes. A rigid orthogonal alignment to the previous schedule improves continuity. The viewer reports retained centered energy and pads missing axes with zeros. Unit mixtures are represented by their means. Equalities, ranks, loss and proofs use the original exact data. The geometry represents a measurement task, with no inference of physical quantum states.

[Independent raw-file audit](audit.py) and [results](audit.log) cover all 13 histograms and five model CSVs, masks, weights, policy bounds, pivot ranks, repair witnesses and ledger correspondence. [Probe.lean](Probe.lean) uses the guarded continuation and recovery results for the fibre criterion, the forced-test implication and the singleton lower bound. [Axiom report](lean.log) lists only permitted dependencies. The rank argument above is a written proof. File parsing, timing, numerical projection and finite enumeration are executable evidence. No Lake build or external human review. The older adaptive-fold warning concerns growth of general signature tables. This study uses fixed two-observation policies and finite supports of at most 25 candidates.
