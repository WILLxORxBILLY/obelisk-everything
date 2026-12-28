# Sweep 1: hidden state and sequence models (A1, A2, and E6 for these methods)

Agent-written 2026-11-12 (UTC) by the `skyfire` agent, a subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`. **tracker: pending** (no issue exists; the lead is asked to file it). Nothing here is adopted, no method or law is recommended, and nothing about another system is evidence about the theory. "Activation" in the sources (units firing, residual-stream values) is not Will's activation, and nothing below is read as it or as its measure.

**Records read.** C-040 to C-047 at commit `13bbce4b79d07f8d6c68b7dc786b1f45d339f445` of `claude/session-e13cf057-20261111` (the brief's ref). The branch moved during the run to `214cf9d7e13e0171944109834b0e83a40624fd62`: between the two, C-045 item 3 changed one sentence (the three-resting-state case is now said to be proved in Lean as C-049), and a new record C-049 ("Memory from the loop") was added; I read its statement section at `214cf9d7` and nothing else of it. Also read: `theory/CURRENT-POSITION.md` lines 13 to 29, 138, 241 (by search for "observation", "instance", "operative"); `records/runs/20261111-placement-methods/FINDINGS.md`; `records/runs/20261111-surface-questions/FINDINGS.md`. Not opened: the physics session's `threadC.md` named in `QUEUE.md` (another session's folder; the brief forbids it), and the pasted text itself, which is not in the repository. I could check the paste's claims only as `QUEUE.md` summarises them.

**How deep the reading went.** Pages were opened through a tool that returns a summary of the page, not its raw text, and for long pages only the first 100,000 characters. Locators below are the summariser's section and theorem numbers; they were not checked against raw text. Depth: ABSTRACT = the API's abstract only; PART = the summarised first part of the full text (sections named).

## Sources

| # | arXiv | Title (from the API) | Depth | Locators read |
|---|---|---|---|---|
| S1 | 1404.4210 | Nonparametric identification and maximum likelihood estimation for hidden Markov model | PART | §2, Thms 1–2, Cors 3–4, Examples 1–2 |
| S2 | 0811.4413 | A Spectral Algorithm for Learning Hidden Markov Models | PART | §§1, 2.1, 2.3, 3.1–3.2, 4.1–4.2, Lemma 3, Remark 5, Thms 6–7, App. C (as summarised) |
| S3 | 1512.08269 | Statistical and Computational Guarantees for the Baum-Welch Algorithm | PART | §1, Thms 1–2, §4.1, §4.3, Cors 1–2, Fig. 1(a) |
| S4 | 2301.09519 | A New Approach to Learning Linear Dynamical Systems | PART | §1, Remark 1.3, Thm 1.2, Thm 1.4, Defs 4.2–4.4, Def 5.10, Fact 5.13, App. A |
| S5 | 1404.1371 | Multiple Testing for Neuroimaging via Hidden Markov Random Field | PART | §2 (Eqs 1–3), §3, §3.1 (Eqs 5–12), Web Apps A–D as cited in text |
| S6 | 2405.07987 | The Platonic Representation Hypothesis | PART | §§2.1–2.5, 3.1–3.3, 4.1–4.2, 6, App. F.2 as cited |
| S7 | 2604.18572 | Back into Plato's Cave: Examining Cross-modal Representational Convergence at Scale | PART | §§3.2.1, 3.2.3, 3.2.4, 4 |
| S8 | 2602.14486 | Revisiting the Platonic Representation Hypothesis: An Aristotelian View | PART | confounders, calibration, results, limitations (section numbers not returned) |
| S9 | 2405.15943 | Transformers represent belief state geometry in their residual stream | PART | data, theory, results, limitations (section numbers not returned) |
| S10 | 2406.03689 | Evaluating the World Model Implicit in a Generative Model | PART | §2 (Def 2.1, Prop 2.3, §§2.2–2.4), §3 (Tables 1–2), §4 (Tables 3–4), §5 |
| S11 | 2507.06952 | What Has a Foundation Model Found? Using Inductive Bias to Probe for World Models | PART | §2, §2.3, §3 (Fig. 4, Table 1), §4 (Table 2), §6 |
| S12 | 1207.2064 | About the posterior distribution in hidden Markov models with unknown number of states | ABSTRACT | |
| S13 | 1212.0352 | A comparison of some criteria for states selection in the latent Markov model for longitudinal data | ABSTRACT | |
| S14 | 1110.0356 | Asymptotic properties of the maximum likelihood estimation in misspecified hidden Markov models | ABSTRACT | |
| S15 | 1312.4551 | Comparative Analysis of Viterbi Training and Maximum Likelihood Estimation for HMMs | ABSTRACT | |
| S16 | 2103.11821 | Regenerativity of Viterbi process for pairwise Markov models | ABSTRACT | |
| S17 | 1001.4499 | The Highest Expected Reward Decoding for HMMs with Application to Recombination Detection | ABSTRACT | |
| S18 | 1203.0683 | A Method of Moments for Mixture Models and Hidden Markov Models | ABSTRACT | |
| S19 | 1609.00978 | Local Maxima in the Likelihood of Gaussian Mixture Models | ABSTRACT | |
| S20 | 1210.4864 | Graph-Coupled HMMs for Modeling the Spread of Infection | ABSTRACT (full-text page redirected; not followed) | |
| S21 | 1805.09757 | Geographical Hidden Markov Tree for Flood Extent Mapping | ABSTRACT | |
| S22 | 1102.4210 | A dynamic nonstationary spatio-temporal model for short term prediction of precipitation | ABSTRACT | |
| S23 | 2106.05092 | Markov-Switching State-Space Models with Applications to Neuroimaging | ABSTRACT | |
| S24 | 2305.15925 | On the Identifiability of Switching Dynamical Systems | ABSTRACT | |
| S25 | 1609.00864 | Identifiability of linear dynamic networks | ABSTRACT | |
| S26 | 1501.06502 | Granger causality for state space models | ABSTRACT | |
| S27 | 2102.10487 | Divergent Predictive States: The Statistical Complexity Dimension of Stationary, Ergodic Hidden Markov Processes | ABSTRACT | |
| S28 | 1011.2969 | Inferring hidden Markov models from noisy time sequences: a method to alleviate degeneracy in molecular dynamics | ABSTRACT | |
| S29 | 2609.27252 | What Converges in the Platonic Representation Hypothesis? Structure over Geometry | ABSTRACT | |
| S30 | 2605.28870 | Representation Alignment Rests on Linear Structure | ABSTRACT | |
| S31 | 2611.12869 | Where Does Alignment Emerge and What Does It Mean? A Closer Look at the Platonic Representation Hypothesis | ABSTRACT | |
| S32 | 2507.01098 | Proof of a perfect platonic representation hypothesis | ABSTRACT | |
| S33 | 2210.13382 | Emergent World Representations: Exploring a Sequence Model Trained on a Synthetic Task | ABSTRACT | |
| S34 | 2309.00941 | Emergent Linear Representations in World Models of Self-Supervised Sequence Models | ABSTRACT | |
| S35 | 2403.06963 | The pitfalls of next-token prediction | ABSTRACT | |
| S36 | 2102.12452 | Probing Classifiers: Promises, Shortcomings, and Advances | ABSTRACT | |
| S37 | 2005.00719 | Probing the Probing Paradigm: Does Probing Accuracy Entail Task Relevance? | ABSTRACT | |
| S38 | 1210.8440 | Large Scale Language Modeling in Automatic Speech Recognition | ABSTRACT | |
| S39 | 2007.00810 | On Linear Identifiability of Learned Representations | ABSTRACT | |

Classic sources (Baum's papers, Viterbi 1967, Rabiner's tutorial, Kalman 1960, Jelinek's and Brown's language-model work, Kruskal 1977) are not in the index and were not opened. Where they are named below it is through an opened source that restates them (S1 restates Kruskal and Gassiat–Cleynen–Robin; S2 restates the hardness result attributed to Terwijn 2002; S4 restates Kalman), or the statement is marked "recalled".

---

## A1. Hidden-state models: hidden regimes behind an observed series; Baum–Welch; Viterbi

### 1. What the method is

**Objects.** A hidden chain of K states with transition matrix (S2 writes T, m×m; S1 writes Γ) and an initial distribution; at each time an observation is drawn from a distribution that depends only on the current hidden state (S2's observation matrix O, n×m; S1's state-dependent distributions F₁…F_K). Given the states, observations are independent (S5 §2 Eq. 2 for the spatial case; S13 abstract for the longitudinal case). The continuous counterpart is the linear state-space model, x_{t+1} = A x_t + B u_t + w_t, y_t = C x_t + D u_t + z_t, with x hidden and y observed (S4 §1, Model 4.1); the Kalman filter is its forward recursion (S4's abstract names it; "forward recursion" is recalled). Regime-switching models put a hidden discrete chain over the parameters of an observed series (S23, S24 abstracts).

**Fitting (Baum–Welch).** Expectation–maximisation specialised to the hidden chain. The E-step computes, under the current parameters, the posterior chance of each hidden state at each time and of each pair of consecutive states, by the forward–backward recursion; the M-step re-estimates emission and transition parameters from those posteriors, separately because the objective splits (S3, description of the algorithm and §4.1).

**Decoding (Viterbi).** The path of hidden states with the highest posterior probability as a whole (S16 abstract). It is not the same as picking the most probable state at each time; several limitations of Viterbi decoding are documented and alternative decoders exist (S17 abstract). "Viterbi training" (fit by maximising the probability of the single best path instead of the likelihood) behaves differently from maximum likelihood: in an exactly solvable case the likelihood is continuously degenerate while the Viterbi objective has finite degeneracy, and in general Viterbi training can be worse but still recovers most parameters (S15 abstract).

**Guarantees and their hypotheses.**

- *Identification up to relabelling.* If the transition matrix has full rank and is ergodic, and the state-dependent distributions are all distinct (not necessarily linearly independent), the joint law of 2K+1 consecutive observations from a stationary start identifies the transition matrix and the state distributions, and the number of states, up to permutation of the state labels (S1 §2, Thm 1, Cor 4; the paper's words: "up to label swapping"). With a general start, a longer block is needed (Thm 2). The proof follows Gassiat, Cleynen and Robin and rests on Kruskal's uniqueness of three-way decompositions (S1 §1 and appendix, as restated; originals not opened).
- *Where identification fails.* For every K there is a (K+1)-state ergodic chain of rank K, with two different sets of state distributions, giving identical observation laws (S1 Example 1). If several states have the same observation distribution (a lumpable chain), the full transition matrix is not identified (S1 Example 2). Whether an independent mixture with no time dependence is identified nonparametrically is not addressed in the part read; the summariser inferred that the full-rank condition excludes it, and that inference is not the paper's statement.
- *What can be learned efficiently.* Learning a hidden Markov model is hard in general under cryptographic assumptions (S2 §1, §2.3, attributing it to Terwijn 2002; S3 §1). Under a rank condition (O and T of rank m, positive start; S2 Conditions 1–2), a spectral method using only the statistics of single observations, pairs and triples learns parameters b₁, b_∞, B_x that equal the true operators only after an unknown invertible change of basis: B_x = (UᵀO) A_x (UᵀO)⁻¹, with the hidden belief vector mapped the same way (S2 Lemma 3, Remark 5). It guarantees the probabilities of sequences and the next-observation predictions (S2 Thms 6–7). It does not recover the hidden states, T or O; the authors call this learning the model "improperly", and say that recovering T and O on top of it is, they believe, generally unstable (S2 §1, App. C). Method-of-moments and tensor methods extend this to many mixture and hidden-Markov classes as an alternative to EM (S18 abstract).
- *Baum–Welch.* The likelihood is not concave and has far-away local optima that are also fixed points of the algorithm (S3 §1, Fig. 1(a)). For a two-state chain with Gaussian outputs, the first local guarantee: if the start lies in a ball around the truth, the iterates converge geometrically to a ball of statistical radius around it, not to the maximum-likelihood point (S3 Thms 1–2, Cors 1–2). It needs a large separation between the states' outputs relative to noise, and it needs the hidden chain to mix: a chain that stays in its state for a long time (near-certain staying) is excluded by the theory (S3 §4.1). For mixtures with three or more components, EM from random starts reaches bad critical points with high probability even when the components are well separated (S19 abstract).
- *How many states.* The likelihood-ratio statistic for an over-fitted hidden Markov model behaves non-standardly and is unbounded; consistent Bayesian estimation of the number of states needs conditions on the prior (S12 abstract). In one simulation study, penalised-likelihood criteria did better than classification-based criteria, which tended to underestimate the number of states (S13 abstract). A causal-state method infers the number of states, including states with the same output ("degenerate" states), without fixing the architecture first (S28 abstract).
- *Misspecification.* When no model in the family generated the data, the maximum-likelihood estimate is consistent for the member closest in the Kullback–Leibler sense (S14 abstract). It then names hidden states of the fitted model, not of the system.
- *Linear state-space models.* Parameters are recovered only up to a similarity transform (change of basis of the hidden state); what is identified directly are the "Markov parameters" D, CB, CAB, CA²B, … (S4 Remark 1.3, Def 5.10, Fact 5.13). Learning needs observability (the stack C, CA, …, CA^{s−1} of full column rank) and controllability; quantitatively, if the smallest singular value of the observability stack is below δ for every s, any method needs roughly 1/√δ samples to avoid constant error (S4 Defs 4.2–4.4, Thm 1.4). Marginally stable systems need special care (S4 App. A). Switching dynamical systems are identifiable, under the paper's conditions, up to affine maps of the continuous hidden variables (S24 abstract). In networks of linear modules, which links can be identified depends on where excitation and noise enter (S25 abstract). Linear state-space models stay in the same class under filtering, downsampling, aggregation and added observation noise (S26 abstract).

**Hidden-state models for a field at fixed places.**

- *Hidden Markov random field* (S5 §2, PART). A hidden binary state at each fixed voxel of a 3-D lattice, with an Ising-type prior over neighbours (six nearest voxels; parameters β for neighbour agreement and h for a background field), and an observation at each voxel that depends only on its own hidden state. The exact likelihood is intractable because the lattice's normalising constant cannot be computed; it is approximated by Gibbs sampling inside a generalised EM. The plain likelihood is unbounded and needs a penalty. Boundary voxels have fewer neighbours, so the model is not homogeneous and the theory had to be adapted. No formal identifiability analysis of (β, h) is given; starts matter (S5 §3.1 and the web appendices as cited there). Each voxel's posterior uses all voxels' data through the prior.
- *Coupled and graph-coupled hidden Markov models* (S20 abstract). One hidden chain per node, with each node's transition depending on other chains' states, here through the links of a graph. Inference details were not read.
- *Two-dimensional hidden trees* (S21 abstract): a hidden-Markov structure generalised from a sequence to a map, with direction-dependent (anisotropic) dependence in the hidden layer.
- *Dynamic spatio-temporal models* (S22 abstract): an autoregressive convolution over a field at irregular fixed points, with physically motivated advection, diffusion and convection, and the advection tied to an outside wind field.
- *Switching state-space models for many fixed channels* (S23 abstract): hidden regimes over a high-dimensional state-space model; the number of possible regime sequences grows exponentially.

**Failure modes, collected.** Label switching (always); non-identification under rank deficiency or equal output laws (S1); local optima and dependence on starts (S3, S19, S5); a sticky hidden chain, outside the Baum–Welch guarantee (S3); an over-fitted number of states (S12); misspecification giving the nearest model's states (S14); for state-space models, similarity ambiguity and poor observability (S4); for fields, an intractable normalising constant and boundary inhomogeneity (S5).

### 2. What it would need from an application

- **A record of the right kind.** Amounts at fixed places over time, at regular steps, long enough to estimate the joint law of several consecutive observations (S1 needs 2K+1 in a row); stationarity or a known start (S1 Thm 1 against Thm 2); a hidden chain that mixes (S3); outputs that differ between states (S1 A2; S3 separation). A field model needs the neighbour structure of the places (S5).
- **What the theory can supply.** Fixed places and their links (C-046; W-090, W-093: a cell is one fixed spot, like a voxel, which is exactly S5's setting). Which places can share a patch (C-041 items 4 and 5), giving a block structure for a coupled model. Candidate hidden quantities: the stores beneath patches (C-040, C-045), the inside's weights (C-047), the heading of what is travelling (C-042, C-043), whether a loop is silent or lit (C-044; C-049's silent and lit states).
- **What the theory does not supply.** An observation model with noise. The records' laws are deterministic; every method here needs a stated chance law for the observation given the hidden state. The placement findings already note that "a model of their noise" for amounts at fixed places is "not yet derived" (`records/runs/20261111-placement-methods/FINDINGS.md` section 4). It also supplies no number of hidden states and no rule for naming them.

### 3. Where it meets what is on file

Agent judgments throughout this subsection unless a source is cited.

**The approved text's state and observation: SAME in kind.** The approved text: "An instance is a point-in-time observation of state. Observation and estimation are distinct from the state observed" (`theory/CURRENT-POSITION.md` line 29). A hidden-state model is the formal form of exactly that separation: the hidden state, the observation drawn from it, and (S9) a third object, the observer's belief over hidden states given the observations so far, which is an estimate and differs from both. Two further points the sources add. (a) Different estimates of the same state disagree: the Viterbi path, the most probable state at each time, and the posterior itself are three estimates (S16, S17). (b) The belief space can be larger and more intricate than the hidden state space itself (S9: belief points form a fractal set in the simplex; S27: optimal predictors of finite hidden-Markov sources are generically infinite-state). So "the state" and "what the observer can know of it" are different objects with different geometry. I do not equate any of these with the approved text's "reading" (which represents state over a window under the State Law, line 138); whether a smoothed posterior could be one is not for this sweep.

**C-047 (what the outside can learn of the inside): RELATED, and the literature sharpens it in three ways.**

- *Relabelling.* Inside weights ↔ hidden state; outside places' readings ↔ observations; the kernel matrix from inside points to reading places ↔ the observation map C (or O).
- *Item 2 (hidden by counting) is a one-time statement.* With fewer reading places M than inside points N, one snapshot leaves an N − M dimensional family of signed changes invisible. In a state-space model, readings over s steps of an inside that changes by a known linear law A determine it exactly when the stack C, CA, …, CA^{s−1} has full column rank (observability; S4 Defs 4.2–4.4). With dynamics, M places can see an N-dimensional inside with N > M. A static inside (A the identity) gains nothing from repetition, so C-047 item 2 is the static case of non-observability. **Candidate theorem (not proved, not in Lean):** for an inside that changes by a known linear law, the readings at the outside places over N steps determine the inside's weights if and only if the observability stack has rank N; C-047 item 2 is the case A = identity. S4 Thm 1.4 adds that near-unobservable insides need very many records.
- *Item 4 (the mirror) and the record's own caveat that it holds "label by label".* Identifiability results in this literature are always "up to" a group: permutation of state labels (S1), similarity transforms (S2, S4), affine maps (S24). C-047's mirror is one such symmetry of the readings. Stating C-047's results as "the readings determine the inside up to the group G" would put them in the literature's form and would say what an application must fix from outside. This matches the placement findings' row that inner-product representations are pinned only up to an invertible linear map (`placement-methods/FINDINGS.md` section 1).
- *The record's open item* ("Not proved: that the weights can be recovered when there are enough well-placed readings"). The hidden-Markov identification route (S1, via Kruskal's three-way uniqueness) is a known source of generic recovery results from enough consecutive observations. It is a lead for a proof, not a proof, and it needs the time structure that C-047's static setting lacks.
- *Item 3 (what is hidden has both signs).* No direct counterpart was found in the sources read. My reading: it is the static non-negative case of "a change that only adds is always observable".

**C-040 (the surface ledger): RELATED; a consequence worth stating.** The book balances: the change of everything held at places and in stores equals supply minus losses (item 1). If supply and losses are recorded or known to be zero, then the total held in the stores is known from the outside at every time (total held minus the places' amounts), while its split among patches is not (C-047). So the ledger makes one combination of the hidden state observable: its total. This is consistent with C-047 item 3 (pure growth of the inside always shows). It fails as soon as stores dissipate by amounts not recorded, which C-040 allows. This is my derivation from item 1, not a theorem on file.

**C-045 and C-049 (the store; memory from the loop): RELATED.** A regime-switching or hidden-Markov model of a patch is a statistical stand-in for "how many resting states". Under C-045 items 1 and 2 a patch under fixed arrivals has one resting store, reached from every start. Under C-045 item 3 (softening) or under coupling to places (C-049: silent and lit attract nearby starts and the divide between them is a saddle), there can be two lasting states at the same outside supply. A fitted hidden-regime model would then show two long-lived regimes with rare switches. Two cautions from the sources: the deterministic laws on file switch only when pushed, so any switching in a fitted model comes from the noise model, which the theory does not supply; and a sticky regime is exactly the case the Baum–Welch guarantee excludes (S3). C-045 item 4 (stirring lowers the barrier but never crosses it) concerns a push to leave a resting state, which a hidden-regime model would see only as a rise in the chance of switching after sub-threshold input.

**C-044 (the loop): RELATED.** Silent and lit are two regimes. Below threshold (item 4) only silence exists; above it (item 5) a lit state exists; with a drive from inside (item 6) silence never exists. In hidden-regime terms: below the threshold the fitted model should need no lit regime; under a drive it should need no silent regime at any gain. Item 8 (directions independent through the surface) says a coupled hidden-Markov model across directions should need no coupling through the surface; coupling found is evidence about the inside, as the record says.

**C-041 (the cast): RELATED, as structure.** Items 4 and 5 give the block structure of any coupled or field model: places in different directions do not share surface patches (for cells, strictly). A coupled model built on the theory's own links would have zero cross-direction coupling at the surface, so it factorises by direction except through any term for the inside.

**C-042 and C-043 (the medium; waves on the lattice): SPECIAL CASE.** The two-heading walk is itself a hidden-state model. The heading (down or across) is a two-state Markov chain with switching chance a, transition matrix [[1 − a, a], [a, 1 − a]]. Its second characteristic value is 1 − 2a, which is exactly the decay of the heading imbalance in C-042 item 4 and C-043 item 7; the chance of never switching in d − 1 steps is (1 − a)^(d−1), C-042 item 2's cast-point share. When only arrivals are recorded and not headings, the heading is hidden and the switching chance is a hidden-Markov parameter. These identities are elementary and mine; they were not checked in the Lean.

**C-046 (expression on fixed places): RELATED, with a limit.** C-046's balanced law is linear in the amounts (checked in the Lean by the placement session). If every place's amount is recorded, nothing is hidden: the step operator A is estimated directly and none of the hidden-state machinery is needed. Hidden-state models enter only when some places, or the inside, are unrecorded. Then S4's result applies: only the similarity-invariant quantities are learned, unless the unrecorded part has a meaning fixed by the theory. S22's field model, with advection tied to an outside field, is a statistical cousin of C-046's field-biased law (item 4), in which the field sets the settled gradient. I note the resemblance only; I did not compare them in detail.

**"Whether A is operative as a hidden condition" (QUEUE hook): a poor fit, with the reason stated.** Formally, one could treat L1 (whether the axiom is operative) as a hidden binary regime behind outside records. Three things stand against it, and they are put here for Will, not decided for him. (i) The approved text: "The record does not supply an automatic identification or operativity detector", and identity, identification and operation "should not be collapsed into one observation" (`CURRENT-POSITION.md` line 17). A fitted hidden regime would be exactly such a detector. (ii) Label switching: the data never say which hidden regime is "operative". The name must come from a declared mapping outside the data (S1). (iii) In the approved text, "while A is operative, 0 < L2 ≤ 1" (line 118), and a known positive L2 means the window's A is operative (line 142). A regime-strength estimate would therefore drift toward a measure of L2, which is excluded here. For it to fit, an application would have to declare in advance which observable regime counts as operative, on grounds other than the fit, and keep any regime-strength number from being read as L2.

### 4. What it cannot give

- The meaning or label of any hidden state. Labels are arbitrary up to permutation (S1).
- Hidden coordinates. Only the similarity-invariant quantities (S2, S4) or quantities up to affine maps (S24), so no lengths, no angles, no position of A, no 45°. This agrees with the approved text: "Reliable extraction alone does not establish coordinates."
- The number of states, reliably, from finite records without a penalty or prior (S12, S13).
- The global optimum of the fit, in general (S2 §1; S3; S19).
- The system's hidden states under misspecification. It gives only the nearest member of the family (S14).
- A noise model. That is the application's choice and decides what "regime" means.
- Left free or set by convention: state labels, the basis of a continuous hidden state, the emission family, the number of states (by criterion), the neighbour structure in a field model (S5 used six neighbours by choice), and the start.

### 5. Predictions that could fail (none run; no data fetched)

Each is stated for a declared synthetic system first (CLAUDE.md principle 5), then for real records.

- **P1 (observability against counting; C-047).** With M outside places and an inside of N > M points, fit linear state-space models of hidden dimension k to the outside readings. *If the inside is static* (C-047 as stated), held-out prediction stops improving at k = M and further dimensions add nothing. *If the inside changes by a law the readings can see*, held-out prediction keeps improving up to the observability rank. It fails if a static-inside system shows gains beyond k = M, or if a system with an observable changing inside shows none.
- **P2 (the total store is visible, its split is not; C-040 with C-047).** In a record where supply and losses at the places are recorded and stores do not leak, the inferred total store follows recorded supply minus loss minus the change in place amounts, at every time. Two different arrangements of the same total give the same place records when readings are fewer than the inside points. It fails if place records separate two arrangements with the same total under those conditions (which would mean the encoding's reading map is not what C-047 assumes).
- **P3 (one resting state or two; C-045, C-049).** Hold the arrivals at a patch roughly fixed and fit hidden-regime models with 1, 2 and 3 regimes to the share it sends back, choosing by held-out likelihood or a penalised criterion (not a raw likelihood ratio, S12). Under hardening with loss alone (C-045 items 1 and 2), one regime is chosen after the transient, and runs from different starts end in the same regime. Under softening (C-045 item 3) or coupling to places that answer (C-049), runs from different starts can end in different long-lived regimes at the same outside supply. It fails for the hardening-only, fixed-light reading if two long-lived regimes are chosen at fixed arrivals.
- **P4 (threshold or drive; C-044).** Fit a two-regime (silent/lit) model across records at different gains. Under items 4 and 5, the lit regime's occupancy is zero below the threshold and positive above it. Under item 6 (driven), a silent regime is never needed at any gain. It fails if both a silent regime at low gain and a never-silent response appear in the same loop.
- **P5 (no coupling across directions through the surface; C-041, C-044 item 8).** A coupled hidden-Markov model whose regimes are per direction, with coupling allowed only through surface patches, needs zero cross-direction coupling; a factorised model predicts held-out records as well as the coupled one. If the coupled model predicts better, the coupling is either through the inside (as the record says) or the cast encoding is wrong for those places. The test says which only if the inside's coupling is modelled separately.
- **P6 (the heading is a two-state chain; C-042, C-043).** On simulated or recorded walk tracks, estimate the switching chance a in three ways: by Baum–Welch with the heading hidden; from the slope of the log cast-point share against distance (C-042 item 3); and from the decay rate of the heading imbalance, 1 − 2a. They agree within error under C-042's walk. They disagree if what is sent can be scattered back or if headings have memory beyond one step (a non-Markov heading).

### 6. Where the mapping breaks

- **Deterministic laws against chance laws.** Every theorem in S1 to S5 is about a chance process. The records' laws are deterministic. A hidden-state model of them needs an invented noise model, and the "regimes" it finds are partly the noise model's.
- **Stationarity and mixing.** S1 Thm 1 assumes a stationary start; S3 assumes a chain that mixes. C-045's runs are transients that converge, and C-049's lasting states are by construction long-lived. Neither stationary mixing nor stickiness is comfortable for the guarantees.
- **Discrete against continuous.** Hidden Markov models have finitely many hidden states. The stores and amounts in the records are continuous, so the closer analogue is a state-space model (S4), which is pinned only up to similarity.
- **Fixed places fit well; motion does not arise.** A field model on a voxel lattice (S5) is the closest match to W-090 and W-093. Its Ising prior is a coupling between neighbouring places; it is not built from A, so W-091 is not touched. It does have boundary inhomogeneity (S5), and the cone's region has an edge and a top.
- **What the paste says, as `QUEUE.md` summarises it.** "Hidden regimes behind observed series; Baum–Welch fitting; Viterbi most-likely path" is accurate as a description, with two loosenesses: the Viterbi path is the most likely whole path, not the most likely state at each time (S16, S17); and Baum–Welch is a local method with no general guarantee of finding the best fit (S2, S3). Whether any particular organisation used these methods is unverified and is not evaluated here.

---

## A2. Statistical language modelling: a stream of records as a sequence; next item given context; the line to large language models and the "Platonic Representation Hypothesis"

### 1. What the method is

**Objects.** A sequence of tokens from an alphabet. A model gives the chance of the next token given the preceding ones. The classic form is the n-gram model with smoothing, used for decades to rescore candidate transcriptions in speech recognition and candidate translations in machine translation; larger training sets and larger models lowered word error rates by 6 to 10 percent relative in one industrial report (S38 abstract; the history before it is recalled, not opened). Neural sequence models, and large language models, keep the same objective and replace the counting with a learned function.

**What next-item prediction learns about the generator. Established results, by hypothesis:**

- *For a known finite hidden-Markov source,* optimal prediction requires tracking the belief over the source's hidden states. Small transformers trained on such sources carry that belief linearly in their internal state. For one 3-state source the belief geometry (a fractal set in the simplex) is recovered by a linear map from the final layer; for a 5-state source it is recoverable only from all layers together. The belief also carries information about the whole future, not only the next token: belief distances fit with R² = 0.95, next-token distances with R² = 0.31 (S9). Hypotheses and limits stated there: small synthetic stationary ergodic sources, 3 to 5 states; linear probes; no test that the network carries out the update; real models are not optimal predictors. The belief geometry is the geometry of prediction, not the generator's state diagram, and the minimal predictive model can be larger than the generator (S9; S27).
- *For a source governed by a deterministic finite automaton,* recovering the world model is equivalent to exact next-token prediction in the limit (S10 Def 2.1, Prop 2.3). But next-token tests are weak in practice: a uniform random mover predicts a valid next move over 99 percent of the time on a large board while encoding nothing (S10 §2.2). On taxi routes, models with near-perfect next-token accuracy, and a linear probe recovering the current intersection over 90 percent of the time, had state-compression precision of 0.05 to 0.50, implied maps with impossible streets, and broke under detours (S10 §3, Tables 1–2). On Othello, a model trained on synthetic games came close to the true world model by the new metrics; one trained on championship games did not (S10 §4, Tables 3–4). Two states differ only at their "boundary", which may need long continuations to reveal (S10 §2.3, after Myhill–Nerode).
- *Inductive-bias probes.* A transformer predicting orbital positions with R² above 0.9999 did not acquire a bias toward Newtonian state. Fine-tuned to forces, it gave a different, wrong force law in each of five samples, never the inverse square (S11 §3, Table 1). Models seem to group states that share the same legal next tokens: task-specific heuristics in place of a coherent world model (S11 §4). The probe needs the world model specified in advance (S11 §6).
- *Emergent board states.* A sequence model trained on Othello moves carries a recoverable representation of the board, first found nonlinear and then linear in a "mine/theirs" encoding, and intervening on it changes the output (S33, S34 abstracts).
- *Cautions on probes.* Probes can find properties encoded above chance even when those properties are distributed as random noise, and probe accuracy does not show the model uses the property (S37 abstract; S36 abstract).
- *Where next-token training fails.* On some planning tasks, training with the true previous tokens fed in fails to learn an accurate next-token predictor at all; predicting several tokens ahead helps (S35 abstract).

**The Platonic Representation Hypothesis (S6, PART).** *Claim:* representations in different networks, across objectives, data and modalities, are converging toward "a shared statistical model of reality". This is a hypothesis, not a result (S6 abstract and §4). *Measure:* mutual k-nearest-neighbour overlap between the similarity structures two models induce on paired data (S6 §2, Apps A–B). *Evidence:* 78 vision models, where those that solve more tasks align more with each other; language–vision alignment rising roughly linearly with language-model score, with the best score about 0.16 out of 1; correlations with downstream tasks. All correlational (S6 §§2.2–2.5). *Theory:* an idealised world of discrete events, each observation a deterministic bijective function of the events, and a contrastive learner whose dot-product kernel approximates pointwise mutual information. Because a bijection preserves that quantity, all modalities would converge to the same kernel (S6 §§4.1–4.2, App. F.2). The authors call the bijectivity assumption strict and say lossy or stochastic observations need a refined hypothesis (S6 §6). Proposed pressures: many tasks, capacity, simplicity bias, all offered as hypotheses (S6 §3).

**Its standing.**

- *Critique, at scale* (S7, PART). Cross-modal mutual-neighbour alignment falls from 0.135 (k = 10) on 1,024 pairs to 0.008 on 15 million; same-modality alignment stays much steadier (S7 §3.2.1). The one-to-one pairing behind the evidence breaks down in many-to-many data (S7 §3.2.4). The rising trend does not hold for newer language models on reasoning benchmarks (R² from −1.75 to −0.58; S7 §3.2.3). What remains is coarse between-class agreement carried by a few leading patterns (S7 §4). The authors conclude that models trained on different modalities may learn representations equally rich but not the same.
- *Critique, on the measure* (S8, PART). Global spectral similarity scores are inflated by width (a null baseline of order d/n) and by taking the maximum over layer pairs. After a permutation-calibrated null, global trends largely vanish (for linear CKA the correlation with language-model rank falls from 0.86 to 0.45). Neighbourhood agreement survives; local distances do not. The authors propose the narrower "Aristotelian" hypothesis: convergence of which inputs are neighbours, not of distances or global geometry.
- *Partial replies* (abstracts only). Relational structure, meaning which samples are related, converges at both local and global scale after calibration, while metric geometry converges much less (S29). The trend persists for newer models when captions are clean and informative, but cross-modal alignment stays well below same-modality alignment (S31). Alignment is tied to linear object–attribute structure, and is improved by centring and normalisation (S30). A proof of "perfect" convergence up to rotation exists for deep linear networks trained with stochastic gradient descent, with six named ways it can break (S32). Discriminative models are identifiable in function space up to a linear map (S39), which is the same "up to a linear map" pin as the placement findings.

### 2. What it would need from an application

- A stream of discrete events, or amounts discretised, in an order. For fixed places this means either a sequence per place, or one sequence of whole-field snapshots, or events tagged with place. The theory supplies fixed places and links (C-046) and directions (C-041); it does not supply an alphabet, an order across places at one time, or a tokenisation of amounts.
- His statements that moments need not be ordered by time (QUEUE B1 hook; not read here) bear on whether "next" is defined at all. If records are not ordered in time, a next-item model needs an order from somewhere else. I flag this for sweep 4.
- For the world-model tests (S9 to S11), the application must declare the generator's state space in advance (S11 §6). In the theory's terms, that is a declared mapping from records to the theory's objects, which the approved text already requires of an application.

### 3. Where it meets what is on file

Agent judgments unless a source is cited.

- **C-047: RELATED, and it cuts against the hypothesis's theory.** The Platonic argument needs each observation to be a bijective function of the underlying events (S6 §4.1). C-047 item 2 says outside readings are *not* injective in the inside when reading places are fewer than inside points, and item 4 says one-direction readings cannot tell an inside from its mirror. So for outside records of the inside, the premise of S6's convergence argument fails by a proved theorem of the record. What S6's argument would predict for such records is not covered by S6 itself, which concedes this case needs "a refined hypothesis" (S6 §6). Prediction P9 below follows from this.
- **The approved text, "Reliable extraction alone does not establish coordinates": SAME direction as the literature.** S10 and S11 are worked cases of exactly that: near-perfect prediction and probe extraction with incoherent or absent underlying state. S9's linear recovery of belief geometry is extraction of the *predictor's belief*, not of the generator's coordinates. S37 shows extraction above chance from noise.
- **The approved text's state and observation: SAME in kind (as in A1).** A next-item model is an observer. What it can represent is at best the belief state, which is fixed by the observations and the generator together (S9).
- **C-042 and C-043: SPECIAL CASE for synthetic tests.** The two-heading walk is a 2-state hidden-Markov source, so S9's method applies directly: a next-step predictor trained on arrival sequences should carry the belief over the hidden heading. This gives a fully declared synthetic test bed from the records' own objects.
- **C-040, C-044, C-045, C-046: NOT directly.** Sequence models do not engage the ledger, the threshold or the settled pattern, except as generators of synthetic sequences for tests.
- **The placement findings (inner products pin a representation only up to an invertible linear map): SAME.** S8's result (neighbourhoods agree, distances do not) is an empirical counterpart, and S29 refines it.

### 4. What it cannot give

- Coordinates, lengths or angles of anything in the generator, from prediction alone (S10, S11; S8 on distances).
- Whether a model "has" the generator's structure, without a world model declared in advance (S11 §6).
- The convergence of representations as a fact. It is a contested hypothesis, and its theoretical premise (bijective observations) fails for the theory's outside readings (C-047).
- Anything about meaning; S6's "reality" is the statistics of co-occurrence under its assumptions.
- Left free: tokenisation, order, context length, the similarity measure and its calibration (S8), the k of neighbour measures, which must scale with sample size (S7 §3.2.1).

### 5. Predictions that could fail (none run)

- **P7 (belief, not state).** On a declared synthetic system built from the records (C-042's two-heading walk, or a hidden-regime version of C-044's silent/lit loop with a stated noise model), a next-step predictor trained on the observed sequences carries the posterior over hidden states linearly (S9's test), and that belief geometry differs from the hidden states' own arrangement. It fails if a linear map recovers the hidden states better than it recovers the beliefs, or neither.
- **P8 (prediction without the world model).** On the same synthetic system, next-step accuracy near the optimum coexists with low state-distinction scores (S10's metrics) for states that share the same next-step distribution but differ later. It fails if distinction is high whenever next-step accuracy is.
- **P9 (no convergence across readings that hide the inside).** Two predictors trained on outside records of the same inside from two different sets of reading places, each set fewer than the inside points, agree after calibration (S8) on neighbourhoods no better than on distances, and disagree on what each set cannot see (C-047 item 2). Predictors trained on one direction's records only are unchanged when the inside is swapped for its mirror (C-047 item 4). It fails if calibrated agreement on the hidden part exceeds the permutation null.

### 6. Where the mapping breaks

- **The paste's "line" from speech-recognition language models to large language models** (as `QUEUE.md` summarises it). The objective, the chance of the next item given context, is continuous across them (S38 shows large n-gram models in speech recognition). The line to the Platonic hypothesis is loose. That hypothesis concerns convergence of representations across models and modalities, measured on paired data, not sequence modelling of a stream of records. Its evidence is correlational and is contested in its strongest form (S7, S8), and its theory assumes bijective observations (S6 §4.1). Treating it as established would be unsupported by the sources read.
- **"A stream of records treated as a sentence"** presumes an order and an alphabet. For amounts at fixed places, both are the application's choices, and his statements on order (sweep 4) may remove time order.
- **The physics session's reading notes on the Platonic paper (`threadC.md`)** were not opened, so I cannot say whether this account agrees with them.

---

## E6 for these methods: "disregard the content; measure only the geometry of the network"; the four diagnostic questions

**What hidden-state models offer here (agent judgment; no source read on movements or coalitions).** Hidden-state models are content-blind by construction, since hidden states are unlabelled (S1). So they fit the paste's "disregard the content" in one sense. They do not measure the geometry of a network, however. A field or coupled model (S5, S20) needs the network given in advance as its neighbour structure. Of the four questions:

- *Hollow or cross-linked:* not answered by hidden-state models. That is sweep 5's topology.
- *Frustration rising:* not answered. Sweep 7. A hidden Markov random field with negative neighbour coupling is the nearest object, and S5 uses only an agreeing (β) coupling.
- *Communities phase-locked:* partly. A coupled hidden-Markov model can estimate whether regime switches in different groups of places co-occur more than chance (S20's coupling). That is co-switching of regimes, not phase-locking of rhythms (sweep 6).
- *Constant outside input needed:* answered most directly, and on file. C-044 item 6 against item 5, and the surface-questions worked example whose lit state needs outside supply (now C-049). The test: after the outside supply stops, does the lit regime persist (self-sustaining above the threshold) or decay at a rate set by the losses (driven)? Stated for any system; W-083 holds, and no human or political domain is needed.

**Where it breaks.** The approved text puts geometric meaning before domain language, and an application declares its mapping. "Disregarding content" does not remove the need for a declared mapping: the hidden states' names, the noise model and the network all have to come from outside the fit. The paste's claims about what predicts whether a movement lasts are its own assertions and are not checked here. No source on them was searched.

---

## Queries run (24 of a cap of 25)

1. identifiability of hidden Markov models from observed sequences
2. label switching problem in mixture and hidden Markov models
3. selecting the number of hidden states in hidden Markov models
4. Baum-Welch EM algorithm convergence local maxima hidden Markov models
5. spectral learning of hidden Markov models method of moments
6. coupled hidden Markov models spatial data
7. hidden Markov random field image segmentation
8. identifiability of linear state-space models from outputs
9. Platonic representation hypothesis
10. critique of representational convergence across neural network models
11. transformers represent belief state geometry of hidden Markov process
12. emergent world representations in sequence models trained on game move sequences
13. evaluating whether generative models learned a world model from next-token prediction
14. n-gram language models smoothing speech recognition statistical machine translation
15. Kalman filter observability linear dynamical system estimation
16. Markov switching regime models estimation identifiability
17. Viterbi decoding most likely state path versus posterior marginal decoding
18. inference in nonparametric finite state space hidden Markov models consistency
19. subspace identification state-space realization unique up to similarity transformation
20. dynamic spatio-temporal statistical models for fields observed at fixed locations
21. computational mechanics causal states optimal prediction of stationary processes
22. limitations of linear probing classifiers for interpreting neural representations
23. tutorial review of hidden Markov models forward-backward algorithm and applications
24. latent variable generative model of text explains word embeddings and linear analogies

**Allowance printed after the last call:** 7,938 remaining of 10,000. It fell by more than my own calls during the run (from 8,083 after my first query), because the other sweeps draw on the same account.

## Not covered

- Classic originals (Baum, Viterbi, Rabiner, Kalman, Jelinek, Kruskal); not in the index.
- Kalman filtering as such: its optimality and its relation to forward–backward are recalled, not read. Query 15 returned applied papers only.
- Inference details of coupled hidden-Markov models (S20's full text redirected and was not followed); hidden-Markov trees (S21) and spatio-temporal field models (S22, S23) at abstract depth only.
- Query 24's results (word-embedding latent-variable models) and query 23's results were not read beyond titles; nothing is said from them.
- Hidden semi-Markov models (explicit durations), which bear on sticky regimes; seen in results, not read.
- Whether any hidden-state method recovers a *continuous* store from a deterministic law with stated noise. No source found in the results; "not found" is not "does not exist".
- The paste's own text, and the physics session's `threadC.md`.

## Refusals

None. One redirect: `ar5iv.labs.arxiv.org/html/1210.4864` returned a 307 to `arxiv.org/abs/1210.4864`. I did not follow it; the paper is cited at abstract depth.

## PDFs

None fetched.

## Conduct

- Robots files read before first use: `arxiv.org/robots.txt` (crawl delay 15 s for all agents; `/abs` and `/html` allowed) and `ar5iv.labs.arxiv.org/robots.txt` (only `/log/` disallowed; no delay), each after a grant from the shared gate.
- 14 requests to arXiv hosts, each made after its own grant from the shared gate, one at a time.
- **Possible lapse:** on several requests the fetch followed the grant by some seconds, because I ran the gate in the background and then waited for its line. If another sweep was granted in that interval, my request and theirs may have been less than 15 s apart at arXiv. The gate spaces grants, not requests.
- The page-fetch tool's user-agent is the tool's own; I did not set or alter it. The search script identifies itself as an automated research script.
- The API key was never printed, copied or written.
- Queries were generic scientific phrases, with nothing about the project, its owner, its vocabulary, any fund or trading.
- Nothing committed; only this file was written.
