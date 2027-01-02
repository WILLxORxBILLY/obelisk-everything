# Core XLI — Geometry induced by charged comparison: exact metric, rare intermediate states, and sharp detour

## Why this joins the research strands
The latest whole-change result (Review Codex Sessions, f2ed104814e688e6263467f8389e148dd897cde7) proves intrinsic indivisibility under *all* generated linear comparisons. Ellis' current closure (b9d6e73654e339704e12a6fb5e7161160a8a344e, framework-20261223/closure/far/README.md) derives distance as the count of retained fact differences. That is an essential bridge, but unrestricted generated comparisons and the actual charged E/U menu are not the same. Core XXX–XL now supply an exact concrete menu. We compute its actual comparison geometry, all possible exact geodesic subdivisions, and a sharp quantitative gap. This restores geometry and force logic to the acquisition research rather than treating them as analogies.

## Definitions (no metric or probability stipulated)
Use the dual binary profile space V*=F₂¹⁶ and the actual admissible directions S. A profile u answers probe x by x·u (ordinary coordinate dual pairing; inverse comparison forms provide chart identifications). Only differences in answers are counted:
D_S(u,v)=# {x∈S : x·(u+v)=1}.
This is the equal-cost fact-rewrite metric. If S spans a proper space, it is a pseudometric on raw profiles and a metric on V*/Ann(span S). For any intermediate w distinct in this quotient, writing d=u+v and e=u+w:
D_S(u,w)+D_S(w,v)−D_S(u,v)=2 # {x∈S : x·d=0, x·e=1}.
Thus the *exact* obstruction to a geodesic intermediate is a probe stable at both endpoints but changed at the candidate. For arbitrary strictly positive probe weights the exact-zero criterion is identical. No assumption about physical trajectories or time is made.

## Exact native metric spectra
Compute D_S from the Walsh transform of the actual binary indicator of S, using D_S(d)=(|S|−W_S(d))/2. The length-65,536 integer transform is complete, not sampling. Counts below are raw displacement multiplicities.

| S | Size | Nonzero distance : count | Zero count |
|---|---:|---|---:|
| full paired charged catalogue |18,304|6144:4; 8192:5; 9088:18304; 9152:28672; 9216:18544; 10240:4; 12288:2|1|
| repaired 15^⊥ (11 calls) |12,160|4096:4; 6016:12160; 6080:40960; 6144:12408; 8192:2|2|
| repaired 63^⊥ (8 calls with arbitrary coherent synthesis) |9,088|3072:8; 4096:10; 4480:9088; 4544:47104; 4608:9312; 5120:8; 6144:4|2|

All nonzero distances on the raw quotient give exact metric separations. Zero multiplicity 2 is not a loss of the entire center record: it is a single invisible *profile* direction, distinct from the zero center-matrix blind space proved in XXXVIII. The distinction prevents collapsing two different information tasks.

## Complete classification of exact intermediate states
Let N=span(15,240,3840,61440), the annihilator of H in XXXIX. Express a member of N as a 4-bit mask of these ordered covectors. For the full menu, **exactly four ordered displacement pairs** (d,e) permit a nontrivial geodesic intermediate:
(6,2), (6,4), (9,1), (9,8).
In coordinate integers these are (4080,240), (4080,3840), (61455,15), (61455,61440). Translation by arbitrary u gives all intervals. Each exceptional pair of endpoints has exactly two nontrivial intermediate profiles; each intermediate incurs exactly half the endpoint count, 6144+6144=12288.

For the 15^⊥ menu, quotient by span(15); only the first pair of distinct intermediate types remains: (6,2),(6,4), up to that invisible direction. Each half is 4096, total8192. For the 63^⊥ menu, quotient by span(63); all four ordered types survive, each half3072, total6144.

To prove completeness, the replay computes all exact distances and checks all ordered pairs *inside the four-dimensional exceptional subspace*, not all 2^32 ordered raw pairs. For outside directions the spectrum supplies sharp positive lower bounds. More explicitly, if T is N modulo any invisible direction, let n_lo,n_hi bound nonzero lengths within T, and l,h bound lengths outside T. For a nontrivial candidate outside the all-T case, the intermediate displacement and its complementary displacement either both lie outside with sum in T, one lies inside, or all lie outside. Detour is at least 2l−n_hi, n_lo+l−h, or 2l−h respectively. All three are positive for each of the three menus. Thus no additional equality cases exist. In the 63^⊥ quotient the raw preimage of T is N+span(63).

This produces a strong contrast with the whole-change theorem: the full space of generated probes forbids every third point, but the actual charge-admitted menu admits two precisely identified exceptional axes of subdivisibility. The 15^⊥ repair removes one of them, while the 63^⊥ repair preserves both. These are properties of declared observable comparisons, not of an assumed continuous spatial path.

## Sharp nonzero detour
The minimum positive excess for a nontrivial intermediate in the quotient is:
- Full catalogue: 4096, attained at d=255,e=15; lengths 8192 total versus 6144+6144.
- 15^⊥ menu: 3840, attained at d=4080,e=769; lengths 8192 versus 6016+6016.
- 63^⊥ menu: 2048, attained at d=255,e=15; lengths 4096 versus 3072+3072.

These follow from the exact all-T census and the three outside bounds; explicit witnesses attain each. They count twice the minimum number of transiently changed stable endpoint comparisons.

## Broader consequences and remaining proof obligations
1. Ellis' fact-count geometry is now an explicit, non-Euclidean comparison metric on the same charge-admitted menu used for acquisition. Most distinct grades are metrically near-equidistant, but the exceptional signed quotient carries the only exact midpoint directions. This is not a derivation of macroscopic 3D geometry, GR, or a law of motion.
2. Whole-change indivisibility is neither automatically lost nor automatically preserved under observable restrictions. The precise losses are determined by signed eligibility conditions, not just the dimension of the carrier. This matters for typed ports and non-invertible coarse graining.
3. The two equally sufficient center-recovery installations have different induced profile geometry. Consequently exact center-recovery sufficiency cannot alone select the canonical physical geometry. This is a concrete first-principles criterion for future installation choices, alongside L2/L3 dynamism and the source/occurrence constraints.
4. Relate to the earlier entropy orthogonality and critical binary exponential: equivalence classes and distances are exact count objects before any probabilities; introducing uniform weights over observations yields familiar entropy readings, but a physical ensemble/measure must be independently derived. No P/NP claim is implicated.
5. The contemporaneous quaternionic handoff b84c4eef7eb3814eacf2364d138c9019d543bf6c distinguishes moving reference, fixed context and exact contact counts. The present result supplies a concrete metric comparison for those choices, not a scalar action on arbitrary nonpointed defects.

## Reproduction and status
Run `node core41-charged-metric.js`. It enumerates the actual catalogue, executes exact integer Walsh transforms of all three menus, verifies the subspace interval classification and sharp detour certificates. All assertions pass. Written mathematical and finite exact replay only; no new native Rust/Lean run, physical geometry, or novelty claim.

Sources: XXXVIII `8cb5bec875bb20b30e8f8a2ec1abb307a3e0d5d0`; XXXIX `115edd97b9028101abfaf7798d2ae68387faba82`; XL `379a2d5af2b8752874a5e787f71c083aee2295d3`; Ellis closure `b9d6e73654e339704e12a6fb5e7161160a8a344e`; whole-change `f2ed104814e688e6263467f8389e148dd897cde7`; quaternionic handoff `b84c4eef7eb3814eacf2364d138c9019d543bf6c`.
