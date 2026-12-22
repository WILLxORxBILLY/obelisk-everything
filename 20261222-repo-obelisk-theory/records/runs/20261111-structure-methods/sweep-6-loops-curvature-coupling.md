# Sweep 6: loops, curvature and coupling between fields (C1, C2, E3, E6)

Agent-written 2026-11-11 by Skyfire (sources), a subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`. **tracker: pending** (no issue number yet; the lead is asked to file it). Not committed. Nothing here is adopted, recommended or put to Will as a choice; no law of change is proposed. Nothing here is read as activation or as its measure. This is research on mathematics; it makes no claim about any market and does not evaluate whether any method makes money.

Records read: `git show "claude/session-e13cf057-20261111:theory/conjectures/<name>.md"` for C-040 to C-047 (statements; C-041, C-043, C-044, C-046 in full), commit `13bbce4b79d07f8d6c68b7dc786b1f45d339f445` (`git rev-parse claude/session-e13cf057-20261111`). Also `records/runs/20261111-surface-questions/sweep-prior-art.md` sections 13 and 14 (taken as known: Perron–Frobenius without symmetry; C-046 "balanced" is Kolmogorov reversibility, zero affinity on every cycle; a tree carries no steady current in a closed system) and the ledger rows quoted below.

His statements that this group answers to (verbatim, with the row; statements, not rulings):

- "why can't it be both? the cone could create fields based on its shape and interior. that would influence the expressionspace dynamics and state" (`dec-20261110-cone-creates-fields-both-readings`).
- "the shape of the cone is fixed as we know. but the field it generates (as in physics) is very much determined by its innards" (`dec-20261110-field-determined-by-innards`; part of a longer sentence).

Depth labels: ABSTRACT (from the Emergent Mind result), ABSTRACT PAGE (arxiv.org/abs), PART (sections named), FULL. My fetch tool returns a model's summary of a page, not raw text; locators below are as that summary reported them.

---

## Sources opened

| Id | Source | Depth | Locators read |
|---|---|---|---|
| G1 | arXiv 1110.0608, M. Polettini, "Nonequilibrium thermodynamics as a gauge theory" | PART (ar5iv, to the end of the summarised text) | §1–§5; Eqs. 2, 3, 9–11, 14–15, 20–23, 27–31, 34–35 |
| G2 | arXiv 0908.3043, S. E. Vázquez and S. Farinelli, "Gauge Invariance, Geometry and Arbitrage" | PART (first 100 000 characters; §4.4 market data not read) | §2 Eqs. 2–13; §3 Eqs. 32–46, Thm 3.1; §4.1–4.3 |
| G3 | arXiv hep-th/9710148, K. Ilinski, "Physics of Finance" | ABSTRACT PAGE | abstract |
| G4 | arXiv cond-mat/9804045, D. Sornette, "Gauge theory of Finance?" | ABSTRACT PAGE | abstract |
| G5 | arXiv 1006.2862, Sokolov, Kieu, Melatos, "A note on the theory of fast money flow dynamics" | ABSTRACT | abstract |
| G6 | arXiv 1509.03264, Farinelli and Takada, "Can You hear the Shape of a Market?" | ABSTRACT | abstract |
| G7 | arXiv 2004.08677, Yang and Qian, "Bivectorial Nonequilibrium Thermodynamics: Cycle Affinity, Vorticity Potential, and Onsager's Principle" | ABSTRACT | abstract |
| G8 | arXiv 2107.14119, Pietzonka, Guioth, Jack, "Cycle counts and affinities in stochastic models of non-equilibrium systems" | ABSTRACT | abstract |
| G9 | arXiv 1606.08266 and 1606.07359, Fanuel et al., magnetic eigenmaps | ABSTRACT | abstracts |
| G10 | Wikipedia, "Lattice gauge theory" (robots read first) | PART | "Basics", "Yang–Mills action" |
| G11 | Wikipedia, "Holonomy" | PART | §1 Definitions (1.1, 1.2, 1.5), "Ambrose–Singer theorem" |
| K1 | arXiv 1511.07139, Rodrigues, Peron, Ji, Kurths, "The Kuramoto model in complex networks" | PART (characters 0–200 000 of 265 798; §5 on explosive synchronisation not reached) | §2 Eqs. 1–12, 22–27, 31, 37; §2.1; §2.3.1; §2.4 Eq. 99; Eqs. 97–98; §3.3 Eqs. 115–117; §4.1 Eqs. 120–138 |
| K2 | arXiv 1102.4823, Gómez-Gardeñes, Gómez, Arenas, Moreno, "Explosive Synchronization Transitions in Scale-free Networks" | FULL (as summarised) | Eqs. 1–10; Figs. 1–5; footnote 27 |
| K3 | arXiv 1011.3878, Dörfler and Bullo, "On the Critical Coupling for Kuramoto Oscillators" | ABSTRACT PAGE | abstract |
| K4 | arXiv 1704.03293, H. Nakao, "Phase reduction approach to synchronization of nonlinear oscillators" | PART (first 100 000 of 182 339 characters) | §2, §3.1–3.5 Eqs. 6–22; §4.1 Eqs. 25–31; §4.2 Eqs. 34–50; §5.1–5.2 Eqs. 60–64 |
| K5 | arXiv 1409.4251, Porz, Kiel, Lehnertz, "Can spurious indications for phase synchronization due to superimposed signals be avoided?" | FULL (as summarised) | Methods Eqs. 1–3, 7–9; Conclusion |
| K6 | arXiv 1006.3600, Lee, Tam, Refael, Rogers, "Vortices and the entrainment transition in the 2D Kuramoto model" | ABSTRACT | abstract |
| K7 | arXiv 1309.6605, Pecora et al., "Symmetries, Cluster Synchronization, and Isolated Desynchronization in Complex Networks" | ABSTRACT | abstract |
| K8 | arXiv 1608.04283, Schaub et al., "Graph partitions and cluster synchronization in networks of oscillators" | ABSTRACT | abstract |
| K9 | arXiv 1802.07691, Moreira and de Aguiar, "Global synchronization of partially forced Kuramoto oscillators on Networks" | ABSTRACT | abstract |
| K10 | arXiv 1007.5161, Kawamura, Nakao, Arai, Kori, "Phase synchronization between collective rhythms of globally coupled oscillator groups" | ABSTRACT | abstract |
| K11 | arXiv 1101.3149, Zhao, Zhou, Lü, Lai, "Competition between Intra-community and Inter-community Synchronization" | ABSTRACT | abstract |
| K12 | arXiv 2003.13176, Fruchart, Hanai, Littlewood, "Non-reciprocal phase transitions" | ABSTRACT | abstract |
| K13 | arXiv 1211.5390, Nicosia, Valencia, Chavez, "Remote synchronization reveals network symmetries and functional modules" | ABSTRACT | abstract |
| K14 | arXiv 1503.06393 (Hong, Chaté, Tang), 1210.1204 (Boettiger, Hastings), 1305.6700 (Boettiger, Ross, Hastings) | ABSTRACT | abstracts |
| K15 | arXiv 1702.03235 (Morales et al.) and 1806.06967 (Mamei et al.), synchronisation in human communication records | ABSTRACT | abstracts |

Classic sources (Kuramoto 1975/1984, Restrepo–Ott–Hunt 2005, Shinomoto–Kuramoto, Mori–Odagaki, Arenas–Díaz-Guilera–Pérez-Vicente, Wilson 1974, Faraday's law, Schnakenberg 1976) were not opened; each is cited only through the opened source that restates it, named at the point of use.

---

## C1. Gauge theory: connection, gauge transformation, holonomy, curvature; induction; the "gauge theory of arbitrage"

### 1. What the method is

**Source says (G10, G11).** In lattice gauge theory the gauge field lives on links, not sites: each link carries an element of a group, reversing the link gives the inverse, and the product of link elements along a closed path is a Wilson loop; the simplest action is built from the smallest square loops (G10, "Basics", "Yang–Mills action"). G10 does not state the gauge transformation law. Holonomy is the transformation picked up by parallel transport round a closed loop; curvature is its infinitesimal version (Ambrose–Singer); a connection is flat exactly when its restricted holonomy is trivial; changing the base point or the identification at a point changes holonomy only by conjugation (G11, §1.1, §1.2, "Ambrose–Singer theorem").

**Source says (G1), the simplest form on a graph.** A finite connected graph of states with forward and backward rates non-zero on every edge; master equation (Eq. 2), currents J_ij = w_ij ρ_j − w_ji ρ_i. A gauge transformation is a local rescaling ρ'_i = e^(−φ_i) ρ_i at each vertex (Eq. 9), under which rates transform edgewise (Eq. 10) and currents are unchanged (Eq. 11). The connection is A_ij = log(w_ij / w_ji) (Eq. 3), antisymmetric, shifting by a difference of the φ's under a gauge change (Eq. 22). The holonomy round a cycle is exp of the sum of A round it (Eqs. 27–28), "the finite version of the curvature" (§1). It is gauge-invariant because the gauge terms telescope round a closed loop. Kolmogorov's criterion is equivalent to every Wilson loop equalling one; detailed-balanced systems are exactly the flat connections (§4, Eq. 29); exact potentials A_ij = φ_i − φ_j give ρ* ∝ e^(−φ). Basis loops of a spanning tree reconstruct A up to gauge (Eq. 31). Clausius's measure of irreversibility round a cyclic process is this loop sum, a geometric phase, independent of time parametrisation (Eqs. 34–35, §4). Limits stated: finite, connected, all rates non-zero, time-independent rates (time-dependent rates "not developed", §5); the group is the positive reals under multiplication, which the author concedes makes the geometric language "unnecessary for all practical purposes" (§5); the connection chosen is "the simplest", not unique (§3); the summary flags a sign inconsistency between Eqs. 21–23 and a probable typo in Eq. 26.

**My working, the plain version on a lattice (consistent with G1 Eqs. 3, 22, 27).** Put a number A on each oriented link with A(j→i) = −A(i→j). A gauge change picks a number φ at every place and replaces A(i→j) by A(i→j) + φ_j − φ_i. The sum of A round any closed loop is unchanged, because each φ enters once with + and once with −. The sum round one unit square of a grid is the discrete curl on that square; the sum round a larger loop on a planar grid is the sum of the curls of the squares inside it (discrete Stokes). On a connected graph the number of independent loop sums is the cycle rank, links − places + 1 (G1 Eq. 31; also prior-art §14, S21 §II B).

**Gauge models outside physics (C1's "gauge theory of arbitrage").**
- *G3 (abstract page).* Ilinski reads discounting and currency exchange as parallel transport in a fibre bundle; prices and rates are components of a connection; a change of units is a gauge transformation; the curvature is identified with the excess return of a local arbitrage operation; the general capital market is mapped onto lattice QED; the free quantum gauge theory reproduces log-normal random walks. No empirical test is reported in the abstract.
- *G4 (abstract page).* Sornette's critique: the log-normal and Black–Scholes re-derivations carry no new content and hold only where the theory is degenerate, so they cannot test it; the Boltzmann-type weight per configuration is an unjustified postulate; the theory appears to generate spurious "virtual" arbitrage in a pure random-walk market.
- *G5 (abstract).* A later critique of the "fast money flow" application of Ilinski's theory: the published parameter choices give sinusoidal oscillations of the rate, in conflict with the original paper's results.
- *G2 (part).* Vázquez and Farinelli: for prices following Itô processes, a gauge-invariant measure of arbitrage; gauge transformations are changes of numéraire (Eq. 7, Prop. 2.1); the connection is the (conditionally averaged) Malaney–Weinstein connection with curvature R = dΓ (Eqs. 32–46); Theorem 3.1 and the text after it state that the connection has zero curvature exactly when the arbitrage components vanish, under a no-free-lunch hypothesis and technical conditions cited from the literature. They give an estimator and check it on simulations (§4.3), list biases (gauge dependence of real data, microstructure noise, eigenvector rotation in rolling windows, §4.2), and report evidence on data only in the abstract and §4.4, which I did not read. Transaction costs are ignored (footnote 3).
- *G6 (abstract).* A follow-up linking no-arbitrage to the zero eigenspace of a connection Laplacian.

**What is established and what is contested (my judgment from G2–G6).** Established, as mathematics: discounting and exchange round a closed chain of conversions can be written as holonomy of a connection, and "no gain round any closed chain" is "zero curvature", a theorem in G2's setting. This is the same algebra as G1: a log-ratio on links whose loop sums are invariant under relabelling at the places. Contested: whether the quantum-field-theory dynamics Ilinski builds on top (G3) adds testable content (G4, G5). I opened no source that reports an independent test of Ilinski's dynamics. The pasted text's "mispricing read as curvature" matches G3 and G2 at the level of definition only.

**Induction.** *Recalled, not opened:* Faraday's law says the rate of change of magnetic flux through a surface equals minus the circulation of the electric field round its boundary; on a cell complex this holds exactly face by face in discrete exterior calculus. The one DEC source I saw (arXiv 1704.05145, ABSTRACT) says only that Maxwell's equations are formulated in DEC on meshes and that charge continuity holds; it does not state the face-by-face law, so the law is recalled here. *Graph or network analogue:* none was established in what I opened. Closest: G1 §5 names time-dependent rates as a generalisation and does not develop it. G7 (abstract) states that in continuous stochastic systems the cycle affinity is a curl and the stationary flux is the curl of a vorticity potential, and that each cycle couples two transport processes, which gives Onsager reciprocity; this is the established form of "a drive in one process causes a flux in another", and it works through a shared cycle. Pumping a current round a loop by varying rates in time ("stochastic pumping") was not covered.

**Failure modes (from the sources).** The geometric language adds nothing for an abelian positive-real group beyond the loop sums themselves (G1 §5). Loop quantities estimated from data can come out gauge-dependent if the model is misspecified (G2 §4.2–4.3: assuming the wrong number of null directions gave gauge-dependent or noise-dominated results). Noise biases the estimator (G2 Eqs. 98–103).

### 2. What it needs from an application

A graph of fixed places with links, and on each link a forward and a backward rate (or any positive ratio whose log can sit on the link). Amounts alone do not give a connection: one needs per-link flows in both directions, or rates. The theory's objects can supply the graph (C-046's links; C-041's directions) and, under C-046's laws, the rates. They do not at present supply backward and forward rates as separately measurable quantities: an application would have to declare them. A time series of amounts gives net currents (from changes and conservation, C-046 item 3, on a tree) but on a graph with loops the net current per link is not fixed by amounts alone (my working: on a graph with cycles, the place-by-place balance fixes the currents only up to circulations round the independent loops).

### 3. Where it meets the records

| Record | Verdict | Relabelling and what differs |
|---|---|---|
| C-046 item 6 and its test ("a lasting net current round a loop rejects the whole balanced family") | **SAME** | Balanced = Kolmogorov (prior-art §14) = flat connection, all Wilson loops one (G1 §4). "Curvature" in the gauge sense is exactly the cycle affinity; a balanced law has none. A lasting current needs non-zero curvature on the loop that carries it (prior-art §14, S21 Eq. 99: steady entropy production is the sum of affinity × current over fundamental cycles). Differs: G1 is on probabilities; C-046 is on amounts (the same linear law). |
| C-046 item 4 (collecting law: log u_j − log u_i = β(Φ_j − Φ_i)) | **SPECIAL CASE** | The field-biased law is a pure-gauge connection: the bias is a difference of one function on places, so its loop sums vanish identically (G1, exact potentials, Eq. 29 vicinity). In gauge language, a field that is a single number at each place, entering as a difference, can never make curvature. |
| C-046 item 5 (a field that only eases passage leaves no gradient) | **SPECIAL CASE** | Symmetric rates: A = 0 on every link; flat and trivial. |
| C-045 item 5 (a pure downhill flow cannot pulse) | **RELATED** | Flat connections are the "downhill" (gradient) case of a Markov law; a gradient flow has no closed orbit. Differs: C-045 item 5 is about the inside's own state, not a law on links. |
| C-040 item 1 (the book balances) | **RELATED** | G1 Eq. 15 is the continuity equation on the graph, conservation with incidence matrix. C-040 adds stores, supply and losses. Gauge structure is not in C-040. |
| C-041 item 5 and C-044 item 8 (directions share no patch; joined only through the inside) | **RELATED** (and sharpened, below) | The round trip through the surface is block-diagonal by direction. A loop of places can pass between two directions only through a link that is not a surface path: through the inside, or a place-to-place link across directions, which no record has. So every loop that spans two directions contains an inside step, and its holonomy is partly a property of the inside. |
| C-047 item 2 (hidden by counting) | **RELATED** (form only) | Gauge redundancy is a non-uniqueness of description: per-place potentials are not recoverable from loop data (G1 Eq. 31). C-047's is a non-uniqueness of the inside given outside readings. Both say some quantities are unrecoverable and which combinations are. Different objects. |
| C-043 items 1–2 (lattice rule φ(i+1,j+1) = φ(i+1,j) + φ(i,j+1) − φ(i,j)) | **NOT** a curvature condition (warning) | My working: the lattice rule says the mixed second difference of a scalar on the grid vanishes. The discrete curl of the differences of a scalar is always zero, whatever the scalar. So the lattice rule is a wave (characteristic) condition, not flatness. One can force it into gauge form only by an artificial choice (a connection carrying down-arm differences and nothing across), which gives no meaning. These two should not be conflated. |
| C-042, C-045 items 1–4 | **NOT** | No loop structure. |

**What the method gives that the records lack (my working, flagged).**

1. *The loop basis as the count of possible lasting currents.* On any declared set of places and links, the number of independent lasting currents a law can carry is the cycle rank (links − places + 1). C-046's grid in one half-plane (item 2) has square loops, so it can carry lasting currents under a non-balanced law; a set of places linked as a tree cannot, in a closed system (prior-art §14).
2. *A field read at the two ends can still make curvature, if it does not enter as a difference.* C-046's assumption says rates "may depend on a field read at the two ends". If log(k_ij/k_ji) = h(Φ_i, Φ_j) with h antisymmetric but not of the form g(Φ_i) − g(Φ_j), loop sums need not vanish. Exact example: h(x, y) = x²y − xy²; round a triangle with field values a, b, c the loop sum is −(a − b)(b − c)(c − a) (checked at a, b, c = 0, 1, 2: sum −2). So "the field determines the gradient" (C-046 item 4) depends on the difference form. A scalar field on places, read non-additively at the two ends, gives a lasting current round loops of unequal field values.
3. *The direction structure of the cone puts every cross-direction loop through the inside.* Combined with item 2, this gives his statement that the cone's field is "very much determined by its innards" a checkable form within the agent encoding: the curvature on loops within one direction can come from a field on places read non-additively, while curvature on loops spanning directions needs an inside path. This is my mapping, not a claim of his.

**Nothing found that contradicts a record.**

### 4. What it cannot give

It gives no law of change and no value of any rate. It is silent on amounts at places: the gauge freedom is exactly the freedom to rescale what each place holds (G1 Eq. 9), so a loop quantity says nothing about how much is where. For the abelian positive-real group it adds only vocabulary to the loop sums (G1 §5). It sets by convention the base point and the per-place scale (the gauge). It does not give induction between separate fields on a graph (not found). And it cannot by itself say where curvature comes from: a field, the inside, or outside supply.

### 5. Predictions that could fail

- **C1-P1 (balanced or not, by loops).** For a record of two-way flows on the links of fixed places, choose a spanning tree, form the fundamental loops, and estimate each loop's log ratio of forward to backward rate products. Under any balanced law (C-046) every loop sum is zero within error and every steady loop current is zero. A loop with both a non-zero sum and a non-zero steady current rejects the balanced family. A non-zero sum with zero current, or the reverse, signals an estimation error, since in the linear law one implies the other.
- **C1-P2 (relabelling check).** Rescale the amount at each place by an arbitrary positive factor (G1 Eq. 9) and re-estimate. Every loop quantity must be unchanged. An estimator whose loop values move under this rescaling is measuring a gauge artefact (G2 §4.2 uses the same check by rerunning under each numéraire).
- **C1-P3 (difference form of a field).** If an application declares that rates are biased by a field at places in difference form, it predicts zero lasting current on every loop whatever the field. If it declares a non-difference form, it predicts a specific loop sum from the field values (as in the triangle formula). Either can fail on a record of field values and flows.
- **C1-P4 (directions).** Under the cast geometry (C-041 item 5), a lasting current or loop sum on a loop that spans two directions must disappear when the inside's coupling between those directions is absent or held fixed. A record with cross-direction loop currents and no inside path rejects the mapping of C-041 item 5 and C-044 item 8.

### 6. Where the mapping breaks; what the paste gets wrong or loose

- **"Curvature" means two different things.** The cone's surface has a geometric curvature (it is curved in space). The gauge curvature here is a property of a law on links (the loop sums of log rate ratios). They are unrelated unless a law is built to tie them, and none is on file. No mapping should pass from one to the other on the strength of the word.
- **"Induction between fields that do not touch" is loose.** In field theory induction is local: a changing flux through a loop induces circulation round that loop's boundary. The two conductors do not touch, but the field joins them. The analogue for Obelisk would have to name what joins the two "fields". By C-041 item 5 the surface does not join different directions, so in the records the only candidate is the inside. No graph analogue of induction was established in what I opened.
- **"Gauge theory of arbitrage" as stated in the paste.** G3 makes the identification, and G2 proves a zero-curvature-iff-no-arbitrage theorem in a defined setting. The dynamics built on it were criticised (G4, G5), and I found no independent test of them. The paste presents it as a method; at most it is a reformulation with one theorem and a contested dynamics. Nothing about any market is claimed here.
- **Phase versus holonomy.** In G1 the "geometric phase" is a real number (log of a ratio), not an angle; nothing oscillates. Holonomy in a circle group (U(1)) is an angle, but that needs a phase variable at the places. The records have none (see C2 §2).
- **Breaks for the theory:** a connection needs two-way rates on links; C-044's round trip T is a non-negative linear map of amounts through the surface, not a Markov law with backward rates. A gauge reading of T itself would need T to be read as rates of transfer between places, which C-044 does not state.

---

## C2. Coupled oscillators: the Kuramoto model, its threshold, explosive onset, clusters, lattices, driving fields, inference

### 1. What the method is

**Source says (K1 §2).** Each unit has a phase θ_i on a circle and a natural frequency ω_i drawn from a density g; the phase changes as dθ_i/dt = ω_i + (λ/N) Σ_j sin(θ_j − θ_i) (Eq. 1). The order parameter R e^(iψ) = (1/N) Σ_j e^(iθ_j) (Eq. 2) measures coherence (R = 1 full lock, R ≈ 0 incoherent). For infinitely many oscillators and g unimodal and symmetric, coherence appears at λ_c = 2/(π g(0)) (Eq. 9), and just above it R grows as the square root of (λ − λ_c) (Eq. 10, exponent 1/2), a continuous transition. K1 notes that Kuramoto's original analysis "was not rigorous". With identical frequencies the system reaches full synchrony at any coupling (K1 §3.3).

**Networks (K1 Eqs. 11–37).** With couplings on a graph, the onset estimate of Restrepo, Ott and Hunt (restated in K1 Eq. 26) is λ_c = λ_c^KM / σ_max(A): the all-to-all threshold divided by the largest eigenvalue of the adjacency matrix. Its derivation assumes local fields near zero and neglects fluctuations, and it suits connected networks with large average degree (K1 Eq. 22 and after). A cruder mean-field estimate gives λ_c^KM ⟨k⟩/⟨k²⟩ (Eq. 37), which assumes uncorrelated networks without communities and fails for some scale-free ranges. K3 (abstract page) reviews necessary, sufficient, implicit and explicit estimates for finite and infinite N and claims an explicit necessary and sufficient condition for finite N with arbitrary natural frequencies; it separates several notions of synchronisation (it introduces "phase cohesiveness"). I did not read the condition itself.

**First-order ("explosive") onset (K2).** On scale-free networks with natural frequency equal to degree (ω_i = k_i), R jumps from about 0 to about 1 on the forward sweep of coupling and falls back at a different coupling on the backward sweep: a first-order transition with hysteresis (Fig. 1d). A star graph gives the exact loss of locking at λ_c = (K − 1)/(K + 1) with a jump to r_c = K/(K + 1) (Eq. 10). Randomly reassigning the same frequencies restores a continuous transition (Fig. 3b), and the jump goes when the correlation is diluted past a critical share (footnote 27, Fig. 5). Homogeneous networks stay continuous even with the correlation. The key ingredient is a correlation between structure and natural rhythm.

**Clusters and communities.** Network symmetries determine which groups lock together, and some clusters can lose lock while others stay (K7, abstract). Clusters follow from equitable partitions and quotient graphs, through invariant subspaces of the Laplacian (K8, abstract). With a phase frustration, nodes in symmetric positions lock even when far apart (K13, abstract). In networks with communities, units first lock within their community and later join the whole; local lock precedes global (K1 §3.3, citing Arenas et al., Eqs. 115–117); modular structure hinders global synchrony (K1 §3.3). More links between communities improve global synchrony but first degrade each community's own (K11, abstract). Two groups' collective rhythms can lock anti-phase even when every coupling between their members is in-phase, and the reverse (K10, abstract).

**Lattices (K1 §2.4; K6).** A necessary condition for complete synchrony (Mori and Odagaki, restated in K1 Eq. 99) fails on a one-dimensional lattice and can hold on a two-dimensional one. On a 2D lattice with random frequencies there is an entrainment threshold K_E above which a large frequency-locked cluster exists; cluster boundaries are marked by moving vortices, and the transition is described as order to chaos (K6, abstract).

**Driving field (K1 Eqs. 97–98; K9; K4 §4.1).** A uniform field term −a sin θ_i (Shinomoto and Kuramoto, restated in K1) defines a susceptibility χ = dr/da. When only a share of the oscillators is forced, the force needed for global lock grows as the inverse of that share, and below a critical share no force suffices (K9, abstract). For one oscillator under periodic forcing, the phase locks when the frequency mismatch lies inside an interval set by the phase coupling function (K4 Eq. 30); outside it the phase slips.

**What a phase is, and what it needs (K4 §2–3).** A phase is defined for a system with a stable limit cycle: one zero Floquet exponent along the orbit, the rest negative; the asymptotic phase extends over the cycle's basin, and its level sets are isochrons. Phase reduction to one equation per oscillator holds for weak perturbations, error of second order (Eq. 22), and fails if a kick leaves the basin.

**Synchrony without interaction (K4 §4.2).** Non-interacting oscillators driven by the same weak noise almost always synchronise: the mean Lyapunov exponent of the phase difference is non-positive, Λ = −(ε²/4π) ∫ (Z′)² dθ for white noise (Eq. 49), and zero only if the phase sensitivity is constant. Strong noise can desynchronise.

**Inferring phase-locking from data (K5).** Phases are taken from the Hilbert transform of band-passed signals. Mean phase coherence reads high for uncoupled systems when the sensors see a mixture of sources ("common sources", Eqs. 7–9). Phase-lag indices resist common sources, but a value near zero cannot tell no interaction from a phase difference near 0 or π; they can fall as coupling rises when its direction reverses; and none of the measures separates oversampled systems. The authors state that methods to remove confounders are still missing. Finite-size fluctuations of the order parameter near onset depend on how frequencies are sampled (K14: 1503.06393, abstract). Early-warning signals of transitions suffer selection bias when systems are chosen because a transition was seen (K14: 1210.1204, abstract), and they generalise only in a core of cases with critical slowing down (1305.6700, abstract).

**Non-reciprocal coupling (K12, abstract).** Non-reciprocal interactions produce time-dependent (rotating) phases, with transitions at exceptional points, including a non-reciprocal form of synchronisation. The abstract does not say whether the couplings must have mixed signs; I did not read further.

### 2. What it needs from an application; what the records lack

Input: at each unit, a time series that oscillates (narrowband enough for a phase to be extracted), or a state model with a stable limit cycle (K4 §2); a coupling graph and strengths; natural frequencies or their spread.

**The records have amounts and no phases.** C-040 to C-047 hold non-negative amounts at fixed places and stores beneath patches. Under every law on file a lasting rhythm at a place is excluded or not established:
- C-046: every balanced run converges (item 6); a linear amount-conserving law on a connected set converges to its unique settled pattern whether or not it is balanced. Non-balanced laws can have complex eigenvalues, so runs may spiral, but the spiral dies away (my working, from Perron–Frobenius for the Metzler generator, prior-art §13).
- C-044: with non-negative coupling in continuous time the first pattern to switch on is steady, not rotating (prior-art §13, Thomas's second rule); a lasting oscillation needs one part suppressing another; delays are not covered. Synchronous steps with an alternating (periodic) round trip can cycle for ever from boundary starts (prior-art §13's two-place example), a period-2 flip, not a phase with a natural frequency.
- C-045 item 5: a pure downhill inside cannot pulse.
- C-043: the walk at a = 0 is a pure wave. My working: on a closed ring of n places at a = 0, each heading's amount goes once round the ring in n steps, so the pattern recurs with period n. That is a rhythm whose natural frequency is set by the loop's length. For 0 < a < 1 the heading imbalance decays as (1 − 2a)^t (item 7), so the recurrence fades. This is the only place in the records where something like an oscillator phase arises, and only at a = 0 or as a transient.

**What would have to be added for a phase to exist** (my judgment, no recommendation): (i) at least two state variables per place or group (an amount and a store, or two headings) whose joint law has a stable limit cycle, which needs, from the records and prior-art §13, a suppressing interaction, a delay, or a non-monotone response; or (ii) a second-order (wave) law with negligible switching, as in C-043 at a = 0, on closed loops of places, where the phase is the position round the loop; or (iii) a drive from outside or from the inside that is itself periodic, so that places have a forced phase (K4 §4.1). Each is a new law; none is on file, and none is put to him as a pick.

### 3. Where it meets the records

| Record | Verdict | Relabelling and what differs |
|---|---|---|
| C-044 items 4–5 (switch-on when gain × largest value of round trip > 1) | **RELATED** | Both onsets are spectral: C-044 switches on at γ = 1/λ(T); the network Kuramoto estimate is λ = λ_c^KM / σ_max(A) (K1 Eq. 26). Gain ↔ coupling λ; round trip T ↔ adjacency A; the constant 1 ↔ 2/(π g(0)). Differs: (a) C-044's zero state is silence (no amount); Kuramoto's incoherent state is full activity with disordered phases; what switches on is an amount in one, coherence in the other. (b) The Kuramoto constant depends on the spread of natural rhythms (g(0)); C-044 has no rhythms and nothing plays that part. With identical frequencies Kuramoto's threshold is zero (K1 §3.3); C-044's never is. (c) C-044's is a theorem under its hypotheses; K1 Eq. 26 is an approximation. |
| C-044, size just above threshold ("not proved") | **RELATED**; the method gives a contrast the record lacks | Kuramoto: R grows as (λ − λ_c)^(1/2) (K1 Eq. 10), the square root coming from rotation symmetry of phases. My working for C-044 with g smooth (g(y) = γy − c y² + …, c > 0): projecting e = g(Te) on the left Perron vector gives an amplitude proportional to (γλ − 1), exponent 1 (one-sided onset of a non-negative amount). Not in the record; not checked in Lean. |
| C-044 items 4–5 against explosive onset (K2) | **NOT** under C-044's hypotheses; **RELATED** beyond them | With g(y)/y strictly decreasing the switched-on state is unique (item 5) and grows from zero, so no jump and no hysteresis at the loop level. A first-order switch needs what the record lists as outside its hypotheses: a place or patch that answers only once enough has arrived. C-045 item 3 notes a three-rest-state coupled case (C-049), which is the memory and hysteresis analogue; C-049 was not read in this sweep. |
| C-044 item 6 (driven loop never silent) | **RELATED** | Kuramoto with a field: the order parameter is non-zero at every coupling, and the susceptibility dr/da is the response measure (K1 Eqs. 97–98). Both say a drive removes the threshold. K9's critical forced share has no analogue on file. |
| C-044 item 8 and C-041 item 5 (directions independent through the surface) | **RELATED** (cluster structure) | The round trip is block-diagonal by direction, so each direction is an invariant subspace, the same structure that gives cluster synchrony in K7, K8. If the places are laid out the same way in every direction, the blocks are identical and an equitable partition exists. |
| C-043 (waves on the lattice) | **RELATED** | C-043 at a = 0 gives travelling profiles and, on a closed ring, a recurrence with period set by length (my working); Kuramoto oscillators have intrinsic rhythms. In a wave a phase is a position along the travel; in an oscillator it is a position round a cycle. K6's vortices on a 2D lattice are where a phase field winds by 2π round a plaquette (recalled: the winding is an integer), which is a holonomy of a phase field (C1). C-043 has no phase field, so no vortices. |
| C-046 | **NOT** (excludes rhythm) | Balanced laws converge; no lasting rhythm, so no phase to lock. |
| C-040, C-042, C-045, C-047 | **NOT** | No phases. (C-045 item 5 excludes pulsing in a pure downhill inside.) |

**Where the method gives something new (flagged as mine):**
1. The onset exponent (1/2 against 1) and hysteresis (present or absent) separate a coherence onset from C-044's amount onset on the same record, if gain or return can be swept.
2. K4 §4.2 undercuts the test in C-044 item 8 as phrased: "Coupling observed between patterns in different directions is then evidence about the inside." Common drive also correlates units that share no coupling. If two directions both receive a common supply from outside the system (C-040's P), they can co-vary or lock without any coupling, through the inside or otherwise. The test needs a control for common outside supply before co-variation is read as evidence of inside coupling.

### 4. What it cannot give

Phases where the law has no limit cycle (K4 §2). A coupling value from correlation alone: common sources and common drive mimic coupling (K4 §4.2, K5). Anything about amounts: Kuramoto phases carry no amplitude. The threshold constant needs a natural-frequency distribution that the records do not have. It sets by convention the coupling function (sine), its normalisation (K1 §2 discusses the choices) and the reference frequency.

### 5. Predictions that could fail

- **C2-P1 (onset shape).** If a lasting pattern in an application switches on through a C-044-type loop with a smooth response, sweeping the gain (or the share sent back) up and then down gives the same curve both ways, rising from zero roughly in proportion to the excess over threshold. A Kuramoto-type coherence onset rises as the square root; an explosive onset jumps and shows hysteresis. Only the first fits C-044's hypotheses.
- **C2-P2 (what moves the threshold).** C-044 puts the onset at 1/λ(T), unaffected by any spread of rhythms; the network Kuramoto onset scales the same way with the largest eigenvalue but moves in proportion to the spread of natural frequencies (1/g(0)). If phases exist and widening their spread delays onset, the onset is not C-044's.
- **C2-P3 (common drive control).** In any test of C-044 item 8 or of cross-direction coupling, the co-variation between directions should vanish when common outside supply is removed or regressed out, if it is due to the inside. If it persists with no inside path and no common supply, the direction independence fails.
- **C2-P4 (existence of a phase at all).** Under every law on file there is no lasting narrowband rhythm at fixed places, except the a = 0 ring recurrence of C-043. A record showing a lasting rhythm at places rejects the balanced family (C-046 says this already) and, under continuous time and non-negative coupling, the C-044 loop as the source of the rhythm.
- **C2-P5 (ring period).** If C-043's walk with small a holds on a closed loop of n places, a pulse recurs at intervals of n steps with amplitude falling as the walk mixes. Loops of different length then have different "rhythms" (my working).

### 6. Where the mapping breaks; what the paste gets wrong or loose

- **"Sudden phase-locking" is not the generic case.** The classical Kuramoto onset is continuous (K1 Eq. 10). Sudden, first-order locking needs special structure, such as correlation between degree and natural frequency on heterogeneous networks (K2) or higher-order couplings (titles seen in results; not opened).
- **"A coupling threshold" is exact only in limits.** λ_c = 2/(π g(0)) needs infinitely many oscillators and a unimodal symmetric g (K1 Eq. 9); the network threshold is an approximation (K1 Eq. 26); finite N needs separate conditions (K3).
- **"Early signs of synchronisation."** Finite-size fluctuations near onset exist and scale (K14), but early-warning methods carry selection bias (1210.1204) and generalise only in a core of cases with critical slowing down (1305.6700). For an explosive transition the forward sweep shows no gradual precursor: units keep their own frequencies until they lock almost at once (K2, Fig. 2). So the paste's suggestion that synchronisation shows early signs is unsupported for the explosive case it also invokes.
- **For the theory:** the method rests on phases; the records have none (C2 §2). It also usually rests on units with their own natural rhythm. Nothing in it rests on motion: an oscillator is a fixed unit whose phase changes, which fits W-090. But the phase is a state at a place that the theory does not have.

---

## E3. The second paste: rhythms of communities; a passing spike; locking above a threshold; phase-locking instead of volume

The paste's claims are treated as hypotheses, stated for any system (W-083). Nothing here is about any human or political domain.

### 1. The claims and what the sources say about each

| Claim in the paste | What the opened sources support | Status (my judgment) |
|---|---|---|
| Each community has its own rhythm | K10 treats groups with collective rhythms (Ott–Antonsen reduction); K15 (abstracts) report daily cycles in communication records and a synchronisation-based index that correlates with some civic measures. Neither shows that communities in general have distinct intrinsic rhythms. | Hypothesis; an assumption of the model, not a finding. |
| A passing spike leaves them out of step | In the Kuramoto picture below threshold, a perturbation relaxes back to incoherence (K1 §2; the incoherent state is stable below λ_c). No source opened tests this for groups in any system. | Hypothesis; consistent with the subcritical model. |
| A lasting change is when coupling passes a threshold and separate communities lock in step | Hierarchical locking (communities first, then global) is established in models (K1 §3.3); between-community links trade local against global synchrony (K11); group-level locking can invert the sign of member coupling (K10). That a *lasting* change *is* such locking is not supported by any source opened. Common drive locks groups without any coupling (K4 §4.2). | Hypothesis with a known confound. |
| Measure phase-locking instead of volume | Phase-locking measures have known artefacts: common sources inflate coherence; lag indices are blind at 0 and π (K5). A phase exists only for oscillating signals (K4 §2). | A measurement proposal with stated failure modes; volume (amount) and locking measure different things and are not substitutes. |

### 2. What it needs from an application

Per community: a time series with a rhythm (narrowband), a declared grouping (communities), and an independent coupling proxy that can be varied or observed to vary. It also needs a way to tell coupling from common drive (an intervention, or a model of the drive). The theory's objects supply none of the rhythm: see C2 §2.

### 3. Where it meets the records

- **C-044 switch-on:** RELATED, as in C2. A "threshold for lock" and the loop's switch-on are both spectral onsets, of different objects (coherence against amount).
- **C-043 waves:** RELATED via the ring recurrence (a = 0) only; there is no rhythm otherwise.
- **C-041 item 5 / C-044 item 8 (directions independent through the surface):** the claim "separate communities lock" maps, if directions are read as communities, onto coupling through the inside. Under the records, two directions can lock only through the inside, or by a common drive, which E3 does not mention.
- **C-046:** NOT; balanced laws carry no rhythm, so nothing can lock or unlock.

### 4. What it cannot give

Any statement that locking causes durability: the paste's causal reading is not in any source opened. A method for measuring coupling free of common-drive confounds (K5 says such methods are still missing).

### 5. Predictions that could fail (for an application that supplies rhythms)

- **E3-P1.** If lasting change is threshold locking, a phase-locking index between groups should stay near its surrogate baseline below some coupling proxy value, rise there and stay raised after a transient spike decays; below that value the index should return to baseline after the spike. Either half can fail.
- **E3-P2 (common drive).** Under the coupling hypothesis, locking between two groups should disappear when their coupling path is cut while a common drive is kept. If it persists, the locking was common drive (K4 §4.2), and the coupling claim fails for that record.
- **E3-P3 (volume against locking).** If locking and volume carry the same information, their changes should coincide. If lasting changes occur with no rise in locking, or locking rises with no lasting change, the paste's substitution fails.

### 6. Where it breaks

- The paste treats each community as an oscillator; most records of activity are not narrowband, so the Hilbert phase can be meaningless (K5 relies on band-pass filtering; the narrowband requirement is recalled, not read).
- "Coupling passes a threshold": the Kuramoto threshold is a property of the whole population's frequency spread and network (K1 Eqs. 9, 26), not of a pair of communities; for two groups the relevant condition is a locking interval on the mismatch between their collective frequencies (K4 Eq. 64 for two oscillators), which has no single threshold if the coupling function is asymmetric (K4 Eq. 30 remark).
- The paste does not say what stops a spike from coupling; under the Kuramoto model a strong enough drive can lock a population (K9), so "a passing spike leaves them out of step" depends on the spike being short or weak, which the paste does not state.

---

## E6 for these methods: "disregard content; measure only the geometry of the network"

**For gauge quantities.** The topology alone gives only the number of loops (cycle rank). Curvature needs numbers on the links: two-way rates or log ratios (G1 Eq. 3). So "geometry of the network" in the sense of who links to whom is not enough. One needs a quantity on each link, which is dynamics, not topology.

**For synchronisation.** The network gives only onset estimates (largest eigenvalue, degree moments; K1 Eqs. 26, 37), and those are approximations that fail with communities or heavy-tailed degrees. Whether units lock needs phases from time series (K4, K5).

**The diagnostic "are communities phase-locked?"** needs rhythms and is confounded by common drive and common sources (K4 §4.2; K5). The diagnostic "does a shape need constant outside input?" has its counterpart in C-044 item 6 (a driven loop is never silent), not in this group's methods.

**Against the approved text.** "Reliable extraction alone does not establish coordinates." A locking index or a loop sum extracted reliably from a record is still a reading, not a coordinate of Obelisk; an application must declare the mapping from places, links and directions to what it measures.

---

## Queries run (20 of a cap of 25)

1. gauge theory of arbitrage
2. discrete gauge theory on graphs connection holonomy cycle
3. Markov chain cycle affinity holonomy gauge field nonequilibrium
4. Kuramoto model synchronization review critical coupling
5. explosive synchronization first-order transition
6. inferring phase coupling from time series pitfalls
7. gauge field theory of financial markets lattice
8. Kuramoto model periodic forcing external field entrainment
9. cluster synchronization symmetry network oscillators
10. early warning signals synchronization transition order parameter fluctuations
11. phase reduction phase response curve weakly coupled oscillators
12. magnetic flux lattice Peierls phase random walk non-reciprocal
13. synchronization of social groups collective rhythm network communities
14. gauge geometry of financial markets Ilinski
15. magnetic Laplacian connection Laplacian graph frustration synchronization
16. synchronization reveals topological scales complex networks
17. Kuramoto oscillators lattice nearest neighbour lower critical dimension
18. Ott-Antonsen low-dimensional dynamics order parameter
19. discrete exterior calculus Maxwell equations Faraday law cell complex
20. critical slowing down near synchronization transition finite-size fluctuations

Allowance printed after the last call: **7964 of 10000** remaining (shared with the other sweeps). Raw results are in the scratch folder `/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-activation-l2-answer-0de6a4/d37b11a3-31a7-46dc-a3c4-cd0d14939ba2/scratchpad/em-raw-s6`.

## Not covered

- Kuramoto's originals, Restrepo–Ott–Hunt, Shinomoto–Kuramoto, Mori–Odagaki, Arenas et al., Wilson 1974, Schnakenberg 1976: not opened; cited through K1, G10 and prior-art §14.
- K1 §5 (explosive synchronisation, the review's own account) and its last 65 798 characters; K4 after 100 000 characters (including later applications); G2 §4.4 (market data), which I did not read and do not report on.
- Dörfler–Bullo's finite-N condition itself (abstract only).
- Lower critical dimension of Kuramoto lattices beyond K1 Eq. 99 and K6's abstract.
- Stochastic pumping (currents round loops from time-varying rates), the closest candidate for a graph analogue of induction: not searched separately; not found.
- Discrete Faraday's law on cell complexes: recalled, not read.
- Kuramoto with delays beyond K1 §4.1; Sakaguchi phase lag (K1 does not cover it explicitly; K13 abstract only); higher-order (simplicial) couplings: titles only.
- C-049 (three rest states, coupled memory): named in C-045, not read.
- Whether the Kuramoto model with identical frequencies is a gradient system (recalled; not used as evidence).
- Any empirical test of E3's claims in any system: none found among the sources opened. K15 reports correlations of a synchronisation index in communication records, which is not a test of the claims.

## Refusals and PDFs

No refusals. No PDFs opened.

## Conduct

- **Lapse (recorded when noticed).** My first request to ar5iv.labs.arxiv.org (its robots file) went out in the same batch as the shared gate call, before the gate had granted. The gate's grant for that slot came about four minutes later, at 01:55:38Z. So that one request was not spaced by the gate and may have fallen inside arXiv's 15-second crawl delay relative to another sweep's request. Every other arXiv-host request (the arxiv.org robots file before it, and ten page requests after it) was made only after a grant printed for it.
- Robots files read before first use: arxiv.org (crawl delay 15 s; /abs and /html allowed), ar5iv.labs.arxiv.org (only /log/ disallowed), en.wikipedia.org (/wiki/ allowed, no general crawl delay).
- I set no user-agent string. The fetch tool's own identification was used, and I did not inspect it. The search script identifies itself as an automated research script.
- No downloads of corpora, sign-ins, spending, installs or data experiments. The key file was neither read nor printed by me (the script reads it).
