# W3. Does human and social expression need amplitudes with phase? The published record, tested

Agent-written 2026-11-09 (CST), strand W3 of the wave pass. Brief: `BRIEF.md` in this folder. Billy's order of 10:41 CST and his standard of 10:29 CST are quoted there and are not repeated here.

**The question.** "Akin to electron waves" means more than a field. An electron's wave is a complex amplitude: what is read is |ψ|², and the phase between parts of ψ shows only as interference. So the question is whether anything in the published record of human and social behaviour *requires* such amplitudes, rather than a classical probability density over the same field.

**What this strand adds to S5 and D3.** S5 listed the quantum-cognition studies, mostly from abstracts. D3 showed that a Lindblad wave adds only coherences, visible only under an intermediate measurement. This strand goes further in four ways:
- it reads the key critiques in full;
- it recomputes their numbers;
- it proves what any such data can and cannot require;
- it covers group scale, the social laser and machine learning.

It also corrects one statement of D3 (Theorem W3-8).

**Checks.** All are in `code/W3/w3_checks.py`, standard library only, run as `python3 -E -s -B w3_checks.py`. The output is saved in `code/W3/w3_checks.out` and quoted below. Run time is under 2 seconds.

---

## 1. Answer

1. **No published result requires amplitudes, with or without phase.** Every effect cited for quantum cognition has an exact classical model whose measurements disturb the state. This covers order effects, the QQ equality, violations of the law of total probability, the disjunction and conjunction effects, and the interference of a choice with later confidence. Theorem W3-1 proves this for any data of these kinds, and check C1 reproduces 200 random quantum models exactly.
2. **What the record does support is narrower.** A projective (Hilbert-space) model predicts one parameter-free regularity, the QQ equality, and it held:
   - on 72 of 73 question pairs (sum χ² = 76.04, df = 72, p = 0.35, recomputed in C4b);
   - one pair (Rose and Jackson) fails it badly (χ² = 25.4, p = 4.6 × 10⁻⁷).

   That counts as a confirmed risky prediction, so it is evidence *for* the projective model as a good description. It is not proof that amplitudes are needed. A classical "consistency-pull" model satisfies QQ exactly, with order effects as large as 1.04 (C2b, Theorem W3-2).
3. **The QQ equality cannot see phase.** It holds identically for real and complex amplitudes and for mixed states (C2a). More generally, any data from one system measured in sequence can be reproduced exactly with *real* amplitudes in twice the dimension (Theorem W3-3, C3).
   - Complex phase has been shown to be necessary in exactly one kind of experiment: networks with two independent sources (Renou et al. 2021; Chen et al. 2022).
   - No human or social data of that form exist.
4. **The simplest amplitude models fail outright.** The non-degenerate (two-dimensional) quantum models of question order fail the reciprocity test (Boyer-Kassem, Duchêne and Guerci 2016):
   - 59 of the 66 Pew surveys fail it, as do all 6 of the Wang and Busemeyer 2013 data sets;
   - the 7 Pew surveys that pass show no order effect, so they need no quantum model at all.
5. **True contextuality.** Once direct influences are separated out, nothing in the polls is contextual (Dzhafarov, Zhang and Kujala 2016): 73 question pairs, Schröder staircases, word priming, and over 11 million dichotomisations of psychophysical matching. Contextuality has been found only in designed choice experiments with a forbidding instruction (Cervantes and Dzhafarov 2018; Basieva et al. 2019: D = 1.22 to 1.55 in 5 of 6 experiments). That does not point to amplitudes, for two reasons:
   - those correlations reach the "PR-box" value 4, beyond the quantum limit 2√2 (C4d);
   - the authors themselves give a classical mental-state model, with 7 parameters, that fits the data exactly.
6. **Group and social scale: there is no test.**
   - The social laser's mean-field equations are blind to phase. Rotating every phase leaves intensity and inversion bit-for-bit unchanged (C5), and the threshold D_c = κγ₂/(g²N) is the semiclassical laser threshold.
   - Its only empirical study is a qualitative content analysis of Swedish newspapers and Facebook threads.
   - No test of interference in collective judgment, opinion dynamics or social systems was found.
7. **Machine learning cannot decide it either.**
   - A complex-valued layer is exactly a real layer of twice the width with tied weights (C6), so complex networks compute nothing that real ones cannot.
   - Wins at matched budgets exist only where the data carry physical phase (radar, radio, spectra), or as small inductive-bias gains in text.
   - Such a win shows a useful parameterisation, not that expression is made of amplitudes.
8. **The one test that decides, and why the model's data cannot carry it.** Amplitudes and classical densities part only under a premise that restricts the classical side: **non-invasiveness**. This means that making or withholding a measurement does not change the distribution of other measurements.
   - Under that premise a classical density gives I₂ = 0 on every pair of channels, and K₃ ≤ 1 in the Leggett-Garg form.
   - An amplitude field gives I₂ ≠ 0, I₃ = 0 and a phase-closure law over three channels, and K₃ up to 1.5 (C7).
   - Every behavioural data set analysed so far violates non-invasiveness. Basieva et al. 2019 state that consistent connectedness is never satisfied in behavioural experiments.
   - Archival records (dated events, texts, protest counts, attention series) contain only one condition, in which everything is observed. They cannot hold an interference contrast at all (Theorem W3-7).
9. **Verdict.** "Expression requires amplitudes with phase" is **refuted as a necessity**, for every kind of data that exists or that the model collects. "An amplitude field is the right description" is **conditional on a named test**: the non-invasive three-channel test of §4, run as a designed experiment. The cone model's data can never carry it. A wave of activation over the field (his Q1 to Q3) needs no complex phase. A classical wave equation with a signed amplitude, such as the telegraph equation, already has waves, clusters, finite speed and memory.

---

## 2. Theorems and derivations

### W3-1. Classical sufficiency: every sequence-of-judgments data set has an exact classical model

**Statement.** Let an experiment offer conditions c. Each condition is a finite sequence of questions, and each yields a distribution P_c over answer strings. Then there is a classical stochastic process that reproduces every P_c exactly:
- its state is a classical variable;
- each question is answered by a kernel K(answer | state, question);
- answering updates the state.

In particular, order effects, failures of the law of total probability (the "interference term" P(B) − Σₐ P(A=a)P(B|A=a)), and the disjunction and conjunction effects all have exact classical models.

**Proof.** Let the state be the history h of questions asked and answers given so far, and set K(x | h, Q) = P_c(x | h) for any condition c whose sequence begins with h followed by Q. This is well defined because a condition's distribution over continuations depends only on what has been asked and answered so far: a later question cannot act on an earlier answer. Multiplying the kernels along a sequence returns P_c by the chain rule. ∎

The construction is a classical model with measurement disturbance: asking changes the state. It is the "direct influences" of Dzhafarov and Kujala, which their papers treat as the default, not the exception.

**What it settles.** Any claim that order or interference data "reveal quantum nature" must rest on an extra premise that restricts classical models: non-invasiveness, a bound on dimension, or parsimony. The data alone never force amplitudes.

**Check C1.**
- Setup: 200 random quantum models (dimension 2 to 5, real or complex, projectors of random rank), with every distribution for the sequences A, B, AB, BA and ABA.
- Output: largest |classical − quantum| = 5.55e-17; largest interference term reproduced = 0.482.

### W3-2. The QQ equality: what it is, what it shows, and a classical model that meets it

**Statement.** Code the answers as ±1. Write V₁, W₂ for the answers to A then B, and V₂, W₁ for B then A. Let P and Q be the "yes" projectors, and let I be the identity operator (here I means only that).
- (a) Every Lüders-projective model satisfies E[V₁W₂] = E[V₂W₁], for any dimension, real or complex amplitudes, and pure or mixed states. Equivalently, p(A yes, B yes) + p(A no, B no) is the same in both orders. This is the QQ equality (Wang and Busemeyer 2013; Wang et al. 2014).
- (b) The classical consistency-pull model satisfies QQ exactly while showing order effects:
  - the latent pair (a, b) has any joint law J;
  - the first answer is reported truly;
  - the second is reported truly with probability 1 − λ and copies the first with probability λ, the same λ in both orders.
- (c) A classical anchoring model whose pull λ_A ≠ λ_B depends on the question generically violates QQ. So QQ is a real constraint. It is just not one that only amplitudes meet.

**Proof.**
- (a) P_AB(agree) = ‖QPψ‖² + ‖(I−Q)(I−P)ψ‖² = ⟨ψ|PQP + (I−P)(I−Q)(I−P)|ψ⟩. Here PQP + (I−P)(I−Q)(I−P) = I − P − Q + PQ + QP, which is symmetric in P and Q. Mixed states are averages. (This is the derivation in Dzhafarov, Zhang and Kujala 2016, §3, read in full.)
- (b) P_AB(agree) = J(a=b) + λJ(a≠b) = P_BA(agree). The marginals are p_AB(B=1) = (1−λ)J(b=1) + λJ(a=1) and p_BA(B=1) = J(b=1), which differ whenever J(a=1) ≠ J(b=1).
- (c) P_AB(agree) − P_BA(agree) = (λ_B − λ_A)J(a≠b). ∎

**Checks C2.**
- QQ residual: max 4.4e-16 (real amplitudes) and 3.3e-16 (complex), with order effects up to 0.665 and 0.604.
- Consistency-pull model: residual 2.2e-16, with order effects up to 1.039.
- Question-specific anchoring: median |QQ residual| 0.131.

**Reading of (b) [READING].** Kellen, Singmann and Batchelder 2018 build classical models of exactly this "mirrored" kind and propose them as the benchmark that quantum accounts must beat. Only their abstract, through a third-party summary, was read, so (b) is my own construction and is not attributed to their exact model. Boyer-Kassem et al. (§6, read in full) report the earlier claim (Wang and Busemeyer 2009) that Bayesian and Markov models do not in general satisfy QQ. W3-2(b) shows that the qualifier "in general" carries the weight.

**The record on QQ** (recomputed, C4b, from the supplementary table S1 of Dzhafarov, Zhang and Kujala 2016, read in full):

| Item | Number |
|---|---|
| Question pairs | 73: 66 Pew surveys (N = 125 to 927 per order), 4 Gallup polls (N ≈ 500), 3 others (N = 106 to 305). Wang et al. 2014 give 651 to 3,006 per survey in total, from the abstract. |
| Joint test of QQ over 72 pairs | sum χ² = 76.04, df = 72, p = 0.350 (DZK report p > 0.35) |
| Pairs failing QQ at p < .05 | 3 of 72, against 3.6 expected by chance |
| Rose and Jackson pair | χ² = 25.42 (df 1), p = 4.6 × 10⁻⁷. QQ fails. Wang and Busemeyer explain it away; DZK note it. |
| CbD contextuality, ΔC > 0 | 6 of 73, all small. The largest is ΔC = 0.063, and QQ cannot be rejected in 5 of the 6. DZK: no evidence of contextuality. |

### W3-3. Phase is never required by data from one system measured in sequence

**Statement.** Take any complex model on ℂⁿ: a state, unitary evolutions and projective measurements. Map z = x + iy to (x, y), and each operator A + iB to the real matrix [[A, −B], [B, A]]. The resulting real model on ℝ²ⁿ gives the same probability for every sequence of outcomes and evolutions.

**Proof.** The map is a *-homomorphism: it preserves products, adjoints (the transpose of the image equals the image of A†), sums and the identity. So projectors go to projectors and unitaries to orthogonal matrices. It is also an isometry: ‖z‖² = ‖x‖² + ‖y‖². The probability of a sequence is ‖Π_k U_k P_k ψ‖², which is preserved. ∎ (This is the standard "doubling" result. Renou et al. 2021, read in abstract, take it as known for single systems and show that real and complex quantum theory part only in networks with independent sources.)

**Check C3.** 100 random complex models, each with three measurements and an evolution between them: max |P_complex − P_real(2n)| = 3.3e-16.

**What it settles.** "Amplitudes with phase" splits into two claims.
- *Amplitudes* (signed, interfering): possible, and testable only as in §4.
- *Complex phase specifically*: never forced by any data on one agent, or on a population treated as one system.

The one experiment that forces complex numbers needs two independent sources feeding three parties. It was done with superconducting qubits (Chen et al. 2022, resolved) and photons. Nothing in social data has that structure, or could be shown to.

### W3-4. The individual-scale record, beyond QQ

| Study | What was tested | Size | Result | Read |
|---|---|---|---|---|
| Boyer-Kassem, Duchêne, Guerci 2016 (MSS 80) | "Grand Reciprocity" p(b\|a) = p(a\|b), implied by every non-degenerate (rank-1) quantum model | 72 data sets (66 Pew, 3 Moore/Gallup, 3 more) plus Conte et al. 2009 | 59 of 66 Pew and all 6 Wang and Busemeyer 2013 sets fail. The 7 Pew sets that pass show no order effect (p = 0.17 to 0.94). Conte et al. fail too (one test, p = 0.029). Conclusion: only degenerate (higher-dimensional) models remain, and the authors warn that those face constraints of their own, still to be found. | Full (arXiv 1501.04901v4) |
| Dzhafarov, Zhang, Kujala 2016 (Phil. Trans. A) | Contextuality-by-Default, after removing direct influences | 73 question pairs; Schröder staircase (≈50 per context); 23 word combinations (61 to 65 each); 7 psychophysical experiments with 1,000 to 2,000 trials each | ΔC ≤ 0 throughout, apart from 6 small exceptions among the polls. Their verdict: "none of these data provides any evidence for contextuality". | Full |
| Cervantes, Dzhafarov 2018 (Decision 5) | Designed rank-4 system with a forbidding instruction (Snow Queen) | Crowdsourced | First positive contextuality, with a 99.99% bootstrap interval above 0 | Via Basieva et al. 2019, full |
| Basieva, Cervantes, Dzhafarov, Khrennikov 2019 (JEP: General) | Same design, six experiments | 6,192 participants, 1,482 to 2,110 per context | D = 1.361, 1.440, 1.548, 1.223 (rank 3), 0.758 (rank 4); one experiment noncontextual, D = −0.984 (C4c recomputes 0.756 and −0.984). The authors give a classical 8-state model with 7 parameters that fits experiments 1 to 4 exactly. | Full |
| Khrennikov, Basieva, Dzhafarov, Busemeyer 2014 (PLoS ONE) | Order effect together with response repeatability | Theory | Projective quantum models cannot give both at once | Abstract (via S5) |
| Kvam, Pleskac, Yu, Busemeyer 2015 (PNAS) | Does a choice at t₁ change confidence at t₂? | 9 people × 2,688 trials | Quantum walk preferred for 7 of 9; group log Bayes factor 1,713. Effect ≈ 1.2 points on a 100-point scale. | S5's reading (full summary); not re-read here |
| Busemeyer, Kvam, Pleskac 2019 (Sci. Rep.) | Markov and quantum models compared, out of sample | 11 people × ≈1,000 trials | Quantum beat plain Markov. A Markov model with drift variability matched it, and beat it at high coherence. | S5's reading (full) |
| Tversky, Shafir 1992; Shafir, Tversky 1992 | Disjunction effect | Classic | Gamble: accept a second play after a win ≈69% and after a loss ≈59%, but ≈36% when the outcome is unknown. Prisoner's dilemma: defect 97% (other defected), 84% (other cooperated), 63% (unknown). Both fail the law of total probability. | Memory (DOIs resolved) |
| Tversky, Kahneman 1983 | Conjunction fallacy (Linda) | Classic | ≈85% rank "bank teller and feminist" above "bank teller" | Memory (DOI resolved) |

By W3-1, every row is reproduced exactly by a classical model with disturbance. The two contextual rows also have an explicit classical model, the authors' own.

**Why the designed contextuality does not point to amplitudes** (C4d). In experiments 5 and 6 the instruction forbids answer pairs, so s_odd takes its largest possible value, n = 4. For a system with no direct influences, Hilbert-space correlations cannot exceed 2√2 = 2.828 (the Tsirelson bound). The contextuality found is therefore set by a rule given to the respondents, not by a Hilbert-space structure. The authors say as much in §1: contextuality analysis is not a predictive model of behaviour, and both contextual and noncontextual systems arise from ordinary psychological models.

### W3-5. Group and social scale: the social laser is phase-blind, and untested

**What it is** (Khrennikov 2016, Phil. Trans. A 374:20150094, arXiv 1512.05386, read in full):
- people are two-level "social atoms";
- news is a boson "information field";
- a pump creates population inversion, and stimulated emission yields coherent mass action.

The author says in §8 that he does not attempt to connect it to particular protests.

**The mean-field form** (Khrennikov's 2025 review, arXiv 2510.16012, §12, read in its relevant sections, citing Alodjants et al.) consists of the Heisenberg-Langevin equations:
- da/dt = −(κ + iω₀)a + igN⟨σ₋⟩;
- dσ₋/dt = −(γ₂ + iω_s)σ₋ + igaσ_z;
- dσ_z/dt = −γ₁(σ_z − D₀) − 2ig(a†σ₋ − aσ₊);

with threshold D_c = κγ₂/(g²N).

**Statement.**
- (a) These equations are invariant under a → ae^{iφ}, σ₋ → σ₋e^{iφ}. So the intensity |a|² and the inversion σ_z, the only quantities ever compared with behaviour, do not depend on any phase.
- (b) At resonance, in the rotating frame, the equations close on real variables. The threshold follows from the real steady state, s = gaz/γ₂, which gives da/dt = (−κ + g²Nz/γ₂)a. These are the semiclassical Maxwell-Bloch equations, and their threshold is the textbook classical laser threshold (Haken; from memory).

**Proof.** Direct substitution for (a). Setting ω₀ = ω_s = 0 for (b). ∎

**Check C5.** κ = 1, g = 0.05, N = 400 and γ₂ = 1, so D_c = 1.000.
- Below threshold (D₀/D_c = 0.5, 0.9), |a|² decays to 3.5e-59 and 1.7e-17.
- Above it (1.1, 1.5, 2.0), |a|² goes to 2.11, 25 and 50.
- Every value is identical for initial phase 0 and 1.234.
- The inversion clamps at D_c (1.000), as a classical laser's does. At 1.1 it had not fully settled by T = 200.

**The empirical record at group scale.**
- **Rodin and Khrennikov 2023** (preprint, as summarised in the 2025 review §16, relevant sections read). Newspaper counts of "Ukraine" (about 4,000 articles in March 2022) and a discourse analysis of 98 Facebook threads. This is qualitative, with no model fitted, no prediction and no classical comparison.
- **Tsarev, Trofimova, Alodjants, Khrennikov 2019** (Sci. Rep. 9:18039, abstract read). A super-radiant phase transition model, compared with cellular-automaton social-impact models in a limit. Its abstract claims that dropping the quantized field loses information about arousal, but reports no fit to data.
- **Khrennikov 2018** (Kybernetes; resolved, not read). Colour revolutions, Brexit and Trump discussed through the model; no quantitative test is known to me.
- **Other searches.** OpenAlex ("social laser quantum-like collective protest empirical data", since 2016) returned 0 works. Lune returned only computer-science papers. S5's searches on quantum-walk opinion dynamics also found no out-of-sample test.

**What it settles.**
- Threshold behaviour, sudden cascades and synchronised action are what the social laser explains. A classical threshold or contagion model explains the same things, and the laser's own mean field *is* a classical rate model in its observables.
- No collective-scale observation of interference, meaning a contrast between measured and unmeasured intermediate conditions, exists in the record searched.

### W3-6. Machine learning: complex networks are tied real networks

**Statement.** A complex linear map W = A + iB acting on z = x + iy, followed by the "split" activation f(Re) + if(Im), is exactly a real layer on (x, y) with weight [[A, −B], [B, A]] followed by f. Holomorphic or modulus-phase activations are fixed real nonlinear maps of (x, y) as well. So every complex-valued network is a real-valued network with constrained weights, twice the width and the same depth.

**Proof.** (A + iB)(x + iy) = (Ax − By) + i(Bx + Ay). ∎

**Check C6.** 200 random layers: max difference 3.6e-15.

**Consequence for Q11.** An ML comparison can show only that a phase-structured *parameterisation* generalises better at a fixed budget, never that the target is amplitude-valued. The record:

| Paper | Task | Matched real baseline? | Result | Read |
|---|---|---|---|---|
| Trabelsi et al. 2018, Deep Complex Networks | images, music transcription, speech | partly | gains largest on audio, which has physical phase | Memory (resolved) |
| Wang et al. 2020, ICLR, "Encoding word order in complex embeddings" | text classification and translation | against position-embedding baselines | small gains; phase encodes position | Lune passage |
| Li, Wang, Melucci 2019, NAACL, CNM | question-answer matching | yes | competitive, sold on interpretability | Resolved; memory for result |
| Wu, Zhang, Jiang, Zhou 2023, NeurIPS | theory: one neuron by gradient descent | yes | complex neurons learn more, but more slowly | Lune passage |
| ICML 2026, open-set SAR recognition (Chen et al., TrustworthyQENN) | radar images (phase is physical) | real ConOSR at 2× channels or layers | real at 2×: AUROC 87.52 against complex at 0.5×: 89.15 on MSTAR | Lune passage (appendix table) |
| ICML 2026, Yildirim and Yücedağ, "Language as a wave phenomenon" | spectral language model | topology-matched real encoder | perplexity 6.15 (real, 13.5M) against 5.80 (complex, 12.9M). The authors grant that a real model could represent the same interactions in principle. | Lune passage |
| Kang 2026, arXiv 2607.17219 | QQ audit of an LLM's question-order effects | n/a | 17 of 18 and 7 of 8 item pairs saturated; no item certified; forced-binary log-probabilities judged inadequate | Abstract |

No task on social or expression data was found in which phase-bearing amplitudes beat a matched real model. Where complex networks win, the data carry physical phase or a periodic position code.

### W3-7. What could decide, and why the model's data cannot

**Definitions.** A *channel* is a route by which an expression can reach an outcome. A *non-invasive* intervention is one that opens or closes a channel, or makes or withholds a measurement, without changing the distribution of anything else (premise P-NI). In Contextuality-by-Default this is "consistent connectedness"; in Leggett and Garg 1985 it is "non-invasive measurability". With channels i, P(S) is the outcome probability when only the channels in S are open. Define I₂(i,j) = P(ij) − P(i) − P(j) and I₃ = P(123) − ΣP(ij) + ΣP(i) (Sorkin 1994).

**Statement.**
- **(a) Classical density under P-NI.** If an expression takes exactly one channel and closing the others does not disturb it, then I₂ = 0 for every pair. With measurements at three times, K₃ = C₁₂ + C₂₃ − C₁₃ ≤ 1.
- **(b) A pure amplitude field over the channels.** P(S) = |Σ_{i∈S} ψᵢ|², so the following hold, with no free parameter:
  - I₃ = 0;
  - I₂(i,j) = 2√(P(i)P(j)) cos θᵢⱼ;
  - phase closure: cos θ₀₂ ∈ {cos(θ₀₁ + θ₁₂), cos(θ₀₁ − θ₁₂)}.

  Three channels give 7 conditions. Five fix the parameters, and two predictions are left over. In the Leggett-Garg form, a two-level amplitude reaches K₃ = 3/2.
- **(c) Without P-NI, nothing decides.** By W3-1, a classical model in which each channel setting has its own kernel reproduces any table P(S), any K₃ and any CbD system.
- **(d) A passive record cannot carry even (b).** A record in which every variable is observed once, with no choice by the experimenter over what is observed, is one probability law on one space. Interference is a *difference between conditions* (measured against unmeasured, open against closed). A passive record contains one condition, so the contrast is undefined.

**Proof.**
- (a) Under P-NI, P(S) = Σ_{i∈S} pᵢ by additivity over disjoint routes. The K₃ bound is the Leggett-Garg inequality, which follows from a joint distribution of ±1 values: C₁₂ + C₂₃ − C₁₃ ≤ 1 for any three ±1 variables.
- (b) Expand the square. I₃ cancels term by term because |Σψ|² has only pairwise cross terms. Closure: θᵢⱼ = φᵢ − φⱼ up to the sign that the cosine hides. The qubit result K₃ = 2cos x − cos 2x has its maximum 3/2 at x = π/3.
- (c) Is W3-1.
- (d) Is immediate. ∎

**Check C7.**
- Pure amplitudes on 3 channels: I₂ = (−3.809, −2.634, 4.032), I₃ = −3.6e-15, closure met (0.9665 is one of the two predicted values).
- Classical density under P-NI: I₂ = 0.
- Qubit K₃ maximum 1.5000 at angle 1.0472 = π/3.

**Is P-NI ever available for people?** Not so far. Basieva et al. 2019 (§1.3, full) say consistent connectedness is never satisfied in behavioural experiments, and in DZK's 73 polls the order effects are themselves direct influences. Leggett-Garg tests on perception (Asano et al. 2014, resolved, not read) were reanalysed by DZK as Schröder-staircase data, with no contextuality once influences were counted.

**The one test, stated for the expression space.**
- **Design.** Choose three channels by which an expression reaches people, for example three platforms or three routes of coverage. Then randomise, between groups of comparable units, which subset of channels is open. All 7 subsets are needed, and a manipulation check that closing one channel leaves the others' own reach unchanged (P-NI) is required.
- **Outcome.** The probability of the outcome (uptake, joining) in each group.
- **Prediction of a classical density.** I₂ = 0.
- **Prediction of an amplitude field.** I₂ ≠ 0, I₃ = 0 and phase closure, within the bound |I₂(i,j)| ≤ 2√(P(i)P(j)).

If P-NI fails the manipulation check, the test is void, by (c).

**Can the model's data carry it?** No.
- Dated events, texts, protest counts and attention series are passive records. By (d) they hold one condition only.
- Even a natural experiment, such as a platform outage, is invasive: people move to the other channels. That is a direct influence, and by (c) a classical model absorbs it.
- The only data that could carry the test is a designed, randomised channel experiment of the kind above. That is outside the model's data, and it is not a fit on the record (the brief forbids fits in any case).

### W3-8. A correction to D3: phase can pick a direction round a loop, but only on odd loops, and a classical chain does it anyway

D3 (Simulation 4) says that a unitary hop from a cell-localised start cannot pick a direction round the loop, even with a flux phase. That is true for its four-cell loop and false for loops with an odd number of cells.

**Statement.** Let H(φ) be nearest-neighbour hopping on an N-cycle with phase φ per bond.
- (a) If N is even (the graph is bipartite), then P(cell j, t) is the same for φ and −φ, and the populations of the two neighbours of the start cell are equal at all times.
- (b) If N is odd, a nonzero flux can make transport directional.

**Proof of (a).** Complex conjugation K maps H(φ) to H(−φ). The sublattice sign S (+1 on even cells, −1 on odd ones) satisfies SHS = −H on a bipartite graph. So SK e^{−iH(φ)t} KS = e^{−iH(−φ)t}, and since S and K preserve the moduli of basis amplitudes, P_j(φ) = P_j(−φ). The reflection that fixes the start cell maps H(−φ) to H(φ) and swaps the two neighbours, so P₁(φ) = P_{N−1}(φ). For odd N there is no S, and (b) is shown by C8. ∎ (This agrees with the known result on chiral quantum walks, Zimborás et al. 2013, cited from memory and not checked.)

**Check C8.**
- Three-cell ring, phase π/2: max |P(0→1) − P(1→0)| = 0.9997, and from cell 0, max |P(cell 1) − P(cell 2)| = 0.9997.
- Phase 0: both 0.0000.
- Four-cell ring with flux π/8 and π/4: max |P(cell 1) − P(cell 3)| = 0.

**What it settles for Q7.** Complex phase is the one ingredient that lets a *closed, reversible* walk circulate. That is a genuine role for phase. It is not needed, though: an irreversible classical chain circulates with no phase at all (D3's own Law P). And on the even compass of four parts it does nothing.

---

## 3. Candidates against Q1 to Q12

The candidates:
- **(A)** a complex amplitude field over reality's cells, with Born readout;
- **(B)** the same with real, signed amplitudes;
- **(C)** a classical field: a density, or a classical wave amplitude, whose update may depend on what is measured (measurement disturbance);
- **(D)** an open-system hybrid: a Lindblad field that starts coherent and dephases into (C).

| Id | (A) complex amplitude | (B) real amplitude | (C) classical field with disturbance | (D) open-system hybrid |
|---|---|---|---|---|
| Q1 no dots | Meets: ψ is a field | Meets | Meets: a density over the space is a field, not occupancy | Meets |
| Q2 waves and clusters that form and move | Meets: packets; clusters need a binding potential | Meets | Meets: telegraph waves, travelling fronts, reaction-diffusion clusters | Meets |
| Q3 each cell holds a wave amplitude | Meets, in the Born sense | Meets, signed | Meets in the classical-wave sense: the telegraph field u(x, t) is a signed wave amplitude. Fails only if "amplitude" must mean a Born amplitude, which his pick (E067) does not say. | Meets |
| Q4 waves outside; deterministic order acts by constraint | Neutral: a potential V(x) from R8's field can enter H | Neutral | Neutral: R8 is already written for a classical field | Neutral |
| Q5 finite speed in reality's time | Fails as free Schrödinger (S5); meets as a local quantum walk or Dirac form (Lieb-Robinson) | Same as (A) | Meets as telegraph or persistent walk; fails as diffusion (D3) | Meets for local Lindbladians (Poulin 2010, via S5) |
| Q6 memory across moments | Meets: unitary evolution loses nothing | Meets | Meets if second order (telegraph) or given explicit state | Meets, decaying |
| Q7 cycles, and cycles of cycles | Closed walks circulate only with flux on odd loops (W3-8) | Cannot circulate: real H gives P(i→j) = P(j→i) | Meets: irreversible rates drive cycles directly (D3 Law P) | Meets, through its classical part |
| Q8 first-order action by constraint, edges never meet | Neutral | Neutral | Neutral | Neutral |
| Q9 persuasiveness ≤ persuadability | Meets: quantum data processing | Meets | Meets: classical data processing (R7) | Meets |
| Q10 probability readable from the wave | Meets: \|ψ\|² | Meets: ψ² | Meets: directly | Meets: the diagonal of ρ |
| Q11 ML-testable | Trainable. On passive data it is observationally equivalent to (C) by W3-1, and as a network it is a tied real net by W3-6, so it cannot be told apart by ML on the model's data. | Same as (A) | Meets: likelihood on observational series; the default against persistence | Trainable; separable from (C) only through the designed contrast of §4 |
| Q12 fixed de Sitter geometry | Neutral | Neutral | Neutral | Neutral |

**Reading of the table.**
- Nothing in Q1 to Q12 requires (A) or (B) over (C).
- Q1, Q2 and Q3, his words about waves and no dots, are met by a classical wave field.
- The only requirement on which phase does unique work is a closed, reversible loop turning (Q7, W3-8), and the irreversible classical route meets Q7 without it.
- Q11 is where (A) and (B) lose: on the model's data they cannot be tested apart from (C).

---

## 4. What a test on data would have to show

**The test that only one candidate can pass** is the randomised three-channel test of W3-7, under a verified P-NI:
- **(C)** passes only if I₂ = 0 on every pair;
- **(A) or (B)** pass only if I₂ ≠ 0, I₃ = 0 and phase closure hold, with |I₂| ≤ 2√(PᵢPⱼ);
- **(D)** predicts an intermediate result: I₂ shrinks as the time between channel exposure and outcome grows, falling roughly as (J/γ)² by D3's simulation.

Adding a two-source network design would also separate (A) from (B) (Renou et al. 2021). For people, nobody has devised one.

**Power.** D3 §4 gives about 1,570 units per arm to detect an interference of 0.05 near p = 0.5 (α = 0.05, power 0.8). The three-channel test has 7 arms, so about 11,000 units. That is the scale of Basieva et al. 2019 (6,192 participants, each in six experiments).

**What the model's own data can show instead.** Only that a classical field, (C) or (D), forecasts the series better than persistence. That is D3's T1 to T4, and it is a test among classical laws. On passive data, (A) and (B) are not separately testable (W3-1, W3-7(d)).

---

## 5. Verdict for this family

- **Refuted:** "the evidence shows that human or social expression *needs* amplitudes with phase". Every published effect has an exact classical model (W3-1). Complex phase is never forced by single-system data (W3-3). The polls show no contextuality once direct influences are counted (DZK 2016). The contextuality found in designed choices exceeds the quantum limit and has a classical fit from its own authors. Nothing at group scale has been tested, and the social laser's mean field is phase-blind (W3-5).
- **Supported, but not as necessity:** a projective amplitude model is a good, parsimonious description of individual question-order data. Its one parameter-free prediction, QQ, held on 72 of 73 pairs (p = 0.35), and the rival classical models must be built to meet it. The simplest (non-degenerate) versions fail reciprocity on 59 of 66 surveys.
- **Conditional on a named test:** "the expression space is an amplitude field" holds only if the randomised three-channel test of W3-7 and §4 finds I₂ ≠ 0, I₃ = 0 and phase closure under a verified non-invasive manipulation. Two things stand against it:
  - no behavioural data set to date meets non-invasiveness;
  - the model's data (dated events, texts, protest counts, attention series) can never carry the test (W3-7(d)).
- **For the model:** a field of activation with waves and clusters (Q1 to Q3) does not need complex phase. A classical wave field with a signed amplitude meets his words, keeps Q5 to Q7 and Q11, and stays testable on the model's data.

---

## 6. Sources

Each source was resolved live this session through OpenAlex (`resolve_references` or `get_work`), alphaXiv (which returned the arXiv text) or arXiv, unless marked otherwise. How it was read:
- "full": the full text or the relevant sections, this session;
- "abstract": the abstract or a summary only;
- "memory": not read this session.

| Source | Identifier | Read |
|---|---|---|
| Wang, Solloway, Shiffrin, Busemeyer 2014, PNAS 111:9431 | doi 10.1073/pnas.1407756111 | Abstract (PMC full text blocked this session; S5 read it in full). Its numbers here come from the DZK supplement, read in full. |
| Wang, Busemeyer 2013, Top. Cogn. Sci. 5:689 | doi 10.1111/tops.12040 | Memory (resolved) |
| Dzhafarov, Zhang, Kujala 2016, Phil. Trans. R. Soc. A, "Is there contextuality in behavioural and social systems?" | doi 10.1098/rsta.2015.0099; arXiv 1504.07422 | Full, including supplement S1 |
| Boyer-Kassem, Duchêne, Guerci 2016, Math. Soc. Sci. 80:33 | doi 10.1016/j.mathsocsci.2016.01.001; arXiv 1501.04901 | Full (sections 1 to 6) |
| Kellen, Singmann, Batchelder 2018, Decision 5(4):323 | doi 10.1037/dec0000080 | Abstract (third-party summary only) |
| Cervantes, Dzhafarov 2018, Decision 5:193 | doi 10.1037/dec0000095 | Through Basieva et al. 2019 (full); the paper itself not read |
| Basieva, Cervantes, Dzhafarov, Khrennikov 2019, J. Exp. Psychol. Gen. | doi 10.1037/xge0000585; arXiv 1807.05684 | Full |
| Cervantes, Dzhafarov 2019, J. Math. Psych., "True contextuality in a psychophysical experiment" | doi 10.1016/j.jmp.2019.04.006 | Title only (resolved); not used for any claim |
| Khrennikov, Basieva, Dzhafarov, Busemeyer 2014, PLoS ONE | doi 10.1371/journal.pone.0110909 | Abstract (via S5) |
| Kvam, Pleskac, Yu, Busemeyer 2015, PNAS | doi 10.1073/pnas.1500688112 | S5's reading; not re-read |
| Busemeyer, Kvam, Pleskac 2019, Sci. Rep. | doi 10.1038/s41598-019-54383-9 | S5's reading; not re-read |
| Kvam, Busemeyer, Pleskac 2021, Sci. Rep. 11:8169 | doi 10.1038/s41598-021-87659-0 | Resolved; D3's abstract reading |
| Pothos, Busemeyer 2009, Proc. R. Soc. B | doi 10.1098/rspb.2009.0121 | Memory (resolved) |
| Tversky, Shafir 1992, Psychol. Sci. | doi 10.1111/j.1467-9280.1992.tb00678.x | Memory (resolved) |
| Shafir, Tversky 1992, Cogn. Psychol. | doi 10.1016/0010-0285(92)90015-t | Memory (resolved) |
| Tversky, Kahneman 1983, Psychol. Rev. | doi 10.1037/0033-295x.90.4.293 | Memory (resolved) |
| Leggett, Garg 1985, PRL 54:857 | doi 10.1103/physrevlett.54.857 | Memory (resolved) |
| Atmanspacher, Filk 2010, J. Math. Psych. | doi 10.1016/j.jmp.2009.12.001 | Memory (resolved); proposal of a temporal Bell test |
| Asano, Hashimoto, Khrennikov, Ohya, Tanaka 2014, Phys. Scr. T163 | doi 10.1088/0031-8949/2014/t163/014006 | Through DZK 2016 (full) |
| Sorkin 1994, Mod. Phys. Lett. A | doi 10.1142/s021773239400294x | Memory (resolved) |
| Gallego, Brunner, Hadley, Acín 2010, PRL, dimension witnesses | doi 10.1103/physrevlett.105.230501 | Memory (resolved); named as a third kind of premise (a dimension bound) |
| Renou et al. 2021, Nature, real quantum theory falsifiable | doi 10.1038/s41586-021-04160-4 | Abstract (via resolution summary) and memory |
| Chen et al. 2022, PRL 128:040403 | doi 10.1103/physrevlett.128.040403 | Memory (resolved) |
| Khrennikov 2016, Phil. Trans. R. Soc. A 374:20150094, "Social laser" | doi 10.1098/rsta.2015.0094; arXiv 1512.05386 | Full |
| Khrennikov 2025, "Social Laser Theory as a Natural Extension of Quantum-Like Modeling" | arXiv 2510.16012 (resolved by alphaXiv; not in OpenAlex) | Relevant sections (§1 to 3, 12, 15 to 17) |
| Tsarev, Trofimova, Alodjants, Khrennikov 2019, Sci. Rep. 9:18039 | doi 10.1038/s41598-019-54296-7 | Abstract |
| Khrennikov 2018, Kybernetes 47:273 | doi 10.1108/k-03-2017-0101 | Resolved; not read |
| Rodin, Khrennikov 2023, preprint | doi 10.20944/preprints202312.1570.v1 | Through the 2025 review §16 only |
| Trabelsi et al. 2018, Deep Complex Networks | arXiv 1705.09792 | Memory (resolved) |
| Wang, Zhao, Lioma, Li, Zhang, Simonsen 2020, ICLR | arXiv 1912.12333 | Lune passage |
| Li, Wang, Melucci 2019, NAACL, CNM | doi 10.18653/v1/n19-1420 | Memory (resolved) |
| Wu, Zhang, Jiang, Zhou 2023, NeurIPS | doi 10.52202/075280-1030 | Lune passage |
| Chen, Xiao, Zhang, Cao, Lin 2026, ICML, TrustworthyQENN | Lune corpus (no DOI found) | Lune passage (appendix table A.3) |
| Yildirim, Yücedağ 2026, ICML, "Language as a wave phenomenon" | Lune corpus (no DOI found) | Lune passage |
| Kang 2026, QQ audit of LLMs | arXiv 2607.17219 | Abstract (via a mirror page) |
| Zimborás et al. 2013, chiral quantum walks | not resolved | Memory; W3-8 is proved here independently |
| Haken, semiclassical laser theory | not resolved | Memory; the threshold is derived in W3-5(b) |
| Poulin 2010, Lieb-Robinson for dissipative dynamics | arXiv 1003.3675 | Via S5 |

**Not reached.**
- Moore 2002 (Public Opinion Quarterly) did not resolve in OpenAlex, so its data are taken only through DZK's supplement.
- Barrachina et al. 2021 (complex against real networks on non-circular data) did not resolve and is not used.
- Firecrawl was out of credits.
- The PNAS and PMC full texts of Wang et al. 2014 were behind a browser check.

No Emergent Mind or Perplexity calls were made.
