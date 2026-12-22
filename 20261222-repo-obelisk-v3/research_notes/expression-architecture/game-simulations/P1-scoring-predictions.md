# P1. How a prediction of an unknown thing is graded, and what is proven about populations of predictors

2026-11-30. Lane note for BRIEF-3 under the contract of BRIEF-2. Sources only in Part I; the
setting-beside in Part II and the last section are marked `[mine]`.

Marks: no mark = read in the source itself at the URL given, in the sections listed in the table.
`[secondary]` = the claim is about a work I did not obtain, taken from a source I did read.
`[TR]` = wording taken from the authors' technical-report version where the journal wording differs or
could not be matched. `[mine: algebra]` = a one-line calculation of mine from formulas the sources print.

PDF text was extracted with pdfminer in the repo's pixi environment `openbb` (version not recorded).
Extraction lost some inequality signs and symbols; where a formula is given below I have restored
the sign from the surrounding proof text and say so.

## Read in full

"In full" is true only where the last column says so. Everything else is the listed sections.

| # | Source | URL read | What was read |
|---|---|---|---|
| GR | Gneiting, Raftery 2007, "Strictly Proper Scoring Rules, Prediction, and Estimation", JASA 102:359–378 | Journal copy: https://sites.stat.washington.edu/raftery/Research/PDF/Gneiting2007jasa.pdf ; same paper as Tech. Report 463R (Nov 2005): https://stat.uw.edu/sites/default/files/files/reports/2004/tr463R.pdf | The journal PDF extracts without word spaces, so I read the technical report (§1, 2, 3, 4, 6.1, 7, 8, 9, appendix; §5 and §6.2 skimmed only) and then matched every quotation below against the journal text. Journal wording is used unless marked `[TR]`. Equation numbers differ between the two (skill score is (7) in TR, (8) in JASA). |
| V09 | Vovk 2009, "Prequential probability: game-theoretic = measure theoretic" (working paper 27, rev. 2018) | https://arxiv.org/abs/0905.1673 | §1–5 (background, protocol, both definitions, Theorems 1–2 statements, Remarks 1–2). §6–7 not read. |
| V07 | Vovk 2007/2009, "Merging of opinions in game-theoretic probability" | https://arxiv.org/abs/0705.0372 | §1, §2 through Theorem 1a and its discussion, start of §2.1. Rest not read. |
| VTS | Vovk, Takemura, Shafer 2005, "Defensive Forecasting" | https://arxiv.org/abs/cs/0505083 | §1–3 in full, §4 to 4.1. Rest not read. |
| Gr | Grünwald 2004, "A tutorial introduction to the minimum description length principle" | https://arxiv.org/abs/math/0406077 | §2.6.4 "Prequential Interpretation" and §2.9.3 "MDL, Prequential Analysis and Cross-Validation" only. |
| FS | Freund, Schapire 1997, "A Decision-Theoretic Generalization of On-Line Learning and an Application to Boosting", JCSS 55:119–139 | https://www.face-rec.org/algorithms/Boosting-Ensemble/decision-theoretic_generalization.pdf | §1, §2 (algorithm, Lemma 1, Theorems 2–3, §2.2), §3 (Theorem 5, Examples 1–2, the convex-loss passage). §4–5 (boosting) not read. |
| HW | Herbster, Warmuth 1998, "Tracking the Best Expert", Machine Learning 32:151–178 | https://link.springer.com/content/pdf/10.1023/A:1007424614876.pdf | Abstract and §1 (Introduction) only. |
| Sh | Shalizi 2009, "Dynamics of Bayesian updating with dependent data and misspecified models", EJS 3:1039–1074 | https://arxiv.org/abs/0901.1342 | Abstract, §1, §2 to 2.1, statements of Theorems 4–6, Appendix A in full. Proofs not read. (G2 read this paper earlier; cited here only for the exact condition.) |
| Ha | Harper 2009, "The replicator equation as an inference dynamic" | https://arxiv.org/abs/0911.1763 | In full. |
| DM | Donaldson-Matasci, Bergstrom, Lachmann 2010, "The fitness value of information", Oikos 119:219–230 | Author copy, archived: http://web.archive.org/web/20180614181616/http://octavia.zoology.washington.edu/publications/DonaldsonMatasciEtAl10.pdf | In full (text and figure captions). |
| BL | Bergstrom, Lachmann 2004, "Shannon information and biological fitness", IEEE ITW | Author copy, archived: http://web.archive.org/web/20180614174856/http://octavia.zoology.washington.edu/publications/BergstromAndLachmann04.pdf | Abstract, §I, §IV end, §V opening, §VI. The text extracts without spaces; middle sections were not read closely. |
| SEP-L | Musgrave, Pigden, "Imre Lakatos", Stanford Encyclopedia of Philosophy | https://plato.stanford.edu/entries/lakatos/ | §2.2, §3.3, §3.4, §3.6, §3.7 in full. §1, §2.1, §3.1, §3.2, §3.5, §4 not read. So everything on Lakatos below is `[secondary]` to Lakatos 1970, quoted from the entry. |
| SEP-P | Thornton, "Karl Popper", Stanford Encyclopedia of Philosophy | https://plato.stanford.edu/entries/popper/ | §3, §5, §6 in full; §12 only the paragraphs on corroboration, Lakatos and ad hoc changes. `[secondary]` to Popper. (G5 read this entry earlier.) |
| PZMH | Perdomo, Zrnic, Mendler-Dünner, Hardt 2020, "Performative Prediction", ICML | https://arxiv.org/abs/2002.06673 | Abstract, §1, §2 to 2.2 opening, Theorem 3.5 and its sketch, Proposition 3.6 with proof of (a), Theorem 4.3, §6 opening. |
| JGS | Joulani, György, Szepesvári 2013, "Online Learning under Delayed Feedback", ICML | https://arxiv.org/abs/1306.0686 | Abstract, §1, §2, §3.1 (algorithm BOLD, Theorem 1 and proof), §3.2 opening. |

## Part I

### 1. Proper scoring rules (GR)

**What the predictor must output.** A probability distribution over the thing that will be observed.
"Scoring rules assess the quality of probabilistic forecasts, by assigning a numerical score based on
the predictive distribution and on the event or value that materializes." (GR abstract). The rule is a
function of two arguments only: the quoted distribution P and the outcome ω. "if the forecast is P and
ω materializes, the forecaster's reward is S(P, ω)" (GR §2.1 `[TR]`). Nothing in the definition refers
to how P was produced. §6 extends the same idea to a forecaster who quotes only quantiles or an
interval: "Occasionally, full predictive distributions are difficult to specify, and the forecaster
might quote predictive quantiles or prediction intervals instead." (GR §6 `[TR]`).

**Proper and strictly proper.** "A scoring rule is proper if the forecaster maximizes the expected
score for an observation drawn from the distribution F if he or she issues the probabilistic forecast
F, rather than G ≠ F. It is strictly proper if the maximum is unique." (GR abstract). Formally, with
S(P,Q) the expected score of quoting P when outcomes are drawn from Q: proper means S(Q,Q) ≥ S(P,Q)
for all P, Q in the class; strictly proper means equality only when P = Q (GR §2.1, eq. (1)). The
expectation is taken under the forecaster's own belief Q; propriety is a statement about what the
forecaster gains by quoting what it believes. It is always "relative to" a stated convex class of
distributions (GR §2.1).

**Characterisation (proven).** A regular scoring rule is (strictly) proper if and only if there is a
(strictly) convex function G on the class such that S(P,ω) = G(P) − ∫G*(P,ω)dP(ω) + G*(P,ω), with
G*(P,·) a subtangent of G at P (GR Theorem 2.2 `[TR]` numbering; the categorical case is the
McCarthy–Savage representation, Theorem 3.2). G(P) = S(P,P) is the associated "generalized entropy
function"; d(P,Q) = S(Q,Q) − S(P,Q) is the associated divergence, non-negative, and positive unless
P = Q when S is strictly proper (GR §2.2).

**The standard rules.**
- Quadratic or Brier: S(p,i) = −Σ_j (δ_ij − p_j)² ; divergence is squared Euclidean distance; strictly
  proper (GR §3, Example "quadratic or Brier score").
- Logarithmic: S(p,i) = log p_i ; entropy function is negative Shannon entropy; divergence is
  Kullback–Leibler; strictly proper (GR §3 and §4.1).
- Zero–one (reward if the mode materialises): proper but not strictly proper (GR §3).
- Continuous ranked probability score, for a quoted cumulative distribution: "it generalizes the
  absolute error to which it reduces if F is a deterministic forecast" and so "provides a direct way of
  comparing deterministic and probabilistic forecasts" (GR §4.2 `[TR]` wording).

**Locality and what is unique to the logarithmic score.** A local rule depends on the quoted density
only through its value at the outcome that occurred. "Assuming regularity conditions, he showed that
every proper local scoring rule is equivalent to the logarithmic score, in the sense of (2)." (GR
§4.1, reporting Bernardo 1979; "equivalent" means S* = cS + h(ω), c > 0). The paper does not endorse
locality as a requirement: of Bernardo's argument for it, "This seems subject to debate, and
atmospheric scientists have argued otherwise, putting forth scoring rules that are sensitive to
distance" (GR §4.1). The non-local rules give credit for near misses; the local ones do not: "no
credit is given for assigning high probabilities to values near but not identical to the one
materializing" (GR §4.2).

**Calibration and sharpness.** Calibration "is a joint property of the forecasts and the events or
values that materialize"; "Sharpness refers to the concentration of the predictive distributions and
is a property of the forecasts only." (GR §1).

**Comparing two forecasters on the same outcome.** Scores are averaged over cases and procedures are
ranked by the average. The condition: "Scores for competing forecast procedures are directly
comparable if they refer to exactly the same set of forecast situations." If the sets differ,
"considerable care must be exercised to separate the confounding effects of intrinsic predictability
and predictive performance" (GR §2.3). With the logarithmic score and two fully specified forecasting
rules H1, H2, the log Bayes factor equals the difference of their total logarithmic scores on the same
data (GR §7.1, eq. for log B). The paper draws from this that "the Bayes factor applies more generally
than merely to the comparison of parametric probabilistic models, but also to the comparison of
probabilistic forecasting rules of any kind" (GR §7.1).

**Skill scores.** A skill score rescales a forecaster's mean score against a reference forecast and a
hypothetical ideal: (S_fcst − S_ref)/(S_opt − S_ref); 1 for the ideal, 0 for the reference, negative if
worse than the reference (GR §2.3). The reference is "typically a climatological forecast, that is, an
estimate of the marginal distribution of the predictand". What goes wrong: "Unfortunately, skill
scores of the form (8) are generally improper, even if the underlying scoring rule S is proper."
Murphy "showed that the Brier skill score is asymptotically proper, in the sense that the benefits of
hedging become negligible as the number of independent forecasts grows." (GR §2.3).

**Diebold–Mariano.** Not covered. The only mention is one sentence in the closing discussion:
"Diebold and Mariano (1995), Hamill (1999), Briggs (2005), Briggs and Ruppert (2005), and Jolliffe
(2006) have developed formal tests of forecast performance, skill, and value." (GR final section).

**What goes wrong.**
- Improper rules reward misreporting. The linear score LinS(p,ω) = p(ω) "is not a proper scoring rule,
  despite its intuitive appeal"; it "encourages overprediction at the modes of an assessor's true
  predictive density" (GR §4.1 `[TR]` for the second clause). In the case study the linear score and
  the "probability score" were maximised by nearly deterministic forecasts (inflation factor r = 0.05
  and 0.02) while every proper score was maximised at r > 1: "they are improper and their use may
  result in misguided scientific inferences, as in this experiment" (GR §8.2 `[TR]`).
- A score that depends on the quoted distribution only through its mean and variance, as in the
  predictive model choice criterion, is improper: the forecaster "will quote the point measure" at the
  mean "— that is, a deterministic forecast — rather than the predictive distribution" (GR §4.4).
- The logarithmic score "is strictly proper but involves a harsh penalty for low probability events
  and thus is highly sensitive to extreme cases" (GR §8.2). A quoted probability of zero for what
  happens gives −∞ (GR §3, definition of regularity).
- A representation mismatch can be exploited: "If Lebesgue densities on the real line are used to
  predict discrete observations, then the logarithmic score encourages the placement of artificially
  high density ordinates on the target values in question." (GR §4.1).
- Whether the general form of proper rules for quantiles is known: "We do not know" (GR §6.1 `[TR]`).

### 2. The prequential approach

Dawid 1984 and Dawid–Vovk 1999 were not obtained (see Not read). What follows is from later papers by
Vovk and co-authors, from Grünwald, and from GR §7; statements about Dawid's own papers are
`[secondary]`.

**The protocol.** For n = 1, 2, …: Forecaster announces p_n in [0,1]; then Reality announces y_n in
{0,1} (V09 §1, "Binary prequential protocol", condensed). The forecast p_n is the probability that y_n = 1 "after having observed y_1, …, y_{n−1} and taking
account of all other relevant information available at the time of issuing the forecast" (V09 §1).

**The prequential principle** `[secondary to Dawid]`: "when testing the adequacy of the forecaster in
light of the outcomes y_n we should only use the forecasts p_n, not the forecasting strategy (if any)
that Forecaster used to produce p_n" (V09 §1). What is tested is the single sequence
(p_1, y_1, p_2, y_2, …) of forecast and outcome pairs, finite or infinite.

**What "agreement" means, two ways, proven equivalent for binary outcomes.** Game-theoretic: an event
has probability zero if a gambler betting at the forecaster's own odds, "risking only one monetary
unit", can "become infinitely rich" when it happens. Measure-theoretic: the event has probability zero
under every forecasting system that could have produced those forecasts (V09 §1, §3–4). Theorem 1:
"For all analytic sets E ⊆ Π, P_game(E) = P_meas(E)" (V09 §5), stated for binary outcomes. The
game-theoretic definition "does not postulate any joint probability distribution behind the forecasts;
the latter are used for testing directly" (V09 §5). The author's own caveat on the measure-theoretic
side: "why should this forecasting strategy depend only on the past outcomes?" (V09 Remark 1).

**Two forecasters on one stream: "merging of opinions" (V07).** Two forecasters each announce a
probability distribution for the next observation; one observation ω_n is then announced by Reality;
each forecaster's predictions are tested by its own sceptic betting at that forecaster's odds, whose
capital starts at 1 (V07 §2, "Competitive testing protocol"). The capital "is interpreted as the degree
to which Sceptic I (resp. Sceptic II) managed to discredit Forecaster I's (resp. Forecaster II's)
predictions". Theorem 1a, for α ∈ (−1,1): the sceptics have a joint strategy under which at least one
of them becomes infinitely rich if Σ_n D^(α)(P_n^I ‖ P_n^II) = ∞ and Forecaster II is "timid" (never
declares null an event that is not already null for Forecaster I). The author's reading: "if both
Forecasters are reliable, we expect their predictions to be close in the sense of (3)", where (3) is
that the summed α-divergence between their one-step forecasts is finite (V07 §2). No assumption is
made on how the observations arise, and "in general, Forecaster II is not assumed to follow a
strategy" (V07 §2). The paper notes the setting is "one-step ahead forecasting", unlike Blackwell and
Dubins 1962, whose result "was about infinite-horizon forecasting" (V07 §1).

**That two systems which both calibrate must agree** `[secondary]`. V07 attributes the first pointwise
result to Dawid: "The first result of this kind was proved by Dawid (1985) (who refers to it as
'Jeffreys's law' in Dawid 1984 and Dawid 2004)", and qualifies it: it was for "von Mises's notion of
randomness based on subsequence selection rules, and so his notion of merging was rather weak" (V07
§1). I did not read Dawid 1985 and cannot give its conditions.

**Calibration alone can be met without knowing anything about the source (VTS).** With a third player,
Skeptic, betting against the forecasts: "for any continuous strategy for Skeptic there exists a
strategy for Forecaster that does not allow Skeptic's capital to grow, regardless of what Reality is
doing" (VTS §3, Theorem 1; binary labels; Skeptic announces a continuous function of the forecast
before Forecaster moves). "there are no assumptions about Reality, who may play adversarially" (VTS
§1). The paper shows how weak one such property is by itself: against the simplest one-sided test, the
resulting forecaster ends up "always choosing p_n := 1", and the property "is then satisfied in a
trivial way" (VTS §4.1).

**Prequential likelihood and code length (Gr §2.6.4).** By the chain rule,
−log P(x^n) = Σ_i −log P(x_i | x^{i−1}). So "the codelength needed to encode x^n based on distribution
P is just the accumulated log loss incurred when P is used to sequentially predict the i-th outcome
based on the past (i−1)-st outcomes". The identification runs both ways: "every probabilistic
prediction strategy for sequential prediction of n outcomes may be thought of as a probability
distribution on X^n". For comparing models, each model is turned into a sequential predictor whose
parameters are fitted to the past only, and "MDL tells us to pick the model that minimizes the
accumulated prediction error resulting from sequentially predicting future outcomes given all the past
outcomes". Why it resists overfitting: "the data on which ML estimators are evaluated has not been
used in constructing the ML estimators themselves". GR §7.1 gives the same identity from Dawid 1984
`[secondary]`: when data come in an order, the integrated likelihood is the product of one-step
predictive probabilities, so the log Bayes factor is a sum of one-step logarithmic scores.

**Conditions and limits stated.**
- Proven for the plug-in code, −log P̄_plug-in(x^n) = −log P(x^n | θ̂(x^n)) + (k/2) log n + O(1), but
  "all general proofs of (2.30) that we are aware of show that (2.30) holds with probability 1 or in
  expectation for sequences generated by some distribution in M"; for sequences from outside the model
  "Not much is known" (Gr §2.6.4).
- A naive one-step predictor can be destroyed by one outcome: for a Bernoulli model with maximum
  likelihood plug-in, after (0,0) the prediction of 1 has probability 0, the loss is infinite, "whence
  P̄_plug-in is not universal" (Gr Example 2.19).
- Relation to cross-validation: in the prequential approach "(1) all predictions are done sequentially
  (the future is never used to predict the past), and (2) each outcome is predicted exactly once" (Gr
  §2.9.3). GR names two limitations of Dawid's results: "First, they assume that the data come in a
  particular order. Second, they use only the logarithmic score" (GR §7.1).
- Loss need not be logarithmic: "Dawid's framework allows to adjust the prediction loss to be measured
  in terms of arbitrary loss functions, not just the log loss. In this sense, it is more general than
  MDL." (Gr §2.9.3).

### 3. Prediction with expert advice; multiplicative weights; the replicator identity

**The setting (FS §1).** N strategies ("experts"). At each step an allocator chooses a distribution p^t
over them; each strategy i then suffers a loss ℓ_i^t in [0,1]; the allocator suffers p^t·ℓ^t. On how
the losses arise: "we make no assumptions about the form of the loss vectors ℓ^t, or about the manner
in which they are generated; indeed, the adversary's choice for ℓ^t may even depend on the allocator's
chosen mixture p^t."

**The update (FS §2, Fig. 1).** Hedge(β), β ∈ [0,1]: allocation p^t = w^t / Σ_i w_i^t; after the loss
vector arrives, w_i^{t+1} = w_i^t · β^{ℓ_i^t}. The initial weights "may be arbitrary, and may be viewed
as a 'prior' over the set of strategies".

**What is proven (FS Theorem 2; inequality sign restored from the proof).** For any sequence of loss
vectors and any i: L_Hedge(β) ≤ (−ln w_i^1 − L_i ln β)/(1 − β). With equal initial weights and β tuned
to a known bound L̃ on the best strategy's loss: L_Hedge ≤ min_i L_i + √(2 L̃ ln N) + ln N (eq. 11),
so the per-step excess over the best strategy falls as O(√((ln N)/T)). In the general case the
square-root term cannot be improved "by more than a constant factor" (FS §2.2, citing Cesa-Bianchi et
al.). Assumption: bounded loss. Not assumed: any model of outcomes.

**What each expert must output and how it is charged (FS §3).** Given a decision space, an outcome
space and a bounded loss λ(δ,ω): "expert i produces its own distribution E_i^t on Δ, and suffers loss
Λ(E_i^t, ω^t)". The expert's loss is a function of its own output and the outcome only. Theorem 5
holds "For any loss function λ, for any set of experts, and for any sequence of outcomes". In the
companion setting, "The 'master' algorithm that combines the experts' predictions does not need to
know the particular problem domain. It simply keeps one weight per expert" (HW §1).

**What the bound is and is not.** It is relative. "Since we make no assumptions about the relationship
between the prediction of experts (x_t) and the outcome (y_t), there is always some sequence of y_t
that is 'far away' from the predictions ŷ_t of any particular algorithm." Hence "minimizing the total
loss over an arbitrary sequence of examples is an unreasonable goal", and the goal becomes "the
additional loss of the algorithm over the loss of the best expert" (HW §1). If every expert is bad, the
guarantee is that the combiner is about as bad as the least bad.

**Non-stationarity (HW §1).** With the plain loss update a formerly bad expert cannot recover: "before
an expert is optimal for a segment its loss in prior segments may be arbitrarily large, and thus its
weight may become arbitrarily small". The repair studied: "each expert 'shares' a portion of its
weight with the other experts after the Loss Update". Proven: against the best partition of the
sequence into k+1 segments, each with its own best expert, the additional loss is
O(k log n + k log(ℓ/k)) for sequence length ℓ (HW abstract), and independent of ℓ when the per-trial
loss is bounded by one (the Variable-share algorithm).

**Bayes as a multiplicative-weights step** `[mine: algebra]`. Put ℓ_i^t = −ln P_i(x_t | x^{t−1}) and
β = 1/e in the update above: w_i^{t+1} = w_i^t · P_i(x_t | x^{t−1}), which after normalising is Bayes'
rule with the weights as posterior. HW §1 states the general form: the static-expert algorithms
"maintain a weight of the form e^{−ηT_i} for each expert", T_i the expert's total past loss, and give
c = 1 for relative-entropy loss. FS's Theorem 2 itself requires losses in [0,1], which log loss does
not satisfy without a bound on the outcomes (FS §3 treats log loss only with outcomes in [1/B, B]^n).

**The replicator identity and its exact condition.** The discrete replicator dynamic is
π_t(θ) = π_{t−1}(θ) φ_t(θ)/Π_t(φ_t), with φ_t(θ) the fitness of type θ and the denominator the
population mean fitness (Sh eq. 36; Ha §1.2 in the form x_i' = x_i f_i(x)/f̄(x)). "It is immediate that
Bayesian updating has the same form as Eq. 36, as soon as we identify the distribution of replicators
with the posterior distribution, and the fitness with the conditional likelihood." (Sh App. A). The
condition: "Bayesian updating is an extra simple case of the replicator equation, since the fitness
function is frequency-independent, though stochastic. Updating corresponds to the action of natural
selection, without variation, in a fluctuating environment." (Sh App. A). Harper states the direction
of inclusion: "Bayesian inference is a special case, formally, of the discrete replicator dynamic,
since the fitness landscape in each coordinate may depend on the entire population distribution", and
in Bayes "there is no explicit dependence of the probability P(H_i|E) on any event H_j with i ≠ j" (Ha
§2). Both authors' word for the match is analogy: "apparently-novel analogy" (Sh §1); "formal analogy"
(Ha §2).

**What is proven about where such a population ends up (Sh).** When every hypothesis is wrong and data
are dependent, under Assumptions 1–7 the posterior weight of any set of hypotheses goes to zero unless
it contains hypotheses of minimal divergence rate from the true process (Sh §1 summary of Theorem 3).
The earlier IID results he cites say the posterior "concentrates on" the hypotheses that are "the best
available approximations, in the Kullback-Leibler sense". In replicator terms, selection drives "the
population to the peaks of the long-run fitness function, at the cost of reducing the diversity of the
population" (Sh App. A). Conditions kept: the main dynamical assumption is that each hypothesis's
log-likelihood per unit time converges (asymptotic equipartition); and "Under mis-specification, it
does not seem to be possible to guarantee posterior convergence by conditions on the prior alone" (Sh
§1). The mixture's own one-step prediction is bounded too: lim sup of the squared Hellinger distance
between the true one-step predictive distribution and the posterior predictive is at most h(Θ), the
best divergence rate available (Sh Theorem 5).

**When fitness does depend on the population (Ha §3).** With frequency-dependent fitness the
Kullback–Leibler divergence from an evolutionarily stable state is a local Lyapunov function of the
replicator dynamic if and only if that state is an interior ESS (Ha Theorems 1–2; discrete case needs
strictly positive fitness). This is a statement about a neighbourhood of an ESS when one exists; it is
not the Bayes case.

### 4. Information as fitness (DM, BL; Kelly 1956 and Rivoire–Leibler read earlier in G2, not repeated)

**The model.** A lineage of annual organisms. Each year an environmental state E and a cue C are
drawn; they "are correlated random variables independently drawn every year; both are common to all
individuals" (DM "Two measures of information"). A strategy x gives the probability of developing each
phenotype; with a cue, the probabilities may depend on the cue.

**Why log.** "organisms will not always be selected to use a strategy that maximizes their fitness in
a single generation". When the environment "affects all individuals within one generation in the same
way", "maximizing the long-term growth rate over a very large number of generations is equivalent to
maximizing the expected value of the logarithm of the fitness in a single generation" (DM "The fitness
value of information"). The fitness value of information is defined as ΔG(E;C) = G(E|C) − G(E), the
gain in maximal expected log growth rate from responding to the cue.

**What is proven.**
- If only the matching phenotype survives (payoff d_e in environment e, 0 otherwise), the growth rate
  of a strategy that develops phenotype e with probability x(e) is
  g(x) = Σ_e p(e) log d_e − H(E) − D_KL(p‖x) (DM eq. 7). The optimum is x = p, "proportional betting",
  and "these optimal proportions do not depend on the fitness benefits". The authors' gloss, with its
  hedge: "At least for this special case, environmental uncertainty reduces the log growth rate by an
  amount equal to the entropy of the environment!" A strategy that bets x instead of p loses exactly
  D_KL(p‖x) per generation.
- In general (wrong phenotype not fatal) the same form holds for an "effective" betting strategy y
  obtained by decomposing the fitness matrix (DM eq. 14, 17).
- "The value of receiving a cue – when effective proportional betting is possible – is exactly the
  mutual information between the cue and the environment" (DM eq. 18).
- Otherwise it is an upper bound: ΔG(E;C) ≤ I(E;C) (DM eq. 22). BL has the earlier form: "the fitness
  value of information is bounded above by the Shannon entropy" (BL §V–VI).

**Conditions.** Environment and cue independent across years and shared by all individuals; long-run
growth rate as the measure; no density dependence or interaction between lineages appears in the
model. BL frames the scope with the same word Kelly's successors used: information value and Shannon's
measures "may be related" in "special circumstances" (BL §I). What it does not say: the equality fails
whenever the organism cannot bet proportionally (DM Fig. 4: "two cases of a constrained strategy where
the value of information is strictly less than the amount of information"). For the case where
individuals sense separately, see Rivoire–Leibler in G2.

### 5. Prediction as the criterion for a body of theory (Lakatos, Popper; all `[secondary]`, from the Stanford entries)

**Popper.** Agreement with evidence counts only when it could have failed: "such 'corroboration', as
he terms it, should count scientifically only if it is the positive result of a genuinely 'risky'
prediction, which might conceivably have been false" (SEP-P §3). A passed test never verifies: "If
such conclusions are shown to be true, the theory is corroborated (but never verified)" (SEP-P §5).
Riskiness is tied to content: "the more improbable a theory is the better it is scientifically,
because the probability and informative content of a theory vary inversely" (SEP-P §6). What went
wrong with his attempt to grade false theories by closeness to truth: Miller and Tichý showed his
conditions for comparing verisimilitude "can be satisfied only when the theories are true" (SEP-P §6).

**Lakatos: what is graded.** Not one theory but a sequence sharing a "hard core": "the unit of
scientific evaluation is no longer the individual theory (as with Popper), but the sequence of
theories, the research programme" (SEP-L §2.2). When a prediction fails, the negative heuristic
directs the failure at the auxiliary hypotheses, the "protective belt", not the core (SEP-L §2.2,
quoting FMSRP: 48).

**Progressive and degenerating.** Theoretically progressive: "each new theory in the sequence must
have excess empirical content over its predecessor; it must predict novel and hitherto unexpected
facts". Empirically progressive: "some of the new 'facts' that the theory predicts must turn out to be
true". A programme "is progressive if it is both theoretically and empirically progressive, and
degenerating if it is not" (SEP-L §2.2, quoting FMSRP: 34). The grade attaches to the trajectory: "a
programme can make progress, both theoretically and empirically, even though every theory produced
within it is refuted" (SEP-L §3.4).

**What counts as a novel prediction.** First version: "Novelty is, in part, a comparative notion. The
novelty of a research programme's predictions is defined with respect to its rivals." A prediction
must be one "predicted neither by any rival programme that might be in the offing nor by the
conventional wisdom"; "A programme gets no brownie points by predicting what everyone knows to be the
case" (SEP-L §2.2). Zahar's amendment, accepted by Lakatos in 1976: a fact is novel for a programme if
"it is not predicted by any of the programme's rivals" and "either it is not already known or if it is
already known, the hard core of the programme was not devised to explain it" (SEP-L §3.7). The case
that forced it: Mercury's perihelion had "been known to astronomers for nearly a century", so under
the first version explaining it earned Einstein's programme nothing. The entry itself says "Some might
regard Zahar's amendment as a suspiciously ad hoc move". The entry does not name Worrall or use the
phrase "use novelty".

**Timing.** The entry's examples have the answer arriving long after the prediction: Halley's comet
"duly turned up seventy-two years later"; stellar parallax "was completely undetectable until 1838",
nearly three centuries after Copernicus, during which heliocentrism stood apparently refuted (SEP-L
§2.2). And the grade is revisable: "the scientific status of a research programme is determined, in
part, by its history, not just by its logical character"; "degenerating research programmes can
sometimes stage a comeback" (SEP-L §2.2).

**What goes wrong, in the entry's words.** After-the-event repair: Marxists' "auxiliary hypotheses
were all cooked up after the event to protect Marxian theory from the facts" (SEP-L §2.2, quoting
Lakatos). The gap between the grade and what it is supposed to track: "a theory can be falsifiable,
unfalsified, problem-solving and well-corroborated without being true", and "If this criticism holds
good against Popper it is equally good against Lakatos himself" (SEP-L §3.6). And there is no single
decisive test: "non-corroboration is not necessarily falsification" (SEP-P §12, reporting Lakatos).

### 6. Change over time, delay, and predictions that move their own target

**Change over time.** See HW in §3: plain multiplicative weights compares to one best expert for the
whole sequence; tracking a changing best expert needs weight to be given back, at a proven cost per
change. PZMH on the wider literature: concept drift "considers arbitrary sources of shift", and
"studying the problem at this level of generality has led to a number of difficulties in creating a
unified language and objective" (PZMH §1.2).

**The answer arrives later (JGS).** Model: at time t the forecaster predicts; "The feedback
h_t = h(x_t, a_t, b_t) is scheduled to be revealed after τ_t time instants", each piece arriving with a
timestamp saying which prediction it belongs to (JGS Fig. 1). Feedback can arrive out of order, "with
the feedback of a more recent prediction being observed before the feedback of an earlier one" (JGS
§2). Proven: "delay increases the regret in a multiplicative way in adversarial problems, and in an
additive way in stochastic problems" (JGS abstract). The adversarial construction runs separate copies
of a non-delayed learner, using a copy only when it has received feedback for its last prediction, so
that "instance j does not experience any delays"; then E[R_n] ≤ (E[G*_n]+1) · f_Base(n/(E[G*_n]+1)),
G*_n the largest number of outstanding feedbacks (JGS Theorem 1). Assumption: "the delays τ_t are
independent of the forecaster's prediction a_t". The paper credits the constant-delay case to
Weinberger and Ordentlich 2002 `[secondary]`.

**The prediction changes what it predicts (PZMH).** "When predictions support decisions they may
influence the outcome they aim to predict." (abstract). Formal device: a map D(·) from the predictor's
parameters θ to the distribution of outcomes that results from deploying it; the predictor is graded
on the distribution it induces, the performative risk PR(θ) = E_{Z∼D(θ)} ℓ(Z;θ) (PZMH §1.1, Def. 2.1).
Example given: a bank's default-risk estimate raises the interest rate, which "further increases the
customer's default risk" (§1). Two different targets: a performative optimum minimises PR; a
performatively stable point is optimal for the distribution it itself induces, and stability "is
neither implied by nor does it imply minimal performative risk" (§1.1). Stability means "the
predictions are calibrated not against past outcomes, but against the future outcomes that manifest
from acting on the prediction" (abstract).

Proven (PZMH Theorem 3.5): if the loss is β-jointly smooth and γ-strongly convex and D(·) is
ε-sensitive (Lipschitz in Wasserstein distance) with ε < γ/β, repeatedly refitting to the distribution
the last predictor induced converges to a unique stable point at a linear rate. Proven failure
(Proposition 3.6): refitting "can fail to converge at all" if the loss is convex but not strongly
convex, or not smooth, or ε ≥ γ/β; the counterexample oscillates "…, 1, −1, 1, −1 …". Stable points
and optima are within 2L_z ε/γ of each other (Theorem 4.3). Assumption that carries the framework:
"this mapping D(·) remains fixed and does not change over time or by intervention: deploying the same
model at two different points in time must induce the same distribution" (§1.2). The paper has one
predictor; nothing in the sections read treats two predictors whose predictions both move the target.

### 7. The four things the lane was asked to report specifically

**Two predictors with different internal representations graded on one outcome.**
- A scoring rule takes only the quoted distribution and the outcome, S(P,ω) (GR §2.1). Two procedures
  are "directly comparable if they refer to exactly the same set of forecast situations" (GR §2.3).
- The prequential principle forbids using "the forecasting strategy (if any)" in the test (V09 §1); in
  V07 a forecaster "is not assumed to follow a strategy".
- Expert advice asks only that each expert emit an element of a common decision space and be charged
  by a common loss against a common outcome (FS §3).
- What all of these do require: a common outcome space and a common form for the quoted prediction
  (a distribution over it, or quantiles, an interval, a point), fixed before the outcome. GR's density
  versus discrete-observation case (§4.1) is the example of what happens when the form does not match
  the outcome.

**Grading when the outcome arrives later.**
- The scoring-rule and prequential definitions say nothing about delay; the score is defined once "the
  event or value … materializes".
- JGS is the formal treatment: predictions keep being made while earlier feedback is outstanding;
  cost is multiplicative in the number outstanding in the adversarial case.
- Lakatos's examples have delays of decades to centuries, with the programme graded in the interim by
  its record so far (SEP-L §2.2).

**One-step-ahead prediction of the next item in a stream.**
- This is the prequential protocol itself (V09 §1), and total log loss on the stream equals code
  length for the stream (Gr §2.6.4).
- V07 marks the difference from infinite-horizon results: its theorems are about "one-step ahead
  forecasting".
- "each outcome is predicted exactly once" and "the future is never used to predict the past" (Gr
  §2.9.3).

**Whether the grade of one depends on the other.**
- No, for a scoring rule applied to one forecaster: S(P,ω) has no argument for anyone else (GR §2.1).
- No, for an expert's loss: Λ(E_i^t, ω^t) (FS §3). And no for Bayes: "no explicit dependence of the
  probability P(H_i|E) on any event H_j" (Ha §2) in the likelihood; fitness is
  "frequency-independent" (Sh App. A).
- Yes, for the share of weight: p_i^t = w_i^t/Σ_j w_j^t (FS Fig. 1); posterior and replicator updates
  divide by the population mean (Sh eq. 36). An expert's weight can fall while its own loss is small,
  if others' is smaller.
- Yes, for a skill score, which is defined against a reference forecast, and that dependence is
  exactly where propriety is lost (GR §2.3).
- Yes, for Lakatos's novelty, "defined with respect to its rivals" (SEP-L §2.2).
- Yes, in the two-forecaster test in a specific sense: each sceptic bets only at its own forecaster's
  odds, but the theorem is about a "joint strategy" and concludes that at least one is discredited
  when the two forecasts keep differing (V07 Theorem 1a).
- In DM a lineage's growth depends on its own bets and the environment; other lineages do not enter.
- In PZMH the outcome distribution depends on the predictor's own parameters; with several predictors
  the sections read are silent.

## Part II. Beside his words

Each line is my setting-beside. `[mine]`

1. "I really love the idea being prediction of something else, something that is unbeknownst to either
   expression, and both expressions must predict the thing on their own terms. This makes each
   simulation gradable so to speak"
   - `[mine]` Beside "unbeknownst to either": the prequential protocol, in which the forecast is
     announced before Reality announces the outcome (V09 §1), and Grünwald's "the data on which ML
     estimators are evaluated has not been used in constructing the ML estimators themselves" (Gr
     §2.6.4).
   - `[mine]` Beside "on their own terms": the prequential principle, that a test "should only use the
     forecasts p_n, not the forecasting strategy (if any)" (V09 §1); and the scoring rule's signature
     S(P,ω) (GR §2.1). Also beside it: every source read fixes a common outcome space and a common
     form of quoted prediction for both forecasters; GR §4.1's density-versus-discrete case is what the
     paper reports when the form and the outcome do not match.
   - `[mine]` Beside "both … must predict the thing": V07's competitive testing protocol, two
     forecasters, one observation, one sceptic each; and GR §2.3, "directly comparable if they refer to
     exactly the same set of forecast situations".
   - `[mine]` Beside "gradable": GR's definition of proper, under which the forecaster's expected
     score is highest when it quotes what it believes; and GR §8.2's case study, where two improper
     scores were maximised by near-deterministic forecasts.

2. "Well this is where the human operator comes in I believe. That is the arbiter of determinism.
   There ought to be a 'thing' or goal the whole system is directed by, this being the form of
   direction meaning the standard of grading"
   - `[mine]` Beside "the standard of grading": in GR the scoring rule is chosen by whoever evaluates,
     "tailored to the problem at hand" (GR abstract), and different proper rules rank the same
     forecasts differently (GR §8.2: the logarithmic score "gave the highest maximizing value of r").
     In FS the loss function λ is given from outside the experts (FS §3). In PZMH the loss ℓ and the
     map D(·) are both given from outside the predictor.
   - `[mine]` Beside "arbiter": in the protocols read, "Reality announces" the outcome (V09 §1; VTS §1)
     and no assumption is placed on Reality (VTS §1; FS §1). In Lakatos the corresponding line is
     "Nature shouts 'no'" (SEP-L §2.2).

3. "Just presume that there is a source of determinism that sits in a superposition in and outside the
   system. In via the new LLM sessions which introduce new expressions. Out in the sense that the
   system itself evolves naturally. In via a targeted type of product or something that the owner of
   the repo wants the repo to ultimately produce. There are just different levels and forms of this
   depending on how you're observing it"
   - `[mine]` Beside "in and outside the system": PZMH's two cases. Outcome independent of the
     predictor (ε = 0, "the problem reduces to a standard supervised learning task", Example 2.2), and
     outcome partly produced by the predictor (ε ≠ 0), with stability and optimality then being
     different things (§1.1).
   - `[mine]` Beside "the system itself evolves naturally": HW's segments in which "different experts
     are best for certain segments of the sequence", and the proven cost per change.

4. "importantly i want this to be treated like a markov process" / "a kernel where the two expressions
   meet and compete"
   - `[mine]` Beside it: the multiplicative update w_i^{t+1} = w_i^t β^{ℓ_i^t} (FS Fig. 1) and Bayes'
     rule π_{t+1} ∝ L_{t+1} π_t (Sh §2) each make the next weights a function of the current weights
     and the current outcome only. The outcome stream itself is not assumed Markov in FS ("no
     assumptions") or in Sh ("more specific assumptions such as P being a product measure, Markovian,
     exchangeable, etc., are not required").
   - `[mine]` Beside "meet": the sources' unit of grading is one forecaster against one outcome; the
     only pairwise object read is V07's two-forecaster protocol, where the two do not act on each
     other and are compared through the divergence between their one-step forecasts.

5. "there is only one type of expression. expressions don't impose their adjudication on other
   expressions."
   - `[mine]` Beside it: in FS an expert's loss is Λ(E_i^t, ω^t), a function of its own output and the
     outcome; in Ha's Bayes case "there is no explicit dependence of the probability P(H_i|E) on any
     event H_j with i ≠ j". Set beside the same line: normalised weights, skill scores and Lakatos's
     novelty each make one party's standing depend on the others (§7 above).

6. "Yes I would say that they always stay two. Which is not to say that each individual expression
   doesn't mutate and evolve"
   - `[mine]` Beside "stay two": Shalizi's replicator reading is "natural selection, without
     variation", and its proven end is concentration "at the cost of reducing the diversity of the
     population" (Sh App. A). HW's share update is the device in that literature that keeps every
     weight bounded below.
   - `[mine]` Beside "mutate and evolve": Lakatos's unit is a sequence with a retained hard core and a
     changing protective belt, graded on whether each change predicts something new that then holds
     (SEP-L §2.2, §3.4).

7. "Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain
   constituent parts of the loser, idk. Maybe both/neither. Idk"
   - `[mine]` Beside it only as located material, not as a test of it: in the sources what changes
     after an outcome is a number attached to each predictor (a weight, a sceptic's capital, a
     cumulative score, a growth rate). None of the sources read moves content from one predictor to
     another. HW's share update moves weight, not content.

8. His words: "this is crucial. yes." These were his reply to a point put to him from Levin, which
   BRIEF-3 records in the head agent's wording, not his: what crosses between two carries no mark of
   where it came from and the receiver holds it as its own.
   - `[mine]` Beside it: the prequential test uses the forecast and not its provenance (V09 §1). No
     source read treats one forecaster adopting another's forecast, except as V07's "timid" condition
     on how far Forecaster II departs from Forecaster I.

9. "i do know that it is both deterministic and thermodynamic. it is information-theoretical, the way
   a bit is causally related to thermodynamics."
   - `[mine]` Beside "information-theoretical": DM eq. 7, where a lineage's growth rate is a constant
     minus H(E) minus D_KL(p‖x); the last term is the same divergence GR §3 attaches to the
     logarithmic score. So in DM's model the per-generation growth lost by betting x instead of p
     equals the expected log-score shortfall of x as a forecast of the environment `[mine: algebra]`.
     Conditions as in Part I §4.

10. "the rule is that nothing moves without at least one change in tag configuration"
    - `[mine]` Nothing in this lane's sources bears on it.

## What the sources would support

`[mine]` throughout. A list of arrangements the sources make workable, each with the failure the
sources report for it. No ordering and no choice is intended.

- `[mine]` **Each quotes a probability distribution over a fixed set of possible answers; graded by a
  strictly proper rule when the answer arrives.** Made workable by GR Theorems 2.2/3.2. Known
  failures: both must quote over the same answer set in the same form (GR §2.3, §4.1); the logarithmic
  rule gives −∞ for a zero-probability answer and is "highly sensitive to extreme cases" (GR §8.2);
  an improper rule rewards overconfidence (GR §8.2).
- `[mine]` **Each quotes only an interval, quantiles or a point.** Made workable by GR §6 (interval
  score) and §4.2 (CRPS reduces to absolute error for a point). Known failure: scoring width and
  coverage with an ad hoc loss produced "a disconcerting rule" that dominates the standard one (GR §9,
  Casella et al.); the general form of proper quantile rules is not known (GR §6.1).
- `[mine]` **Graded relative to the other, or to a reference (skill score, win/lose).** Made workable
  by GR §2.3. Known failure: "generally improper, even if the underlying scoring rule S is proper";
  only asymptotically proper over many independent forecasts in the Brier case.
- `[mine]` **Graded by difference of cumulative log scores over a stream of one-step predictions.**
  Made workable by GR §7.1 (equals a log Bayes factor), Gr §2.6.4 (equals code-length difference),
  V07 (if both do well by their own sceptic, their forecasts must become close). Known failures: needs
  an order on the data (GR §7.1); one zero-probability item is fatal (Gr Ex. 2.19); guarantees for
  plug-in predictors are proven for data from inside the model (Gr §2.6.4).
- `[mine]` **Graded only for calibration.** Made workable by V09. Known failure: can be achieved with
  no knowledge of the source and, for the weakest tests, trivially (VTS Theorem 1, §4.1).
- `[mine]` **A weight per predictor updated multiplicatively by its own loss.** Made workable by FS
  Theorem 2 with no assumption on outcomes. Known failures: the guarantee is relative to the best
  present, not absolute (HW §1); without variation the population concentrates and loses diversity (Sh
  App. A); a predictor that was bad earlier cannot come back without a share step (HW §1); the
  equivalence with Bayes and the replicator holds only while one predictor's loss does not depend on
  the others (Sh App. A; Ha §2).
- `[mine]` **The answer arrives after further predictions have been made.** Made workable by JGS
  Theorem 1 with timestamped feedback. Known failure: adversarial regret multiplied by the number of
  outstanding answers; assumes delay independent of the prediction.
- `[mine]` **Graded on novel predictions over a sequence of versions, not on one prediction.** Made
  workable, as a methodology and not a theorem, by Lakatos (SEP-L §2.2, §3.4). Known failures:
  "novel" needed amending once already (Zahar, §3.7) and is defined relative to rivals; after-the-event
  repair must be told apart from genuine prediction; the entry concedes no proven link between a good
  record and truth (§3.6).
- `[mine]` **The thing predicted is partly made by the predictions.** Made workable by PZMH Theorem
  3.5 under smoothness, strong convexity and small sensitivity. Known failures: outside those
  conditions repeated refitting can oscillate forever (Prop. 3.6); a stable point need not be the best
  point (§1.1); the map from predictor to outcome is assumed fixed (§1.2); one predictor only.
- `[mine]` **Value of what a predictor knows measured as growth.** Made workable by DM eq. 18, 22.
  Known failure: equality only when proportional betting is achievable; otherwise an upper bound; the
  model has a shared environment and no interaction between lineages.

## Looked for and not found

- A treatment of Diebold–Mariano in GR: one citing sentence only.
- The names Worrall or "use novelty" in the Stanford Lakatos entry: absent. The entry gives Zahar's
  amendment only.
- The statement and conditions of Dawid's result that two calibrated forecasting systems must agree:
  found only as an attribution in V07 §1 ("Jeffreys's law", "rather weak"), not the theorem.
- Any source in this lane that grades two predictors who quote in different forms (one a distribution,
  one a sentence) without first mapping both to a common form: none.
- Any proper-scoring-rule result that accounts for delay between forecast and outcome: none in GR. JGS
  treats delay for regret, not for scoring rules.
- Any result on two or more predictors whose predictions jointly change the target: not in the sections
  of PZMH read. (A later literature on multi-player performative prediction exists; I did not read it.)
- A scoring rule for the case where the set of possible answers is not fixed in advance: none in GR;
  every rule read is defined on a given sample space.
- Open copies of Dawid 1984, Dawid–Vovk 1999, Littlestone–Warmuth 1994 and the Cesa-Bianchi–Lugosi
  book: none reachable (see below).

## Not read

- Dawid 1984, "Statistical theory: the prequential approach" (JRSS A): JSTOR only; no open copy found.
- Dawid and Vovk 1999, "Prequential probability: principles and properties" (Bernoulli): Project
  Euclid blocks curl; an archived copy exists but the session's permission system refused that fetch,
  and I did not pursue it. Its content is represented only through V09, V07 and Gr.
- Dawid 1985, "Calibration-based empirical probability"; Blackwell and Dubins 1962; Rissanen 1984;
  Weinberger and Ordentlich 2002; Diebold and Mariano 1995 (Diebold's 2015 retrospective was tried at
  the author's page and did not download as a PDF).
- Littlestone and Warmuth 1994: the copies tried were not readable. FS §2 states that Hedge and its
  analysis are "direct generalizations" of it.
- Cesa-Bianchi and Lugosi, "Prediction, Learning, and Games": no open copy obtained.
- Lakatos 1970 itself, Zahar 1973, Worrall; Popper's own texts. Only the two Stanford entries, in the
  sections listed.
- Within sources read in part: GR §5 and §6.2; V09 §6–7; V07 from §2.1 on (all the non-asymptotic
  versions); VTS §4.2 on and §5; Gr everything outside §2.6.4 and §2.9.3; FS §4–5; HW §2 on (the
  theorems' exact statements and the lower bounds); Sh §2.2 to §3 proofs and Appendix B; BL middle
  sections; PZMH §3.3, §5, appendices; JGS §3.2 body and §4.
- Downloaded and not read: Dawid and Musio 2014, "Theory and applications of proper scoring rules"
  (arXiv 1401.0398); Bergstrom and Lachmann, arXiv q-bio/0510007; Freund and Schapire 1999, "Adaptive
  game playing using multiplicative weights".
- Kelly 1956 and Rivoire–Leibler 2011: read in the earlier pass (G2); cited here, not re-read.
