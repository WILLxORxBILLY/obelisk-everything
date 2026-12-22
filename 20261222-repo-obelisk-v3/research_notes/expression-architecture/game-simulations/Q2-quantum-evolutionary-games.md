# Q2. Quantum game theory and quantum evolutionary game theory: what exists

2026-11-27. Second-pass lane under `BRIEF-2.md`. Information only. Nothing here answers the
founder's two questions; it reports what is published and how deeply each source was read.

**How this note was made.** Texts were downloaded (arXiv PDFs, one Europe PMC XML, one author
archive PDF), converted to plain text, and read from the text. Two topic blocks (Part I §3 and
§4) were read end to end by two separate reading agents working only from those text files; I
wrote the rest. Every quotation in straight double quotes followed by a `{key §place}` tag was
checked by a script against the text file for that key (whitespace, line-end hyphenation and
ligatures ignored). The key-to-URL table is in `## Read in full`.

**Marks.** `[full]` = the main text was read start to end. `[part]` = only the listed sections or
keyword passages were read. `[abstract]` = abstract only. `[secondary]` = known only through
another source's description. `[derived]` = my own inference from what the source states.
`[mine]` = my juxtaposition. Each source subsection opens with its depth; statements inside
carry that depth unless marked otherwise. Status words inside Part I: PROVEN (theorem with proof
in the paper), COMPUTED (worked example, numerics or classical computer simulation), MEASURED
(laboratory experiment), ARGUED (interpretive or programmatic).

## Read in full

"Read in full" is true only for the rows marked `full`. The other rows are listed here so the
depth is on record in one place.

| key | source | URL read | depth |
|---|---|---|---|
| `hidalgo_qrd` | E. Guevara Hidalgo, "Quantum replicator dynamics" (Physica A 2006) | https://arxiv.org/abs/quant-ph/0510238 | full |
| `hidalgo_entropy` | E. Guevara Hidalgo, "Quantum games entropy" (Physica A 2007) | https://arxiv.org/abs/quant-ph/0606045 | part: §§I–V, opening of §VI |
| `iqbal_replicator` | A. Iqbal, A. H. Toor, "Equilibria of replicator dynamics in quantum games" | https://arxiv.org/abs/quant-ph/0106135 (v3, 2 Nov 2026) | full (v3 only; the 2001 and 2004 versions were not read) |
| `iqbal_darwinism` | A. Iqbal, A. H. Toor, "Darwinism in quantum systems?" (Phys. Lett. A 2002) | https://arxiv.org/abs/quant-ph/0103085 | full main text |
| `iqbal_hawkdove` | A. Nawaz, A. H. Toor, "Evolutionarily stable strategies in quantum Hawk-Dove game" | https://arxiv.org/abs/quant-ph/0108075 | part: §§1–4.2 |
| `iqbal_2026_ewl` | A. Iqbal, D. Abbott, "Evolutionary stability and payoff equivalence in an Eisert–Wilkens–Lewenstein quantum game" | https://arxiv.org/abs/2607.21103 (v2, 14 Oct 2026) | part: abstract, §1 |
| `iqbal_cheon_review` | A. Iqbal, T. Cheon, "Evolutionary stability in quantum games" | https://arxiv.org/abs/0706.1413 | part: keyword passages only |
| `kay_evol` | R. Kay, N. F. Johnson, S. C. Benjamin, "Evolutionary quantum game" (2001) | https://arxiv.org/abs/quant-ph/0102008 | full |
| `leung_continuous` | M. L. Leung, "Classical vs quantum games: continuous-time evolutionary strategy dynamics" (2011 preprint) | https://arxiv.org/abs/1104.3953 | part: pages 1–3 of 4 |
| `li_quantum_win` | Q. Li, A. Iqbal, M. Chen, D. Abbott, "Quantum strategies win in a defector-dominated population" | https://arxiv.org/abs/1112.0713 | part: abstract, §1, start of §2, part of §5 |
| `pawela_hypergraph` | Ł. Pawela, J. Sładkowski, "Quantum Prisoner's Dilemma game on hypergraph networks" | https://arxiv.org/abs/1202.5934 | abstract |
| `hanauske_doves` | M. Hanauske et al., "Doves and hawks in economics revisited" | https://arxiv.org/abs/0904.2113 | abstract |
| `jain_mmwu` | R. Jain, G. Piliouras, R. Sim, "Matrix multiplicative weights updates in quantum zero-sum games: conservation laws & recurrence" (2022) | https://arxiv.org/abs/2211.01681 | full main text (§§1–6); appendices not read |
| `lotidis_learning` | K. Lotidis, P. Mertikopoulos, N. Bambos, "Learning in quantum games" (2023) | https://arxiv.org/abs/2302.02333 | full main text (§§1–7); appendices not read |
| `lin_common_interest` | W. Lin, G. Piliouras, R. Sim, A. Varvitsiotis, "Learning in quantum common-interest games and the separability problem" (Quantum 2025) | https://arxiv.org/abs/2302.04789 | part: abstract, §1 |
| `yukalov_qdt` | V. I. Yukalov, D. Sornette, "Quantum decision theory as quantum theory of measurement" | https://arxiv.org/abs/0903.5188 | abstract and first paragraph |
| `du_nmr` | J. Du et al., "Experimental realization of quantum games on a quantum computer" (PRL 2002) | https://arxiv.org/abs/quant-ph/0104087 | full |
| `prevedel_oneway` | R. Prevedel, A. Stefanov, P. Walther, A. Zeilinger, "Experimental realization of a quantum game on a one-way quantum computer" (2007) | https://arxiv.org/abs/0708.1129 | part: §§1–5 with some long paragraphs cut short; appendix skimmed |
| `solmeyer_iontrap` | N. Solmeyer et al., "Demonstration of Bayesian quantum game on an ion trap quantum computer" (2018) | https://arxiv.org/abs/1802.08116 | part: abstract, §I, start of §II |
| `kairon_ibmq` | P. Kairon, K. Thapliyal, R. Srikanth, A. Pathak, "Noisy three-player dilemma game: robustness of the quantum advantage" (2020) | https://arxiv.org/abs/2004.04533 | part: abstract, end of §4, §5 |
| `nisq_bos` | G. Díaz Agreda et al., "Bridging theory and practice in quantum game theory ..." (2025) | https://arxiv.org/abs/2508.09050 | abstract |
| `flitney_decoherence` | A. P. Flitney, D. Abbott, "Quantum games with decoherence" (J. Phys. A 2005) | https://arxiv.org/abs/quant-ph/0408070 | part: abstract, §1, §2, end of §4, §5 |
| `chtw` | R. Cleve, P. Høyer, B. Toner, J. Watrous, "Consequences and limits of nonlocal strategies" | https://arxiv.org/abs/quant-ph/0404076 | full (reading agent) |
| `brunner_linden` | N. Brunner, N. Linden, "Bell nonlocality and Bayesian game theory" (arXiv v1 text) | https://arxiv.org/abs/1210.1173 | full, v1 (reading agent) |
| `bbt_pseudotelepathy` | G. Brassard, A. Broadbent, A. Tapp, "Quantum pseudo-telepathy" | https://arxiv.org/abs/quant-ph/0407221 | full (reading agent) |
| `mipre` | Z. Ji, A. Natarajan, T. Vidick, J. Wright, H. Yuen, "MIP* = RE" | https://arxiv.org/abs/2001.04383 | part: abstract, §1.1–1.4 (reading agent) |
| `zurek_qd` | W. H. Zurek, "Quantum Darwinism" (Nature Physics 2009) | https://arxiv.org/abs/0903.5082 | full (reading agent) |
| `zurek_rmp` | W. H. Zurek, "Decoherence, einselection, and the quantum origins of the classical" (RMP 2003) | https://arxiv.org/abs/quant-ph/0105127 | part: sections listed in Part I §4 (reading agent) |
| `fields_qd` | C. Fields, "Quantum Darwinism requires an extra-theoretical assumption of encoding redundancy" | https://arxiv.org/abs/1003.5136 | full (reading agent) |
| `kastner_einselection` | R. E. Kastner, "'Einselection' of pointer observables: the new H-theorem?" | https://arxiv.org/abs/1406.4126 | full (reading agent) |
| `bph_generic` | F. Brandão, M. Piani, P. Horodecki, "Generic emergence of classical features in quantum Darwinism" | https://arxiv.org/abs/1310.8640 | full main text; supplement with proofs not read (reading agent) |
| `ciampini_qd` | M. A. Ciampini et al., "Experimental signature of quantum Darwinism in photonic cluster states" | https://arxiv.org/abs/1803.01913 | full (reading agent) |
| `chen_qd` | M.-C. Chen et al., "Emergence of classical objectivity of quantum Darwinism in a photonic quantum simulator" | https://arxiv.org/abs/1808.07388 | full (reading agent) |
| `unden_qd` | T. Unden et al., "Revealing the emergence of classicality in nitrogen-vacancy centers" | https://arxiv.org/abs/1809.10456 | full with supplement (reading agent) |
| `zhu_qd_sc` | Z. Zhu et al., "Observation of quantum Darwinism and the origin of classicality with superconducting circuits" (2025) | https://arxiv.org/abs/2504.00781 | full main text (reading agent) |
| `khan_noninertial` | S. Khan, M. K. Khan, "Relativistic quantum games in noninertial frames" (2011) | https://arxiv.org/abs/1102.1351 | part: abstract, §1, start of §5 |
| `khan_noisy_noninertial` | S. Khan, M. K. Khan, "Noisy relativistic quantum games in noninertial frames" (2013) | https://arxiv.org/abs/1307.6229 | abstract |
| `wheeler_itfrombit` | J. A. Wheeler, "Information, physics, quantum: the search for links" (1989/1990) | https://jawarchive.files.wordpress.com/2012/03/informationquantumphysics.pdf | part: keyword passages in §§19.1–19.4 and 19.6 |
| `mueller_law` | M. P. Müller, "Law without law: from observer states to physics via algorithmic information theory" (Quantum 2020) | https://arxiv.org/abs/1712.01826 | part: abstract, start of §1, Postulates 3.2, start of §7, §8 |
| `smolin_cns` | L. Smolin, "The status of cosmological natural selection" (2006) | https://arxiv.org/abs/hep-th/0612185 | part: abstract, start of §1, §2.2, passages of §3–§5 |
| `hoffman_fusions` | D. D. Hoffman, C. Prakash, R. Prentner, "Fusions of consciousness" (Entropy 2023) | https://www.ebi.ac.uk/europepmc/webservices/rest/PMC9858210/fullTextXML (doi 10.3390/e25010129) | part: abstract, passages of §1, §3, §4, §7, §8 |
| `deutsch99` | D. Deutsch, "Quantum theory of probability and decisions" (1999) | https://arxiv.org/abs/quant-ph/9906015 | part: introduction and keyword passages |
| `barnum_deutsch` | H. Barnum, C. Caves, J. Finkelstein, C. Fuchs, R. Schack, "Quantum probability from decision theory?" | https://arxiv.org/abs/quant-ph/9907024 | part: abstract, §I |
| `wallace_born` | D. Wallace, "A formal proof of the Born rule from decision-theoretic assumptions" | https://arxiv.org/abs/0906.2718 | part: abstract, opening, axiom list, theorem statement |
| `kent_wallace` | A. Kent, "One world versus many ..." | https://arxiv.org/abs/0905.0624 | abstract |
| `fms_qbism` | C. Fuchs, N. D. Mermin, R. Schack, "An introduction to QBism with an application to the locality of quantum mechanics" | https://arxiv.org/abs/1311.5253 | part: §I and keyword passages |
| `fuchs_schack_coherence` | C. Fuchs, R. Schack, "Quantum-Bayesian coherence" | https://arxiv.org/abs/1301.3274 | part: abstract and keyword passages |
| `hardy_axioms` | L. Hardy, "Quantum theory from five reasonable axioms" | https://arxiv.org/abs/quant-ph/0101012 | part: abstract, list of axioms |

## Part I. What the sources say, in their terms

### 1. Quantum evolutionary game theory proper

Three different things are published under this heading, and they do not share a definition of
the state or of the update `[mine: the grouping]`.

**(a) Classical population dynamics run on payoff tables computed from a quantum game.**
(Iqbal and Toor and followers.)

**(b) A formal rewriting of the classical replicator equation as a quantum-looking equation.**
(Hidalgo.)

**(c) Learning dynamics in which each player's state is a density matrix and the update is
non-commutative.** (Jain, Piliouras and Sim; Lotidis, Mertikopoulos and Bambos; Lin et al.)

Agent-based simulations with a handful of quantum moves (Kay, Johnson and Benjamin; Li et al.;
Pawela and Sładkowski) are a fourth, smaller group.

#### 1a. Iqbal and Toor, "Equilibria of replicator dynamics in quantum games", version of 2 November 2026 — `[full]`

arXiv lists three versions of this paper: 24 June 2001, 1 April 2004, and 2 November 2026. The
text read is the third; arXiv lists the first at 10 KB and the third at 88 KB. What the 2001 text
said is not reported here `[not read]`.

- **Units.** Two populations (the paper's "male" and "female"). The dynamical state is the pair
  of classical frequencies (x, y) in the unit square.
- **Move.** Marinatto–Weber protocol: the two players share an initial two-qubit state with
  amplitudes c_ij; each applies the identity with probability x (or y) and a bit flip otherwise.
- **Referee / environment.** A measurement in the computational basis; payoffs read from the
  classical bimatrix.
- **Update.** The ordinary two-population replicator equations, with the classical payoff
  matrices M, F replaced by matrices ω, χ whose entries are the classical entries weighted by
  |c_ij|².
- **Reduction to the classical case.** For the product initial state the paper's ω = M and
  χ = F.
- **Conserved.** A first integral H of the non-degenerate flow, "as in the classical case"
  {iqbal_replicator §4}.

What is PROVEN:

- Proposition 1: the same payoffs and replicator trajectories come from a separable, classically
  correlated state with the same four basis probabilities. "Thus the protocol cannot distinguish
  entanglement or relative phases by payoff or dynamical observations alone." {iqbal_replicator §2}
- Proposition 2: at each pure-strategy vertex the eigenvalues of the linearised dynamics are
  minus the unilateral payoff advantages, so a vertex is an attractor exactly when it is a strict
  Nash equilibrium, which in asymmetric games is the evolutionarily stable pair. The reason
  given: this "holds because the Marinatto–Weber quantum game is itself a bi-matrix game"
  {iqbal_replicator §3}.
- Proposition 3: the set of initial distributions that make a given vertex stable is a convex
  polyhedral region of the probability simplex. Proposition 4: the type of an interior rest
  point (saddle or centre) is fixed by the classical payoffs; changing the initial state can
  only move the point into or out of the square.

COMPUTED examples: a classical saddle that is not an evolutionarily stable strategy becomes a
stable attractor for one choice of |c_ij|², and the reverse for another. Their comment: "These
calculations specify the bifurcation in the probability parameter without attributing it to
quantum coherence." {iqbal_replicator §3.2} In a third example the interior centre leaves the
square: "Quantization has destroyed the oscillatory behaviour of the classical game."
{iqbal_replicator §4}

The authors' own statement of the limits:

- "the dynamics depends on the initial state only through its four computational-basis
  probabilities: quantum phases, coherences and entanglement cannot be distinguished from
  classical shared randomness by the payoffs or trajectories in this protocol"
  {iqbal_replicator abstract}
- "All results concern the MW payoff protocol and its classically simulable family of bimatrix
  games; none constitutes evidence of an inherently quantum evolutionary advantage."
  {iqbal_replicator abstract}
- "Extending these ideas to quantum settings requires assuming a population of individuals that
  have access to quantum operations and to a shared, possibly entangled, initial state."
  {iqbal_replicator §5}
- "Such physical interpretations would additionally need a microscopic mechanism for
  payoff-dependent reproduction or updating and for repeated preparation of the shared state;
  these mechanisms are not derived here." {iqbal_replicator §5}
- "Addressing genuinely quantum evolutionary questions would require a protocol with a richer
  operator set or non-diagonal measurements." {iqbal_replicator §5}
- The scope is the asymmetric 2×2 protocol; the paper says this "does not extend the claim to
  the distinct symmetric-game or higher-dimensional models" {iqbal_replicator §5} of their
  earlier papers.

#### 1b. Iqbal and Toor, "Darwinism in quantum systems?" (2002) — `[full main text]`

- **Units.** Individuals of a population, drawn at random in pairs or triples to play a
  symmetric game.
- **Move.** Marinatto–Weber: apply the identity with probability p, or a flip operator, to an
  initial state a|S1S1⟩ + b|S2S2⟩ (three-player analogue for the triple).
- **Payoff.** Trace of a payoff operator against the final density matrix. The classical game
  is the case b = 0.
- **What is done.** The static evolutionarily-stable-strategy conditions are written as
  functions of |b|². No dynamics is run.

COMPUTED results: in two-player symmetric games the stability of pure strategies can change with
|b|², and "evolutionary stability of only the pure strategies can be affected, with the chosen
form of the initial states, for the two-player symmetric games" {iqbal_darwinism §3}; with
three players the stability of a mixed strategy can change as well.

ARGUED, in their words:

- "We find it interesting that some entirely quantum aspect like entanglement can have a
  deciding role about which stable states of the population should survive and others should
  not." {iqbal_darwinism §5}
- "Quantum mechanics playing a role in the theory of ESSs implies that Darwin’s idea of natural
  selection has a relevance even for quantum systems." {iqbal_darwinism §6}
- Two suggested applications, both speculative in the text: the evolution of the genetic code,
  and evolutionary algorithms where "we may have, for example, fitness functions depending on
  the amount of entanglement present" {iqbal_darwinism §5.2}.

In this paper's formulas the payoffs depend on the initial state through |a|² and |b|² only
`[derived: from the payoff expressions as printed]`. Whether Proposition 1 of §1a carries over to
these symmetric and three-player cases is not stated in either paper; the 2026 text says its
claim is not extended to them.

#### 1c. Related static results — depths as marked

- Nawaz and Toor, quantum Hawk–Dove `[part]`. Marinatto–Weber scheme with a general initial
  state. The classical game in their example has no pure evolutionarily stable strategy and one
  mixed one; with suitable initial states "pure strategies can also be a ESS in the quantum
  version of the game under certain conditions" {iqbal_hawkdove §4.1.1}. They name the premise:
  "Underlying assumption in their approach is that a population is playing a quantum game in two
  player conflict scenario." {iqbal_hawkdove §1} COMPUTED examples; no dynamics.
- Iqbal and Abbott, 14 October 2026 `[part: abstract and introduction; theorems reported as
  stated there]`. Eisert–Wilkens–Lewenstein protocol, symmetric coordination game. "In the
  restricted two-parameter EWL strategy space, the corresponding quantum strategy is a strict
  symmetric Nash equilibrium and an ESS for every entanglement strength γ > 0."
  {iqbal_2026_ewl abstract} "In the full SU (2) strategy space it remains a Nash equilibrium,
  but in the unreduced game, in which every unitary is a distinct strategy, exact payoff
  duplicates preclude strictness and ESS for every pure strategy." {iqbal_2026_ewl abstract}
  The general point they draw: "An ESS must resist every distinct mutant, so the criterion by
  which two strategies count as distinct is part of the model." {iqbal_2026_ewl §1} And: "a
  stability claim that leaves the convention unstated is consequently incomplete"
  {iqbal_2026_ewl §1}. The restored result after identifying payoff-equivalent unitaries holds
  only for a special payoff class, "so the reduced-space result is not generic"
  {iqbal_2026_ewl abstract}.
- Hanauske et al. `[abstract]`: in a quantum Hawk–Dove game "dependent on entanglement, also
  evolutionary stable strategies can emerge, which are not predicted by classical evolutionary
  game theory" {hanauske_doves abstract}.
- The population premise common to this line, from the Iqbal–Cheon review `[part: keyword
  passage]`: "an evolutionary pressure ensuring that better-performing strategies have better
  chances of survival at the expense of other competing strategies" {iqbal_cheon_review population-setting passage}.

#### 1d. Hidalgo, "Quantum replicator dynamics" (2006) — `[full]`; "Quantum games entropy" (2007) — `[part]`

- **State.** A matrix X built from the classical frequency vector, with entries
  x_ij = (x_i x_j)^(1/2). The paper lists its properties: trace 1, X² = X, X symmetric.
- **Update.** Starting from the classical replicator equation
  dx_i/dt = [f_i(x) − ⟨f(x)⟩] x_i with f_i = (Ax)_i, the paper shows by direct calculation that
  dX/dt = [[Q, X], X] = [Λ, X], where Q is diagonal with q_ii = ½ Σ_k a_ik x_k and Λ = [Q, X].
  "we could call equation (31) the matrix form of the replicator dynamics" {hidalgo_qrd §III}.
- **The step called quantization.** Proposed correspondences: x_i → ρ_ii, (x_i x_j)^(1/2) → ρ_ij,
  X → ρ, Λ → a Hamiltonian (up to a factor iħ). With these, the matrix replicator equation is
  set beside the von Neumann equation iħ dρ/dt = [H, ρ]. "The quantum analogue of the
  replicator dynamics is the equation of evolution of mixed states from quantum statistical
  mechanics." {hidalgo_qrd abstract} "Our matrix X of relative frequencies of a population
  corresponds to the density matrix ρ" {hidalgo_qrd §VI}.
- **Reduction to classical.** The diagonal entries of X obey the classical replicator equation
  by construction.
- **Conserved.** The paper states the three properties of X above and, for the diagonal case,
  an average "energy" Tr(ρH) equal to zero. A commutator flow keeps the eigenvalues of X fixed
  `[derived]`.
- **Entropy.** σ = −Tr(X ln X), reducing to −Σ x_i ln x_i when off-diagonal terms vanish.
- **Players, moves, referee, payoffs of a quantum game.** Not in this source. There is no
  shared entangled state, no unitary move chosen by a player, no measurement step. The payoff
  matrix A is the classical one.

Status. The commutator form of the classical equation is PROVEN by calculation. The
correspondences are introduced with the words "Let us propose" and are ARGUED. One point the
second paper makes about its own analogy: "It is important to note that equation (1) is
nonlinear while its quantum analogue is linear i.e. the quantization eliminates the classical
system nonlinearities." {hidalgo_entropy §II} (Λ depends on X; a Hamiltonian in the von Neumann
equation does not depend on ρ.) The same paper nonetheless says the two systems are "analogous
and thus exactly equivalents" {hidalgo_entropy §I}.

What the author builds on it, ARGUED with no theorem or simulation: "We could say that the
purpose and maximum payoff of a quantum system is its minimum energy state." {hidalgo_qrd §VII}
"A system is stable only if it maximizes the welfare of the collective above the welfare of the
individual" {hidalgo_qrd §VII}. "Quantum mechanics could be a much more general theory that we
had thought. It could encloses theories like EGT and evolutionary dynamics"
{hidalgo_qrd §VII}. In the entropy paper: "Every game can be described by a density operator,
the von Neumann entropy and the quantum replicator dynamics." {hidalgo_entropy abstract} "The
natural trend of a physical system is to its maximum entropy state. The minimum entropy state
is a characteristic of a manipulated system i.e. externally controlled or imposed."
{hidalgo_entropy abstract} A referee appears there only as an outside observer of uncertainty:
"our total uncertainty about the pair (A, B) can be measured by an external “referee” through
the joint entropy of the system" {hidalgo_entropy §V}. His own caution: "we are dealing with
very general and unspecific terms, definitions and concepts like state, game and system"
{hidalgo_entropy §VI}.

A later paper's judgement of this construction: Lotidis et al. say their quantum replicator
dynamics agree with those of Jain et al. "but not with the dynamics of Hidalgo [20] that follow
a different, unrelated" {lotidis_learning §3} quantization paradigm.

#### 1e. Jain, Piliouras, Sim (2022): matrix multiplicative weights and quantum replicator dynamics — `[full main text; appendices with the proofs not read]`

- **Players.** Two learners, Alice and Bob. No population of individuals.
- **Move.** Each prepares a quantum state; the strategy is a density matrix ρ (Alice), σ (Bob).
- **Referee.** "a 2-player zero-sum quantum game sees players Alice and Bob each sending a
  quantum state to a referee, who then performs a measurement on these two states to determine
  their payoffs" {jain_mmwu §2.2}.
- **Payoff.** u(ρ, σ) = ⟨R, ρ ⊗ σ⟩ for a Hermitian payoff observable R; Bob receives −u. The
  minimax theorem extends because the strategy sets are convex and compact and u is bilinear.
- **Update (discrete).** Matrix multiplicative weights: each player's next state is the
  normalised matrix exponential of the accumulated payoff gradients. The paper says this
  "changes the paradigm of standard MWU from cost vectors to cost matrices, and from probability
  vectors to density matrices" {jain_mmwu §1}.
- **Update (continuous).** The limit of small step size, which they name quantum replicator
  dynamics: ρ(t) = exp(A(t)) / Tr exp(A(t)) with A(t) the time integral of the payoff gradient.
- **Reduction to classical.** When everything commutes the classical replicator form returns;
  in general it does not: "in the classical/commuting setting, one can write the replicator
  equations in a form that describes the relative utility that one agent obtains as compared to
  the average utility overall. However, in the quantum case this is not possible in general"
  {jain_mmwu §4}.
- **Conserved.** Theorem 3: in a zero-sum game with a fully mixed Nash equilibrium (ρ*, σ*), the
  sum of the quantum relative entropies S(ρ*‖ρ(t)) + S(σ*‖σ(t)) is constant along every
  trajectory. Lemma 1: the flow in the transformed (dual) variables preserves volume.

PROVEN (statements; proofs are in the unread appendix): Theorems 2, 3 and 4. Theorem 4: "The
quantum replicator dynamics given in Equations 17 are Poincaré recurrent in any two player
zero-sum game which has a fully-mixed Nash equilibrium." {jain_mmwu §4.1} In words: "the
dynamics do not converge to equilibrium (in the day-to-day sense) but rather exhibit a weaker
form of approximate periodicity known as Poincaré recurrence" {jain_mmwu §1}. They place it as
an extension: "Our analysis generalizes previous results in the case of classical games"
{jain_mmwu abstract}.

COMPUTED: classical numerical simulation of a quantum Matching Pennies game, with trajectories
drawn inside the Bloch sphere. The test games are classical games carried over: "This
effectively allows us to transform classical games to the matrix setting." {jain_mmwu §5}

Their own placing: "This work constitutes an initial step towards analyzing learning behaviour
in games with quantum information." {jain_mmwu §6} The stated motivation is quantum generative
adversarial networks.

#### 1f. Lotidis, Mertikopoulos, Bambos (2023), "Learning in quantum games" — `[full main text; appendices with the proofs not read]`

- **Players.** N players, each with a finite-dimensional Hilbert space; states are prepared
  independently by each player.
- **Referee.** A joint measurement: "we assume given a finite set of possible measurement
  outcomes ω ∈ Ω that a referee can observe from the players’ quantum states"
  {lotidis_learning §2}. Each outcome carries a payoff for each player.
- **State.** One density matrix X_i per player. The paper's advice on how to think of it: "it
  would be more appropriate to view a quantum game as a continuous game where each player i ∈ N
  controls a matrix variable" {lotidis_learning §2}; and "treating a quantum game as a
  “tensorial” extension of a finite game can be misleading" {lotidis_learning §2}.
- **Update.** "Follow the quantum regularized leader": a score matrix Y_i accumulates the
  player's payoff gradient, and X_i is a regularised best response to Y_i. With the von Neumann
  entropy as regulariser this is the matrix multiplicative weights dynamics, whose state form is
  their quantum replicator dynamics: in the eigenbasis of X the eigenvalues x_α obey
  dx_α/dt = x_α [V_αα − Σ_κ x_κ V_κκ], and the off-diagonal entries obey a separate formula with
  no classical counterpart.
- **Reduction to classical.** "The diagonal part of (QRD) is formally analogous to the
  replicator dynamics of evolutionary game theory [39, 45, 48] and captures the evolution of the
  eigenvalues of X(t)." {lotidis_learning §3} The abstract's summary is that the dynamics
  "decompose into (i ) a classical, commutative component which governs the dynamics of the
  system’s eigenvalues [...] and (ii ) a non-commutative component for the system’s eigenvectors
  which has no classical counterpart" {lotidis_learning abstract}.
- **Conserved.** Zero eigenvalues stay zero and positive ones stay positive: "an eigenvalue of X
  that is initially zero in (QRD) will always remain zero; likewise, an eigenvalue that is
  initially positive, will always remain positive" {lotidis_learning §5}, which they call "the
  quantum analogue of the fact that the support of a mixed strategy profile remains invariant
  under the standard replicator dynamics" {lotidis_learning §5}. Volume in the score space is
  preserved for all quantum games and all regularisers (Proposition 2). In two-player zero-sum
  games the Fenchel coupling is a constant of motion.

PROVEN (statements; proofs in the unread appendices): a constant bound on regret (Proposition
1); a "folk theorem" (Theorem 2) — Nash equilibria are rest points; limits of trajectories are
Nash; stable states are Nash; a state that is "consistently asymptotically stable" is pure; a
"variationally stable" state is consistently asymptotically stable; and Poincaré recurrence in
two-player zero-sum games with a full-rank equilibrium (Theorem 3).

Differences from the classical case that the paper states:

- "As a result, in classical finite games, a pure strategy profile can be asymptotically stable;
  in quantum games, since every pure state is surrounded by other invariant states, it cannot."
  {lotidis_learning §5}
- "under FTQL, mixed states are inherently fragile, and only pure quantum states can be
  consistently attracting" {lotidis_learning §1}; "regularized learning essentially “collapses”
  an initial mixed state to a specific pure state" {lotidis_learning §5}.
- "despite the “quantum advantage”, perfect competition cannot be resolved by the dynamics of
  regularized learning" {lotidis_learning §1}.
- Their stability condition "should be seen as an equilibrium refinement in the spirit of the
  seminal concept of evolutionary stability" {lotidis_learning §5}.

Their own placing: "The study of game-theoretic learning in this quantum setting is still in
its infancy, so it is not clear at this stage what can be expected by quantum players with
bounded rationality." {lotidis_learning §7}

#### 1g. Lin, Piliouras, Sim, Varvitsiotis (Quantum 2025) — `[part: abstract and §1]`

Two players with density matrices as strategies and one shared utility: "we introduce quantum
common-interest games (CIGs) where players have density matrices as strategies and their
interests are perfectly aligned" {lin_common_interest abstract}. Stated result: the first-order
stationary points of the Best Separable State problem are the Nash equilibria of the matching
game, which lets "learning dynamics for the quantum CIG to be seen as decentralized algorithms
for the BSS problem" {lin_common_interest abstract}. "Our continuous-time dynamic is a
noncommutative generalization of the celebrated replicator dynamics" {lin_common_interest §1}.
A stated difference: "Crucially, we find that the classical result of [32] for convergence to
Nash equilibria in classical CIGs does not extend to the quantum setting."
{lin_common_interest §1} Their survey sentence: "The study of learning in quantum games has so
far primarily taken place in the two-player zero-sum setting where players select density
matrices as strategies" {lin_common_interest §1}.

#### 1h. Agent-based and other dynamical proposals

- **Kay, Johnson, Benjamin (2001), "Evolutionary quantum game"** `[full]`. "We present the first
  study of a dynamical quantum game." {kay_evol abstract} Three players of a Prisoner's-Dilemma-
  like game each receive a qubit; an entangling gate acts before their moves and its inverse
  after; the qubits are measured and a payoff table applied. The classical game is the same
  circuit with the entangling gates removed. Three moves are allowed in each version. Update
  rule: each agent keeps a moving average of her own payoffs over a memory of m rounds, and
  "When the player’s moving average falls below a certain threshold d, she mutates - she chooses
  one of the other two allowed strategies with a 50 : 50 chance." {kay_evol p.3} This is not a
  replicator equation and there is no population beyond the three agents. Information
  condition: "We assume that in both quantum and classical games, players are unable to
  communicate between themselves and hence cannot coordinate which player picks which strategy."
  {kay_evol p.2} COMPUTED (ten million simulated rounds on a classical computer): "For small m
  the classical game performs better, while for intermediate m the relative performance depends
  on whether the source of qubits is ‘corrupt’." {kay_evol abstract} For large m the quantum
  players "freeze" into high-paying configurations. Limits they state: a measurement is taken
  every round ("the game’s history is assumed to be classical in that a measurement is taken at
  each timestep" {kay_evol p.4}), and "A fully comprehensive study of the quantum game would
  also examine the case where the players are permitted a larger set of moves, e.g. one that is
  closed under composition." {kay_evol p.2} A hardware run is proposed, not done: "such an
  experiment could be performed with existing NMR technologies" {kay_evol p.4}.
- **Li, Iqbal, Chen, Abbott (2011)** `[part]`. Agents on the vertices of three kinds of network
  play Prisoner's Dilemma, Snowdrift and Stag-Hunt with neighbours in the
  Eisert–Wilkens–Lewenstein scheme; about 1% start with a quantum strategy and about half are
  defectors. "we assume all agents in a population are quantum agents who can use quantum
  strategies to play games with their neighbors" {li_quantum_win §1}. COMPUTED: "As far as
  these three games are concerned, the results show that quantum strategies can always invade
  the population successfully." {li_quantum_win abstract} On a scale-free network this happens
  "only if a hub is occupied by an agent with a quantum strategy or if the fraction of agents
  with quantum strategies in the population is significant" {li_quantum_win abstract}. The
  strategy set is the two-parameter one that their §2 itself calls restricted. The update rule
  section was not read.
- **Pawela and Sładkowski (2012)** `[abstract]`. Three-player Prisoner's Dilemma on hypergraph
  networks: "quantum strategies are not necessarily stochastically stable strategies. In some
  cases, the defection strategy can be as good as a quantum one." {pawela_hypergraph abstract}
- **Leung (2011 preprint)** `[part]`. Proposes a joint pure state |ψ⟩ with amplitudes
  (x_i y_j)^(1/2) and a Hamiltonian built from payoff differences that drives it by the
  Schrödinger equation; the Hamiltonian is "state-dependent and thus time-dependent during
  evolution" {leung_continuous p.3}. One COMPUTED example. "Different from its classical
  counterpart, a quantum strategy may evolve drastically even if its classical counterpart is a
  dominant pure equilibrium." {leung_continuous p.3} Unpublished four-page preprint.

#### 1i. Yukalov and Sornette: a different subject — `[abstract and first paragraph]`

"Our quantum decision theory is a generalization of the quantum theory of measurement, endowed
with an action ring, a prospect lattice and a probability operator measure."
{yukalov_qdt abstract} Its target is "paradoxes typical of the application of classical utility
theory to real human decision making" {yukalov_qdt abstract}. In the part read it concerns one
decision maker; there is no game between players, no population and no replicator equation.

### 2. Simulating or running quantum games

#### 2a. What a "play" physically is

In every implementation read, a play is one run of a small quantum circuit `[mine: summary of
the sources below]`: prepare two or three qubits; apply an entangling operation; apply one
single-qubit operation per player (the "strategy"); undo the entangling operation; measure in
the computational basis; look up the payoff for the measured bit string in the classical payoff
table. An expected payoff is an average over many runs (or, in NMR, over the molecules of the
sample).

#### 2b. Du et al. (2002), nuclear magnetic resonance — `[full]`

- **Game.** Prisoner's Dilemma in the Eisert–Wilkens–Lewenstein scheme, with the entangling
  gate exp(iγ D⊗D/2) and γ varied from 0 to π/2.
- **Theory part (COMPUTED).** With strategies restricted to the two-parameter family ("We shall
  restrict ourselves to strategies of the form of eq(1)." {du_nmr p.2}) there are two
  thresholds, arcsin√(1/5) and arcsin√(2/5): below the first the only equilibrium is mutual
  defection; between them two asymmetric equilibria coexist; above the second the equilibrium
  Q⊗Q with payoff 3 each is unique. They note the known caveat: "if one allows any local
  operations, then there is no longer a unique Nash Equilibrium" {du_nmr p.2}.
- **Hardware.** "This computer uses the two spin states of 1H nuclei of partially deuterated
  cytosine in a magnetic field as qubits" {du_nmr p.3}, at room temperature, gates by radio
  frequency pulses and the spin–spin coupling. The sample does not start in a pure state: "with
  an NMR quantum computer it is impossible to begin in a true pure state" {du_nmr p.3}; an
  effective pure state is used.
- **Who moves.** The experimenters apply, for each of nineteen values of γ, the pulse sequence
  for the equilibrium strategy pair predicted by theory: "we performed nineteen separate sets of
  experiments" {du_nmr p.3}; "Players Alice and Bob execute their strategic moves (the Nash
  equilibrium) described as local unitary operations" {du_nmr p.3}. There are no separate
  parties, no search for a strategy, and no repetition with updating.
- **What is measured.** Not single outcomes: "an equivalent measurement can be made by so-called
  quantum state tomography" {du_nmr p.3}. Nine pulse sequences give the density matrix by least
  squares; the payoff is then computed from its diagonal as 3·P_CC + 5·P_DC + P_DD.
- **Result (MEASURED).** "good agreement between theory and experiment. The relative error is
  less than 8%." {du_nmr p.4}
- "We believe that it is the first explicit physical realization of such a quantum game."
  {du_nmr p.1}
- Whether the result could be reproduced classically, and the van Enk–Pike objection: not in
  this source.

#### 2c. Prevedel, Stefanov, Walther, Zeilinger (2007), photons — `[part]`

- **Game.** Prisoner's Dilemma (payoffs 3, 5, 0, 1) as a circuit with entangling and
  disentangling steps. "Without those entangling steps the quantum version would not differ from
  a probabilistic, classic game." {prevedel_oneway §2}
- **Hardware.** Four photons from parametric down-conversion in a "box cluster" state;
  polarisation qubits. "the quantum circuit is realized by a 4-qubit box-cluster configuration
  and the player’s local strategies by measurements performed on the physical qubits of the
  cluster" {prevedel_oneway abstract}. Measured fidelity of the cluster state with the ideal one:
  0.62 ± 0.01, against a bound of 0.5 for states without genuine four-particle entanglement
  (numbers read from a partly garbled line).
- **Move.** A choice of measurement basis on a player's cluster photon (plus one wave-plate
  rotation).
- **Referee.** "To compute the payoffs in the quantum version the referee projects the two qubit
  state onto the computational basis and distributes the payoff according to the payoff table."
  {prevedel_oneway §2}
- **What is measured.** Four-photon coincidence counts give probabilities p00, p01, p10, p11;
  the payoff is their weighted sum.
- **What was run.** Four strategies per player, all sixteen combinations. "We find good
  agreement between the measured and expected values." {prevedel_oneway §4} "The discrepancies
  are due to the non-ideal cluster state resource at hand." {prevedel_oneway §4} Not every
  strategy could be implemented: "although we cannot implement U (α, 0) strategies with
  arbitrary α, our strategy space is still large enough to resolve the dilemma"
  {prevedel_oneway §4}.
- **Distant players.** Described as possible, not done: "Because all the entangling operations
  preparing the cluster state are done locally by the referee, it is easy to distribute the
  entangled photons, even over large distances." {prevedel_oneway §5}
- An aside in the introduction: "It has even been argued that performing experiments in physics
  can be viewed as simply playing a “game” against nature in which the observer tries to
  maximize the information obtained from the system under consideration." {prevedel_oneway §1}

#### 2d. Solmeyer et al. (2018), trapped ions — `[part]`

"The players share an entangled pair of qubits and perform rotations on their qubit as the
strategy choice." {solmeyer_iontrap abstract} "Two five-qubit circuits are sufficient to run
all 16 possible strategy choice sets in a game with four possible strategies. The data are then
parsed into player types randomly in order to combine them classically into a Bayesian
framework." {solmeyer_iontrap abstract} They say of their game that it "is not directly derived
from a Bell’s inequality, but is rather a Bayesian game formed by incorporating incomplete
information classically into a quantum game" {solmeyer_iontrap §I}. Because every strategy
combination is run, "This allows us to solve for the Nash equilibria of the game based only on
the experimental outcomes." {solmeyer_iontrap §I} MEASURED, as summarised in their introduction:
"We find that the deviation of the expected to measured payoff grows with the degree of
entanglement in the game." {solmeyer_iontrap §I}

Their description of the earlier experiments: "In these demonstrations, the circuit equivalent
of the game was executed with the strategy choices of the Nash equilibrium, as determined by
theoretical analysis" {solmeyer_iontrap §I}; "This amounts to a type of benchmarking of the
performance of the quantum computer under the framework of game theory." {solmeyer_iontrap §I}
And: "One might argue that a true demonstration of a quantum game would actually involve real
players, either humans or computers, playing the game on true quantum hardware."
{solmeyer_iontrap §I}

#### 2e. Cloud superconducting hardware — depths as marked

- Kairon et al. (2020), IBM Q Experience, three-player dilemma game with corrupted input states
  `[part]`. "experimental fidelity and error are observed not to be properly anti-correlated,
  i.e., there are instances where a class of experiments with higher fidelity yields a greater
  error in the payoff" {kairon_ibmq abstract}. "we find that the classical strategy will always
  outperform the quantum strategy if corruption is higher than half" {kairon_ibmq abstract}.
  "errors in system may lead to loss of quantum advantage originally present" {kairon_ibmq §4}.
- Díaz Agreda et al. (2025), Battle of the Sexes on an IBM processor `[abstract]`. "Four quantum
  strategies (I, H, R(π/4), R(π)) were evaluated across 31 entanglement values γ ∈ [0, π] using
  2048 shots per configuration" {nisq_bos abstract}; "experimental results with GCM preserve the
  expected payoff trends within 3.5%–12% relative error" {nisq_bos abstract}.

#### 2f. Noise and decoherence (theory)

Flitney and Abbott (2005) `[part]`. Model: initial state, entangling gate, a decoherence map,
the players' moves, a second decoherence map, disentangling gate, measurement. Decoherence is a
dephasing or measurement channel applied with probability p. COMPUTED result, in their words:
"As expected, the advantage that a quantum player achieves over a player restricted to
classical strategies is diminished for increasing decoherence but only vanishes in the limit of
maximum decoherence." {flitney_decoherence abstract} At maximum decoherence in a symmetric 2×2
game the players' results are equal, and "The classical game is not reproduced."
{flitney_decoherence §5} "The loss of advantage to the quantum player is very similar to that
which occurs when the level of entanglement between the players’ qubits is reduced."
{flitney_decoherence §5} In their one-round 'truel' (three-way duel) example, by contrast, "maximum decoherence
produces a situation identical to the classical game" {flitney_decoherence §5}. A remark on
repeated play: "Maintaining coherence throughout the game removes the dynamic aspect since the
players can get no information on the success of previous moves." {flitney_decoherence §4}
Their caution about the method: "This method is well known to have its limitations"
{flitney_decoherence §2}.

Earlier noise results, known here only through Flitney and Abbott `[secondary]`:

- "Johnson has considered a quantum game corrupted by noisy input [20]. Above a certain level of
  noise it was found that the quantum effects impede the players to such a degree that they were
  better off playing the classical game." {flitney_decoherence §1}
- "Chen et al have discussed decoherence in quantum prisoners’ dilemma [21]. Decoherence was
  found to have no effect on the Nash equilibrium in this model." {flitney_decoherence §1} Their
  reference [21] is L. K. Chen, H. Ang, D. Kiang, L. C. Kwek, C. F. Lo, "Quantum prisoner
  dilemma under decoherence" (2003). It is not the paper named in this lane's task, J.-L. Chen,
  L. C. Kwek, C. H. Oh, "Noisy quantum game" (Phys. Rev. A 65, 052320, 2002), which was not
  found on arXiv and was not read.

#### 2g. What none of the implementation papers read contains

`[mine: a statement about the parts read, at the depths marked above]` No experiment read ran a
population, a repeated game with updating, or any evolutionary or learning rule on quantum
hardware; each estimates payoffs for strategy pairs fixed in advance by the experimenters. In
the experiments read, one laboratory applies both players' operations. The evolutionary and
learning results of §1 are mathematics or classical computer simulation.

### 3. Where quantum resources give a proven advantage: nonlocal games

Read end to end by a reading agent from the text files; its file is reproduced below with its
own depth record. Its quotations passed the same script check (91 of 91).

Roles used throughout: players = provers (Alice, Bob, ...); the referee / verifier issues questions; a move = an answer (in a quantum strategy, the choice of a measurement on one's share of a pre-shared state, whose outcome is the answer); payoff = winning probability (in Brunner-Linden, an average payoff function). Status words: PROVEN (theorem with proof in the paper), COMPUTED (worked example), MEASURED (experiment), ARGUED (interpretive / programmatic). Quotations are verbatim; ligatures and special symbols are copied as they stand in the text files.

| key | depth actually read |
|---|---|
| `chtw` | full: §1 to §5.5 with proofs, acknowledgments, references. No appendices in the file. The file is the corrected version dated January 11, 2010, not the 2004 preliminary one. |
| `brunner_linden` | full. The file is the arXiv v1 text (stamp 3 Oct 2012), titled 'Bell nonlocality and Bayesian game theory'. Figures 2 and 3 did not extract (captions only). |
| `bbt_pseudotelepathy` | full: §1 to §9, acknowledgments, references (31 pages; arXiv v3 stamp 22 Nov 2004). |
| `mipre` | part: Abstract; §1.1 from the definition of efficiently verifiable proofs onward; §1.2 'Statement of result'; §1.3 'Consequences'; §1.4 'Open questions'; first page of §2 up to the informal Theorem 2.1 (file lines 1-50 and 640-1499). File stamp: arXiv v4, 16 Oct 2026. |

#### Information conditions under which the advantage holds (sources' words)

- Random, private questions: "Without communicating, and therefore without knowing (in general) what question was asked of the other player, Alice and Bob must each respond to the referee with an answer." {chtw §1}
- No communication once questions are issued; free coordination before: "Alice and Bob are not permitted to communicate after receiving s and t" {chtw §2}, but "may agree on whatever sort of strategy they like prior to receiving their questions" {chtw §2}. "Then, Alice and Bob are separated and they will not be allowed to communicate any further until the game is over." {bbt_pseudotelepathy §1.2} "The provers may coordinate a joint strategy ahead of time, but once the protocol begins the provers can only interact with the verifier." {mipre §1.1}
- Resource prepared beforehand: "A quantum strategy allows Alice and Bob to make use of a shared entangled state, while a classical strategy does not." {chtw §1}
- Entanglement carries no signal. CHTW has no explicit sentence on signalling (not in this source beyond the no-communication rule). "A crucial feature of quantum correlations is that they satisfy the no-signaling principle, represented by conditions of the form (3)." {brunner_linden p.4} "quantum mechanics does not really contradict the locality assumption of Einstein" {bbt_pseudotelepathy §1.1}; of a task that would amount to signalling: "this game does not admit a winning strategy, be it classical or quantum" {bbt_pseudotelepathy §1.2}.

#### chtw — Cleve, Høyer, Toner, Watrous, 'Consequences and Limits of Nonlocal Strategies'

**Depth:** full.

**Game.** "There are two cooperating players in a nonlocal game: Alice and Bob." {chtw §1} Formally (§2): finite sets S, T (questions) and A, B (answers), a probability distribution π on S×T, a predicate V. The referee draws (s,t) from π, sends s to Alice and t to Bob, receives a and b, and the players win iff V(a,b|s,t) = 1. The players know π and V: "Based on this information they can agree before the game starts on a joint strategy." {chtw §1} Payoff is the common winning probability.

**Two values.** "The classical value of a game G is the maximum probability with which Alice and Bob can win G, ranging over all purely classical strategies." {chtw §2} (written ωc(G); a deterministic strategy attains it). A quantum strategy is a shared bipartite state plus, for each player, one measurement per question; the quantum value ωq(G) is the supremum of the winning probability over these. Stated limit: "It is not known if the quantum value is always achieved by some strategy, due to the fact that the number n is not a priori bounded." {chtw §2} Link to physics: "a Bell inequality is analogous to an upper bound on the probability with which Alice and Bob can win a nonlocal game using a classical strategy" {chtw §1}.

**Example games (§3).** "These examples are not new" {chtw §1}.

| game | questions / answers / win condition | ωc | ωq | shared state |
|---|---|---|---|---|
| CHSH (§3.1) | bits s, t, a, b; π uniform; win iff a⊕b = s∧t | 3/4 | cos²(π/8) ≈ 0.85 | (\|00⟩+\|11⟩)/√2 |
| Odd Cycle (§3.2) | n odd ≥ 3; s, t vertices of an n-cycle, equal or adjacent; one colour bit each; equal vertices need equal colours, adjacent need different | 1 − 1/(2n) | cos²(π/4n) | same |
| Magic Square (§3.3) | Alice: one of 3 rows or 3 columns of a 3×3 binary array (rows even, columns odd parity), answers 3 bits; Bob: one cell of Alice's triple, 1 bit; must be consistent | 17/18 | 1 | two singlets |
| Kochen-Specker (§3.4) | Alice: an orthogonal triple from a Kochen-Specker vector set, answers a trit; Bob: one vector of that triple, a bit; must agree on its colour | < 1 | 1 | (\|00⟩+\|11⟩+\|22⟩)/√3 |

Status. CHSH: classical value by enumeration; quantum optimality from the cited Tsirelson inequality ("This probability is optimal" {chtw §3.1}). Odd Cycle: "the quantum strategy is quadratically better than the classical one in terms of its failure probability." {chtw §5.3}; optimality PROVEN (Corollary 9). Magic Square: "It is not hard to see that ωc(G) = 17/18 for this game." {chtw §3.3}; the perfect quantum strategy is verified in the text. Kochen-Specker: "the existence of a perfect classical strategy for this game would violate the Kochen-Specker Theorem" {chtw §3.4}; no number is given for ωc.

**Consequences for multi-prover interactive proofs (§4).** MIP: provers cannot communicate and share no entanglement; known MIP = MIP[2] = NEXP. MIP∗: identical except "the provers may share an arbitrary entangled quantum state at the beginning of the protocol" {chtw §4}; verifier and messages stay classical. The paper gives "two examples of natural two-prover one-round proof systems that are classically sound, but become unsound when the provers use quantum strategies" {chtw §4}:

- Graph Colouring (§4.1): "This proof system breaks down in the case of entangled provers." {chtw §4.1} For certain graphs G_n entangled provers pass perfectly with n colours, yet (cited) "it is shown that G16 is not 16-colorable" {chtw §4.1}.
- 3-SAT (§4.2; Alice gets a clause, Bob one of its variables): "A simpler counterexample can be based on the Magic Square game in Section 3.3 that consists of 24 clauses." {chtw §4.2} The formula is unsatisfiable; entangled provers pass with certainty.
- Oracularization (§4.3), the device by which a second prover forces the first to answer as a fixed oracle, fails for the same reason: "Because this is a component in the proof that MIP = NEXP, this proof does not carry over to the case of MIP∗." {chtw §4.3}

Stated ignorance at the time: "We do not know any relationships between MIP∗, MIP∗[2] and NEXP" {chtw §4} beyond a trivial containment; "if the amount of entanglement between the provers is polynomially bounded, then any language recognized by an MIP∗ proof system is contained in NEXP; but without this polynomial restriction, we do not know if this holds" {chtw §4}.

**Limits on the advantage (§5); PROVEN unless marked.**

- Binary games (one answer bit each). Theorem 3: "Let G be a binary game. If there exists a quantum strategy for G that wins with probability 1, then ωc(G) = 1." {chtw §5.2} "This fact depends on the assumption that the game is binary." {chtw §5.2}
- XOR games (the predicate depends only on a⊕b): "The CHSH and Odd Cycle games are examples of XOR games." {chtw §5} By Tsirelson's theorem (Theorem 4, cited), quantum correlations of ±1 observables are exactly inner products of real unit vectors; Proposition 5 turns ωq(G) − τ(G) into a maximisation over such vectors, τ(G) being the value of answering uniformly random bits. "The maximization in Proposition 5 can be cast as a semideﬁnite program" {chtw §5.3}, solvable to additive error ε in time polynomial in |S|+|T| and log(1/ε); the classical analogue is MAXSNP hard, hence "Unless P = NP, ﬁnding the quantum value of an XOR game is easier than ﬁnding the classical value." {chtw §5.3}
- Theorem 7: ωq(G) − τ(G) ≤ K_G [ωc(G) − τ(G)], with Grothendieck's constant 1.6769 ≤ K_G ≤ about 1.7822, "but the exact value is not known" {chtw §5.3}. For CHSH the ratio is √2.
- Theorem 8: ωq(G) ≤ γ1·ωc(G) if ωc(G) ≤ γ2, else ωq(G) ≤ sin²(π ωc(G)/2); γ1 ≈ 1.1382, γ2 ≈ 0.74202. "In fact such a quadratic improvement is all that is possible for XOR games" {chtw §5.3}. Corollary 9: Odd Cycle has ωq = cos²(π/4n).
- Entanglement needed (XOR games only). Theorem 10: an optimal strategy uses a maximally entangled state on ⌈m/2⌉ qubits, m = min(|S|,|T|); "the number of qubits shared by Alice and Bob is exponential in the sizes of their inputs" {chtw §5.4}. Theorem 12: for fixed 0 < ε < 1/10, a number of qubits logarithmic in |S|+|T| reaches ωq(G) − ε.
- Complexity (§5.5). "The upper bound on the value of the Odd Cycle game proved in this section (Corollary 9) implies that it is a valid quantum proof system" {chtw §5.5}. Classical XOR proof systems (completeness 12/16, soundness 11/16+ε) equal NEXP (Theorem 15; proof sketch only). Can entangled-prover XOR systems? "The answer is that this cannot be the case unless EXP = NEXP" {chtw §5.5}: Corollary 16, ⊕MIP∗_{c,s}[2] ⊆ EXP for all 0 ≤ s < c ≤ 1.

**Self-stated limits.** "This preliminary version contains an error" {chtw §1}; "The present version corrects this mistake, which requires a new proof of Theorem 3 below." {chtw §1} Upper bounds cover only binary and XOR games; entanglement bounds only XOR games; no quantum parallel-repetition theorem was available (footnote 2).

#### brunner_linden — Brunner and Linden, 'Bell nonlocality and Bayesian game theory' (arXiv v1 text)

**Depth:** full (v1 file; any later or published version is [not read]).

**Mapping.** "normal form of a Bayesian game can be reformulated as a Bell (inequality) test scenario" {brunner_linden p.1}. Ingredients of a Bayesian game: players; states of nature Ω with prior μ; actions A_i; types X_i; payoff functions f_i. The paper takes two players and Ω = (X_1, X_2). Average payoff: F_i = Σ μ(X_1,X_2) P(A_1,A_2|X_1,X_2) f_i(X_1,X_2,A_1,A_2).

| Bayesian game | Bell test |
|---|---|
| type X_i, assigned by Nature | question = measurement setting |
| action A_i | answer = measurement outcome |
| μ·f_i | coefficients of a Bell expression (eq. 9) |
| average payoff F_i | Bell expression S_i |
| advice λ from an advisor | variable distributed by the source |
| bound under classical advice | local bound L |
| facets Σ β_j F_j ≤ β_0 of the classical payoff polytope | Bell inequalities |

"the questions here correspond to the type of each player, while the answers correspond to the actions" {brunner_linden p.3}; "From the point of view of games, the variable λ represents the advice. Thus the source models the advisor." {brunner_linden p.3}; "The average payoff function (for a given player i) is essentially a Bell expression." {brunner_linden p.3} Status: ARGUED by matching eq. 1 to eq. 7; no theorem is stated.

**Information conditions.** Private types: "The type of each player is generally unknown to other players" {brunner_linden p.2}. A player "does not know which question the other observers receive" {brunner_linden p.3}. The paper states no separate 'no communication' rule in game terms; the Bell-test side has "two separated observers, Alice and Bob, sharing a physical resource distributed by a central source" {brunner_linden p.3}. The advisor is blind to types: "the advice must be independent of the state of Nature, that is, the choice of types is unknown to the advisor" {brunner_linden p.2}. This is the no-signalling condition P(A_1|X_1,X_2) = P(A_1|X_1), "which states that the marginal of player 1 does not depend on the type of player 2" {brunner_linden p.2}. Type-dependent advice is set aside: "the situation in which the advice can depend on the types has been considered [13]; physically this situation is however not so relevant for us, as it involves signaling" {brunner_linden p.2}. Classical advice is fully general: "all possible strategies for players receiving classical advice (i.e. from a classical advisor) are of this form" {brunner_linden p.3}.

**Meaning of 'advantage'.** A larger set of achievable payoff vectors: "players sharing quantum advice can outperform any classical players" {brunner_linden p.4}. Two classes of games: (a) a payoff function is itself a Bell inequality (credited to Cheon and Iqbal); (b) "even in the case none of the payoff functions corresponds to a Bell inequality (i.e the highest possible payoff can be reached classically), it is still possible in certain cases to obtain a quantum advantage" {brunner_linden p.4}. Equilibrium is the correlated equilibrium of games with an advisor; with nonlocal advice, "Such points are referred to as quantum Nash equilibria and no-signaling Nash equilibria." {brunner_linden p.4}

**Super-quantum resources.** Popescu-Rohrlich 'nonlocal boxes' are stronger than quantum yet no-signalling. "Hence the space of payoffs achievable with no-signaling strategies is in general larger than in the case of quantum strategies." {brunner_linden p.4}

**Examples (COMPUTED, briefly).**

1. Symmetric CHSH game: bit types with prior 1/4, bit actions; both get +4 if A_1⊕A_2 = X_1X_2, else −4. Classical advice: F_1 = F_2 ≤ 2. Singlet: 2√2, the quantum maximum, an equilibrium "as it is impossible for Alice or Bob to obtain a larger payoff by adopting any other strategy" {brunner_linden p.5}. Popescu-Rohrlich box: F_1 = F_2 = 4, which "is a no-signaling Nash equilibrium, since no higher payoffs are possible" {brunner_linden p.5}.
2. Asymmetric variant: Alice is paid only when X_1 = 0, Bob only when X_1 = 1. F_1 ≤ 2 and F_2 ≤ 2 for every strategy, but classical advice obeys F_1 + F_2 ≤ 2. Quantum advice: F_1 = F_2 = √2. "we obtain a set of average payoffs which cannot be obtained classically, although each payoff is individually compatible with a classical model" {brunner_linden p.5}. "Note that the space of payoff functions in the case of quantum advice is not a polytope in general." {brunner_linden p.5} PR box: F_1 = F_2 = 2.
3. Two companies bidding for land: A's type is extraction cost, B's is market supply (each low/high, equally likely); "Note that the type of each company is private" {brunner_linden p.6}; both are asked simultaneously whether to bid. Classical advice: at most 3/2 each; quantum: about 1.5365. "This is achieved by performing suitably chosen local measurements on a singlet state." {brunner_linden p.6}

**On Eisert-Wilkens-Lewenstein-style quantum games.** Cited as [10]; [11] is Benjamin-Hayden together with van Enk-Pike. The van Enk-Pike argument is not restated. The paper claims that here "quantum mechanics provides a clear and indisputable advantage over classical resources, in the most general sense" {brunner_linden p.1}, whereas for complete-information games "a quantum advantage is achieved only under speciﬁc restrictions, the relevance of which has been much debated [11]" {brunner_linden p.2}. Its stated reason: those games are ones "where the notion of type is not present, in contrast to Bayesian games" {brunner_linden p.6}, and "a Bell test can separate quantum from classical predictions only if each observer can choose between several possible measurements to perform" {brunner_linden p.6}.

**Social welfare versus equilibrium; fair / unfair equilibria.** Not in this source as read: the words 'fair', 'welfare', 'social' do not occur in the v1 file. The only equilibrium argument given is that no larger payoff exists.

**Stated limits.** Two players; examples, not theorems; an open direction: "the possibility of detecting nonlocal correlations via a set of Bell type inequalities, rather than from a single Bell parameter" {brunner_linden p.6}.

#### bbt_pseudotelepathy — Brassard, Broadbent, Tapp, 'Quantum Pseudo-Telepathy'

**Depth:** full.

**Definition.** A two-party game is a sextuple: input sets X, Y, output sets A, B, a promise P ⊆ X×Y, a winning relation W. Questioners are Xavier and Yolande. "At the outset of the game, Alice and Bob are allowed to discuss strategy and exchange any amount of classical information, including the value of random variables." {bbt_pseudotelepathy §1.2} Quantum players: "they are also allowed to share unlimited amounts of entanglement" {bbt_pseudotelepathy §1.2}. A 'winning strategy' means winning every round with mathematical certainty. Then: "a game exhibits pseudo-telepathy if it does not admit a winning strategy whenever Alice and Bob are restricted to being classical players" {bbt_pseudotelepathy §1.2} yet admits one for quantum players with enough shared entanglement.

Classical figures of merit: ω̃(G), the best fraction of legitimate questions answered correctly by a deterministic strategy; ω(G), the best worst-case success probability ("We shall judge the merit of a probabilistic strategy by its performance on the worst possible legitimate question." {bbt_pseudotelepathy §1.2}). PROVEN: ω(G) ≤ ω̃(G) (Theorem 2); with no classical winning strategy, ω̃(G) ≤ (#P − 1)/#P (Lemma 3).

**Why it is not communication.** "two or more quantum players can accomplish a distributed task with no need for communication whatsoever, which would be an impossible feat for classical players" {bbt_pseudotelepathy Abstract}. The opening example (decide whether two named animals are the same) is not winnable by anyone, because "a solution to this game could be harnessed to provide" {bbt_pseudotelepathy §1.2} faster-than-light signalling. The evidential value is conditional: "If implemented successfully, any one of these games would provide extremely convincing evidence that classical physics does not rule the world for anyone who is already convinced that faster-than-light signalling is impossible" {bbt_pseudotelepathy §1.2}. One round proves nothing: "if the players (classical or quantum) win for a single run, we cannot conclude anything: they could have been lucky at guessing" {bbt_pseudotelepathy §1.1}.

**Games surveyed.** Quantum winning strategies are given explicitly. Classical impossibility is PROVEN in the text for impossible colouring (from the Kochen-Specker theorem), Mermin-GHZ and the magic square; cited for Deutsch-Jozsa and matching.

| game | players; questions; winning condition | best classical | entangled state |
|---|---|---|---|
| Impossible colouring (§2) | 2; Alice: an orthogonal pair or d-tuple from a Kochen-Specker set in R^d, d ≥ 3; Bob: one of Alice's vectors (promise); same 0/1 colour for it, obeying the colouring rules | ω̃ < 1, ω < 1; "The exact success proportion and probability are not known precisely" {bbt_pseudotelepathy §2.3} | (1/√d) Σ_j \|j⟩\|j⟩ |
| Mermin-GHZ (§3; n = 3) | 3; one bit each, even sum (promise); output bits sum mod 2 to half the input sum | ω̃ = ω = 3/4 | (\|000⟩+\|111⟩)/√2 |
| Mermin parity (§3; n ≥ 3) | n; same rule | ω̃ = ω = 1/2 + 2^(−⌈n/2⌉) (cited as tight) | (\|0^n⟩+\|1^n⟩)/√2 |
| Extended parity (§3) | n; ℓ-bit inputs, ℓ = ⌈lg n⌉ − 1, sum divisible by 2^ℓ; output bits sum mod 2 to (Σx_i)/2^ℓ | no winning strategy; exact values unknown in general | same |
| Deutsch-Jozsa (§4) | 2; x, y of length n = 2^m, equal or differing in exactly half the positions (promise); m-bit outputs, a = b iff x = y | classical winning strategies exist for m = 1, 2, 3; none for m = 4; none for large m | (1/√n) Σ_j \|j⟩\|j⟩ |
| Magic square (§5) | 2; Alice a row, Bob a column of a 3×3 binary array; row even, column odd, shared cell equal; no promise | ω̃ = ω = 8/9 | (\|0011⟩−\|0110⟩−\|1001⟩+\|1100⟩)/2 |
| Matching (§6) | 2; Alice an m-bit string x, Bob a perfect matching M on {0..m−1}; Alice outputs a, Bob a pair {α,β} in M and b; need x_α⊕x_β = (α⊕β)·(a⊕b) | none for m large enough; trivial for m = 2 | (1/√m) Σ_j \|j⟩\|j⟩ |
| DiVincenzo-Peres (§7) | 3, 5, 7 or 9 players | said to be no harder classically than parity games | "where the shared entangled state is a quantum code word" {bbt_pseudotelepathy §7} |
| Boyer (§7) | n ≥ 3; integer inputs, even sum; outputs in 0..M−1 summing mod M to half the input sum | not stated here | not written out |

Notes from the source: for Deutsch-Jozsa "it still remains to determine explicitly for what other values of m pseudo-telepathy occurs" {bbt_pseudotelepathy §4.3}. Cabello's game is stated to be equivalent to the magic square. This magic square (row versus column, 8/9) is a different formulation from CHTW's (row-or-column versus one cell, 17/18). Minimal sizes (§8): "It is known that no such game can exist if Alice and Bob are requested to output a single bit each [27]." {bbt_pseudotelepathy §8} ([27] is CHTW); and "This entangled state of dimension 9 is the smallest possible state that can be used for any two-player pseudo-telepathy game [29]" {bbt_pseudotelepathy §2.4} ([29] is listed as 'in preparation').

**Experiments and loopholes (ARGUED; no experiment on these games is reported).** Communication must be physically impossible between question and answer: "The only known law of physics that can be used to enforce this restriction is the fact that information cannot be signalled faster than the speed of light." {bbt_pseudotelepathy §1.3} Questions must be unpredictable: "each round must begin with Xavier and Yolande choosing their questions purely at random, independently from one another" {bbt_pseudotelepathy §1.3}; promises then require post-selection of legitimate questions. Stated limit: "no pseudo-telepathy experiment will ever convince a determinism-addict that classical physics is wrong" {bbt_pseudotelepathy §1.3}. Detectors: a noise threshold p*(G) and an efficiency threshold η*(G) are defined; with inefficiency alone, players may answer 'don't know' and "they will either win or draw, but they will never lose a round" {bbt_pseudotelepathy §1.4.2}. Cited values: for Mermin's parity game p* tends to cos²(π/8) ≈ 85% and η* to 1/2 as n grows; for the extended parity game η* ≤ 8/n, under the caveat "everything else being perfect" {bbt_pseudotelepathy §3.3}. For most games η*'s "exact value is also mostly unknown" {bbt_pseudotelepathy §1.4.2}.

#### mipre — Ji, Natarajan, Vidick, Wright, Yuen, 'MIP* = RE'

**Depth:** part (abstract, most of §1, opening of §2). The proof was not read; results are reported as stated (PROVEN according to the paper).

Main statement: "We show that the class MIP∗ of languages that can be decided by a classical verifier interacting with multiple all-powerful quantum provers sharing entanglement is equal to the class RE of recursively enumerable languages." {mipre Abstract} "Our main result is a proof of the reverse inclusion: RE ⊆ MIP∗." {mipre §1.2} In a game "a verifier interacts with multiple noncommunicating players" {mipre §1.1}; the entangled value is the supremum of the success probability over finite-dimensional tensor-product strategies.

Stated consequences:

- Undecidability: "for any 0 < ε < 1, it is an undecidable problem to determine whether a given nonlocal game has entangled value 1 or at most 1 − ε (promised that one is the case)" {mipre §1.2}. A Turing machine M is mapped to a game with entangled value 1 if M halts and at most 1/2 otherwise.
- Tsirelson's problem, answered negatively: "the closure Cqa of the set of quantum tensor product correlations is strictly included in the set Cqc of quantum commuting correlations" {mipre Abstract}.
- Connes: "Since our result disproves this equality for some n, k it also implies that CEP does not hold." {mipre §1.3}
- Two provers and one round suffice.

Stated limit: "We note that our result is not sufficiently constructive to immediately lead to an explicit description of a factor that does not embed into an ultrapower of the hyperfinite II1 factor" {mipre §1.3}.

#### Not read / not found

- `chtw`: nothing skipped. Displayed formulas in the proofs of Theorems 3, 8 and 12 extracted garbled; their statements above are given in my notation from the surrounding prose and were not re-derived. No explicit statement about no-signalling found. The 2004 preliminary version was not in the folder.
- `brunner_linden`: nothing skipped in the file. Figures 2 and 3 (payoff-space plot; payoff table of Example 3) are absent from the text. No discussion of social welfare or fair/unfair equilibria, and no restatement of the van Enk-Pike objection (citation only), found in this v1 text. Later or published versions: [not read].
- `bbt_pseudotelepathy`: nothing skipped. The unitary matrices of §5.2, eqs. 3.10-3.11 (p* and η*) and the §8 sentence on minimal state dimension extracted garbled; they are reported only through what the prose states. No experimental data in this source.
- `mipre`: not read: table of contents and the opening of §1 (file lines 51-639); §2 after the informal Theorem 2.1; §3 to §12 (the whole proof, including the formal Theorem 12.1 and the formal main statement); appendices if any; references.

### 4. Selection in quantum theory itself: einselection and quantum Darwinism

Read by a second reading agent from the text files; its file is reproduced below with its own
reading record (the 2003 review was read in part; the sections are listed). Its quotations
passed the same script check (140 of 140).

Report of what each source says, in its own terms. Labels: PROVEN (theorem or derivation with proof in the paper), COMPUTED (worked model / numerics), MEASURED (experiment), ARGUED (interpretive or programmatic).

Conventions for quotations. Every quotation is in straight double quotes followed by `{key §place}`. Quotations keep the source file's own characters (typographic ligatures such as the single-glyph fi/ff, curly inner quotes, en dashes); line breaks are joined and words split at a line end are re-joined. Two text files, `unden_qd.txt` and `zhu_qd_sc.txt`, contain no spaces between words at all (the conversion dropped them); quotations from those two are given with the spaces restored, so they match the file only when whitespace is ignored. Mathematics is restated in plain notation, not quoted.

#### Reading record

| key | depth | what was read |
|---|---|---|
| `zurek_qd` | full | abstract, §I–§V, Box, all figure captions; reference list skimmed |
| `zurek_rmp` | part | abstract; §I (A, B, C, D); §II.A.3 Amplification; §IV intro, §IV.A (intro, 1, 2, 3), §IV.B up to the start of IV.B.1, §IV.D; §V intro, §V.C; §VI intro, §VI.A, §VI.B, §VI.C intro (axioms, before C.1), §VI.D intro and §VI.D.1 (envariance: statement, Lemma 6.1, Theorem 6.1, Lemma 6.2); §VII complete (A.1–A.4, B, C, C.1); §IX |
| `fields_qd` | full | all |
| `kastner_einselection` | full | all (equations are garbled in the file; read around them) |
| `bph_generic` | full main text | abstract, introduction, §I.A–E, §II, §III, figure captions; Supplementary Information (proofs) not read |
| `ciampini_qd` | full | all, including notes [15], [19] |
| `chen_qd` | full | main text and the one-paragraph Supplementary Information |
| `unden_qd` | full | main text and Supplementary Information §I–§VIII |
| `zhu_qd_sc` | full main text | abstract through Discussion and outlook, figure captions, acknowledgments; supplementary text not read |

---

#### 1. `zurek_qd` — W. H. Zurek, *Quantum Darwinism* (Nature Physics 5, 181, 2009; arXiv:0903.5082)

**Read:** full.

**What it is.** "Quantum Darwinism describes the proliferation, in the environment, of multiple records of selected states of a quantum system." {zurek_qd abstract} His summary: "Taken together, these three advances mark considerable progress towards settling the quantum measurement problem." {zurek_qd abstract}

**What is selected, and by what.** Units are states of a system S; the selector is its environment E. "Interactions that depend on a certain observable correlate it with the environment, so its eigenstates are singled out, and phase relations between such pointer states are lost [6]." {zurek_qd §I} Einselection is negative selection: "Negative selection due to decoherence is the essence of environment-induced superselection, or einselection [7]: Under scrutiny of the environment, only pointer states remain unchanged." {zurek_qd §I}

**Predictability sieve.** Rank pure initial states of S by the entropy their reduced density matrix acquires over time. "Pointer states result in smallest entropy increase." {zurek_qd §I} "This criterion – the predictability sieve [4, 8, 9] – yields a short list of candidates for eﬀectively classical states" {zurek_qd §I}.

**Environment as witness; objective existence.** "Quantum Darwinism recognizes that “tracing out” is not what we do: Observers eavesdrop on the environment." {zurek_qd §II} "Environment is a witness to the state of the system." {zurek_qd §II} Objectivity means many independent, non-disturbing observers: "Now, many observers can ﬁnd out the state of S independently, and without perturbing it. This is how preferred states of S become objective." {zurek_qd §II} "Objective existence – hallmark of classicality – emerges from the quantum substrate as a consequence of redundancy." {zurek_qd §II}

**What plays the role of fitness.** Two layers: stability (einselection) and number of copies (Darwinism). "Only states that produce multiple informational oﬀspring – multiple imprints on the environment – can be found out from small fragments of E." {zurek_qd §II} "The origin of the emergent classicality is then not just survival of the ﬁttest states (the idea already captured by einselection), but their ability to “procreate”" {zurek_qd §II}. The measure: mutual information between S and a fragment F, I(S:F) = H_S + H_F − H_{S,F}, and redundancy R_δ = 1/f_δ, with f_δ the fraction of E that already holds (1 − δ)H_S. "Redundancy is the number of independent fragments of the environment that supply almost all classical information about S" {zurek_qd §II}.

**Stated assumptions.** E consists of subsystems: "The only requirement for a subsystem is that it should be individually accessible to measurements; observables of different subsystems commute." {zurek_qd Fig. 1 caption} The starting postulates are (i) Hilbert-space states, (ii) unitary evolution, (iii) repeatability of an immediately repeated measurement, plus "a few basic facts about states of composite quantum systems (including their tensor nature, often cited as additional “axiom (0)”)" {zurek_qd §V}. E may be mixed but not completely: "So, a completely mixed E (h = 1) is useless (even though it can still induce decoherence!)." {zurek_qd §II} Records must stay readable (photons qualify; air molecules, which scatter from one another, do not).

**Proven, computed, argued.**
- PROVEN in the text (Eq. 5): if states |u>, |v> of S each imprint a subsystem of E and are themselves unchanged, unitarity gives <u|v> = <u|v><e_u|e_v>, so either no record is made or <u|v> = 0. "As a consequence of unitarity, only sets of orthogonal states (that deﬁne Hermitean observables [22]) can be so copied, explaining selection of a set of outcomes – terminal points of quantum jumps [23]." {zurek_qd §III} "We emphasize that this result relies on just two values of the scalar product – 0 and 1 – and, thus, does not appeal to Born’s rule." {zurek_qd §III} The premise is repeatability, which he calls a nonlinear demand, as in cloning.
- STATED WITH CITATION, proof not in this paper: "This leads to a theorem [12, 24] that only pointer states can be discovered from fractions of E." {zurek_qd §III}
- COMPUTED (in cited model papers; results quoted): spin environments, where "redundancy is then proportional to the number of the environment subsystems that interact with the system of interest" {zurek_qd §II}; Fig. 3 (one spin, 50 environment spins), where redundancy "is sharply peaked around the pointer observable" {zurek_qd Fig. 3 caption}. For Haar-random states of SE, by contrast: "Thus, such random states (green line) exhibit no redundancy." {zurek_qd Fig. 2 caption}
- ARGUED: that agreement among fragments accounts for perceived collapse ("Consensus between records deposited in fragments of E looks like “collapse”." {zurek_qd §III}); the stance on reality ("Quantum states acquire objective existence when reproduced in many copies." {zurek_qd §III}; "our discussion is interpretation-free, and this is a virtue" {zurek_qd §III}).
- Born's rule from envariance (§IV; statement only here): derived for equal coefficients and one worked example, with three explicit premises about states of subsystems and "We assumed unitarity." {zurek_qd §IV}

**How Darwinian, by his own account.** "Clearly, there is survival of the ﬁttest, and ﬁtness is deﬁned as in natural selection – through the ability to procreate." {zurek_qd §V} "The no-cloning theorem implies competition for resources – space in E – so that only pointer states can multiply (at the expense of their complementary competition)." {zurek_qd §V} He declines to grade the analogy: "These questions seem far more interesting than deciding closeness of the analogy with natural selection [40]." {zurek_qd §V} He closes on a question he leaves unanswered: "Is Quantum Darwinism (a process of multiplication of information about certain favored states that seems to be a “fact of quantum life”) in some way behind the familiar natural selection?" {zurek_qd §V}

**Roles.** Units: states/observables of S. Environment: monitors S and is split into independently accessible subsystems. Move: an interaction that imprints a record; for an observer, measuring a fragment. Fitness: redundancy R_δ. Who knows what: observers hold small fragments, act independently and "without prior information" {zurek_qd Fig. 1 caption}; the global measurement that would reveal coherence is out of reach. Payoff matrix, strategies, equilibrium: not in this source.

**Limits he states.** "Much work remains to be done on Quantum Darwinism and envariance." {zurek_qd §V} Left open: "What systems get to be “of interest”, and imprint their state on their obliging environments, and what are the environments?" {zurek_qd §V}

---

#### 2. `zurek_rmp` — W. H. Zurek, *Decoherence, einselection, and the quantum origins of the classical* (Rev. Mod. Phys. 75, 715, 2003; arXiv:quant-ph/0105127)

**Read:** part — the sections listed in the reading record.

**Definitions.** "Decoherence is caused by the interaction with the environment which in eﬀect monitors certain observables of the system, destroying coherence between the pointer states corresponding to their eigenvalues." {zurek_rmp abstract} "Einselection is its consequence – the de facto exclusion of all but a small set, a classical domain consisting of pointer states – from within a much larger Hilbert space." {zurek_rmp §I.B}

**What picks the pointer states.** "These pointer states are chosen with the help of the interaction Hamiltonian and are independent of the initial state of the system." {zurek_rmp §IV} "What is of the essence is the ability of the einselected states to survive monitoring by the environment." {zurek_rmp §IV} In the idealised models the test is a commutator: with [H_AE, A] = 0, "any observable A co-diagonal with the interaction Hamiltonian will be pointer observable" {zurek_rmp §IV.A.3}. Instantaneous diagonality of the density matrix is not the test: "Rather, ability of certain states to retain correlations in spite of the coupling to the environment is decisive." {zurek_rmp §IV.A.3}

**Predictability sieve.** "One can measure the loss of predictability caused by the evolution for every pure state by von Neumann entropy or some other measure of predictability such as the purity" {zurek_rmp §IV.D}; pointer states maximise that functional. "Predictability sieve sifts all of the Hilbert space, ordering states according to their predictability. The top of the list will be the most classical." {zurek_rmp §IV.D} Hedges: "The idea of the “sieve” selecting preferred to-be-classical states is novel and only partly explored." {zurek_rmp §IV.D}

**Objective existence, set up as a game.** §VI.A defines existence operationally with a record keeper R, who prepares states, and a spy S, who tries to learn them undetected: "When an observer can consistently ﬁnd out the state of the system without changing it, that state – by our operational deﬁnition – will be said to exist objectively." {zurek_rmp §VI.A} Without einselection the spy is caught. With it: "In presence of environmental monitoring the nature of the “game” between R and S is dramatically altered." {zurek_rmp §VI.A} "The environment acts as a persistent observer, dominating the game with frequent questions, always about the same observables, compelling both R and S to focus on the einselected states." {zurek_rmp §VI.A} "Hence, for us, environment-induced superselection speciﬁes what exists." {zurek_rmp §VI.A} The notion is graded: "Note that this relatively objective existence (Zurek, 1998a) is an operational notion, quantiﬁed by the number of times the state of the system can be found out independently, and not some “absolute objectivity”." {zurek_rmp §VII.C}

**Environment as witness.** "States that are recorded most redundantly in the rest of the Universe (Zurek, 1983; 1998a; 2000) are also easiest to discover." {zurek_rmp §VII} "Objectivity can be deﬁned as the ability of many observers to reach consensus independently." {zurek_rmp §VII.A.1}

**Fitness, in his words.** "The redundancy of the records of pointer states in the environment (which can be thought of as their ‘ﬁtness’ in the Darwinian sense) is a measure of their classicality." {zurek_rmp abstract} §VII.A lists "several distinct measures of ‘ﬁtness’ of states" {zurek_rmp §VII.A}: algorithmic simplicity of the environmental record, action distance between record states, the redundancy ratio R (mutual information with S summed over environment subsystems, divided by H(S)), and its rate. "The rate of change of redundancy is of interest as another measure of ‘ﬁtness’, perhaps closest to the deﬁnitions of ﬁtness used in modeling natural selection." {zurek_rmp §VII.A.4}

**Existential interpretation and information.** "Existential interpretation implied by einselection regards observers as open quantum systems, distinguished only by their ability to acquire, store, and process information." {zurek_rmp abstract} "What the observer knows is inseparable from what the observer is: The physical state of his memory implies his information about the Universe." {zurek_rmp §I.D} "This censorship of records is the key diﬀerence between the existential interpretation and the original Everett’s MWI." {zurek_rmp §VII.B} "There is no information without representation." {zurek_rmp §VII.B} Existence is tied to persistence: he speaks of "deﬁning existence as persistence – predictability in spite of the environmental monitoring" {zurek_rmp §VII}.

**Stated assumptions.** "This question can be motivated only in the context of the Universe divided into systems, and must be phrased in the language of the correlations between them." {zurek_rmp §I.C} "Our version of axiom (o) demands that the Universe consists of systems, and asserts that a composite system can be described by a tensor product of the Hilbert spaces of the constituent systems." {zurek_rmp §VI.C} An environment is assumed to exist (§I.C). Redundancy measures depend on how E is cut up: "Thus, constraints imposed by the natural division of the Hilbert space of the environment into subsystems play an essential role." {zurek_rmp §VII.A.2} In the spin model decoherence fails if E starts in an eigenstate of the interaction Hamiltonian, a case he calls unlikely in realistic circumstances (§IV.A.1).

**Proven, computed, argued.**
- COMPUTED (models): a two-state apparatus coupled to N environment spins, off-diagonal factor |r(t)|² ~ 2^(−N) on average; the underdamped oscillator in the high-temperature master equation, where "Coherent quantum states are selected by the predictability sieve in an underdamped harmonic oscillator" {zurek_rmp §V.C}; a chain of controlled-NOT gates, with redundancy ratio N in the pointer basis and about 1 in the Hadamard-rotated basis (§VII.A.3).
- PROVEN (short proofs in the text): Lemma 6.1, Theorem 6.1, Lemma 6.2 on envariance — the local description of a system entangled with a causally disconnected environment cannot depend on the phases of the Schmidt coefficients. Motive: "Thus, derivations of Born’s rule that employ reduced density matrices are open to charge of circularity (Zeh, 1997)." {zurek_rmp §VI.D}
- OPEN by his own statement: whether maximal redundancy picks out the pointer basis in general — "It remains to be seen whether and under what circumstances pointer basis “stands out” through its deﬁnition" {zurek_rmp §VII.A.3}.
- ARGUED: objective existence, the existential interpretation, the Darwinian reading.

**Limits he states (§IX).** "Some of the material presented (including the ‘Darwinian’ view of the emergence of objectivity through redundancy, as well as the discussion of envariance and probabilities) are rather new, and a subject of research" {zurek_rmp §IX}. "Many conceptual and technical issues (such as what constitutes ‘a system’) are still open." {zurek_rmp §IX}

**Roles.** Units: states of S or of an apparatus/memory A. Referee: E, which in his image puts questions, always about the same observables. Players (§VI.A only): record keeper R and spy S. Move: a measurement, direct or on a fragment of E. Fitness: predictability and redundancy. Who knows what: observers see fragments, and "The observer and the environment compete for the information about the system." {zurek_rmp §I.C} Payoffs or strategies in the game-theory sense: not in this source.

---

#### 3. Zurek's Darwinian vocabulary, collected (both texts)

- **Darwinism / natural selection.** "This new ‘quantum Darwinism’ view of environment selectively amplifying einselected pointer observables of the systems of interest is complementary to the usual image of the environment as the source of perturbations" {zurek_rmp §I.D}. "This leads to analogies with “ﬁtness” in the Darwinian sense, and suggests looking at einselection as a sort of natural selection." {zurek_rmp §VII}
- **Fit, survive, descendants, inherit.** "Using Darwinian analogy, one might say that pointer states are most ‘ﬁt’. They survive monitoring by the environment to leave ‘descendants’ that inherit their properties." {zurek_rmp §I.B}
- **Fitness, spawn, progeny.** "This is a very Darwinian approach: We deﬁne classicality related to einselection in ways reminiscent of ‘ﬁtness’ in natural selection: States that spawn most of the (information-theoretic) progeny are the most classical." {zurek_rmp §VII.A.3}
- **Genetic information.** "In this second case ‘genetic information’ is passed on by the ‘progeny’ of the original state." {zurek_rmp §VII.A.4} (the case where an already-correlated environment passes the record to more distant environments).
- **Copies, broadcast, amplification.** "The einselected pointer states are not only best in surviving the environment, but, also, they broadcast the information about themselves – spread out their “copies” – throughout the rest of the Universe" {zurek_rmp §VII}. "Ampliﬁcation can protect measurement outcomes from noise through redundancy." {zurek_rmp §II.A.3}
- **Replication.** One occurrence, about records copied onward by observers and by environments of environments: "acts of replication of the information" {zurek_rmp §VII.C.1}.
- **Fitness as the measure of reality.** "Relatively objective reality of few selected observables in our familiar Universe is measured by their ﬁtness – by the redundancy with which they are recorded in the environment." {zurek_rmp §VII.C.1}
- **Progeny, fittest observable, proliferation, offspring.** "“progeny” of the “ﬁttest observable” that survived monitoring by E proliferates throughout E. This proliferation of the multiple informational oﬀspring deﬁnes Quantum Darwinism." {zurek_qd Fig. 1 caption}
- **Survival of the fittest, procreate, competition, multiply.** In the 2009 paper; quoted in section 1.
- **Not found in either text (word search over the full files, including the unread parts of the review):** heredity, population, generation, mutation (the string occurs only inside commutation/permutation), variation (one occurrence in the review, unrelated: decoherence phenomena in condensed matter "have so many variations" {zurek_rmp §IX}). In the 2003 review the words offspring, procreate, proliferate, fittest do not occur; in the 2009 paper descendant, inherit, genetic, spawn, replication do not occur.
- **What the analogy contains by his own account:** selection by the environment; differential survival of states; copying of information about the surviving observable into many environment fragments; competition for limited record space in E (2009 only; in the 2003 review the competition named is between observer and environment for information); inheritance of the pointer property by records (2003, one sentence). **What is absent from the texts as read:** no source of variation among the states being copied is described, and no population with frequencies; the nearest thing to a dynamics is the redundancy rate dR/dt of §VII.A.4. He says the closeness of the analogy is less interesting to him than the questions about memory and records ({zurek_qd §V}, quoted in section 1).

---

#### 4. `fields_qd` — C. Fields, *Quantum Darwinism requires an extra-theoretical assumption of encoding redundancy* (arXiv:1003.5136v2, 2010)

**Read:** full.

**Scope the author sets.** "This brief note does not challenge any of the formal results obtained in [2]." {fields_qd §1} (his [2] is Zurek 2009.) "However, it does point out that the concept of redundancy of encoding upon which quantum Darwinism rests is implicitly and irreducibly classical." {fields_qd §1}

**What is said to be assumed without derivation.** That the matching records found by different observers in different fragments are records of one and the same system. The redundancy definition "requires that observers can distinguish the encodings, in their fragments of the environment, of the pointer states of distinct systems" {fields_qd §2}. He names the assumption: "This assumption that distinct systems will encode distinguishable pointer states is an instance of “Leibnitz’s law” of the identity of indiscernibles [4]" {fields_qd §2} and sets the bar: "this assumption must not only be true, it must be demonstrably true from within quantum mechanics" {fields_qd §2}.

**The argument (ARGUED; a thought experiment, no theorem).** Two observers each read the value 5 on separate apparatus pointers in disjoint fragments. From pointer readings they cannot tell one system S redundantly recorded from two decoupled systems S and S′ that happen to read the same. Checking means following the physical couplings back to the system ('tracing the wires'), enlarging the apparatus at the expense of the environment until, at the quantum scale: "Determining which apparatus degrees of freedom are entangled at amplitudes suﬃcient for observation with which system degrees of freedom at this quantum scale is not possible without destroying the entangled quantum state." {fields_qd §2} Hence: "The redundancy of encoding required by quantum Darwinism must, therefore, be assumed from outside the quantum-mechanical formalism and without the possibility of experimental demonstration." {fields_qd abstract}

**Charge of circularity.** "Hence quantum Darwinism is circular: it requires an assumption of encoding redundancy justiﬁed by classical observations to explain the emergence of classicality." {fields_qd §1} On system boundaries: "Quantum mechanics does not dictate system-environment decompositions, and does not enforce Occam’s razor or Leibnitz’s law." {fields_qd §2} "The assumption that a tree viewed from two diﬀerent angles is the same system of interest is not forced on one by quantum mechanics." {fields_qd §2}

**What he grants.** That Zurek's analysis shows redundant registration is possible for a suitable choice of fragments and a pre-selected system; what it does not show, he says, is that it is necessary. "It can be claimed with conﬁdence that “quantum states acquire objective existence when reproduced in many copies” ([2] p. 165); the formalism of quantum Darwinism demonstrates this." {fields_qd §3} "However, the “objective existence” rests on the assumption that the “many copies” are in fact copies." {fields_qd §3}

**Roles.** Units: pointer states of apparatus inside environment fragments. Observers: see only pointer states and may confer classically. Environment: the carrier whose records cannot be certified as copies. Fitness/payoff: not in this source.

---

#### 5. `kastner_einselection` — R. E. Kastner, *‘Einselection’ of pointer observables: the new H-theorem?* (arXiv:1406.4126; dated 16 June 2014, marked as to appear in Studies in History and Philosophy of Modern Physics)

**Read:** full.

**Target.** Einselection and quantum Darwinism as used inside unitary-only (Everettian) accounts. "This paper is primarily aimed at refuting claims that the emergence of classicality proceeds in an observer-independent manner in a unitary-only dynamics; this is termed “Quantum Darwinism.”" {kastner_einselection §1}

**What is said to be assumed without derivation.** (1) A division of the closed universe into system, pointer and an environment made of distinguishable subsystems. "The theoretically unjustified assumption of distinguishable environmental subsystems is the hidden premise that makes the derivation of einselection circular." {kastner_einselection abstract} (2) That those environmental subsystems start uncorrelated with the system, with random phases and couplings. Working through Zurek's 1982 spin model as presented by Bub, she notes the off-diagonal factor is small "based on the assumption that the initial states of the n environmental subsystems and their associated coupling constants are random" {kastner_einselection §2}, and: "But the randomness appealed to here is not licensed by the Everettian program, which states that the quantum state of the universe is that of a closed system that evolves only unitarily." {kastner_einselection §2} Against Schlosshauer's defence (selection grounded in the interaction Hamiltonian) she locates the gap as "a failure to account for the initial independence of the environment from the system that it is measuring" {kastner_einselection §2}.

**The circularity claim.** "To assume the divisions we already see in the world and then demonstrate that, based on those assumed divisions, the divisions arise ‘naturally,’ is clearly circular." {kastner_einselection §2} The Boltzmann parallel: "Thus, we see that the ‘randomness of initial states’ is logically equivalent to the assumption of ‘molecular chaos’ that permitted Boltzmann to ‘prove’ that entropy must always increase." {kastner_einselection §2} She says the case is worse than the H-theorem's, since a special initial condition cannot be invoked: "einselection cannot, because the initial condition is assumed to be a single universal wave function" {kastner_einselection §2}.

**On experiments.** "The basic point here is that any putative experimental corroboration of Quantum Darwinism is illusory, just as an experimental corroboration of the H-theorem ‘proof’ would be illusory." {kastner_einselection §3} Decoherence itself she accepts as observed: "Yes, we observe decoherence, but that is also an empirical fact not derivable from a unitary-only dynamics." {kastner_einselection §3}

**Her suggested way out (ARGUED, not developed here).** "On the other hand, if quantum systems actually do undergo irreversible physical collapse, then their phases could naturally become randomized via this nonunitary process." {kastner_einselection §3}

**Scope she states.** She works one simple model and asserts that more sophisticated arguments rest on the same assumption; the paper "does not pretend to provide a comprehensive or exhaustive review of the decoherence program" {kastner_einselection §1}. She notes a weaker, partition-relative version of einselection (Zanardi; Dugić and Jeknić-Dugić) and calls it "strongly observer-dependent" {kastner_einselection §1}. She cites Fields (2010) as a similar charge with a different focus. Status of the whole: ARGUED (no theorem).

**Roles.** Units: states of a two-level system S. Environment: n two-level systems, whose independence and phase randomness are the contested input. Moves, payoffs: not in this source.

---

#### 6. `bph_generic` — F. G. S. L. Brandão, M. Piani, P. Horodecki, *Generic emergence of classical features in quantum Darwinism* (arXiv:1310.8640; Nature Communications 6, 7908, 2015)

**Read:** main text in full; the Supplementary Information, which holds the proofs, was not read (the main text gives only the proof idea of Theorem 1).

**Setting and assumptions.** n + 1 systems; one, A, has finite dimension d_A and is initially uncorrelated with the others B_1 … B_n (any dimension). Then, whatever the dynamics, the transfer of information from A to the B's is a quantum channel Λ. No symmetry and no particular Hamiltonian is assumed: "the conditions of independence and of ﬁnite-dimensionality mentioned in Section I A sufﬁce to ensure that every system is objectively measured by the others" {bph_generic §II}.

**The split they introduce.** Objectivity of observables: observers probing different parts of the environment can learn only about one and the same measurement on the system. Objectivity of outcomes: those observers have (nearly) full access to that information and agree on the result. The first "is always present, i.e., any subsystem is objectively measured by the others" {bph_generic introduction}; and "On the other hand, the validity of the objectivity of outcomes depends on how much knowledge about the preferred observable is available to the elementary subsystems." {bph_generic introduction}

**What is PROVEN (proofs in the supplement [not read]).**
- Theorem 1. For any such Λ and any δ > 0 there is a single measurement (POVM) {M_k} on A and a set of at least (1 − δ)n environment parts such that, for each part j in the set, the effective channel A → B_j is within diamond-norm distance (27 ln 2 · d_A⁶ · log d_A / (n δ³))^(1/3) of a measure-and-prepare channel X ↦ Σ_k tr(M_k X) σ_{j,k}. The prepared states depend on j; the measurement does not. In the abstract's words: "observers who acquire information about a quantum system indirectly have access at most to classical information about one and the same measurement of the quantum system" {bph_generic abstract}. The bound does not involve the B dimensions.
- Theorem 2. The same for most subsets of t environment parts (bound with an extra factor t inside the root).
- Proposition 3 (conditional). If each of t observers can guess the pointer-measurement outcome with probability at least 1 − δ, local measurements exist whose results all agree with probability at least 1 − 6tδ^(1/4).
- Corollary 4. An operational reading of quantum discord (asymptotic average loss of correlations under redistribution to many parties).

**What is NOT shown, by their own statement.** "We note that Theorem 1 does not say anything about the second part of quantum Darwinism, namely objectivity of outcomes. It is clear that in full generality this latter feature does not hold true." {bph_generic §I.C} Their counterexample is a Haar-random isometry: the effective channel to any part smaller than half the environment is then very close to completely depolarising. "Therefore objectivity of outcomes must be a consequence of the special type of interactions we have in nature, instead of a consequence of the basic rules of quantum mechanics" {bph_generic §I.C}. "On the other hand, the validity of objectivity of outcomes does seem to depend on the details of the interaction and we are only able to provide partial results about such a feature." {bph_generic §II} The pointer POVM is not constructed: the proof sketch measures environment parts "in an appropriate basis that must be optimized over and is not given explicitly" {bph_generic §III}. Left open: "A key question is how the present approach can be further generalised to an inﬁnite-dimensional system." {bph_generic §II}

**Relation to Zurek's programme, in their words.** "The fundamental conclusion of quantum Darwinism theory [4–15] has so far been that the conjunction “objectivity of measurements & objectivity of outcomes” occurs typically in nature because of the speciﬁc character of local Hamiltonian interactions." {bph_generic §II} Their own result is stated for any choice of which subsystem counts as the system.

**Roles.** Units: a finite-dimensional system A among many. Environment: the other systems, parts of which each observer can probe. Move: the channel Λ (any dynamics), then a local measurement by each observer. What is copied: classical information about one POVM. Who knows what: each observer probes one part (or a block of t parts) and, in Proposition 3, measures independently of the others. Darwinian vocabulary beyond the name and the verbs 'selects' and 'proliferates'; fitness; payoffs: not in this source.

---

#### 7. `ciampini_qd` — Ciampini, Pinna, Mataloni, Paternostro, *Experimental signature of Quantum Darwinism in photonic cluster states* (arXiv:1803.01913; Phys. Rev. A 98, 020101, 2018)

**Read:** full. (The text file also contains three copies of a garbled poster overlay; ignored.)

**Physical system.** Two photons from a nonlinear crystal carrying four qubits (two polarisation, two path). Four-qubit graph states are prepared with wave plates. Qubit 1 is the system S; the other three are environment elements. Two states: star-shaped (locally equivalent to a four-qubit GHZ state; no links among environment qubits, "the standard assumptions in the QD picture" {ciampini_qd Resource state}) and diamond-shaped (controlled-phase links among environment qubits).

**What was MEASURED.** Mutual information I_SF between S and environment fragments of 1, 2, 3 qubits, from multi-qubit Pauli correlators (32 settings for the star state); full tomography was also done, with fidelities (91.0 ± 0.7)% and (91 ± 1)%. Result: "the former has a substantially constant mutual information, which is sign of the presence of Darwinism in the system, the latter has a growing mutual information which denotes Darwinism’s disruption" {ciampini_qd Resource state}.

**Authors' caveats.** Small size: "Despite the small size of the resource that has been synthesised in our experiment, this feature emerges strikingly" {ciampini_qd Experimental assessment}. Theory–experiment gaps are put down to "unwanted non-zero elements in the reconstructed experimental density matrixes" {ciampini_qd note 19}. The breakdown in the diamond state is said not to come from non-Markovian dynamics; that link is left for later work. They call the set-up "a controlled simulator of quantum open-system dynamics" {ciampini_qd Discussion} and conclude that the work "highlights the complexity of this phenomenon, and its fragility with respect to critical dependence of the actual system-environment dynamics from the prescriptions of QD" {ciampini_qd Discussion}. On the theory's status: "The phenomenology of QD is yet to be fully characterized" {ciampini_qd Introduction}.

---

#### 8. `chen_qd` — Chen et al., *Emergence of classical objectivity of quantum Darwinism in a photonic quantum simulator* (arXiv:1808.07388v2, dated 6 August 2019)

**Read:** full.

**Physical system.** Six photons from three down-conversion pairs, polarisation qubits, combined on polarising beam splitters into a six-photon GHZ state (post-selected, success probability 0.25); two photons then pass polarisation-dependent interferometers that apply non-unitary local operations (success probability 0.5). Photon 1 is the system; photons 2–6 stand for environment fragments. Target states have the branch form α|0>|00000> + β|1>⊗(rotated states), with pointer states |0>, |1>. Two settings: all rotation angles 180° (in their terms, five large environment fragments), and (180°, 180°, 180°, 72°, 100°) (three large and two small fragments, the small ones holding low-fidelity records).

**What was MEASURED.** Full state tomography (729 settings, about 700 six-fold counts each). Fidelity 0.859 ± 0.002 and 0.703 ± 0.004; purity 0.777 and 0.692. From the reconstructed states: system coherence (0.001 and 0.020), quantum mutual information for all 31 combinations of environment photons, Holevo bound and quantum discord versus fraction of environment. The mutual information reaches the plateau from small fragments "(exceeding 70%, mainly limited by the purity of prepared entangled quantum states)" {chen_qd Experiment}; classical correlation saturates, and discord rises only when nearly the whole environment is included.

**Authors' caveats.** "Note that our experimental setup is not a faithful simulator of the scattering process. Instead, we mainly want to simulate the process where scattered photons are used to infer the state of quantum system." {chen_qd Fig. 2 caption} The simulated environment is non-interacting by design: "Hence, only non-interaction environment is good memory for redundant records of system’s state." {chen_qd Theory} The conclusion is worded as compatibility: "these results show that Quantum Darwinism theory predictions are compatible with the observation" {chen_qd Discussion}, and they describe the work as an essential "step to test the quantum Darwinism in small-scale controllable quantum environment" {chen_qd Discussion}. They say the mechanism is consistent with both Copenhagen and Many Worlds readings.

---

#### 9. `unden_qd` — Unden, Louzon, Zwolak, Zurek, Jelezko, *Revealing the emergence of classicality in nitrogen-vacancy centers* (arXiv:1809.10456v3, 3 September 2019)

**Read:** full main text and supplement. (Quotations: spaces restored; see conventions.)

**Physical system.** One nitrogen-vacancy centre in diamond at room temperature. System S: the electron spin (two ground-state sublevels). Environment E: nearby carbon-13 nuclear spins at natural abundance (1.1%), coupled by a hyperfine interaction of pure-decoherence form; the nuclear spins effectively do not interact with one another. Pointer states: eigenstates of S_z. Only part of E is accessed: "we concentrate on the four strongest coupled nuclear spins" {unden_qd main text}. A new dynamical-decoupling sequence (adaptive XY8) addresses, initialises and reads out individual nuclear spins.

**What was MEASURED.** After preparing the nuclear spins and putting S in a superposition, S and E evolve freely for time t; single-nuclear-spin tomography conditioned on the electron sublevel gives the Holevo quantity between the pointer observable and fragments of 1 to 4 spins, versus t. "At a time of 14.5 µs even a single nuclear spin captures nearly complete information, to within an information deﬁcit of 1/e bits." {unden_qd main text} "This redundancy is reﬂected in the presence of a plateau in the Holevo information versus fragment size." {unden_qd main text} Later: "With increasing time, though, small fragments will see information ﬂow back into the system." {unden_qd main text}

**Authors' caveats.** The headline curves are corrected for imperfect nuclear polarisation and for tomography errors, with density-matrix parameters obtained by fitting data to a simulation. Without the polarisation correction: "When the experimental data are not normalized with respect to the initial degree of polarization (black data), redundancy is suppressed" {unden_qd main text}. Only the classical (Holevo) part is measured; the discord 'uptick' at full environment was not observed, since inaccessible environment components and imperfect readout "make observing the uptick very challenging" {unden_qd main text}. Supplement: nuclear polarisation about (75 ± 5)%; an artificially created GHZ state had fidelity about 40%. The authors speak of "incipient classical objectivity" {unden_qd abstract} and claim "the ﬁrst laboratory demonstration of quantum Darwinism in action in a natural environment" {unden_qd main text}.

---

#### 10. `zhu_qd_sc` — Zhu et al., *Observation of quantum Darwinism and the origin of classicality with superconducting circuits* (arXiv:2504.00781v2, 3 April 2025)

**Read:** main text in full; supplementary text not read. (Quotations: spaces restored; see conventions.)

**Physical system.** A superconducting-qubit processor. Experiment A (12 qubits): S is two central entangled qubits with pointer states |00>, |11>; E is 10 surrounding qubits "simulating the photon environment" {zhu_qd_sc Branching states}, which "only interact with the system and not with each other" {zhu_qd_sc Branching states}; couplings are randomised conditional gates. Experiment B (9 qubits): S is one qubit, E is four qubits, and four auxiliary qubits weakly couple the environment qubits to one another.

**What was MEASURED.** A: tomography on S together with projective measurement of all environment qubits, giving the ensemble of conditional system states; as environment size N goes 2, 6, 10 these cluster at the two pointer states, and a bit-string statistic on fragments of 2–8 qubits identifies the branch. For this 12-qubit case the mutual information, Holevo bound and discord shown are numerical, not measured (the caption says "numerical results of the mutual information" {zhu_qd_sc Fig. 2 caption}). B: full nine-qubit state tomography, giving mutual information, Holevo bound and discord versus coupling angle θ and fragment size m. Near θ = π/2 the mutual information equals the system entropy already for m = 1 and stays flat until m = 4, where "The experimentally measured I(S:F) for m=4 at θ=π/2 is about 1.83." {zhu_qd_sc Decoherence and quantum Darwinism} (ideal value 2); discord stays near zero until the whole environment is taken. C: a two-body observable whose expectation value goes to zero where the plateau appears, measured without tomography.

**Authors' caveats and claims.** The plateau regime in B is where "the extra environment scrambling unitaries amount to identity operations, thus decoupled" {zhu_qd_sc Decoherence and quantum Darwinism}. Scaling: the information-theoretic measures are, for large systems, "experimentally and numerically prohibitive due to unscalable quantum tomography and matrix diagonalization" {zhu_qd_sc Local observables}. On earlier experiments: "preliminary experimental results [31–33] only show limited information-theoretical signatures of quantum Darwinism in special settings" {zhu_qd_sc introduction}. Their own claim is strong: "With quantum Darwinism now experimentally validated and established as a mature field of research" {zhu_qd_sc Discussion and outlook}.

---

#### Roles in the four experiments (common to sections 7–10)

Units: states of one or two designated qubits (or one electron spin). Environment fragments: other degrees of freedom of the same photons, other photons, nuclear spins, or other superconducting qubits. Move: a prepared entangling operation (Ciampini, Chen, Zhu) or free hyperfine evolution (Unden), then tomography by the experimenters. What is reported as copied: classical information about the pointer observable (mutual-information or Holevo plateau). Independent observers each holding a fragment: in all four papers the fragment-wise quantities are computed from one reconstructed data set; none describes physically separate observing parties (Chen et al. identify the multiple observers with photons 2 to 6). Payoffs, strategies: not in these sources.

---

#### Not read / not found

- `zurek_qd`: nothing skipped in the main text; reference list only skimmed. Figure 2 and Figure 3 graphics are not in the text file (captions only).
- `zurek_rmp`: not read — §II except II.A.3; §III; §IV.B.1 (mutual information and discord) and §IV.C; §V.A, V.B, V.D, V.E; §VI.C.1–C.4; §VI.D.2–D.4 (the Born-rule derivation itself, relative frequencies, other approaches); §VIII; references. Many displayed equations in the file are garbled; formulas above are restated from the surrounding prose.
- `fields_qd`: nothing skipped; Figure 1 graphic not in the file (caption read).
- `kastner_einselection`: nothing skipped; equations (1)–(5) are garbled in the file.
- `bph_generic`: Supplementary Information (proofs of Theorems 1, 2, Proposition 3, Corollary 4) not read; theorem statements are restated from partly garbled formulas plus the surrounding prose.
- `ciampini_qd`: nothing skipped; figures not in the file. Numerical values of the measured mutual information are in figures only and are not reported here.
- `chen_qd`: nothing skipped; plotted values are in figures only.
- `unden_qd`: nothing skipped; the file has no word spacing. Plotted values are in figures only.
- `zhu_qd_sc`: supplementary text (sections 1A–1D, 2A–2F cited in the main text) not read; the last part of the file (references after [23] and anything following) not read; the file has no word spacing. Plotted values are in figures only.
- Not found in any source read: a game-theoretic formalisation (payoff matrix, strategies, equilibrium) of einselection or quantum Darwinism; a model with variation, mutation or population frequencies of quantum states.

### 5. Games, agents, selection and the structure of physics or spacetime

**Plain statement first.** In what was searched and read for this lane, no published work ties
evolutionary game dynamics (a population of strategies updated by payoff) to the emergence of
3+1-dimensional spacetime or to relativistic structure. The searches made are listed under
`## Looked for and not found`. What exists nearby falls into five kinds, reported below with
what each does instead. All of §5 was read in part only; the depth is given per source.

#### 5a. Quantum games placed in a relativistic setting (spacetime is a fixed background)

Khan and Khan (2011) `[part: abstract, §1, start of §5]`; (2013) `[abstract]`.

- **Game.** The quantum Prisoner's Dilemma of Eisert et al., with the shared entangled state
  carried by modes of a free Dirac field.
- **What is relativistic.** One player's frame is uniformly accelerated; the Unruh effect
  degrades the shared entanglement. "We study the influence of Unruh effect on quantum non-zero
  sum games." {khan_noninertial abstract}
- **COMPUTED results.** "the acceleration of the noninertial frames disturbs the symmetry of the
  game" {khan_noninertial abstract}. "Our investigation shows that any quantum strategy does no
  better for any player against the classical strategies." {khan_noninertial abstract} "We show
  that the dominance of the quantum player ceases in the presence of acceleration of the
  noninertial frame." {khan_noninertial §1} In the 2013 paper, "The noise is incorporated
  through amplitude damping channel." {khan_noisy_noninertial abstract} and "It is shown that
  the inertial player always out scores the noninertial player by choosing defection."
  {khan_noisy_noninertial abstract}
- **Evolutionary game dynamics tied to 3+1 spacetime: no.** Spacetime and acceleration are
  given; they act on the game's shared state. The parts read say nothing about where spacetime
  or its dimension comes from, and contain no population or update rule.

A preprint titled "Quantum game interpretation of Dirac spinor field" (arXiv 1104.2841) is
listed by arXiv as withdrawn; it was not read.

#### 5b. Wheeler, "Information, physics, quantum: the search for links" — `[part: keyword passages; not read end to end]`

- **Units.** "Observer-participants". One is defined as "One who operates an observing device
  and participates in the making of meaning" {wheeler_itfrombit §19.4}.
- **Move.** Posing a yes-or-no question with apparatus and registering the answer.
- **Thesis ("it from bit").** "what we call reality arises in the last analysis from the posing
  of yes-no questions and the registering of equipment-evoked responses"
  {wheeler_itfrombit §19.2}; "all things physical are information-theoretic in origin and this
  is a participatory universe" {wheeler_itfrombit §19.2}.
- **The game.** One sentence, as an analogy for his second clue ("No question, no answer"): "So
  it is in the game of twenty questions in its surprise version [89]."
  {wheeler_itfrombit §19.4} The game itself is not described in this paper; it is cited to his
  reference [89], which was not read. What he draws from it here: "the choice of question
  asked, and choice of when it's asked, play a part — not the whole part, but a part — in
  deciding what we have the right to say" {wheeler_itfrombit §19.4}.
- **Many participants.** One of his three questions asks how one world comes "out of many
  observer-participants" {wheeler_itfrombit §19.2}. Meaning is tied to communication, quoting Føllesdal: "Meaning is the
  joint product of all the evidence that is available to those who communicate."
  {wheeler_itfrombit §19.4} The chain he gives: "this information used by observer-participants
  — via communication — to establish meaning" {wheeler_itfrombit §19.4}.
- **Laws, space and time.** Among his "four no's" are "No laws" and "No space, no time". "the
  laws of physics cannot have existed from everlasting to everlasting. They must have come into
  being at the big bang." {wheeler_itfrombit §19.3} "We will not feed time into any
  deep-reaching account of existence. We must derive time — and time only in the continuum
  idealization — out of it. Likewise with space." {wheeler_itfrombit §19.3} The self-synthesis
  image: "the notes struck out on a piano by the observer-participants of all places and all
  times, bits though they are, in and by themselves constitute the great wide world of space
  and time and things" {wheeler_itfrombit §19.3}.
- **What he sets aside.** A universe selected from an ensemble by an anthropic principle: "We
  reject here the concept of universe as machine" {wheeler_itfrombit §19.3}.
- **Status.** A programme, by his own framing: "In default of a tentative idea or working
  hypothesis, these questions, no's and clues — yet to be discussed — do not move us ahead."
  {wheeler_itfrombit §19.2} The paper ends with an agenda of open issues.
- **Evolutionary game dynamics tied to 3+1 spacetime: no.** In the passages read there is no
  payoff, no strategy, and no selection among observer-participants. Game theory appears once
  more, as a contrast: a mention of "poker — or another game" {wheeler_itfrombit §19.4} with a citation to von Neumann and
  Morgenstern. A search of the text for "three dimension" found nothing.

#### 5c. Müller, "Law without law" — `[part: abstract, start of §1, Postulates 3.2, start of §7, §8]`

- **Units.** Observer states, in one-to-one correspondence with finite binary strings.
- **Move / dynamics.** None chosen by the observer: the chance of the next bit is given by an
  algorithmic prior. "It is based on a single postulate: that universal induction determines
  the chances of what any observer sees next." {mueller_law abstract} "“Now” and “next” are
  understood as purely first-person notions, not related to any external notion of time or
  clock." {mueller_law §3}
- **Claims (theorems in the paper; proofs not read).** "it predicts that it appears to observers
  as if there was an external world that evolves according to simple, computable, probabilistic
  laws" {mueller_law abstract}; "objective reality is not assumed on this approach but rather
  provably emerges as an asymptotic statistical phenomenon" {mueller_law abstract}.
- **Quantum theory.** Hedged: "It also suggests that some basic phenomena of quantum theory
  (Bell inequality violation and no-signalling) might be understood as consequences of this
  framework." {mueller_law abstract} The section on it is titled "A quantum of speculation",
  and opens by saying that "the discussion so far has not touched on QT at all"
  {mueller_law §7}.
- **Stated limits.** "Let me clarify right away that the theory of this paper will not satisfy
  all the desiderata that have been formulated in the introduction." {mueller_law §3} "I have
  presented a blueprint of a simple theory of this kind" {mueller_law §8}; it "does not yet
  give a full-fledged theory that has all the properties that one would like it to have; in
  particular, it is not yet able to treat processes of “forgetting” or “memory erasure”"
  {mueller_law §8}.
- **Evolutionary game dynamics tied to 3+1 spacetime: no.** The word "game" does not occur in
  the text file; nor does "Darwin". Spacetime appears in the parts read only as an analogy
  (encodings compared to coordinate systems). No derivation of spacetime or its dimension was
  found in the parts read.

#### 5d. Agent-centred betting accounts of quantum probability

These are decision-theoretic: one agent, bets, coherence. In the parts read none has a second
player in the game-theoretic sense, a population, or selection, and none derives spacetime.

- **Deutsch (1999)** `[part]`. "My method is to analyse the behaviour of a rational decision
  maker who is faced with decisions involving the outcomes of future quantum-mechanical
  measurements." {deutsch99 Introduction} The claim: "I shall prove that if he does not assume
  (1), or any other probabilistic postulate, but does believe the rest of quantum theory, he
  necessarily makes decisions as if (1) were true." {deutsch99 Introduction} (His (1) is the
  Born probability rule.) He uses the word "game" for a one-player bet on a measurement: the
  player "will receive a payoff that depends only on the outcome of the measurement"
  {deutsch99 p.4}, and the value of a game is "the utility of a hypothetical payoff such that
  the player is indifferent between playing the game and receiving that payoff unconditionally"
  {deutsch99 p.4}. Rationality is used without probabilities: "we must not make the standard
  assumption that a rational decision maker maximises the expectation value of his utility"
  {deutsch99 Introduction}.
- **Barnum, Caves, Finkelstein, Fuchs, Schack (1999)** `[part]`. "We show that his derivation
  fails because it includes hidden probabilistic assumptions." {barnum_deutsch abstract} More
  exactly, "an ambiguity in his notation masks a hidden probabilistic assumption that is
  essential for the derivation" {barnum_deutsch §I}. They share the aim: "we are sympathetic to
  the view that the meaning of probability in quantum mechanics is specified by its role in
  rational decision making" {barnum_deutsch §I}, and hold that "the primary technical machinery
  underlying this view is already provided by Gleason’s theorem" {barnum_deutsch §I}.
- **Wallace (2009)** `[part]`. Develops Deutsch's approach "into a mathematically rigorous proof
  of the Born rule in (Everett-interpreted) quantum mechanics" {wallace_born abstract}. The
  Born Rule Theorem as stated: if a quantum decision problem satisfies four "richness" axioms
  (reward availability, branching availability, erasure, problem continuity) and the agent's
  preferences satisfy six rationality axioms (ordering, diachronic consistency, macrostate
  indifference, branching indifference, state supervenience, solution continuity), then the
  preferences are those of maximising expected utility with Born-rule weights. The agent bets
  against branching outcomes, not against another agent. PROVEN in the paper under those
  axioms; the proof was not read.
- **Kent (2009/2013)** `[abstract]`. A criticism: "no known version of the theory (unadorned by
  extra ad hoc postulates) can account for the appearance of probabilities and explain why the
  theory it was meant to replace, Copenhagen quantum theory, appears to be confirmed, or more
  generally why our evolutionary history appears to be Born-rule typical"
  {kent_wallace abstract}. Of the Wallace and Greaves–Myrvold attempts, the article "explains
  why they don’t work" {kent_wallace abstract}. His toy models "show that branch weights can
  exist without having any role in either rational decision-making or theory confirmation"
  {kent_wallace abstract}.
- **QBism: Fuchs, Mermin, Schack (2013)** `[part]`. "quantum mechanics is a tool anyone can use
  to evaluate, on the basis of one’s past experience, one’s probabilistic expectations for
  one’s subsequent experience" {fms_qbism §I}. Probabilities are betting commitments: "An
  agent’s probabilities are defined by her willingness to place or accept any bets she believes
  to be favorable to her on the basis of those probabilities." {fms_qbism §I} The single
  consistency requirement: "an agent’s probability assignments must never place her in a
  position where she necessarily suffers a loss" {fms_qbism §I}. A measurement "is an action on
  the world by an agent that results in the creation of an outcome — a new experience for that
  agent" {fms_qbism §I}. "a quantum state assignment is also a personal judgment of the agent
  assigning that state" {fms_qbism §I}. On relativity their claim is of compatibility, not
  derivation: "there is no clash between quantum mechanics and special relativity"
  {fms_qbism §I}.
- **Fuchs and Schack, "Quantum-Bayesian coherence"** `[part]`. "we show how to view the Born
  Rule as a normative rule in addition to usual Dutch-book coherence"
  {fuchs_schack_coherence abstract}; it "should be seen as an empirical addition to Bayesian
  reasoning itself" {fuchs_schack_coherence abstract}. The opponent in the coherence argument
  is a bookmaker: "A Dutch bookie asks him to commit on various unconditional and conditional
  lottery tickets." {fuchs_schack_coherence §II} The rewriting of the Born rule uses a special
  reference measurement whose existence in every dimension is a conjecture; the text says the
  significance of the development "rests on this mathematical conjecture"
  {fuchs_schack_coherence section on SIC representations}.

#### 5e. Hardy's operational axioms — `[part: abstract and list of axioms]`

No agents, bets or payoffs; preparation, transformation and measurement devices, with
probabilities as limiting relative frequencies. "quantum theory can be derived from five very
reasonable axioms" {hardy_axioms abstract}. "Axiom 5 (which requires that there exist
continuous reversible transformations between pure states) rules out classical probability
theory." {hardy_axioms abstract} With K the number of real parameters fixing a state and N the
number of distinguishable states, classical probability theory has K = N and quantum theory
K = N². PROVEN in the paper (derivation not read). Evolutionary game dynamics tied to 3+1
spacetime: no; the parts read do not treat spacetime.

#### 5f. Selection applied to universes or to perception (not games between the units)

- **Smolin, cosmological natural selection** `[part]`. Units: universes labelled by the
  parameters of the standard models. Reproduction: "Black hole singularities bounce and evolve
  to initial states of expanding universes" {smolin_cns §2.2}. Fitness: "there is a fitness
  function f on P where f (p) is equal to the average number of black holes produced by a
  universe initiated in such a bounce transition" {smolin_cns §2.2}. Variation: "At each such
  creation event there is a small change in x leading to a small random change of x in P."
  {smolin_cns §2.2} Prediction: "Almost every small change in p from its present value either
  leads f (p) unchanged or leads to a decrease in f (p)." {smolin_cns §2.2} His stated use of
  it: "Its main importance is that it provides an existence proof that landscape theories can
  make falsifiable predictions." {smolin_cns §2.2} One empirical check he cites: "So far all the
  well measured neutron stars have masses between 1.3 and 1.45 solar masses." {smolin_cns §3}
  He quotes Peirce: "the only possible way of accounting for the laws of nature, and for
  uniformity in general, is to suppose them results of evolution" {smolin_cns §4}.
  Evolutionary game dynamics tied to 3+1 spacetime: no. The fitness of one universe does not
  depend on what other universes do, so it is selection without a game `[derived]`; the word
  "game" does not occur in the text; what is selected is parameter values, and in the parts
  read the dimension of spacetime is not among them.
- **Hoffman, Prakash, Prentner, "Fusions of consciousness" (2023)** `[part]`. Units: "conscious
  agents" posited outside spacetime. Dynamics: Markov chains, not a payoff-driven update. "We
  assume instead that subjects and experiences are entities beyond spacetime, not within
  spacetime. We make this precise in a mathematical theory of conscious agents, whose dynamics
  are described by Markov chains." {hoffman_fusions abstract} The link to physics is a defined
  map plus a proposal: "To project the Markovian dynamics of conscious agents onto scattering
  processes in spacetime, we define a new map from Markov chains to decorated permutations."
  {hoffman_fusions abstract} "We propose that spacetime and scattering processes are a data
  structure that codes for interactions of conscious agents" {hoffman_fusions abstract}. The
  status words are theirs: "we conjecture how to relate spacetime-physics to the combination
  and fusion of conscious agents" {hoffman_fusions §1}; "we conjecture an agent–particle
  correspondence" {hoffman_fusions §7}; "It will be intriguing to see how physical properties
  such as mass, momentum, and spin arise as projections" {hoffman_fusions §7}. Evolutionary
  game theory enters as an argument about perception, in a section titled "Evolutionary Games":
  "We explain, in Section 3, how evolutionary games reveal that our perceptions of space, time,
  and objects are no more than a user interface that guides adaptive action."
  {hoffman_fusions §1} "Simulations and theorems using the tools of evolutionary game theory
  reveal a counterintuitive result: the probability is zero that any sensory system has ever
  been shaped to report any true structures of objective reality" {hoffman_fusions §3}. An
  obligation they state for their own programme: "Additionally, we must show that this deeper
  reality looks like quantum field theory and evolution by natural selection when it is
  projected onto spacetime." {hoffman_fusions §4} Evolutionary game dynamics tied to 3+1
  spacetime: no, in the parts read. The game-theoretic result is used to argue that spacetime
  is not fundamental; the proposed map to spacetime physics starts from Markov chains; a search
  of the text for "3+1", "four-dimensional" and "dimensions of spacetime" found nothing.
- **Zurek.** See §4. The selected units are states of a system, the selector is the
  environment, and his 2003 review frames objective existence with a two-party "game" between
  a record keeper and a spy. It is not an evolutionary game with payoffs, and spacetime is not
  derived.

### 6. Non-invertible symmetry or polar decomposition and games or selection

Nothing found. An arXiv search for "non-invertible" together with "game theory", "evolutionary
game" or "replicator" returned one unrelated paper on combinatorial bidding games. A Crossref
search for "non-invertible symmetry game theory" returned only papers on non-invertible symmetry
in field theory and lattice models. No source read in this lane mentions either term in
connection with games or selection. The search was not carried further, as the task directed.

## Part II. Beside his words

Each block gives his sentence exactly as in `BRIEF-2.md`, then lines of source material. Every
line is `[mine]`: the setting-beside is mine, not the sources'.

**"We must maximally use evolutionary game theory"; "So quantum game theory"**

- `[mine]` Three constructions carry the name "quantum" with evolutionary or replicator
  dynamics, and they differ in what the state is: classical frequencies with a quantum-computed
  payoff table (§1a–1c); a matrix built from classical frequencies (§1d); one density matrix
  per player (§1e–1g).
- `[mine]` The 2 November 2026 revision by Iqbal and Toor of their own 2001 paper: "All results
  concern the MW payoff protocol and its classically simulable family of bimatrix games; none
  constitutes evidence of an inherently quantum evolutionary advantage."
  {iqbal_replicator abstract}
- `[mine]` Lotidis et al.: "The study of game-theoretic learning in this quantum setting is
  still in its infancy, so it is not clear at this stage what can be expected by quantum
  players with bounded rationality." {lotidis_learning §7}
- `[mine]` Where an advantage is proven it is under stated information conditions: private
  questions from a referee, no communication after they are issued, a shared entangled state
  prepared beforehand (§3).

**"now what if we wanted to do basically simulations of quantum game theory?"**

- `[mine]` What has been run on hardware (§2): single circuits of two to five qubits, with the
  experimenters applying both players' operations and estimating payoffs for strategy pairs
  fixed in advance. Solmeyer et al. on the earlier experiments: "This amounts to a type of
  benchmarking of the performance of the quantum computer under the framework of game theory."
  {solmeyer_iontrap §I}
- `[mine]` What has been run on classical computers: Kay et al.'s three-agent game over ten
  million rounds with a measurement each round; network simulations with a few quantum moves
  (§1h); numerical integration of the density-matrix learning dynamics (§1e, §1f).
- `[mine]` Lotidis et al. on size: computing equilibria is hard and "the dimensionality of a
  quantum game is exponential in the number of qubits available to each player"
  {lotidis_learning §1}.
- `[mine]` Flitney and Abbott on what full coherence does to a repeated game: "Maintaining
  coherence throughout the game removes the dynamic aspect since the players can get no
  information on the success of previous moves." {flitney_decoherence §4}

**"how do we turn this model into something that, using quantum evolutionary game theory, maps
back to 3+1 in an explanatory or predictive way?"**

- `[mine]` No source found in this lane does this (§5, opening statement; searches listed
  below).
- `[mine]` Relativistic quantum games take spacetime as given and compute its effect on a game:
  "We show that the dominance of the quantum player ceases in the presence of acceleration of
  the noninertial frame." {khan_noninertial §1}
- `[mine]` Wheeler states the aim of deriving space and time, without a mechanism: "We must
  derive time — and time only in the continuum idealization — out of it. Likewise with space."
  {wheeler_itfrombit §19.3}
- `[mine]` Hoffman, Prakash and Prentner state a map from agent dynamics toward spacetime
  physics as a conjecture, with Markov chains as the dynamics: "we conjecture an agent–particle
  correspondence" {hoffman_fusions §7}.
- `[mine]` Smolin's selection on universes yields a prediction about parameter values, not about
  dimension: "Almost every small change in p from its present value either leads f (p)
  unchanged or leads to a decrease in f (p)." {smolin_cns §2.2}

**"ok now put multiple agents in the same factspace so their probes change what the others get
back. keep the geometry fixed and see what strategies actually evolve, classical vs quantum."**

- `[mine]` Kay, Johnson and Benjamin compare a classical and a quantum version of one game by
  removing the entangling gates from the same circuit and restricting both to three moves, and
  report that which does better depends on memory length and on the reliability of the qubit
  source: "For small m the classical game performs better, while for intermediate m the
  relative performance depends on whether the source of qubits is ‘corrupt’."
  {kay_evol abstract}
- `[mine]` In nonlocal games a referee's question to one player and the other player's answer
  are linked only through the shared state; the players "are not permitted to communicate after
  receiving s and t" {chtw §2}.
- `[mine]` Zurek's review describes observers and environment drawing on the same system: "The
  observer and the environment compete for the information about the system." {zurek_rmp §I.C}
- `[mine]` Iqbal and Abbott (2026) on what counts as a different strategy when strategies form
  a continuum: "An ESS must resist every distinct mutant, so the criterion by which two
  strategies count as distinct is part of the model." {iqbal_2026_ewl §1}
- `[mine]` Lotidis et al. on what can be an attractor when states are density matrices: "under
  FTQL, mixed states are inherently fragile, and only pure quantum states can be consistently
  attracting" {lotidis_learning §1}.

**"ok now make the agents learn from the replies they actually get, without knowing the
matchup."**

- `[mine]` Kay et al.'s agents update only from their own payoffs: "each player holds a ‘moving average’" {kay_evol p.2} of her payoffs, and
  mutates when it falls below a threshold (quoted in §1h).
- `[mine]` The learning dynamics of §1e–1f update each player's density matrix from that
  player's own payoff gradient; in two-player zero-sum games with an interior equilibrium the
  proven outcome is recurrence, not convergence: "the dynamics do not converge to equilibrium
  (in the day-to-day sense) but rather exhibit a weaker form of approximate periodicity known
  as Poincaré recurrence" {jain_mmwu §1}.
- `[mine]` In the Bayesian-game reading of Bell tests, a player "does not know which question
  the other observers receive" {brunner_linden p.3}.

**"because lo and behold the game theory primitive is indeed a theory of everything, which is
that simulations are on loop everywhere all the time. for von neuman i suppose the leap was
that information symmetry was the mechanism and that hadn't yet been generalized?"**

- `[mine]` Hidalgo: "Quantum mechanics could be a much more general theory that we had thought.
  It could encloses theories like EGT and evolutionary dynamics" {hidalgo_qrd §VII}. Status in
  that paper: argued from a formal correspondence.
- `[mine]` Zurek's closing question, which he leaves open: "Is Quantum Darwinism (a process of
  multiplication of information about certain favored states that seems to be a “fact of
  quantum life”) in some way behind the familiar natural selection?" {zurek_qd §V}
- `[mine]` Prevedel et al., in passing: "It has even been argued that performing experiments in
  physics can be viewed as simply playing a “game” against nature in which the observer tries
  to maximize the information obtained from the system under consideration."
  {prevedel_oneway §1}

**"donald hoffman has said repeatedly that game theory is the best we've got in quantum to show
predictability (or something like this)"**

- `[mine]` In the one Hoffman paper read here, evolutionary game theory is used for a claim
  about perception, not about quantum predictability: "Simulations and theorems using the tools
  of evolutionary game theory reveal a counterintuitive result: the probability is zero that
  any sensory system has ever been shaped to report any true structures of objective reality"
  {hoffman_fusions §3}. Nothing matching his recollection was found in the parts read; the
  paper was read in part.

**"What I want is for a stable environment outside timespace to be able to have the SIMULATIONS
THEMSELVES be the tests for what rules etc. the geometry is the invariant"**

- `[mine]` Wheeler's "No laws": "the laws of physics cannot have existed from everlasting to
  everlasting. They must have come into being at the big bang." {wheeler_itfrombit §19.3}
- `[mine]` Hoffman et al. posit agents "beyond spacetime, not within spacetime"
  {hoffman_fusions abstract}.
- `[mine]` Müller: "“Now” and “next” are understood as purely first-person notions, not related
  to any external notion of time or clock." {mueller_law §3}
- `[mine]` Smolin quoting Peirce: "the only possible way of accounting for the laws of nature,
  and for uniformity in general, is to suppose them results of evolution" {smolin_cns §4}.

**"there is only one type of expression. expressions don't impose their adjudication on other
expressions ... who is the judge? ... it's a question of, in the toy world we build, what is
evolutionarily adaptive? i am not prepared to answer this just yet. i do know that it is both
deterministic and thermodynamic. it is information-theoretical, the way a bit is causally
related to thermodynamics. in many respects this is obelisk's Big Question."**

- `[mine]` In the quantum-game sources a referee is part of the definition: Jain et al.'s
  players send states "to a referee, who then performs a measurement on these two states to
  determine their payoffs" {jain_mmwu §2.2}; in nonlocal games the referee draws the questions
  and checks a predicate (§3).
- `[mine]` In Zurek's account the environment has that place and no party sets a payoff: "The
  environment acts as a persistent observer, dominating the game with frequent questions,
  always about the same observables, compelling both R and S to focus on the einselected
  states." {zurek_rmp §VI.A} What he calls fitness is a count of records: "Redundancy is the
  number of independent fragments of the environment that supply almost all classical
  information about S" {zurek_qd §II}.
- `[mine]` The criticisms of that account concern what is assumed before any selection: Fields
  argues that it is assumed, not derived, that the many records are records of one and the
  same system; Kastner argues that the division into a system and independent environment
  subsystems is assumed (§4, their sections).
- `[mine]` In QBism there is no outside judge of an agent's probabilities, only a coherence
  requirement on the agent's own bets: "an agent’s probability assignments must never place her
  in a position where she necessarily suffers a loss" {fms_qbism §I}.
- `[mine]` Hidalgo ties his "quantum replicator" picture to entropy: "The natural trend of a
  physical system is to its maximum entropy state." {hidalgo_entropy abstract} Jain et al.'s
  conserved quantity is information-theoretic: the summed quantum relative entropy to
  equilibrium (§1e).

**"Did you get anything on merging? Deep intuition is that the winner should maybe get a tag,
or maybe be able to acquire certain constituent parts of the loser, idk. Maybe both/neither.
Idk"**

- `[mine]` The only source in this lane that treats units joining is Hoffman, Prakash and
  Prentner, whose abstract lists "(1) agents combine into more complex agents, (2) agents fuse
  into simpler agents, and (3) qualia fuse to create new qualia" {hoffman_fusions abstract}. There is no winner or loser in that construction.
- `[mine]` In the quantum-game and quantum-Darwinism sources read, nothing is acquired from a
  losing unit; in Zurek's 2009 text what the favoured states gain is copies in the
  environment, "at the expense of their complementary competition" {zurek_qd §V}.

## Looked for and not found

Searches made (generic terms and author names only): the arXiv API (about thirty queries); the
Crossref works API (eight queries); one general web search for each of three questions. The
OpenAlex API returned a rate-limit error for every query (shared daily budget exhausted), so it
contributed nothing.

- **Evolutionary game dynamics tied to the emergence or dimension of spacetime.** arXiv queries
  combining "game theory" with "emergent spacetime" / "emergence of spacetime"; "evolutionary
  game" with "quantum gravity"; "evolutionary game" with spacetime and emergence; "quantum
  game" with "black hole" / "Schwarzschild" / "gravitational field"; "nonlocal game" with
  relativistic and causal: no relevant paper. A web search for evolutionary game theory and
  3+1 dimensions returned evolutionary quantum game papers and one unrelated cosmology preprint,
  and nothing joining them. Not found is not the same as does not exist.
- **Quantum games in curved spacetime.** Only the two flat-spacetime, accelerated-frame papers
  of §5a, plus one withdrawn preprint.
- **A replicator equation of Lindblad (open-system) form.** arXiv query "replicator" with
  "Lindblad": nothing relevant.
- **Any experiment that ran an evolutionary, repeated or learning quantum game on quantum
  hardware.** Not found in the experiments read or in the search results.
- **J.-L. Chen, L. C. Kwek, C. H. Oh, "Noisy quantum game" (2002).** Confirmed to exist through
  Crossref (doi 10.1103/physreva.65.052320); no arXiv copy found by title or author search.
- **Wheeler's own description of the "surprise version" of twenty questions.** Not in the 1989
  paper beyond the one sentence; it is in his reference [89].
- **A published link between non-invertible symmetry or polar decomposition and game or
  selection dynamics.** Not found (§6).
- **Hoffman on game theory and quantum predictability.** Not found in the one paper read in
  part.
- **In Brunner and Linden (arXiv v1): fair or unfair equilibria, social welfare, or a
  restatement of the van Enk–Pike objection.** Not in that text (reading agent's report).

## Not read

Downloaded and not read, or not obtained:

- Iqbal and Toor, "Evolutionarily stable strategies in quantum games" (2001): read by the first
  pass (G2), not re-read. The 2001 and 2004 versions of "Equilibria of replicator dynamics in
  quantum games". Iqbal and Toor, "Stability of mixed Nash equilibria in symmetric quantum
  games"; Iqbal and Cheon, "Non-factorizable joint probabilities and evolutionarily stable
  strategies in the quantum prisoner's dilemma game"; the Iqbal–Cheon review beyond keyword
  passages.
- Hidalgo, "Quantum games and the relationships between quantum mechanics and game theory" and
  his other papers; the end of "Quantum games entropy".
- Gafiychuk and Prykarpatsky on replicator equations as nonlinear von Neumann equations (cited
  by Hidalgo).
- The appendices, and so the proofs, of Jain et al. and of Lotidis et al.; Lin et al. beyond
  §1; Jain and Watrous on time-average convergence; Bostanci and Watrous.
- Li et al. §§3–4 and 6; Pawela and Sładkowski, Hanauske et al., Díaz Agreda et al. beyond the
  abstract; Leung's last page; Yukalov and Sornette beyond the first paragraph.
- Prevedel et al.: the ends of several long paragraphs in §§2–4. Solmeyer et al.: all results
  sections. Kairon et al.: §§1–3 and most of §4. Flitney and Abbott: §3 and most of §4.
- Chen, Kwek, Oh (2002); Chen, Ang, Kiang, Kwek, Lo (2003); Johnson, "Playing a quantum game
  with a corrupted source" (2001). Schmid et al., four-player optical experiment; any
  experiments with human players on simulated quantum games.
- Wheeler's paper end to end, and his reference [89]. Müller: §2, §§4–6 and the theorems'
  proofs. Smolin: §4 in full. Hoffman, Prakash, Prentner: §§2, 5, 6 and the appendices in
  full.
- Deutsch: the derivation itself. Barnum et al.: §§II–IV. Wallace: the proof and the discussion
  of counter-examples. Kent: everything after the abstract. Fuchs, Mermin, Schack: §§II–VI
  beyond keyword passages. Fuchs and Schack: most of the paper. Hardy: the derivation. Fuchs,
  "QBism, the perimeter of quantum Bayesianism" (downloaded, not read).
- Zurek's 2003 review outside the sections listed in §4; the supplement of Brandão, Piani and
  Horodecki (which holds their proofs); the supplement of Zhu et al.; Zurek's later reviews.
- MIP* = RE beyond its abstract and §1.1–1.4.
- Works not obtained that bear on §5: Tegmark on the dimensionality of spacetime; Vanchurin and
  co-authors on the world as a neural network and evolution as multilevel learning; Wolfram's
  physics project texts; Fields and Glazebrook (2024).

Statements made from memory: none.
