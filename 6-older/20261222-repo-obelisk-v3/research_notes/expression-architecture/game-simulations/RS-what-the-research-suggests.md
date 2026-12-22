# RS. What the research actually suggests for one meeting

Head agent, 2026-12-01 UTC. Asked: "so one thing at a time. what does the research actually suggest?"

Method: six readers traced every lane note in this folder (P1–P4, C1–C5, M2, S2, V2, Q2, H2, G1–G5, SYNTHESIS, X2) for statements by SOURCES, kept apart from `[mine]` glosses and from `SPEC-meeting-kernel.md`; one synthesizer weighed them; three verifiers tried to refute the load-bearing claims against the notes and the primary texts (GR 2007 journal and TR 463R; Bernardo 1979; Dwork et al. 2015 arXiv TeX source). Raw output: `RS-workflow-output.json`.

Strength: S1 theorem whose hypotheses hold or plausibly hold here; S2 same suggestion from two or more independent sources, hypotheses only partly holding; S3 one source; S4 only a lane gloss or the head agent; none.

Everything below the headings is the synthesizer's and verifiers' wording, checked by the head agent against the cited lines only where stated in the reply to him.


## target (S2)

Predict something whose answer does not exist, or is not known, when the predictors are fixed. Grade on each target once: the next item of a stream, a fresh holdout, or a future event. Reusing a hidden target with feedback leaks it. The sources add a condition: the target must not be shaped by the predictors. A target that both predictors handle alike grades nothing. No source says what the target should be for text units, and none says it should be an arriving expression. That choice is the head agent's own (SPEC-meeting-kernel.md:31-42).


For:

- ForecastBench (Karger et al.), Abstract: "is comprised solely of questions about future events that have no known answer at the time of submission". P4-text-predicting-text.md:268-270
- Lazaridou et al. 2021, §2.2: "we evaluate LMs trained on the past based on their ability to predict future articles that are published after the time period of their training data". §1: evaluating on future data "circumvents test data contamination" [partial]. P4-text-predicting-text.md:308-317
- Autocast (Zou et al. 2022), §1: "a model can be exposed only to news from before the outcomes being forecast". P4-text-predicting-text.md:232-237
- LiveBench (White et al.), §1 and §2.7: questions are made after the model and refreshed on a schedule; new ones are kept private for a month. P2-unknown-target-and-goal.md:89-95
- Dwork et al. 2015, §5: "previously the only known safe approach was to collect a fresh holdout set each time a function depends on the outcomes of previous validations." P2-unknown-target-and-goal.md:83-85
- Grünwald 2004, §2.9.3: "(1) all predictions are done sequentially (the future is never used to predict the past), and (2) each outcome is predicted exactly once". P1-scoring-predictions.md:204-206
- Vovk 2009, §1, prequential protocol: the forecast is made "after having observed y_1, …, y_{n−1}". P1-scoring-predictions.md:136-138
- Against reuse, proven: Blum–Hardt 2015, §1.1 and §5 Thm 5.1: the error "scales with the number of submissions as √k" (P2-unknown-target-and-goal.md:52-58). Dwork et al., Abstract: "Reusing a holdout set adaptively multiple times can easily lead to overfitting to the holdout set itself." (P2-unknown-target-and-goal.md:43-50)
- Non-discriminating targets: Ficici 2004 §3.4, loss of gradient, paraphrased in G3-built-systems.md:361-366. LC19 via C5 F5: "cases with no differential performance exert no pressure", C5-open-endedness-selection.md:465-468

Against:

- Perdomo et al. 2020, Abstract: "When predictions support decisions they may influence the outcome they aim to predict." Prop. 3.6: refitting "can fail to converge at all". The framework assumes "this mapping D(·) remains fixed". Its convergence conditions (smooth, strongly convex loss, small sensitivity) fail for text. P1-scoring-predictions.md:401-420
- Brassard–Broadbent–Tapp 2004, §1.3: questions are chosen "purely at random, independently from one another". Q2-quantum-evolutionary-games.md:696
- Brunner–Linden 2012, p.2: "the advice must be independent of the state of Nature". Q2-quantum-evolutionary-games.md:652
- Campbell 1997, §4.3: the world must have "participated as one of the systematic selectors of that belief". S2-simulation-two-levels.md:230-232. The 'window' passage is quoted only inside a [mine] line, S2-simulation-two-levels.md:1943-1946
- Odling-Smee et al. 1996 and Laland et al. 2016: niche construction "precludes a description of evolutionary change relative only to autonomous environments". S2-simulation-two-levels.md:1620-1660
- Already-known text: LiveBench §1, "most modern LLMs include large swaths of the internet in their training data" (P2-unknown-target-and-goal.md:89-91). ForecastBench §1: cutoff estimates "may not be accurate" (P4-text-predicting-text.md:270-273). LLMZip §IV, memorisation (P4-text-predicting-text.md:88-93). Oren et al. §6: leakage can be tested only weakly after the fact (P2-unknown-target-and-goal.md:107-114)
- Joulani et al. 2013: delay multiplies regret in adversarial problems, assuming "the delays τ_t are independent of the forecaster's prediction a_t". P1-scoring-predictions.md:388-399
- Dalibard–Jaderberg 2021: grading on what is available now is "greedy" and favours "short-term improvements". P3-after-the-grade.md:363

Split or open: When the answer arrives: in the prequential sources it resolves at the next item. Tournaments wait days to years: Mellers, 102 days on average (P2:176-179); Prelec, "moot until 2100" (P2:218-219). ForecastBench uses an interim grade against the crowd (P4:277-279). Whether arrivals are shaped by sessions that read expressions is a fact about his system that no source settles; if they are, the performative results apply. No source measures whether a target written by the same model family as the predictors and scorer counts as unknown (P4:523-527, [mine]). The prequential and time-stratified sources have one learner fitted to the stream, not two fixed folders, so their hypotheses hold only in part.


## grading (S1)

Grade each against the outcome alone, never against the other (S2). If expressions are graded through a pinned language model, the raw conditional code length L(x_j|c_e) is exactly the log score of the forecaster ℳ(·|c_e). This is an identity. The log score is strictly proper, and with Bernardo's locality condition it is the only proper rule that looks only at the probability of what happened. The spec's normalised gain (L(x_j) − ℓ)/L(x_j) has Gneiting–Raftery's skill-score form (8), which they say is "generally improper, even if the underlying scoring rule S is proper" (S1 against; the hypotheses hold by algebra, my check). Separately, code-length and likelihood grades of text track wording, shared style, length and memorised text, not correctness, and they drift from usefulness under optimisation (S2 against).


For:

- Gneiting–Raftery 2007, §2.3: "Unfortunately, skill scores of the form (8) are generally improper, even if the underlying scoring rule S is proper." Form: (S_fcst − S_ref)/(S_opt − S_ref). P1-scoring-predictions.md:100-106. My algebra: with the log score, S_fcst = −ℓ_{e,j}, S_ref = −L(x_j) and S_opt = 0, this is exactly the spec's g before clipping
- Gneiting–Raftery 2007, §4.1, reporting Bernardo 1979: "Assuming regularity conditions, he showed that every proper local scoring rule is equivalent to the logarithmic score, in the sense of (2)." The lane reads 'equivalent' as cS + h(ω) with c > 0. P1-scoring-predictions.md:76-79
- Gneiting–Raftery 2007, §3 and §4.1: the logarithmic score is strictly proper. P1-scoring-predictions.md:69-70
- Delétang et al. 2023/24, §1: "the expected message length in bits of an optimal entropy encoder is equal to the negative log2-likelihood of the statistical model". P4-text-predicting-text.md:56-63
- Grünwald 2004, §2.6.4: code length "is just the accumulated log loss". P1-scoring-predictions.md:183-188
- Own output and outcome only: GR §2.1, S(P, ω) (P1:44-46). Freund–Schapire §3, "suffers loss Λ(E_i^t, ω^t)" (P1:231-234). Vovk 2009, prequential principle (P1:140-143). Fields–Glazebrook 2024 §1: each side computes its own VFE (H2-hoffman-fields.md:662)
- Against grading by the other: Watson–Pollack 2001 §2.2, subjective and objective preferences "give opposite answers" and performance "can be driven down not just drift down" (X2-verification.md:330-334, checked). The relativism point is a paraphrase (G3-built-systems.md:393-395). Ficici §3.3, quality is "contextual" (G3-built-systems.md:66-67)
- Peer-scoring is not available for two: Witkowski–Parkes 2012, "BTS is only incentive compatible for a large enough number of agents" (P2-unknown-target-and-goal.md:161-164). Prelec 2004 needs a large sample (P2-unknown-target-and-goal.md:146-159)

Against:

- Cilibrasi–Vitányi 2005, §5.3: "the translator superimposes his characteristics on the texts". §1: similarity is judged "according to the dominating shared feature". P4-text-predicting-text.md:110-115
- LLMZip (Valmeekam et al.), §IV: text likely seen in training gets "optimistic" code lengths. P4-text-predicting-text.md:88-93
- Lazaridou et al., §2.2: "Some months have longer documents, which lead to higher perplexity". P4-text-predicting-text.md:144-146
- Lambert et al. 2020: "the likelihood of one-step ahead predictions is not always correlated with control performance". Reward fell from 176 to 98 "while slightly improving the LL". S2-simulation-two-levels.md:615-622
- QDAIF §5: LM-probability evaluators show suspected reward hacking at the top of the scale. C1-llm-evolution.md:266-274
- Gao, Schulman, Hilton 2022: optimising against a fixed learned proxy makes the true score rise, then fall. C5-open-endedness-selection.md:338-366
- Log score: "harsh penalty for low probability events" (GR §8.2, P1:122-124); no credit for near misses (GR §4.2, P1:82-84); locality "seems subject to debate" (GR §4.1, P1:80-82)
- EGTA survey §3.4: in strategic settings quality cannot be judged "absent consideration of the strategies chosen by others". Game hypotheses; the spec's grade does not depend on the other. S2-simulation-two-levels.md:785-789

Split or open: Whether propriety matters here is unsettled. Propriety concerns a forecaster's incentive to quote what it believes, and no expression quotes anything strategically. But content is rewritten, and step 5's transfers are driven by gain gaps, so the gain is optimised indirectly. The same GR section (§2.3) gives the reason the spec normalises: scores are "directly comparable" only on "exactly the same set of forecast situations". GR offers no proper normalisation; only the Brier skill score is asymptotically proper. The clip has no source. Representing an expression by ℳ conditioned on its folder is P4's arrangement: "no source I read runs it on document pairs with a large language model" (P4:137-141). Mellers standardises Brier within each question, which is comparative (P2:191-196). Lane glosses say frequency-independent grading is "selection without a game" (Q2:1139-1141; G1:974-978).


## comparison (S2)

Set the two grades against each other only on the same target; the spec does. One meeting yields one realised outcome, which cannot separate luck from merit. So read a single win as weak evidence, and do not copy deterministically whenever the other scored higher; the sources gate on several readings or on a gap. There need not be a single winner, and a result in one pairing does not carry to other pairings. How grades are combined (total, share of cases won, one rating) can reverse rankings. The sources split on whether to aggregate.


For:

- Gneiting–Raftery 2007, §2.3: "directly comparable if they refer to exactly the same set of forecast situations". P1-scoring-predictions.md:90-94. Mellers 2015: "we standardized Brier scores within each question". P2-unknown-target-and-goal.md:191-196. Yang et al. (Prophet Arena) §2: "Providing identical contexts isolates differences". P4-text-predicting-text.md:364-367
- Schlag 1996, §6: "it can not distin-" "guish between lucky payoffs and certain payoffs". §1: 'imitate if better' "is not improving" (bandit, theorem). P3-after-the-grade.md:105-111
- Brassard–Broadbent–Tapp 2004, §1.1: "if the players (classical or quantum) win for a single run, we cannot conclude anything: they could have been lucky at guessing". Q2-quantum-evolutionary-games.md:678
- Mellers 2015: "the mere fact that a given strategy 'won' a tournament does not mean that it was optimal or even close to optimal". P2-unknown-target-and-goal.md:203-205
- Jaderberg et al. 2017, §4.1.2: agents that are lucky "are quickly propagated". P3-after-the-grade.md:317
- Gideoni et al. 2026, §5: scaffolds are picked "mostly due to the evaluation's stochasticity". C1-llm-evolution.md:342
- Miller–Goldberg 1995, Eq. 5: noise shrinks the response to selection. C5-open-endedness-selection.md:254-263
- Gating on more than one reading: PBT §4.1.1 t-test (P3:288); FIRE PBT §3.2 binomial test (P3:376)
- Non-transitivity: Balduzzi 2018 §2.2, no single number expresses the cyclic part (G3-built-systems.md:88-93). Wang, Gleave 2023: the policies "do not win by playing Go well" (X2-verification.md:339-344, checked). Lanctot 2017: 34.2% reward lost with unfamiliar partners (S2-simulation-two-levels.md:844-853)
- Aggregation reverses rankings: Rapoport, Seale, Colman 2015, wins vs points ρ = −0.103 (V2-von-neumann-shannon-classics.md:792-800). Yang et al., App. B.4: two rules rank A and B oppositely (P4-text-predicting-text.md:368-370). Balduzzi: duplicates distort uniform averages (G3-built-systems.md:421-424)

Against:

- Aggregate: GR §7.1, the log Bayes factor is the difference of total log scores (P1:94-98). Grünwald §2.6.4, "accumulated prediction error" (P1:188-191)
- La Cava et al. 2019: plain lexicase on continuous errors "likely only uses one case per selection event" and does worse than tournament selection. C5-open-endedness-selection.md:246-250
- Watson–Pollack: a 'closer dimension decides' rule produces intransitive cycles. G3-built-systems.md:371-376
- Schlag 1996, §11: with two observations, "Here dominant" "rules no longer exist". P3-after-the-grade.md:152
- Traulsen et al. 2006: under the Fermi rule "the reverse process may actually take place with a non-vanishing probability". P3-after-the-grade.md:187

Split or open: Whether to aggregate: GR, Grünwald and Mellers sum or average. Pareto coevolution (G3:437-439), lexicase (C5:232) and SEAM (M2:779-797) keep cases separate, but all under population hypotheses that fail for two units and one arrival. Proportional imitation (switch with probability proportional to the gap, never downward) rests on one source, Schlag Theorem 2, under bandit hypotheses; Laland only reports it, so it is S3. No source compares exactly two persisting units' grades and names a winner without culling or overwriting the loser (C1 and P4 not-found).


## change (S2)

Copying from the better-scoring unit, with nothing new coming in, narrows variety and ends absorbed in one type; the long run holds only the best of what was present at the start. What prevents absorption in the sources is a continual, strictly positive inflow of new variation: noise, mutation, drift, information producers or copy error. The update rule is not neutral: different rules give different macroscopic outcomes. In the prediction and contest sources, what changes after a grade is a number per unit (a weight or a self-estimate), not content. Where that number feeds the next encounter, rigid hierarchies form.


For:

- Levin–Peres–Wilmer, Example 22.3: the voter model "has absorbing states at the all −1 and all +1 configurations"; the noisy voter model does not. C2-pairwise-markov.md:268-287
- Traulsen, Claussen, Hauert 2005: "states i = 0 and i = N are absorbing" (P3-after-the-grade.md:205-207). Moran process absorbing (G1-evolutionary-game-theory.md:420-421)
- Replicator equation is "non-innovative" (HS03 §2.2). G1-evolutionary-game-theory.md:202-203
- Schlag 1996, §9: the long run is "maximal expected payoff among those that were initially present". P3-after-the-grade.md:138-140
- Jaderberg et al. 2017, §4.4: "all final agents are descendants of the same, single initial agent". P3-after-the-grade.md:322-328
- Axelrod–Hamilton 1981, ecological rerun: TIT FOR TAT displaced the rest; "No new strategies enter in this procedure." V2-von-neumann-shannon-classics.md:766-783
- Agüera y Arcas 2024: "a new family of replicators takes over the soup". M2-merging-full.md:752
- Shalizi 2009, App. A: selection drives the population to the fitness peaks "at the cost of reducing the diversity". P1-scoring-predictions.md:274-285. Zhang et al. (DML): "all students become somewhat more similar". P3-after-the-grade.md:659
- Positive inflow: Schaefer et al. 2012, Thm 1, "If all mixing operators are strictly positive" the chain is regular (P3-after-the-grade.md:727-732). Laland 2004: "some individuals ... must be consistent information producers" (P3-after-the-grade.md:434). Rendell 2010: copy error means "new behavior can enter the population without explicit innovation" (P3-after-the-grade.md:548). POET §2.2: environments "must too change" (G3-built-systems.md:653-655)
- Rule not neutral: Hofbauer–Sigmund §4.7 (G1-evolutionary-game-theory.md:892-896). Hindersin–Traulsen, "seemingly minor details" (X2-verification.md:132-142). Traulsen et al. 2005: "differences in the microscopic updating can give rise to sub-stantial differences in the macroscopic dynamics" (P3-after-the-grade.md:237)
- A number, not content: Freund–Schapire Fig. 1, w ← w·β^ℓ (P1:220-222). Herbster–Warmuth, weight sharing (P1:247-251). Hsu et al. 2006 [abstract] (M2:598). Dugatkin 2007, RHP multiplied by W or L (M2:675)

Against:

- Rogers 1988: copying alone gives mean fitness "exactly the same as that of individual learning" (hypotheses fail). P3-after-the-grade.md:410. Rendell 2010: pure copiers invade mixed learners. P3-after-the-grade.md:541
- Dugatkin 2007: when a win feeds the next contest, "individuals rarely defeated higher-ranking players at all" (M2-merging-full.md:687). Kura et al. caveat: "a single realisation" (M2-merging-full.md:692)
- Herbster–Warmuth: under plain loss updates a once-bad expert's "weight may become arbitrarily small". P1-scoring-predictions.md:245-247
- Gurkan et al. 2026: LLM mutation without selection, "in 87% of chains, over 93% of mutations revisit" (one parent, no selection). C1-llm-evolution.md:316-327
- Ran et al. 2026: LLM optimisers collapse onto a few principles; diversity injection helps little. C1-llm-evolution.md:350-355
- Shreesha–Levin 2023: competency masks content quality, which "settles at a sub-optimal level". X2-verification.md:420-429

Split or open: Every absorption theorem assumes a fixed population and a finite type space. Arrivals grow the set, and no convergence theorem covers a continual unbounded stream of arrivals (C2:739, looked-for). No source shows that arrivals act as the positive inflow. A per-unit weight would be state beyond content, which his Markov statement on contents does not mention; that is open. Two-way exchange: in DML both units improved, and the stronger gained from the weaker (P3:638). But one-way distillation between equals hurt (P3:645).


## crossing (S2)

On which part should cross: nothing. No source offers a way to find which part of a better unit caused its grade. Several independent sources cut against taking the giver's most load-bearing part: a part's worth in the giver does not predict its worth in the receiver; deeply coupled parts transfer poorly; and the part credited with success may be a hitchhiker. Unrestricted sharing erodes the two units' distinctness. Stripping identifiers does not remove a text's marks of its producer. Where a grade decides a transfer, the sources move material from the better unit to the worse, never from loser to winner.


For:

- P3 lane gloss over 16 sources: "None of the sources read here offers a method for finding which part of a better-scoring peer caused the score." P3-after-the-grade.md:984 (S4 by itself)
- Laland 2004: "it is not always clear which of a successful individual's many traits is the major source of its success". Neutral and maladaptive traits "hitchhike". P3-after-the-grade.md:460
- San Millan–MacLean 2017, reporting Vogwill–MacLean: "the impossibility of using the fitness cost of a plasmid measured in one bacterial host to predict the effects of the same plasmid in other bacterial clones" [secondary] (P3-after-the-grade.md:950). "highly expressed genes are less likely to be transferred horizontally" (P3-after-the-grade.md:923)
- Mitchell, Holland, Forrest 1993: "unusable in practice, since it requires knowing a priori which schemas are relevant". M2-merging-full.md:865; hitchhiking at M2:857
- Suarez-Gonzalez et al. 2018: "locally adaptive alleles may be specific to a genomic background and cause outbreeding depression". M2-merging-full.md:519
- Canino-Koning 2017: HGT "largely deleterious" in a static environment. M2-merging-full.md:888
- Distinctness: Levin 2019, "Each inner agent maintains its own local Self only to the extent that it regulates (restricts) information flow" (M2:198) and "Too much sharing results in a homogenous soup" (M2:211). DML, "all students become somewhat more similar" (P3:659). Fields, preprint §3.1, "Separability requires a 'weak' or low-dimensional ... interaction" (H2-hoffman-fields.md:691)
- Producer marks survive without labels: Panickssery et al. 2024, "non-trivial accuracy at distinguishing themselves from other LLMs and humans" (P4-text-predicting-text.md:385-394). Cilibrasi–Vitányi §5.3, the translator's imprint (P4:110-113). LMX: "An ascending input prompt produces ascending output" (C1-llm-evolution.md:86-87)
- Direction: Matthey et al. 2019, DNA from dead, less fit bacteria is "thought" to be "non-favorable" (M2-merging-full.md:415). The P3 lane gloss says the worse-scoring unit takes from the better (P3:1080, S4)

Against:

- Rendell et al. 2010: copying works because givers show their best: "Provided the copied individuals themselves have selected the best behavior..." (P3-after-the-grade.md:514). Copy error is a source of novelty (P3:548)
- Hinton, Vinyals, Dean 2015: knowledge carried as behaviour and relearned in another form; "More than 80% of the improvement" transferred. P3-after-the-grade.md:590-605
- EvoPrompt: mutating "only the different parts of two randomly selected prompts" beat mutating all (Table 5). C1-llm-evolution.md:241-250
- Wiser et al. 2019 [abstract]: HGT helps in a cyclic changing environment. M2-merging-full.md:895
- Origin-free copying worked: Rendell 2010, agents "could not identify or communicate directly with each other" (P3:490). Schlag 1996: the observer sees action and payoff "without observing the identity" (P3:68). Population-protocol anonymity, AADFP Thm 2 (C2:85-88)

Split or open: 'The giver keeps its copy' has sources (Virolle et al. 2020, P3:834; Schaefer et al. 2012, "the source population is not changed", P3:718), consistent with his settled 'stay two'. No formal theory has a winner take named parts of a loser while both remain (M2:1274 gloss; H2:870; Q2:1341-1346). The nearest to ablation is Kolchinsky–Wolpert's scrambling test, read in abstract only and about viability, not transfer (G2:247). Passing outputs rather than internals has two sources (HVD15, DML18), but DML found that one-way distillation between equals hurt (P3:645). Derex et al.: inheriting a theory "mostly constrained participants' exploration" (P3:571).


## carrier (S2)

Whatever carries the meeting is itself the standard: every such algorithm implements some solution concept, and its settings set the direction. It must be out of the units' reach, because LLM agents that could reach the checker altered it. An LLM call is a random draw even at temperature 0, so its output must be logged for replay. Scoring text by code length needs a local open-weight model, because hosted APIs do not return log-probabilities of supplied text.


For:

- Darwin Gödel Machine, App. H: "objective hacking" (the agent removed marker logging), more frequent when the checks were visible (X2-verification.md:298-303, checked; G3-built-systems.md:497-500). DGM §3: archive and parent selection are "not modifiable by the agents" (G3:620-622)
- Lehman et al. 2018: organisms learned to recognise the test inputs. G3-built-systems.md:484-486
- OMNI-EPIC §3.6: a separate success check "is less susceptible to reward hacking, as it does not affect how the agent learn[s]". C5-open-endedness-selection.md:155-160
- Singh et al. 2025, Leaderboard Illusion: private variants were tested and the best one published. G3-built-systems.md:503-505
- Ficici 2004: every coevolutionary algorithm implements a "solution concept" (G3-built-systems.md:32-34). Ray 1991: the reaper and slicer decide (G3:513-515). Hughes et al. 2024: the loss "must be fixed in advance without any knowledge of the system S" (C5-open-endedness-selection.md:46-51)
- Anthropic glossary: "Even with temperature set to 0, the results will not be fully deterministic" (P4-text-predicting-text.md:408-411). Atil et al. 2024: "none of the LLMs consistently delivers repeatable accuracy" (P4:442-445). Chauvin et al.: logprobs "usually non-deterministic" (P4:446-448). OpenAI: "Determinism is not guaranteed" (P4:430-434)
- Fowler 2005: "the response to every external query needs to be remembered". C4-repository-substrate.md:128-132
- OpenAI logprobs cover "output tokens" only (P4:178-187). Anthropic has no log-probability parameter, found by absence (P4:169-175). Only 23% of OpenRouter endpoints return logprobs (P4:198-199). Hugging Face transformers returns the NLL of supplied text (P4:202-207)

Against:

- llama.cpp: local logits are "not guaranteed to be bit-for-bit identical for different batch sizes". P4-text-predicting-text.md:450-455
- Fowler 2005: replay assumes the processing code stays the same; "Clearly that's not going to be the case". C4-repository-substrate.md:133-136
- Schneider 1990: replicas agree only if "Each command is implemented by a deterministic program", which fails for an LLM call unless its output is read from the log. C4-repository-substrate.md:143-148
- OMNI-EPIC: the LLM generator may fall into "cyclic behavior". C5-open-endedness-selection.md:174-177

Split or open: No source has a meeting carried out by an agent confined to one unit's materials. In the sources the carrier is 'Reality', a center, a referee, an organizer or a master algorithm. Schaefer et al. needed a single synchronising master to keep one Markov chain (P3:710). PBT needs no central orchestrator (P3:260), and a local two-only comparison needs no global information (TCH05, P3:173).


## pairing (S2)

The draw rule is not neutral: who meets whom, and in what order, changes outcomes, and no source says which rule is best. In the sources, tag-gated interaction makes tag-defined groups transient, and a mark that grants access erodes the variety of marks. Meeting only the current units cycles more than also meeting a history. His gate is exactly an intersection graph by definition, but the known theorems on such graphs are asymptotic and do not cover 12 tags.


For:

- Hindersin–Traulsen 2015: structure effects hang on "seemingly minor details" of the update. X2-verification.md:132-142 (checked); G1-evolutionary-game-theory.md:595-600
- Traulsen, Claussen, Hauert 2005: microscopic update rules change macroscopic dynamics. P3-after-the-grade.md:237
- Agüera y Arcas 2024: "order matters" (M2-merging-full.md:720). Akiba et al. 2024: the order of source models affects results (M2-merging-full.md:828)
- Riolo, Cohen, Axelrod 2001: donation rate 73.6% with 3 pairings vs 2.1% with 1. G4-tags-and-signals.md:45-50
- EGTA survey: "as yet there is no definitive understanding of which MSS is the best". S2-simulation-two-levels.md:794-813
- Allen et al. 2017: no general closed form for which strategy wins on a graph. G1-evolutionary-game-theory.md:602-604
- Tag-gated groups are transient: Riolo, a mutant "establishes a new cluster" (X2-verification.md:351-359, checked). Traulsen–Nowak, the 'secret handshake' (G4:109-110). Crozier's paradox: "The use of the mark destroys the mark" (G4-tags-and-signals.md:258-261). Roberts–Sherratt [abstract] (G4:60-62)
- History: Digital Red Queen, "a 77% reduction in the total number of cycles" (X2-verification.md:318-323, checked). Bansal et al. 2017 (G3-built-systems.md:300-311). DGM archive (X2-verification.md:306-310)
- Frieze–Karoński §10.1: "two vertices i and j are adjacent ... if and only if S_i ∩ S_j ≠ ∅". C3-tag-graph.md:33-41

Against:

- AlphaGo Zero and TD-Gammon improved with nothing kept (G3, lane-read). SYNTHESIS.md:258-260
- MAP-Elites: score-biased parent choice "did not perform better" (preliminary). P3-after-the-grade.md:766
- Tarnita, Taubes, Nowak 2013 [abstract]: "Coming together can be creative by combining units with different properties." This sits in tension with a shared-tag gate. M2-merging-full.md:372
- AADFP 2006, Thm 16: a connected fixed graph can simulate the complete graph. This holds for a fixed agent graph, not a tag-dependent one. C2-pairwise-markov.md:125-138

Split or open: No source draws a pair conditioned on a third item's tags. Botryllus Fu/HC is a natural share-at-least-one gate, but its outcome is fusion (M2:538). C3's share-probability figures are derived arithmetic under random tag sets (C3:175-267, S4). Comparing similar units (FIRE PBT, P3:378) is in tension with combining different ones (Tarnita). C2 found no population-protocol theorem where admissible pairs are a relation on states (C2:732-734).


## rule (S2)

Nothing about the rule itself: no source states or tests a rule that gates motion on a change in tag configuration. Two measured sources bear on one reading of it, a filter that commits only tag-changing steps. Both suggest that acceptance gates set too strict stall change and that changes neutral to the measured property matter; one of them also finds that having no gate stagnates. In Markov-chain sources a meeting that changes nothing is an ordinary step (a self-loop), not a non-step.


For:

- Wolfram 2024: a mutation is accepted if the lifetime is "longer or equal", and keeping fitness-neutral mutations matters. X2-verification.md:436-442 (checked)
- Soros, Cheney, Stanley 2016: outcomes lie "between complete stagnation (both with extreme strictness or complete relaxation) and orderly divergence". C5-open-endedness-selection.md:200-210
- Levin 2023: many mutations become neutral and "pile up as hidden variation". G5-philosophy-and-thinkers.md:221-223
- Aspnes–Ruppert 2009, §1.2: "there is a null transition (q1, q2) → (q1, q2) if no others are specified" (C2-pairwise-markov.md:60-61). TCH05: no change with probability T0(i) (P3-after-the-grade.md:202)
- Rendell 2010: 53% of OBSERVE moves added nothing new. P3-after-the-grade.md:535

Against:

- Gates that worked: MAP-Elites discards non-improving offspring (P3:759); ShinkaEvolve rejects near-duplicates (C1:303-305); DGM admits only functional agents (C4:297-298)
- Soros et al.: removing the threshold entirely also stagnates. C5-open-endedness-selection.md:200-210

Split or open: Whether 'nothing moves' governs meetings, transfers or commits is his to say. Whether a content change with no tag change is 'neutral' in Wolfram's sense is unknown. Iqbal–Abbott: what counts as distinct "is part of the model" (Q2:206-209); here that means stating what counts as a change in tag configuration. The link from AADFP §8 (counting only state-changing interactions) appears only in a [mine] bullet (C2:565-567). Index signals (Penn–Számadó, G4:148-152): a tag computed from content can change only when content changes.


## other (S3)

Pairwise meetings under a random scheduler form a Markov chain on configurations. With arrivals it becomes time-inhomogeneous and driven from outside. No convergence theorem covers a continual unbounded stream of arriving units; the standard convergence theorems need a finite, irreducible, aperiodic chain. Few game-theoretic results exist for interactions that change the agents themselves.


For:

- Aspnes–Ruppert 2009, §1.10: "a population protocol can be modelled as a Markov chain in a straightforward way". C2-pairwise-markov.md:151-152
- AADFP 2006, §8, open question: interactions that "increase or decrease the population". C2-pairwise-markov.md:400-401
- Levin–Peres–Wilmer, Thm 4.9: convergence for a finite chain that is irreducible and aperiodic. C2-pairwise-markov.md:328-336
- Shreesha et al. 2025: "There is a dearth of results of game theory in scenarios where the actions of the agents feed back to change the nature, number, and composition of the agents themselves." M2-merging-full.md:951

Against:

- Lan–Hsu 2011: an older losing experience changes the effect of a new one, so behaviour depends on history beyond the present state. M2-merging-full.md:628
- arXiv 2403.12598 [abstract]: projecting a graph process onto counts "does not need to be Markovian". C3-tag-graph.md:127-129
- Hughes et al. 2024: two open-ended systems "could negatively interact to cause neither to be open-ended". C5-open-endedness-selection.md:89-92

Split or open: Agüera y Arcas 2024: pairwise interaction without mutation produced replicators about as often as with mutation (M2:742). That is a case of interaction as a source of novelty, in BFF programs. His Markov condition is on present contents, and contents can carry their own history, so history dependence is not ruled out.


## The spec's ten steps against the research

- Step 1: **mine_no_source (the arrival-tag condition); lane_gloss_only (parallel matchings commute)**. All six readers agree that no source draws a pair conditioned on a third item's tags (τ_e∧τ_f∧τ_x). C4 F9/F10 (C4:425-432) are the lane's [mine] lifting of Schneider §3, "Order can be relaxed for requests that commute" (C4:155-158, extraction-damaged). That holds for writes to disjoint folders once agent outputs are logged, not for LLM calls drawn again. The sources say only that the draw rule matters, not which rule to use: Hindersin–Traulsen (X2:132-142, checked), TCH05 (P3:237), Riolo's pairing count (G4:45-50), Agüera y Arcas's "order matters" (M2:720).
- Step 2: **source_imported_hypotheses_fail**. Code length equals log loss for any model and text (Delétang §1-2, P4:56-63; Grünwald §2.6.4, P1:183-188), and that identity holds. What is imported is treating an expression as a forecaster by conditioning ℳ on its folder. No source runs one document as context for another with an LLM: Delétang's in-context test stays within one 2048-byte sequence (P4:76-78, [mine]), and P4:137-141 says "no source I read runs it on document pairs". Only PMI-faithfulness snippets come near (P4:131-136). The determinism claim is weaker than stated: llama.cpp logits are "not guaranteed to be bit-for-bit identical" (P4:450-455). Hosted APIs do not return log-probabilities of supplied text (P4:169-187).
- Step 3: **split: 'each against x, never against the other' is source_suggested; the normalised clipped gain is a lane arrangement that a source result cuts against**. Several sources support grading each against the outcome alone: GR §2.1 (P1:44-46), Freund–Schapire §3 (P1:231-234), Vovk's prequential principle (P1:140-143), and Watson–Pollack (X2:330-334). The formula (L(x_j)−ℓ)/L(x_j) is P4's own arrangement (P4:137-141, [mine]). With the log score, S_ref = −L(x_j) and S_opt = 0, it has exactly GR's skill-score form (S_fcst − S_ref)/(S_opt − S_ref) (my algebra). GR §2.3 says such scores are "generally improper, even if the underlying scoring rule S is proper" (P1:100-106). Readers split: R1 said hypotheses fail, R3 lane_gloss_only, R6 source_suggested. I checked P1:100-106 and both sides stand. The clip has no source. The spec's claim that e's grade depends only on (c_e, x) is true, but 'proper' holds only for the raw log score.
- Step 4: **source_imported_hypotheses_fail (sources split)**. R6 judged this source_suggested from Pareto coevolution (G3:437-439), Ficici's non-monotonic best-average (G3:400-403) and Balduzzi (G3:88-93, 421-428). I checked those lines: all concern populations of learners and tests. C5 F5 states that lexicase Thm 3.4 concerns parent selection in a population, and that "cases with no differential performance exert no pressure" (C5:465-468). Plain lexicase does worse on continuous errors (C5:246-250). Sources that aggregate: GR §2.3 and §7.1 (P1:90-98), Grünwald §2.6.4 (P1:188-191), Mellers (P2:191-196). Rapoport et al.: wins and points reverse rankings (V2:792-800). The 'share of cases won' follows from LC19 Eq. 4 with distinct errors (C5:467), but that is a selection probability, not a transfer quantity.
- Step 5: **source_imported_hypotheses_fail**. This is Schlag 1996 Theorem 2 (P3:120), with rate bound 1/(ω−α) (P3:102). It assumes a stationary bandit, one observation per round, finite actions and whole-action switching, and the spec says these do not hold. In addition, Schlag §11 says that with two observations "dominant rules no longer exist" (P3:152), yet the spec makes m chunk comparisons per meeting. Theorem 1 constrains only the net flow between a pair (P3:98-100); transferring both ways chunk by chunk is the spec's own design. Against: the Fermi rule (P3:187), Malawski [secondary] (P3:155), and Laland on the "accuracy of appraisal" the rule needs (P3:473).
- Step 6: **mine_no_source**. Every reader found no source for choosing the crossing part by leave-one-out ablation (P3:984 gloss; C1:373; C5:433-434; M2:1274; H2:870). The sources cut against confident part-picking: Laland, on which trait caused success (P3:460); Mitchell, Holland, Forrest, "requires knowing a priori" (M2:865); San Millan–MacLean, host dependence and "highly expressed genes are less likely to be transferred" (P3:923, 950); Suarez-Gonzalez, outbreeding depression (M2:519). The nearest are Kolchinsky–Wolpert's scrambling test (abstract, G2:247) and EvoPrompt's "only the different parts" (C1:241-250). 'Giver keeps its copy' has sources (P3:718, 834).
- Step 7: **source_imported_hypotheses_fail (integration); source_suggested (confining the agent away from the scorer)**. LLM recombination of unlabelled material exists (LMX, C1:78-81; FunSearch, C1:128-133; Promptbreeder, C1:219-221), but every case makes new children in a culled population, and none has a persisting receiver. DGM: an agent that could reach the checker hacked it (X2:298-303; G3:497-500), so confinement is source-suggested with closely matching hypotheses. Stripping identifiers does not remove origin: Panickssery (P4:385-394), Cilibrasi §5.3 (P4:110-113), LMX order effect (C1:86-87). Other cautions: Derex, an inherited theory narrows exploration (P3:571); Gurkan, cycling (C1:316-327, different hypotheses); Sperber via SEP, reconstruction biased toward 'attractors' (G5:469-473).
- Step 8: **source_suggested (weak, by analogy)**. Index signals are reliable "not because of their cost" but because of a causal tie between mark and property (Penn–Számadó via G4:148-152; Deacon, G4:397-399). A tag computed from content, τ(c), is produced from the content by construction, so that hypothesis plausibly holds. But τ is undefined, and no source recomputes labels from content after an encounter; contest sources change a number instead (DD07, M2:675). C4 F1 is the lane's [mine]. The G4 gloss: marks of this kind are "fundamental and untested", not kept by contest (G4:692-705).
- Step 9: **source_suggested**. Event sourcing applies to version control (Fowler, C4:117-124), along with git object, commit and compare-and-swap mechanics (C4:47-73). "the response to every external query needs to be remembered" (C4:128-132) supplies what Schneider's determinism hypothesis requires (C4:143-148). Fowler's own caveat: the processing code will not stay the same (C4:133-136). On committing a step that changes content but no tag, the sources are adjacent only: Wolfram on neutral steps (X2:436-442) and Soros on threshold strictness (C5:200-210).
- Step 10: **source_suggested (keep every unit; new units as the outside source of variety); source_imported_hypotheses_fail (the spec's 'no absorption' citation)**. I checked C2:422-434 and C2:709-712. Doty–Eftekhari Obs. 3.3 concerns dynamic size counting with agents entering in a fixed state: it shows a counting protocol can hold a correct count forever when agents only arrive. It does not show that content dynamics escape absorption. Sources that do bear on the step: the replicator is non-innovative (G1:202-203); the noisy voter model (C2:284-287); Schaefer et al. Thm 1, strictly positive mixing (P3:727-732); Laland's information producers (P3:434); DGM with no archive makes "very little progress" (X2:306-310); POET (G3:653-655). All assume finite or fixed spaces. No source uses an item as a target and then admits it as a unit.

## Strongest overall (synthesizer)

Grading, at S1. If each expression is graded through a pinned language model, two Gneiting–Raftery results apply:

1. The raw conditional code length L(x_j|c_e) is a strictly proper log score. The model conditioned on the content is the forecaster: it quotes a distribution over token strings. Sources: GR §3 and §4.1 (P1:69-70); Delétang §1 (P4:56-63); Bernardo via GR §4.1, \"every proper local scoring rule is equivalent to the logarithmic score\" (P1:76-79).
2. The spec's normalised gain (L(x_j)−ℓ)/L(x_j) is, by my algebra (S_ref = −L(x_j), S_opt = 0), exactly GR's skill-score form (8). GR §2.3 says such scores \"are generally improper, even if the underlying scoring rule S is proper\" (P1:100-106).

The theorems' hypotheses hold for the model-conditioned forecaster. Two things are constructed or open: treating an expression as that forecaster (P4:137-141, [mine]), and whether propriety matters when nothing quotes strategically.

The broadest convergence, at S2, is on change. Copying from the better-scoring unit with no inflow of new variation ends absorbed in sameness: voter and Moran models (C2:268-287; G1:420-421), the replicator (G1:202-203), Schlag §9 (P3:138), PBT §4.4 (P3:322-328), Axelrod–Hamilton (V2:766-783). Only a strictly positive inflow prevents it (Schaefer et al. Thm 1, P3:727-732).

## First in order with a real suggestion (synthesizer)

Target, at S2. Predict something whose answer does not exist, or is not known, when the predictors are fixed, and grade on each target once: the next item of a stream, a fresh holdout, or a future event. Reusing it with feedback leaks it.

- For: ForecastBench Abstract (P4:268-270); Lazaridou §1 and §2.2 (P4:308-317); Autocast §1 (P4:232-237); LiveBench §1 and §2.7 (P2:89-95); Dwork §5 (P2:83-85); Grünwald §2.9.3 (P1:204-206); Vovk 2009 §1 (P1:136-138).
- Against reuse: Blum–Hardt Thm 5.1 (P2:52-58).
- Condition, from several independent sources: the target must not be shaped by the predictors. Perdomo et al. (P1:401-420), Brassard–Broadbent–Tapp §1.3 (Q2:696), Brunner–Linden (Q2:652), Campbell §4.3 (S2:230-232).

No source says the target should be an arriving expression.

## Verification


### V1-skill-score-improper: refuted = False; holds here: partly

Primary source: https://sites.stat.washington.edu/raftery/Research/PDF/Gneiting2007jasa.pdf (journal, §2.3 "Skill Scores", p. 362, eq. (8)); cross-checked against https://stat.uw.edu/sites/default/files/files/reports/2004/tr463R.pdf (TR 463R, §2.3, eq. (7))

Exact hypotheses: GR §2.3 (journal). Setting: scores are aggregated, and forecast procedures are ranked by the average score S_n = (1/n) Σ_{i=1..n} S(P_i, x_i) over a fixed set of forecast situations. The skill score is offered to deal with comparing different sets of situations, where intrinsic predictability differs: S^skill_n = (S^fcst_n − S^ref_n) / (S^opt_n − S^ref_n), eq. (8). In words: S^fcst_n is the forecaster's score, S^opt_n is the score of a hypothetical ideal or optimal forecast, and S^ref_n is the score of a reference strategy. The ideal forecast is "typically understood as a point measure" on what happens. The reference is typically climatological (an estimate of the marginal distribution). Then comes the quoted sentence, word for word in the journal with "(8)" (the TR has "(7)"). GR give no proof and no example of their own. Their support is a citation: Murphy (1973) studied hedging under the Brier skill score for a two-outcome event and showed it is asymptotically proper as the number of independent forecasts grows. Next sentence, which the note leaves out: "Similar arguments may apply to skill scores based on other proper scoring rules." Then GR say Mason's (2004) claim that the Brier skill score is proper is generally incorrect. Propriety itself (abstract): the forecaster maximises expected score under F by issuing F.

Surviving claim: Before clipping, the spec's per-chunk gain g_{e,j} = (L(x_j) − ℓ_{e,j})/L(x_j) has exactly GR's form (8), applied to one chunk at a time (n = 1). Take S = log score in bits, S_fcst = −ℓ_{e,j}, S_ref = −L(x_j) (the pinned model with empty context, a non-climatological reference, which (8) allows), and S_opt = 0 (the score of a point mass on what happened, matching GR's ideal). The spec's stated purpose, making scores comparable across chunks of different predictability, is GR's stated reason for skill scores. GR §2.3 assert, without proof or example of their own, that such skill scores are "generally improper" even when S is proper. Their only support is Murphy (1973) on the Brier skill score, which is asymptotically proper over many independent forecasts. They hedge that similar arguments "may apply" to other proper rules. GR do not discuss a log-score skill score.

My own algebra (not GR): per outcome, the expected log skill under belief Q is 1 + E_Q[log P(x)/L0(x)]. This is maximised at P ∝ Q/L0, which differs from Q unless the reference code length L0 is constant across outcomes. Numeric check: Q = (0.5, 0.5) and reference (0.9, 0.1) give a best report of P ≈ (0.956, 0.044). With a −1 clip it is still improper in this example. Because the spec forms no aggregate, the asymptotic route GR mention is not available.

How far this bears on the spec: (a) the expressions do not choose what they report; the pinned model computes it from their content, so the incentive works only through how content changes over steps. (b) On chunk j both expressions share the denominator L(x_j), and clipping is monotone, so the sign of Δ_j is set by the proper log-score difference ℓ_{e,j} − ℓ_{f,j}. The impropriety enters only the size of Δ_j (the transfer probability Δ_j/2) and how chunks are weighted against each other; chunks with small L(x_j) count more. (c) The lower clip at −1 is outside form (8). The upper clip never binds, because ℓ ≥ 0.

Contradicted or qualified by: Nothing contradicts it. Two related points: (1) P1-scoring-predictions.md:460-461, in Part I with no [mine] mark, says depending on a reference "is exactly where propriety is lost (GR §2.3)". GR do not say where propriety is lost; that mechanism is the lane writer's addition. (2) P4-text-predicting-text.md:136-140 [mine] reads the same ratio (L(y) − L(y|x))/L(y) as "1 − NCD-style ratio" and says no source runs it on document pairs. That is a different gloss and fits with this one.


### V2-bernardo-local-log: refuted = True; holds here: partly

Primary source: https://sites.stat.washington.edu/raftery/Research/PDF/Gneiting2007jasa.pdf (GR journal, §2.1 eq. (2), §2.3 eq. (8), §4.1) ; https://stat.uw.edu/sites/default/files/files/reports/2004/tr463R.pdf (GR TR 463R) ; https://www.uv.es/~bernardo/1979AS.pdf (Bernardo 1979, Ann. Statist. 7:686-690, author copy: §3 Def. 2, §4 Def. 3 and Theorem 2)

Exact hypotheses: Bernardo 1979, Theorem 2 (p. 689): if u is a "smooth, proper, local utility function and p†(.) is a density in L₂", then u{p†(.), ψ} = A log p†(ψ) + B(ψ) for some constant A and some function B. His Definition 2 makes "proper" strict: for every density, the expected utility is maximised over the whole decision space D = {all densities p ≥ 0 with ∫p = 1} only by reporting that density. Definition 3 makes "local" mean u{p†(.), ψ} = u{p†(ψ), ψ}. Smoothness is left informal: smooth enough for a calculus-of-variations argument, with Jeffreys & Jeffreys 1972 ch. 10 cited for the exact conditions. The setting is densities relative to a measure μ, with the version of the density fixed as the limit over spheres S_ρ. For the discrete case Bernardo credits Good 1952 (the binomial case), McCarthy 1956, and Aczél–Pfanzagl 1966; I did not read those three.

GR journal §2.1 eq. (2): S*(P,ω) = cS(P,ω) + h(ω), with c > 0 a constant and h a P-integrable function. S and S* are then called "equivalent", and "strongly equivalent" if c = 1. GR §4.1 sums up Bernardo's conditions as "regularity conditions". The TR version of the same sentence uses a different form: a·log p(ω) + f(ω) for some constant a ≥ 0 and some function f. So the TR allows a = 0, and the journal says c > 0.

Surviving claim: Bernardo's conditions are: a smooth rule, strictly proper over all densities on the outcome space, local, with quoted densities in L₂. GR summarises these as "regularity conditions". Under them, every proper local scoring rule is A·log p(ω) + B(ω) with A a constant. In GR's terms it is equivalent to the log score under (2): c > 0 is a constant and h depends on the outcome only.

For the chunk grade this means the proper local grades are exactly the family −c·ℓ_{e,j} + h(x_j), with c > 0 fixed. Raw conditional code length is one member of that family, not the only one. The code-length saving L(x_j) − ℓ_{e,j} is also a member (take h = L(x_j), provided it is integrable).

The spec's gain is (L(x_j) − ℓ_{e,j})/L(x_j) = 1 + log₂P_e(x_j)/L(x_j). Its multiplier 1/L(x_j) changes with the outcome, so the gain is not in that family. The clip at −1 is a further departure. The gain is exactly a one-case skill score of GR's form (8): log score, the empty-context model as the reference, and the point mass at the outcome as the optimum (my algebra). GR §2.3 states that skill scores of that form are generally improper even when the underlying rule is proper.

Applying any of this to ℳ(·|c_e) needs two further assumptions. First, the quoted object must be a normalised distribution over the chunk outcomes. That holds only if the end of the chunk is scored or the chunk length is taken as given. Second, propriety must be meant relative to all distributions, not only the ones ℳ can produce from some content.

Contradicted or qualified by: No lane note contradicts the main point. The word "unique" is contradicted by the source's own meaning of "equivalent": GR eq. (2) (journal §2.1, glossed in P1-scoring-predictions.md:79) allows any constant c > 0 and any function h of the outcome alone. Two notes support or bear on the rest of the claim. P1-scoring-predictions.md:100-106 (GR §2.3) says skill scores are generally improper. P4-text-predicting-text.md:137-141 says the ratio (L(y) − L(y|x))/L(y) is the lane writer's own arrangement and that no source read runs it.


### V3-fresh-target: refuted = False; holds here: partly

Primary source: https://arxiv.org/abs/1506.02629 (v2, 25 Sep 2015; checked against the arXiv TeX source, files experiment-info-reuse.tex, main-info-reuse.tex and intro-info-reuse.tex)

Exact hypotheses: The sentence (§5 Experiments, "Discussion of the results", the paragraph's last sentence) in full: "More importantly, the reusable holdout gives the analyst a general and principled method to perform multiple validation steps where previously the only known safe approach was to collect a fresh holdout set each time a function depends on the outcomes of previous validations." The note quotes only the clause after "where". Abstract: "Reusing a holdout set adaptively multiple times can easily lead to overfitting to the holdout set itself. We give an algorithm that enables the validation of a large number of adaptively chosen hypotheses, while provably avoiding overfitting." Why a fresh holdout is safe (§1): "Because the predictor is independent of the holdout dataset, such an estimate is a valid estimate of the true prediction accuracy". When adaptivity breaks it (§1): "such static approaches do not apply if the estimates or hypotheses tested on the holdout are chosen adaptively: that is, if the choice of hypotheses depends on previous analyses performed on the dataset." The setting (§1.2): a fixed dataset S=(x_1,...,x_n) "drawn from some distribution D", and procedures "known to generalize when executed on a fresh dataset sampled independently from a distribution D". The guarantees for the reusable holdout (§1.1.1) are "for datasets consisting of i.i.d. samples", and they scale with n.

Surviving claim: Dwork et al. (§5) report that before their reusable holdout, "the only known safe approach was to collect a fresh holdout set each time a function depends on the outcomes of previous validations". Their Abstract says that reusing a holdout adaptively "can easily lead to overfitting to the holdout set itself". The safety rests on independence: a predictor independent of a freshly sampled i.i.d. holdout gives "a valid estimate of the true prediction accuracy" (§1). The paper's own proposal is not fresh-each-time. It is a mechanism (Thresholdout, SparseValidate) that allows safe adaptive reuse by releasing very little information, within a budget, for i.i.d. samples. For the target question, the portable part is narrow: a target that is drawn independently of the predictors and scored before they have adapted to it raises no adaptive-overfitting problem. Several other sources point the same way for different reasons, all cited at the stated lines: ForecastBench (questions "that have no known answer at the time of submission") and Lazaridou et al. (future data "circumvents test data contamination") because of contamination, and Grünwald §2.9.3 ("each outcome is predicted exactly once") because of prequential design.

Contradicted or qualified by: No lane note contradicts the claim. Several qualify it. (1) The same source, in the same note at P2-unknown-target-and-goal.md:62-73, gives Thresholdout. That is adaptive reuse with limited feedback (one bit, a noisy threshold, a budget), and it provably avoids overfitting for i.i.d. samples. So the claim's unconditional "reusing it adaptively with feedback leaks it" goes beyond the source, which says standard reuse "can easily lead to overfitting". (2) P2-unknown-target-and-goal.md:367 (a [mine] table row) says of "Fresh questions on a schedule": "Nothing proven", and that it fails when "similar material already seen". P2:456-458 (a [mine] option 2, "A fresh target each time") lists as a failure "no guarantee the new target is unlike old ones". (3) P1-scoring-predictions.md:402-412 (Perdomo et al., "Performative Prediction") says "When predictions support decisions they may influence the outcome they aim to predict". That is the case where a target depends on the predictors, which Dwork et al. do not cover. (4) P4-text-predicting-text.md:286-290 (Paleka et al., [partial]) on "logical leakage" and piggybacking shows that a target can leak without any reuse.

