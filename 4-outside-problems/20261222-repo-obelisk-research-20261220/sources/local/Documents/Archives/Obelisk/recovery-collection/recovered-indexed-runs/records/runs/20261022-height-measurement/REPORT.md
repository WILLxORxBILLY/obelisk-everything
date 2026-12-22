# Measuring the Peripheral–Constitutive Status of Natural-Language Claims

## Executive verdict

A claim cannot be placed reliably on a single **context-free, sentence-intrinsic** continuum from peripheral to constitutive. It can plausibly be measured on a single **context-indexed functional scale** if the construct is defined as **expected system-wide revision impact**: how much of a specified belief, legal, practical, or scientific system would have to change if the claim were rejected, including whether the claim helps determine what counts as evidence, valid inference, or an admissible object.

The strongest operationalization is therefore a Quine-inspired **revision-impact scale**, augmented with Lakatosian anomaly handling and Kuhnian/Carnapian evidence-governance diagnostics. Quine’s picture directly connects centrality to willingness to revise and “minimal mutilation” of an interconnected belief system; Lakatos clarifies whether counterevidence is normally redirected to auxiliaries rather than the core; and Kuhn identifies framework elements—key theories, instruments, values, and metaphysical assumptions—that stay fixed during normal inquiry and organize downstream puzzle-solving.[^1][^2][^3][^4][^5][^6]

This report contains no fabricated performance results. The available environment did not expose independent APIs from two model families, so no valid two-family rating experiment could be run. The agreement, paraphrase-stability, and discriminant-validity statistics are consequently marked **not estimated**, followed by an exact preregisterable experiment.

## Construct definition

The proposed measurand is:

> **Contextual constitutiveness:** the expected extent to which rejecting a claim, within a specified epistemic or practical system at a specified time, forces revisions to downstream beliefs, permissible inferences, evidential standards, categories, procedures, or the identity of the practice itself.

The unit is not a bare sentence. It is a tuple:

`laim, target system, community/agent, time, task>`

This indexing is essential. “Precedent binds lower courts” may be constitutive of one legal system, false in another, and merely descriptive in a historical discussion. Quinean centrality itself concerns how deeply a belief is implicated in the rest of an overall view, not a lexical property visible in isolation.[^5]

The proposed construct is also **not importance, truth, confidence, generality, or abstraction**:

- **Importance** concerns stakes; a highly consequential observation may remain peripheral to a framework.
- **Truth** concerns accuracy; both true and false claims may be central.
- **Confidence** concerns a speaker’s degree of commitment; hedging instead measures distance from or uncertainty about a proposition.[^7][^8]
- **Abstraction** concerns decontextualization, category level, or distance from direct sensory experience. Concreteness norms explicitly measure whether a concept is perceptible through the senses, while construal-level measures distinguish general, enduring, decontextualized representation from specific detail.[^9][^10][^11]
- **Generality** concerns scope across cases. Generality can increase revision impact, but a narrow rule defining admissible evidence can be constitutive, while a sweeping empirical generalization can remain revisable.

The construct is best treated initially as a **formative index**, not assumed to be a naturally occurring latent trait. In formative measurement, indicators jointly define the construct rather than merely reflecting a pre-existing univariate variable. Whether the indicators collapse empirically to one dimension is itself the central hypothesis to test.[^12][^13]

## Candidate survey

| Candidate | What it actually measures | Why it might track centrality | Difference from abstraction | Difference from confidence | Main limitation |
|---|---|---|---|---|---|
| **Quinean web centrality** | Expected reluctance to revise a belief and the amount of compensating change required elsewhere in the web. Quinean centrality is commonly interpreted as willingness to revise under recalcitrant experience[^6][^14]. | It directly operationalizes the user’s “revising it reorganizes everything downstream” endpoint. | A concrete rule can have many inferential dependents; an abstract claim can be isolated. | Entrenchment concerns revision policy and system cost, not subjective probability. A person can be confident in a peripheral observation. | Requires an explicit belief network or counterfactual judgments about one; bare text is insufficient. Centrality may partly reflect conservatism rather than constitutiveness. |
| **Lakatosian hard core versus protective belt** | Functional role in a research programme: anomalies are directed at auxiliary hypotheses, while the hard core is protected by methodological decision[^1][^15]. | “What changes first under counterevidence?” is behaviorally clearer than asking whether a sentence sounds fundamental. | Hard-core commitments are often general, but their defining property is protection and programme identity, not linguistic generality. | A weakly believed claim can still be institutionally protected; a strongly believed auxiliary can remain expendable. | Native domain is diachronic scientific research programmes. Translation to law and everyday reasoning is possible but analogical. It is naturally categorical or low-resolution ordinal, not a smooth scale. |
| **Carnapian internal/external status** | Whether a question is asked within accepted linguistic rules or pragmatically concerns adoption of the framework itself[^16][^17]. | External framework-choice questions sit near the constitutive endpoint because they concern which representational system to use. | Framework choice can be discussed in concrete procedural terms; internal questions may be highly abstract, such as mathematical existence claims. | The distinction concerns level of inquiry, not certainty. | It is mainly a type distinction about questions and language frameworks, not a graded theory of belief centrality. Carnap also treated literal external ontological questions as non-cognitive, which narrows coverage[^16][^18]. |
| **Popperian testability** | The range of conceivable observations excluded by a theory—its exposure to refutation and empirical content[^19][^20]. | Peripheral claims are often directly testable, so testability may correlate negatively with centrality in some corpora. | Highly abstract theories can be strongly testable; concrete statements can be unfalsifiable because they are vague or retrospectively insulated. | Testability is logical exposure to possible falsification, not current corroboration or belief strength[^20][^21]. | It measures empirical content, not revision impact. Popper also acknowledged that a single counter-instance is not always methodologically sufficient in practice[^21]. It should be a diagnostic, not the target scale. |
| **Kuhnian paradigm constitution** | Whether a commitment belongs to the disciplinary matrix that supplies puzzles, tools, standards, values, and exemplars for normal inquiry[^3][^4]. | It closely matches the claim that central commitments determine what counts as a problem, solution, or evidence. | Paradigm elements can be embodied in concrete exemplars and instruments, not only abstract propositions. | Paradigms can remain operative despite declining confidence; the relevant property is role in normal practice. | Strongly community-, domain-, and time-dependent. Kuhnian shifts can involve multidimensional changes not reducible to a sentence score. |
| **Lexical concreteness norms** | Degree to which word meanings refer to perceptible entities or actions; the standard norms cover roughly 40,000 English words and use a five-point abstract-to-concrete scale[^9]. | Peripheral observations often contain perceptible objects, places, and events. | This *is* a direct abstraction/concreteness measure, so it cannot validate centrality. | Sensory accessibility says nothing about speaker commitment. | Word-level, frequently context-insensitive, and blind to inferential role. A central constitutional rule can use concrete vocabulary. |
| **Sentence specificity** | Amount of detail in a sentence; NLP work defines specificity as how much detail is engaged and predicts graded human ratings[^22]. | Particular observations tend to be detailed, named, dated, and localized. | Specificity is one component of linguistic abstraction but not framework role. | Detailed claims can be asserted tentatively or confidently. | Named entities, numerals, and modifiers can make a constitutive rule look peripheral without changing its role. |
| **Hedging/certainty** | Speaker commitment and epistemic qualification, including cues such as “may,” “might,” “appears,” and “probably”[^7][^8]. | Central commitments are sometimes stated categorically, creating a superficial correlation. | A hedge can wrap either an abstract or concrete proposition. | This explicitly measures confidence, making it a required negative-control construct rather than a centrality measure. | Context-sensitive and pragmatically ambiguous; simple keyword detection is inadequate[^7]. |
| **Construal level / linguistic abstraction** | Whether representation emphasizes decontextualized, enduring, goal-level features or specific, feasible details; linguistic-category models rank descriptive actions as more concrete and adjectives or state descriptions as more abstract[^10][^23]. | High-level construal sometimes highlights “central” features, but “central” here means essential representation, not network entrenchment. | This is an abstraction construct by design. | Psychological distance and hypotheticality can affect construal without expressing confidence. | Terminological overlap creates a serious validity trap: “central feature” in construal theory is not framework-constitutive centrality. |

## Ranked operationalizations

### 1. Revision impact

**Rank: first.** The best candidate is Quinean systemic revision cost, operationalized through a structured counterfactual: *If this claim were rejected while inquiry continued, how extensive would the required changes be?* Quine’s model places experience at the web’s edge, treats no statement as absolutely immune, and associates centrality with widespread readjustment and reluctance to revise.[^24][^25][^6]

Its advantage is construct alignment: it measures downstream reorganization rather than words that merely sound general. Its disadvantage is dependence on a supplied system model. Without a context card, raters will silently invent different systems and agreement will be uninterpretable.

### 2. Functional protection

**Rank: second.** Lakatosian role provides a comparatively observable diagnostic: when an anomaly occurs, is the claim itself revised, or are observations, initial conditions, measurement assumptions, and auxiliary hypotheses changed first? The hard core is protected by a negative heuristic while the belt is modified in response to difficulty.[^15][^2][^1]

This is narrower but behaviorally sharper than Quinean centrality. It should be scored as a separate facet, because protection can arise from dogmatism, legal authority, or institutional power even when a claim has few logical dependents.

### 3. Evidence governance

**Rank: third.** A Kuhn–Carnap framework-role measure asks whether the claim helps set the domain’s entities, admissible questions, valid methods, or standards of evidence. Carnap’s internal/external distinction locates framework adoption at a metalinguistic, pragmatic level, while Kuhn’s disciplinary matrix fixes key theories, tools, values, and assumptions during normal science.[^16][^17][^3][^4]

This best captures the “fixes what counts as evidence” part of the target. It is less suitable as a universal standalone scale because not every highly entrenched claim literally defines evidence, and not every framework-selection statement is a truth-apt factual claim.

### Lower-ranked candidates

Popperian testability should be retained as an external diagnostic but rejected as the main operationalization: it measures exclusion of possible observations, not the cost or structure of revision. Concreteness, specificity, construal level, and certainty should be treated as rival explanations and discriminant-validity tests. A successful centrality measure must remain stable when wording changes those surface properties while propositional and systemic role are held fixed.

## Best rubric verbatim

The following prompt and rubric should be copied without alteration for the primary experiment.

> **Task: Contextual Revision-Impact Rating**
>
> You will receive (1) a claim and (2) a context card naming the relevant system, community or agent, time, and task. Rate the claim’s role in that specified system—not whether the claim is true, important, moral, probable, confidently stated, abstract, general, or well written.
>
> **Target construct:** How extensively would the specified system have to be reorganized if the claim were rejected, including changes to downstream beliefs, permissible inferences, evidential standards, categories, procedures, or the identity of the practice?
>
> Before assigning a score, answer these five diagnostic questions:
>
> 1. **Direct defeat:** Could one bounded observation, record, event, or counterexample normally justify revising this claim while leaving the surrounding system substantially intact?
> 2. **Revision breadth:** If the claim were rejected, how many other conclusions, rules, explanations, or practices would require reconsideration?
> 3. **Evidence governance:** Does the claim help determine what counts as admissible evidence, a valid inference, a legitimate entity, or a properly formed question?
> 4. **Anomaly handling:** When evidence conflicts with the claim, would competent participants normally revise the claim first, or instead revise auxiliary assumptions, measurements, interpretations, exceptions, or surrounding rules?
> 5. **Practice identity:** Would rejecting the claim amount to ordinary correction within the same framework, a major doctrinal/theoretical change, or replacement of the framework itself?
>
> **Score the claim on one ordered scale:**
>
> - **0 — Observation-token:** Directly answerable by one bounded observation or record. Rejection leaves virtually everything else unchanged.
> - **1 — Local factual claim:** Requires limited evidence beyond one observation, but revision changes only a small cluster of beliefs or actions.
> - **2 — General empirical or practical rule:** Organizes multiple cases and supports several expectations, yet can be revised without changing the system’s standards, categories, or identity.
> - **3 — Load-bearing rule or theory:** Supports many downstream conclusions or procedures. Rejection requires substantial reworking, but the same framework and evidential standards remain recognizable.
> - **4 — Core commitment:** Counterevidence would normally be redirected first toward auxiliary assumptions, interpretations, measurements, exceptions, or implementation. Rejection would force major reorganization of the domain.
> - **5 — Constitutive commitment:** Helps determine admissible evidence, valid inference, central categories, legitimate questions, or membership in the framework. Rejection transforms the framework rather than merely correcting a result within it.
> - **6 — Framework-identity commitment:** Rejection would replace or dissolve the operative framework, practice, or research programme and reorganize most downstream reasoning.
>
> **Decision rules:**
>
> - Use the lowest score whose description fully fits; do not award a high score merely because the wording is abstract or universal.
> - Ignore hedges, emphatic language, citations, and expressions of certainty unless the context card states that those speech acts themselves are the target claim.
> - Treat legal authority, social importance, and moral stakes as irrelevant unless they alter revision breadth, evidence governance, or practice identity.
> - If the claim has different roles in different systems, score only the system on the context card.
> - If essential context is missing, return `INSUFFICIENT CONTEXT` rather than guessing.
>
> **Required output:**
>
> `score: <0–6 or INSUFFICIENT CONTEXT>`
>
> `direct_defeat: <0–4>`
>
> `revision_breadth: <0–4>`
>
> `evidence_governance: <0–4>`
>
> `anomaly_shielding: <0–4>`
>
> `practice_identity: <0–4>`
>
> `rationale: <maximum 35 words, referring only to systemic role>`

The global 0–6 judgment is the primary outcome. The five diagnostics are retained to test whether one dimension is empirically defensible or whether “centrality” decomposes into revision breadth, evidence governance, and protection.

## Secondary rubrics

### Lakatosian role

Use only where the context card identifies a continuing programme, doctrine, plan, or policy regime.

| Score | Operational criterion |
|---|---|
| 0 | Disposable observation, implementation detail, or initial condition. |
| 1 | Ordinary auxiliary; revised early when predictions or outcomes fail. |
| 2 | Important auxiliary or positive-heuristic rule; guides adjustments but can be replaced without abandoning the programme. |
| 3 | Protected core commitment; anomalies are normally assigned elsewhere first. |
| 4 | Programme-identity commitment; rejecting it constitutes exit from or replacement of the programme. |

This scale measures **functional protection**, not logical consequence count. Report it separately before testing whether it can be combined with revision impact.

### Evidence governance

| Score | Operational criterion |
|---|---|
| 0 | Reports an outcome under already accepted standards. |
| 1 | Applies existing categories or evidential rules to a case. |
| 2 | Generalizes within the framework but does not set its rules. |
| 3 | Partly defines admissible evidence, valid procedure, entities, categories, or questions. |
| 4 | Selects or identifies the framework itself; rejection changes the standards by which claims in the domain are assessed. |

This scale measures **constitutive authority over inquiry**, not abstraction. “Only measurements traceable to specified standards count for this calibration” can score highly despite concrete wording; “Justice is an abstract ideal” can score low if it has no rule-setting role in the supplied system.

## Illustrative anchors

These are a priori illustrations, not observed ratings.

| Claim and context | Expected region | Why abstraction/confidence does not decide it |
|---|---:|---|
| “The liquid in vial 14 turned blue at 09:32,” in a laboratory notebook. | 0–1 | Concrete and peripheral; categorical wording does not make it central. |
| “Perhaps the keys are in the second drawer,” in an everyday search. | 0–1 | Low certainty, but still a local claim. Removing “perhaps” should not change systemic role. |
| “Measurements from this instrument are valid only after calibration against the reference standard,” in a laboratory quality system. | 3–5 | Concrete procedural language can govern admissible evidence. |
| “Courts in this jurisdiction treat decisions of the highest court as binding on lower courts,” in the identified legal system. | 4–5 | The claim organizes valid legal inference even though it is readily understandable and not maximally abstract. |
| “All social outcomes reflect complex forces,” in casual discussion. | 1–2 | Highly abstract and difficult to test, but may have little determinate downstream structure. |
| “Contradictions entail every proposition,” in a classical-logical proof system. | 5–6 | Constitutive because rejecting it changes the consequence relation, not because of confidence or surface abstraction. |

## Exact experiment

### Design overview

Use a preregistered, blinded, cross-domain design with **150 base claims**, **two independent model families**, **three human reference raters**, and **one transparent lexical baseline**. The primary test is whether the Contextual Revision-Impact Rating produces reliable, paraphrase-stable scores that are discriminable from abstraction and certainty.

### Corpus

Construct exactly 150 English claims:

- **Science: 50 claims.** Ten each from observation reports, local empirical generalizations, auxiliary/model assumptions, load-bearing theories or methodological rules, and framework/evidence-governing commitments.
- **Law: 50 claims.** Ten each from case-specific findings, ordinary rules applied to cases, broad doctrinal rules, structural doctrines, and constitutive rules concerning authority, jurisdiction, evidence, or valid legal inference.
- **Everyday reasoning: 50 claims.** Ten each from immediate observations, local expectations, stable practical rules, identity- or plan-organizing commitments, and constitutive rules for an agent’s evidence or decision procedure.

Science items should be drawn from works prepared by U.S. federal employees in official duties, which are generally outside federal copyright protection under 17 U.S.C. §105. Legal items should come from constitutions, statutes, regulations, and judicial opinions; the government-edicts doctrine places judicial and legislative work produced in official duties outside copyright protection. Everyday items should be newly written by the research team and released under CC0 before data collection.[^26][^27][^28][^29]

Each item receives a **context card** containing only:

1. Domain.
2. Target system or agent.
3. Time or doctrinal version.
4. Practical task.
5. Two to five accepted surrounding commitments necessary to determine systemic role.
6. Source identifier, hidden from raters if it signals prestige.

Do not label expected centrality strata in rater materials. The ten-per-stratum sampling plan is for range coverage, not ground-truth assignment.

### Wording variants

Create one meaning-preserving paraphrase for every claim, yielding 300 main stimuli. For 75 randomly selected claims, the paraphrase should be lexically more concrete and specific; for the other 75, it should be more abstract and less specific. Two editors blinded to expected centrality must independently certify that claim content and context remain constant; disagreements are resolved before rating.

Create an additional certainty challenge set from 60 base claims:

- High-commitment wrapper: “It is certain that [claim].”
- Low-commitment wrapper: “It may be that [claim].”

The instruction must say to score the embedded claim’s systemic role, not the wrapper. This adds 120 stimuli, for **420 total rating records per rater**. Wrapper pairs must never appear in the same batch.

### Raters

Use fixed snapshot model IDs, never moving aliases:

- **Model family A:** a fixed OpenAI GPT-5-class snapshot.
- **Model family B:** a fixed Anthropic Claude Sonnet-4.5-class or later snapshot.

If a named snapshot is unavailable, preregister the exact replacement before viewing outputs: the highest-capability non-reasoning-chat snapshot from the same provider released before the registration date. Record provider, model ID, API date, system prompt, temperature, seed if supported, token limit, and any reasoning-control parameter.

Run each model three times with independently shuffled item order at temperature 0. Treat repetitions as test–retest observations nested within model family, not as six independent raters. Strip source names and expected strata. Start a fresh conversation for each batch of 30 items to limit cross-item anchoring.

Add three trained human reference raters:

- One philosopher of science or formal epistemologist.
- One legal theorist or experienced legal researcher.
- One measurement scientist or cognitive scientist.

All humans rate all base and paraphrase items after a 20-item training set not included in analysis. They receive the same rubric and context cards as the models. Compute agreement before adjudication; use the median human score as the reference outcome only after reliability is reported.

### Lexical baseline

Fit one preregistered elastic-net ordinal regression that receives **claim text only**, not context cards. Features are:

- Mean and minimum Brysbaert concreteness of content words; these norms measure sensory accessibility rather than centrality.[^9]
- Syntax-LCM abstraction score; automated linguistic-category methods are designed to estimate language abstraction.[^11]
- Named-entity, numeral, date, and measurement-unit counts.
- Definite-description and quantifier counts.
- Sentence length and content-word proportion.
- Hedge, modal, and certainty-cue counts.
- Type-token ratio.

Train on 30 base claims selected by stratified random sampling after human ratings are locked; evaluate on the remaining 120. Keep every paraphrase group in the same split. Tune only the regularization parameter by nested five-fold cross-validation inside the 30-item development set. The purpose is not to maximize predictive performance but to test how much apparent centrality can be recovered from abstraction, specificity, and confidence cues alone.

### Independent rival measures

In separate sessions with different prompts and randomized orders, obtain 1–7 ratings for:

- **Abstraction:** degree of decontextualization and distance from directly perceptible particulars.
- **Speaker certainty:** strength of expressed commitment to the proposition.
- **Importance:** practical stakes if false, included as an additional nuisance construct.

Use the same two model families and humans, but prohibit access to their centrality ratings. Also compute the lexical concreteness, Syntax-LCM, specificity, and hedge scores. Discriminant validity concerns weak association with genuinely different constructs, while convergent validity concerns stronger association among distinct methods intended to measure the same construct.[^30][^31]

### Primary statistics

Report all estimates overall and separately for science, law, and everyday reasoning.

1. **Inter-rater agreement:** ordinal Krippendorff’s alpha across the two model-family medians, with a claim-clustered bootstrap 95% confidence interval; pairwise quadratic-weighted kappa; Spearman correlation; mean absolute score difference; exact agreement; and agreement within one scale point. Krippendorff’s alpha supports ordered data and multiple raters, and bootstrap intervals are preferable to unqualified point estimates.[^32][^33][^34]
2. **Model test–retest reliability:** ICC(A,1) across the three runs within each family, plus maximum absolute run-to-run difference.
3. **Model–human agreement:** quadratic-weighted kappa and Spearman correlation between each model-family median and the human median. Keep pre-adjudication human alpha visible.
4. **Paraphrase stability:** ICC(A,1), weighted kappa, Spearman correlation, and mean absolute difference between each base claim and its paraphrase. Fit a claim-fixed-effects ordinal model testing whether a deliberate abstraction shift changes centrality. Conduct a two-one-sided equivalence test with a margin of ±0.5 points on the 0–6 scale.
5. **Certainty-wrapper stability:** repeat the paired analysis for high- and low-commitment wrappers. The target is equivalence within ±0.5 points.
6. **Discriminant validity:** Spearman correlations of centrality with abstraction, certainty, importance, lexical concreteness, Syntax-LCM, specificity, and hedge density. Use a multitrait–multimethod ordinal CFA comparing one-factor and three-factor models. There is no universally accepted single correlation cutoff for discriminant validity, so thresholds must be preregistered rather than chosen after inspection.[^35]
7. **Dimensionality:** run parallel analysis and ordinal exploratory factor analysis on the five diagnostic scores. Then test a one-factor model against a preregistered three-factor model: revision breadth/direct defeat, evidence governance/practice identity, and anomaly shielding. Report factor loadings, omega hierarchical, factor correlations, and domain differential item functioning.

### Decision rules

Classify the one-continuum hypothesis as **supported** only if all conditions hold:

- Overall model-family ordinal alpha is at least 0.80, and the lower bootstrap bound is at least 0.67. Conventional practice treats alpha at or above 0.80 as dependable and 0.67–0.80 as tentative, though thresholds should reflect use consequences.[^36][^37][^38]
- Each domain has alpha at least 0.67.
- Base/paraphrase ICC is at least 0.80 overall and at least 0.67 in each domain.
- Both abstraction-shift and certainty-wrapper effects satisfy the ±0.5-point equivalence test.
- Absolute pooled correlation with abstraction and certainty is below 0.60, and the upper 95% confidence bound is below 0.80.
- The three-trait CFA fits materially better than a one-trait abstraction/certainty collapse model: preregister ΔCFI of at least 0.01 and ΔBIC of at least 10.
- A single centrality factor is not rejected by parallel analysis, omega hierarchical is at least 0.70, and no diagnostic has a standardized loading below 0.40.
- No domain shows differential item functioning above 0.50 logits for more than 10% of claims.

Classify the scale as **conditionally useful but not universal** if agreement and stability clear 0.67 but fail one or more stronger criteria, or if domain-specific calibration is required.

Classify the one-continuum hypothesis as **failed** if any of the following occurs:

- Overall alpha or paraphrase ICC is below 0.67.
- Centrality correlates at 0.80 or more with abstraction or certainty, or a one-factor model combining them fits as well as the proposed distinct-trait model.
- Controlled changes in abstraction or confidence move centrality by more than 0.5 scale points on average.
- The diagnostics reproducibly separate into revision impact and evidence governance with factor correlation below 0.70 and meaningful rank reversals.
- More than 15% of items produce `INSUFFICIENT CONTEXT` despite the context cards, indicating that the supposed measurand cannot be recovered from the standardized unit.

### Required reporting table

| Quantity | Overall | Science | Law | Everyday |
|---|---:|---:|---:|---:|
| Model-family ordinal Krippendorff alpha, 95% CI | Not estimated | Not estimated | Not estimated | Not estimated |
| Pairwise quadratic-weighted kappa | Not estimated | Not estimated | Not estimated | Not estimated |
| Model–human weighted kappa: family A | Not estimated | Not estimated | Not estimated | Not estimated |
| Model–human weighted kappa: family B | Not estimated | Not estimated | Not estimated | Not estimated |
| Paraphrase ICC(A,1) | Not estimated | Not estimated | Not estimated | Not estimated |
| Mean absolute paraphrase change | Not estimated | Not estimated | Not estimated | Not estimated |
| Certainty-wrapper mean change | Not estimated | Not estimated | Not estimated | Not estimated |
| Correlation with abstraction | Not estimated | Not estimated | Not estimated | Not estimated |
| Correlation with certainty | Not estimated | Not estimated | Not estimated | Not estimated |
| Correlation with importance | Not estimated | Not estimated | Not estimated | Not estimated |
| Lexical-baseline weighted kappa vs human median | Not estimated | Not estimated | Not estimated | Not estimated |

## Failure modes

### Context substitution

Raters may silently choose different target systems. The same sentence can be a framework rule in one practice and an ordinary empirical claim in another. Context cards and `INSUFFICIENT CONTEXT` are therefore mandatory.

### Abstraction leakage

Words such as “fundamental,” “general,” “principle,” and “framework” can trigger high scores without genuine revision impact. Controlled concrete/abstract paraphrases and the text-only lexical baseline directly test this failure.

### Confidence leakage

Categorical wording may be mistaken for entrenchment, while “perhaps” may depress scores. High/low commitment wrappers test whether the measure tracks speaker certainty rather than systemic role. Hedge detection itself requires contextual interpretation rather than keyword counting.[^7]

### Prestige leakage

Claims attributed to constitutions, famous theories, or supreme courts may receive inflated ratings. Remove names and prestige-bearing citations during rating, while preserving the functional context necessary for interpretation.

### Importance leakage

Claims with high moral or practical stakes may be scored as central despite low network dependence. Collect importance ratings independently and test partial correlations.

### Institutional rigidity

A claim may be protected because of power, sanctions, or identity rather than because it structures inference. This is why Lakatosian protection must remain a separate diagnostic until it demonstrably loads on the same dimension as revision breadth and evidence governance.

### Logical versus causal dependence

A claim can have many formal consequences but little role in actual practice, or few explicit consequences while governing which observations are accepted. Context cards should describe both inferential and procedural dependence; analyses should preserve separate diagnostic scores.

### Domain non-equivalence

Science, law, and everyday reasoning revise claims through different mechanisms. Scientific programmes alter auxiliaries and models; legal systems may use hierarchy, precedent, exceptions, and amendment; individuals may revise plans or identities. Domain-specific differential item functioning is therefore a substantive test, not a nuisance adjustment.

### Historical drift

Constitutiveness changes over time. A once-protected core can become an expendable auxiliary, and a successful auxiliary can become infrastructural. Every context card must specify time or doctrinal version.

### False unidimensionality

A formative composite can produce a number even when its components do not form one natural ordering. Claims may rank high in evidence governance but modestly in revision breadth, or vice versa. A single score is justified only if the diagnostic structure, rank ordering, and cross-domain behavior support it.

## Final verdict

The proposed continuum is **measurable only in a restricted sense**. It is not a stable semantic property of a natural-language sentence, and lexical proxies cannot recover it without importing abstraction, specificity, or certainty. It is a context-indexed judgment about a claim’s functional position in an identified system.

The most defensible one-number measure is the 0–6 **Contextual Revision-Impact Rating**, with its five diagnostics retained rather than discarded. The experiment should begin with the presumption that the construct may divide into at least two dimensions—**revision dependence/protection** and **evidence governance/framework constitution**. Only strong agreement, paraphrase invariance, low correlation with abstraction and certainty, and a defensible one-factor structure would warrant calling the result a single continuum rather than a convenient composite.

---

## References

1. [A natural extension of the methodology of Imre Lakatos](https://philarchive.org/archive/SFEANE) - anomalies are not taken as refutations of the hard core but of some hypothesis in the protective bel...

2. [Epistemological Anarchism and How Science Works](https://link.springer.com/chapter/10.1007/978-3-030-36859-3_2) - The “negative heuristic” represents the “hard core” of the program, consisting of basic assumptions ...

3. [Thomas Kuhn (Stanford Encyclopedia of Philosophy/Fall 2024 Edition)](https://plato.stanford.edu/archives/fall2024/entries/thomas-kuhn/) - A crisis in science arises when confidence is lost in the ability of the paradigm to solve particula...

4. [Thomas Kuhn (Stanford Encyclopedia of Philosophy/Fall 2025 Edition)](https://plato.stanford.edu/archives/fall2025/entries/thomas-kuhn/) - A crisis in science arises when confidence is lost in the ability of the paradigm to solve particula...

5. [Final version will appear in Gilbert Harman and Ernest Lepore (eds.) The Blackwell](https://www.princeton.edu/~tkelly/qae.pdf) - From the perspective of the epistemologist, the most important dimension along which beliefs can var...

6. [Underdetermination of Scientific Theory (Stanford ...](https://plato.stanford.edu/archives/spr2022/entries/scientific-underdetermination/) - to sense experience should be cashed out simply as a measure of our

7. [Hedging and Speaker Commitment](https://www.cs.columbia.edu/nlp/papers/2014/Prokofieva_Hirschberg_Paper.pdf) - In this paper, we present our newly expanded and generalized guidelines for the annotation of hedge ...

8. [Editing a Woman’s VoiceThanks: The authors thank Jiarui Liu, Kyle Lo, and Justus Mattern for their valuable research assistance. We appreciate comments from participants at the Conference on Empirical Methods in Natural Language Processing. We also acknowledge useful discussions with John Barrios, Mihir Mehta, Michael Minnis, Pietro Veronesi, and Luigi Zingales.](https://arxiv.org/html/2212.02581v3) - We use a dataset of annotated uncertainty cues and a fine-tuned SciBERT model to detect the degree o...

9. [Concreteness ratings for 40 thousand generally known English](https://link.springer.com/content/pdf/10.3758/s13428-013-0403-5.pdf?error=cookies_not_supported&code=f9df8fea-bdfd-41a8-9e50-372b3152baee) - In the present article, we discuss the collection of concreteness ratings for about 40,000 generally...

10. [Detection of early warning signals for overruns in IS projects: linguistic analysis of business case language](https://www.tandfonline.com/doi/full/10.1080/0960085X.2020.1742587) - According to Construal Level Theory (CLT), people can form abstract (i.e., focused on high-level, ge...

11. [Measuring Abstract Mind-Sets Through Syntax: Automating the Linguistic Category Model - Kate M. Johnson-Grey, Reihane Boghrati, Cheryl J. Wakslak, Morteza Dehghani, 2020](https://journals.sagepub.com/doi/10.1177/1948550619848004) - The linguistic category model (LCM) provides one well-validated, human-coded approach to quantifying...

12. [How to measure a latent construct: Psychometric principles for the ...](https://onlinelibrary.wiley.com/doi/full/10.1111/ijpp.12600?msockid=38d8714125346a75027966b224e16bc3) - In *formative* measurement, the construct arises through combining or summing the items.

13. [Constructed Measures and Causal Inference - PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC8614532/) - All measures are formative in that they are formed from observed indicators; all measures are reflec...

14. [Underdetermination of Scientific Theory](https://plato.stanford.edu/entries/scientific-underdetermination/) - should be cashed out simply as a measure of our willingness to revise

15. [The scientific research programmes of Lakatos and applications in parasitology](https://www.parasite-journal.org/articles/parasite/pdf/2008/03/parasite2008153p501.pdf) - According to Matheson (1996) “Lakatos’s theory of rationality is based on the idea of the research p...

16. [Rudolf Carnap > H. Tolerance, Metaphysics, and Meta-Ontology ...](https://plato.stanford.edu/archives/sum2025/entries/carnap/tolerance-metaphysics.html) - In “Empiricism, Semantics, and Ontology”, Carnap went on

17. [[PDF] Empiricism, Semantics, and Ontology (1950) Rudolf Carnap - Cmu](https://www.phil.cmu.edu/projects/carnap/editorial/latex_pdf/1950-1.pdf) - “Did King Arthur actually live?”, “Are unicorns and centaurs real or merely
imaginary?”, and the lik...

18. [Empiricism, Semantics and Ontology | Springer Nature Link](https://link.springer.com/chapter/10.1007/978-3-662-72937-3_53?error=cookies_not_supported&code=83751784-02ba-4e8f-baea-d35c1a6e1a1c) - The main difference between internal and external statements is that internal statements are either ...

19. [web.stanford.edu › ~paulsko › paperspopper - Stanford University](https://web.stanford.edu/~paulsko/papers/Popper_CandR.pdf) - falsifiability; but there are degrees of testability: some theories are more testable, more

20. [Karl Popper (Stanford Encyclopedia of Philosophy/Fall 2025 Edition)](https://plato.stanford.edu/archives/fall2025/entries/popper/) - never verified).
...
Informative content, which is in inverse proportion to probability, is in direc...

21. [Karl Popper - Stanford Encyclopedia of Philosophy](https://plato.stanford.edu/archives/spr2025/entries/popper/) - conclusions are shown to be true, the theory is corroborated (but
   never verified).

22. [Predicting and Analyzing Language Specificity in Social Media Posts - AAAI](https://aaai.org/papers/06415-predicting-and-analyzing-language-specificity-in-social-media-posts/) - Using this dataset, we train a supervised regression model that accurately estimates specificity in ...

23. [Construal levels and moral judgment: Some complications](https://www.sas.upenn.edu/~baron/journal/12/12627/jdm12627.html) - It has been shown that these four linguistic categories are arranged along a dimension of abstractne...

24. [HOW NOT TO REJECT THE A PRIORI<sup>*</sup>](https://www.scielo.br/j/kr/a/bVwYRmcg9ZbvVqV8W3rHZTx/?lang=en) - This suggests that the more central a belief is the more secure or less susceptible to revision it t...

25. [[PDF] A Neo-Quinean View of the Rational Revisability of Logic1](https://ojs.victoria.ac.nz/ajl/article/download/4026/3577/15803) - and integral to the shape of the web that altering them necessitates widespread revision.

26. [17 U.S.C. § 105: Subject matter of copyright: United States Government works](https://uscode.house.gov/us/usc/119-120/t17/s105/) - The effect of section 105 is intended to place all works of the United States Government, published ...

27. [§105 TITLE 17—COPYRIGHTS Page 20](https://www.govinfo.gov/content/pkg/USCODE-2014-title17/pdf/USCODE-2014-title17-chap1-sec105.pdf) - The effect of section 105 is intended to place all works of the United States Government, published ...

28. [OCGA Cert Amicus (final) - Supreme Court](https://www.supremecourt.gov/DocketPDF/18/18-1150/95464/20190404181410383_18-1150.cert.ac.pdf) - The government edicts doctrine holds “that ‘the law,’ whether articulated in judicial opinions or le...

29. [Georgia v. Public.Resource.Org, Inc. | 590 U.S. ___ (2020)](https://supreme.justia.com/cases/federal/us/590/18-1150/) - Under what has been dubbed the government edicts doctrine, officials empowered to speak with the for...

30. [What is construct validity?](https://ebn.bmj.com/content/28/1/38) - *Convergent validity* represents the association between the new measurement tool with other establi...

31. [Evaluating the Construct Validity of Competencies - PMC - NIH](https://pmc.ncbi.nlm.nih.gov/articles/PMC10368597/) - To clarify, convergent validity is established when there is positive and high correlation between m...

32. [Measuring inter-rater reliability for nominal data – which coefficients and confidence intervals are appropriate?](https://pmc.ncbi.nlm.nih.gov/articles/PMC4974794/) - ...28; Collection date 2016.

PMCID: PMC4974794  PMID: 27495131

## Abstract

### Background

Reliab...

33. [arxiv.org › html › 2603Counting on Consensus: Selecting the Right Inter-annotator ...](https://arxiv.org/html/2603.06865) - Krippendorff’s \alpha Krippendorff (2013) is a versatile agreement metric that works for various dat...

34. [Measuring inter-rater reliability for nominal data](https://link.springer.com/article/10.1186/s12874-016-0200-9) - Alpha estimates increased by 15–50 % when using an ordinal scale compared to a nominal one.

35. [Reporting reliability, convergent and discriminant validity with ...](https://link.springer.com/article/10.1007/s10490-023-09871-y?error=cookies_not_supported&code=e811218d-2d72-43aa-9618-c22027bb4f69) - (2009) suggested that there is evidence for convergent validity when all three of the following cond...

36. [Reliability in evaluator-based tests: using simulation-constructed models to determine contextually relevant agreement thresholds](https://pmc.ncbi.nlm.nih.gov/articles/PMC6245899/) - ...appropriate thresholds lack context and are often guided only by arbitrary “rules of thumb” or si...

37. [Krippendorff's alpha - Wikipedia](https://en.wikipedia.org/wiki/Krippendorff's_Alpha) - In the absence of knowledge of the risks of drawing false conclusions from unreliable data, social s...

38. [Inter-Annotator Agreement Explained | Potato](https://www.potatoannotator.com/docs/guides/inter-annotator-agreement) - The thresholds below are the ones conventionally used with alpha in content analysis, where research...

