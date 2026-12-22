# Lane: conceptual — notes (2026-11-25)

Question: what makes a concept good BEFORE it is formal, and how can that be judged by a standard
and a check rather than by taste? Entry tag "idea"; labels so far thought-experiment, reasoning,
examples.

## 1. Answer

1. Judge structure, not promise. Before execution, even experts barely agree on how good an idea is: 56% balanced agreement, where chance is 50% (Si et al. 2024). The best LLM judge got 53%. Scores given before execution did not predict scores after it, and for LLM ideas the "excitement" score was negatively correlated (Si et al. 2025). So a conceptual tag should certify that a *checkable artifact exists and survived a named attack*. It should never certify that the idea is promising.
2. Tags are yes/no against a written checklist. Graded or comparative standing (Elo, "how promising") is a *reading* that belongs to contention between expressions. It never gates entry.
3. The awarder must not be the authoring dyad. Self-preference, sycophancy and the consultancy result all point that way: a single persuasive advocate *lowers* judge accuracy. Award by a rival dyad (a different human or model family) arguing against the claim. The tag is valid only when every claim in the argument cites something a machine can check (canon lines, Will's verbatim words, computed example outputs). Debate works under that condition (Khan et al. 2024).
4. "idea" means: a stated claim, the problem it addresses, what it says beyond the current model (Lakatos's "excess content"), a stated defeater (what would kill it), and a deduplication check against existing expressions.
5. "thought-experiment" means a Norton-style reconstruction (setup, varied factor, premises, conclusion, hidden-assumption audit) plus one recorded counter-thought-experiment attempt.
6. "reasoning" means Carnap's explication criteria, minus fruitfulness (which cannot be checked yet): similarity to the explicandum (canon / Will's words), exactness, a warrant for every step, simplicity.
7. "examples" means the smallest worked case, a boundary or degenerate case, and a counterexample search with its search space and result recorded. When a counterexample is excluded, the log must say how: monster-barring (redefining the concept to exclude it) or lemma-incorporation (adding the hidden assumption to the claim).
8. Add at most two labels: `rival` (a recorded contest against a named alternative) and `lineage` (what the idea descends from, plus a prior-art/novelty check).
9. The counter-case (early scoring kills novel ideas) is real. The "any order" rule answers it only if no conceptual tag is a prerequisite for anything and a missing tag is never grounds for death.

## 2. Findings

### F1. Pre-execution idea quality is close to unjudgeable; structure is not
- Si, Yang, Hashimoto, "Can LLMs Generate Novel Research Ideas? A Large-Scale Human Study with 100+ NLP Researchers", 2024, arXiv:2409.04109 (ICLR 2025). [read: abstract + results sections via HTML]
  - Human reviewers of ideas agreed 56.1% (balanced accuracy, top vs bottom quartile; chance is 50%). NeurIPS 2021 reviewers agreed 66.0% and ICLR 2024 reviewers 71.9%. The authors attribute the gap to judging "without seeing the actual experiment results".
  - LLM judges did worse than humans: Claude-3.5 pairwise 53.3%, GPT-4o direct 50.0%, the "AI Scientist" reviewer 43.3%. The authors caution against LLM-as-judge for ideas.
  - LLM ideas were rated *more novel* (p<0.05), slightly less feasible.
  - Duplication: of 4,000 generated seed ideas per topic, only about 200 were unique (cosine 0.8), and the count plateaued. **Implication: an "idea" tag needs a dedup check.**
- Si, Hashimoto, Yang, "The Ideation-Execution Gap: Execution Outcomes of LLM-Generated versus Human Research Ideas", 2025, arXiv:2506.20803. [read: abstract + results via HTML]
  - 43 experts each spent 100+ h executing randomly assigned ideas.
  - After execution, LLM-idea scores fell by about 1.0 (novelty), 1.8 (excitement) and 1.9 (effectiveness) on a 10-point scale. Human-idea scores stayed roughly flat. The ranking flipped. The idea-level differences after execution were underpowered.
  - Scores given at ideation correlated weakly with scores after execution. For AI ideas, "excitement" correlated *negatively* (r = −0.32).
  - **Implication: tags that score promise or excitement before execution reward the wrong thing.**

### F2. Who awards: debate with verifiable evidence works; a lone advocate does not
- Irving, Christiano, Amodei, "AI safety via debate", 2018, arXiv:1805.00899. [abstract] With optimal play and a polynomial-time judge, debate can decide PSPACE questions; direct judging reaches only NP. The theoretical case for adversarial award over direct judgment.
- Khan et al., "Debating with More Persuasive LLMs Leads to More Truthful Answers", 2024, arXiv:2402.06782 (ICML 2024 best paper). [read: method/results/limitations via HTML]
  - Non-expert judges: humans 88% with debate, 78% with consultancy (one advocate), 60% naive. LLM judges: 76% / 54% / 48%.
  - Optimizing debaters for persuasiveness *raised* judge accuracy in debate. In consultancy, more persuasive consultants *lowered* it.
  - The mechanism is verified quotes. Without verifiable evidence, the authors warn, an incorrect debater can build a "convincing but unfalsifiable narrative".
  - Limitations: the task is reading comprehension with ground truth; transfer to open-ended reasoning is unknown; LLM judges are overconfident.
  - **Implication: a human–LLM dyad grading its own idea is a consultancy, the weak protocol. A rival dyad with citable evidence (canon lines, verbatim rulings, computed outputs) is the strong one.**
- Smit et al., "Should we be going MAD? A Look at Multi-Agent Debate Strategies for LLMs", 2023, arXiv:2311.17371. [abstract] Multi-agent debate does not reliably beat self-consistency or ensembling, and it is hyperparameter-sensitive. **Debate among copies of the same model is not an independent check.**
- Zheng et al., "Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena", 2023, arXiv:2306.05685 (NeurIPS D&B). [abstract] LLM judges agree with humans about 80% on chat preference, but show position, verbosity and self-enhancement biases.
- Panickssery, Bowman, Feng, "LLM Evaluators Recognize and Favor Their Own Generations", 2024, arXiv:2404.13076. [abstract] Self-preference bias grows linearly with self-recognition ability. **The authoring model must not award its own tag.**
- Sharma et al., "Towards Understanding Sycophancy in Language Models", 2023, arXiv:2310.13548 (ICLR 2024). [abstract] Humans and preference models prefer convincing sycophantic answers over correct ones a non-trivial fraction of the time. **Inside a dyad, the LLM leans toward the human's view, so dyad self-certification is biased toward the author.**
- Gottweis et al. (Google), "Towards an AI co-scientist" / "Accelerating scientific discovery with Co-Scientist", 2025, arXiv:2502.18864. [read: system section via HTML v1]
  - Elo tournament (start 1200) of pairwise multi-turn "scientific debates". The Reflection agent runs graded review types: initial, full (literature-grounded), deep verification (decompose into assumptions and check each), observation review, simulation review.
  - Scientists can enter their own hypotheses into the tournament.
  - The authors state that Elo is auto-evaluated, not ground truth, and may diverge from scientists' standards. On GPQA, the top-Elo answer had 78.4% accuracy.
  - **Implication: the tournament is a model for *contention among expressions*, and its reviewer types are a good template for tag checks. It is not a ground-truth gate.**
- Gu et al., "A Survey on LLM-as-a-Judge", 2024, arXiv:2411.15594. [abstract] Reliability needs careful design and standardization.

### F3. Philosophy of science: which pre-formal criteria are operational
- Lakatos, *Methodology of Scientific Research Programmes* (1978) and *Proofs and Refutations* (1976). [read: SEP "Imre Lakatos" entry; primary texts from memory]
  - Theoretically progressive: excess empirical content, i.e. it predicts a novel fact. **Operational**: "does the idea state a consequence the current model does not?"
  - Empirically progressive: some of that content is corroborated. **Not available at the conceptual stage; belongs to formal/lab.**
  - Degenerating shift: ad hoc patching, or solving only self-created problems. **Operational as a history check**: did the expression change its claim to absorb a counterexample without adding new content?
  - *Proofs and Refutations*: monster-barring, exception-barring, lemma-incorporation, proof-generated concepts, concept-stretching. **Directly usable as a log vocabulary for the examples tag.**
  - The SEP notes the methodology was embarrassed by the case of the IQ "environmentalist" programme. Lakatos's student Urbach had judged it degenerating; the Flynn effect later vindicated it. Lakatos also offers no "instant rationality". **So degeneration is a reading, never a death sentence.**
- Kuhn, "Objectivity, Value Judgment, and Theory Choice" (1977). [memory] Five values: accuracy, consistency, scope, simplicity, fruitfulness. They are shared but weighted differently by different scientists, so theory choice is not an algorithm. Only *consistency* (internal, and with canon) is checkable at award time. The others are comparative, i.e. contention.
- Laudan, *Progress and Its Problems* (1977). [memory] Appraisal is problem-solving effectiveness: empirical problems solved, minus anomalies and conceptual problems generated. **Operational part**: list the problems the idea claims to solve and the conceptual problems it creates (conflicts with canon). The weighting is not operational.
- Campbell, "Blind variation and selective retention in creative thought…" (1960), and Popper, *Objective Knowledge* (1972). [memory] Variation must not be screened for foresight. Selection happens afterward, against the environment. **Supports: germs are cheap and untagged, and selection operates in contention, not at entry.**
- Hull, *Science as a Process* (1988). [memory] Conceptual lineages are replicators, credit (citation) drives the system, and lineage is tracked through descent, not similarity. **Supports a `lineage` label.**
- Carnap, *Logical Foundations of Probability* (1950) §§2-3. [read: SEP "Carnap" methodology supplement]
  - The explicatum should be similar to the explicandum (intended uses preserved; extension may differ), exact, fruitful, and simple (simplicity applies last). Each criterion is a matter of degree.
  - Strawson's objection: explication "changes the subject". **This is exactly what the similarity check against canon/Will's words guards against.**

### F4. Thought experiments: what makes them legitimate vs misleading
- SEP "Thought Experiments" (Brown & Fehige, current rev.). [read: first ~100k chars]
  - Norton's position: every thought experiment is an argument, the imagery is "strictly redundant", and the reconstruction can be checked.
  - Brown's Platonism: some thought experiments (Galileo's falling bodies) give a priori insight. Critics say this offers no criteria for telling good thought experiments from bad.
  - Nersessian: thought experiments are mental-model simulation, and the narrative is a "user manual" for building the model.
  - Gendler (1998): indispensability; her critique of Parfit's splitting cases.
  - Failure modes: hidden assumptions (Lucretius's spear presupposes a bounded space; a finite-but-unbounded topology defeats it); underdescription (Wilkes); intuition pumps that exploit folk concepts (Dennett); idealization errors (the relativistic "rotation" vs contraction picture); counter-thought-experiments (Mach vs Newton's bucket); demographic variance in intuitions.
  - Checkable structures: Sorensen's necessity- and possibility-refuters, judged on familiarity, specificity and simplicity; Brown's destructive subtypes (internal contradiction, conflict with other beliefs, undermined premise, counter-thought-experiment); the "detail principle" (more relevant detail is better).
  - **Synthesis**: a thought-experiment tag can require (a) an explicit setup, (b) the single varied factor, (c) the claimed conclusion and its type (refutes necessity, refutes possibility, constructive), (d) the reconstruction as premises plus inference, (e) an audit of hidden assumptions, especially topology and idealization, (f) one recorded counter-thought-experiment attempt.
- Stuart (2017, 2021) on imagination and understanding. [memory; SEP cites only] He argues thought experiments can yield *understanding* even when the argument adds no new knowledge. That is a reason not to require novelty of the conclusion.

### F5. Examples and counterexamples in mathematical practice
- Tao, "There's more to mathematics than rigour and proofs", blog/career-advice page. [read]
  - Three stages: pre-rigorous, rigorous, post-rigorous. The point of rigour is to destroy *bad* intuition, not all intuition. Ideally every heuristic suggests a rigorous counterpart, and the reverse.
  - Pre-rigorous errors are hard to fix even once they are pointed out.
  - **Implication: the conceptual area is legitimately pre- or post-rigorous, but each heuristic should name its intended rigorous counterpart (a pointer to formal).**
- Pólya, *How to Solve It* (1945); *Mathematics and Plausible Reasoning* (1954). [memory] Specialize, generalize, analogize; check the extreme or degenerate case; verifying a consequence raises plausibility. **This is the basis for "smallest case + boundary case".**
- Thurston, "On proof and progress in mathematics", Bull. AMS 30 (1994). [memory] Progress is human understanding, communicated through many channels, so formal proof is not the whole of it. **Supports conceptual tags as legitimate status, not just pre-formal waiting.**
- Lakatos, *Proofs and Refutations*: the polyhedron case. Each counterexample is either barred, absorbed as a lemma, or used to stretch the concept. [memory + SEP]

### F6. Counter-case evidence (see section 3)
- Wang, Veugelers, Stephan, "Bias against novelty in science: A cautionary tale for users of bibliometric indicators", Research Policy 46 (2017); NBER w22180. [abstract via OpenAlex]
  - Highly novel papers are more likely to end up in the top 1% by citations in the long run, but carry higher variance and get recognized in "foreign" fields. Per the paper [memory], they also get delayed recognition and appear in lower-impact journals.
- Boudreau, Guinan, Lakhani, Riedl, "Looking Across and Looking Beyond the Knowledge Frontier: Intellectual Distance, Novelty, and Resource Allocation in Science", Management Science 62(10) (2016). [memory; abstract not retrievable] In a randomized grant evaluation, evaluators systematically scored more novel proposals lower.
- Lehman & Stanley, "Abandoning Objectives: Evolution Through the Search for Novelty Alone", Evolutionary Computation 19(2) (2011). [abstract] Objective functions deceive and can misdirect search toward dead ends; searching for novelty alone can outperform. Stanley & Lehman, *Why Greatness Cannot Be Planned* (2015). [memory] The stepping-stones argument.
- Si et al. 2025 (F1) also belongs here: pre-execution scoring is unreliable.

## 3. Counter-case

**Strongest argument.** Early scoring of conceptual work systematically penalizes the most valuable ideas:
- Grant reviewers mark down novelty (Boudreau et al. 2016).
- Novel papers pay off in the long run but look worse early (Wang et al. 2017).
- Objective-driven selection deceives search (Lehman & Stanley 2011).
- Pre-execution "excitement" scores anti-correlate with execution outcomes for AI ideas (Si et al. 2025).

So *any* gate at the conceptual stage risks killing stepping stones. Lakatos's own methodology misjudged the IQ "environmentalist" programme as degenerating; the Flynn effect later vindicated it.

**Does it stand?** It stands against *promise-scoring tags* and against *tag-count-based death*. It does not stand against the design, provided three things hold:
1. Conceptual tags certify presence of structure (a claim stated, a defeater named, a reconstruction written, cases computed), which says nothing about promise. Structure checks are not novelty-penalizing. A wildly novel idea can earn all four as easily as a conventional one.
2. "Collect tags in any order" means no conceptual tag is prerequisite to any formal tag. An expression can go straight to lab or Lean.
3. Lack of tags is never a cause of death. Death should come only from losing an explicit contest (a case in `system/`), and even then it is a counterfactual, not an erasure.

**Residual risk that does stand.** The ONE rule (nothing moves without a tag changing) creates pressure to manufacture tags. If the cheapest tag is "idea", expect many shallow idea-tags, the analogue of Si et al.'s 200-unique-out-of-4,000. Mitigation: the dedup check inside the "idea" standard.

## 4. Implement candidates (2+ independent precedents, no standing counter-case)

1. **Tags are awarded by a non-authoring party, with checkable evidence.**
   - Chains from: "No single person gates what becomes established" + "agent = human–LLM dyad".
   - Precedents: Khan 2024 (debate with verified quotes beats consultancy); Panickssery 2024 (self-preference); Sharma 2023 (sycophancy inside the pair); Irving 2018 (theory).
   - What follows: the authoring dyad *claims* a tag. A rival dyad, using a different model family where possible, attempts to defeat it. Every assertion must cite a verifiable anchor: canon line, verbatim word, file plus computed output. Same-model multi-agent debate does not count as independent (Smit 2023).
2. **Tags are yes/no on a written checklist; graded standing lives in contention, not tags.**
   - Chains from: "tags are a reading, less than full state" + "nothing is ever finally safe".
   - Precedents: Si 2024 (graded idea scores near chance); Si 2025 (graded scores mispredict); Kuhn 1977 (values not algorithmic); co-scientist (Elo kept as a ranking proxy, explicitly not ground truth).
   - What follows: tag = boolean plus a pointer to the evidence. An optional Elo-like standing per expression comes from pairwise contests and is never used to award or revoke a tag.
3. **"idea" includes a dedup check and a defeater.**
   - Chains from: "the next agent to arrive must know it exists" + "expressions conflict".
   - Precedents: Si 2024 (95% duplication in generation); Lakatos (excess content); Popper (a stated refuter).
   - What follows: before award, search existing expressions and prior-art for the same claim. If one is found, link it as lineage or merge. The defeater line is what a later contest attacks.
4. **The examples tag logs counterexample handling in Lakatos's vocabulary.**
   - Chains from: "expressions evolve by accruing tags" + "possibility-space: probability zero ≠ impossible".
   - Precedents: Lakatos, *Proofs and Refutations*; Pólya (degenerate cases); SEP (counter-thought-experiments).
   - What follows: record every counterexample attempt with its search space and its outcome:
     - none found in search space S. This is not "impossible"; S is the declared space.
     - barred as a monster
     - lemma incorporated
     - concept stretched
   - Barring without a stated reason is a degenerating sign, visible to the next agent.

## 5. Forks

- **F-A: Does "idea" require a named rival alternative, or only a defeater?**
  - Option 1, defeater only: cheaper; respects BVSR blind variation.
  - Option 2, a rival as well: Kuhn and Lakatos say appraisal is comparative, and co-scientist's ranking needs pairs.
  - Flip condition: if early expressions are mostly duplicates or unfalsifiable, require the rival. If good germs stall at the gate, keep defeater only and make `rival` its own label.
- **F-B: Is "fruitfulness" (Carnap/Kuhn) ever a conceptual tag?**
  - Option 1: never. It is forward-looking, so it shows up as *other* expressions descending from this one (a lineage count), i.e. a reading computed later.
  - Option 2: a retrospective tag awarded once ≥k descendants or formal tags cite it.
  - Flip condition: whether Will wants credit (Hull) visible as a tag or as a reading.
- **F-C: Should the rival dyad include a human?**
  - Khan shows human judges beat LLM judges: 88% vs 76%.
  - Si shows that for ideas, humans barely beat chance either.
  - Not settled. Pilot by measuring agreement between an LLM-only rival and a human-in-the-loop rival on the same claims.

## 6. Tag standards (candidate criterion + check + awarder)

| Tag | Criterion (yes iff all hold) | Check that awards it | Awarder |
|---|---|---|---|
| **idea** | (1) Claim stated in ≤3 sentences, terms either from canon or newly defined. (2) The problem it addresses. (3) Excess content: at least one consequence the current model does not already state. (4) A defeater: what observation, proof or case would kill it. (5) Dedup: no existing expression or prior-art item makes the same claim, or the match is linked as lineage. | A fresh reader restates the claim and the defeater from the text alone, and their restatement matches the author's. A dedup search is logged (query + hits). | Any non-authoring dyad. |
| **thought-experiment** | (1) Explicit setup. (2) The single varied factor. (3) The conclusion and its type: refutes necessity, refutes possibility, or constructive. (4) Reconstruction as numbered premises plus inference, after Norton. (5) Hidden-assumption audit, minimum topology/boundary, idealization, and folk-concept checks. (6) One recorded counter-thought-experiment attempt, after Mach and Dennett. | The rival dyad tries to show that a premise is false or not in canon, that the inference is invalid, or that a counter-thought-experiment reverses the conclusion. Tag awarded if the reconstruction stands. Any successful counter is recorded and the claim is revised, not hidden. | Rival dyad (different model family preferred). |
| **reasoning** | Carnap explication, minus fruitfulness. (1) Similarity: each key term mapped to its explicandum in canon or Will's verbatim words, with citation. (2) Exactness: every step has a stated warrant. (3) Consistency with canon (Kuhn). (4) Simplicity: no step that can be removed without breaking the chain. (5) Each heuristic step names its intended rigorous counterpart (Tao). | Debate with verifiable anchors, after Khan: the rival attacks one step, and both sides may cite only checkable anchors (canon line, ruling, file). Unanchored assertions count as unsupported. Tag awarded if no step falls. | Rival dyad. The author cannot self-award. |
| **examples** | (1) Smallest nontrivial worked case, computed. A script is attached if numeric; it does not need a `formal/lab` tag. (2) At least one boundary or degenerate case (Pólya). (3) A counterexample search with declared search space S and result. (4) Each counterexample handled is labelled: monster-barred (with reason), lemma-incorporated, or concept-stretched. | Re-run or hand-check reproduces the stated outputs. The rival dyad tries one more counterexample outside S and logs the result. | Any non-authoring dyad; mechanical re-run where possible. |
| **rival** (proposed) | The idea has been set against ≥1 named alternative, a rival expression or the status quo in canon, on a stated question, and the contest record exists (a case). | A pairwise contest record, debate- or co-scientist-style, filed as a case in `system/`. The outcome can be "lost" and the tag still holds: it certifies that a contest happened. | The two contending dyads plus a third judge. |
| **lineage** (proposed) | Ancestors are declared (expressions, prior-art, Will's words it descends from) and a prior-art/novelty search is logged (Hull; Si dedup). | The links resolve to existing IDs. The search log is attached. | Mechanical (link check) plus any reader. |

Yes/no vs graded: **yes/no**. Graded scoring of unexecuted ideas is near chance (Si 2024: 56% human, ≤53% LLM) and mispredicts outcomes (Si 2025). Carnap and Kuhn treat their criteria as matters of degree, but that degree is used for *choosing between* rivals (contention), not for certifying an artifact. Keep an optional Elo-style standing as a reading outside the tags.

Lens notes:
- (1) Expressions compete: `rival` makes competition a tag rather than an implicit side effect.
- (2) Dyad: sycophancy means the dyad's own LLM is a weak judge of its human, and the reverse, so award must cross dyads.
- (3) 2031 [extrapolation]: likely a standard of tournament contention among hypotheses with cross-family LLM reviewers, mandatory verifiable-citation protocols, and automatic dedup against a shared idea index. Execution outcomes will feed back to recalibrate which pre-formal checks predicted anything, which needs the tags to be logged as booleans with evidence so the calibration can run.
- (4) Possibility-space: every counterexample search records its space S. "None found in S" is probability-zero-in-S, never "impossible".

## 7. Tools reached / failed; gaps

**Worked**
- arXiv API over HTTPS. Plain http returned empty; https works.
- arXiv HTML full text via WebFetch: Si 2024, Si 2025, Khan 2024, co-scientist v1.
- SEP via WebFetch: Thought Experiments; Lakatos; the Carnap methodology supplement.
- Tao's page via WebFetch.
- OpenAlex API for abstracts.

**Failed**
- Lune `search_papers_many`: daily quota exhausted (10/10, free plan). Resets 2026-11-26T00:00Z; more capacity at https://luneresearch.com/dashboard/settings/billing
- Semantic Scholar API: HTTP 429, rate-limited with no key.
- Firecrawl search: out of credits. Its own message: "Your Firecrawl credits ran out. Daily MCP credits refresh in 3h 39m. Add credits or upgrade to keep going: https://www.firecrawl.dev/billing/s/KJavZDkO48WRawnIvNq9jrqUsiPTVjmJBRpzpjk9DFo"
- ScienceDirect: 403.
- Emergent Mind skill: not tried (time box).

**Not read in primary text (memory only)**
- Boudreau et al. 2016 details.
- Kuhn 1977, Laudan 1977, Hull 1988, Campbell 1960, Thurston 1994, Pólya.
- Gendler's and Stuart's own papers.
- Norton 1996/2004 directly.

**Not found**: any study measuring inter-rater reliability of *structural checklists* for ideas, as opposed to graded scores. That is the empirical gap the yes/no recommendation rests on.

## Round 2 (2026-11-25, ~15:10-15:20)

### R2.1 How reliable are yes/no structural checklists? (closing my own gap)

**Humans applying reporting checklists: reliable on presence items, weaker on judgment items.**
- Smidt et al., "Reproducibility of the STARD checklist…", BMC Med Res Methodol 6:12 (2006), doi:10.1186/1471-2288-6-12. [abstract]
  - Overall agreement 85%, Cohen's κ 0.70, ICC 0.79.
  - Items that need judgment fell to κ 0.23-0.37, e.g. "how indeterminate results/missing data were handled" and "rationale of the reference standard".
- Endoscopy STARD/CONSORT audit, Endoscopy (2010), doi:10.1055/s-0029-1243846. [abstract] Inter-observer proportion agreement 97% (RCTs) and 95% (diagnostic studies).
- Compare: the same kind of expert agrees only 56% (chance is 50%) when *grading idea quality* (Si 2024).
- **So structural yes/no checks are far more reliable than quality grades, but only on items that test for presence. Items that ask whether something is "adequately" there drop to fair agreement.**

**LLMs applying checklists: they over-award; they find what is present and miss what is absent.**
- "Evaluating the Ability of LLMs to Identify Adherence to CONSORT…", 2025, arXiv:2511.13107. [abstract]
  - 150 RCTs. The best models reached macro-F1 0.634 and κ 0.28, only "fair" agreement with experts.
  - On compliant items F1 > 0.85; on non-compliant or not-applicable items F1 rarely exceeded 0.40.
- "LLMs and the Analyses of Adherence to Reporting Guidelines (PRISMA 2020 and PRIOR)", J Med Syst (2025), doi:10.1007/s10916-025-02212-0. [abstract] Four LLMs *overestimated* PRISMA adherence by 23-30 points.
- Goldberg et al., "Usefulness of LLMs as an Author Checklist Assistant… NeurIPS'24 Experiment", 2024, arXiv:2411.03417. [abstract]
  - 234 papers. Over 70% of authors found the assistant useful and 70% would revise. This measures usefulness, not accuracy against humans.

**What remains, stated plainly**
- An LLM checker is reliable for confirming that something cited is there. It is unreliable for declaring that something is missing, and it leans toward awarding the tag.
- Design consequence:
  1. Make every criterion a presence test with a pointer. Example: "defeater: line N of file F". The checker must quote the location, which is Khan's verified-quote rule.
  2. Absence checks are done mechanically: field non-empty, file exists, script runs, dedup query logged. They are not left to LLM judgment.
  3. Keep judgment items ("is this really a defeater?") out of award and inside contention.
- The yes/no recommendation survives, narrowed to presence items.

### R2.2 One human: what is a "rival dyad"?

Evidence:
- **Self-preference follows familiarity, not just authorship.**
  - Panickssery 2024: self-preference scales with self-recognition. [abstract]
  - Wataoka et al., "Self-Preference Bias in LLM-as-a-Judge", 2024, arXiv:2410.21819: LLMs score low-perplexity (familiar-style) outputs higher than humans do, "regardless of whether the outputs were self-generated". [abstract via Emergent Mind]
- **Model diversity counters this.**
  - Verga et al., "Replacing Judges with Juries (PoLL)", 2024, arXiv:2404.18796: a panel drawn from disjoint model families beats a single large judge and shows less intra-model bias. [abstract]
  - Zhang et al., "Stop Overvaluing Multi-Agent Debate…", 2025, arXiv:2502.08788: multi-agent debate often fails to beat CoT/self-consistency, and model heterogeneity is "a universal antidote". [abstract]
- **Sycophancy** (Sharma 2023): a model leans toward the views of the human it talks with.

Verdicts:
- **(c) Same model, fresh session: fails.** The familiarity/perplexity bias does not need the session history; the model still prefers its own style. It removes context contamination, not self-preference.
- **(a) Same human + a different model family: partial.** It removes model self-preference. It keeps the sycophancy pull toward the one human, who is also the author. Fine for drafting a rebuttal, not for awarding.
- **(b) Cross-family model alone, fresh context, no access to the author session: the weakest arrangement that removes self-award bias.**
  - It removes self-recognition (disjoint family), session contamination (fresh context) and sycophancy (no human in the loop).
  - Its known weakness is over-awarding (R2.1). Counter it with presence-with-pointer criteria plus mechanical absence checks.
  - Record the reviewer's model family on the tag.
- **(d) Two model sessions debate, human judges: the strongest truth-finding protocol** (Khan: human judges 88% in debate vs 78% with one advocate). But here the judge is the author, so it is not neutral for *awarding*. Use it for contested judgment calls and contests between rival expressions. Make the debaters cross-family and require verified quotes.
- **Recommendation:**
  - Use (b) to award structural tags.
  - Use (d) for contention between expressions, with the human's ruling filed as a case in `system/`.
  - With one human, "rival" means model-family diversity plus mechanical checks. It cannot mean a second person. Say so in the tag record.

### R2.3 The first tag: is a defeater at entry worth the friction?

Evidence that stating falsifiers up front improves later outcomes is **indirect and mixed**:
- Scheel, Schijen, Lakens, "An excess of positive results: Comparing the standard Psychology literature with Registered Reports", AMPPS (2021), doi:10.31234/osf.io/p6e9c. [abstract]
  - 96% positive results in standard reports vs 44% in Registered Reports.
  - But that effect comes from review before results are known plus a locked plan, not from a one-line defeater.
- SORTEE, "Pre-registration and Registered Reports in Ecology and Evolutionary Biology: An Evidence-Based Appraisal", 2026, doi:10.32942/x2c37q. [abstract]
  - Evidence that pre-registration alone reduces questionable research practices is "mixed". Deviations from the registered plan are often not disclosed.
  - Registered Reports have clearer benefits.
- Pre-mortem / "prospective hindsight": Mitchell, Russo & Pennington 1989; Klein, HBR 2007. [memory] People generate more failure reasons when told the project has already failed. That measures reasons generated, not outcomes. Recent premortem papers in OpenAlex are qualitative. [abstract]
- **Conclusion: a defeater at entry is not justified by outcome evidence. Its value appears only with a lock and a later check, which is what a later tag provides. At entry it is friction.**

**Minimal defensible "idea" check (agrees with the germs lane):**
1. **Form**: a stated claim, the expression's permanent ID, and a pointer to the session it came from. This is a presence check and has the high agreement of checklist presence items (STARD/CONSORT).
2. **Duplicate check**: a logged search of existing expressions and prior-art, hits linked. Precedents:
   - Si 2024: about 200 of 4,000 generated ideas were unique.
   - Systematic-review registration (PROSPERO) exists largely to prevent duplicated reviews. [memory]

Both can be checked mechanically or by a (b)-style reviewer in seconds, so it works as a slash command.

Moved out of "idea":
- Excess content and the defeater move to `reasoning`.
- Problem statement and named rival become contention (R2.4).

### R2.4 Label budget: three conceptual labels

- **Keep the owner's three: `thought-experiment`, `reasoning`, `examples`.**
- **`rival` is not a label.** Contention happens in every area: Lean-vs-Lean, lab-vs-lab, invariant conflicts. It is a *relation between expressions*, recorded as a case in `system/`. Co-scientist's tournament is also a relation and ranking layer, not a per-item certificate.
- **`lineage` is not a label either.** It is a link relation (Hull's descent). Its novelty half is already the dedup step inside "idea".

What each cut leaves uncovered:

| Cut | What it leaves uncovered | How it is covered instead |
|---|---|---|
| `rival` dropped | No per-expression proof that it was ever contested | A computed reading: "contested in N cases" |
| `lineage` dropped | Credit or descent visibility | Link metadata plus a computed descendant count (where fruitfulness shows up) |
| `thought-experiment` folded into `reasoning`, as Norton would have it | Nothing logically | Costs the Nersessian/Gendler/Stuart point that thought experiments carry model-simulation understanding an argument lacks |

- **Fork: TE separate vs folded.** If the budget is tight, fold thought-experiment into reasoning and spend the freed slot elsewhere (formal or foundational). If thought experiments are central to how Will works (worth a `will_said` search), keep it.
- **Reasoning absorbs** the moved items: excess content, a defeater with a pointer, steps with warrants, mapping to canon (Carnap similarity).
- **Examples keeps** the smallest case, a boundary case, and the counterexample search over a declared space S with Lakatos-labelled handling.

### R2.5 Citation upgrades

| Source | Was | Now |
|---|---|---|
| Kuhn 1977 five values, "not an algorithm", room for "rational men to disagree" as spreading risk | [memory] | [read] SEP "Thomas Kuhn" §4.1, §7.3 |
| Laudan 1977 problem-solving effectiveness: solved empirical problems minus anomalies and conceptual problems; a problem counts as solved when its statement is deducible from the theory; Bird's objection | [memory] | [read] SEP "Scientific Progress" §3.2 |
| Thurston 1994, arXiv:math/9404236 (forms of progress not captured by formal proofs) | [memory] | [abstract] |
| Popper's conjectures-and-refutations as a selectionist account | [memory] | [read] SEP "Evolutionary Epistemology" |
| Campbell, Hull | [memory] | Remain mostly [memory]: the SEP entry cites them but does not explain blind variation or lineages |
| Boudreau et al. 2016 | [memory] | Remains [memory]: OpenAlex has no abstract |
| Pólya | [memory] | Remains [memory] |

### R2.6 Tools, round 2
- **Emergent Mind (`emergentmind` CLI): worked.** About 6,994 requests left this month. Searches run:
  - LLM-judge reliability on ideas: surfaced Si 2024/2025, JudgeBench, PoLL.
  - Debate truthfulness: surfaced 2502.08788 (heterogeneity) and Du et al. 2305.14325.
  - Novelty bias in review: arXiv-weak; it surfaced "The Social Structure of Consensus in Scientific Review" (1802.01270) but not Boudreau. That literature lives in management/econ journals, not arXiv.
  - A falsifier/kill-criteria query returned nothing relevant.
- **OpenAlex and the arXiv API: worked.**
- **Lune and Firecrawl: still exhausted.**
