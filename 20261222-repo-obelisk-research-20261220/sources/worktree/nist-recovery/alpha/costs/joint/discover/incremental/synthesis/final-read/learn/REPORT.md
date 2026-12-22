# What four bits keep

[Explore the 3D experiment](FourBits.html) · [Tomography](tomography.png) · [Network tables](network.png) · [Tie experiment](ties.png) · [Replay and data dictionary](RUN.md)

**Obelisk learned a four-bit partition that attains the absolute pair-collision bound on all 29 legal observation menus.** After the target appeared, 355 tomography classes and two network classes had to change the observation to remain optimal between B and C. In 98 of those tomography classes both choices were unique. A classical implementation learned exactly the same partition and reproduced every decision at lower median CPU and memory. The measured advantage belongs to conditioning the read on the retained record. The experiments show no advantage exclusive to the native implementation.

## One switch you can inspect

Open the viewer and select **Before switch** and **After switch**. Both runs use histogram 3 with total 40. The four bits **1001** mean exactly one of four one-unit moves between detector pairs. Values in the last two columns are the count changes that each candidate observation would return. Only the selected column is available on any given run.

| Donor | Recipient | A ≥ 16 | A ≥ 22 |
|---|---|---:|---:|
| (12,28) | (16,24) | +1 | 0 |
| (18,22) | (22,18) | 0 | +1 |
| (23,17) | (18,22) | 0 | −1 |
| (33,7) | (26,14) | 0 | 0 |

For target B, **A ≥ 16** uniquely minimizes total loss over the class at 23 bit mistakes. The runner-up costs 24. For C, **A ≥ 22** uniquely minimizes loss at 26. The runner-up costs 29. For the second row, B returns 7 and leaves three possibilities. C returns 6 and isolates the transfer. The announced target alone changed the optimal observation. Each run starts from the same record. [Raw scores](counts.costs) · [Lean choices](counts.allowed) · [Witness calculation](witness.log)

For the network table N_vs_Ea_opt and code **0000**, target B needs columns {1,3,4,5} or {1,3,4,5,7,8}. C needs {8} or {4,8}. No shared optimum exists even though neither individual choice is unique. Column numbering starts at one.

## What was supplied

The frozen contexts derive from 13 files in the [NIST tomography tutorial](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and five [NIST transducer tables](https://data.nist.gov/od/id/mds2-2844). There are 772 histogram and total-count contexts from 25,378 shots and five tables with 33 candidate columns at unit weight. The [prior task](../REPORT.md) and [frozen design](contract.md) specify the legal threshold or complete-row masks, context boundaries, target schedules and units. This is an offline test on known archives with constructed targets and synthetic changes. No physical source was remeasured.

An admissible history leaves the nominal weights unchanged or moves one unit from one supported candidate to another. There are N = 1 + n(n−1) equally weighted histories per context. Each is evaluated on B, C and D. B replaces four original compositions with fresh predicates. C uses the new predicates and their compositions. D permutes and complements C, so it is a symmetry check and adds no independent task evidence. The scores sum weighted Hamming mistakes on eight prediction bits. Each deployment gets at most two binary questions on a candidate, including adaptive choice of the second. Stopping is legal. Even the reference with full knowledge of the changed weights has that deployment limit.

**Four bits is the private record across the boundary.** Before capture the learner gets only support size and legal masks. The public nominal block is available when encoding. The source compares the entire changed block to that reference, locates a donor and recipient in temporary storage and evaluates the compiled mapping. Only a nibble crosses to the controller. This change from the previous additive checksum permits a nonlinear block encoder. A four-bit streaming machine with no scratch space is a different constraint. Context, public codebook, target and decoder bank are separately available. No changed weights, past replies or private addresses carry over to the next run. The task family was previously studied. Only the fitting process was blinded.

## Discovery before the announcement

The [menu exporter](public.py) strips weights and target words. The standalone [fitter](fit.cpp) reads those menus. A transfer has a signature of count changes, each −1, 0 or +1. For each of 16 classes, try every legal mask and count the unordered pairs with equal answers. Take the minimum over masks, then sum over classes. [The search](learn.hpp) removes a history, prices its insertion in all classes and chooses the smallest increase. Ties favor fewer occupants, staying in place, then smaller class ID. Deterministic restarts are capped at 12 and each attempt allows up to eight passes. Repeated menus share a code. [Encoder commitments](commit.sha) cover all three targets. The search did not receive a successful partition.

This is a hybrid implementation. C++ constructs signatures, counters, candidate costs and policy scores. The [native extension](Native.swift) runs the Obelisk finite comparison program on the most significant unequal hexadecimal digits to select placements and final reads. It compiles and evaluates the source and read mappings with Decision.compile and Decision.run. The pinned 549,248-byte executable checked all 29 encoder programs, 199,980 placement comparisons, 140,694 primary read comparisons and the routers. [Training replay](capacity.log) · [Read replay](compare.log) · [Binary pin](pin.py). The algorithmic objective, search and posterior scoring were supplied for this study. These results do not establish a cone-specific separation.

### Why the structural optimum is global

For fixed context and target, a deterministic read depends only on the code. There are at most 16 × 3 = 48 distinguishable transcripts. If N = 48d + r, then any allocation has at least

**F(N,48) = 48d(d−1)/2 + rd**

indistinguishable pairs. Moving an item from a group of size a to one of size b with a ≥ b+2 saves a−b−1 pairs. Balanced group sizes attain the lower bound. Lean proves the supporting inequality for an arbitrary list of occupancies, padded with zeros as needed. The [independent enumeration](learncheck.py) checks equality against the legal masks on every fitted menu. This certifies the solutions even though the search itself is heuristic. At n = 25, 601 histories require at least 3,468 colliding pairs. The learned code reaches that number.

For a single common mask q, group the histories by its three answers and allocate each answer group evenly to 16 codes independently. The exact bound then is the sum of F(group size,16) over the groups, minimized over q. This competitor may redesign the encoder around its fixed mask.

| Structural experiment, each context once | Tomography | Networks |
|---|---:|---:|
| Histories | 37,236 | 205 |
| Pairs sharing four bits before reading | 223,286 | 230 |
| Best fixed read with freely optimized code | 71,096 | 27 |
| Learned code with best identity-preserving read | **64,253** | **27** |
| Contexts with a strict adaptive advantage | 202 / 772 | 0 / 5 |
| Contexts with all histories identified | 598 / 772 | 2 / 5 |

The last rows concern preserving identities. Actual deployed reads below optimize prediction loss. They can deliberately leave more histories merged. No universal prediction-optimality claim over all four-bit encoders follows from the identity bound.

## The final observation and its necessity

After announcement, for each occupied class and each legal mask, split the possible weights by count reply. In each reply group, sum the weight vectors. For any fixed deployment policy its summed loss equals its loss on that summed vector, by linearity. For each root question, independently try every second question on each branch and choose the majority bit in each leaf for all eight outputs. Minimizing over roots and summing reply losses therefore gives the exact class cost. Randomization cannot beat a minimum by mixing alternatives. Any optimal controller with this code, prior, budget and calibration must select a minimizing mask. In 159 singleton contexts the single charged read confirms a total.

[Probe.lean](Probe.lean) imports Obelisk, uses recovery and continuation, and proves decoder conditions, optimality of the selector and necessity under strict separation. The Lean executable computed the first minimum for every cost row before the isolated replay. A mismatched command aborts the run. [Deliberately incorrect command](challenge.costs) · [Rejection](refusal.log) · [Axioms and decisions](lean.log). The numerical scores and the file-processing run are empirical. [Independent integer verification](integer.log) rederived all losses and checked actual policies. Kernel checking covers the stated general lemmas.

| Primary gate | Tomography | Networks |
|---|---:|---:|
| Occupied context–code–target classes | 24,609 | 231 |
| Only one legal observation | 1,206 | 0 |
| Unique minimum with competitors | **1,646** | **7** |
| Multiple equivalent minima | 21,757 | 224 |
| Classes with disjoint B and C optima | 355 / 8,203 | 2 / 77 |
| Unique on both sides and changed | 98 | 0 |

The source process sent packed nibbles in shuffled order. Pinned native routing agreed with the Lean command file for every event. The source accepted one command per event, returned one count each and exited. A fresh decoder received the public policy bank, code and reply. All 112,323 seven-byte policies matched. [Isolation log](isolate.log) · [Classical equality](match.log) · [Validation](validation.log)

## Prediction results

Excess bit mistakes above the full-information reference, summed across the three announcements. A fixed read may depend on context and target, while an adaptive read can also use the four-bit class. All rows except the first two get adaptive reading.

| Method | Tomography | Networks |
|---|---:|---:|
| Learned code, zero reads | 33,766 | 369 |
| Learned code, best fixed read | 16,335 | 87 |
| **Learned code, Obelisk and matched exact classical** | **11,062** | **3** |
| Classical code fit for one fixed mask, then allowed adaptive reads | **10,891** | 4 |
| Prior-target base-three checksum | 13,692 | 55 |
| Additive index | 19,721 | 44 |
| Greedy additive spread | 14,867 | 66 |
| History rank modulo 16, follow-up | 12,265 | 5 |

The reference losses are 7,157,532 / 56,877,216 and 1,456 / 36,600 bit predictions. The learned code equals the reference in 105,141 / 111,708 and 612 / 615 trials. It beats the best fixed read in 463 and nine context–target pairs. In **137 and six** of those pairs it reaches the reference exactly while every fixed read fails. This proves one adaptive observation necessary and sufficient there under this record and budget. The learned scheme adds **36 mistakes on unchanged tomography** across 27 runs. The fixed-mask fit adds 15 and the old checksum adds zero. On unchanged network inputs all three are exact. [Full scores](results.csv)

Two hard failures can be replayed with **Collision I** and **Collision II**. For histogram 4, total 60, target C, code 1111 and reply 36 at A ≥ 33 conflate unchanged weights and the move (21,39) → (31,29). Separate optima cost 134 + 132. The best common policy costs 267. For N_vs_Ea_opt, C, code 0111 and count 1 on columns {1,4}, separate optima cost 2 + 0 and the best common policy costs three. For each two-history subproblem one distinguishing bit is necessary by the strict gap and sufficient by routing to the two individual optima. This local repair claim is limited to the displayed pair. [Exact enumeration](witness.py)

## A second experiment on the ties

The prespecified rule selects the first minimum. After inspecting those results, I ran a second rule on the identical partitions. Among equally accurate reads, choose the fewest remaining pairs, then the first index. In each occupied class at most 38 histories were observed, hence at most 703 pairs. The new selector minimizes 1,024 × loss + pairs. [Lean priority theorem](secondary/Probe.lean) proves that less than 1,024 pairs cannot override a lower loss. Both datasets passed [independent recomputation](secondary/integer.log) and [disconnected replay](secondary/isolate.log).

| Remaining pairs, summed over the indicated target | First minimum | Fewest pairs at equal loss | Absolute pair floor | Excess mistakes to demand that floor instead |
|---|---:|---:|---:|---:|
| Tomography B | 144,409 | 73,805 | 64,253 | 1,102 |
| Tomography C or D, each | 149,828 | 75,535 | 64,253 | 1,824 |
| Networks B | 50 | 27 | 27 | 0 |
| Networks C or D, each | 66 | 30 | 27 | 3 |

Across B, C and D, the second rule reduces pairs from 444,065 to 224,875 and from 182 to 87 at the same aggregate loss. It makes the combined optimum unique among competitors in 5,634 and 16 classes. It also improves 630 individual tomography trials and worsens 620. Unchanged tomography excess rises to 39. All network trial losses are unchanged. [Tie bounds](ties.log) · [Actual switches](delta.log). The next test worth running is a genuinely unseen future target after disconnection. That would establish whether the additional distinctions retained by tie-breaking have predictive value.

## CPU and memory

Apple M4 process CPU milliseconds for fitting, planning and a normalized traversal of all three targets. Peak process RSS includes the runtime. Max B is the largest active encoder, routing and policy payload, with allocation overhead and scratch excluded. Each entry is a median across 11 fresh-process rounds after warm-up. The two primary pruned rows both stop at the full-information lower bound. The two exhaustive rows price every active alternative. [All rounds](cpu.csv) · [Quartiles](stats.json) · [Paired ratios](metrics.log)

| Dataset and controller | Build ms | Replay ms | Total CPU ms | Peak RSS MiB | Max B |
|---|---:|---:|---:|---:|---:|
| Tomography · Obelisk pruned | 257.74 | 24.450 | 282.41 | 10.17 | 12,972 |
| Tomography · classical pruned | 199.37 | 2.813 | 202.18 | 2.83 | 945 |
| Tomography · Obelisk exhaustive | 303.08 | 24.157 | 327.03 | 10.13 | 12,972 |
| Tomography · classical exhaustive | 240.91 | 2.892 | 243.81 | 2.61 | 945 |
| Tomography · fixed-mask fit | 196.97 | 2.874 | 199.87 | 2.91 | 945 |
| Networks · Obelisk pruned | 8.94 | 0.098 | 9.03 | 8.91 | 2,072 |
| Networks · classical pruned | 6.80 | 0.014 | 6.82 | 1.61 | 637 |
| Networks · Obelisk exhaustive | 25.74 | 0.093 | 25.84 | 8.91 | 2,072 |
| Networks · classical exhaustive | 21.92 | 0.013 | 21.94 | 1.61 | 637 |
| Networks · fixed-mask fit | 5.92 | 0.014 | 5.93 | 1.63 | 637 |

Fitting and setup alone cost 26.23 versus 4.30 ms for pruned tomography and 2.16 versus 0.11 ms for networks. The classical solver stores two code entries per byte and routes by a 16-entry table. The native solver uses compiled Swift decision programs. Timing includes controller construction and execution, excludes library loading, input parsing, diagnostics, process isolation and the separate Lean run. Timing differences describe these implementations under the measured load. They do not prove a universal speed separation.

The [one-time primary Lean run](gate-time.json) used **3.018 CPU seconds and 1,142 MiB peak RSS** for both datasets combined, including startup, imports and theorem checking. It is required for the checked replay. The [separate secondary gate](secondary/gate-time.json) used 1.484 CPU seconds and 1,502 MiB. The second rule can require more search before stopping. Its native versus classical controller medians were 391.92 vs 292.69 ms and 10.19 vs 2.86 MiB on tomography, 16.72 vs 14.90 ms and 8.88 vs 1.64 MiB on networks. [Secondary CPU and memory](more.log). These were separate runs under variable system load.
