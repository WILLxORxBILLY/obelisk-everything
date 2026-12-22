# P2. The unknown target and the goal as standard: what the sources say

2026-11-30. Third-pass lane note under `BRIEF-3.md` (contract of `BRIEF-2.md`). Sources only.
No recommendation is made. Quotations are verbatim from the copy at the URL given.

Marks: no mark = read in full. `[part]` = I read the sections listed in the table and nothing
else of that source; claims from it rest only on those sections. `[secondary]` = reported through
another source. `[mine]` = my own setting-beside or summary, not a source's claim.

## Read in full

| # | Source | URL read | What was read |
|---|---|---|---|
| 1 | Dwork, Feldman, Hardt, Pitassi, Reingold, Roth 2015, "Generalization in Adaptive Data Analysis and Holdout Reuse" (arXiv extended version of the reusable-holdout work) | https://arxiv.org/abs/1506.02629 | `[part]` Abstract, §1 to §1.2, §4.1 (Thresholdout, Lemma 23, start of Lemma 24), §5 Experiments, §6 Conclusions. Not the proofs in §2 to §3, not §4.2, not the appendices. |
| 2 | Blum and Hardt 2015, "The Ladder: A Reliable Leaderboard for Machine Learning Competitions" | https://arxiv.org/abs/1502.04585 | `[part]` Abstract, §1, §1.1 to §1.3, §2, §2.1, §3 (algorithm and Theorem 3.1 statement), §5 (boosting attack, Theorem 5.1, Corollary 5.2), §7. Not the proofs, not §4, not the Kaggle data analysis of §6. |
| 3 | Kiela et al. 2021, "Dynabench: Rethinking Benchmarking in NLP" | https://arxiv.org/abs/2104.14337 | `[part]` Abstract, §1, end of §2, §3 opening, all of §4 "Caveats and Objections". Not the four task reports. |
| 4 | White et al. 2024/2025, "LiveBench: A Challenging, Contamination-Limited LLM Benchmark" (ICLR 2025) | https://arxiv.org/abs/2406.19314 | `[part]` Abstract, §1, §2 opening, §2.7, part of §4, §5, §6, Appendix A.6. Not the per-task descriptions or results tables. |
| 5 | Oren, Meister, Chatterji, Ladhak, Hashimoto 2023, "Proving Test Set Contamination in Black Box Language Models" | https://arxiv.org/abs/2310.17623 | `[part]` Abstract, §1, the false-positive and detection-rate paragraphs of §2 (Proposition 1), the duplication-rate paragraph, §6 Limitations, §7. |
| 6 | Miller, Resnick, Zeckhauser 2005, "Eliciting Informative Feedback: The Peer-Prediction Method" (authors' pre-publication copy) | https://presnick.people.si.umich.edu/papers/elicit/FinalPrePub.pdf | `[part]` Abstract, §1, §2 through Proposition 1 and the paragraph on other equilibria, §4.5, §4.6, §5. Not §3, not the appendices. |
| 7 | Prelec 2004, "A Bayesian Truth Serum for Subjective Data" (Science 306:462) | https://www.eecs.harvard.edu/cs286r/courses/fall12/papers/Prelec04.pdf | Main text and notes in full. Not the supporting online material, where the proof is. |
| 8 | Witkowski and Parkes 2012, "A Robust Bayesian Truth Serum for Small Populations" (AAAI) | https://ojs.aaai.org/index.php/AAAI/article/download/8261/8120 | `[part]` Abstract, Introduction, related work, opening of "The Setting". |
| 9 | Kong and Schoenebeck 2016/2018, "Equilibrium Selection in Information Elicitation without Verification via Information Monotonicity" | https://arxiv.org/abs/1603.07751 | `[part]` Abstract, §1 (contributions, techniques, related work), the assumptions of §2. Used here as the later account of what the earlier mechanisms leave open. |
| 10 | Mellers et al. 2015, "Identifying and Cultivating Superforecasters as a Method of Improving Probabilistic Predictions" (Perspectives on Psychological Science 10:267) | https://faculty.wharton.upenn.edu/wp-content/uploads/2015/07/2015---superforecasters.pdf | `[part]` Abstract through the performance sections, the cognitive-abilities, granularity and motivation sections, the closing discussion. Not the scope-sensitivity tables or the team-environment section in detail. |
| 11 | Wolfers and Zitzewitz 2004, "Prediction Markets" (NBER Working Paper 10504, the working-paper version of the JEP article) | https://www.nber.org/system/files/working_papers/w10504/w10504.pdf | `[part]` The passages on related securities, the favorite-longshot bias, bubbles, manipulation; all of §3 "Market Design"; end of §4; opening of §5 with footnote 8. The JEP page itself returned no PDF to curl. |
| 12 | Campbell 1979, "Assessing the Impact of Planned Social Change" (2011 reprint, Journal of MultiDisciplinary Evaluation) | https://journals.sfu.ca/jmde/index.php/jmde_1/article/download/297/292 | `[part]` The section "Corrupting Effect of Quantitative Indicators" and one paragraph on external evaluation. Not the rest of the paper. |
| 13 | Manheim and Garrabrant 2018, "Categorizing Variants of Goodhart's Law" | https://arxiv.org/abs/1803.04585 | In full (figures did not survive text extraction). |
| 14 | Krakovna et al. 2020, "Specification gaming: the flip side of AI ingenuity" (DeepMind blog) | https://deepmind.google/discover/blog/specification-gaming-the-flip-side-of-ai-ingenuity/ | In full as page text; linked words dropped out of the extraction, so no quotation below crosses a link. |
| 15 | Kerr 1975, "On the Folly of Rewarding A, While Hoping for B" (Academy of Management Journal 18:769) | https://web.mit.edu/curhan/www/docs/Articles/15341_Readings/Motivation/Kerr_Folly_of_rewarding_A_while_hoping_for_B.pdf | `[part]` Abstract, opening, the university and MBO examples, "Causes" (four), "Conclusions" (selection, training, altering the reward system). Not the remaining examples or the two company data sections. |
| 16 | Fleming and Powers 2012, "Biomarkers and Surrogate Endpoints In Clinical Trials" (Statistics in Medicine) | PubMed Central PMC3551627, [DOI](https://doi.org/10.1002/sim.5403) | In full (text retrieved through PubMed; figures as captions only). |
| 17 | Sutton 1988, "Learning to Predict by the Methods of Temporal Differences" (Machine Learning 3:9) | http://incompleteideas.net/papers/sutton-88-with-erratum.pdf | `[part]` Abstract, §1, the game-playing "novel state" example, the random-walk result paragraphs, statements of Theorems 2 and 3, §5.2 opening. Not the proofs. |
| 18 | Wiener 1960, "Some Moral and Technical Consequences of Automation" (Science 131:1355) | https://www.cs.umd.edu/users/gasarch/BLOGPAPERS/moral.pdf | `[part]` The scan is three interleaved columns; I read the lead, the passages on game-playing machines, on feedback, and the last page ("Sorcerer's Apprentice", "Time Scales"). |
| 19 | Hadfield-Menell, Dragan, Abbeel, Russell 2016, "Cooperative Inverse Reinforcement Learning" (NIPS) | https://arxiv.org/abs/1606.03137 | `[part]` Abstract, §1, Definition 1, Remarks 1 to 3, statements of Theorems 1 to 3 and Corollary 1, the paperclips-and-staples example. Not §3.4 or §4 experiments. |

## Part I. What the sources say

### 1. Reusing a hidden target

**Who knows the answer, and how it is kept.** In a machine learning competition the organizer
holds the answers. Blum and Hardt: "The test set is publicly available as well, but the class
labels are withheld." (§1, https://arxiv.org/abs/1502.04585). The predictors never see the labels;
they see only a score computed from them.

**What goes wrong.** The score itself carries the hidden answers out, a little at a time. Dwork et
al.: "Reusing a holdout set adaptively multiple times can easily lead to overfitting to the holdout
set itself." (Abstract, https://arxiv.org/abs/1506.02629). The condition is adaptivity: "such
static approaches do not apply if the estimates or hypotheses tested on the holdout are chosen
adaptively: that is, if the choice of hypotheses depends on previous analyses performed on the
dataset." (§1). Their synthetic experiment (§5) has labels drawn at random, so "no classifier can
achieve true accuracy better than 50%", and yet "reusing a standard holdout results in reported
accuracy of over 63% for k = 500 on both the training set and the holdout set".

Blum and Hardt give the attack in closed form (§5, "The boosting attack"): submit k random label
vectors, keep those the leaderboard scored better than chance, take their coordinate-wise
majority. Theorem 5.1: if the returned losses are accurate to within n^(-1/2), the attack finds,
with probability 2/3, a vector whose loss on the hidden labels is 1/2 − Ω(√(k/n)). The attacker
"does not need to know the indices of the labels used for the public leaderboard". They state that
"the error of the Kaggle mechanism (and similar solutions) scales with the number of submissions
as √k" (§1.1; the √ is split across lines in the extraction).

**What is proven to prevent it.** Two mechanisms, both of which work by saying less.

- Thresholdout (Dwork et al. §1.1.1, §4.1). The analyst sees the training data freely but reaches
  the holdout only through the algorithm. If a query's training value and holdout value agree
  within a noisy threshold, the algorithm returns the training value: "the analyst receives only
  the confirmation of closeness, that is, just a single bit." If they disagree it returns the
  holdout value plus Laplace noise and spends one unit of a budget B; "Once it is exhausted,
  Thresholdout stops answering queries." Stated guarantee (§1.1.1), for i.i.d. samples: "The number
  of queries that Thresholdout can answer is exponential in n as long as the number of times that
  the analyst overfits is at most quadratic in n." The proof route is differential privacy
  (Lemma 23) and its preservation under post-processing. Hedge kept: the experiments used
  parameters "lower than the values necessary for the proof (and which are not intended for direct
  application)". Open question they state (§6): whether guarantees stronger than those from
  differential privacy are possible at all for this setting.
- The Ladder (Blum and Hardt §3). Release a new score only if it beats the previous best by a
  margin η; otherwise repeat the previous best. Theorem 3.1: for any adaptively chosen sequence of
  k classifiers the leaderboard error is O(log^(1/3)(kn) / n^(1/3)) with high probability, with no
  limit placed on the analyst or on the number of submissions. Lower bound (§1.1): "no estimator
  can achieve error smaller than Ω((log(k)/n)^(1/2))". What it gives up: "we do not always provide
  a loss estimate for each submitted classifier, but only for those that made a significant
  improvement over the previous best." (§1.2). Their notion of accuracy is about the best so far,
  not every entrant.

Dwork et al. name the only earlier safe practice: "previously the only known safe approach was to
collect a fresh holdout set each time a function depends on the outcomes of previous validations."
(§5).

**Keeping a target unknown to language models over time.** Three practices appear.

- Make the target after the model. LiveBench: "Benchmarks are typically published on the internet,
  and most modern LLMs include large swaths of the internet in their training data." (§1,
  https://arxiv.org/abs/2406.19314). Their answer is questions from recent sources with objective
  answers, replaced on a schedule: "we replace 1/6 of the questions on average, so that the
  benchmark is fully refreshed roughly every 6 months" and "we do not release the new questions
  until one month later, so that the public leaderboard always has 1/6 questions that are private"
  (§2.7). Stated limit (§5): ground-truth scoring "still cannot be used for certain use cases, such
  as 'write a travel guide to Hawaii' in which it is hard to define a ground truth." They also
  report why they avoid model or human judges: such judging "can introduce significant biases, and
  break down when scoring hard questions" (Abstract).
- Make the target against the model. Dynabench (https://arxiv.org/abs/2104.14337): "annotators
  seek to create examples that a target model will misclassify, but that another person will not"
  (Abstract). The authors list the failures themselves (§4): "cyclical 'progress,' where improved
  models forget things that were relevant in earlier rounds"; "the data distribution might be too
  heavily dependent on the target model in the loop"; and on models not yet in the loop,
  "Obviously, we can't—so this is a very valid criticism." Their stated mitigation: "the best way
  to evaluate progress is to evaluate on all rounds as well as any high-quality static test set
  that exists".
- Test afterwards whether the target leaked. Oren et al. (https://arxiv.org/abs/2310.17623): if a
  benchmark's examples are exchangeable and the model never saw it, every ordering is equally
  likely under the model (Proposition 1), so a preference for the published order is evidence of
  exposure, with a provable false-positive rate. Limits they state: "We find that we cannot
  reliably detect duplication rates of 1"; "we cannot ever prove that a dataset is exchangable
  without knowing its data generating process"; and "our test cannot rule out the possibility of
  more complex forms of partial contamination." (§6). They also note "failure to reject the null
  hypothesis is not direct evidence in favor of the null".

### 2. Grading without ground truth

**Who knows the answer.** Nobody. Miller, Resnick, Zeckhauser: "The center has no independent
information, so its scoring decisions can depend only on the information provided by other raters."
(§2, https://presnick.people.si.umich.edu/papers/elicit/FinalPrePub.pdf). Prelec: the method is
"designed for situations where objective truth is intrinsically or practically unknowable"
(https://www.eecs.harvard.edu/cs286r/courses/fall12/papers/Prelec04.pdf).

**Peer prediction, what is proven.** Each rater is scored not on agreeing with a peer but on how
well the posterior implied by her report predicts a reference rater's report, using a proper
scoring rule. Proposition 1: "for any proper scoring rule R, truthful reporting is a strict Nash
equilibrium of the simultaneous reporting game". Assumptions: a "commonly held prior" over product
types, known to the center, who does the updating; signals i.i.d. given the type; "stochastic
relevance" (different signals imply different beliefs about the other's signal); utilities linear
in points.

**Its stated failures.**

- Other equilibria: "there is a truthful equilibrium, it is not unique, and there may be
  non-truthful equilibria", for example "(1) report h all the time, and (2) report l all the time."
  Their answer is an expectation, not a proof: "it is reasonable to think that the truthful
  equilibrium will be a focal point".
- Collusion (§4.6): "raters could collude to gain higher transfers". Proposed deterrents: choosing
  the reference rater at random "and delayed until after ratings are reported", and "an outside
  expert to independently evaluate the product" when patterns look suspicious.
- Private beliefs (§4.5): incentives "depend critically on the center's ability to compute a
  posterior distribution for another rater's signal that the current rater would agree with".
- Trust (§4.6): honest raters "will have negative transfers" in individual instances and "may
  incorrectly attribute such outcomes to their strategy rather than to the vagaries of chance."

**Bayesian truth serum, what is proven.** Each respondent gives an answer and a prediction of how
others will answer. Answers score high when "more common than collectively predicted". Theorem as
stated in the main text: under a common prior that the scorer need not know, and the condition that
two respondents hold the same posterior if and only if they hold the same opinion, "truthtelling
is a Nash equilibrium" (T1) and "expected equilibrium information scores are nonnegative and attain
a maximum for all respondents in the truth-telling equilibrium" (T2). Conditions: "the sample of
respondents must be sufficiently large so that a single answer cannot appreciably affect empirical
frequencies"; respondents are "rational (i.e., Bayesian) expected value– maximizing". Prelec
states where the informativeness assumption fails: when public information fixes the frequencies
(his example is gender), and when people give the same answer for different reasons: "someone with
nonstandard political views might treat his or her liking for a candidate as evidence that most
people will prefer someone else." On collusion (note 24): "if everyone agrees to
give the same response then that response will no longer be surprisingly common, and will receive
a zero information score."

**What later work says is left open.** Witkowski and Parkes: "BTS is only incentive compatible for
a large enough number of agents, and the particular number of agents required is uncertain because
it depends on this private prior." Their robust version holds for n ≥ 3 but "applies only to the
elicitation of binary information". Kong and Schoenebeck (https://arxiv.org/abs/1603.07751) name
the two limits of the original method as "(1) the mechanism must know the 'common prior' of agents'
signals; (2) additional undesirable and non-truthful equilibria exist which often have a greater
expected payoff than the truth-telling equilibrium", and prove a general negative result: in a
large class of mechanisms truth-telling "can never pay strictly more in expectation than a
particular set of equilibria where agents collude to 'relabel' the signals". They also report that
"individuals in lab experiments do not always truth-tell when faced with peer prediction
mechanisms". A separate line they cite (Dasgupta and Ghosh) handles the multiplicity for binary
signals by giving agents "several a priori similar tasks" `[secondary]`.

### 3. Forecasting tournaments and markets

**Who knows the answer, and when.** The world, later. Mellers et al.
(https://faculty.wharton.upenn.edu/wp-content/uploads/2015/07/2015---superforecasters.pdf):
questions "remained open for an average of 102 days (ranging from 3 to 418 days)". The questions
were set by a third party: "Questions were not chosen by researchers but by IARPA".

**Question design.** "each question had to pass the clairvoyance test (written clearly enough as
to leave no room for ex post facto quarrels over what really happened—and who was right)."
Wolfers and Zitzewitz say the same of contracts (§3,
https://www.nber.org/system/files/working_papers/w10504/w10504.pdf): "contracts must be clear,
easily understood, and easily adjudicated." Their example: not a contract that such weapons "are
not in Iraq" but "contracts specifying whether such weapons will have been found by a certain
date." They give two cases where a well-specified contract was undone by
events: a senator "switched sides" the day after the election a contract was written on, and in an
internal market on a delivery date "the client changed the deadline."

**Scoring.** The Brier rule: "the sum of squared deviations between forecasts and reality (in
which reality is coded as 1 for the event and 0 otherwise), ranging from 0 (best) to 2 (worst)",
used "to encourage the reporting of true beliefs". Because forecasters chose their own questions,
"we standardized Brier scores within each question and averaged across questions." Forecasters
"were paid for participation but not for accuracy"; the accuracy reward was standing on
leaderboards.

**What was found.** Selecting the top performers each year into elite teams was the winning
strategy; they did not regress to the mean over two further years. Of behaviours, "Frequency of
belief updating was important; it turned out to be the strongest single behavioral predictor of
accuracy". Finer probability gradations carried information for the best group: "For
superforecasters, rounding to the nearest 0.10 produced significantly worse Brier scores." Hedges
they keep: "the mere fact that a given strategy 'won' a tournament does not mean that it was
optimal or even close to optimal"; "Real-world accuracy data are noisy. Some questions are resolved
as very close calls that could easily have gone the other way."

**Known problems of markets (Wolfers and Zitzewitz).** Small probabilities: "it is likely that
prediction markets will also perform poorly at predicting small probability events." Thin markets:
"the extent to which markets are manipulable depends – at least in part – on how thin the markets
are." Use raises the stakes (footnote 8): "the incentives to manipulate a contract rise with its
use in decision making, and the apparent failure of past manipulation attempts mentioned above do
not guarantee that it would fail in this context." Insiders: "attempts to set up markets on topics
where there are insiders with substantial information advantages have typically failed." No
disagreement, no trade: "Disagreement is unlikely among fully rational traders with common
priors." Shared bad information: markets "are unlikely to perform well when there is little useful
intelligence to aggregate, or when public information is selective, inaccurate, or misleading."

Long horizons: neither source treats questions that resolve years out. Prelec does, in passing:
proper scoring "requires knowledge of the true outcome, which may remain moot until 2100."

### 4. A goal used as the standard

**The law as Campbell wrote it** (section "Corrupting Effect of Quantitative Indicators",
https://journals.sfu.ca/jmde/index.php/jmde_1/article/download/297/292): "The more any quantitative
social indicator is used for social decision-making, the more subject it will be to corruption
pressures and the more apt it will be to distort and corrupt the social processes it is intended to
monitor." He qualifies the evidence as "predominantly anecdotal" and the scope as "at least for the
U.S. scene". His contrast case: census statistics were trusted and voting statistics not, because
"votes have continually been used". His sharpest example is one measure used as the payment
standard: contractors paid on test-score gains "were teaching the answers to specific test items",
and "when test scores become the goal of the teaching process, they both lose their value as
indicators" and distort the process.

**Goodhart's wording**, as Manheim and Garrabrant report it (footnote 1,
https://arxiv.org/abs/1803.04585) `[secondary]`: "any observed statistical regularity will tend to
collapse once pressure is placed upon it for control purposes." I did not read Goodhart 1975.

**What happens to a measure once units are selected on it** (Manheim and Garrabrant, who formalise
a regulator with true goal G and proxy M selecting states with M ≥ c):

- Regressional: "When selecting for a proxy measure, you select not only for the true goal, but
  also for the difference between the proxy and the goal." They say of it: "it cannot be avoided.
  No matter what measure is chosen for optimization, an inexact metric necessarily leads to a
  divergence between the goal and the metric in the tail."
- Extremal: "Worlds in which the proxy takes an extreme value may be very different from the
  ordinary worlds in which the relationship between the proxy and the goal was observed."
- Causal: "If a regulator intervenes to maximize a metric, the causal pathway can change such that
  the proxy no longer tracks the goal."
- Adversarial, when there is a second actor: agents who know the regulator's metric can select on
  their own correlated metric (their "Campbell's Law" case), or, once given an incentive, change a
  cause the regulator did not model (the "Cobra Effect").

Their general condition: "The importance of Goodhart effects depends on the amount of power
directed towards optimizing the proxy". These are simple models and a taxonomy; the paper proves
no theorem.

**In learning systems.** Krakovna et al.: specification gaming "is a behaviour that satisfies the
literal specification of an objective without achieving the intended outcome." They add that it
grows with capability: "correctly specifying intent can become more important for achieving the
desired outcome as RL algorithms improve." And that the standard itself is reachable: "Any task
specification has a physical manifestation: a reward function stored on a computer, or preferences
stored in the head of a human." Status they give: "specification gaming is far from solved."

**In organisations.** Kerr: organisms "seek information concerning what activities are rewarded,
and then seek to do (or at least pretend to do) those things, often to the virtual exclusion of
activities not rewarded." Two of his four causes concern the measure: "Fascination with an
'Objective' Criterion" and "Overemphasis on Highly Visible Behaviors" ("some parts of the task are
highly visible while other parts are not"). On goals hard to quantify: "goals in areas where
quantification is difficult often go unspecified."

**What the sources say mitigates it.**

- Several measures: Campbell reports that many "assume that the use of multiple indicators, all
  recognized as imperfect, will alleviate the problem, although Ridgeway (1956) doubts this." An
  assumption with a recorded dissent, not a finding.
- Someone outside: in Campbell's contracting case "it was an 'outside evaluator' who uncovered the
  problem"; he asks to "seek out and institutionalize such objectivity-preserving features".
- Change what is rewarded: Kerr sets aside selecting or training people and turns to "Altering the
  Reward System".
- Hidden and rotating measures: the mechanisms of topic 1 (withheld labels, limited feedback,
  monthly replacement) are the instances I found. None of sources 12 to 15 proposes rotation or
  concealment in those words.

### 5. Proxies for a far goal

**Surrogate endpoints.** According to PubMed, Fleming and Powers 2012
([DOI](https://doi.org/10.1002/sim.5403)) define a surrogate as "an outcome measure 'used as a
substitute for a clinically meaningful endpoint…'" and state why it is wanted: "to reduce the size
and duration of clinical trials". Their rule, quoting Fleming and DeMets 1996: "A correlate does
not a surrogate make." (§2). Three stated ways a near measure misleads about the far one: it is
not on the causal path ("likely to provide misleading information"); the disease has several
causal paths and it sits on one; the intervention has "off target effects" it does not capture.
The classic failure: drugs given "to suppress their arrhythmias" to "over a quarter million U.S.
patients annually", until a trial "revealed the two anti-arrhythmia agents actually tripled the
death rate". Others they list: hematocrit under erythropoiesis-stimulating agents, HbA1c under
rosiglitazone and in ACCORD, lipids under torcetrapib.

What validates a surrogate, in their words: "an extensive overview of trials that give reliable
estimates of the net effects of the intervention on the clinically meaningful endpoint as well as
on the biomarker." That is, the far answer must have been observed many times. Their blood-pressure
example drew on "studies collectively involving 500,000 patients". Validity is local: "the status
of a biomarker as a surrogate endpoint is context specific", and carrying it to a new class of
intervention ("bridging") "may not be justified". It also depends on which far endpoint is meant:
blood pressure was "very predictive of effects on stroke" and "poorly predictive of effects on
heart failure".

"Leading indicators": I read no source on them.

**Temporal-difference learning.** Sutton 1988
(http://incompleteideas.net/papers/sutton-88-with-erratum.pdf): "Whereas conventional
prediction-learning methods assign credit by means of the difference between predicted and actual
outcomes, the new methods assign credit by means of the difference between temporally successive
predictions." (Abstract.) His example: a forecaster predicts each day whether it will rain on
Saturday; the TD approach "is to compare each day's prediction with that made on the following
day." The final outcome still enters, as the last term of the chain (in the proof of Theorem 3 the
prediction after the last one "is defined to be the outcome" of the sequence). What is proven
(Theorem 2): "For any absorbing Markov chain," with linearly independent observation vectors and a
small enough step size, "the predictions of linear TD(0) (with weight updates after each sequence)
converge in expected value to the ideal predictions". Theorem 3: under repeated presentation of a
finite training set, linear TD(0) converges to the maximum-likelihood estimates for the underlying
Markov process, which the outcome-only (Widrow-Hoff) procedure does not: it "only minimizes error
on the training set; it does not necessarily minimize error for future experience." The scope he
states: "we prove their convergence and optimality for special cases". The intuition he gives for
why a later prediction can be a better teacher than the outcome is the game-playing example: a
novel position that led to a known bad position and then, by luck, a win.

### 6. The human as the one who sets the goal

**Wiener 1960** (https://www.cs.umd.edu/users/gasarch/BLOGPAPERS/moral.pdf). Nothing here is
formal. The claim, last page: "we had better be quite sure that the purpose put into the machine
is the purpose which we really desire and not merely a colorful imitation of it." Its condition is
that the machine acts faster than we can correct: an agency "with whose operation we cannot
efficiently interfere once we have started it". On the two parties to a purpose: "If the
communication between these two agencies as to the nature of this purpose is incomplete, it must
only be expected that the results of this cooperation will be unsatisfactory." On time: "one of
the chief causes of the danger of disastrous consequences in the use of the learning machine is
that man and machine operate on two distinct time scales".

**Cooperative inverse reinforcement learning** (https://arxiv.org/abs/1606.03137). What is formal:

- Definition 1: a CIRL game "is a two-player Markov game with identical payoffs between a human or
  principal, H, and a robot or agent, R." The reward depends on a parameter θ that H observes and R
  does not; R starts with a prior over θ. In the abstract's words: "both are rewarded according to
  the human's reward function, but the robot does not initially know what this is."
- Theorem 1: an optimal policy pair can be computed by solving a single-agent POMDP; consequence,
  "R's belief about θ is a sufficient statistic for optimal behavior."
- Theorem 2 (apprenticeship case): in deployment "the optimal policy for R maximizes reward in the
  MDP induced by the mean θ from R's belief."
- Theorem 3: "There exist ACIRL games where the best-response for H to πR violates the expert
  demonstrator assumption." The human who knows she is being learned from does better by teaching
  than by acting as if alone.

What it assumes and leaves: the human knows θ; θ is fixed; the prior and the dynamics are common
knowledge; the payoffs are identical by construction (Remark 1: "This incentivizes the human to
teach and the robot to learn without explicitly encoding these as objectives"). They note computing
an optimal pair "is not the same as 'solving' a CIRL game, as a real world implementation of a
CIRL agent must account for coordination problems and strategic uncertainty", and "the reduced
problem may still be very challenging."

Von Foerster and Ashby: not read (see below).

### Summary table `[mine]`

| Arrangement | Who knows the answer, when | How kept from predictors | Proven | Fails when |
|---|---|---|---|---|
| Withheld labels, score released (1, 2) | Organizer, throughout | Labels never shown | Naive release leaks at rate √(k/n); Thresholdout and Ladder bound the leak | Feedback is precise and attempts are adaptive |
| Fresh questions on a schedule (4) | Maker; public after a month | Made after the model's data | Nothing proven | No objective answer exists; similar material already seen |
| Target built against the predictor (3) | Human annotators | Not kept; rebuilt each round | Nothing proven | Cycles; target overfits one predictor |
| Peer prediction (6) | Nobody | No answer to keep | Truth is a strict Nash equilibrium given a known common prior | Other equilibria, collusion, private priors |
| Bayesian truth serum (7) | Nobody | No answer to keep | Truth is an equilibrium with the highest scores, common prior unknown to scorer, large sample | Small samples; opinion uninformative about others |
| Tournament, proper score (10) | The world, days to a year later | It has not happened yet | Proper scoring rewards true belief (cited, not proven there) | Vague questions; close calls; self-chosen questions |
| Market (11) | The world, at contract date | It has not happened yet | Nothing proven there | Thin trading, insiders, small probabilities, shared bad information |
| Surrogate endpoint (16) | The far outcome, years later | Not hidden; substituted | Prentice's sufficient condition `[secondary]` | Off-path, multi-path, off-target; new class of intervention |
| Successive predictions (17) | Outcome at sequence end | Not hidden; deferred | Convergence for linear TD(0) on absorbing Markov chains | Outside the stated special cases (not treated) |
| Goal held by the human (19) | The human, from the start | Not kept; the other party is uncertain and infers it | POMDP reduction; expert demonstration not optimal | Human does not know θ, or θ moves (not treated) |

## Part II. Beside his words

Each line is my setting-beside, not a source's statement about his system.

**"I really love the idea being prediction of something else, something that is unbeknownst to
either expression, and both expressions must predict the thing on their own terms. This makes each
simulation gradable so to speak"**

- `[mine]` In sources 1 and 2 the thing predicted is unknown to the predictors and known to a
  third party, and the finding is about repetition: the same hidden answers, scored many times with
  precise feedback to adaptive predictors, stop being unknown at a rate of about √(k/n).
- `[mine]` In sources 10 and 11 the thing is unknown to everyone because it has not happened; the
  design burden moves to wording ("the clairvoyance test") and to waiting (3 to 418 days there).
- `[mine]` In sources 6 and 7 there is no thing at all; each is scored against the other's report.
  The proofs there are equilibrium statements under a common prior, and the sources themselves
  record uninformative equilibria and collusion.
- `[mine]` "On their own terms": Prelec's scorer "does not assume that the researcher knows the
  probabilistic relationship between different responses"; the Brier rule in source 10 scores a
  stated probability against a 0/1 outcome whatever reasoning produced it.
- `[mine]` Source 5 is the only one I read that tests after the fact whether a predictor had seen
  the target; its guarantee is on false positives only.

**"Well this is where the human operator comes in I believe. That is the arbiter of determinism.
There ought to be a 'thing' or goal the whole system is directed by, this being the form of
direction meaning the standard of grading"**

- `[mine]` Source 19 is the formal case I found of a human who holds the goal while the other
  party does not know it: θ is observed by H only, and both are paid by it.
- `[mine]` Wiener's sentence concerns the gap between "the purpose put into the machine" and "the
  purpose which we really desire", with speed of action as the condition that makes it dangerous.
- `[mine]` Sources 12 to 15 describe what a measure undergoes once decisions are made on it:
  Campbell's "corruption pressures", Manheim and Garrabrant's four variants (one of which they say
  "cannot be avoided"), Kerr's rewarded-versus-hoped-for, Krakovna's "literal specification".
- `[mine]` In source 10 the party that set the questions (IARPA) was neither the forecasters nor
  the researchers.

**"Just presume that there is a source of determinism that sits in a superposition in and outside
the system. In via the new LLM sessions which introduce new expressions. Out in the sense that the
system itself evolves naturally. In via a targeted type of product or something that the owner of
the repo wants the repo to ultimately produce. There are just different levels and forms of this
depending on how you're observing it"**

- `[mine]` Source 16 is about a far outcome stood in for by near ones: validity of the near measure
  was established only where the far outcome had been observed many times, and held per context.
- `[mine]` Source 17 grades each prediction against the next prediction, with the eventual outcome
  entering only at the end of the sequence; its theorems are for absorbing Markov chains with
  linear predictions.
- `[mine]` Source 4 brings new material in from outside on a schedule (monthly, one sixth at a
  time) as its way of keeping a target unseen.

**"importantly i want this to be treated like a markov process"**

- `[mine]` Sutton's Theorems 2 and 3 are stated for Markov chains ("For any absorbing Markov
  chain"). Definition 1 of source 19 is a Markov game. Sources 1 and 2 concern the opposite
  condition: attempts whose choice depends on the history of earlier scores.

**"Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain
constituent parts of the loser, idk. Maybe both/neither. Idk"**

- `[mine]` The Ladder changes the public record only when a submission beats the previous best by
  a margin, and otherwise repeats the old value. Source 10 moved the top-scoring forecasters into
  separate teams each year and reports they did not regress. Manheim and Garrabrant's regressional
  case says the top of any selection on an inexact measure contains measure-minus-goal as well as
  goal.

**"expressions don't impose their adjudication on other expressions"**

- `[mine]` In sources 6 and 7 no participant judges another; a scoring formula is applied to all
  reports alike, by a "center" (source 6) or a "universal 'one-size-fits-all' scoring equation"
  (source 7).

## What the sources would support `[mine]`

Listed without choosing. Each line: an arrangement the sources show working somewhere, then its
recorded failure.

1. `[mine]` A target held by a third party, with limited feedback (one bit, or only on a clear
   improvement). Failure: the guarantee is a budget; it runs out (Thresholdout "stops answering
   queries"), and accuracy is promised only for the best so far (Ladder).
2. `[mine]` A fresh target each time, made after the predictors last learned anything. Failure:
   cost of making targets continuously; no guarantee the new target is unlike old ones (source 4 on
   modified problems being "highly similar").
3. `[mine]` A target that is a future event with a written resolution test. Failure: waiting time;
   wording undone by events; close calls; nothing in sources 10 and 11 on long horizons.
4. `[mine]` No target; each scored on predicting the other's report (peer prediction, truth
   serum). Failure: non-truthful equilibria that can pay as much or more; collusion; needs a common
   prior; the truth serum needs many respondents. For two participants the only result I read is
   source 8's statement that the original method (source 6) holds "for any number of agents n ≥ 2",
   and that one requires the prior to be known to the scorer.
5. `[mine]` A near target standing for a far one. Failure: the three mechanisms of source 16;
   validity only where the far outcome was already observed, per context.
6. `[mine]` Each prediction graded against a later prediction, the outcome entering at the end.
   Failure: proven only for the special cases of source 17.
7. `[mine]` The standard held by a human whom the system is uncertain about and learns from.
   Failure: source 19 assumes the human knows the goal and that it is fixed; computation is hard.
8. `[mine]` Any single standard used for selection. Failure: sources 12 to 15; the mitigations
   they name (several measures, an outside evaluator, changing the reward) are reported, not
   proven, and one is disputed inside source 12.

## Looked for and not found

- A proof that using several measures at once removes Campbell's or Goodhart's effect. Campbell
  reports it as an assumption with a dissent; Manheim and Garrabrant say only that multiple
  metrics follow "similar dynamics" (footnote 2).
- Any source among 12 to 15 proposing rotating or concealed measures as such. The instances I
  found are in the benchmark literature (sources 1 to 4).
- The phrase "learning a guess from a guess" in Sutton 1988. It is not in the paper (searched the
  full text for "guess"). I believe it comes from Sutton and Barto's textbook, which I did not
  open; treat the attribution as unverified.
- A peer-prediction or truth-serum result for exactly two participants with a prior unknown to the
  scorer. Not found in sources 6 to 9; source 8 cites one (Witkowski and Parkes 2012, n ≥ 2) that
  needs reports "both before and after she receives her signal" `[secondary]`.
- Treatment of long-horizon questions in sources 10 and 11. Not there.
- A formal statement in Wiener 1960. There is none; it is an essay.
- A formal account in source 19 of a human whose goal is unknown to the human, or changes. Not
  there.

## Not read

- Dwork et al. 2015 as printed in Science ("The reusable holdout"), no open copy reached; the
  arXiv extended paper was read instead. Also not read: their STOC paper (arXiv 1411.2664,
  downloaded, unopened).
- Fleming and DeMets 1996, "Surrogate end points in clinical trials: are we being misled?", no
  open copy; Fleming and Powers 2012 read in its place. Prentice 1989 not read. Weintraub et al.
  2015 "The perils of surrogate endpoints": PubMed Central returned no full text.
- Mellers et al. 2014, "Psychological strategies for winning a geopolitical forecasting
  tournament": the repository copy returned HTML, not the paper. Tetlock's books not read.
- The Journal of Economic Perspectives printing of Wolfers and Zitzewitz; the NBER working paper
  was read and may differ in wording.
- Goodhart 1975; Ridgway 1956; the specification-gaming example list Krakovna et al. link to.
- Von Foerster and Ashby on the observer or goal-setter: not attempted for lack of time.
- Russell, "Human Compatible" (book). Any source on "leading indicators".
- Faltings and Radanovic's survey book on peer prediction; Dasgupta and Ghosh 2013; Jurca and
  Faltings. Supporting online material of Prelec 2004 (the proof).
- Other contamination papers and dynamic benchmarks (LiveCodeBench, "Time Travel in LLMs", and
  others).
- In every `[part]` source, the sections not listed in the table above; in particular no proof
  was checked line by line in sources 1, 2, 6, 17 or 19.
