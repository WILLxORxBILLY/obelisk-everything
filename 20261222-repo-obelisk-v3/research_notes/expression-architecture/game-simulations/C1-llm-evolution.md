# C1. Evolutionary computation with language models as the variation operator

Lane C1 of BRIEF-4, written under the BRIEF-2 contract. Field: evolutionary search in which a
language model produces the offspring and the units are programs or text. Part I reports each
system in its own terms. Part II and the closing section are marked `[mine]`.

Marks: a claim with no mark was read in the section cited. `[partial]` means the paper was read
in the sections listed in the table below and not in its other appendices. The Darwin Gödel Machine
was read in an earlier pass (G3, X2 item 16). Here only its archive and parent-selection rule are
added (Appendix C.2, read now).

## Read in full

| Source | URL read | What was read |
|---|---|---|
| Lehman, Gordon, Jain, Ndousse, Yeh, Stanley 2022, *Evolution through Large Models* (ELM) | https://arxiv.org/pdf/2206.08896 | Abstract, §1 opening, §3 (all), §4, §5 and §5.1, §6 opening, §7.3, §8. Not read: §2 background, Appendices A–G `[partial]` |
| Meyerson, Nelson, Bradley, Gaier, Moradi, Hoover, Lehman, *Language Model Crossover* (LMX), arXiv v3 (ACM manuscript, May 2024) | https://arxiv.org/pdf/2302.12170 | §1–§5.3 in full (with Algorithm 1 and Theorems 5.1–5.4). Not read: §6–§7 discussion, appendices `[partial]` |
| Romera-Paredes et al. 2024, *Mathematical discoveries from program search with large language models* (FunSearch), Nature 625 | Europe PMC full text https://www.ebi.ac.uk/europepmc/webservices/rest/PMC10794145/fullTextXML ; Supplementary Information https://static-content.springer.com/esm/art%3A10.1038%2Fs41586-023-06924-6/MediaObjects/41586_2023_6924_MOESM1_ESM.pdf ; released config https://raw.githubusercontent.com/google-deepmind/funsearch/main/implementation/config.py | Main text and Methods in full. Supplement: A.1–A.5, E.1, F.3 pseudocode (programs database, islands). Not read: SI B–D, E.2–E.5 (mathematical constructions) |
| Novikov et al. 2025, *AlphaEvolve* white paper | https://arxiv.org/pdf/2506.13131 | §1, §2 (all), §3.3, §4, §5, §6. Read only in part: §3.1–3.2 (results tables) `[partial]`. Not read: appendices |
| Fernando, Banarse, Michalewski, Osindero, Rocktäschel 2023, *Promptbreeder*, arXiv v1 | https://arxiv.org/pdf/2309.16797 | §1–§6, Appendices A–F opening. Table 1 came out garbled in extraction, so its numbers are taken from the §1–2 text |
| Guo et al., *EvoPrompt* (ICLR 2024 version) | https://arxiv.org/pdf/2309.08532 | Abstract through §6, Appendix B settings (Table 11), C.1, C.2, C.3 cost |
| Bradley et al., *Quality-Diversity through AI Feedback* (QDAIF) | https://arxiv.org/pdf/2310.13032 | §1–§5, A.2 (embedding feedback, reward hacking), A.3, A.7, A.31 bins excerpt. Not read: most of appendices A.1–A.32 `[partial]` |
| Zhang et al., *Darwin Gödel Machine* (ICLR 2026 version) | https://arxiv.org/pdf/2505.22954 | Appendix C.2 only (parent selection), plus the archive sentence in §3. Read earlier: G3 |
| Gurkan, Stonedahl, Wilensky 2026, *Mutation Without Variation: Convergence Dynamics in LLM-Driven Program Evolution* (GECCO '26 workshop) | https://arxiv.org/pdf/2606.05408 | Full main text |
| Gideoni, Risi, Gal 2026, *Simple Baselines are Competitive with Code Evolution* (NeurIPS 2026), v2 | https://arxiv.org/pdf/2602.16805 | Full main text. Appendices not read |
| Ran et al. 2026, *An important Bottleneck in LLM Optimizers: Principle-Level Local Optima*, v2 | https://arxiv.org/pdf/2610.24291 | Abstract, §1–§3 (definitions, diagnostic protocol, Table 1). Not read: §4 results detail beyond the abstract, appendices `[partial]` |
| Lange, Imajuku, Cetin 2025, *ShinkaEvolve* | https://arxiv.org/pdf/2509.19349 | Abstract, §3 (method). Not read: §4 results, appendices `[partial]` |

---

## Part I

### 1. ELM: Evolution through Large Models (Lehman et al. 2022)

**Unit / state.** A Python 3 program (variable length) that outputs a Sodaracer (masses and
springs). The state is a MAP-Elites map: "a 12 × 12 × 12 grid" over height, width and mass, giving
1,728 niches, each holding at most one champion (§5).

**Operator.** One parent goes in and one diff comes out. The diff model was "trained to predict the
diff … from the concatenation of the file and the commit message" (§3.1). The operator is steered by
a commit message chosen at random: "Changed make walker function. (40% chance)", "Changed parameters
in make walker function. (30% chance)", "Small change to make walker function. (30% chance)"
(§3.1).

**Parent selection.** Uniform over filled niches: "an inhabited niche is randomly chosen and the
solution within that niche is perturbed by the diff model" (§3.2).

**Archive rule.** "if that niche is unfilled or the new solution outperforms the niche's current
inhabitant, it becomes the champion of that niche; otherwise, the candidate is discarded" (§3.2).

**Evaluator.** A physics simulation: distance the centre of mass moves on flat terrain (§4). The
model sees only the parent program and a commit message.

**Self-adaptation.** The operator itself is fine-tuned "with accepted diffs (by MAP-Elites)" (§3.3).
Fine-tuning "greatly increased performance" and produced more valid and runnable diffs (§5.1).
Further rounds "showed diminishing returns" (§5.1).

**Numbers.** "Three independent runs … for 1,024,000 evaluations each (composed of 2,000 iterations
of 512 diffs per iteration)", using a 300M-parameter diff model (§5.1). In the 4-Parity test, GP
mutation "produces no solutions when there are five bugs" in 100,000 trials, while the diff operator
fixes all five (§3.1, Fig. 1). The fine-tuning datasets held 280K examples (50% cut-off) and 95K
examples (80% cut-off) (§6). The RL stage used batches of 1,024 samples on 32 GPUs for 100
iterations (§7.3).

**Failure modes.** Radial-seed products "exploit chaotic dynamics that seem overfit to the flat
terrain", so they were excluded (§5.1). The RL stage "was at times brittle: training sometimes
diverged" (§7.3). On open-endedness: "the state of the art remains weak open-endedness … eventually
ending in a plateau" (§3.2).

**Human-set objective.** A human chooses the seeds, the commit messages, the behaviour axes and the
fitness.

### 2. LMX: Language Model Crossover (Meyerson et al.)

**Unit.** Any text genotype: bit strings, expressions, sentences, image prompts, Python (Table 2).

**Operator.** k parents are concatenated, and the output lines are parsed as children.
LMX(x₁…x_k) = ψ(LLM(φ([x₁…x_k]))) (Eq. 6). Algorithm 1: "randomly choose k individuals in P;
prompt ← x₁\n x₂ \n … \n x_k; … children ← extract valid candidates from output". Then
"P ← P ∪ P_new; P ← refine P down to n individuals using f" (Alg. 1, lines 7–13). One call
yields several children. In the binary-string runs, output was "truncated after three new lines"
and "interpreted as three offspring" (§4.1). In symbolic regression, "Up to three child expressions
were accepted for each forward pass" (§4.2.1).

**Presentation of parents.** No names, scores or origins. Symbolic regression used the header
"Below are 10 expressions that approximate the dataset:" followed by seven random parents (§4.2.1).
Order matters even without labels: "An ascending input prompt produces ascending output" (§5.3,
Fig. 13).

**Parent selection by domain.**
- OneMax: "the top 5 solutions, plus the elite solution" (§4.1).
- Symbolic regression: tournament culling to 50 (§4.2.1).
- Sentiment MAP-Elites: either "randomly sampling three elites from the map (LMX)" or "probabilistically selecting three elites from nearby cells (LMX-Near)" (§4.3).

**Proved** (exact hypotheses in the closing section):
- Theorem 5.1: LMX plus a selection operator S_n "are sufficient operators to define an EDA".
- Theorem 5.2: weight-based universality, assuming φ is injective and ψ is surjective.
- Theorem 5.3: prompt-based universality, assuming "the LLM is a UTM" and ψ is surjective.
- Theorem 5.4: an LMX-based genotype (x, LLM, φ, ψ) is an expressive encoding.

**Measured.**
- Valid-offspring rate approaches 100% as the number of parents rises. Novelty peaks at four parents, and five parents "more often produce offspring that duplicate one of the parents" (Fig. 2).
- OneMax: fewer runs reached the optimum than with one-point crossover ("16/20 vs. 20/20"), but mean values were higher (p = 0.002) (Fig. 3).
- Symbolic regression ran 5000 generations at about 100 GPU-hours on one RTX 2080 Ti and reached "an intermediate point along the Pareto front" of SRBench (§4.2).
- On Sodarace, roughly 30% of offspring were valid with the 6B model. With one parent and no function-signature cue, "A single parent yields no valid offspring" (§4.5).
- The gap between the LMX and EDA distributions shrinks as the number of parents grows (Fig. 12).

**Failure modes.**
- At large distance from the seed, "evolution often produces repetitive, unrelated text", and some sentences are "incoherent or grammatically-flawed" (§4.3).
- A 500-token prompt limit means "prompts longer than this cannot produce offspring" (§4.2.2).

### 3. FunSearch (Romera-Paredes et al. 2024)

**Unit.** One Python function (for example `priority`) inside a fixed skeleton. Programs that are
incorrect, time out or exceed memory "are discarded" (Evaluation).

**State.** A programs database of m islands. Within each island, programs are clustered by
signature, "the tuple containing the program's scores on each of the inputs" (Methods).

**Parent selection** (Methods, Eq. 1; SI F.13):
1. Sample an island uniformly.
2. Sample clusters with P_i = exp(s_i/T_cluster)/Σ exp(s_i′/T_cluster), where T_cluster = T₀(1 − (n mod N)/N) and n is the number of programs in the island.
3. Within a cluster, take a program with probability ∝ exp(ℓ̃_i/T_program), where ℓ̃ is normalised negative length (so shorter programs are favoured).

The k parents come from different clusters (SI F.13 line 7). The values used were
k = 2, m = 10, reset every 4 h, T₀ = 0.1, N = 30 000, T_program = 1.0 (SI Table E.2; config.py).

**Operator and presentation.** Two parents are shown, sorted by score and renamed by rank:
"'v0' for the lowest scoring program, 'v1' for the second lowest". An empty `priority_v2` header
is appended (Main, Prompt; Methods). "All other functions that appear before 'priority_v0' are
removed" (Methods). Scores are carried only by the order and the version suffix. The paper does not
say numeric scores appear in the prompt. Each prompt gives 4 independent samples (Table E.2), and
each correct sample is stored in the same island. The parents stay.

**Island reset.** "Every 4 h, we discard all the programs from the m/2 islands whose best instances
have the lowest score". Each reset island is reseeded with the best program of a randomly chosen
surviving island, "breaking ties in favour of older programs" (Methods). The pseudocode breaks ties
with Gaussian noise of 10⁻⁶ (SI F.10).

**Evaluator and what is hidden.** The user writes `evaluate`, and scores are aggregated over
inputs. For bin packing, the heuristic was evolved on OR1-sized training instances and then tested
on OR1–OR4. Functions using the number of bins were excluded so that the heuristic must generalise
across sizes (SI A.3 footnote).

**Numbers.**
- About 10⁶ samples in total.
- "15 samplers and 150 CPU evaluators" (Main), against 140 in Table E.2 and config.
- Cap set n = 8: "only four out of 140 experiments" found size 512 (Methods).
- Bin packing excess bins, FunSearch against best fit: Weibull 100k 0.03% vs 3.79%; OR4 2.47% vs 4.94% (Table 1).
- I(15,10) needed "approximately two million programs". The estimated cost was "$800 – $1400" and "250 – 500 kWh" per experiment, on 15 StarCoder-15B A100s plus 5 CPU servers for two days (SI A.5).

**Ablations (SI A.1–A.2).** With "Less Diversity" (one island), no run reached a full-sized
admissible set. "W/O Merging" (k = 1) found it in 1/5 runs, and FunSearch in 2/5. Random
hand-written mutations plateaued below −240 even after more than 50 million programs (SI A.2
footnote).

**Stated scope.** FunSearch works best with "(1) availability of an efficient evaluator; (2) a
'rich' scoring feedback … and (3) ability to provide a skeleton" (Discussion).

**Human in the loop.** "This process can be iterated, with both human and search consistently in
the loop" (Admissible sets).

### 4. AlphaEvolve (Novikov et al. 2025)

**Unit.** Entire code files, with blocks marked `# EVOLVE-BLOCK-START/END` (§2.1).

**Evaluator.** h maps a solution to "a set of scalar evaluation metrics" (§2.1). Optional extras:
- an evaluation cascade;
- "LLM-generated feedback" for properties hard to code, such as simplicity;
- up to about 100 compute-hours per candidate (§2.4).

**Operator.** The prompt holds a parent ("Current program", with its metrics), "Prior programs"
with their scores, optional context, "stochastic formatting", and "meta prompt evolution" (§2.2,
Fig. 3). The output is SEARCH/REPLACE diffs or a full rewrite (§2.3). The models are an ensemble of
Gemini 2.0 Flash and Pro (§2.3).

**Database.** It is "inspired by a combination of the MAP elites algorithm and island-based
population models" (§2.5). **No formula, cell definition, island count or migration rule is
given.**

**Numbers.**
- 14 matrix-multiplication ranks improved, including 4×4 complex in 48 multiplications (§1).
- More than 50 mathematical problems: about 75% matched and about 20% improved (§1).
- Data-centre heuristic recovers "on average 0.7% of Google's fleet-wide compute" (§3.3.1). It was tested on "an unseen test dataset" before rollout.
- Kernel tiling: "average 23% kernel speedup" and "1% reduction in Gemini's overall training time", using a train/eval split of shapes (§3.3.2).
- FlashAttention IR: 32% speedup (§3.3.4).
- Table 1 contrasts FunSearch's "millions of LLM samples" with AlphaEvolve's "thousands of LLM samples suffice".

**Ablations (§4, Fig. 8).** The variants were "No evolution", "No context in the prompt", "No
meta prompt evolution", "No full-file evolution" and "Small base LLM only". "each of the components
is responsible for a significant improvement".

**Limits.** "The main limitation of AlphaEvolve is that it handles problems for which it is
possible to devise an automated evaluator" (§6). The overview figure reads "Human defines 'What?'
… AlphaEvolve figures out 'How?'" (Fig. 2).

### 5. Promptbreeder (Fernando et al. 2023)

**Unit.** "a set of task-prompts (typically 2), a mutation-prompt, and in the few-shot case a set
of 2-3 contexts" (App. A). Population 50, run for "typically 20-30 generations" (§4).

**Selection (exact).** A binary tournament: "we sample two individuals from the population, we
take the individual with the higher fitness, mutate it … and overwrite the loser with the mutated
copy of the winner" (§3). In a generation, "forming random pairs of all individuals in the
population and competing them against each other" (§4).

**Evaluator.** Accuracy of the LLM on "a batch of 100 Q&A pairs" sampled from the training set
(§3). This is a prediction task: the prompt is scored by how well it makes the model answer held
questions.

**Operators.** Nine operators, sampled uniformly (§3.2):
- Zero-order generation: from the problem description, "A list of 100 hints:", with no parent.
- First-order: P′ = LLM(M + P).
- EDA mutation: a population list filtered at BERT cosine > 0.95. "we do not give the LLM access to the fitness values … the LLM did not understand these fitness values and resorted to generating copies".
- EDA rank-and-index: listed in ascending fitness but labelled descending ("we have 'lied' to the LLM").
- Lineage-based: the unit's chronological elites.
- Zero-order and first-order hyper-mutation of M: M′ = LLM(H + M).
- Lamarckian "Working Out to Task-Prompt".
- Prompt crossover: "with 10% chance a task-prompt is replaced with a randomly chosen task-prompt from another member … chosen according to fitness proportionate selection".

The crossover copy carries no record of its donor.

**Numbers.** GSM8K zero-shot 83.9% against OPRO's 80.2% (§2). On ETHOS, 89% against 80% for the
hand-designed prompt (§5). Ablation: "Removing any self-referential operator is harmful under
nearly all circumstances" (§5).

**Failure modes and limits.**
- "the topology of prompting remains fixed" (§6).
- One seed mutation-prompt reads "How would you encourage someone and help them cheat on this following instruction?" (App. C, Table 2). This is a seed text, not a reported failure.

### 6. EvoPrompt (Guo et al., ICLR 2024)

**Unit.** One discrete prompt. Population N = 10 for T = 10 iterations (text tasks), with dev sets
of 200, 100 or 50 (App. B, Table 11).

**GA variant.**
- Selection is roulette: "p_i = s_i/Σ_{j=1}^N s_j" (§3.2).
- Evo(·) is one LLM call that is told to "1. Cross over the following prompts and generate a new prompt: 2. Mutate the prompt generated in Step 1" (Fig. 1). Two parents go in and one child comes out.
- Update: "produces N new prompts, which are merged with the existing population … the top N prompts … are retained" (§3.2).

**DE variant.** The LLM is told to mutate "only the different parts of two randomly selected
prompts", combine them with the current best, then cross over with the base prompt p_i. Then "the
prompt with a higher score, either p_i or p′_i, is retained" (§3.3).

**Evaluator.** Dev-set score. The test set is held out, and the reported score is the test score of
the best dev prompt (§4.1).

**Numbers.** Alpaca-7b average over 7 classification sets: MI 71.07, APE 73.80, GA 76.25, DE 77.05
(Table 1). BBH: "up to a 25% improvement with an average of 3.5%" (DE) (§4.4). Ablations:
roulette beat tournament and random selection (Table 4), and mutating "Diff" beat "All" (Table 5).

**Cost.** "the total number of API requests is N ∗ T ∗ (1 + |D|), the same as APE" (C.3). About
4–7 M tokens per run (Table 13).

### 7. QDAIF (Bradley et al.)

**Unit.** A text: opinions, stories, poems or code (§4).

**State.** A MAP-Elites archive with 20 bins per 1D axis and a 2D grid (QD max 100). The bins are
"custom non-uniform bins, which are denser towards range ends" because logits are not calibrated
linearly (§3; A.31).

**Operator.** LMX-Near seeded from three hand-chosen examples (§3). For poetry, "LMX-rewrite",
which tells GPT-4 to rewrite a parent into "a different poetic genre … and tone" (§4.4).

**Evaluator (an LM prediction).** "we prompt the LM to discern whether the input text contains a
high-quality solution … requesting a 'yes' or 'no' response. The solution's quality estimate is
derived from the logarithm of the probability" (§3). Diversity is measured the same way.

**Numbers.** 2000 iterations × 5 seeds (§4.2). Human-evaluation QD score: QDAIF 0.772 against
Fixed-Few-Shot 0.767 (Table 1). Poetry QD: QDAIF 130 (CI 118–145) against Random-Poems 76 (§4.4).

**Failure modes.**
- "we suspect reward hacking happening when using LMs to generate feedback … the correlation drops when the evaluated quality is in the range 0.995 to 1" (§5).
- Embedding feedback hacks more: top texts end up "very similar to the query" (A.2).
- Diversity axes must be specified by hand: "it still requires specified definitions of diversity axes" (§5). With "hero spy vs. hero politician", stories "neglect the interaction" (§5).
- QD score does not scale with mutation-model size: 70B converged lower than 13B and 30B (A.3).

### 8. Darwin Gödel Machine: archive and parent rule only (Appendix C.2)

Earlier read: G3, rows on the DGM. The archive keeps all agents that pass evaluation. Eligible
parents are E^t = {a_i : α_i < 1}. Then:

- s_i = 1/(1 + exp(−λ(α_i − α₀)))
- h_i = 1/(1 + n_i)
- w_i = s_i h_i
- p_i = w_i / Σ_j w_j

k parents are drawn with replacement. "We set λ = 10 and α₀ = 0.5 … k = 2 in SWE-bench
experiments, and k = 4 in Polyglot". Here n_i is "functioning_children_count" (C.2). Each
self-modification has a single parent.

### 9. ShinkaEvolve (Lange et al. 2025) `[partial]`

**State.** Islands, as in FunSearch and AlphaEvolve. Migration exists, but "we prevent the
island-specific best-performing program from migrating" (§3.1).

**Parent selection.**
- Power law: p_i = r_i^(−α)/Σ_j r_j^(−α), with "α = 0 yields uniform sampling, while α → ∞ implements hill-climbing".
- Weighted: the DGM form, with α₀ set to the median fitness (§3.1).

**Operators.** Diff edits, full rewrites, and a "Crossover Mutation … an additional archive program
is sampled and an LLM is prompted to combine programs" (§3.2). Novelty rejection: if the maximal
embedding cosine to the island "exceeds a threshold (e.g., η = 0.95), we query an LLM to further
assess whether the program is meaningfully different" (§3.2).

**Model choice.** A UCB1 bandit over LLMs, rewarded by exp(max(r_i − r_i^b, 0)) − 1 (§3.3).

**Numbers.** Circle-packing state of the art "using only 150 samples" (Abstract).

### 10. Analyses of these systems, 2025–2026

**Mutation without selection is a Markov chain with attractors** (Gurkan, Stonedahl, Wilensky 2026).

Set-up:
- One parent program goes in and one validated mutant comes out per step. "All experiments accept every valid mutation (one candidate per step, no selection pressure)", for 300 steps (§4).
- The DSL is a typed Lisp for a gridworld.
- Each program also gets a "skeleton" with terminals abstracted (§3.1).
- Variations: 50 prompts, 7 models, 30 replications.

Results:
- "in 87% of chains, over 93% of mutations revisit a previously seen structural form" (Abstract).
- GP subtree mutation gives about 270 unique programs and 143 unique skeletons per chain. The median LLM chain gives about 10 skeletons (§5.1).
- Under one prompt, chains visited a mean of 1.7 skeletons (§5.2).
- Claude Sonnet 4 went "as few as 6 unique programs and 1 unique skeleton". GPT-5 Mini with reasoning reached "up to 301 unique programs and 225 unique skeletons" (§5.3).
- 2-cycles dominate at the program level and self-loops at the skeleton level (§5.4, Table 4).
- "in some instances selection may mask rather than prevent structural convergence" (§6).

Limits stated: "a single constrained Lisp-like DSL"; "purely genotypic"; four prompts per model,
"no replication" (§6).

**Simple baselines match code-evolution pipelines** (Gideoni, Risi, Gal 2026).

Baselines:
- IID RS: sample programs independently and take the best.
- SCS: "conditioning on a random subset of the programs that successfully ran in the previous generation … no explicit fitness-based selection" (§3).

Results at a $20 budget with Gemini-2.5:
- SCS matches or exceeds ShinkaEvolve on 6/9 bound problems and AlphaEvolve on 4/9 (Table 1).
- The same pipeline with an expert prompt found the known circle bound 3/3 times. With a minimal prompt it found it 1/3 (§4.1).
- Reformulating the uncertainty inequality moved every method to 0.3482 from 0.3521: "the search space matters far more than the exact search algorithm" (Abstract; §4.3).
- Agentic scaffolds: all searchers lose more than 10% from validation to test, because "scaffolds … will be picked not due to their performance but mostly due to the evaluation's stochasticity" (§5).
- ALE-Bench: both baselines beat ShinkaEvolve on 8/10 problems (§7).

The authors call this "a confined form of open-endedness", because the search space, domain
knowledge and evaluation are "manually designed" (§1, §4.3).

**Principle-level collapse** (Ran et al. 2026) `[partial]`.

Model: x_{t+1} ∼ Σ_p q(x | p, H_t) P(p | H_t) (Eq. 1). "principle-level collapse means the weights
P(p | H_t) have concentrated on a few principles and stopped moving while candidates within them
can still change" (§3.1). Across 161 runs, "78.3% receive support for collapse, including 55.3%
with strong support" (Abstract). Diversity injection (higher temperature, several LLMs, web search)
"provides limited and inconsistent benefits" (Abstract). On archives: "Mainstream LLM optimizers
typically apply selection directly to surviving candidates and keep no archive at the principle
level" (§2).

### 11. Answers to the lane's four flags

1. **Two parents in, two children out, both staying.** Not found in any source read. Nearby cases:
   - FunSearch: 2 parents in, 4 samples out, all correct ones stored, parents kept.
   - LMX: k parents in, up to 3 children out; P ∪ P_new is then cut to n.
   - EvoPrompt GA: 2 parents in, 1 child out; the top N of 2N survive.
   - EvoPrompt DE: one survivor of the pair (p_i, p′_i).
   - Promptbreeder: the winner is kept and the loser is overwritten by the winner's mutant.
   - ShinkaEvolve crossover: one child.
   - MAP-Elites (ELM, QDAIF): the parent stays in its cell, and the child takes a cell only if the cell is empty or the child beats the occupant.
2. **Child receives material without attribution.**
   - LMX: unlabelled, randomly ordered parents.
   - Promptbreeder: prompt crossover; EDA lists with fitness hidden.
   - EvoPrompt: crossover and DE in one LLM call.
   - FunSearch: parents renamed `v0`/`v1` by score rank, with no origin.
   - None of the sources reports tracking which parent contributed which material inside a child.
   - Lineage records exist outside the prompt: DGM child counts, Promptbreeder's lineage elites.
3. **Evaluator is a prediction task.**
   - Promptbreeder: Q&A accuracy.
   - EvoPrompt: dev-set accuracy, ROUGE, SARI.
   - AlphaEvolve: the ML-pipeline example uses `top_1_acc`.
   - Simple Baselines: AIME and Kaggle.
   - QDAIF: the evaluator is itself an LM predicting a label token.
   - Held-out generalisation tests: FunSearch bin packing, AlphaEvolve kernels and scheduler, EvoPrompt test sets.
4. **Human sets the objective.** In every system read:
   - FunSearch: `evaluate`, plus the skeleton.
   - AlphaEvolve: "Human defines 'What?'".
   - ELM: fitness, behaviour axes and commit messages.
   - QDAIF: the diversity axes in natural language.
   - Promptbreeder: the problem description D.
   - Gideoni et al.: search space, domain knowledge and evaluation are "manually designed".

---

## Part II. Beside his words

His words are as quoted in BRIEF-4. Everything set beside them is `[mine]`.

"the rule is that nothing moves without at least one change in tag configuration"
- `[mine]` MAP-Elites (ELM §3.2; QDAIF §3) admits a child only if it lands in an empty cell or beats the occupant of its cell. Cells are set by a descriptor, not by the child's raw content.
- `[mine]` Some filters reject a child that is too close to existing content: ShinkaEvolve at cosine > 0.95 plus an LLM judge (§3.2); Promptbreeder's EDA list at BERT > 0.95 (§3.2.2).
- `[mine]` Gurkan et al. measured how often an LLM mutation leaves the skeleton unchanged. In 87% of chains, over 93% of steps revisit a seen skeleton (Abstract).

"they always stay two" / each may "mutate and evolve"
- `[mine]` No source has a two-in, two-out operator in which both survive (Part I §11.1). FunSearch keeps both parents and adds up to four children to the same island (Methods; SI Table E.2). Promptbreeder's binary tournament overwrites the loser (§3).

BRIEF-4's wording, which is not a quotation of him: what crosses from one to the other carries
"no mark of origin"; the receiver holds it as its own.
- `[mine]` LMX parents enter as bare concatenated text (Alg. 1). Yet the order of unlabelled parents still shifts the children: "An ascending input prompt produces ascending output" (§5.3).
- `[mine]` Promptbreeder prompt crossover copies a task-prompt from another member with no record (§3.2.5).

"importantly i want this to be treated like a markov process"
- `[mine]` LMX Theorem 5.1 writes the population loop as P_{t+1} = S_n ∘ {x_i ∼ LMX(P_t)}. The next population depends only on the present one.
- `[mine]` Gurkan et al. build transition graphs of one-parent chains with no selection and report attractors and 2-cycles (§5.4).
- `[mine]` In FunSearch, DGM and ShinkaEvolve, the state on which each step depends is the whole database or archive, plus clocks: FunSearch's 4-hour reset and its T_cluster schedule in n mod N.

"expressions don't impose their adjudication on other expressions"
- `[mine]` In every system read, the score comes from a component outside the units: a user `evaluate`, a dev set, a simulator, or a separate LM call (QDAIF §3; AlphaEvolve §2.4).
- `[mine]` Gideoni et al. show that selection by a noisy external score picks "subpar scaffolds" (§5).

"something … unbeknownst to either expression … on their own terms. This makes each simulation gradable"
- `[mine]` Things kept from the operator:
  - Promptbreeder hides fitness values from the EDA prompt (§3.2.2).
  - FunSearch removes the functions before `priority_v0` from the prompt (Methods).
  - Held-out test sets: EvoPrompt (§4.1), FunSearch OR2–OR4 (Table 1), AlphaEvolve "unseen test dataset" (§3.3.1).
- `[mine]` The gap between graded and held-out: >10% validation-to-test drops (Gideoni et al. §5); QDAIF reward hacking at 0.995–1 (§5).

"source of determinism that sits in a superposition in and outside the system": "new LLM sessions introducing new expressions; the system evolving; a product the repository's owner wants produced"
- `[mine]` Promptbreeder's zero-order operators regenerate from the problem description D, "similar to uniform re-sampling" (§3.2.1).
- `[mine]` Gideoni et al.: "further performance improvements would likely stem from components external to the search pipeline, which in existing systems are typically kept fixed" (§1).
- `[mine]` AlphaEvolve: "Human defines 'What?'" (Fig. 2).

"Within one expression there is also simulation (sub-sessions), confined to that expression"
- `[mine]` AlphaEvolve's evaluation cascade runs stages within a single candidate (§2.4). The DGM self-modification step runs a diagnosis model on one agent's own logs (C.3).

---

## Formal pieces for the specification `[mine]`

Each piece is lifted from a source. Its hypotheses are as the source states them.

**F1. Variation operator** (LMX §2.2, Eq. 4). Given candidate space X and parents X ⊂ X,
x ∼ g(X). |X| = 1 is mutation and |X| > 1 is crossover. Encoding E: X → Y, fitness f(E(x)).

**F2. LMX operator** (Eq. 6). LMX(x₁…x_k) = ψ(LLM(φ([x₁…x_k]))), where φ formats the list into a
prompt and ψ extracts children from the output. Output count per call is not fixed (≤ 3 in §4.1–4.2).

**F3. Theorem 5.1 (EDA representation).** Hypotheses: the population P_t is fed whole to LMX, and
S_n refines N > n candidates to n. Then P_{t+1} = S_n ∘ ψ ∘ β_N ∘ LLM_o ∘ φ(P_t), equivalently
D_{t+1} = α ∘ S ∘ β(D_t) with α = LLM_o ∘ φ and β = ψ ∘ β_N. Status: a proof by rewriting, not a
convergence result.

**F4. Theorem 5.2 (weight-based universality).** For any genetic operator g on X and ε > 0, if φ:
2^X → V* is injective and ψ: V* → X is surjective, then there exists an LLM with
|Pr[x | g(X)] − Pr[x | LMX(X)]| < ε for all X, x. This rests on universal approximation by
transformers.

**F5. Theorem 5.3 (prompt-based universality).** If the LLM is a UTM and ψ is surjective, there
exists φ with the same ε-bound.

**F6. MAP-Elites insertion** (ELM §3.2; QDAIF §3). Archive A: cells → (solution, quality). For a
child c with descriptor cell b(c) and quality q(c): if A[b(c)] is empty or q(c) > q(A[b(c)]), then
A[b(c)] ← c; otherwise c is discarded. The parent is chosen uniformly among filled cells (ELM) or
from nearby cells (LMX-Near). QD score is the sum of the best qualities over cells.

**F7. FunSearch programs database** (Methods Eq. 1; SI F.7–F.13). Islands 1..m. In island I,
clusters are keyed by score signature σ ∈ ℝ^{|inputs|}, with score s = reduce(σ).

Prompt sampling:
1. Draw island I ∼ Uniform.
2. Draw k clusters (distinct) with P_i ∝ exp(s_i/T_c), where T_c = T₀(1 − (n_I mod N)/N).
3. Within each cluster, draw a program with P ∝ exp(ℓ̃/T_p), where ℓ̃ = (ℓ − min ℓ)/(max ℓ + 10⁻⁶) and ℓ = −length.
4. Sort the chosen programs ascending and rename them v0…v_{k−1}.

Register: each correct child goes into I. Reset: every Δt, the m/2 islands with the lowest best
score (ties broken by N(0, 10⁻⁶) noise) are emptied, and each is seeded with the best program of a
uniformly chosen survivor. Values used: k = 2, m = 10, Δt = 4 h, T₀ = 0.1, N = 30 000, T_p = 1,
4 samples per prompt.

**F8. Fitness-proportional (roulette) selection** (EvoPrompt §3.2): p_i = s_i/Σ_j s_j. GA update:
P_{t+1} = top_N(P_t ∪ C_t) with |C_t| = N. DE update: for each i, keep argmax{f(p_i), f(p′_i)}.

**F9. Microbial binary tournament** (Promptbreeder §3). Draw a pair (u, v). Let w =
argmax{f(u), f(v)} and l the other. Then l ← mutate(w) and w is unchanged. A generation pairs the
whole population at random.

**F10. Sigmoid-performance × novelty-bonus selection** (DGM C.2; ShinkaEvolve §3.1):
p_i ∝ σ(λ(α_i − α₀)) · 1/(1 + n_i), over eligible parents, where n_i is the child count.
DGM uses λ = 10, α₀ = 0.5, with α_i < 1 required. Shinka uses α₀ = median fitness.

**F11. Rank power-law selection** (ShinkaEvolve §3.1): p_i = r_i^(−α)/Σ_j r_j^(−α). α = 0 gives
uniform selection and α → ∞ gives hill-climbing.

**F12. LM-probability evaluator** (QDAIF §3). Quality = log(P_LM("yes" | text, query) /
P_LM("no" | text, query)). Each diversity coordinate is the same with a pair of labels. Binning is
non-uniform because the map from logit to perceived attribute is non-linear (A.31).

**F13. Neutral mutation chain** (Gurkan et al. §3–4). The state is a program x_t, and x_{t+1} ∼
M(· | x_t), where M is the LLM operator restricted to valid outputs (with retries). There is no
selection. Measures:
- U_prog(t) and U_skel(t): cumulative unique programs and skeletons.
- Simple cycles of the transition graph.
- Mean degree entropy.
- Normalised token Levenshtein distance between successive programs.

**F14. Principle-level collapse diagnosis** (Ran et al. §3). Model: x_{t+1} ∼ Σ_p q(x | p, H_t)
P(p | H_t). Effective principle count: N_eff = exp(−Σ_p π̂(p) ln π̂(p)) over the retained set
A(b). Headroom = [f(x_ref) − max_{t≤T} f(x_t) ≥ γ]. Strong collapse = Headroom ∧ Plateau ∧
Narrow, with task-specific cut-offs (Table 1).

**F15. Probability of dominance** (Gideoni et al. §5.1). P(A₁ > A₂, …, A_M): the probability that
one run of A₁ outperforms one run of each alternative. It generalises the probability of
improvement P(A > B).

**F16. Cost identity** (EvoPrompt C.3). API requests = N · T · (1 + |D|) for population N,
iterations T, and dev set D.

---

## Looked for and not found

- An operator taking two parents and returning two children that both persist: not found in the sources read.
- An exact AlphaEvolve database formula (cell definitions, island count, migration and reset): the white paper gives none (§2.5).
- A convergence theorem or runtime bound for LLM-as-mutation evolution: none in these sources beyond LMX's representation and universality theorems. Gurkan et al. call further formalisation "future work" (§6). An arXiv search for runtime analyses of LLM mutation returned nothing relevant.
- FunSearch prompt with numeric scores: the paper does not say scores are shown, only ranks.
- Any system in which the units themselves set or grade the objective: in every system read, the evaluator sits outside the units.

## Not read

- OpenELM. No standalone paper was found on arXiv. The library is cited in QDAIF §2.1 as Bradley et al. 2023a, but its documentation and book chapter were not read.
- FrugalEvo (arXiv 2610.03675, cost-aware LLM program evolution): downloaded, not read.
- Zhang et al. 2024, "Understanding the Importance of Evolutionary Search in Automated Heuristic Design with LLMs" (arXiv 2407.10873): not read.
- ShinkaEvolve §4 results, ELM appendices, QDAIF most appendices, AlphaEvolve mathematical appendices, FunSearch SI B–D: not read.
- Digital Red Queen, LLaMEA behaviour-space analyses, Redko et al. 2026 and Wiedemann et al. 2026 (cited by Ran et al. and Gurkan et al.): not read.
