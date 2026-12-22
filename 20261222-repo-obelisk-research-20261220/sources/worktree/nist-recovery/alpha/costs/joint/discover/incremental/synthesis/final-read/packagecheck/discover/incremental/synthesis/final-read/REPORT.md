# One final observation before disconnection

18 December 2026 · Apple M4 · [Interactive 3D experiment](FinalRead.html) · [Tomography](tomography.png) · [Transducers](network.png) · [Reproduction](RUN.md)

**The retained record sometimes has to change the final question to reach the best decision.** In 64 tomography and two transducer context–target pairs, one conditional count attained every full-information optimum while every precommitted count incurred positive loss. An optimal classical controller using the same code reached exactly the same result. The classical implementation used less memory, ran faster on tomography and had overlapping CPU times on the network tables.

## What was allowed

The [frozen design](contract.md) sets **four private bits** as the primary condition. The controller knows the context, original support, nominal weights, legal cuts, prior over possible changes and past target definitions. Only the changed weights are private. For each known context the admissible trials are the unchanged weights and every directed reassignment of one unit between distinct candidates. A context with n candidates has 1 + n(n−1) trials. The unit moves are synthetic. On the unmodified weights, all 2,331 context–target runs matched the full-information reference exactly. The measured gains over fixed reads concern robustness to the specified changes.

The previous [leaf study](../Synthesis.md) retained overlapping records that exposed the weights of individual candidates. This test retains one code for a whole context. The final reader has no changed singleton or sibling table. The source participates once after announcement. The loss is optimized jointly over the actual two-question deployment tree, rather than separately on a leaf picked in advance.

The frozen environments derive from 13 histogram files in the [NIST tomography tutorial](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and five [NIST numerical transducer tables](https://data.nist.gov/od/id/mds2-2844). The tutorial has 25,378 shots and 4,300 candidate pairs in 772 histogram and total-count contexts. The tables have 33 candidate columns with unit weights. The [prior study](../../REPORT.md) defines the eight-bit schedules. A starts with four threshold or detector predicates and four compositions. B replaces the compositions with four new predicates. C uses the new predicates and their compositions. D reverses and complements C. They are constructed prediction tasks.

### Chronology

1. **Retain.** Read the prior target bits of candidate i in stage order, low bit first, and assign coefficient cᵢ = Σⱼ 3ʲ bitᵢⱼ. Keep s = Σᵢ cᵢ(wᵢ − w⁰ᵢ) modulo 2ᵇ. Here w⁰ is the public reference and w is the current source. The sum can be reduced after every contribution. In each trial all earlier schedules enter, so C uses A and B. The base-three code and bit budget are supplied design choices. Each transition is a fresh trial, with no carryover of private replies between trials.
2. **Announce.** Reveal the new target. The planner may consider all possible changes and their prior weights. It never gets the identity of the realized change. A public precomputed policy for each context and current target may be reused. Its storage is charged separately.
3. **Select and read.** The native program takes only s as its live input. It requests the count in one legal mask. For tomography these are ordered thresholds on detector A. For networks they are the frozen complete-row masks. The 159 one-candidate histogram contexts have no separating cut. They receive a charged null observation of the total, 477 such trials across the transitions.
4. **Disconnect.** The count differs from its known nominal value by −1, 0 or +1. Resolve one of three policy entries, using at most two more bits for this response once normalized. The four-bit constraint is on private history before the read. The public controller, raw count on the wire and output policy consume additional space.
5. **Deploy.** Ask up to two binary questions on an individual candidate and predict its eight bits. These two answers are distinct from the one aggregate calibration count. A stop is allowed. No further aggregate access occurs.

The [isolation check](isolate.log) used a separate source process and shuffled trial order. It sent a half-byte per trial, accepted one cut ID per trial, returned one count per trial, then exited. A newly launched decoder received the public policy bank, code and reply. Every one of the 112,323 seven-byte policies matched the original trial. The separate-process replay is a data-flow test and is excluded from the timed native run.

## Exact scores

A mistake is one wrong bit times its candidate weight. The full-information oracle knows the changed weights but faces the same two binary questions. Values below are **extra mistakes above this oracle**, summed over all stated scenarios. A fixed read may depend on the context and new target. Its decoder still gets the retained code. It has to commit to the same read across the possible codes. The two adaptive implementations agree.

| Dataset | Change | No read | Best fixed | Adaptive | Contexts improved over fixed | Exact only with adaptive choice |
|---|---|---:|---:|---:|---:|---:|
| Tomography | A → B | 9,180 | 4,929 | 4,331 | 160 | 6 |
| | B → C | 12,989 | 6,342 | 4,414 | 183 | 35 |
| | C → D | 13,358 | 6,873 | 4,947 | 181 | 23 |
| **Total** | | **35,527** | **18,144** | **13,692** | **524** | **64** |
| Transducers | A → B | 114 | 31 | 17 | 4 | 0 |
| | B → C | 117 | 26 | 14 | 3 | 1 |
| | C → D | 127 | 40 | 24 | 3 | 1 |
| **Total** | | **358** | **97** | **55** | **10** | **2** |

Tomography produced 7,171,224 errors across 56,877,216 weighted bit decisions. The oracle made 7,157,532. Transducers produced 1,511 errors across 36,600 bit decisions. The oracle made 1,456. The adaptive controller matched the oracle on 103,540 of 111,708 tomography trials and 574 of 615 network trials. Worst single-trial excesses were 11 and three. The pooled improvements over fixed counts are 4,452 and 42 mistakes, respectively 24.54% and 43.30% of the **fixed policy's excess**. The absolute changes in error rates are only 0.0078 and 0.1148 percentage points. Scenarios are dependent sensitivity tests with equal unit weights. No future drift distribution is inferred.

### Two successes and two hard failures

[Witness calculations](witness.log) · [Tomography costs by state](counts-cert.json) · [Network costs by state](networks-cert.json)

- **Tomography, B → C, histogram 4, total 63.** To recover the oracle on all trials in code 0010, the cut must be A ≥ 30. Code 0011 requires A ≥ 34 or A ≥ 35. No single fixed cut works. Adaptive loss is 22,548 across 307 trials, exactly the oracle, versus 22,578 fixed. The default display moves one (27,36) to (30,33). The chosen count returns 66 instead of 65 and uniquely identifies that trial.
- **Network, B → C, Nth_vs_Da_opt_Db_big.** Code 0001 selects columns 3 and 7. Code 1101 selects column 7. Their sets of oracle-attaining masks are disjoint. Across 57 trials the adaptive policy makes 72 mistakes and the best fixed one makes 76.
- **Tomography, B → C, histogram 4, total 60.** The unchanged trial and the change (24,36) → (32,28) both give code 0000 and count 27 at A ≥ 34. Individually they need 134 and 132 mistakes. Their best shared policy needs 267, one more than their separate sum. Across all scenarios at this code, even the best of 21 cuts leaves six extra mistakes.
- **Network, B → C, Nth_vs_Da_opt_Db_small.** Trial 9 moves one unit from Extrinsic MicrowaveDownconversion to Intrinsic OpticalDownconversion. Trial 19 moves one from Intrinsic OpticalDownconversion to Extrinsic Microwave Swapping. Both give code 0111 and one unit on column 7. Optimal individual losses are four each. Every common policy incurs at least ten total. No available final cut eliminates the excess in this code.

The failures quantify the cost of the specified retained code. Other encodings can change those lower bounds.

## Why the classical comparison is exact

For any subset G of possible worlds define pooled weights W(G) = Σₓ∈G w(x). A fixed policy's loss is linear in weights. Its total loss over G therefore equals its loss on W(G). For a candidate subset M the best leaf predicts each bit by the weighted majority in M and costs the sum of the minority weights. Ties go to zero.

Let F(W) denote the minimum over all depth-two trees. For each possible root, independently minimize the sum of two leaf costs on its no branch and on its yes branch, including stop. Add and take the minimum root. No greedy choice is needed. If G(s,q,v) is the set with code s and potential count v for mask q, define

    C(s,q) = Σᵥ F(W(G(s,q,v)))
    adaptive cost = Σₛ min_q C(s,q)
    fixed cost    = min_q Σₛ C(s,q).

This is both a lower bound and an attaining policy. A randomized mixture cannot improve this expectation. The bound covers every adaptive controller receiving the same four-bit code, observations and calibration. It does not optimize all possible encoders. The [integer verifier](verify.py) independently rebuilt all 18,112 attained code classes from target masks and scored all root and branch alternatives, responses and deployed plans. [Verification](integer.log). The [Lean probe](Probe.lean) proves the general decoder equivalence with tied good plans and the fixed-read obstruction, using the existing continuation and recovery results. [Axiom output](lean.log). The numerical search and the loss identity are separate computational and written arguments.

## What ran natively

The experiment uses the 12-source Obelisk core with pinned 549,248-byte executable, SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e. The [C++ driver](trial.cpp) supplies the code, posterior weights, candidate cost vectors, the two-question solver, the source and the plan banks. It does not hand the winning cut to the native selector. [Swift extension](Native.swift) compares the competing integer costs using a 256-entry comparison program compiled by native finite. The host finds the highest differing hexadecimal digit. Native Decision.run compares those digits via Exchange.choose. The winner stays on ties. Native Decision.compile builds the conditional query program and Decision.run executes it on each retained code. The faster variant also tests the stopping lower bound through the native comparison.

Timed runs link the unchanged non-entry Swift files into a separate extension. The original binary and packages were untouched. Independent [selection replays](compare.log) checked the cost rankings over 105,955 pairwise comparisons using the pinned binary on integer excess costs from the independent verifier. [Action replays](replay.log) confirmed every selected query on the actual codes. [84 checked native jobs](receipts/) include the comparator, query applications and isolated replays. Every job was repeated with the expected digest. This is a new controller using native operations and a shared classical scoring algorithm. It does not establish an autonomous geometric derivation of the score, encoding or question menu.

## CPU and memory

Medians over 11 measured rounds following a warm-up. CPU is process time on the Apple M4. Each row covers building all context policies across B, C and D and deploying them once per scenario. Independent column medians need not add. Peak RSS is the median high-water process size over fresh launches. Native loads the Swift runtime. CPU excludes process launch, dynamic loading, benchmark input parsing, test oracles outside the timed algorithms, receipt checking and the visualization. The stopping variants pay for computing the bound. Code construction, posterior planning, native comparator setup, aggregate source evaluation, disconnection and plan retrieval are charged. The precomputed input calibrations are common. The simulation never charges a device latency or claims physical acquisition.

| Dataset and path | Build ms | Replay ms | Total CPU ms | Peak RSS MiB | Max policy payload B |
|---|---:|---:|---:|---:|---:|
| Tomography · native with stop | 170.228 | 5.409 | 175.637 | 9.50 | 1,192 |
| Tomography · classical with stop | 144.127 | 2.084 | 146.074 | 2.41 | 584 |
| Tomography · native exhaustive | 172.338 | 5.131 | 177.434 | 9.27 | 1,192 |
| Tomography · direct exhaustive | 147.990 | 1.940 | 149.959 | 2.08 | 584 |
| Networks · native with stop | 7.200 | 0.033 | 7.232 | 8.63 | 1,048 |
| Networks · classical with stop | 7.073 | 0.012 | 7.085 | 1.44 | 616 |
| Networks · native exhaustive | 16.484 | 0.038 | 16.517 | 8.61 | 1,048 |
| Networks · direct exhaustive | 13.599 | 0.009 | 13.608 | 1.44 | 616 |

The stopping rule exits when a candidate attains the sum of the best separate losses in its class. Both paths use the same rule and hold identical policies. The native path won zero of 11 paired tomography rounds. Network wins split 5 of 11, with interquartile ranges of 6.67–8.44 and 5.99–7.97 ms. The data leave no persuasive network CPU advantage. Native deployment alone took about 2.6 and 2.7 times the matched lookup time.

The policy payload counts 16 × 3 × 7 bytes of plans, a 40-byte coefficient record, two 32-bit integers per cut for masks and reference counts, and either 16 direct action bytes or the Swift decision record, node and root payload. This is a per-context deployment allocation, not a minimum encoding theorem. The process also has shared input descriptors, planner scratch, code and runtime. These are included in RSS and excluded from the payload. Private history is logically four bits, packed in the cutoff test. C++ uses native integer temporaries. If all three stages and every context were banked simultaneously, the counted payloads would sum to 1,235,968 versus 996,360 bytes on tomography and 11,152 versus 7,800 on networks. In this experiment contexts are processed serially.

[Timing samples](cpu.csv) · [Performance distributions](stats.json) · [Complete sweep](results.csv)

## Why a relabeling can cost more

D is C with a fixed bit reversal and complement. It preserves the full-information optimum. The four-bit summary is recomputed from the enlarged prefix for each trial, so adding C to the old checksum can merge states the shorter prefix distinguished. This explains why the last two oracle totals agree while the four-bit losses differ. A controller permitted to retain the previous code unchanged could reuse the C policy under the known relabeling. The measured change is a property of this encoder.

## Stronger alternatives at the same budget

The index control stores the modular change in the weighted candidate index. Spread greedily assigns coefficients to create many distinct directed differences without seeing the new target. Both are computed on the same early inputs and use the same exact adaptive solver. Their different codes give a different view of the source.

| Retained bits | Tomography, prior targets | Index | Spread | Networks, prior targets | Index | Spread |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 34,209 | 34,209 | 34,209 | 390 | 390 | 390 |
| 1 | 32,908 | 33,285 | 30,158 | 345 | 351 | 321 |
| 2 | 27,696 | 30,439 | 25,243 | 250 | 248 | 207 |
| 3 | 20,518 | 24,588 | 19,769 | 144 | 145 | 120 |
| 4 | 13,692 | 19,721 | 14,867 | 55 | 44 | 66 |
| 5 | 7,857 | 18,080 | 9,492 | 17 | 44 | 6 |
| 6 | 4,350 | 17,994 | 4,201 | 2 | 44 | 0 |
| 8 | 3,081 | 17,994 | 123 | 2 | 44 | 0 |

These are excess mistakes. At four bits the previous-target code works best among these three on tomography. The index control wins on networks, 44 versus 55, using 7.87 ms CPU for its different problem. Spread reaches zero on networks at six bits. On tomography at eight bits it leaves only 123 mistakes above the oracle against 3,081 with the previous-target code. The controller comparison establishes the value of adaptive choice. The encoder comparison shows how quickly that value can change with representation.

## Reading the model

The [3D replay](FinalRead.html) covers all 777 contexts at all three transitions. Blue is the mean weight change given the stored bits, mint is the mean after the reply, and gold is the evaluator's true change. Their span is at most three-dimensional. An orthonormal basis preserves those vectors exactly up to floating point. The other trial projections can overlap. A nonzero residual can still allow an optimal decision. The four witness buttons switch between records requiring incompatible cuts and histories invisible to the selected count. These are finite classical Hilbert-space projections. No measured quantum state or speedup is inferred.
