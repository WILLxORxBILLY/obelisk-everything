# A measure from signed continuation, not from a scheduling oracle

Dec 31 2026; connects [Entropy Report36](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked) to one exact form of process-induced counting. This is a conditional theorem on a declared continuation graph and independent replay of the historical phase labels. No assertion that the actual native service permits every walk, that a step must occur, or that the unsigned empirical law equals this signed law.

## 1. Exact cycle certificate

In a finite directed continuation graph reachable from a specified source, an issued edge e contributes a bounded vector f(e) to a record. Normalize by number T of issued edges. A common limit p for **every** permitted infinite walk exists exactly when all reachable directed cycles have mean p. Necessity: reach a cycle and repeat it. Sufficiency: remove cycles from any finite walk; their f−p sums vanish and the remaining simple path has at most |V|−1 edges. Thus the error has absolute norm at most (|V|−1) max_e ||f(e)−p|| / T. A weighted version uses f−pw and strictly positive additive weights w, or a separately guaranteed diverging positive denominator. In a recurrent SCC the zero cycle-sum condition is equivalent to f(e)−p being an endpoint potential difference (define via path sums from a basepoint and use a return path). All reachable cyclic SCCs must agree for the unrestricted all-walk law. This is a special finite-graph consequence of known cycle-mean/rotation-set theory: [Ziemian](https://www.impan.pl/en/publishing-house/journals-and-series/fundamenta-mathematicae/all/en/146/2/108781/rotation-sets-for-subshifts-of-finite-type).

There is a useful sharpened *signed* version for one strongly connected finite graph. Let integer d(e) be signed progress, suppose at least one directed cycle has positive sum of d, and restrict demand to all paths whose accumulated D→+∞. Then a common normalized limit p for Σf/D exists iff for **every** directed cycle C, Σ_C f=p Σ_C d. Sufficiency follows by endpoint potential and bounded numerator remainder, even with arbitrarily long backtracking. Necessity: repeat a positive-progress cycle to fix p. For any other cycle, go from the first to it and back along fixed connectors. A closed walk containing sufficiently many repetitions of the first and a given number t of repetitions of the second has positive progress. Repeating it forces zero sum of f−pd on that closed walk. Vary t by one and, if needed, increase the repetitions of the first to maintain positive progress; subtraction proves f−pd sums to zero on the second. This includes zero-net-progress bounces and negative-progress cycles. For general graphs distinguish SCCs with feasible progress from transient excursions and do not claim uniform finite bounds unless their cycle contributions are likewise controlled. Neither formulation forces an infinite path, a next act, or an output law.

## 2. Actual phase cycle: two distinct answers for two distinct bills

For an N-cycle with issued nearest-neighbor forward/inverse steps, label the oriented forward edge i→i+1 by i. A reverse from i+1→i contributes -1 to **that same edge's bin** i. Define J_i=forward count−reverse count across edge i, and D=ΣJ_i. The divergence of J is the start minus end delta. Thus J is a uniform integer circulation plus the indicator of the oriented path from start to end of length m=D mod N; every J_i is floor(D/N) or ceil(D/N). For D≠0, J/D is nonnegative and sums to one, and

    TV(J/D, uniform)=m(N−m)/(N|D|).

At every nonzero full signed lap, J/D is exactly uniform irrespective of all intermediate backtracking. For any fixed phase-labelled statistic its mean under this defined measure approaches the uniform phase mean as |D|→∞. At full laps the mean is exact. For a nonlinear statistic such as entropy, form the resulting distribution first and evaluate entropy on it. This law is not an equivalence of every actual interaction: the full signed trace, its raw visits and the costs of issuing them remain distinct.

**Unsigned counterexample even with progress and edge fairness.** At one fixed edge, bounce k² times in block k, then take a complete lap forward, a complete lap inverse and one more forward. Every permitted directed edge is visited infinitely often, and winding tends to infinity. The unsigned departure histogram is concentrated asymptotically on the two bounce endpoints, because Θ(k³) bounces dominate Θ(k) complete laps. Thus neither weak/edge fairness, recurrent phase map nor unbounded net progress forces the *raw* uniform measurement law when inverse is allowed.

**The edge bin is essential.** Simply assigning +/− signs to the phase of departure is not the same measure. Bouncing at an edge with opposite signs produces +1 to one departure bin and -1 to its neighbor ad infinitum. The resulting normalized entries need not be nonnegative and the signed expectation may exceed 1 in absolute value. Correct cancellation uses the same authenticated oriented edge and the stipulated forward-phase label. It is not free to infer that a physical event designated inverse really was the inverse or that an analog skip should be counted as all intermediate visits.

A useful extension: a general finite phase graph covering the 512-cycle, even with non-nearest-neighbor acts, has a forced signed statistic precisely if its additive f−pd is a coboundary on the progressing SCC under the criterion above. If an issued edge's displacement is interpreted as a multi-edge walk, that interpretation must be separately specified; it is not evidence those intermediate observations occurred.

## 3. Independent exact replay on the original phase table

The source is Report36 [packet.csv](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/packet.csv), git blob b49b114424259e3ef528681486c022f78d1dc294. Read its actual 4,382 rows, verify eight active names 286–293 each provide all 512 unit-weight phases, and both original and four-slide signs balance within each active name.

For **each** of these eight addresses, phase 36 and 37 both have four-slide +1; the actual original signs there both are −1. Run 96 blocks of the fair reversible schedule above:
- 746,528 issued edges, 49,152 net forward advances, 599,648 unsigned departures on the two favored phases (80.33%).
- Raw signed four-slide numerator +599,072 out of 746,528 (bias ≈0.80250); original sign numerator −599,072 out of the same count.
- Correct signed edge count 96 for each of 512 edges. Both four-slide and original signed means exactly zero.
- Wrong signed departure bins range from −299,440 to +299,632 (not a probability distribution). Bounce instead across phases 4 and 5 with their four-slide signs −1,+1, and the wrong signed mean numerator is −599,072 over 49,152, violating the unit bound; correct oriented-edge binning still gives zero.
- Independently checked 5,292 mixed partial prefixes of three deterministic pseudo-random signed traces, exact floor/ceiling and TV numerator identity each time.

[Replay](phase-current-check.mjs) (requires the exact source CSV) · [outputs](phase-current-checks.json). Reports source pins and exact arithmetic, no imported interpreter/Lean/hardware run.

## 4. Consequence for the common experiment

This is a useful precise answer to the measure problem, not derivation of an unconditional execution law. Three different models give three different facts:
1. Forward-only actual issued 512-phase laps: uniform unsigned phase occupancy at complete laps.
2. Bidirectional actual issued phase path with edge fairness and net progress: raw occupancy need not approach uniform and entropy of the raw sign need not approach one bit.
3. The same signed actual path with its certified inverse orientation and canonical edge bin: uniform signed net occupancy at full laps. If this *declared observation law* is the measure, the historical per-active-address uniform phase average is scheduler independent.

The result fixes neither masses across different addresses nor the 286 inactive names/flat weights. The historical total mass is 150,528, with 4,096 active units; one full signed lap in each active name plus the prescribed inactive weights would recover that weighting, but the number of laps per name and flat weights must be justified as separate observations. Neither the next act nor the historical empirical frequency is forced by F2, F18, or the cycle graph alone. Actual net progress, accurate orientation and an authentic common phase source remain obligations. This does not replace the separate Claude nonlinear population-convergence proof (different source and dynamical formulation).

Use this as an exact falsification control for the currently active entropy and Origin sessions at their next publication; do not interrupt their current runs. Derive the signed counting law only if the same actually available oriented record, request path and resource bill support it. Otherwise preserve the obstruction rather than impose the law.
