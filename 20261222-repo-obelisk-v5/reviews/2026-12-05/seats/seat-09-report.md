# Seat 9 report: tables, transport, matchings (2026-12-04, successor seat)

Marks: **read** = source opened here; **computed** = calculated here (scripts run with the repo venv, scratch only); **recalled** = from memory, not opened; **inferred** = my own step. The predecessor read only Chen–Deng–Du–Stanley–Yan Theorem 1 (text visible in the checkpoint) and the two v5 frontier notes. Everything else below is new.

## 1. Verdict

The program's first fact is the quasi-independence model on a Ferrers (staircase) board. Its unique minimal Markov basis is every 2×2 swap i < i' ≤ j < j' (C(n+1,4) moves), not just the (n−1)(n−2)/2 unit squares. Each such move turns a crossing or touching pair of intervals into a nesting pair, so the "pairing the totals lose" is exactly the crossing-versus-nesting count, which equals the inversion number of the opener→closer bijection (Kendall-type discordance).

The breakthrough-grade unification (computed, and to my knowledge stated nowhere in v1–v5):
- the totals fix the number of aligned (disjoint) pairs and the sum crossings + nestings;
- the hidden part has the exact fibre law ∏[h_b]_{q,p} (a product of q-integers, one per closing event), symmetric in crossings and nestings;
- at the population level, P(cross) − P(nest) is the integral of the toric generators (the 2×2 minors of the cell density). It is therefore zero for every product-form cell law, including the cone's declared volume, its mirror, the flat triangle and the β = 2 weight y².
- So the cone's own measure carries no pairing interaction. P(cross) − P(nest) is a calibration-free, contraction-invariant detector of a genuine coupling between the two setpoints, with an exact finite null.

What this does not give: a cone-only signature. The triangle support and the Strassen order are shared by every wedge, so this machinery detects interaction, not conicity.

## 2. Dictionary

| Object here | Established object | Status | Mark |
|---|---|---|---|
| Table on cells i ≤ j with radial and vertical totals | Incomplete two-way table, structural zeros below the diagonal; quasi-independence model p_ij = a_i b_j on a Ferrers board | exact | inferred (definition match; Aoki–Takemura framework read) |
| Kernel spanned by unit squares | Lattice of the toric ideal (integer kernel of the margin map) | exact as a lattice statement | computed (dimension (n−1)(n−2)/2 checked) |
| "2×2 moves connect the fibres" | Unique minimal Markov basis = all df-1 loops; on a Ferrers board only degree 2 occurs, i.e. all rectangles i < i' ≤ j < j' | exact, **but unit squares alone are not a Markov basis** | read (Aoki–Takemura Thm 1, Def. 3, Lemma 2); computed (fibre connectivity n = 4; isolated example below) |
| Linear reading fixed by totals iff F(i) + G(j) | Annihilator of the lattice = additive (zero interaction-contrast) functions | exact | inferred |
| Prep I/II of the charge: (1,3),(2,4) vs (1,4),(2,3) | Crossing vs nesting matching with S = {1,2}, T = {3,4}; comonotone vs countermonotone coupling of equal margins | exact | read (Chen et al. Thm 1, n = 4 case); computed |
| v5's prepI/prepII (Pairs.lean): (1,2),(2,3) vs (1,3),(2,2) | Same move at the diagonal: touching ("aligned with a tie") vs nesting with a degenerate interval | exact; note the crossing/aligned distinction is tie-ambiguous on bins | computed |
| Totals feasible on the triangle | Strassen: a coupling with X ≤ Y exists iff Y stochastically dominates X; discretely, prefix sums Σ_{j≤m} V_j ≤ Σ_{i≤m} R_i | exact | recalled (Strassen 1965); inferred (prefix form via nested Hall condition) |
| Hidden pairing coordinate | Number of nestings = inversions of the bijection S → T = discordant pairs; crossings + nestings fixed by (S, T) | exact | computed (300 random instances, k ≤ 7) |
| Convex function of departure d | Majorization / Monge cost: every 2×2 move from crossing to nesting spreads (d, d') and raises Σd² by exactly 2(i'−i)(j'−j) | exact, fixed sign | computed |
| Ghost pairings with typed arrivals, count ∏(n_i − i + 1) | Full rook placements on a Ferrers board (Goldman–Joichi–White factorization); permanent of a nested gating matrix in data association | exact | recalled; formula checked in v2 file (read) |
| Untyped count (2k−1)!! | Gaussian moments E Z^{2k} = Σ over Dyck patterns of ∏ h_b (Flajolet's continued fractions; Hermite histories); weighting crossings by q gives q-Gaussian / Touchard–Riordan; q = 0 gives Catalan (noncrossing) | exact | recalled; product decomposition computed |
| H5: mixed second difference = Möbius inversion | Möbius inversion on the poset of intervals (Rota); persistence diagram as Möbius inversion of the rank function; conditional mutual information I(X_i; X_j \| X_{i+1..j−1}) = H[i,j−1] + H[i+1,j] − H[i,j] − H[i+1,j−1] | exact for band inversion, persistence and CMI; Crofton only an analogy | inferred (CMI identity); recalled (Patel 2018) |
| "Overlap graph of intervals is an interval graph, chordal" (charge item 3) | Intersection graphs of intervals are interval graphs (chordal). Overlap (crossing) graphs of intervals are circle graphs, not chordal | **false as worded** | recalled (Gavril) |
| Gluing marginals of windows {i..j} | Vorob'ev: an acyclic hypergraph admits a global extension; interval hypergraphs satisfy running intersection | exact | read (Budroni–Miklin–Chaves, Thm 1, §IV.B); inferred (interval RIP) |
| Gluing pairwise tables on endpoint pairs {i, j} | Hypergraph K_n: cyclic, Vorob'ev fails (triangle/parity) | exact (no free gluing) | read (Abramsky–Brandenburger §7: triangle cover); recalled (the converse of Vorob'ev) |
| Pairs vs triples on 5 endpoints through a linear receiver | Complement involution of the Johnson scheme J(5,2): L = ½𝟙𝟙ᵀ − I sends each pair column to its complementary triple | exact; already found in v5 (passive-arity.md); sharpening below | computed |
| H8 ring weight as Vandermonde | Product-form weight, so quasi-independent, so invisible to every pairing statistic | exact | computed |

## 3. Theorems that transfer

**T1. Unique minimal Markov basis for incomplete tables.**
- Source: Aoki and Takemura, technical report METR 02-08 (2002), later J. Stat. Comput. Simul. (2005). Read: https://www.keisu.t.u-tokyo.ac.jp/data/2002/METR02-08.pdf, Def. 2–3, Lemma 2, Theorem 1.
- Statement: the df-1 loops of degrees 2, …, min{I, J} form the unique minimal Markov basis for quasi-independence with structural zeros S. A degree-r loop is df-1 iff its r×r subtable meets S in exactly two cells per row and column.
- Hypotheses: met.
- Application (inferred, then computed): on a Ferrers board the rows are nested, so an r×r subtable with exactly two support cells per row forces equal row sets, which is impossible for r ≥ 3. Only degree 2 survives. The basis is all rectangles i < i' ≤ j < j', which number C(n+1,4) (computed for n ≤ 8).
- Unit squares alone fail. The table {(1,3), (3,4)} at n = 4 admits no unit-square move, yet its fibre also contains {(1,4), (3,3)} (computed).
- The full basis connects every integer fibre (computed exhaustively at n = 4, total 5: 1,176 fibres, all connected). The square with its diagonal removed needs degree-3 loops (computed: at n = 3, 55 fibres are disconnected by 2×2 moves). That is the classic false friend.
- What it gives: exact conditional tests of "the pairing is generated by the totals" (Diaconis–Sturmfels chain, recalled), irreducible on every fibre.

**T2. Symmetric crossings and nestings at fixed endpoint sets.**
- Source: Chen, Deng, Du, Stanley, Yan, arXiv:math/0501230, Theorem 1 (read via predecessor's fetch). f_{n,S,T}(i,j) = f_{n,S,T}(j,i), where cr and ne are the maximal k-crossing and k-nesting sizes, over partitions with min-set S and max-set T.
- For two-edge counts: Kasraoui–Zeng, arXiv:math/0601081 (abstract read) give the symmetric joint distribution over partitions.
- Refinement computed here: for distinct endpoints, Σ_{M: S→T} p^{cr} q^{ne} = ∏_{closers b} (p^{h_b} − q^{h_b})/(p − q), where h_b is the number of open arcs when b closes. Hence cr + ne = Σ(h_b − 1) and the number of aligned pairs are fixed by (S, T). Verified on 300 random (S, T), k ≤ 6.
- Hypotheses: they require distinct endpoints. Binned tables with ties (v5's prepI) are outside them; ties must be broken or treated as partitions (Chen et al. allow partitions).
- What it gives the program: (S, T) are exactly the two endpoint totals in 0/1 form, so the totals determine everything about a matching except a statistic distributed as a sum of independent uniforms on {0, …, h_b − 1}. Its mean is Σ(h_b − 1)/2 and its variance Σ(h_b² − 1)/12. That is an exact null for any pairing test.

**T3. Monge / comonotone optimality on the triangle.**
- Sources: Hoffman 1963 (north-west corner rule optimal for Monge costs); Cambanis–Simons–Stout 1976; Tchen 1980 (the comonotone coupling is the supermodular maximum). All recalled.
- Inferred: c(i,j) = f(j − i) with f convex is Monge. Setting c = +∞ below the diagonal preserves the Monge inequality (checked case by case: whenever a left-hand corner is forbidden, so is (i', j)).
- The quantile (comonotone) coupling therefore lies on the support whenever Strassen's condition holds. It minimizes E f(d) for every convex f simultaneously.
- What it gives: the "most crossing" table is canonical and margin-computable, so departure dispersion above it is a margin-free interaction measure.

**T4. Vorob'ev.**
- Source: Budroni, Miklin, Chaves, arXiv:1607.08540, Theorem 1, §IV.B (read): an acyclic marginal-scenario hypergraph always admits a global extension, choosable as a Markov random field on its 2-section; acyclic means running intersection, equivalently Graham reduction to empty.
- The converse is recalled (Vorob'ev 1962; Kellerer 1964). The triangle cover {a,b},{b,c},{a,c} is the minimal cyclic example (read: Abramsky–Brandenburger, arXiv:1102.0264, §7).
- Application (inferred): window marginals on consecutive bins glue for free (intervals sorted by left end satisfy running intersection).
- Tables indexed by endpoint pairs {i, j} form K_n, which is cyclic for n ≥ 3, so there is no free gluing. The program's earlier "consistent pairwise tables can have no joint" is exactly this case. Interval-graph chordality does not rescue it, because the relevant hypergraph is not the interval intersection graph.

**T5. Population form of T2 (computed; I could not find it stated in this form).**
- For two i.i.d. cells from density f on 0 < x ≤ y ≤ 1: P(cross) − P(nest) = 2∫_{a<b<c<d} [f(a,c)f(b,d) − f(a,d)f(b,c)]. The integrand is the toric generator of T1.
- P(aligned) = 2P(Y₁ < X₂) depends only on the margins. P(nest) = (1 − τ)/2 with τ Kendall's tau.
- Exact values (computed with sympy):

| Cell law | aligned | crossing | nesting | τ |
|---|---|---|---|---|
| Flat triangle | 1/3 | 1/3 | 1/3 | 1/3 |
| Cone volume, weight y | 1/4 | 3/8 | 3/8 | 1/4 |
| Mirror weight x | 2/5 | 3/10 | 3/10 | 2/5 |
| β = 2 weight y² | 1/5 | 2/5 | 2/5 | 1/5 |

- Every product law has crossing = nesting.
- Log-supermodular (TP2, Karlin) perturbation y·e^{βxy}, Monte Carlo with 2×10⁵ pairs (computed):

| β | crossing | nesting |
|---|---|---|
| +3 | 0.338 | 0.315 |
| −3 | 0.403 | 0.445 |

- The statistic uses only the order of four arrivals. It is invariant under any monotone recalibration of either setpoint and under contraction toward A (inferred).

## 4. False friends

- **Unit squares as a Markov basis.** They span the lattice but leave fibres disconnected (T1). Any MCMC or "reachability by elementary swaps" claim must use all C(n+1,4) rectangles.
- **The full square without its diagonal.** It looks like "the triangle with both halves" but has chordless 6-cycles and needs degree-3 moves (Ohsugi–Hibi: a bipartite toric ideal is quadratically generated iff every even cycle of length ≥ 6 has a chord, recalled). The Ferrers board is chain-like, so every such cycle has a chord.
- **"Overlap graph of intervals is chordal."** Overlap (crossing) graphs are circle graphs and can contain chordless C₅. Only intersection graphs are interval graphs. And for the marginal problem the governing object is the hypergraph of variable sets, not any graph of intervals.
- **Departure histogram as the missing reading.** The multiset of departures does not resolve the pairing once k ≥ 3. Computed counterexample: S = {0,1,3}, T = {2,4,5}; {(0,2),(1,5),(3,4)} and {(0,4),(1,2),(3,5)} both give departures {1,2,4}. One linear reading Σd² is not injective either. The minimal resolving information is the history: which open arc each closer takes, log₂ ∏h_b bits.
- **Chen et al. "cr" and "ne".** These are maximal k-crossing and k-nesting sizes, not pair counts. The pair-count symmetry is Klazar / Kasraoui–Zeng, plus the product formula above.
- **v5's prepI as "crossing".** It is a touching pair on a shared bin. On binned data crossing vs aligned is tie-ambiguous; only nesting is unambiguous.
- **Group testing and hypergraph learning for item 4.** These are analogies only (recalled: Angluin–Chen 2006 hidden hypergraphs; Grebinski–Kucherov additive queries). The v5 frontier is not a query-count problem but identifiability through an unknown linear receiver. The nearest exact prior art is Kneser/Johnson complementation, and the v5 note already derives it.
  - Sharpening (computed): L = ½𝟙𝟙ᵀ − I has singular values 3/2 and 1 (×4) and maps equal-share pairs to equal-share triples. With balanced receivers, K_*(a) ≤ √(3/2) ≈ 1.2247 for every a ≤ 1/3.
  - That beats the stated upper bound ((1+η)/(1−η))^{1/2} for a ≳ 0.0306; at a = 1/32 the stated bound is 1.2304.

## 5. Strongest rival reading of the best finding

Best finding: the totals hide exactly a concordance coordinate (nestings = inversions). Its fibre law is an explicit product, and its population mean is the integrated 2×2 minors, which vanish for the cone's own volume.

Rival: this is textbook quasi-independence and copula theory relabelled. Nothing in it is conical. A flat right-triangle wedge, the cylinder rival with the same ring weights, or any half-plane x ≤ y gives the same structure, and every product weight gives crossing = nesting.

My assessment: the rival is right about conicity and wrong about uselessness. The statistic is the one margin-invisible, calibration-free, contraction-invariant pairwise quantity with an exact null. The cone's declared measure sits exactly on that null, so a nonzero value cannot come from geometry or ring weight. It can come only from a law that couples a cell's two setpoints. That makes it a clean test of the founder's "interaction of the two fields" half of the question. It does not answer the "depends on the conical geometry" half; that must come from elsewhere (for example the H11 holonomy, outside this seat).

## 6. Three next steps

1. **Lean, no Mathlib.** For a finite matching given as a list of pairs (s, t) with distinct endpoints, prove that the number of aligned pairs (hence crossings + nestings) is a function of the opener list and the closer list alone.
   - Counts as done: theorem `aligned_count_eq_of_same_endpoints`, plus the one-line ring identity Σd² rises by 2(i'−i)(j'−j) under each rectangle move.
   - Stretch: the product count ∏h_b.
2. **Finite-host experiment.** On a host with a candidate setpoint coupling, record pairs of cells' four arrival orders and estimate P(cross) − P(nest).
   - Rival host: the quasi-independent (iterative-proportional-fit) host with identical radial and vertical totals.
   - Counts as a result: a value outside the exact fibre null ∏[h_b] at the declared level. Zero is predicted for any pure-geometry host, the cone and the cylinder alike.
3. **Founder's choice.** May the instrument compare arrival order across two simultaneously active cells (one ordinal bit per pair)?
   - Without that comparison, T2 says the pairing coordinate is unreadable from totals at any resolution.
   - With it, the coordinate is readable without calibration.

## 7. Sources

Opened:
- Aoki & Takemura, MCMC exact tests for incomplete two-way tables, METR 02-08 (2002): https://www.keisu.t.u-tokyo.ac.jp/data/2002/METR02-08.pdf (Def. 2–3, Lemma 2, Thm 1)
- Chen, Deng, Du, Stanley, Yan, arXiv:math/0501230, Theorem 1 (abstract and passage, predecessor fetch shown in checkpoint)
- Kasraoui & Zeng, arXiv:math/0601081 (abstract)
- Corso & Nagel, arXiv:math/0609371 (abstract: toric rings of Ferrers graphs; Hilbert series, regularity, multiplicity)
- Budroni, Miklin, Chaves, arXiv:1607.08540, §IV.B Thm 1 (Vorob'ev, running intersection)
- Abramsky & Brandenburger, arXiv:1102.0264, §2.4, §7 (measurement covers, triangle)
- Local: v5 `Obelisk/Pairs.lean` (prepI/II), `reviews/research-frontiers/passive-arity.md`, `weak-mask-cycle.md`, `higher-order.md`, `three-lane-closeout.md`; v2 `2031/order-capacity-and-sampling-volume.md` §3

Recalled (not opened):
- Diaconis–Sturmfels 1998 Thm 3.1
- Ohsugi–Hibi 1999 (J. Algebra 218)
- Strassen 1965
- Hoffman 1963 (Monge)
- Cambanis–Simons–Stout 1976
- Tchen 1980
- Goldman–Joichi–White 1975 (rook theory)
- Flajolet 1980 (continued fractions)
- Touchard–Riordan
- Vorob'ev 1962 / Kellerer 1964 converse
- Gavril (circle graphs)
- Patel 2018 (Möbius inversion persistence)
- Karlin (total positivity)
- Angluin–Chen 2006
- Grebinski–Kucherov
