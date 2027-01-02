# Detecting the anomaly at its physical junctions

**Three forward coherent queries suffice and are necessary** in the moving pair model below. Neither a calibrated idle path nor access to a triple phase is required. All three calls can use the **same order of labels on both arms**. The signal comes entirely from moving the frame before versus after each call. Even a stationary table containing every signed label fails the test. With six local phase contacts there is a second problem. Every gauge challenge admits a completely detached imitation. One additional private local intervention removes that ambiguity under a stated access condition.

## 1. Supply and execution

Use the [native production](NATIVE.md) of the eight-port chart, the signed multiplication in [HIGHER](HIGHER.md), and one orbit of the 256 translations in [COMMON](COMMON.md). Write G for the 512 signed labels, z for central minus, x=πg for grade, r for translation coordinate and q(x)=η(x,x). Multiplication uses η and g²=z^q(x). The register advances by r ↦ r+x. It is a coherent address register with orthogonal labels. The pure states representing the common orbit need not supply such an address.

In turns modulo one, suppose a normalized pair junction J supplies

    J_{r+x}(h,k) − J_r(gh,k) + J_r(g,hk) − J_r(g,h) = Ω(g,h,k).

Only the pure G restriction is required here. Ω is independent of r. For β take J_r(g,h)=F(r,x,πh)/2 where F(r,x,y)=η(y,r AND x). This uses a supplied ordered multiplication section. Trilinearity gives Ω(g,h,k)=F(x,πh,πk)/2. Allow simultaneous arbitrary normalized rephasings

    J_r(g,h) ↦ J_r(g,h) + p(g,h) + u_r(g) + u_{r+x}(h) − u_r(gh).

One query enacts the diagonal phase exp(2πi J_r(h,h)) on a superposition of addresses (r,h), h≠1. There can be an unknown common phase on the call. A shot retains one consistent table, with arbitrary fresh gauge allowed on the next shot. Free operations include relative arm phase calibration and coherent reversible translation. This supply is a physical hypothesis. Ordinary associative operator multiplication or unsynchronized evaluation of printed bits does not imply it.

Pick any hot ordered pair of charged outputs a,b. Use lifts i,j and **k=ij**. Each squares to z. Follow the triangle

    r  —i→  s=r+a  —j→  t=r+a+b  —k→  r.

For each edge h, translate the right arm, query both together, translate the left arm. Translation uses the square of a signed actor on the [common controller](COMMON.md#3-execution-in-the-original-coordinates), or a product for a general grade. Require matched transport including any phase, no retained arm record and synchronized query times. Recombine in X. The left minus right phase in turns is

    T = J_r(i,i) − J_s(i,i) + J_s(j,j) − J_t(j,j) + J_t(k,k) − J_r(k,k).

Every p cancels. The u terms on edge h from r to s leave u_s(z)−u_r(z), so they telescope. Every stationary table gives zero. For β each difference is −q(πh)/2, giving T=1/2 exactly. The central product ijk=z acts identically on the two routes. Neither physical parity nor a measurement of central spin sign is involved.

More generally put

    c_r(g)=J_r(g,z)−J_r(z,g),
    D(g,h)=Ω(g,h,z)−Ω(g,z,h)+Ω(z,g,h).

Expanding shows D(g,h)=c_r(g)+c_{r+πg}(h)−c_r(gh). Each charged edge contributes c_r(h)−Ω(h,h,h) at its tail. Since c_r(z)=0,

    T = D(i,j)+D(k,k)−Ω(i,i,i)−Ω(j,j,j)−Ω(k,k,k).

Thus the comparison descends to the scalar cohomology class even for arbitrary junction solutions. For singular nonzero grade the same one-edge experiment alone gives −Ω(h,h,h) since h²=1. This value has order at most two by the pentagon on four copies of h.

A quantitative obstruction follows. Any six phases of a β triangle differ from every stationary table by at least 1/12 turn in maximum circular distance. Otherwise their alternating sum cannot reach a half. This bound is attained locally after rephasing. The three p entries translate the three pair means freely. The three u(z) values change their oriented differences by arbitrary gradients, hence can set the differences all to 1/6 turn. Center each pair on zero.

## 2. Even arbitrary two-query circuits fail

For either of two tables related by adding the pinned β junction, average the unknown p,u independently over circles. A fixed-length forward-query probability expands into ket and conjugate bra paths of the same length, including ancillas and intermediate measurements by recording their outcomes coherently. Each surviving term has equal multisets of h by the p(h,h) variables. Pair the two path lists by h. At a call the u coefficient vector is

    e_{r,h} + e_{r+πh,h} − q(πh)e_{r,z}.

Survival requires equal total vectors. For h distinct from 1,z the h columns force equal visit counts on each unordered translation edge. A singular h gives identical β phases at its endpoints. The label z itself has zero β phase and contributes 2e_{r,z}.

With at most two calls, if exactly one charged label type occurs and there is no z call, the z columns force equality of the entire multiset of its tails. With one charged call and one z call a nonzero difference of two unit vectors cannot be canceled by a doubled difference. Finally, for two distinct charged labels each disagreement must swap endpoints. The z columns preclude just one disagreement. Two swaps each add a half, canceling modulo one. This exhausts the cases.

All surviving terms therefore agree. Under fair hypotheses and fresh random gauge there is **zero information** in any such shot. This lower bound permits arbitrary coherent access across all planes. It uses the full circle gauge. It concerns ordinary forward calls with a definite query count, without free controlled skipping or a phase inverse. If instead p is independently refreshed **per call**, the upper experiment survives because each call compares the very same h. Independently refreshing the u_r(z) per call erases the signal by exposing each tail separately. With fresh full p,u, the one-call averaged channels coincide by the same proof, so arbitrary repetition fails.

## 3. Which occurrence was visited?

A second experiment tests routing. It needs trusted, private phase shifts at the six indicated physical junction contacts in displayed order, with even indices in the left arm. A shift acts only on passage through that contact. Each arm can coherently miss any subset of its three contacts. Require a single opportunity per contact, orthogonal pass/miss projectors at that opportunity, no arm transfer, and arbitrary intervening setting-independent isometries including environments. In particular an external emulator cannot obtain the settings or pass a proxy through the contact. Choose fresh shifts after fixing the preparation. These assumptions are experimentally consequential.

Five independent half-turn rephasings

    p(i,i), u_s(z), p(j,j), u_t(z), p(k,k)

flip adjacent contacts 01,12,23,34,45 respectively. They generate exactly the even patterns in six slots. A history pair with six visit indicators m responds to a shift pattern d by (−1)^(m·d). Averaging over the five fair bits kills all patterns **except empty and full**. No gauge experiment can separate those two. A bypass carrying a fixed minus gives exactly the target response for every allowed gauge.

Add one fair independent half-turn at slot 0 outside this gauge. Multiply the measured arm sign by this last sign. The resulting six patterns of generators span all shifts, and the multiplier is (−1)^sum(d). Write L_S and R_U for the final vectors along histories visiting subsets S and U of their own arms. Expanding the arm interference gives

    E[corrected X] = Re ⟨R_all, L_all⟩.

Indeed each cross term is weighted by the character of m XOR 111111, which averages to zero unless all six contacts occurred. This argument permits coherent superpositions of misses. For β orient the score by negating this X. For a quarter phase rotate the readout to its predicted quadrature. The extra sign is minimal among binary contact challenges extending gauge. More generally, exact rejection of every other pattern by sign correction requires all 63 nonconstant Walsh coefficients of the shift distribution to vanish. Fourier inversion forces uniformity, hence six fair bits of effective shift entropy.

Let P_L,P_R be probabilities of all contacts in each arm if projective visit checks were inserted. These are the squared norms of the two all-pass vectors. Cauchy–Schwarz bounds the absolute score by √(P_L P_R). A score at least 1−ε for 0≤ε≤1 forces each probability at least (1−ε)² and the aligned vectors within √(2ε) in norm. For classical mixtures the mean score is at most the probability both routes visit everything. With n independent bounded sign trials and confidence 1−δ, subtract √(2 log(1/δ)/n) from the observed mean for a one-sided lower bound by Hoeffding.

This witnesses traversal and interference at designated contacts. It cannot certify microscopic identity of a source. Six independent devices reproducing exactly the six local maps, including their response to shifts, compose to exactly the same channel in every setting. No number of such interventions distinguishes that factorization. Binding the tags to the target junction itself and connecting visits to a shared memory require further physical evidence. The cochain promise is essential to interpreting the measured phase as an anomaly.

### Private interventions on the source itself

There is a stronger **single-source test** if the experimenter controls genuinely separate gauge knobs at each possible source. Let there be M physically identified sources. A contact may be missed or routed to any one of them. At each of the six opportunities resolve passage into orthogonal alternatives with index ℓ=0 for a miss and ℓ=1,…,M for actual sources. Each source receives its own five gauge settings as above. Both actions of one knob must be physically tied to that source, and no side channel or borrowed tag from another source is allowed.

Use distinct binary indices of length b=⌈log₂(M+1)⌉. For adjacent pair j,j+1 choose a private uniform b-bit vector w_j and set that knob at source ℓ to the half-turn bit w_j·ℓ. Use independent vectors for the five pairs. Thus zero index acts trivially, as required for a miss. Apply the extra common anchor only to actual slot-zero passages. The response character of a history pair now contains

    (−1)^[Σ_j w_j·(ℓ_j XOR ℓ_{j+1})].

The corrected anchor removes all cases with ℓ₀=0. Averaging the five vectors imposes **ℓ₀=ℓ₁=…=ℓ₅**. Consequently the surviving interference is exactly

    Σ_{ℓ=1}^M Re ⟨R_{ℓℓℓ}, L_{ℓℓℓ}⟩.

Apply the preceding norm bounds in the direct sum over sources. The probabilities now refer to observing three identical nonzero source indices on the respective monitored arm. A routing mechanism with disjoint source support between the all-equal histories of the arms has exactly zero corrected score, even if their untagged tables agree perfectly. For classical paths the score lower-bounds the chance of all six uses belonging to one source. This costs 5b+1 private random bits per trial and the same three junction calls, with M sets of actuators. It does not require learning the index. Correlated settings across allegedly independent copies, or defining several devices to be one actuator domain, limit exactly what the result can certify. Source here means the domain physically addressed by the intervention. A six-visit test on one plane alone does not imply a common domain across the entire bank.

### Forcing one domain across the entire bank

Choose three independent launches, each uniformly distributed over all 6,720 ordered pairs, on independent resets with the same source indices. Run three copies of the preceding filter. In addition, tie the first contact of copies 1 and 2 with an independent random b-bit vector, and similarly copies 2 and 3, using the same dot-product shifts on both ends of each tie. These are extra physical slot interventions outside gauge. Require shifts to enter only as those scalar factors and no cross-copy dependence apart from them. Take the product of the three **oriented** corrected outcomes.

Let μ_ℓ be the uniform-plane mean of the signed contribution from the all-ℓ histories in a single copy. Cauchy–Schwarz gives Σ|μ_ℓ|≤1. Applying the contact proof on the disjoint union of the three paths with the two ties gives expected product

    W = Σ_ℓ μ_ℓ³.

The ties force equal indices even between launches. Odd power preserves orientation. Independent resets give the cube. For W>0,

    W ≤ (max_ℓ μ_ℓ)² Σ_{μ_ℓ>0} μ_ℓ ≤ (max_ℓ μ_ℓ)².

Consequently **one fixed physical domain** has mean signed contribution at least √W, regardless of how routing varies with the plane. On every plane its contribution is at least 1−6,720(1−√W), since the other 6,719 contributions are each at most one. More usefully, for any d>0 the fraction of planes on which that same source scores below 1−d is at most (1−√W)/d. Apply the norm bounds source by source. The mean bound is attained by a perfect plane-by-plane score supplied by M equal disjoint blocks of planes, which gives W=1/M². Nine forward calls and 17b+3 private bits suffice per independent product trial. The confidence bound above applies directly to these product trials.

This tests a common intervention domain and its triangle signal across the bank. It still cannot tell a cochain implementation from a simulator inside that same domain. The split between a measured physical boundary and its internal mechanism matters even with perfect scores.

## 4. Scalar reconstruction with a priced coherent primitive

Use as external input the [Master scalar classification and decoder](https://github.com/WILLxORxBILLY/obelisk-everything/blob/95b28fe532c25503d819dfaa448a8ebc7f8a836a/new/master-unification/descent/relative/DECODE.md) and [root formula](https://github.com/WILLxORxBILLY/obelisk-everything/blob/95b28fe532c25503d819dfaa448a8ebc7f8a836a/new/master-unification/descent/relative/ROOTS.md). They give C₄ ⊕ C₂⁸³, singular rank 84 with kernel ⟨β⟩, rank 83 within a branch of fixed double. All classes here admit a moving junction on a translation orbit. Indeed the inflated classes and the displayed root restrict trivially to ⟨z⟩. The action groupoid of this orbit is equivalent to that stabilizer by choosing one arrow from the origin to each object. Restriction thus detects whether the pulled-back cocycle is exact. This concerns pure G, leaving the [mixed obstruction](HIGHER.md) intact.

An ideal protocol retains just one classical bit per shot, no other inter-shot memory except its classical record. Each shot costs a definite positive number of forward diagonal calls chosen from the prior record. Require exact determination for arbitrary fresh gauges. The optimal worst-case total is **87 calls**, or **86 with the double known**.

* Use 84 independent singular shots, or 83 in a known branch. Find either compatible class by binary elimination in the supplied generating set. The remaining possibilities differ by β. Since 2T is zero or a half according to the double, choose X or the imaginary quadrature in the triangle shot. This yields the final bit in three calls.
* For each pair differing by β, any path consisting only of one- or two-query shots has identical probabilities under fresh random gauges by §2. An exact decoder cannot terminate with positive probability along such a path. Each terminal path therefore pays at least two more calls than its bit length. The binary tree must have at least 2⁸⁵ leaves, or 2⁸⁴ in a known branch. The claimed bounds follow.

This prices the ideal oracle under a specific readout restriction. Routing verification in §3 costs additional repetitions. Unrestricted quantum records and persistent gauge are separate problems.

## 5. Balanced replacement for the nine bars

Suppose instead one can query any of the 343 normalized active triples in **one fixed quaternion subgroup** with unknown pair gauge. Use the [original numbering](CYCLE.md) with signed labels. Compare the following forward lists without idle access.

| Allowed gauge | Left arm | Right arm | Optimal calls for trivial versus β |
|---|---|---|---|
| U(1) | 421, 524, 777 | 222, 521, 571 | 3 |
| binary | 172, 212 | 121, 231 | 2 |

The two lists in the first row have equal integral boundaries. In the second row they agree mod two. Both relative signs are minus on every produced plane for β and plus for trivial. To certify optimality average over pair gauge as in §2. Surviving path pairs have the same sum of normalized bar boundaries, reduced mod two for binary gauge. The replay groups all 343 single calls into 331 binary signatures and all 58,996 unordered pairs with repetition into 56,461 integral signatures. Within each group the product sign is constant for each of the eight distinct restricted β tables. A shorter integral path can be padded on both sides by the same triple. The original nine-address impossibility remains true in its own menu.

The integral replacement and the moving triangle agree with the nine oriented bars on **every scalar class of the bank**. All three are additive gauge invariants. On the eight half-trilinear monomials in two plane coordinates they vanish on the two pure cubes and equal a half on the six mixed terms. These span the restrictions needed for the inflated generators. On the Master root the replay converts the ordered section to the displayed hyperbolic basis and checks all three values coincide on all 6,720 ordered pairs. In quarter units, 5,040 give 1 and 1,680 give 3. This conclusion uses the specified group and classification.

## Prior art and replay scope

The probability expansion uses the standard [quantum query polynomial method](https://arxiv.org/abs/quant-ph/9802049), here with phase characters surviving a specific gauge average. The sign filter is discrete Fourier orthogonality, as in phase cycling. The statistical bound is [Hoeffding’s inequality](https://doi.org/10.1080/01621459.1963.10500830). The claims advanced here concern the particular signed-bank triangle, optimal access costs, and its single-domain intervention criteria. No general novelty claim for these techniques is intended.

From this directory with Lean 4.36 and the [native build](NATIVE.md) run

```sh
lean Junction.lean
python3 -B junction.py "$exe"
```

[Junction.lean](Junction.lean) proves the integral telescope, gauge cancellation, stationary obstruction, Boolean contact implication and the single-source predicate after edge filtering. [junction.py](junction.py) uses [cycle.py](cycle.py) and the actual [native bank](native-bank.obl) expressions. It runs 16 batches in the Rust interpreter, checking output and input receipts, all four relative signs and all 64 binary visit patterns. Python also checks all 4,096 histories for three sources plus misses and all 27 three-launch index choices. [junction.obl](junction.obl) is a reproducible two-plane slice. The full [32-word exercise](native-plane.obl) is upstream. These additional programs use a subset of those words. Python handles the exact boundary tables, root comparisons and rank calculations. Physical supply, source isolation, lower-bound arguments and the external classification lie outside the Lean and language replay. No observation of a physical anomaly is inferred.
