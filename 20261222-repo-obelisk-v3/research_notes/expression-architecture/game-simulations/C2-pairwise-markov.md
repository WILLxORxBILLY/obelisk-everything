# C2. Pairwise interaction as a Markov kernel: population protocols, gossip, voter and Moran processes, chemical reaction networks, the Price equation

Lane C2 of BRIEF-4, written 2026-11-30 under the BRIEF-2 contract. One subject: systems in which
agents meet in pairs, one meeting updates both agents' states through a transition function, and
both agents remain distinct. Part I reports the sources in their own terms. Part II sets his words
beside them, marked `[mine]`. The last section collects definitions and theorems in a form that
can be lifted into a specification, each with its hypotheses and source, also marked `[mine]`.

Marks. No mark: read in full by me (the passage cited, or the whole source where the table says
so). `[partial]`: I read the named sections and not the rest. `[secondary]`: known only through
another source named beside it. `[reconstructed]`: the PDF text extraction dropped the mathematical
symbols, and the formula is written from my knowledge of the paper; it was not checked against a
readable copy in this pass. `[mine]`: my setting-beside or my formalisation.

All downloads sit in `/private/tmp/claude-501/-Users-will-Developer-obelisk-v3/032cd83c-539a-41ea-96ac-75eff00f78d4/scratchpad/c2dl/`.

## Read in full

| Key | Source | URL read | What was read |
|---|---|---|---|
| AADFP | Angluin, Aspnes, Diamadi, Fischer, Peralta, "Computation in networks of passively mobile finite-state sensors", *Distributed Computing* 18(4), 2006 (author manuscript dated 17 Oct 2005) | https://www.cs.yale.edu/homes/aspnes/papers/podc04passive-dc.pdf | §1, §2, §3 in full (3.1 to 3.6), §4.4, §5 opening and Theorem 16 statement, §6 and 6.1 (Theorems 22, 24, 25, 26 statements and the leader-election timing argument), §7, §8. `[partial]`: not the proofs of §4.1 to 4.3 or of Theorem 16, not §6.2 |
| AAER | Angluin, Aspnes, Eisenstat, Ruppert, "The computational power of population protocols", *Distributed Computing* 20 (2007) | https://arxiv.org/pdf/cs/0608084 | Abstract, §1, §3 opening, §4, §5.1, §5.5, §5.6, §7 with Figure 2, Theorem 1 and Theorem 6 statements. `[partial]`: not the semilinearity proof (§10 to §13) or the one-way proofs |
| AR | Aspnes and Ruppert, "An introduction to population protocols" (book chapter, 2009; Yale copy) | https://www.cs.yale.edu/homes/aspnes/papers/minema-survey.pdf | Whole chapter, §1.1 to §1.11 |
| DS | Doty and Soloveichik, "Stable leader election in population protocols requires linear time", *Distributed Computing* 31 (2018) | https://arxiv.org/pdf/1502.04246 | Abstract, §1 (model, main result, composition, open questions), §2.1, §2.2, §3.1, §3.2 statements (Definitions 3.1 to 3.7, Theorems 3.4 and 3.8). `[partial]`: not the proofs (§4 onward) |
| AAEGR | Alistarh, Aspnes, Eisenstat, Gelashvili, Rivest, "Time-space trade-offs in population protocols", SODA 2017 | https://arxiv.org/pdf/1602.08032 | Abstract, §1 opening, Theorem 3.1 statement and the bottleneck lemmas around it. `[partial]` |
| BGPS | Boyd, Ghosh, Prabhakar, Shah, "Randomized gossip algorithms", *IEEE Trans. Inf. Theory* 52(6), 2006 | https://web.stanford.edu/~boyd/papers/pdf/gossip.pdf | §I (A to C), §II, §III opening, §V opening. Text read in full for those sections, but the extraction dropped most mathematical symbols: formulas below are `[reconstructed]` |
| SW | Swart, *A Course in Interacting Particle Systems* (pre-publication version, Cambridge UP) | https://arxiv.org/pdf/1703.10007 | §1.2 (voter model), §6.7 (invariant laws of the voter model, Theorem 6.26 with proof). `[partial]` |
| LPW | Levin, Peres, Wilmer, *Markov Chains and Mixing Times*, 2nd ed. (free PDF) | https://pages.uoregon.edu/dlevin/MARKOV/mcmt2e.pdf | §1.3 definitions of irreducible and aperiodic, Lemma 1.6, Prop. 1.7; §1.5 Prop. 1.14 and Cor. 1.17; §1.7 (essential, inessential, absorbing, Lemmas 1.25, 1.26); §4.1, §4.3 Theorem 4.9, §4.5 mixing time; §5.2 Theorem 5.4 and Cor. 5.5; §12.2 definitions and Theorems 12.4, 12.5; Example 22.3 (noisy voter model). `[partial]` |
| SCWB | Soloveichik, Cook, Winfree, Bruck, "Computation with finite stochastic chemical reaction networks", *Natural Computing* 7 (2008); Caltech technical report copy | http://www.dna.caltech.edu/Papers/sCRN_computation_TR2007.pdf | Abstract, §1 opening, §2 model (propensities, kinetics), Theorem 3.1, Theorem 4.1, Theorem 4.2 with the argument after it. `[partial]` |
| BCCGK | Bournez, Chassaing, Cohen, Gerin, Koegler, "On the convergence of population protocols when population goes to infinity" (2009) | https://arxiv.org/pdf/0907.3118v1 | §1 to §6. `[partial]`: not §7 to §10 |
| GOSS | Goldwasser, Ostrovsky, Scafuro, Sealfon, "Population stability: regulating size in the presence of an adversary", PODC 2018 | https://arxiv.org/pdf/1803.02540v1 | Abstract, §1, §1.1, §1.2 (Theorem 1 statement). `[partial]`: not the protocol or analysis |
| DE | Doty and Eftekhari, "Dynamic size counting in population protocols" (2022) | https://arxiv.org/pdf/2202.12864v1 | Abstract, §1, §1.1, §3 opening, Definitions 1 and 2, Observations 3.3 and 3.4 with proofs, Lemmas 3.5 and 3.6. `[partial]` |
| CFL | Castellano, Fortunato, Loreto, "Statistical physics of social dynamics", *Rev. Mod. Phys.* 81 (2009) | https://arxiv.org/pdf/0710.3256v2 | §III.B.1 (voter model on lattices), §III.F (bounded confidence, Deffuant model), §IV.A (Axelrod model), §IV.B (variants, cultural drift). `[partial]` |
| DGMRSS | Díaz, Goldberg, Mertzios, Richerby, Serna, Spirakis, "Approximating fixation probabilities in the generalized Moran process", *Algorithmica* (2014) | https://arxiv.org/pdf/1111.3321 | Abstract, introduction, notation, §2 to Corollary 3, statements of Theorem 11 and Corollary 12. `[partial]` |
| FR-IV | Frank, "Natural selection. IV. The Price equation", *J. Evol. Biol.* 25 (2012) | https://arxiv.org/pdf/1204.1515 | The "Definitions" and both "Derivation" subsections, and the start of "Dynamics". (G1 read more of this paper; I re-read only the derivation.) |

## Part I. What the sources say

### 1. Population protocols: the model (AADFP, AR)

**State space.** A protocol is "finite input and output alphabets X and Y, a finite set of states Q,
an input function I : X → Q ..., an output function O : Q → Y ..., and a transition function δ : Q ×
Q → Q × Q on pairs of states" (AADFP §3.1). A population is "a set A of n agents together with an
irreflexive relation E ⊆ A × A that we interpret as the directed edges of an interaction graph"
(AADFP §3.1). A configuration is "a mapping C : A → Q" (AADFP §3.1). On the complete graph agents in
the same state are interchangeable, so "each configuration could also be viewed as an unordered
multiset of states" (AR §1.2), i.e. a vector in N^Q.

**Transition.** C goes to C' via encounter e = (u, v) iff C'(u) = δ1(C(u), C(v)), C'(v) = δ2(C(u),
C(v)), and C'(w) = C(w) for every other agent w (AADFP §3.1). The two roles are asymmetric: "one
acting as initiator and the other as responder" (AADFP §2), and "symmetry-breaking therefore does
not arise as a problem within the model" (AADFP §3.1). Both agents stay in the population; the
model never merges or removes agents.

**Nondeterministic δ.** The survey writes δ as a relation: "δ ⊆ Q4, a transition relation that
describes how pairs of agents can interact" (AR §1.2). "If there is only one possible transition
(q1, q2) → (q'1, q'2) for each pair (q1, q2), then the protocol is deterministic" (AR §1.2). On
whether nondeterminism adds power: "it is not a crucial assumption: using a bit of additional
machinery, agents can simulate a nondeterministic transition function by exploiting the
nondeterminism of the interaction schedule" (AR §1.2). A null transition is the default: "there is
a null transition (q1, q2) → (q1, q2) if no others are specified" (AR §1.2).

**Scheduler and fairness.** "An infinite execution is fair if for every possible transition C →
C', if C occurs infinitely often in the execution, then C' occurs infinitely often" (AADFP §3.1).
The authors' footnote: this is "not equivalent to the intuitive notion of fairness ... that every
permitted encounter between agents takes place infinitely often" (AADFP §3.1, fn 2). The survey's
gloss: "anything that always has the potential to occur eventually does" (AR §1.2). The two
conditions are "incomparable, since there can be fair executions in which two agents never meet"
(AR §1.2).

**Lemma 1 (AADFP §3.1).** Hypothesis: Ξ is a computation (infinite fair execution) of a protocol in
a population. Conclusion: the set F of configurations occurring infinitely often induces "a final
strongly connected component" of the transition graph, "and every element of F is final." A
component is final "iff no edge leads from a node in the component to a node outside" (AADFP §3.1).

**Output and stability.** "A configuration C is said to be output-stable if yC' = yC for all C'
reachable from C. Note that we do not require that C' = C, only that the output be the same"
(AADFP §3.2). Convergence is a global property: "individual agents in general do not know when
convergence has been reached" (AADFP §3.2). A protocol stably computes a predicate if "every
computation of A converges to an output in which all agents have the same output value 0 or 1"
(AADFP §3.4). In the general framework of AAER, "A protocol is well-specified if, for all initial
configurations c0 ∈ I(Pop(Σ)), there exists a b such that all fair executions c0, c1, . . .
converge with output b" (AAER §4).

**Anonymity.** "Theorem 2 Every predicate on X that is stably computable by a population protocol
running in standard population Pn is invariant under agent renaming" (AADFP §3.5). The survey: "the
agents are not equipped with unique identifiers and all agents are treated in the same way by the
transition relation" (AR §1.2).

**Output conventions.** Theorem 5 (AADFP §3.6): on the complete interaction graph, a predicate is
stably computable under the all-agents output convention iff it is stably computable under the
zero/non-zero convention. The proof runs a leader-election subprotocol in parallel.

### 2. What is computable (AADFP, AAER, AR)

- **Theorem 12 (AADFP §4.3).** "Any Presburger-definable predicate on non-negative integers is
  stably computable" in the standard populations (statement read; proof not read).
- **Theorem 15 (AADFP §4.4).** "All predicates stably computable in the model with all pairs
  enabled are in the class NL."
- **Semilinearity (AAER).** "We prove that all predicates stably computable in this model (and
  certain generalizations of it) are semilinear, answering a central open question" (AAER
  abstract). The survey's statement: "Theorem 1 ([3, 6, 8]). A predicate is computable in the
  basic population protocol model if and only if it is semilinear" (AR §1.3). A semilinear set is
  "a finite union of linear sets of the form {b+k1a1+k2a2+· · ·+kmam | k1, . . . , km ∈ N}" (AR §1.3).
- **Hypothesis that carries the upper bound.** The semilinearity theorem "applies to stable
  computation in other models that have the property that a partitioned subpopulation can still
  run on its own (in the sense that agents do not have any mechanism to detect if additional agents
  are present but not interacting)" (AAER §1.1). The Abstract Model requires: if c → c' then "for
  all d ∈ Pop(E), we have c + d → c' + d" (AAER §5.5).
- **Stability, not reachability.** "Mere reachability of a desired final configuration is not
  enough: the reachability sets of population protocols are not in general semilinear" (AAER
  §1.1).
- **One-way variants** (AAER §7, Figure 2): two-way and queued transmission compute SLIN;
  immediate and delayed transmission compute SLIN ∩ coreMOD; immediate observation computes COUNT*;
  delayed observation computes COUNT1. AAER corrects an earlier claim in its conference version
  (§7).
- **Stabilising inputs.** Semilinear predicates remain exactly what is computable "when the inputs
  are not given immediately but stabilize after some finite time" (AR §1.3; AAER §1.1).

Cost of the upper-bound construction: the NL simulation guesses "a polynomial-length sequence of
multiset representations" with "|Q| counters of ⌈log n⌉ bits each" (AADFP §4.4).

### 3. Interaction graphs: who may meet whom (AADFP §5, AR §1.5)

- **Theorem 16 (AADFP §5).** "For any population protocol A, there exists a population protocol
  A' such that for every n, if A stably computes predicate ψ on the standard population Pn, and if
  P' is any population with agents 1,2,. . . ,n and a weakly-connected interaction graph, then A'
  stably computes ψ on P'." The simulator swaps states between neighbours; the survey: "adjacent
  agents can swap states to simulate free movement" (AR §1.5). The construction assumes n ≥ 4 and
  handles n < 4 separately (AADFP §5).
- **Restricted graphs can be stronger.** "a population whose interaction graph is a directed line
  can easily simulate a linear-space Turing machine" (AADFP §5). For bounded-degree graphs, a
  distance-2 colouring yields local identifiers, so "arbitrary properties of bounded-degree graphs
  that can be computed by a Turing machine using linear space can also be computed by population
  protocols" (AR §1.5).
- **Hypothesis.** "Weakly-connected". If the adversary may "divide the agents into isolated groups
  and schedule interactions only between agents that belong to the same group" nothing meaningful
  is computed, which is why fairness is imposed (AR §1.2).

In this literature the interaction graph is fixed on agents, not a relation on states. A
state-dependent restriction on who may *change* whom is expressible as null transitions
(δ(p, q) = (p, q) for incompatible p, q), but the scheduler still picks such pairs.

### 4. Random scheduler, time, and what "stable" means (AADFP §6, AR §1.6, DS, AAEGR)

**Conjugating automata.** "the ordered pair to interact is chosen at random, independently and
uniformly from all ordered pairs corresponding to edges in the interaction graph" (AADFP §6).
"Random pairing is sufficient to guarantee fairness with probability 1" (AADFP §6). The survey
widens this: if an interaction distribution "satisfies certain independence properties and ensures
that every interaction's probability is bounded away from 0, then an execution will be fair with
probability 1" (AR §1.2). It also states: "a population protocol can be modelled as a Markov chain
in a straightforward way" (AR §1.10).

**Theorems with costs (AADFP §6).**
- Coalescing leader election (two leaders meet, one survives) takes Σ_{i=2}^{n} C(n,2)/C(i,2) =
  (n − 1)^2 expected interactions; a unique leader then needs Θ(n^2 log n) interactions to meet
  everyone (AADFP §6, coupon collector).
- **Theorem 22.** For a Presburger-definable ψ there is a conjugating automaton that "computes ψ
  with probability 1, where the population converges to the correct answer in expected total
  number of interactions O(kψ n2 log n)".
- **Theorem 24** (zero test with a timer token waiting for k leader–timer encounters): false zero
  probability is "zero if the timer token is on the same agent as a counter token and Θ(n−k/m)
  otherwise"; expected time O(n^2/m) when m > 0 and O(n^{k+1}) when m = 0.
- **Theorem 25.** A logspace f on unary inputs is computed "with probability of error O(n−c log n)
  in expected time O(nd+2 log n + n2d+c+1)".
- **Theorem 26.** Predicates accepted with probability 1/2 + ε "is contained in P" and are
  computable "by a randomized logspace machine in exponential time".
- Footnote: such protocols "do not terminate with a final answer; they remain capable of resuming
  indefinitely" (AADFP §6, fn 5).

**Faster constructions (AR §1.6, secondary for the cited papers).** Epidemics spread an opcode in
"Θ(n log n) interactions on average and with high probability"; the three-state approximate
majority (x, y, blank: "When an x token meets a y token or vice versa, the second token turns
blank. When an x or y token meets a blank agent, it converts the blank token to its own value")
converges "in O(n log n) interactions with high probability" (AR §1.6). Byzantine agents "can
eventually—after exponential time—drive the protocol to any configuration" in that setting (AR
§1.9.2).

**Time unit.** "parallel time" is the expected number of interactions divided by n: "n
interactions among a population of n agents corresponds to one unit of time" (DS §2.2).

**Convergence versus stabilisation (DS).** "the transition sequence converged at the point when the
count of the leader is the same in every subsequently reached configuration ... the point of
stabilization is when the count of the leader is the same in every subsequently reachable
configuration (whether actually reached in the transition sequence or not)" (DS §1, Open
questions). Stabilisation time "measures the expected time until the probability of changing the
output becomes 0" (DS §1).

**DS definitions and theorems (§3.1, §3.2).**
- Definition 3.1: "A configuration y is stable if, for all y' such that y =⇒ y', y'(ℓ) = y(ℓ)".
- Definition 3.2: a PP stably elects a leader if "for all n ∈ Z+, for all c such that in =⇒ c,
  there exists y with a stable leader such that c =⇒ y". "It is well-known [8] that Definition 3.2
  is equivalent to requiring Pr[in =⇒ Y ] = 1".
- **Theorem 3.4.** "If a PP stably elects a leader in time t(n), then t(n) = Ω(n)." Hypotheses:
  uniform random pairing among n agents, a constant number of states, all agents start in one
  state x.
- **Theorem 3.8.** Hypotheses: Q any set of transitions; I a set of α-dense initial configurations
  (every present state has count ≥ α‖c‖) with an infinite I' ⊆ I such that 2I' ⊆ I; P
  Q-stabilises from I in expected time o(n). Conclusion: "there are infinitely many v ∈ Y such that
  ∀s ∈ bdd(Y ), v(s) = 0."
- Footnote 9: results "hold even if we allow the transition function to be non-symmetric or even
  to be non-deterministic". Footnote 8: the result covers chemical reaction networks too, since
  they "never assume that the count of agents is fixed".
- A terminating leader election (never more than one leader) is impossible: dividing the
  population in half, "each half ... must elect a separate leader" (DS §1).

**Time–space trade-off (AAEGR, partial).** "any protocol solving either of these tasks for n
agents using O(log log n) states must take Ω(n/polylogn) expected time"; "fast, poly-logarithmic
stabilization time can be achieved using O(log2 n) space per node" (AAEGR abstract). Theorem 3.1
holds for "monotonic input-additive" protocols with |Λn| ≤ ½ log log n states. The mechanism is
the f-bottleneck: a transition (r1, r2) → (z1, z2) is an f-bottleneck for c "if c(r1) · c(r2) ≤
f(|c|)" (AAEGR, App. A).

### 5. Randomized gossip: pairwise averaging as a random matrix (BGPS)

**State space.** x(t) ∈ R^n, one real value per node of a connected graph G = (V, E); target the
average x_ave = (1/n) Σ x_i(0) (BGPS §I.A).

**Scheduler.** "Each node has a clock which ticks at the times of a rate 1 Poisson process"; one
tick is one time slot; the ticking node i contacts neighbour j with probability P_ij, and P is
"a stochastic matrix with its largest eigenvalue equal to 1 and all remaining n − 1 eigenvalues
strictly less than 1 in magnitude" (BGPS §I.A; numerals in this quote restored `[reconstructed]`).
"Such a matrix can always be found if the underlying graph is connected and nonbipartite" (BGPS
§I.A).

**Transition.** "At this time, both nodes set their values equal to the average of their current
values" (BGPS §I.A). As a random matrix `[reconstructed]`: x(k) = W(k) x(k − 1), with W(k) =
W_ij := I − (e_i − e_j)(e_i − e_j)^T / 2 with probability P_ij / n.

**Expected matrix `[reconstructed]`.** W̄ = E[W] = I − (1/(2n)) D + (P + P^T)/(2n), where D is
diagonal with D_ii = Σ_j (P_ij + P_ji). Each W(k) is doubly stochastic, so the error y(k) = x(k) −
x_ave·1 "evolves according to the same linear system" and the second moment E[y^T y] contracts
by λ2(E[W^T W]) per step; for these W, W^T W = W, so the rate is λ2(W̄) (BGPS §II.B). The
authors give the exact criterion in terms of E[W ⊗ W] and note they use λ2 instead because it "is
much easier to evaluate" (BGPS §II.B).

**Definition 1 `[reconstructed]`.** ε-averaging time T_ave(ε, P) = sup_{x(0)} inf{ t : Pr(
‖x(t) − x_ave 1‖ / ‖x(0)‖ ≥ ε ) ≤ ε }.

**Theorem 3 `[reconstructed]`.** In clock ticks,
0.5 log ε^{-1} / log λ2(W̄)^{-1} ≤ T_ave(ε, P) ≤ 3 log ε^{-1} / log λ2(W̄)^{-1}.
Words read: "the averaging time of a gossip algorithm depends on the second largest eigenvalue of
a doubly stochastic matrix characterizing the algorithm" (BGPS abstract).

**Design and cost.** "Designing the fastest gossip algorithm corresponds to minimizing this
eigenvalue, which is a semidefinite program (SDP)"; the authors give "a distributed subgradient
method that solves the optimization problem over the network" (BGPS abstract). Averaging time is
tied to "the mixing time of a random walk with transition probabilities derived from the gossip
algorithm" (BGPS abstract; §V, Definition 2 and Lemma 8, symbols lost). On geometric random graphs
"the averaging time of the natural and the optimal averaging algorithms are of the same order"
(BGPS §I).

**Scope note.** The framework "easily extends to the computation of other functions which can be
computed via pairwise operations; e.g., the maximum, minimum, or product functions" (BGPS §I,
fn 2). Both nodes are updated; nodes remain distinct.

### 6. Voter model: one-way copying, consensus and coexistence (SW, CFL, LPW)

**State space and transition.** Configuration x ∈ S^Λ. The voter map vot_ij copies site i's local
state onto site j; "Applying vot_ij to a configuration x has the effect that local state of the
site i is copied onto the site j" (SW §1.2). The nearest-neighbour generator on Z^d is G_vot f(x)
= (1/|N0|) Σ_{(i,j)∈E} [f(vot_ij(x)) − f(x)] (SW (1.5); symbols partly garbled, form as read). In
words: "with rate 1, the organism living at a given site dies, and is replaced by a descendant
chosen with equal probability from its neighbors" (SW §1.2). Discrete-time version on a graph:
"a vertex v is chosen uniformly at random, and a neighbor w of v is chosen uniformly among
neighbors of v ... σ'(v) = σ(w)" (LPW Example 22.3). Only one of the two agents changes.

**Absorption on finite graphs.** "This chain has absorbing states at the all −1 and all +1
configurations" (LPW Example 22.3). "Bulk noise is absent in the model, so the states with all
sites equal (consensus) are absorbing" (CFL §III.B.1). Exit probability: global magnetisation is
conserved, giving P_up(ρ(0)) = ρ(0) "in any dimension" (CFL §III.B.1). Consensus time on finite
lattices (Cox 1989, `[secondary]` via CFL): T_N ∼ N^2 for d = 1, N ln N for d = 2, N for d > 2
(CFL §III.B.1).

**Clustering versus coexistence on Z^d.** "The voter model clusters in dimensions 1 and 2, but not
in dimensions 3 and more" (SW §1.2). **Theorem 6.26 (SW §6.7).** Hypotheses: X a nearest-neighbour
or range-R voter model on Z^d; X0 i.i.d. with intensity p ∈ [0, 1]. Conclusion: P[Xt ∈ ·] ⇒ ν_p as
t → ∞, where ν_p is invariant; if d = 1, 2 then ν_p = (1 − p)δ0 + pδ1; if d ≥ 3 and 0 < p < 1, ν_p
is "concentrated on configurations that are not constant". Proof by duality with coalescing
random walks: "since random walk in dimensions d = 1, 2 is recurrent ... there is a.s. only one
equivalence class" (SW §6.7). Even when clustering, "the origin changes its type infinitely often"
on the infinite lattice (SW §1.2, fn 1).

**Non-absorption by mutation.** "The noisy voter model updates at v by choosing a neighbor and
adopting its value with probability p, and by picking a random value (uniformly from {−1, 1})
with probability 1 − p" (LPW Example 22.3). LPW use it for a monotone grand coupling: "d̄(t) is
again bounded by P{τ > t}, where τ is the coupling time of the extremal states" (LPW Example 22.3).

### 7. Moran process on graphs (DGMRSS; Lieberman, Hauert, Nowak 2005 `[secondary]`)

LHN 2005 could not be read (closed; OpenAlex lists no open copy; the Harvard copies return HTML).
What follows is from DGMRSS, which states the LHN model and proves results about it.

**State space.** "A state of the Moran process is the set of vertices occupied by mutants"; total
fitness W(S) = r|S| + |V \ S| (DGMRSS, Notation).

**Transition.** "at each time step, an individual is chosen at random with probability
proportional to its assigned 'fitness' value. It reproduces, placing a copy of itself on a
neighbouring vertex chosen uniformly at random, replacing the individual that was there"
(DGMRSS abstract). The replaced individual is removed; the pair does not stay two.

**Proved.**
- "for finite undirected graphs and finite strongly connected digraphs, the process terminates
  almost surely, either at fixation or extinction"; on some digraphs "fixation is impossible"
  (DGMRSS introduction).
- LHN observed that for a directed graph with a single source "fG,r = 1/n, independent of the
  fitness of the mutants" (DGMRSS §2, `[secondary]` for LHN).
- **Lemma 1.** For any connected undirected G on n vertices, fG,1 = 1/n (proof by colouring each
  vertex differently and noting exactly one colour takes over).
- **Corollary 2.** fG,r > 1/n for r > 1.
- **Theorem 11 / Corollary 12.** For r = 1 the expected absorption time is at most φ(G)^2 n^4;
  absorption within t/ε steps with probability ≥ 1 − ε. The introduction gives O(n^6) (r = 1),
  O(n^4) (r > 1), O(n^3) (r < 1) steps with high probability.
- **Theorem 13.** "There is an FPRAS for Moran fixation, for r > 1."

**Cost.** Exact fixation probability by Markov chain methods "requires solving a set of 2^n linear
equations, which is not computationally feasible, even numerically" (DGMRSS introduction).

### 8. Markov chain fundamentals (LPW, finite state space throughout)

- **Irreducible.** "A chain P is called irreducible if for any two states x, y ∈ X there exists an
  integer t (possibly depending on x and y) such that P^t(x, y) > 0" (LPW §1.3).
- **Aperiodic.** With T(x) = {t ≥ 1 : P^t(x, x) > 0}, the period is gcd T(x); Lemma 1.6: for
  irreducible P the period is common to all states; "The chain will be called aperiodic if all
  states have period 1" (LPW §1.3).
- **Proposition 1.7.** "If P is aperiodic and irreducible, then there is an integer r0 such that
  P^r(x, y) > 0 for all x, y ∈ X and r ≥ r0."
- **Corollary 1.17.** "Let P be the transition matrix of an irreducible Markov chain. There exists
  a unique probability distribution π satisfying π = πP."
- **Essential, absorbing (§1.7).** "A state x ∈ X is called essential if for all y such that x → y
  it is also true that y → x." "If [x] = {x} and x is essential, then the chain never leaves x
  once it first visits x; such states are called absorbing." Lemma 1.25: essential states lead
  only to essential states. **Lemma 1.26.** "Every finite chain has at least one essential class."
- **Theorem 4.9 (Convergence Theorem).** "Suppose that P is irreducible and aperiodic, with
  stationary distribution π. Then there exist constants α ∈ (0, 1) and C > 0 such that max_x
  ‖P^t(x, ·) − π‖_TV ≤ Cα^t."
- **Mixing time (§4.5).** d(t) = max_x ‖P^t(x, ·) − π‖_TV; "tmix(ε) := min{t : d(t) ≤ ε} and
  tmix := tmix(1/4)."
- **Theorem 5.4 (coupling).** For a coupling that runs together after meeting, with τ_couple :=
  min{t : Xs = Ys for all s ≥ t}: ‖P^t(x, ·) − P^t(y, ·)‖_TV ≤ P_{x,y}{τ_couple > t}.
  **Corollary 5.5:** d(t) ≤ max_{x,y} P_{x,y}{τ_couple > t}, "and therefore tmix ≤ 4 max_{x,y}
  E_{x,y}(τ_couple)."
- **Spectral (§12.2).** For reversible P with eigenvalues 1 = λ1 > λ2 ≥ ... ≥ λ_|X| ≥ −1,
  spectral gap γ = 1 − λ2, absolute spectral gap γ* = 1 − max{|λ| : λ ≠ 1}, relaxation time t_rel
  = 1/γ*. **Theorem 12.4** (reversible, irreducible; π_min = min π(x)): t_mix(ε) ≤ ⌈t_rel
  log(1/(ε π_min))⌉. **Theorem 12.5** (irreducible, aperiodic; λ ≠ 1 an eigenvalue): t_mix(ε) ≥
  (1/(1 − |λ|) − 1) log(1/(2ε)).

The population-protocol "final strongly connected component" (AADFP §3.1) is, for a chain whose
edges are the transitions with positive probability, an essential communicating class in LPW's
sense (both are defined from the directed graph of possible steps; LPW: "the classification of a
state as essential depends only on the directed graph", §1.7).

### 9. Chemical reaction networks: the continuous-time version (SCWB; DS; AAER)

**Model.** A reaction has reactant and product stoichiometry and a rate constant k; state z ∈ N^p
counts molecules. Propensities: unimolecular ρ(z, α) = k #zXi; bimolecular Xi + Xj with i ≠ j,
ρ = (k/v) #zXi #zXj; 2Xi, ρ = (k/v) #zXi(#zXi − 1)/2 (SCWB §2; the /v and /2 factors are
`[reconstructed]` where extraction lost them). Kinetics: "the time until the next reaction occurs
is an exponential random variable with rate Σ_{α∈C} ρ(z, α). The probability that next reaction
will be a particular α_next is ρ(z, α_next)/Σ ρ(z, α)" (SCWB §2). "We follow Gillespie and others
and allow unary and bimolecular reactions only" (SCWB §2).

**Relation to population protocols.** A population protocol transition r1, r2 → p1, p2 is a
bimolecular reaction that conserves count; AAER cite pairwise models used "to justify the Chemical
Master Equation [Gil92]" (AAER §1). DS state their bound for "any CRN that obeys Theorem 4.3" (DS
fn 8).

**Theorems (SCWB).**
- **Theorem 3.1.** For any register machine, any δ > 0, any input and any bound t on steps, there
  is an initial amount of an accuracy species allowing simulation "with cumulative error
  probability at most δ in expected time O(vt^2/(kδ))" (exponent and fraction `[reconstructed]`).
- **Theorem 4.1.** Turing-universal simulation with cumulative error at most δ "over an unbounded
  number of steps and allowing unbounded space usage", in a 12th-order polynomial time when the
  volume grows with molecular count.
- **Theorem 4.2.** "For any SCRN, given two states x and y, the question of whether any state y' ≥
  y is reachable from x is decidable." From this, error-free Turing-universal computation is
  impossible when the head state is read from presence, absence or thresholds of species: "the
  system can never be sure it has detected all the molecules present" (SCWB §4).

### 10. Large populations: ODE and diffusion limits (BCCGK)

BCCGK take uniform random pairing and let n → ∞, with outputs read as proportions. Example: Q =
{+, −}, rules "++ → −−", other pairs → "++" (as extracted; the rule set is (+,+) → (−,−) and
(+,−),(−,+),(−,−) → (+,+), `[reconstructed]` from their transition probabilities). The proportion
p(k) of + is an irreducible Markov chain on {1/n, ..., 1}; its stationary mean is rational for
each n, yet "when n goes to infinity, the mean value of p(k) converges to the irrational number
√2/2" (BCCGK §4). Classically, "this protocol does not stably compute anything" (BCCGK §4).

**Theorem 2 (BCCGK §5, from Ethier–Kurtz via Durrett).** Hypotheses: for each n a homogeneous
Markov chain Y^(n) on R^d with kernel π^(n); drift b^(n)(x) = n E_x[Y1 − x] and covariance a^(n)(x)
converge uniformly on compacts to continuous b, a; third moments bounded; jump-size condition
n π^(n)(x, B(x, ε)^c) → 0; the SDE dX = b(X)dt + σ(X)dB with σσ* = a has a unique weak solution.
Conclusion: the time-rescaled interpolation X^(n) converges in law to that diffusion. They use it
to prove the ODE limit, and claim (§7, not read) that "the study of such protocols reduces to the
study of differential systems" (BCCGK §1).

### 11. Open populations: agents arriving and leaving (AR, AADFP, GOSS, DE)

- AADFP list it as open: "What happens if the rules are nondeterministic, or specify interactions
  of larger groups, or allow the interaction to increase or decrease the population?" (AADFP §8).
- **Markov population processes** (AR §1.10): "instead of pairwise interactions, a step in the
  process can be either the birth or death of an agent (in some particular state), or the
  spontaneous change of an agent from one state to another."
- **Crash failures** (AR §1.9.1, `[secondary]` for Delporte-Gallet et al.): to tolerate f crashes
  "there must be a precondition that says the removal of f of the input values cannot change the
  output value". Transformation: Θ(f) replicated groups, majority over at least f + 1 of 2f + 1.
- **GOSS.** Agents can "replicate and self-destruct"; an adversary may "delete agents chosen
  arbitrarily and (2) insert additional agents with arbitrary initial state" at a bounded rate;
  the goal is "perpetually to maintain a population whose size is within a constant factor of the
  target size N" (GOSS abstract). Scheduler: synchronous rounds, "at least a γ fraction of agents
  participates in pairwise interactions, again scheduled uniformly at random" (GOSS §1.1).
  **Theorem 1.** For positive constants α, γ, ε there is a protocol with three-bit messages and
  polylog(N) states such that if the adversary inserts or deletes at most K = O(N^{1/4−ε}) agents
  per round, then "with all but negligible probability the population will remain between (1 −
  α)N and (1 + α)N for any polynomial number of rounds" (GOSS §1.1). Mechanism: "population size
  is encoded in the variance of the distribution of colors" (GOSS abstract). Failure mode noted by
  the authors: an adversary that observes all states defeats leader-based methods, since it "can
  simply wait for a leader to be chosen and then delete it" (GOSS §1.2); an inserted agent running
  a malicious program that "replicate[s] itself at every opportunity" makes the problem
  impossible without a removal capability (GOSS §1.2).
- **DE: convergence when agents keep arriving or leaving.** New agents enter in the fixed state s.
  **Definition 1:** a protocol solves dynamic size counting with accuracy δ if, when the size
  changes from n_prev to n_next, it reaches a configuration in L(n, δ, t_h) w.h.p.; the time to do
  so is "the convergence time", and the time it stays correct is "the holding time".
  **Observation 3.3:** if the adversary only adds agents, there is a protocol with O(log n)
  convergence time and "infinite holding time". **Observation 3.4:** "Suppose the adversary in the
  dynamic size counting problem will remove agents exactly once. Then any protocol solving the
  problem has finite holding time." Reason: after stabilisation, "no sequence of transitions can
  alter the value, including transitions occurring only among any subpopulation of size n'".
  **Lemma 3.6:** dynamic size counting is solvable with (t_c, t_h) iff the loosely-stabilising
  version (fixed size, adversarial initial states) is. Loosely stabilising: from any start, reach
  a correct configuration in t_c and "stay in the correct configuration for additional th(n)
  time"; "subsequent interactions can move the agents to an incorrect configuration" (DE §3).
  Measured cost of their protocol: expected convergence O(log n + log M), expected polynomial
  holding time, O(log^2 s + (log log n)^2) bits (DE abstract).

### 12. Who meets whom set by a relation between states (CFL)

The population-protocol literature restricts meetings by a graph on agents. The opinion-dynamics
literature has models where whether a met pair interacts depends on their states.

**Deffuant bounded confidence (CFL §III.F.2).** State x_i ∈ [0, 1]. "at each time step, a randomly
selected agent discusses with one of its neighbors on the social graph, also chosen at random."
Transition: if |x_i − x_j| ≥ ε, "nothing happens"; if |x_i − x_j| < ε, x_i ← x_i + μ(x_j − x_i)
and x_j ← x_j + μ(x_i − x_j), μ ∈ [0, 1/2]. Both agents change and stay two. Invariant: "the
global average opinion (1/2) of the population is an invariant of Deffuant dynamics." Results:
on complete graphs, lattices, random and scale-free networks, "for ε > εc = 1/2, all agents share
the same opinion 1/2"; Monte Carlo gives a number of final clusters "approximated by the
expression 1/(2ε)" (CFL §III.F.2). "Most results on Deffuant dynamics are derived through
numerical simulations, as the model is not analytically solvable" (CFL §III.F.2). Figure 6 set-up:
500 agents, fully mixed, ε = 0.25, two final factions.

**Axelrod model (CFL §IV.A).** State: F features each with q traits. A site i and a neighbour j are
picked; overlap ω_ij = (1/F) Σ_f δ(σ_f(i), σ_f(j)); "With probability ω_ij the interaction takes
place: one of the features for which traits are different ... is selected and the trait of the
neighbor is set equal to σ_f(i)." Interaction "becomes impossible when no trait is the same." On
any finite system the dynamics "leads unavoidably to one of the many absorbing states": the q^F
ordered states, or "frozen states with coexistence of different cultural regions". Which class is
reached depends on q; on regular lattices there is a transition at q_c depending on F (Figure 9:
F = 10, L = 50, 100, 150). Counter-effect: "the change of a trait in an individual can make it
more dissimilar with respect to his other neighbors" (CFL §IV.A). Mostly numerical; "Analytical
approaches are just a few" (CFL §IV.A).

**Cultural drift as mutation (CFL §IV.B; Klemm et al. 2003 `[secondary]`).** Spontaneous trait
changes at rate r cause "a noise-induced order-disorder transition, practically independent of the
value of the parameter q"; threshold r_c T(N) = O(1) with T = N ln N in d = 2, N^2 in d = 1;
"no matter how small the rate of cultural drift is, in the thermodynamic limit the system remains
always disordered for any q." A threshold variant (no interaction below overlap θ) gives "no
qualitative change" (De Sanctis and Galla 2007, `[secondary]`).

### 13. The Price equation (FR-IV; Price 1970 not read)

**Set-up (FR-IV, "Definitions").** q_i: frequency of type i in the ancestral set. q'_i: "the
fraction of the descendant population that is derived from members of the ancestral population
that have the label i". "One can have partial assignments, such that a descendant entity derives
from more than one ancestor, in which case each ancestor gets a fractional assignment of the
descendant." Fitness: q'_i = q_i (w_i / w̄), w̄ = Σ q_i w_i. z_i any measurement; z'_i "the average
measurement of the property associated with z among the descendants derived from ancestors with
index i". z̄ = Σ q_i z_i, z̄' = Σ q'_i z'_i.

**Equation (1).** Δz̄ = Σ (Δq_i) z_i + Σ q'_i (Δz_i). The first term is "the part caused by
selection"; the second "encompasses everything beyond selection" (FR-IV, Derivation).
**Equation (2).** w̄ Δz̄ = Cov(w, z) + E(wΔz).

**Hypotheses.** Only the set mapping. "The equation is exact and must apply to every evolutionary
system that can be expressed as two sets with certain ancestor-descendant or mapping relations"
(FR-IV). "there is no reason to assume that descendants should be like ancestors" (FR-IV). One
step only: "Three factors express one iteration of dynamical change: initial state, rules of
change, and next state" (FR-IV, Dynamics).

### 14. Failure modes reported across the sources

- Fair-but-adversarial schedules can delay output arbitrarily: the scheduler may run "only
  interactions between agents 1 and 2 ... for millions of years" (AR §1.2).
- Agents cannot detect convergence in general (AADFP §3.2; AR §1.2, Example 3).
- Leader-based protocols "would not survive the failure of a single agent" (AADFP §8).
- Coalescing leader election "cannot create a new leader if the initial population contains none"
  (AR §1.7).
- "no non-trivial predicate can be computed by a population protocol in a way that tolerates even
  one Byzantine agent" (AR §1.9.2, `[secondary]` for Guerraoui–Ruppert).
- Fast protocols "will generally not recover from erroneous configurations ... in which the phase
  clock is corrupted" (AR §1.11).
- Sublinear-time stable leader election impossible with O(1) states (DS); O(log log n) states
  force near-linear time (AAEGR).
- Finite voter, Moran and Axelrod chains absorb; noise or drift removes absorption (LPW Ex. 22.3;
  CFL §IV.B).
- Any removal of agents forces finite holding time (DE Observation 3.4).

## Part II. Beside his words

His sentences are quoted from `obelisk-v4/README.md` lines 24 to 156, dates as given there.

> "importantly i want this to be treated like a markov process" (2026-11-27 UTC). Asked whether one
> meeting of two expressions is one step, with what each expresses afterward depending only on that
> juxtaposition: "yes" (2026-11-27 UTC).

- `[mine]` In AADFP §3.1 one step is C → C' via an encounter (u, v), with only u and v changing.
  Under uniform random pairing the survey says the system "can be modelled as a Markov chain in a
  straightforward way" (AR §1.10). In BGPS one step is a random matrix W(k), i.i.d. across steps.
- `[mine]` Two Markov properties appear in these sources. One is per meeting: δ depends only on
  the two states. The other is for the whole configuration: the next configuration depends only on
  the present one, which also needs the scheduler's choice of pair to depend only on the present
  configuration (uniform pairing in AADFP §6; overlap-weighted pairing in Axelrod, CFL §IV.A).
- `[mine]` LPW's theorems (Cor. 1.17, Thm 4.9, Thm 5.4, Thms 12.4, 12.5) are stated for the
  configuration chain, with irreducibility and aperiodicity as hypotheses.

> "Yes I would say that they always stay two. Which is not to say that each individual expression
> doesn't mutate and evolve" (2026-11-27 UTC).

- `[mine]` In population protocols, gossip, Deffuant and Axelrod, the agent set is unchanged by an
  interaction and both members can change (one-way variants change only one: AAER §5; voter maps,
  SW §1.2). In the Moran process the replaced individual is removed (DGMRSS abstract).
- `[mine]` AADFP §8 asks what happens if rules "allow the interaction to increase or decrease the
  population"; the population-protocol theorems in §1 to §4 above assume it does not.

> What crosses between two expressions carries no mark of where it came from; the one that
> receives it holds it as its own. ... "this is crucial. yes." (2026-11-27 UTC)

- `[mine]` Anonymity in AADFP: agents have no identifiers and "update their states based strictly
  on the pair of their current states and on the role each plays" (AADFP §2); Theorem 2 (AADFP
  §3.5) then forces invariance under renaming. Survey: "there is not even room in the state of an
  agent to store a unique identifier" (AR §1.2).
- `[mine]` In the delayed observation model, "there is no way to distinguish between a sequence of
  observations of several agents with the same input and a sequence of observations of a single
  agent" (AR §1.4).
- `[mine]` Community protocols add identifiers that can only be compared for equality, and the
  power rises to symmetric predicates in nondeterministic O(n log n) space (AR §1.8.1, Theorem 2).

> Two expressions meet when they share at least one tag ("yes, share at least one", 2026-11-27 UTC).

- `[mine]` Population protocols restrict meetings by a fixed graph on agents (AADFP §3.1) and show
  the complete graph is the weakest connected case (Theorem 16). A relation on states appears only
  as null transitions.
- `[mine]` Axelrod: the pair interacts with probability equal to the fraction of shared features
  and "becomes impossible when no trait is the same" (CFL §IV.A). Deffuant: the pair interacts only
  when states are within ε (CFL §III.F.2). In both, finite systems reach frozen multi-cluster
  absorbing states in some parameter ranges.
- `[mine]` Theorem 16's hypothesis is weak connectivity. A state-dependent meeting relation makes
  the effective graph change with the configuration; none of the sources read proves a Theorem-16
  analogue for that case.

> "the rule is that nothing moves without at least one change in tag configuration" (turn 27).

- `[mine]` DS Definition 3.5: a configuration is Q-stable if no transition in Q is applicable in
  any reachable configuration. AADFP §8 notes counting only "interactions in which at least one
  state changes" as a resource measure that "can be finite even in the stable computation model".

> "expressions don't impose their adjudication on other expressions." (T01)

- `[mine]` AR §1.1: "Agents have little control over which other agents they interact with"; outputs are read
  per agent, and the all-agents convention requires agreement (AADFP §3.4). AR §1.11 lists problems
  where "Agents may need to produce different outputs" and says characterising them "is open".

> "I really love the idea being prediction of something else, something that is unbeknownst to
> either expression, and both expressions must predict the thing on their own terms. This makes each
> simulation gradable so to speak" (2026-11-27 UTC).

- `[mine]` In population protocols correctness is judged against a predicate of the initial
  inputs that no agent holds (AADFP §3.2). In BGPS the target x_ave is a global quantity no node
  sees. In the Price equation the decomposition is relative to an assigned measure z and a
  fitness w (FR-IV).

> "Just presume that there is a source of determinism that sits in a superposition in and outside
> the system. In via the new LLM sessions which introduce new expressions. Out in the sense that the
> system itself evolves naturally. In via a targeted type of product ..." (2026-11-27 UTC).

- `[mine]` Arrivals: DE let new agents enter in a fixed state and show any removal forces finite
  holding time (Observation 3.4) while additions alone permit infinite holding time (Observation
  3.3). GOSS bound the arrival/removal rate (K = O(N^{1/4−ε})) and keep size within (1 ± α)N.
- `[mine]` Inputs that change before settling still yield exactly the semilinear predicates (AR
  §1.3; AAER §1.1).
- `[mine]` Non-absorption: noisy voter (LPW Ex. 22.3) and cultural drift (CFL §IV.B) add a
  per-agent random change; Markov population processes add births and deaths (AR §1.10).

> "these are just instances of [expression] v [expression] simulations. there is no conflict. there
> is no 'resolution'. there is only evolutionary game theoretical simulations." (2026-11-27 UTC)

- `[mine]` FR-IV: the Price equation separates "the part caused by selection" from "everything
  beyond selection" over one step between two sets, with no reference to contests. Fractional
  ancestry is allowed: "each ancestor gets a fractional assignment of the descendant".

## Formal pieces for the specification `[mine]`

Each item states the source's definition or theorem in a uniform notation, with every hypothesis.
None of it is a proposal for his system.

**Notation.** Finite state set Q. Agent set A_t (may change with t only where stated). Configuration
C_t : A_t → Q, or its count vector c_t ∈ N^Q.

**D1. Pairwise transition (AADFP §3.1; AR §1.2).** Deterministic: δ : Q × Q → Q × Q. Relation: δ ⊆
Q^4 with a null transition by default. Stochastic kernel (the general form covering both, as in DE
§1's "relation that can associate multiple outputs" and the probabilistic readings in AR §1.2):
K : Q × Q → Δ(Q × Q). One step via encounter (u, v): sample (q'_u, q'_v) ~ K(C(u), C(v)); set
C'(u) = q'_u, C'(v) = q'_v, C'(w) = C(w) otherwise.

**D2. Scheduler.** (a) Adversarial with global fairness: for every transition C → C', if C occurs
infinitely often then C' does (AADFP §3.1). (b) Uniform random ordered pair from the edges E
(AADFP §6). (c) Poisson clocks, node i picks j with P_ij (BGPS §I.A). (d) State-dependent: pick a
pair, then interact with probability g(C(u), C(v)); Axelrod uses g = overlap fraction, Deffuant
uses g = 1[|x_u − x_v| < ε] (CFL §III.F.2, §IV.A).

**D3. Configuration chain.** Under D1 (kernel) and D2 (b), (c) or (d), (C_t) is a time-homogeneous
Markov chain on configurations; on the complete graph it reduces to a chain on N^Q with the
population size conserved (AR §1.2, §1.10; DS §2.1).

**D4. Output-stable configuration (AADFP §3.2; AAER §4).** C is output-stable if every C'
reachable from C has the same output assignment. A fair execution converges if it reaches an
output-stable configuration.

**D5. Q-stable (DS Def. 3.5).** For a set of transitions Q, y is Q-stable if no transition in Q is
applicable in any configuration reachable from y.

**D6. Convergence time versus stabilisation time (DS §1).** Convergence: first time after which
the output is constant along the realised path. Stabilisation: first time at which the output is
constant along every reachable path. Stabilisation time ≥ convergence time.

**D7. Loosely stabilising (DE §3).** From any initial configuration, reach a correct configuration
within t_c and stay correct for a further t_h; later departures from correctness are allowed.

**D8. Holding time under arrivals and departures (DE Def. 1).** After a change n_prev → n_next,
convergence time to a correct set and holding time in it.

**D9. Essential class (LPW §1.7) = final SCC (AADFP §3.1).** x essential iff every y reachable from
x reaches back to x. Absorbing: essential singleton class.

**T1. Infinitely-often set is a final SCC (AADFP Lemma 1).** Hypotheses: a fair infinite execution
on a finite configuration graph. Conclusion: configurations seen infinitely often form a final
strongly connected component.

**T2. Stable computability on complete graphs = semilinear (AAER; AR Thm 1).** Hypotheses: finite
Q independent of n; two-way deterministic or relational δ; complete interaction graph; global
fairness; input fixed at start or stabilising after finite time; the additivity property c → c'
⇒ c + d → c' + d.

**T3. Complete graph is weakest (AADFP Thm 16).** Hypothesis: interaction graph weakly connected,
n ≥ 4 (smaller n handled separately). Conclusion: any predicate stably computable on the complete
graph is stably computable on that graph.

**T4. Random pairing yields fairness a.s. (AADFP §6; AR §1.2).** Hypothesis: every possible
interaction has probability bounded away from 0, with independence across steps. Conclusion:
executions are fair with probability 1, so stable computations are correct with probability 1.

**T5. Presburger predicates in O(n^2 log n) interactions (AADFP Thm 22).** Hypotheses: complete
graph, uniform random ordered pairs, ψ Presburger-definable. Conclusion: expected interactions to
convergence O(k_ψ n^2 log n).

**T6. Stable leader election needs Ω(n) parallel time (DS Thm 3.4, Thm 3.8).** Hypotheses: uniform
random pairing; constant number of states; uniform initial state (or α-dense initial
configurations closed under doubling on an infinite subset); stabilisation, not convergence.
Holds for nondeterministic δ (DS fn 9).

**T7. Gossip averaging time (BGPS Thm 3) `[reconstructed]`.** Hypotheses: connected non-bipartite
graph; P stochastic with |λ_i| < 1 for i ≥ 2; asynchronous Poisson clocks; pairwise averaging
W_ij = I − (e_i − e_j)(e_i − e_j)^T/2. Conclusion: T_ave(ε) = Θ(log ε^{-1} / log λ2(W̄)^{-1}) with
constants 0.5 and 3.

**T8. Unique stationary distribution (LPW Cor. 1.17).** Hypothesis: finite irreducible P.

**T9. Convergence theorem (LPW Thm 4.9).** Hypotheses: finite, irreducible, aperiodic.
Conclusion: geometric convergence in total variation from every start.

**T10. Coupling bound (LPW Thm 5.4, Cor. 5.5).** Hypothesis: a coupling of two copies that stays
together after meeting. Conclusion: d(t) ≤ max P{τ_couple > t}; t_mix ≤ 4 max E τ_couple.

**T11. Spectral bounds (LPW Thms 12.4, 12.5).** Upper: reversible, irreducible; t_mix(ε) ≤
⌈t_rel log(1/(ε π_min))⌉. Lower: irreducible, aperiodic; t_mix(ε) ≥ (t_rel − 1) log(1/(2ε)) for
the eigenvalue attaining γ*.

**T12. Every finite chain has an essential class (LPW Lemma 1.26).** If the only essential classes
are absorbing singletons (voter consensus, Moran fixation/extinction, Axelrod frozen states), the
chain's long-run behaviour is concentrated on them; with per-agent noise of positive probability
to every state (noisy voter, cultural drift), every configuration can reach every other, and T8,
T9 apply.

**T13. Voter model on Z^d (SW Thm 6.26).** Hypotheses: nearest-neighbour or range-R voter model,
i.i.d. initial law with density p. Conclusion: limit law ν_p; consensus mixture for d ≤ 2;
non-constant configurations for d ≥ 3 and 0 < p < 1. Finite systems absorb with P_up = ρ(0) (CFL
§III.B.1).

**T14. Neutral Moran fixation (DGMRSS Lemma 1).** Hypotheses: connected undirected graph, r = 1.
Conclusion: fixation probability 1/n, independent of the graph.

**T15. Error-free universality impossible in stochastic CRNs (SCWB Thm 4.2 and argument).**
Hypothesis: the computing state is read from presence, absence or thresholds of species counts.
Conclusion: coverability is decidable, so no SCRN simulates every Turing machine with error 0;
error δ > 0 is achievable (Thm 4.1).

**T16. Removal forces finite holding time (DE Obs. 3.4).** Hypothesis: the adversary may remove
agents at least once; new agents enter in a fixed state. Conclusion: no protocol has infinite
holding time. Additions alone: O(log n) convergence with infinite holding time is achievable (Obs.
3.3).

**T17. Size regulation under bounded insertion/deletion (GOSS Thm 1).** Hypotheses: synchronous
rounds with at least a γ fraction matched uniformly at random; agents may replicate and
self-destruct; adversary alters at most K = O(N^{1/4−ε}) agents per round, inserted agents run the
honest protocol. Conclusion: size in [(1 − α)N, (1 + α)N] for any polynomial number of rounds,
except with negligible probability; polylog(N) states, three-bit messages.

**T18. Price equation (FR-IV eqns 1, 2).** Hypotheses: two sets and an assignment (possibly
fractional) of each descendant to ancestors; q_i, q'_i, w_i, z_i, z'_i as defined in §13 above.
Conclusion, exact for one step: Δz̄ = Σ Δq_i z_i + Σ q'_i Δz_i, equivalently w̄Δz̄ = Cov(w, z) +
E(wΔz).

**T19. Large-population limit (BCCGK Thm 2).** Hypotheses as in §10 above (drift and covariance
converge uniformly on compacts; bounded third moments; vanishing jump size; unique weak SDE
solution). Conclusion: rescaled proportions converge in law to the diffusion; with vanishing
covariance, to the ODE.

## Looked for and not found

- A population-protocol theorem where the scheduler's set of admissible pairs is a relation on
  *states* (as opposed to a fixed graph on agents or null transitions). Found only in
  opinion-dynamics models (Axelrod, Deffuant), whose results are mostly numerical (CFL).
- A characterisation of what is stably computable when δ is a genuine probability kernel (rather
  than a relation, which AR §1.2 says the schedule can simulate). Found: DS fn 9 (their lower bound
  holds for nondeterministic δ), DE §1 (randomised protocols as relations), BCCGK (relation with
  uniform pairing). No exact computability class for probabilistic δ.
- A convergence theorem for population protocols with a continual, unbounded stream of arriving
  agents. Found only the bounded-rate adversary (GOSS) and the one-change, holding-time framing
  (DE).
- A Markov-chain result for pairwise interaction on a graph that itself changes with the states
  (coevolving network). CFL has a section X "Coevolution of states and topology"; not read.
- An open copy of Lieberman, Hauert, Nowak 2005 and of Price 1970.

## Not read

- Lieberman, Hauert, Nowak, *Nature* 433 (2005): closed; OpenAlex lists no open copy; the Harvard
  copies return HTML pages. Known through DGMRSS.
- Price, "Selection and covariance", *Nature* 227 (1970): a copy was fetched from a UCL staff page
  but pdfminer could not parse it and no page renderer is installed. Known through FR-IV.
- Liggett, *Interacting Particle Systems* (1985) and *Stochastic Interacting Systems* (1999):
  books not available; voter results taken from SW and CFL. Holley–Liggett 1975 and Cox 1989 are
  `[secondary]` through those.
- AAER semilinearity proof (§10 to §13) and one-way proofs; AADFP proofs of §4 and §5; DS proofs;
  AAEGR upper bounds; BGPS §III-C to §VI; BCCGK §7 to §10; GOSS protocol and analysis.
- Angluin, Aspnes, Eisenstat 2008 (fast computation with a leader; approximate majority), Angluin
  et al. 2005 (graph properties), Delporte-Gallet et al. 2006 (crash failures), Guerraoui–Ruppert
  (community protocols): known only through AR.
- Doty 2014 and Chen, Cummings, Doty, Soloveichik 2014 (dense-configuration lemmas): cited in DS
  and AAEGR, not read.
- Deffuant et al. 2000, Axelrod 1997, Klemm et al. 2003, Hegselmann–Krause 2002: known through CFL.
- Kempe, Dobra, Gehrke 2003 and Mosk-Aoyama–Shah on gossip: not read.
