# C5. Open-endedness relative to an observer; selection by threshold, by many cases, under noise, delay and proxy

Lane C5, fourth pass (BRIEF-4 under the BRIEF-2 contract). 2026-11-30.

Marks. No mark = read in full at the URL given. `[part]` = the named sections read, the rest not.
`[snippet]` = a search-result excerpt only. `[derived]` = my own arithmetic from a source's stated
model; the model is the source's, the step is mine. `[mine]` = my setting-beside (Part II) or my
lifting into specification form (last section). Earlier lanes cover MAP-Elites, novelty search,
coevolution pathologies and POET (`G3-built-systems.md`), proper scoring rules (`P1-scoring-predictions.md`),
prequential prediction and Kelly (`P3-after-the-grade.md`), Manheim and Garrabrant's four Goodhart
variants (`P2-unknown-target-and-goal.md`, read in full there). None of that is repeated here.

## Read in full

| Key | Source | URL | What was read |
|---|---|---|---|
| HU24 | Hughes, Dennis, Parker-Holder, Behbahani, Mavalankar, Shi, Schaul, Rocktäschel, "Open-Endedness is Essential for Artificial Superhuman Intelligence", ICML 2024 (PMLR 235) | https://arxiv.org/abs/2406.04268 | All sections 1–5 and appendices A, B, C. Reference list skipped. |
| OMNI | Zhang, Lehman, Stanley, Clune, "OMNI: Open-endedness via Models of human Notions of Interestingness", ICLR 2024 | https://arxiv.org/abs/2306.01711 | Sections 1–6; appendices A, A.1, F (Algorithm 1), G (Algorithm 2), H, Q, R, S. `[part]`: prompt appendices B–E, oracle appendix M and supplementary plots L, N–P only glanced at. |
| EPIC | Faldor, Zhang, Cully, Clune, "OMNI-EPIC: Open-endedness via Models of human Notions of Interestingness with Environments Programmed in Code", ICLR 2025 | https://arxiv.org/abs/2405.15568 | Sections 1–7; appendices A–C, F–K (incl. G ablations, H human study, J retrieval, K hyperparameters and compute). `[part]`: D, E (long task listings), L, M (prompts, few-shot examples), N–P. |
| SCS16 | Soros, Cheney, Stanley, "How the Strictness of the Minimal Criterion Impacts Open-Ended Evolution", ALIFE 2016 | https://www.uvm.edu/neurobotics/pubs/pdf/2016_SorosCheneyStanley_HowTheStrictnessOfTheMinimalCriterionImpactsOpenEndedEvolution_ALIFE.pdf | Whole paper. (Read in place of Brant and Stanley 2017, which I could not obtain; see Not read.) |
| LC19 | La Cava, Helmuth, Spector, Moore, "A probabilistic and multi-objective analysis of lexicase selection and ε-lexicase selection", Evolutionary Computation 27(3), 2019 | https://arxiv.org/abs/1709.05394 | Whole paper. Tables 2–4 garbled in text extraction; numbers below are from running text or recomputed. |
| MG95 | Miller, Goldberg, "Genetic Algorithms, Tournament Selection, and the Effects of Noise", Complex Systems 9 (1995) 193–212 | https://content.wolfram.com/sites/13/2018/02/09-3-2.pdf | Sections 1–5.3. `[part]`: 5.4 onward (validation plots, applications) skimmed. |
| QYZ13 | Qian, Yu, Zhou, "Analyzing Evolutionary Optimization in Noisy Environments", arXiv v1 2013 (journal version Evol. Comput. 2018 not read) | https://arxiv.org/abs/1311.4987 | Sections 1–5 and theorem statements; appendix proofs not checked line by line. |
| SU88 | Sutton, "Learning to Predict by the Methods of Temporal Differences", Machine Learning 3:9–44 (1988) | http://incompleteideas.net/papers/sutton-88-with-erratum.pdf | Sections 1–4.3, 5.1, 5.2, 6.4, 7. `[part]`: 5.3, 6.1–6.3 skimmed. OCR is poor; equations below were checked against the proof text. |
| GSH22 | Gao, Schulman, Hilton, "Scaling Laws for Reward Model Overoptimization" (arXiv 2022; ICML 2023) | https://arxiv.org/abs/2210.10760 | Sections 1–5 and appendices A–C. Coefficient values exist only in figures, which did not survive extraction. |

---

## Part I. What the sources say, in their terms

### I.1 Open-endedness defined relative to an observer (HU24)

**State space.** A system S emits a sequence of artifacts X_t, t = 1, 2, …. An observer O holds a
statistical model X̂_t "which predicts an arbitrary future artifact based on its observations of
the artifacts it has seen up to time t", and a loss ℓ(X̂_t, X_T), written ℓ(t, T) (§2.1).

**Definitions (verbatim structure, §2.1).**
- Novelty: ∀t, ∀T > t, ∃T′ > T : E[ℓ(t, T′)] > E[ℓ(t, T)]. "there is always a less predictable
  artifact coming further in the future."
- Learnability: ∀T, ∀t < T, ∀T > t′ > t : E[ℓ(t′, T)] < E[ℓ(t, T)]. Conditioning on a longer
  history makes a fixed future artifact more predictable.
- "a system is open-ended from the perspective of the observer O if and only if it generates
  sequences of artifacts that are both novel and learnable" (§2.1). The expectation is "over any
  stochasticity in the artefacts" (footnote 1).

**Where interestingness lives.** "interestingness is represented in our definition by the
observer's choice of loss function ℓ" (§2.1).

**The one constraint on observers.** The loss "must be fixed in advance without any knowledge of
the system S. Otherwise, an observer O could find a system S to be open-ended purely by discarding
the artifacts from S and constructing its own" (§2.3, footnote 2).

**Horizon.** "any given observer will have some time horizon τ which bounds their observations";
"infinitely open-ended" if open-ended as τ → ∞, "finitely open-ended with time horizon τ" if for
t, T < τ (§2.3). Example: AdA is called "finitely open-ended with time horizon ≈ 1 month" because
"novelty starts to plateau after about 1 month of training" (§2.3).

**Observer dependence, stated as a feature.** Figure 1: a mouse finds aircraft designs novel but
not learnable; an aerospace student finds them both; "a superintelligent alien … might not find
the design novel". "the definition of open-endedness becomes objective given any fixed observer"
(App. A.2). Memory limits break learnability: once an observer forgets, "conditioning on a history
longer than an observer's recall doesn't necessarily make the current artifact more predictable"
(§2.3).

**Self-observation and proxy observers.** "there is nothing in our definition that rules out
self-observing open-ended systems"; "When the feedback from self-observation is used to improve
the system itself, we call the observer a proxy observer for it no longer sits outside the system"
(App. A.2). §3.1 proposes a proxy observer "which sits within the system and proactively guides it
to generate novel and learnable content for the true external observer."

**Negative and positive examples (§2.1, §2.4).** A noisy TV of uniform noise is learnable but
loses novelty once the model converges ("all that is left is aleatoric uncertainty, which is
collapsed by the expectation"); a TV switched to random channels is novel but "not learnable".
Foundation models trained on a fixed dataset are "not open-ended by our definition with respect to
any observer who can model their training dataset." AlphaGo, AdA and POET are offered as
open-ended for a human observer.

**Relaxations offered, not adopted.** A probabilistic learnability: ∀T, ∀t < T, ∀T > t′ > t :
P(ℓ(t′, T) ≥ ℓ(t, T)) < δ (App. A.2), and a compression form in which novelty is
|C_{h_t}(X_{T′})| > |C_{h_t}(X_T)| and learnability is |C_{h_{t′}}(X_T)| < |C_{h_t}(X_T)|, which
they "conjecture is equivalent under appropriate conditions" (App. B).

**Proved.** Nothing; it is a position paper. "Novelty and learnability give no guarantee of
coverage" (App. A.2). Related condition list: Soros and Stanley (2014) give four necessary
conditions, the first that "individuals must meet a minimal criterion in order to reproduce"; HU24
says its learnability requirement "can be seen as a generalisation of the minimal criterion"
(§2.2).

**Failure modes named.** Two open-ended systems "could negatively interact to cause neither to be
open-ended" (§4.5); open-ended systems "may rabbit-hole into the obscure theorems, useless
proteins" (§4.3); a system too far ahead "would no longer be open-ended for human observers, since
it would no longer be learnable" (§4.2).

### I.2 A model of interestingness as the filter (OMNI)

**State.** A task set T (finite: Crafter 15 + 90 "boring" + 1023 "extremely challenging"; BabyAI
1364 tasks) or a growing task set (AI2-THOR); per task t, an evaluated success rate p_raw(t), a
random-policy rate p_rdn(t), two moving averages p_recent, p_gradual; a sampling distribution D.

**Operator (Algorithm 1, App. F; formulas App. A).** Every N policy updates:
- p_norm(t) = (p_raw(t) − p_rdn(t)) / (1 − p_rdn(t))
- p_recent ← β p_norm + (1 − β) p_recent; p_gradual ← β p_recent + (1 − β) p_gradual; β = 0.1
- reweighting f(p) = (1 − p_θ) p / (p + p_θ (1 − 2p)), p_θ = 0.1
- learning progress LP(t) = |f(p_recent(t)) − f(p_gradual(t))| ("bidirectional", so forgetting counts)
- LP → z-score → sigmoid → normalise = p_lp
- a foundation model partitions T into interesting / boring (Algorithm 2, below); p_moi(t) = 1 if
  interesting, else 0.001; D ← p_lp ⊙ p_moi, renormalised.

Algorithm 2 (App. G): sort by smoothed success; repeat {add the highest-success uncategorised task
to "interesting"; prompt the FM to mark remaining tasks "boring" relative to the interesting set}
until all are placed.

**Measured (§4.3, §5.6).** PPO; 10 seeds; 95% median bootstrap CIs; "learned" = success ≥ 0.2
(Crafter, BabyAI) or ≥ 0.6 (AI2-THOR).

| Domain, steps | Uniform | LP only | OMNI (LP + MoI) |
|---|---|---|---|
| Crafter, 100M: tasks learned (all) | 4 (CI 4–6) | 55 (54–56) | 82 (80–87) |
| Crafter: interesting tasks learned (of 15) | 3 (2–3) | 9 (9–11) | 14 (14–14) |
| Crafter: mean success, all / interesting | 0.030 / 0.103 | 0.42 / 0.52 | 0.56 / 0.78 |
| BabyAI, 100M: tasks learned | 1 (0–1) | 4 (4–6) | 8 (7–10) |
| AI2-THOR, 1M, infinite task space: tasks learned | 0 (0–2) | 2 (0–3) | 13 (11–17) |

All OMNI vs LP differences at 25/50/75/100% of training "statistically significant (all p < 1e-3,
Mann Whitney U test)". A hand-designed oracle MoI was "almost indistinguishable" from OMNI ("all but
one p > 0.05"). App. Q: an embedding-distance MoI (sentence embeddings + OPTICS clustering) matched
OMNI when boring tasks were numeric repeats (p > 0.05) but lost when compounds were also boring
(p < 0.05), because it "may overestimate the novelty of 'collect wood and stone' vs. 'collect coal'".

**Cost.** "about 33 hrs for Crafter and 60 hrs for BabyAI on a 24GB NVIDIA A10 GPU with 30 virtual
CPUs" per run; AI2-THOR "about 24 hrs". Davinci GPT-3 (Crafter), GPT-4 (BabyAI, AI2-THOR). Call counts
not reported.

**Failure modes.** LP alone "is distracted by boring tasks" (§4.3). "by Goodhart's law, we expect
that any model will have pathologies uncovered once it is a target metric being optimized against"
(§6). Reweighting "causes a bias against tasks with initially high success rates achieved by chance"
(§3.2).

### I.3 Interestingness judged after generation, against an archive (EPIC)

**State.** An unbounded archive of tasks, each = (natural-language description, executable
environment code incl. reset/step/reward/terminated and a separate `get_success`), each labelled
learned or failed; one specialist policy per learned task.

**Operator (§3, Fig. 1).** (1) Pick a random archive task; retrieve the most similar learned and
failed tasks by cosine similarity of text-embedding-3-small embeddings (App. J). (2) Task generator
(Claude 3 Opus) proposes "the next interestingly new task". (3) Environment generator writes code;
compile errors fed back, "a maximum of five iterations per task", else discard. (4) Post-generation
MoI (GPT-4o) compares the new task with the most similar archive tasks; "If not, the task is
discarded, and a new one is generated." (5) Train DreamerV3, 2×10⁶ steps, initialised from the
policy of the most similar learned task. (6) Success detector = the LLM-written `get_success`
function (VLMs judged "not yet accurate enough", App. C). (7) Success → archive as learned; failure
→ returned for modification up to a maximum, then archived as failed.

The success check is separated from the reward: it "is less susceptible to reward hacking, as it
does not affect how the agent learn[s]" (§3.6).

**Measured.**
- Short run (Fig. 3): 16 tasks learned, 6 failed, 1 judged uninteresting. Human study, 50
  participants: "72.7% alignment rate between human evaluations and the success detector's
  assessments" (§5, App. H; $0.25 per response).
- Transfer ablation, 25 tasks × 5 replications: success 63.2% (CI 42.1–69.5) with transfer vs
  36.8% (CI 31.6–53.7) from scratch (App. G.1).
- Single-run ablations (no CIs): uniform in-context examples → 5 tasks learned; no failed examples
  → 7, "similar tasks are regenerated"; no learning-progress wording in the prompt → 0 (App. G.2–G.4).
- Archive diversity (cell coverage of a 50×50 PCA grid, 3 runs each) and ANNECS-OMNI (5 runs):
  OMNI-EPIC > "w/o archive" and > "learning progress only", p < 0.05 Mann–Whitney (§6). ANNECS-OMNI
  adds to ANNECS the condition "the new task must be considered interesting compared to previous
  tasks (approximated here by asking an FM …)".

**Cost.** "approximately 1 hour using 2 NVIDIA RTX 6000 Ada Generation GPUs and 32 CPU cores" per
task (App. K). Token counts not reported.

**Failure modes.** "the possibility of cyclic behavior where the task generator alternates between
generating task types that are consistently rejected" (App. J); not Darwin Complete because bound to
one simulator (§7); "we cannot rule out that OMNI-EPIC is creating environments similar to those in
its training data" (§7).

### I.4 Pass/fail instead of a score: the minimal criterion (SCS16)

**Definition.** "the minimal criterion (MC) for reproduction, which in effect means the minimal
function an organism must perform for its lineage to continue" (Introduction). Origin: minimal
criterion novelty search, "a MC that everyone in the population must satisfy … to be even considered
for further selection based on novelty" (Background).

**State and operator (Chromaria).** A world image; a parent queue capped at 100, seeded with one
individual "guaranteed to successfully plant". Each individual (CPPN-encoded morphology and
controller) moves, then requests to plant; planting attempts in the first 25 ticks are invalid. The
MC function: bin every pixel of body and ground into 8 colours, compute ratio differences, and the
MC is met if the summed difference is under threshold τ (Fig. 3; the main text phrases τ as a
"matching value exceeds" threshold, so the direction is stated two ways). Meeting the MC ⇒ exactly
one offspring, appended to the queue's end; failing ⇒ removed, no offspring. "everyone who satisfies
the MC is guaranteed an offspring"; "the explicit competition so central to many alife worlds is
intentionally absent".

**Measured (50 runs × 350,000 reproductions, 5–7 days wall clock each).** dc = mean number of
connected components of filled bins in a 216-bin RGB cube, sampled every 250 reproductions; bf =
bins ever filled.

| τ | runs | dc (σ) | bf |
|---|---|---|---|
| 95% (strict) | 10 | 1.34 (0.59) | 51/216 |
| 87.5% (moderate) | 20 | 2.24 (0.42) | 178.5/216 (σ 17.56) |
| 75% (forgiving) | 10 | 8.59 (0.97) | eventually all 216 |
| no MC (control) | 10 | 12.16 (0.79) | all 216 |

Without an MC, stagnation "does occur in every control run": "nobody is requesting to plant even
though any such request would be granted". Conclusion: strictness decides "between complete
stagnation (both with extreme strictness or complete relaxation) and orderly divergence"; it "does
not correspond to the proportion of the population that is allowed to reproduce" (Introduction).

Brant and Stanley's two-population version (MCC) is summarised from POET's account in `G3`; I did
not read it (see Not read).

### I.5 Selection on many cases without aggregating them: lexicase (LC19)

**State.** Population N of size N; case set T of size T; error matrix e_t(n).

**Operator (Algorithm 1, one parent):** S ← N, T′ ← T; while |T′| > 0 and |S| > 1: pick t uniformly
from T′; keep only n ∈ S with e_t(n) = min_{m∈S} e_t(m); remove t. Return a uniform choice from S.
ε-variants keep n if e_t(n) ≤ elite + ε_t with ε_t = median(|e_t − median(e_t)|) (Eq. 2); "static"
uses the population-wide elite, "semi-dynamic" the pool elite with population ε, "dynamic" pool
elite and pool ε (Eq. 3, Algorithms 2–4).

**Selection probability (Eq. 4).** With K_n = cases on which n is elite,
P_lex(n | N, T) = 1 if |N| = 1; 1/|N| if |T| = 0; otherwise
(1/|T|) Σ_{k_s ∈ K_n} P_lex(n | N(m | k_s ∈ K_m), T \ {k_s}).
Consequences stated: with all errors distinct, P_lex(n) = |K_n|/|T|; with identical behaviour,
1/N; "a case only impacts selection if there is differential performance on it". Evaluating Eq. 4
is O(TN) worst case.

**Theorem 3.4.** "If individuals from a population N are selected by lexicase selection, those
individuals are Pareto set boundaries of N with respect to T", where a boundary is non-dominated
and elite on at least one case (Defs. 3.1–3.3). **Theorem 3.8**: with ε from Eq. 2 (static or
semi-dynamic), selected individuals are ε-Pareto set boundaries (Defs. 3.5–3.7). Not shown for
dynamic ε.

**Coverage of cases.** P_first = 1 − ((T − 1)/T)^N, the probability a case comes first in at least
one of N selections (Eq. 5); "P_first ≈ 0.5 when N = 1000 and T = 1433".

**Worked example (Table 1, from Spector 2012; I recomputed it `[derived]`).** Errors on 4 cases:
n1 (2,2,4,2), n2 (1,2,4,3), n3 (2,2,3,4), n4 (0,2,5,5), n5 (0,3,5,2). Mean errors 2.5, 2.5, 2.75,
3.0, 2.5. Lexicase: 0.25, 0.00, 0.33, 0.21, 0.21. Size-2 tournament: 0.28, 0.28, 0.12, 0.04, 0.28.
The worst-on-average individual (n4) is selected five times as often under lexicase.

**Measured.** 8 regression datasets, 50 trials, 70/30 split. "For every problem, a variant of
ε-lexicase selection performs the best"; plain lexicase "performs worse than tournament selection for
these continuous valued problems" because it "likely only uses one case per selection event";
lexicase variants "all produce more diverse semantics than random selection". Ranking ANOVA
p < 2e-16. Runtime fit 0.45·N^0.939 seconds for N from 50 to 2000 (worst case O(TN²)).

### I.6 Selection when the fitness reading is noisy (MG95, QYZ13)

**MG95 model (§2.2, §4).** Noisy fitness F′ = F + noise, noise "normally distributed and unbiased",
"nondeterministic, so that subsequent fitness evaluations of the same individual may have differing
fitness scores". True fitness in the population ~ N(μ_F,t, σ²_F,t), noise ~ N(0, σ²_N).

- Noiseless tournament of size s: μ_F,t+1 = μ_F,t + σ_F,t μ_{s:s} (Eq. 2), μ_{s:s} = mean of the
  maximum of s standard normals: 0.5642, 0.8463, 1.0294, 1.1630 for s = 2…5 (Table 1).
- With noise: μ_F,t+1 = μ_F,t + (σ²_F,t / √(σ²_F,t + σ²_N)) μ_{s:s} (Eq. 5). Derived from the
  bivariate normal E[F | F′ = f′] = μ_F + (σ²_F/(σ²_F + σ²_N))(f′ − μ_F) (Eq. 4).
- OneMax set-up: length 100, uniform crossover, no mutation; population sized N = 8(σ²_f + σ²_N)
  with σ²_f = 25 (§5.1). Convergence time without noise t_c = π√l / (2 μ_{s:s}) (Eq. 9).

**QYZ13 (noise models, §2.1).** Additive f^N(x) = f(x) + δ, δ ~ U[δ1, δ2]; multiplicative f·δ;
one-bit: with probability p_n evaluate a one-bit-flipped neighbour. Definition 1, polynomial noise
tolerance (PNT): "the maximum noise level such that the algorithm has expected running time
polynomial to the problem size." The EA is modelled as a Markov chain on populations; running time
= N1 + N2·E[τ] fitness evaluations (Eq. 2).
- Theorems 1 and 3: if, for every t and every non-optimal state, the noisy chain's one-step
  probability of reaching the best i+1 classes of the noiseless EFHT-partition is ≥ (resp. ≤) the
  noiseless chain's, noise makes the problem easier (resp. harder): E[τ] ≤ (≥) E[τ′] for every
  start.
- Theorem 2: additive noise with δ2 − δ1 ≤ 2n, or multiplicative with δ2 > δ1 > 0, makes the
  hardest pseudo-Boolean problem (Trap) easier for the (1+λ)-EA. Theorem 4: "Any noise makes
  Ieasiest [OneMax] problem harder".
- Theorems 5–9 (OneMax, one-bit noise, (1+1)-EA, mutation 1/n): single evaluation PNT between
  1 − 1/Ω(poly(n)) and 1 − 1/O(2^n poly(n)); re-evaluation PNT Θ(log n / n), "much worse noise
  tolerance than that without any noise handling"; re-evaluation + threshold 1 PNT ≥ 1/(2e);
  threshold 2 same bounds as single evaluation; "smooth threshold" (gain 1 accepted with prob.
  1/(5n), gain > 1 always) PNT = 1, running time O(n⁸).
- Hedge kept: the authors "hypothesize that we need to take care of the noise only when the
  optimization problem is moderately or less complex" (§3.3), supported on Jump_{m,5} only.

**The pairwise formula asked for.** Neither MG95 nor QYZ13 states the two-individual probability
as a formula. From MG95's additive Gaussian model it follows `[derived]`: two candidates with true
fitness gap Δ > 0, independent noise N(0, σ²) per reading, each averaged over k readings:
P(the truly better one reads higher) = Φ(Δ √k / (σ √2)); with unequal variances,
Φ(Δ / √(σ²_1/k_1 + σ²_2/k_2)). Values: Δ = σ gives 0.760, 0.921, 0.998 for k = 1, 4, 16;
Δ = σ/2 gives 0.638, 0.760, 0.921, 0.998 for k = 1, 4, 16, 64. Quadrupling k equals doubling Δ/σ.
A 2026 ICML paper states the sub-Gaussian bound P(misrank) ≤ exp(−kΔ²/(2(σ²_i + σ²_j))) `[snippet:
Wang and Lu 2026]`.

### I.7 Credit when the outcome arrives late (SU88)

No evolutionary-computation theory of selection under delayed fitness was found (see Looked for).
The brief's fallback, read here.

**Set-up (§2.2).** Sequences x_1, …, x_m, z: observation vectors, then one scalar outcome z.
Predictions P_t = P(x_t, w). Per-sequence update w ← w + Σ_t Δw_t (Eq. 1).
- Supervised (Widrow–Hoff when linear): Δw_t = α(z − P_t)∇_w P_t (Eq. 2); "cannot be determined
  until the end of the sequence".
- TD(λ): Δw_t = α(P_{t+1} − P_t) Σ_{k=1}^{t} λ^{t−k} ∇_w P_k, with P_{m+1} ≡ z (Eq. 4); trace
  e_{t+1} = ∇_w P_{t+1} + λ e_t. TD(1) = Widrow–Hoff per sequence (**Theorem 1**). TD(0):
  Δw_t = α(P_{t+1} − P_t)∇_w P_t: "identical except that the actual outcome z in (2) is replaced by
  the next prediction P_{t+1}".
- Discounted cumulative form (§6.4): TD error (c_{t+1} + γP_{t+1}) − P_t.

**Theorem 2 (§4.1), hypotheses exactly.** "For any absorbing Markov chain, for any distribution of
starting probabilities μ_i, for any outcome distributions with finite expected values z̄_j, and for
any linearly independent set of observation vectors {x_i | i ∈ N}, there exists an ε > 0 such that,
for all positive α < ε and for any initial weight vector, the predictions of linear TD(0) (with
weight updates after each sequence) converge in expected value to the ideal predictions", i.e.
lim E{x_iᵀ w_n} = [(I − Q)⁻¹ h]_i, h_i = Σ_{j∈T} p_ij z̄_j. Convergence is in the mean only: "the
predictions themselves do not converge"; stronger convergence and TD(λ), 0 < λ < 1, left as
conjectures.

**Theorem 3 (§4.2).** Under repeated presentation of a finite training set (linearly independent
x_i, small α, update after each full presentation), linear TD(0) converges to the
maximum-likelihood ("optimal") predictions (I − Q̂)⁻¹ ĥ, while Widrow–Hoff converges to minimum
training-set error. Cost of computing the ML estimate directly: O(n²) memory, up to O(n³) per step,
vs O(n) for TD.

**Measured (§3.2).** Bounded random walk A–G from D; true right-exit probabilities 1/6, 1/3, 1/2,
2/3, 5/6 for B–F; 100 training sets × 10 sequences. Repeated presentation: error best at λ = 0,
worst at λ = 1 (standard error ≈ 0.01). Single presentation: λ = 1 worst for every α; best λ "near
0.3".

**Failure mode stated (§3.1).** If the intermediate state's value depends on how it was reached
(the "bad" state leads to wins only after the novel state), "TD methods could not perform better
and might perform worse than supervised-learning methods".

### I.8 Optimising against a proxy: measured gold-vs-proxy curves (GSH22)

**Set-up (§2).** InstructGPT environment. Gold reward model 6B parameters labels pairs
deterministically (higher gold score preferred); proxy RMs 3M–3B trained on up to 90,000 of 100,000
synthetic comparisons; policy 1.2B (also 6B in §3.4). Optimisation by best-of-n (BoN) or PPO (KL
penalty 0 except §3.6). Distance d = √KL(π ‖ π_init); KL_bon = log n − (n − 1)/n.

**Functional forms (§1), fitted to gold score R with R(0) = 0:**
R_bon(d) = d(α_bon − β_bon d); R_RL(d) = d(α_RL − β_RL log d). Stated caveat: the RL form "likely
does not hold near the origin, as it has infinite slope there."
`[derived]` maxima: BoN at d* = α/(2β), R* = α²/(4β); RL at d* = exp(α/β − 1), R* = β d*.

**Measured.**
- Advance prediction: form chosen with n ≤ 1,000 (KL ≈ 6 nats; 5.91 by the formula `[derived]`),
  then tested to n = 60,000 (KL ≈ 10 nats), "a true advance prediction" (§3.1).
- α_bon, β_bon, β_RL vary smoothly, roughly logarithmically, with RM parameter count; α_RL can be
  held constant (§3.2, Fig. 3; values only in figures).
- Below "around 2,000 comparisons" RMs stay near chance loss (§3.3).
- 1.2B and 6B policies: gold scores "peak at almost the same KL", proxy–gold gap "almost the same"
  (§3.4).
- KL penalty acts "akin to early stopping"; does not move the gold-vs-KL frontier, "could be
  particularly sensitive to hyperparameters" (§3.6).
- Proxy scores could not be fitted satisfactorily (§3.1).

**Proved (App. A, Lemma).** X, Z independent, X normal, Z normal (or |Z − E Z| < δ):
E[X | X + Z = c] = E[X] + (c − E[X] − E[Z]) Var(X)/(Var(X) + Var(Z)) + ε, ε = 0 in the normal case,
o(Var Z) in the bounded case. So under pure regressional Goodhart gold rises monotonically with
proxy; observed non-monotonicity means "there must be either noise distributions violating these
assumptions or other kinds of Goodhart at play" (§4.2.1). They attribute the β term mainly to
extremal Goodhart, and expect adversarial Goodhart may break the laws (§4.2). Iterated RLHF under
stated assumptions: R_RL(d) = d(α_RL − β_RL log d + β_RL log k) for k iterations (§4.3).

**Limitation they name.** The setting omits the "mismatch between the ground truth labels and the
actual human intent" (§4.5).

---

## Part II. Beside his words

> "I really love the idea being prediction of something else, something that is unbeknownst to
> either expression, and both expressions must predict the thing on their own terms. This makes
> each simulation gradable so to speak"

- HU24 grades a *system* by an observer's prediction loss on the system's next artifact; the thing
  predicted is the artifact stream itself, and "interestingness is represented … by the observer's
  choice of loss function ℓ". `[mine]`
- HU24 forbids one move: the loss "must be fixed in advance without any knowledge of the system S".
  `[mine]`
- SU88 separates predictions whose correctness "is revealed at once" from those where it "is not
  revealed until more than one step after", with partial information arriving in between. `[mine]`
- MG95 and the derived formula: when the reading of each prediction carries Gaussian noise, the
  chance the truly better of two reads higher is Φ(Δ√k/(σ√2)); a 0.76 chance at Δ = σ, k = 1.
  `[mine]`
- LC19: lexicase never sums per-question scores; a unit selected is elite on at least one case and
  non-dominated (Theorem 3.4); with distinct scores its selection chance is the fraction of cases on
  which it is best. `[mine]`

> "Just presume that there is a source of determinism that sits in a superposition in and outside
> the system. In via the new LLM sessions which introduce new expressions. Out in the sense that the
> system itself evolves naturally. In via a targeted type of product or something that the owner of
> the repo wants the repo to ultimately produce. There are just different levels and forms of this
> depending on how you're observing it"

- HU24: "The choice of observer is a free parameter of great importance"; "the definition of
  open-endedness becomes objective given any fixed observer"; mouse, student and alien judge the
  same aircraft differently (Fig. 1). `[mine]`
- HU24's two observer placements: external, and "proxy observer for it no longer sits outside the
  system"; a self-observing system is allowed. `[mine]`
- HU24's horizon τ: the same system can be finitely open-ended for one observer horizon and not for
  another (AdA, ≈ 1 month). `[mine]`
- OMNI and EPIC place a foundation model as the observer inside the loop; EPIC measured 72.7%
  agreement between its in-loop success check and 50 human raters. `[mine]`
- GSH22: a fixed learned proxy for an outside standard yields gold reward that rises then falls
  with optimisation distance, with fitted forms d(α − βd) and d(α − β log d). `[mine]`

> "Yes I would say that they always stay two. Which is not to say that each individual expression
> doesn't mutate and evolve"

- SCS16: in Chromaria nothing is compared; each unit either meets a threshold or leaves no
  offspring, and "everyone who satisfies the MC is guaranteed an offspring". `[mine]`
- LC19: a unit can be the worst on average and still be selected most (n4 in Table 1, 0.21 vs
  0.04). `[mine]`

> "importantly i want this to be treated like a markov process"

- SU88's theorems are stated for absorbing Markov chains with linearly independent state features;
  QYZ13 models a noisy EA as a Markov chain on populations and compares expected first hitting
  times. `[mine]`
- OMNI's learning-progress signal is not a function of the current success rate alone; it uses two
  moving averages of past rates. `[mine]`

> "expressions don't impose their adjudication on other expressions"

- In OMNI and EPIC, one model (the MoI) judges every task; in SCS16 one fixed function judges every
  planting; in lexicase, every case is applied to every unit in a random order per selection.
  `[mine]`

> "Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain
> constituent parts of the loser, idk. Maybe both/neither. Idk"

- Nothing read here addresses transfer of parts between two units; EPIC transfers a learned policy
  from the most similar earlier task (63.2% vs 36.8% success). `[mine]`

---

## Formal pieces for the specification

Each piece: statement, hypotheses, source. `[mine]` for the lifting; the content is the source's
unless marked `[derived]`.

**F1. Observer-relative novelty and learnability.** Given artifact sequence (X_t), observer model
X̂_t fitted to X_{1:t}, loss ℓ fixed before S is seen. Novel: ∀t ∀T>t ∃T′>T E ℓ(t,T′) > E ℓ(t,T).
Learnable: ∀T ∀t<T ∀t′∈(t,T) E ℓ(t′,T) < E ℓ(t,T). Open-ended w.r.t. O iff both. Finite variant: all
quantifiers restricted to t, T < τ. Probabilistic variant: P(ℓ(t′,T) ≥ ℓ(t,T)) < δ. Hypotheses:
expectation over the artifacts' randomness; ℓ chosen without knowledge of S. Nothing proved about
it. Source HU24 §2.1, §2.3, App. A.2. `[mine]`

**F2. Minimal criterion reproduction.** State: queue Q (cap K), world W. Step: take parent from the
front; produce child c; if MC(c, W) then c planted (W updated), c appended to Q (oldest dropped if
|Q| = K), else c discarded. MC is Boolean, fixed, set by threshold τ. Measured, not proved:
outcome depends non-monotonically on τ (table in I.4). Source SCS16. `[mine]`

**F3. Learning-progress sampler with an interestingness mask.** For task t at evaluation k:
p_norm, two EMAs (β), LP = |f(p_recent) − f(p_gradual)|, f as in I.2 with p_θ; weights
σ(zscore(LP)) ⊙ m(t), m(t) ∈ {1, 0.001} from a judge; normalise. Hypotheses: success rates
observable per task; judge callable. Source OMNI App. A, F. `[mine]`

**F4. Archive-gated generation.** Archive A of (description, code, label ∈ {learned, failed}).
Step: retrieve k nearest by embedding; propose; compile ≤ 5 tries; judge "interesting vs nearest M";
train; check success by a function separate from the reward; append with label; failed tasks
retried ≤ max then archived as failed. Source EPIC §3, App. J, K. `[mine]`

**F5. Lexicase selection probability.** Algorithm and Eq. 4 as in I.5. Theorem: selected ⇒ Pareto
boundary w.r.t. cases (Thm 3.4); ε version for static/semi-dynamic ε (Thm 3.8). Facts: distinct
errors ⇒ P = |K_n|/|T|; cases with no differential performance exert no pressure; P_first =
1 − ((T−1)/T)^N. Complexity O(TN²) worst case per generation. Source LC19 §2.2, §3. `[mine]`

**F6. Noisy pairwise comparison.** Hypotheses: additive, unbiased, independent Gaussian reading
noise, variance σ², k independent re-readings averaged. P(correct order) = Φ(Δ√k/(σ√2)).
`[derived]` from MG95 §4 model. Population-level: one size-s tournament raises mean true fitness by
σ²_F/√(σ²_F + σ²_N) · μ_{s:s} (MG95 Eq. 5; hypotheses: normal population fitness, normal unbiased
noise). `[mine]`

**F7. Noise can help or hurt; re-reading can hurt.** For a Markov-chain EA, noise makes a problem
easier (harder) if at every step and state the noisy chain's cumulative probability of reaching the
better EFHT classes is ≥ (≤) the noiseless one's (QYZ13 Thms 1, 3). On OneMax with one-bit noise,
re-evaluation gives PNT Θ(log n/n), single evaluation ≈ 1, smooth threshold exactly 1 (Thms 5–9).
Hypotheses: (1+1)- or (1+λ)-EA, pseudo-Boolean f, time-invariant noise parameters. `[mine]`

**F8. TD credit for late outcomes.** Δw_t = α(P_{t+1} − P_t) Σ_{k≤t} λ^{t−k}∇_w P_k, P_{m+1} = z.
Linear TD(0) converges in mean to (I − Q)⁻¹h for absorbing Markov chains, any start distribution,
finite-mean outcomes, linearly independent features, α below a problem-dependent ε (Thm 2); to the
ML estimate under repeated presentation (Thm 3). Source SU88 §2.3, §4. `[mine]`

**F9. Proxy over-optimisation.** With d = √KL(π‖π_init): gold R_bon = d(α − βd), R_RL =
d(α − β log d); maxima at α/(2β) and exp(α/β − 1) `[derived]`. Regressional lemma (normal X, Z):
E[X | X+Z = c] linear in c with slope Var X/(Var X + Var Z). Empirical, one environment
(InstructGPT, synthetic gold RM); "may break down" under adversarial Goodhart. Source GSH22 §1,
§4.2, App. A. `[mine]`

---

## Looked for and not found

- An evolutionary-computation theorem on selection when fitness is observed after a delay. Searched
  the Lune paper corpus and the web; found only delayed-feedback results in stochastic optimisation
  and Bayesian optimisation (Cohen et al. 2021; Verma et al. 2022) `[snippet]`, not selection
  theory. Hence SU88.
- An open copy of Brant and Stanley 2017 (ACM, paywalled); the UCF dissertation PDF returned HTTP
  403 to a fetch.
- An open copy of Jin and Branke 2005 (Leicester copy returned 404) and of Beyer 2000 (Elsevier).
- A source stating the pairwise Gaussian formula Φ(Δ/(σ√2)) in so many words; I derived it (F6).
- Numerical values of GSH22's α and β: only in figures; not recoverable from text.

## Not read

- Brant and Stanley 2017 (MCC); see `G3` for POET's account of it.
- Spector 2012 (original lexicase paper); its example population was read via LC19 Table 1.
- Beyer 2000; Jin and Branke 2005; Miller and Goldberg 1996 (journal version); Qian et al. journal
  version (2018); Wang and Lu 2026 beyond a snippet.
- OMNI prompt appendices B–E, oracle details (M); EPIC task listings (D, E), prompts (L, M),
  N–P; SU88 §5.3, §6.1–6.3 only skimmed; MG95 §5.4 onward skimmed; QYZ13 appendix proofs not
  checked.
