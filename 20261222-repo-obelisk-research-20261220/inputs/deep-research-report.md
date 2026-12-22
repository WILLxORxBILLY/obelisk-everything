# Obelisk v6: the five highest-alpha theoretical breakthrough pushes

## Executive synthesis

I read the three supplied archives before doing the fresh scan. The two archives `SymTFT_Quantum_Games_Thread_2026-12-11(1).zip` and `research-thread(1).zip` are byte-for-byte identical, with SHA-256 `853c3206cae0a290d5c104c445e7c5e25eaae74c4285b2ef75bf9fc0346c4166`; I unpacked one completely and verified the other by recursive directory comparison. I also recursively unpacked `obelisk-v6-full-thread-capture-20261211(1).zip`, including its nested `Obelisk_Research_Download(1).zip`, and read the transcript, theorem index, original research reports, source indexes, counterexamples, verification notes, the nested Clifford-composition theorem packet, its Python verifier, the pasted local-coordination report, and the attached screenshot. No supplied archive was inaccessible.

That changes the ranking materially.

The strongest thing Obelisk has is **not the Lorentz cone, not the Q8 cocycle by itself, not a possible causal-fermion embedding, and not another CHSH correspondence**. The unique asset is the combination of:

\[
\boxed{
\text{native boundary access}
\;\longrightarrow\;
\text{anticommuting / fusion observables}
\;\longrightarrow\;
\text{forced operator algebra}
\;\longrightarrow\;
\text{sharp information-retention cost}
}
\]

together with a second, unusually strong axis:

\[
\boxed{
\text{topological/categorical data}
\;\longleftrightarrow\;
\text{finite operational experiments}.
}
\]

That is where the highest research alpha lies.

The latest literature makes this more, not less, compelling. On December 1, Wen, Warman, Divi, Else and Schäfer-Nameki proposed that mixed-state and gapless topological phases can be described by the same **condensable-algebra** data in SymTFT, with strongly symmetric quantum channels mediating phase connectivity. citeturn285351academia4 Five days later, Fanning, Yan and Mitra showed that defect-junction circuits can experimentally access **F-symbol information that fusion rules alone do not contain**. citeturn285351academia3 Meanwhile Freed–Hopkins–Teleman construct local quantum systems from TFT defects, and Freed–Scheimbauer–Teleman supply fully local realizations of Reshetikhin–Turaev theories. citeturn126349academia3turn126349academia2 The field has therefore moved almost exactly onto Obelisk's strongest unfinished seam: **which categorical distinctions survive physical channels, how much composable memory is required to retain them, and which experiments reconstruct them?**

My ranking is:

| Alpha rank | Push | Core theorem type | Why it beats the alternatives |
|---|---|---|---|
| **1** | **Boundary Algebra → Exact Physical Memory** | representation/classification theorem | Converts Obelisk's native wiring and Clifford results into a universal information-cost law |
| **2** | **Operational Full Abstraction for the Boundary 2-Category** | reconstruction theorem | Makes the SymTFT object empirically/operationally identifiable rather than merely named |
| **3** | **Condensation–Forgetting Duality** | necessity/sufficiency + monotone | Joins the newest mixed-state SymTFT work to Obelisk's exact retention machinery |
| **4** | **Compositional Trace Theorem** | characterization/no-go theorem | Precisely joins Hoffman, Barandes, process tensors and Obelisk while exploiting a counterexample already found in the threads |
| **5** | **Native Pairing → Ising/Clifford Functor** | equivalence/representation theorem | Closes the most consequential internal missing join and de-risks the top three |

These are ranked by **research alpha**, not by implementation order. The best implementation order is **5 → 1 → 2 → 3 → 4**, with some overlap between 1 and 2.

My single recommended first sprint is narrower still:

> **Prove the exact finite-dimensional retention theorem for a native Obelisk wiring algebra: a no-bypass CPTP realization that preserves every observable in a finite-dimensional \(C^*\)-algebra \(\mathcal A=\bigoplus_j M_{n_j}\) exactly requires a memory Hilbert space of dimension at least \(\sum_j n_j\), with equality; then instantiate it on the archive's Majorana graph algebra and recover its graph-memory formula.**

If that theorem survives formalization, Obelisk immediately acquires a reusable bridge from topology/wiring to physical information cost. If it fails, the counterexample will tell you exactly what extra access or composability condition has been silently assumed in the entire program.

## Evidence audit and what Obelisk actually has

The live repository currently describes Obelisk as a metric-free boundary theory aimed at a fusion 2-category, with the primitive boundary file locked and the SymTFT joins explicitly separated from those primitives. It now says the general theory contains one main theorem and 90 tagged corollaries, with tags `CLASSICAL`, `JOIN`, `NEW` and `CITED`. citeturn725853view0 The operational axioms O1–O3 are especially important: two sharp involutions with state-independent cross-port transition probabilities obey \(UV+VU=2\kappa I\); unbiasedness forces \(\kappa=0\); in finite dimension that yields a Clifford pair \(Z\otimes I_m,X\otimes I_m\), while **irreducibility is separately required** to eliminate the invisible multiplicity space. citeturn725853view1 That multiplicity caveat is not a nuisance. It is exactly the opening needed for a rigorous theory of hidden memory.

The current README records several genuinely useful exact results rather than analogies: a sharp iff for two damped gates in a three-state model, exact optimal witness distances in one regime, a Hadamard equivalence for full-contrast classical memory, the parity-Wyner formula, and joins between signed-cycle contextuality, the magic square and Lagrangian boundaries. citeturn607680view0turn607680view1turn607680view2 OPEN also records native lower bounds that scale as \(2^n\) for future compatibility on an inert-prime family, including explicit native partner cells reading individual signature bits. citeturn607680view3 These facts make information cost an intrinsic Obelisk research lane rather than an imported interpretation.

The strongest archive-only results go further than the current public theory text. The nested `obelisk-clifford-composition-theorems.md` establishes or derives, subject to the qualifications in that packet, a physical-composition hierarchy for Clifford observables. The crucial results are:

\[
E_1(A)
=
\frac{\operatorname{Tr}(A)I+\sum_i\operatorname{Tr}(\Gamma_iA)\Gamma_i}{D}
\]

is positive, unital, trace-preserving and idempotent but generally **not completely positive** for \(d\ge2\); one reference qubit detects the failure with negative mass \(1/4\). Thus “locally sufficient operational compression” and “physically composable quantum channel” are provably different notions.

For a full-output Clifford-forgetting channel that preserves first-order contrasts encoded by a matrix \(M\) and kills higher words, the packet derives the sharp criterion

\[
\boxed{\|M\|_* \le 1},
\]

so isotropic retention \(M=pI_d\) requires \(p\le1/d\). For a diagonal Clifford multiplier, the channel is equivalent to a probability distribution \(\mu\) on sign masks, its word coefficients are Walsh moments

\[
c_S=\mathbb E_\mu\chi_S,
\]

and channel composition becomes convolution of masks. The same packet derives

\[
S_\alpha(J)=d+H_\alpha(\mu),\qquad
I(R:B)=d-H(\mu),
\]

and for prescribed singular retentions \(\sigma_i\),

\[
\min I(R:B)
=
\sum_i
\left[
1-h_2\!\left(\frac{1+\sigma_i}{2}\right)
\right].
\]

Under the packet's explicit no-bypass/no-shared-side-resource factorization assumption, this yields

\[
\log_2 m
\ge
\frac12
\sum_i
\left[
1-h_2\!\left(\frac{1+\sigma_i}{2}\right)
\right].
\]

Most important, the archive then identifies a graph-generated algebra. With Majorana generators \(\gamma_i\),

\[
B_{ij}=i\gamma_i\gamma_j,\qquad
\mathcal A_G=C^*(B_{ij}),
\]

and exact retention of two overlapping edges forces retention of their product because

\[
B_{12}B_{23}=iB_{13}.
\]

The diagonal approximate version gives

\[
c_{13}\ge a+b-1.
\]

Hence complete erasure of the third edge requires \(a+b\le1\). The archive's proposed graph decomposition produces a minimal exact carrier dimension

\[
m_{\min}
=
2^{(N-o)/2-\delta}
\]

under its stated parity and connected-component assumptions. This result is marked in the thread as “paper-level, not Lean”; it must therefore be treated as a candidate theorem, not as kernel-checked Obelisk.

The same thread contains the conceptual theorem that should govern the entire next phase:

> for a Pauli/Clifford word projection that preserves a set \(S\) of words exactly and kills the rest, complete positivity forces \(S\) to be multiplicatively closed; in the full binary word algebra, the retained labels must form an \(\mathbb F_2\)-linear subspace.

That is far more consequential than a new cone correspondence. It says **physical forgetting is algebraically constrained**.

The archive also contains negative results that should now be treated as design constraints rather than disappointments. Local round contexts do not force a global round cone. Fusion rules alone do not force temporal memory. Near-one-bit average entropy does not control the worst direction. Pairings interpreted as geometric configurations are not automatically the same thing as fusion amplitudes. Simultaneous first-return tracing is not monoidal in general. Ordinary adjoint channels erase the sign \(XZ=-ZX\) because

\[
\operatorname{Ad}_X\operatorname{Ad}_Z
=
\operatorname{Ad}_Z\operatorname{Ad}_X,
\]

unless the relative order is retained coherently or represented in additional structure.

The live repo independently records many similar “closed routes”: geometry does not itself force memory; pairwise laws and local charts need not determine a joint law; amounts alone do not create coherence; rank strata do not produce every defect codimension; Jacobi does not magically generate the associator. citeturn607680view6 These failures are valuable. They eliminate several seductive but low-alpha directions.

The public fusion lane is much further advanced than a superficial scan suggests. OPEN records a proved pointed Theorem-A datum with \(A=\mathrm{Vect}\), \(H=\langle s_y\rangle\), \(G=\mathbb Z_2^2\), nonzero \(\pi\), and vanishing restriction to \(H\); it also contains exact quantum-dimension calculations. citeturn607680view4 More substantially, the current boundary construction is stated as

\[
\mathcal C
=
2\mathrm{Vect}^{\omega}_{Q_8\times\langle\mathrm{nappe}\rangle},
\]

with sixteen invertible simples and an abelian-blind \(\omega\), while the swap extension introduces a nontrivial odd sector whose fusion is still open. citeturn607680view5 This is the categorical object around which the second and third pushes should be organized.

The archive's local coordination report gives a snapshot at 05:42 CST on December 11 with `origin/main = 05d1b0f1bc71b8618b162655c73b031621d2d580`, at which time `WALL.md` recorded 7,325 theorems. The live public repository subsequently changed: the previously retrieved current `WALL.md` reported 7,672 theorem statements, 4,305 locked definitions, and 45 theorem statements using cited hypotheses. I can verify the live README/OPEN/THEORY content from today's raw main, but GitHub's commit-history endpoint did not expose the current HEAD hash in this tool, and the 4.18 MB WALL is too large for GitHub's HTML renderer. I therefore **cannot responsibly claim a current HEAD SHA beyond the archived 05:42 checkpoint**. OPEN itself still says its join count was “Measured at `3849148`,” namely 11,015 declarations, 111 formal joins and 14/45 area-pairs at that earlier measurement point. citeturn725853view2

The fresh external scan also surfaced an important methodological fact. Emergent Mind now has a documented API for paper search, related-paper discovery and open problems, but it requires an API key; no authenticated key is available in this session. citeturn958284search3 Semantic Scholar's Academic Graph API is documented and supports arXiv identifiers plus citation retrieval, but direct calls through this environment failed even though the documentation itself was accessible. citeturn958284search4 I therefore used arXiv, live author/institute pages, journal metadata exposed through primary records, and direct repository sources for the actual literature audit. Citation-graph coverage is consequently good but not exhaustive.

## Comparative candidate pool and ranking

The following matrix is my judgment, not measured data. “Progress” means probability of producing a nontrivial publishable theorem or decisive obstruction within the stated research window, not probability that the maximal conjecture is true.

| Candidate | Novelty confidence | Progress probability | Impact if maximal result lands | Cost | Option value | Relative EV |
|---|---:|---:|---:|---:|---:|---:|
| **Boundary algebra → exact physical memory** | Very high | 80% | Extremely high | Medium | Extremely high | **10/10** |
| **Operational full abstraction of boundary 2-category** | High | 65% | Extremely high | High | Extremely high | **9.4/10** |
| **Condensation–forgetting duality** | High | 55% | Extremely high | High | Extremely high | **8.9/10** |
| **Compositional trace theorem** | High | 75% for characterization; lower for grand unification | High | Medium | High | **8.4/10** |
| **Native pairing → Ising/Clifford functor** | Medium-high | 85% | High | Medium | Extremely high | **8.2/10** |
| Global Obelisk → CFS causal embedding | Medium | 30% | Very high | Very high | Medium | 5.7/10 |
| Generic anomaly → nonlocal-game gap theorem | Low-medium | 35% | High | High | Medium | 5.0/10 |
| Wolfram-style rule-invariant universality | Low | 20% | Potentially huge | Very high | Medium | 4.8/10 |
| Positive-geometry/scattering bridge | Low | 20% | High | Very high | Low-medium | 4.1/10 |
| More Lorentz-cone correspondences | Low novelty | 90% | Low-medium | Low | Low | 3.8/10 |

The lower-ranked ideas are not worthless. They lose because the **opportunity cost** is too high.

Finster's 2026 work is mathematically serious: causal fermion systems now have a continuum analysis yielding Einstein–Dirac equations in the stated construction, and a separate geometric derivation produces a Lorentzian metric and Einstein equations under a smooth-support/minimization setup. citeturn136497academia7turn136497academia8 Finster and collaborators also emphasize generalized two-point correlators as the mechanism replacing ordinary world-function geometry. citeturn136497academia6 The archive's identity

\[
(JF-cI)^2=qI
\]

is therefore interesting. But at present it is a **relative-to-one-anchor spectral gadget**, not a functorial embedding of the Obelisk state space preserving arbitrary pairwise causal relations, action minimization, transport or curvature. Developing that into real CFS mathematics is a much larger detour than closing Obelisk's already exposed algebra–memory and category–operations seams.

The same judgment applies to Wolfram. His 2026 ruliology program explicitly studies the behavior of systematically enumerated rules and, in June, competition among programs with history-dependent strategies. citeturn958284search0turn958284search2 A theorem saying Obelisk boundary invariants survive changes of underlying computational rule could ultimately be profound, but Obelisk does not yet have the equivalence relation on implementations needed to state that theorem cleanly. Pushes 1–4 build exactly that substrate first.

A direct “cocycle implies Bell/game advantage” program also drops sharply in rank. The current Obelisk repository already knows that its blind \(Q_8\) class can evade every abelian probe. citeturn607680view0 More generally, deterministic-predicate nonlocal games are not complete witnesses of nonlocal behavior, and existing cohomological contextuality obstructions are not complete invariants in general. A universal anomaly-to-game-gap correspondence would therefore need substantially stronger access assumptions than the naive formulation. The correct object is **operational distinguishability under a declared probe category**, which is Push 2.

## The five breakthrough pushes

### Boundary Algebra → Exact Physical Memory

**Alpha rank: 1. Implementation rank: 2.**

The ambitious theorem should be stated without reference to Clifford matrices first.

Let \(\mathcal A\subseteq B(H)\) be a finite-dimensional unital \(C^*\)-algebra generated by the observables available through an Obelisk boundary wiring \(W\). Let

\[
\mathcal A\cong\bigoplus_{j=1}^r M_{n_j}(\mathbb C).
\]

Define an exact no-bypass realization through a memory \(K\) to be CPTP maps

\[
\mathcal E:B(H)\to B(K),
\qquad
\mathcal D:B(K)\to B(H)
\]

such that, in the Heisenberg picture,

\[
(\mathcal D\circ\mathcal E)^*(A)=A
\qquad
\forall A\in\mathcal A.
\]

Require that no classical side channel, unmodelled environment, preshared entanglement or direct input-to-output bypass remains available.

**Target theorem.**

\[
\boxed{
\min\dim K
=
\sum_{j=1}^{r}n_j.
}
\]

More precisely, every exact realization induces a faithful representation of \(\mathcal A\) on \(K\); conversely the minimal faithful representation gives an exact realization. For a designated subsystem of sectors rather than all of \(\mathcal A\), the optimum is the dimension of the minimal faithful representation of the generated retained algebra.

There should then be an approximate version: if a specified generating set \(G\subset\mathcal A\) is retained to errors \(\varepsilon_g\), the required memory is bounded below by an approximate-representation invariant, with the Clifford archive's mutual-information formula and graph inequalities as exactly solvable cases.

**First restricted theorem.** Formalize the archive's Majorana graph case. For

\[
\mathcal A_G=C^*(i\gamma_i\gamma_j:(i,j)\in E(G))
\]

at fixed global parity, prove the stated block decomposition and derive

\[
m_{\min}
=
2^{(N-o)/2-\delta}.
\]

Then prove the local forcing lemma

\[
\Phi^*(B_{12})=B_{12},
\quad
\Phi^*(B_{23})=B_{23}
\Longrightarrow
\Phi^*(B_{13})=B_{13},
\]

for unital CP \(\Phi^*\), from the multiplicative domain and

\[
B_{12}B_{23}=iB_{13}.
\]

This is probably a one-sprint theorem if the algebra decomposition in the archive is correct.

**Unique Obelisk leverage.** The live theory already has anticommuting sharp ports and an explicit warning that O1–O3 leave an invisible multiplicity \(I_m\). citeturn725853view1 It already has exact finite-state memory thresholds, exact witness distances, Hadamard-state costs and native exponential memory lower bounds. citeturn607680view0turn607680view3 The archive adds the CP-vs-positive separation, exact Clifford forgetting threshold, Walsh characterization, Choi-information optimum, exact multiplicative closure rule and graph algebra. No adjacent program I found possesses this whole package.

**Frontier and novelty gap.** Process-tensor and quantum-memory work already asks how much memory a multitime quantum process needs, and recent 2026 results derive operational lower bounds from temporal correlations. Related work on storage and retrieval of measurements proves separate quantum and classical memory lower bounds, including cases where finite classical memory cannot eliminate a quantum register. citeturn285351academia7 Those results do not, however, state that **a native topological/wiring algebra determines the exact minimal physical carrier through its Wedderburn decomposition**. Freed–Hopkins–Teleman give local quantum systems constructed from topological defects, providing precisely the type of physical realization with which such an algebraic lower bound could eventually interact. citeturn126349academia3

The novelty gap is therefore sharp:

\[
\text{known: memory cost of processes/tasks}
\]

versus

\[
\text{proposed: memory cost forced solely by the algebra generated by accessible boundary relations}.
\]

**Technical unification.** This theorem would join operator algebra, quantum information, Obelisk's native wiring, Clifford/spin factors, graph topology and eventually SymTFT defect algebras. It gives a precise meaning to “topology forces information retention” without making the false stronger statement “geometry forces memory.”

**Proof architecture.** The exact lower bound should go through the multiplicative domain. If a unital CP channel fixes a unitary \(u\), equality in Kadison–Schwarz puts \(u\) in its multiplicative domain. Fixing an algebra-generating family of unitaries therefore forces the channel to be an \(\mathcal A\)-bimodule map on the generated algebra. Any encoder/decoder factorization that is identity there yields a faithful representation of \(\mathcal A\) on the intermediate carrier. Wedderburn theory then supplies the lower bound. The upper bound is the minimal faithful representation. The graph specialization requires an explicit computation of \(\mathcal A_G\)'s central decomposition.

Approximate retention is harder. The archive's \(c_{13}\ge a+b-1\) is the first local stability result. The next question is whether almost-fixed generating unitaries imply proximity to a genuine representation with a quantitatively controlled carrier dimension. Operator-algebra stability, approximate multiplicative domains, conditional expectations and semidefinite duality are the right tools.

**Kill tests.** The conjecture fails as stated if an encoder/decoder can reproduce every expectation of \(\mathcal A\) without carrying a faithful representation because the allowed experiment set is weaker than full state separation. It also fails if the “memory” can route information through a classical label or environment not counted in \(K\). Both failures are productive: they force a precise access model and probably split the theorem into “observable-memory,” “quantum-memory” and “total composable-memory” variants.

**Valuable negative result.** A classification of exactly which restricted experiment families permit compression below the minimal faithful representation would itself be major. That is a rigorous theory of **operational blind spots**.

**Lean plan.** Introduce only: a finite-dimensional observable algebra, exact Heisenberg retention, and factorization through a finite carrier. Put generic CP algebra results in a new `Analysis/Information/PhysicalRetention.lean`; instantiate Clifford words in `Analysis/Information/CliffordRetention.lean`; place graph results in `Analysis/Memory/WiringAlgebra.lean`. Do not encode “memory” as raw dimension until the factorization/no-bypass structure is explicit. First milestones are multiplicative-domain closure, minimal faithful representation lower bound, direct-sum upper bound, then the three-edge Majorana witness, then the full graph classification. The archive's Python Walsh checker should remain a test oracle, not a proof dependency.

**Judgment.** Difficulty: medium. Novelty confidence: very high. Probability of a strong publishable restricted theorem: about 80%. Maximal impact: extremely high. Research time: weeks for the finite-dimensional core, months for a mature approximate version. **Highest expected research value of the entire program.**

### Operational Full Abstraction for the Boundary 2-Category

**Alpha rank: 2. Implementation rank: 3.**

The theorem should not say “fusion data can be measured.” That is too weak and now partly known. It should characterize exactly **when two boundary categorical models are operationally indistinguishable**.

Fix a finite class \(\mathfrak C\) of Obelisk-style finite semisimple boundary theories, initially pointed 2-categories

\[
2\mathrm{Vect}^{\omega}_G
\]

with specified admissible boundaries/defects. Let \(\mathsf{Prot}(\mathcal C)\) be the finite adaptive protocols generated by Obelisk's allowed ports, junctions, preparations, composition, swaps and readouts. Define

\[
\mathcal C\simeq_{\mathrm{op}}\mathcal D
\]

iff every such protocol has the same outcome distribution in \(\mathcal C\) and \(\mathcal D\).

**Target theorem.**

For a carefully delimited class \(\mathfrak C\),

\[
\boxed{
\mathcal C\simeq_{\mathrm{op}}\mathcal D
\iff
\mathcal C\simeq_{\mathcal E}\mathcal D,
}
\]

where \(\simeq_{\mathcal E}\) is the mathematically correct equivalence relation for the access model—likely monoidal equivalence, gauge equivalence of associators, or Morita equivalence depending on which boundary observables are permitted.

The theorem should additionally give a finite separating protocol whenever the right-hand equivalence fails.

That is a **full-abstraction theorem for a topological boundary theory**.

**First restricted theorem.** Work with Obelisk's own twisted/untwisted \(Q_8\times\mathbb Z_2\) pair and swap extension. Prove:

1. every protocol built only from the declared abelian sub-boundaries has identical statistics in the twisted and untwisted models;
2. one explicitly constructed nonabelian or swap-junction protocol distinguishes them;
3. the distinction is gauge invariant and detects the relevant cohomology class rather than a presentation artifact.

The live repo already proves the class can be globally nontrivial while all abelian sub-sandwiches are untwisted, and the swap has been promoted to a concrete extension datum. citeturn607680view0turn607680view5

**Unique Obelisk leverage.** This push uses the exact thing that makes the \(Q_8\) result interesting: **selective invisibility**. It also uses the archive's insistence that a cocycle sign can disappear under ordinary adjoint channels and must be retained through coherent control or richer categorical structure. That observation turns “anomaly” from an abstract cohomology label into an access-dependent operational resource.

The repository already has signed-cycle games, magic-square Lagrangians, operational witness machinery in the December 11 archive, boundary-group character shadows and a nonabelian class invisible to abelian restriction. citeturn607680view2turn607680view5 These are unusually good ingredients for a reconstruction theorem because Obelisk contains both **positive witnesses and deliberately blind probes**.

**Frontier and novelty gap.** Fanning–Yan–Mitra's December 6 result is highly relevant: defect junctions carry information beyond fusion rules because they depend on F-symbols, and the paper constructs sequential Ising circuits whose correlations detect handedness and junction resolution. citeturn285351academia3 This kills the naive idea that fusion multiplicities are the complete operational content. It also supplies prior art for the positive direction: associator data can be probed dynamically.

Freed–Scheimbauer–Teleman show that fully local RT theories require an enhanced categorical target with full duals, highlighting why locality should be built at the categorical level rather than attached afterward. citeturn126349academia2 The current frontier therefore has pieces of the forward map:

\[
\text{categorical data}\to\text{local physical/circuit observables}.
\]

The novelty would be the converse in a finite class:

\[
\text{all boundary operational statistics}
\to
\text{categorical data modulo the correct equivalence}.
\]

**Technical unification.** This is the cleanest possible bridge between Hoffman-style observational equivalence and higher-categorical physics without adopting Hoffman's metaphysics. Trace Institute's unpublished computation paper currently advertises a full-abstraction theorem equating observational preorder with trace order for Markov trace logic. citeturn632436search0 Obelisk can ask the categorified analogue: what is the quotient of a fusion/defect theory by everything no admissible boundary observer can distinguish?

It also subsumes a large part of quantum games. Instead of asking whether a cocycle always generates a Bell inequality, one asks which **probe language** is complete for which categorical invariant.

**Proof architecture.** Define a syntax category of finite protocols and a semantics functor

\[
\llbracket-\rrbracket_{\mathcal C}:
\mathsf{Prot}\to\mathsf{Stoch}
\]

or into CP instruments. Soundness is straightforward: categorical gauge-equivalent data yield naturally isomorphic semantics. Completeness requires constructing finite separating words/junctions from inequivalent data. In the pointed case, this should reduce successively to recovering group multiplication, boundary subgroup data and cohomology classes from controlled associativity experiments.

The F-symbol paper suggests the key technique: compare different parenthesizations of sequential defect fusion. For a cocycle representative \(\omega\), interference between fusion paths can expose ratios of \(\omega\)-values; a finite basis of such experiments should reconstruct \([\omega]\) up to coboundary.

**Kill tests.** Morita-equivalent theories may be genuinely indistinguishable under a boundary-only experiment set. If so, monoidal equivalence is the wrong right-hand side. The theorem must discover, not assume, the appropriate quotient. Likewise, an abelian-only probe language provably cannot be complete for Obelisk's blind class. Any purported reconstruction theorem that ignores this is false.

**Valuable negative result.** If a complete probe language necessarily requires nonlocal or exponentially complex junction experiments, a lower bound on **operational reconstruction complexity** would itself be a major theorem.

**Lean plan.** Do not formalize general bicategories first. Define a finite protocol language around the already finite data in `Bridges.BoundaryTwoCategory`, with explicit rebracketing and junction phases. Create `Analysis/Operational/BoundaryProtocol.lean`, `.../GaugeSoundness.lean`, and then `.../QuaternionSeparator.lean`. The first proof object should be a concrete finite protocol distinguishing the blind twist only after nonabelian/swap access is enabled. Only after that should the semantics be generalized. Finite cocycle tables can be closed by `decide`; equivalence notions must be named explicitly rather than buried in coercions.

**Judgment.** Difficulty: high. Novelty confidence: high. Probability of a strong restricted theorem: about 65%. Impact: extremely high because this is what would let Obelisk claim an **operational meaning** for its fusion 2-category rather than only a formal correspondence. Time: months. Expected research value: second only to the physical-memory theorem.

### Condensation–Forgetting Duality

**Alpha rank: 3. Implementation rank: 4.**

This is the most time-sensitive push because the surrounding literature moved sharply in December 2026.

Wen et al. propose that mixed-state and gapless topological phases can be represented by the same condensable-algebra data in SymTFT, and that connectivity under strong-symmetry local quantum channels should be captured by maps between condensable algebras. citeturn285351academia4 Kobayashi, Prem and Yu independently show that braided fusion 2-categories can be realized in \(3+1\)D mixed-state topological orders through decoherence and gauging, explicitly tying higher symmetry to open-system physics. These developments mean that **channels are now becoming structural morphisms of topological phase theory**, not merely noise placed on top of it.

Obelisk has an opportunity to prove an information-theoretic theorem that these classification papers do not yet provide.

Let \((\mathcal C,A)\) be a finite SymTFT boundary specified by a condensable algebra or a finite defect algebra \(A\), and let \(\Phi\) be a strong-symmetry CPTP reduction. Define the retained observable algebra

\[
\operatorname{Fix}_{A}(\Phi^*)
=
\{x\in A:\Phi^*(x)=x\}.
\]

**Target theorem.**

For an appropriate finite pointed or group-theoretical class,

\[
\boxed{
\text{strong-symmetry forgetting maps}
\quad\longleftrightarrow\quad
\text{admissible algebraic condensation maps},
}
\]

and there exists an information-retention monotone

\[
\mathfrak M(A)
=
\log \dim H_{\min}(A)
\]

or a refined pair consisting of classical sector entropy plus quantum matrix-block dimension such that

\[
A\to B
\quad\Longrightarrow\quad
\mathfrak M(B)\le\mathfrak M(A),
\]

with equality exactly for reversible retention of all operational sectors.

The really ambitious version would identify this monotone with a categorical index, module-category dimension, or a complete-index quantity in the cases where those structures are defined.

**First restricted theorem.** Do not start abstractly. Use the Obelisk blind-twist model and its swap extension. Define the actual observable algebra generated by the even/abelian-access sector, then the algebra after adding the swap defect. Compute the minimal faithful carrier dimensions and prove that enabling the swap converts an operationally invisible global distinction into retained information. If the archive's “odd+odd edge join converts a classical sector distinction into quantum coherence at fixed total dimension” generalizes, this is where to make it precise.

**Unique Obelisk leverage.** The archive already has a mathematically explicit theory of **which observables a CP reduction may erase together**. That is exactly what the mixed-state SymTFT literature needs if one wants to turn “there is a symmetry-preserving channel” into “here is the minimal physical memory that any such channel must carry.”

The live repo's fusion object is not generic: its twist is nontrivial globally but blind on abelian subcategories, and its swap extension has a specifically described odd sector. citeturn607680view5 This gives a rare controlled test case where the same global topological datum has radically different visibility under two access classes.

**Frontier and novelty gap.** The December 1 SymTFT paper supplies a proposed phase classification and suggests maps of condensable algebras as phase-connectivity data. citeturn285351academia4 Freed–Hopkins–Teleman show how TFT defects produce actual local commuting-projector systems. citeturn126349academia3 The latest mixed-state higher-symmetry work shows that decoherence can realize braided fusion 2-category structure. The missing quantity is **information cost**: none of those facts by themselves says how many quantum/classical degrees of freedom must survive a physical channel that preserves specified topological operations.

Obelisk can potentially supply that number.

**Technical unification.** This would connect SymTFT, resource theories, quantum channels, operator algebras, mixed-state phases and Obelisk memory. It also provides a mathematically sober version of a broader conceptual idea:

\[
\text{condensation}
\sim
\text{controlled forgetting},
\]

but only after “forgetting” is precisely defined as a strong-symmetry CP map and the exact retained algebra is specified.

**Proof architecture.** First prove that the fixed algebra or multiplicative domain of a strong-symmetry channel is closed under the relevant fusion-generated observables. Then identify admissible condensations with conditional expectations or module functors in the tractable pointed setting. Apply Push 1's faithful-carrier theorem to the retained algebra.

A likely chain is

\[
\text{defect generators}
\to
\text{tube/observable algebra}
\to
\text{conditional expectation}
\to
\text{retained algebra}
\to
\text{minimal memory}.
\]

The hard step is the middle equivalence. It may fail outside group-theoretical examples, which is why the first theorem should be finite and pointed.

**Kill tests.** Two different condensable-algebra maps can induce the same physical channel on the chosen observable algebra. Conversely, a strong-symmetry CP map may exist without being topologically interpretable as condensation. Either would defeat the maximal bijection.

**Valuable negative result.** A strict separation theorem—“strong-symmetry channels are more general than categorical condensation maps, and here is the minimal missing datum”—would be extremely useful to the new mixed-state SymTFT literature.

**Lean plan.** Reuse Push 1's generic retention API. Add finite condensable-algebra data only after a concrete group-theoretical specialization is fixed. Suggested files: `Bridges/MixedStateRetention.lean`, `Analysis/Information/CondensationCost.lean`, then `Bridges/QuaternionSwapRetention.lean`. Keep external category-theory results explicitly tagged `CITED`; do not encode “condensation = channel” as a definition. The first formal theorem should be one direction under explicit hypotheses.

**Operational witness.** The ideal experiment is a pair of twisted/untwisted boundary devices that are indistinguishable under the abelian-access protocol family but become distinguishable after the swap/junction operation. The memory theorem would then lower-bound the intermediate carrier needed by any physical implementation of that new access.

**Judgment.** Difficulty: high. Novelty confidence: high because the literature is moving into precisely this space but does not appear to contain Obelisk's proposed information-cost theorem. Probability of useful progress: roughly 55%. Impact: extremely high. Time: several months. Expected value: very high because success would place Obelisk directly inside a rapidly forming research frontier rather than next to it.

### Compositional Trace Theorem

**Alpha rank: 4. Implementation rank: 5.**

Hoffman's current program has sharpened considerably. Trace Institute describes a 2025 Trace Chain Theorem in which restricting a Markov kernel to an observer window produces a unique effective trace chain, and Recursive Trace Logic then allows the state space itself to change across a hierarchy of kernels. citeturn632436search1 Its unpublished computation paper claims a full-abstraction result equating observational preorder with trace order and distinguishing visible from hidden computational resources. citeturn632436search0 The institute still labels recovery of spacetime, the Born rule and related physics as conjectural research goals rather than derived consequences. citeturn632436search1

Barandes approaches a different side of the same mathematical territory. His 2026 Born Representation and Unistochastic Theorems show that arbitrary stochastic matrices admit generalized Born-rule representations and bounded-dimensional unistochastic dilations. citeturn126349academia0 His deflationary account treats standard Hilbert-space machinery as a Markovian embedding rather than necessarily fundamental ontology. citeturn632436academia4 His work with Hasan and Kagan obtains Tsirelson's bound from a particular causally local indivisible-stochastic framework. citeturn126349academia1

The missing theorem is about **composition**.

For a Markov kernel \(P\) and visible subset \(A\), write the first-return trace kernel schematically as

\[
T_A
=
P_{AA}
+
P_{AH}(I-P_{HH})^{-1}P_{HA}.
\]

Let \(\operatorname{Tr}_A(P)\) denote this observer reduction.

The archive already contains a counterexample showing

\[
\operatorname{Tr}_{A\times B}(P\otimes Q)
\neq
\operatorname{Tr}_{A}(P)\otimes\operatorname{Tr}_{B}(Q)
\]

for ordinary simultaneous first return: separate systems can have different return clocks, so reducing separately and composing is not equivalent to composing and then waiting for a joint return.

**Target theorem.**

Characterize exactly the finite Markov systems and observer windows for which trace reduction is strong monoidal:

\[
\boxed{
\operatorname{Tr}_{A\times B}(P\otimes Q)
=
\operatorname{Tr}_A(P)\otimes\operatorname{Tr}_B(Q)
}
\]

for all partners in a specified class.

The condition should be stated in terms of regenerative structure/return-time synchronization rather than guessed. There should be a quantum analogue for instruments

\[
K_n=\Pi U(QU)^{n-1}\Pi,
\]

distinguishing monitored first-return reduction

\[
\rho\mapsto K_n\rho K_n^\dagger
\]

from the coherent return amplitude

\[
S(z)=\sum_{n\ge1}z^nK_n.
\]

The quantum theorem should characterize when coherent reduction preserves an Obelisk cocycle/order phase that the monitored channel necessarily loses.

**First restricted theorem.** Fully classify monoidality for finite deterministic periodic chains. The archive's minimal counterexample should become the first Lean witness. Then prove a positive result for synchronized deterministic return periods or geometrically distributed returns with a declared clock/reset convention.

**Unique Obelisk leverage.** Obelisk already distinguishes **visible result**, **physical carrier**, **composition law**, and **hidden memory**, whereas many observer-window formalisms stop after deriving an effective kernel. The Clifford archive proves that a map can be perfectly well behaved locally—positive, normalized, idempotent—and still fail complete positivity once a reference system is added. That is exactly the conceptual analogue of trace reduction being locally valid but noncompositional.

Obelisk also gives an unusually sharp quantum witness: the cocycle sign disappears under ordinary adjoint-channel composition but survives in a coherently controlled ordering. This allows the trace theorem to say more than “composition fails”; it can specify **which relational information is destroyed by monitoring**.

**Frontier and novelty gap.** Trace Logic establishes or claims strong observer-restriction results at the level of individual stochastic systems. citeturn632436search0turn632436search1 Barandes supplies general stochastic-to-quantum representations. citeturn126349academia0 Neither result by itself answers when observer reduction commutes with tensor/parallel composition. Process-tensor work provides the natural multitime language, but the proposed theorem is narrower and more exact: characterize first-return reduction as a compositional functor or prove its failure.

**Technical unification.** This is the clean intersection of Hoffman, Barandes, process tensors, categorical composition and Obelisk. It does not require believing that consciousness is fundamental or that stochastic processes are ontologically primary. It asks a pure mathematical question:

> when can a restricted observer be represented by an effective process without changing what happens when that process is placed beside another system?

That is a meaningful criterion for any observer theory.

**Proof architecture.** Classical first-return laws can be lifted to generating functions of return times. Parallel composition requires a Hadamard-type synchronization of those generating functions rather than ordinary independent multiplication. Monoidality should therefore impose a severe condition on return-time support. Renewal theory and absorbing Markov chains should classify the finite case.

For quantum processes, use the family \(K_n\) rather than immediately summing over \(n\). The monitored instrument retains the classical return-time record; tracing out that record removes cross terms \(K_n\rho K_m^\dagger\). Coherent return keeps them. That gives an exact algebraic criterion for phase loss.

**Kill tests.** If the only nontrivial strong-monoidal first-return reductions are synchronized or memoryless trivial cases, that kills any attempt to make standard trace reduction the universal composition law. That would be a major negative result, not a failure.

**Valuable negative result.**

\[
\boxed{
\text{No nontrivial first-return observer functor is strong monoidal without an explicit clock/synchronizer.}
}
\]

If true under natural finite hypotheses, this would be a serious foundational constraint on observer-window theories.

**Lean plan.** Begin completely classically in `Readings/Trace/FiniteReturn.lean`. Define hitting time and first-return kernel on finite types, then `ParallelTrace.lean`. Formalize the two-system counterexample before any abstraction. Quantum work belongs later in `Analysis/Information/QuantumReturn.lean`, with CP instruments and a separate coherent transfer object. Never identify the monitored and coherent reductions by notation.

**Judgment.** Difficulty: medium. Novelty confidence: high. Probability of a sharp theorem or sharp no-go: about 75%. Impact: high, particularly outside Obelisk because it is a direct criterion any observer-first theory must pass. Time: weeks to a finite theorem, months to quantum/categorical generalization.

### Native Pairing → Ising/Clifford Functor

**Alpha rank: 5. Implementation rank: 1.**

This ranks fifth by external novelty but first in execution order because it closes the bridge all the other topological pushes rely on.

The live repo already proves a remarkable chain. The four distinctions force a harmonic quadruple; the lifted dualities anticommute; the unique invariant symmetric form is round; on a two-channel pairing line the channel signs satisfy

\[
XZ+ZX=2cI,
\qquad
c=\frac{2}{d^2}-1;
\]

and \(c=0\) exactly at

\[
d^2=2,
\]

the Ising value. OPEN further states that outside the low exceptional levels the two pairing mirrors generate an infinite group, whereas the Ising line gives the finite half-turn structure. citeturn598804view4 These are real structural results, not just the slogan “\(\sqrt 2\) appears.”

What remains missing is an honest **composition-preserving bridge**.

Let \(\mathsf P_{\mathrm{Ob}}\) be the category generated by native Obelisk endpoint pairings, stacking/gluing, and the established port/mirror operations, modulo the local relations already proved. Let \(\mathsf I\) be the appropriate Ising/Temperley–Lieb/Clifford representation category at \(d=\sqrt2\).

**Target theorem.**

Construct a faithful monoidal representation

\[
F:\mathsf P_{\mathrm{Ob}}\to\mathsf I
\]

such that:

\[
F(\text{native pairing mirror})=\text{Ising channel sign},
\]

\[
F(\text{native crossing})=\text{Ising braid/Hecke operator},
\]

and horizontal/vertical native gluing is sent to tensor/composition on the fusion side.

For the restricted pairing subcategory, prove \(F\) is full onto the generated Ising/Clifford image; identify its kernel explicitly. If the categories are not equivalent, characterize exactly the extra quotient or completion required.

**First restricted theorem.** Land and prove the three-strand bridge that is already nearly present in `PairingBraid`: native turn-backs satisfy the Temperley–Lieb relations; the associated crossings satisfy the braid relation; at the Ising value the squares of the two braid generators are the two pairing mirrors; their product is the already proved half-turn. OPEN says this module was written and had its last seven compile errors fixed but had not been recompiled on its branch, so none of that unlanded work should be treated as part of `main`. citeturn598804view4

**Unique Obelisk leverage.** The key is that Obelisk did not start from Ising anyons and rediscover their Clifford representation. Its O-system selects the Ising point from a **port transition requirement**, and its projective system reaches the same anticommuting pair through a harmonic boundary structure. citeturn725853view1 The bridge theorem would therefore establish that a native operational condition, a projective condition and a fusion-theoretic condition all induce the same compositional representation.

That is a real JOIN if proved functorially. Without functoriality, it remains a collection of matching matrices.

**Frontier and novelty gap.** Temperley–Lieb, Jones and Ising braid/Clifford relationships are classical mathematics; Obelisk should not claim novelty for them. The new claim would have to be precisely the **native derivation and compatibility**: the same operations already defined by Obelisk's primitive pairing/port geometry satisfy the categorical relations without importing the fusion category as a premise. Freed's work makes clear why locality and full compositional structure matter; object-by-object correspondences are not enough. citeturn126349academia2turn126349academia3

**Technical unification.** This theorem connects the O-axioms, projective harmonic quadruple, Clifford algebra, Ising quantum dimension, braid representation, pairing geometry and the SymTFT boundary. It is the shortest route from “the same number \(\sqrt2\) occurs in several modules” to “these modules are representations of one compositional object.”

**Proof architecture.** Do not start with category equivalence. Define the native generators and relations. Verify the Temperley–Lieb idempotent/turn-back identities using existing pairing operators. Define the Jones/Hecke crossing from those generators. Prove braid relations. Then use the already proved Ising mirror/half-turn identities to identify the representation with the Clifford/Ising image. Only afterward introduce the universal category and obtain the induced functor by its presentation.

**Kill tests.** The crucial one comes directly from the archive: pairings read as configurations of cells are not necessarily the same as pairings read as vectors/amplitudes in a fusion space. OPEN explicitly says this reading remains open. citeturn598804view4 If native gluing fails to agree with fusion-space composition, the desired functor does not exist without an additional physical reading axiom.

That failure would be extremely informative, because it would reveal the exact extra assumption required to pass from Obelisk geometry to a quantum fusion theory.

**Valuable negative result.** Prove a no-go:

> no monoidal functor preserving all current native pairing operations into the Ising fusion representation exists unless one adds a coherent-amplitude or orientation datum.

That result would prevent the project from accidentally smuggling quantum amplitudes into a combinatorial pairing model.

**Lean plan.** Finish the existing `Analysis.Substrate.PairingBraid` branch only after rechecking against current main. Then create a minimal presentation module, perhaps `Fusion/NativePairingCategory.lean`, with no cited Ising data in its definitions. Prove the native relations first. Put any external Jones/Temperley–Lieb classification in `Cited/`. The final bridge belongs in `Bridges/PairingIsing.lean`. The test suite should compare three, four and five endpoint-pairing compositions against existing matrix realizations.

**Judgment.** Difficulty: medium. Novelty confidence: medium-high—not because Ising/Clifford is new, but because the native forcing/compositional join may be. Probability of meaningful progress: about 85%. Impact: high. Time: weeks. Its main value is enormous **option value**: Pushes 1–3 become much cleaner once this bridge is no longer implicit.

## Dependency graph and execution order

The structural dependency is:

```text
                 ┌────────────────────────────────────┐
                 │ Native P/O/Q axioms                │
                 │ harmonic ports / Clifford forcing  │
                 └─────────────────┬──────────────────┘
                                   │
                                   ▼
                   ┌────────────────────────────┐
                   │ Push 5                    │
                   │ Pairing → Ising functor   │
                   └──────────────┬─────────────┘
                                  │
                   ┌──────────────┴──────────────┐
                   ▼                             ▼
        ┌────────────────────┐        ┌────────────────────────┐
        │ Push 1             │        │ Push 2                 │
        │ Wiring algebra →   │        │ Operational full       │
        │ physical memory    │        │ abstraction             │
        └──────────┬─────────┘        └────────────┬───────────┘
                   │                               │
                   └──────────────┬────────────────┘
                                  ▼
                     ┌────────────────────────┐
                     │ Push 3                 │
                     │ Condensation ↔         │
                     │ controlled forgetting  │
                     └────────────────────────┘

       Push 4: observer trace/composition
       ────────────────────────────────────────
       can run largely independently, but can later
       reuse Push 1's composability and memory language.
```

The **implementation order** should therefore differ from the alpha ranking.

| Sprint order | Decisive task | Success criterion |
|---|---|---|
| **First** | Push 5 three-strand native pairing/Ising bridge **and**, in parallel if possible, Push 1 generic exact-retention lemma | A compiled monoidal three-strand bridge; a CP multiplicative-domain memory lower bound |
| **Second** | Push 1 full finite \(C^*\)-algebra memory theorem | exact \(\sum_j n_j\) theorem plus Majorana graph instance |
| **Third** | Push 2 quaternion operational separator | explicit finite protocol blind under abelian access and distinguishing with nonabelian/swap access |
| **Fourth** | Push 3 condensable-algebra/channel theorem in pointed example | one proved direction plus exact memory monotone |
| **Fifth** | Push 4 finite trace-monodality classification | necessary/sufficient condition or a strong no-go theorem |

The smallest decisive proof for each is correspondingly:

| Push | Smallest decisive next proof |
|---|---|
| Boundary algebra → memory | Exact retention of two overlapping Majorana edges forces the third; then prove minimal faithful-carrier bound |
| Operational full abstraction | Explicit finite swap/junction protocol distinguishing the abelian-blind \(Q_8\) twist |
| Condensation–forgetting | Show one concrete strong-symmetry channel is exactly a conditional expectation onto the retained defect algebra and compute its memory cost |
| Compositional trace | Prove a necessary-and-sufficient monoidality criterion for finite deterministic return systems |
| Pairing → Ising | Compile and close the three-strand braid/turn-back representation from native pairing operators |

The **single best first sprint**, however, is the generic exact-retention theorem plus its three-edge Majorana witness. It is the point of maximum information gain. If the theorem works, it becomes the mathematical engine under three of the five pushes. If it fails, it reveals which definition of “physical memory” is wrong before months are invested in category theory.

## Why several attractive directions should wait

The CFS bridge should remain a side note, not the flagship. The earlier \(4\times4\) construction

\[
(JF-cI)^2=qI,
\qquad
\mathcal L(J,F)=4\max(q,0)
\]

is mathematically neat, but it does not yet recover a global two-point causal relation, causal action minimization, or Obelisk holonomy. Finster's current work is deep enough that a superficial spectral resemblance would weaken rather than strengthen Obelisk's case. His program is already deriving Lorentzian geometry and Einstein-type dynamics from its own causal-action assumptions. citeturn136497academia7turn136497academia8 Obelisk should return to CFS only after it has a canonical, functorial two-point kernel generated by its boundary algebra.

Likewise, a “derive relativity from the cone” push should stop. The repo itself correctly tags the Lorentz causal classes as classical and the bridge as a JOIN. citeturn725853view0 A \(2\times2\) Hermitian determinant having Minkowski signature is important but not frontier physics by itself. Maudlin's role here is adversarial: Bell-type nonlocal correlations and relativistic causal structure require a theory of admissible influence/intervention, not merely a light cone drawn in state coordinates. Barandes's CHSH result similarly depends on a specific causal-local stochastic framework rather than on geometry alone. citeturn126349academia1 Pushes 2 and 4 begin to provide the missing intervention semantics.

The broad Wolfram/ruliad direction should wait for Push 2. Wolfram's ruliology deliberately emphasizes systematic exploration of what rules do, often under computational irreducibility, rather than assuming a fixed mathematical model. citeturn958284search0 Obelisk could eventually ask which boundary equivalence classes are invariant across radically different hidden computational implementations. But that question is mathematically meaningful only after Obelisk has a robust definition of **operational equivalence**. Push 2 builds it.

A universal anomaly-to-game theorem should also wait. Obelisk's strongest anomaly is valuable precisely because restricted probes cannot see it. The right theorem is therefore not “nontrivial cohomology means game advantage”; it is

\[
\text{which access category detects which cohomology class?}
\]

That becomes one finite case of operational full abstraction.

Finally, additional raw numerical correspondences—more appearances of \(\sqrt2\), \(Q_8\), Lorentz signature, or entropy one—have sharply declining marginal value. The next breakthrough has to be a **necessity/sufficiency theorem about composition**.

## Research frontier synthesis

The six intellectual traditions named in the request are not converging onto one ontology. They are converging onto a smaller set of mathematical questions.

Hoffman asks what effective law remains when an observer sees only a window of a process, and Trace Institute now explicitly formulates observational order and hidden-resource questions. citeturn632436search0turn632436search1 Barandes asks how stochastic processes admit quantum representations without assuming the representation is the ontology. citeturn126349academia0turn632436academia4 Freed and collaborators ask how categorical/topological data generate fully local quantum systems. citeturn126349academia2turn126349academia3 Finster asks how relational operator data recover spacetime geometry and dynamics. citeturn136497academia6turn136497academia8 Wolfram asks what is stable or recurrent across large spaces of computational rules. citeturn958284search0turn958284search2 Maudlin's criticism forces any supposed synthesis to say what “causal” actually means operationally rather than identifying causality with a convenient geometric picture.

Obelisk's distinctive possible contribution is consequently not another candidate substrate. It is a theorem schema:

\[
\boxed{
\begin{array}{c}
\text{accessible relations} \\
\Downarrow\\
\text{generated compositional algebra/category}\\
\Downarrow\\
\text{allowed physical reductions}\\
\Downarrow\\
\text{minimal information that must survive}\\
\Downarrow\\
\text{finite experiments that reconstruct the surviving structure}.
\end{array}}
\]

That thread is already latent in the repository and, even more clearly, in the attached research conversations.

The archive's Clifford theorem says accessible relations generate algebraic closure constraints on physically valid forgetting. The Q8 work says some global structure is invisible to a declared family of local probes. The memory theorems say preserving multiple incompatible operations has exact finite-state costs. The pairing work says one operational condition singles out the Ising line. The SymTFT work says those operations can be packaged categorically. The new mixed-state literature says physical channels themselves should be part of the classification. The new defect-junction literature says higher coherence data can be interrogated dynamically. citeturn285351academia4turn285351academia3

That is a much tighter convergence than “all these researchers think spacetime emerges.”

The high-alpha claim worth trying to make true is:

\[
\boxed{
\textbf{Obelisk is a theory of the compositional information that an interface cannot erase.}
}
\]

If Push 1 lands, that sentence acquires an exact finite-dimensional theorem.

If Push 2 lands, it acquires an operational reconstruction theorem.

If Push 3 lands, it becomes a topological open-system theorem.

If Push 4 lands, it becomes a constraint on observer reductions.

If Push 5 lands, the native geometry and the categorical side are finally the same compositional mathematics rather than parallel descriptions.

That is the highest-NPV program I can extract from the entirety of the archive evidence, the current public repository, its explicit counterexamples and missing joins, and the December 11, 2026 literature frontier.