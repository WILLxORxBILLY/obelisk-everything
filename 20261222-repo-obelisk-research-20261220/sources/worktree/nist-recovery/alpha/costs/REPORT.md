# What does a retained distinction cost?

18 December 2026 · NIST finite support · local self-audit · v7 a876894371a9f56a1a0670d20734fbb2b49933cf

[Open 3D comparison](Distinctions.html) · [Frozen plan](contract.md) · [Reproduction](RUN.md) · [Raw timings](times.csv)

**Verdict.** Reusing graph programs helped. Neither dataset demonstrated a distinct advantage for Obelisk over the best matched classical representation or policy. For two retained observations, a cheap local rule traded correctness for planning time. Ordinary balancing reproduces that rule exactly. Costs are measurements on this machine and these small supports. There is no claim of a universal fastest implementation.

## Tasks and choices

[Tomography tutorial](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) supplies 25,378 shots from 13 files. Context is (histogram,total), known throughout. There are 772 contexts containing 4,300 distinct ordered pairs. P and Q are the previous bright labels A≥6, B≥10. R is A>B, S asks whether A is odd. R and S are diagnostic choices, not NIST quantum observables. [Microwave network tables](https://data.nist.gov/od/id/mds2-2844) give five known contexts, one per CSV, with 33 total candidate columns. Each table uses all nonconstant binary masks from nonnegative threshold probes on complete rows of the prior study. P,Q,R,S use indices round(j(m−1)/3) for j=0…3 in numeric mask order for a menu of length m. The mask order is a supplied convention. The original x, q and row indices are in base.json, last five entries. A uniform column prior gives larger tables greater weight in pooled totals.

Both suites ask P, Q, R, S, P XOR Q, P AND Q, R XOR S, and (P XOR Q) AND (R XOR S), in that order. Counts and networks JSON list every target and weight. No held-out inference. Targets, scheduling, and warmup choices are experimental controls. The prior transducer model and tomography examples are not new physical measurements.

## Logical memory versus allocated memory

For each known context the least sufficient code identifies the attained answer vector. Distinct vectors differ on an allowed future question, so merging them precludes exact recovery. Equal vectors answer every listed question by projection. A Boolean function of retained answers is constant on each such class. Thus class counts for successive prefixes are

| Task | P | +Q | +R | +S | After each of four compositions |
|---|---:|---:|---:|---:|---:|
|Detector pairs|963|1,008|1,326|2,178|2,178|
|Network columns|10|15|22|26|26|

These are sums across known contexts. The maximum per context is six classes on either dataset, giving a tight three-bit fixed-width bound plus a shared context-specific decoder. This is the cost per hidden sample if encoded with access to its full answer vector. Two answers give at most four leaves. The three-bit alphabet does not imply three physically available probes suffice. [Lean](Probe.lean) checks family recovery, function composition and the singleton continuation criterion. [Axioms](lean.log) are within the allowed list. No kernel verification of empirical tables or timings. The prior Ising fusion obstruction still applies. Memory is required here by stipulated future questions without access to the original candidate, never from fusion alone. No averaged-face elimination is involved.

## 1 · Retained programs given the candidate index

Each method receives the same four raw truth columns. It materializes and retains all eight mappings and returns one bit for every candidate and target in order. We compare complete programs here, not hidden-state probes. Composition is pointwise XOR or AND using the retained prior functions. Obelisk evaluates the inputs then recompiles the result. This is a supplied composition procedure. No native Boolean graph apply optimizer is assumed. The memoized version interns identical (length,mask) inputs across contexts. The classical BDD recursively splits low bit first and interns common nodes across targets. The other controls use indexed bytes or one UInt32 per column per context. Maximum domain 25. Neither packed words nor this timing result extrapolate to arbitrarily large domains.

| Dataset and implementation | Build µs | Compose µs | Read all µs | Live heap B |
|---|---:|---:|---:|---:|
|Tomography · Obelisk|6829.54|6672.29|1640.88|865264|
|Memoized|2131.50|3218.33|1609.75|168512|
|Shared BDD|637.79|1261.13|703.50|79872|
|Bytes|234.96|796.58|478.33|77824|
|Packed|243.79|15.92|664.88|28672|
|Transducers · Obelisk|61.23|73.17|13.33|8464|
|Memoized|59.18|57.14|13.61|6816|
|Shared BDD|9.55|11.41|5.69|2176|
|Bytes|1.47|4.81|3.32|512|
|Packed|1.30|0.28|4.41|192|

Pinned SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e. 585 distinct input vectors across both datasets. Each of 21 finite/apply batch files contains the request with expected SHA-256 and both matching responses. All outputs checked including first-occurrence polarity. main.swift calls unchanged Decision.compile and Decision.run in a separate optimized Swift harness with source hashes in sources.sha. Every program node and root matched the pinned binary before timing. Every control decoded each bit correctly. The compiler includes its own mandatory row checks. Controls are validated outside the clock. Timed results include Swift dispatch, normalization, graph work and allocation but exclude input loading, external validation, process launch, serialization and receipt generation. The native and BDD variants have different node sharing strategies and layout. These are measured implementations, not inherent complexity lower bounds.

Median thread CPU nanoseconds in times.json with approximate 10–90% ranges. Five interleaved launches per method, nine post-warmup observations per launch, network measurements averaged over 80 trials per observation. Heap is the delta in Darwin malloc statistics after dropping construction dictionaries and retaining the executable store. Capacity is a separate array payload estimate. Process peak RSS includes input, runtime and validation. Both are recorded in times.csv. Very small timings and heap deltas are allocator and hardware sensitive. Read speed is a separate objective from build speed. Byte rows read fastest in both datasets.

## 2 · Two fresh questions for each target

The unknown candidate is now hidden. The original threshold menus, priors and context are common to all policies. Every leaf predicts the weighted majority for its current target. Maximize correct predictions. The cone tree reuses native signed departure rankings from ../scores.json, with no charge for generating the bank. At each split p is the no mass fraction, r=1−p², h=1−(1−p)². Departure 2p(1−p) has exactly the same ordering as negative absolute mass imbalance. The prior Lean identity and native replay apply. Exact integer balancing reproduced every action and leaf. Rankings are read with rational keys, so the CPU difference includes lookup overhead and does not establish a geometric lower bound.

The exact adaptive recurrence maximizes the sum of its two child scores. Terminal score is max(positive weight,negative weight). Rebuild clears caches between calls, Cache retains them keyed by subset, horizon and restricted target, Direct also recognizes a target already in the question menu. The specialized algorithm on ordered counts uses a linear scan DP on at most four contiguous prediction runs. A depth-two threshold tree has at most four intervals. Conversely any such prediction can split at the middle change and then split each side once. The network solver checks one-step child probes under each root with early stops. All four exact solvers agreed on every context and target. Every returned tree was replayed against its allowed menu. Code in adaptive.py.

| Method | Detector CPU ms | Correct / 203024 | Python peak KiB | Network CPU ms | Correct / 264 | Python peak KiB |
|---|---:|---:|---:|---:|---:|---:|
|Cone ranks|61.730|194969|7845|0.943|237|67|
|Balance|37.013|194969|7790|0.400|237|70|
|Rebuild|147.675|198684|14774|1.512|264|131|
|Cache|96.316|198684|21222|0.946|264|199|
|Direct|90.507|198684|20270|0.660|264|153|
|Specialized|42.640|198684|3291|1.015|264|15|

Median of five shuffled post-warmup Python process CPU runs per method. Times include policy setup and eight target passes. Separate tracemalloc pass includes solver state, caches and returned policies. Existing dataset and score bank are excluded. tracemalloc and Swift heap statistics are different measures. Compare within a layer only. adaptive.json includes complete samples and per-stage medians. Network timing ranges overlap materially. The cone's lower cost than rebuilding reflects a different accuracy point. A cached change does not automatically beat a specialized fresh solve.

## 3 · Two answers once, no further observations

This supplementary regime was added after primary scoring. Both players know the eight-target schedule. The transcript can depend on context and the first answer, then remains fixed for all targets. With no fresh observations the decoder retains eight majority bits at each leaf. The joint recurrence replaces terminal value by the sum of eight majority scores, then optimizes over both questions. The balance clone was verified for every path and predicted bit against the cone replay. It times the cheap algebraic implementation, not a new native compile.

| Task | Clone correct | Joint optimum | Clone / joint CPU ms | Clone / joint live Python B |
|---|---:|---:|---:|---:|
|Detector pairs|194969|197875|43.358 / 257.957|382836 / 384884|
|Network columns|237|251|0.513 / 5.747|3664 / 2960|

A joint tree is more expensive to construct in this harness. Both retain similar amounts on tomography. The network result is small enough that object overhead matters. Times use five process CPU repetitions after warmup with separate traced memory, including output policies, excluding inputs. This implementation rebuilds the shared tree once per suite. It is a different code path from adaptive.py. carry.json records raw runs, counts-carry.json and networks-carry.json record the policies. The joint tree optimizes the sum, not necessarily any individual target. It closes 2906 of the 3715 excess detector errors but cannot match fresh exact probes in all contexts. That gap measures the price of a fixed transcript under the stated menu.

## 3D interpretation

Storage points are rescaled log10 build CPU, composition CPU and heap coordinates. The error views use the real Hilbert space of functions on candidate rows with inner product sum of weight times the product. For each target take the cone error indicator minus the comparator error indicator. Project onto three disjoint group indicators divided by square root of group mass. The three orthonormal axes are reference histograms 0–3, population 4 and phases 5–12, or the two negativity tables, optical loss table and two cooperativity tables. Each coordinate equals the group excess errors divided by square root of group mass. One common scale is used per error view. Lines follow the supplied target order. This is an error projection, not quantum state reconstruction. Opposite individual wins can cancel. The right panel reports both exclusive wins and both failures. Distinct solutions with equal optimal scores may distribute individual errors differently.
