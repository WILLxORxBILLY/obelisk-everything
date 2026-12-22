# Sources for the Obelisk program design

**Status: PROPOSAL, not ruled.** Companion to [PROGRAM-DESIGN.md](PROGRAM-DESIGN.md) and [THEORY-TEXT-COMPARISON.md](THEORY-TEXT-COMPARISON.md). Order: Will, #hermes [1560166210962722867](https://discord.com/channels/1544765860248555600/1544765940355567696/1560166210962722867), issue [#116](https://github.com/canonicledaddy/canonicle/issues/116).

Library note (Will, [1560171973420777513](https://discord.com/channels/1544765860248555600/1544765940355567696/1560171973420777513): "literally all sources should go to library"): these 102 sources are the first batch for the library catalog of issue [#119](https://github.com/canonicledaddy/canonicle/issues/119). Once they have library ids and Obelisk tags, this file becomes a view over those tags (design section 11.2), not a second list.

## How the sources were checked

- Retrieval date: 2026-10-15 (CDT).
- Identity: every external source was checked against the Crossref API (DOI), the arXiv API (arXiv identifier) or the fetched page itself (web pages). Three identifiers that failed to resolve or pointed to another work were replaced before use.
- Content: for 87 of 102 sources, at least one passage was retrieved and every quotation in this file was checked verbatim (whitespace and case insensitive) against the retrieved text by the citation ledger tool of the `grounded-citations` skill, then checked again by a second script. The retrieved text is either the full or partial text fetched from the link shown, or the abstract returned by the Crossref or arXiv API. Each entry says which.
- The other 15 sources are marked **IDENTITY ONLY**. Their bibliographic record was checked; their content was not read in this pass (pay walls, bot walls or dead mirrors). Any content claim about them in the design is marked as such or limited to what the title states.
- PDF text was extracted locally with `pypdf`. One PDF (Meehl 1978, [6]) has broken word spacing in its text layer; the quotation keeps the retrieved spacing.
- The hosted page-extraction tool was not available in this session (search-only backend), so pages were fetched directly and converted to text locally. No search snippet is used as evidence.
- Comparative findings about human coders (for example [52], [54], [62]) are listed as method sources only. Under Will's standing rule (CONTINUITY.md, decision 5, [1560030763213389965](https://discord.com/channels/1544765860248555600/1544765940355567696/1560030763213389965)), no human-judgment comparison finding is a premise of the design.
- Known checker exception: the citation ledger's draft verifier truncates the DOI of [24] at its literal parenthesis. The full DOI below was compared with the ledger separately and matches.

## Canonicle record used

All paths are at `origin/main` `45d302bb` unless a local path is given. Founder words are Will's, quoted with message ids.

| Record | Path or id | Used for |
|---|---|---|
| Current theory text (program) | [`theory/THEORY.md`](../theory/THEORY.md) | Baseline, comparison, invariance derivation |
| Current theory text (retained record) | `oversight/obelisk/theory/CURRENT-POSITION.md` | Baseline, comparison |
| Theory checkpoint "Nothing decided" | [`theory/README.md`](../theory/README.md), Will [1559399916306956361](https://discord.com/channels/1544765860248555600/1544765940355567696/1559399916306956361) | Status of the folder design |
| Accepted architecture and dependency rules | [`ARCHITECTURE.md`](ARCHITECTURE.md) | Section 7.2 |
| Experiments and applications responsibilities | `experiments/README.md` (canonicle `oversight/experiments/README.md`, not in this repository), `experiments/register/applications/README.md` (canonicle `oversight/experiments/register/applications/README.md`, not in this repository) | Sections 4, 7 |
| Research integration note | [`theory/RESEARCH-INTEGRATION.md`](../theory/RESEARCH-INTEGRATION.md) | Self-duality clarification (comparison K2) |
| Claim map and proofs | [`theory/proofs/CLAIM-MAP.md`](../theory/proofs/CLAIM-MAP.md), [`theory/proofs/claim-map.json`](../theory/proofs/claim-map.json) | Conjecture links, section 2 |
| Formalization status and approved rules | `oversight/obelisk/theory/formalization/STATUS.md`, `formalization/RULES.md` | Baseline; comparison K2, K15 |
| Research pass of 2026-10-11/12 | `oversight/records/obelisk/research-20261012/` (`STATUS.md`, `HYPOTHESES.md`, `EXTENSIONS.md`, `QUESTIONS.md`) | Seed inventory; H1, HY1-HY5, E1-E8, Q1-Q7 |
| Reconciled conjecture | `oversight/records/obelisk/CONJECTURE.md` | Section 7.3 |
| September 23 sealed research | `oversight/records/obelisk/research/sealed-20260923/` (`RESULTS.md`, `semantic-v1/RESULTS.md`, `semantic-v2/RESULTS.md`, `semantic-source-erratum/ERRATUM.md`, `semantic-source-erratum/current-decision-020.md`) | Section 2 baseline; sections 5.5-5.11 |
| Issues | [#44](https://github.com/canonicledaddy/canonicle/issues/44), [#55](https://github.com/canonicledaddy/canonicle/issues/55), [#60](https://github.com/canonicledaddy/canonicle/issues/60) | Seed inventory; placement rule |
| Track B rulings and decision 5 | `CONTINUITY.md` (Track B B1; "Head decisions with Will (2026-10-14)") | Held items; human-judgment rule |
| Ideate: testing corpora | thread 1555710415227584543; Will 1555863687670145025 | Prospective holdout default (section 5.2) |
| Ideate: testing environment | thread 1555712072325664878; Will 1555724894799396937, 1555755794849472633, 1555764581228486727, 1555765457682960407, 1555770669135036517, 1555789466772439153, 1555794952095539211, 1556029081181487206, 1556032268999336047, 1556043280733569136, 1556047044911697962, 1556047770333351988, 1556050085194895481, 1556054856794513429 | Sections 2, 5; local cache `~/.hermes/profiles/ideate/cache/testing-environment-wiki-20261003/model.json` (rooms, lifecycle, corpus roles D/H/Q) |
| Ideate: author meaning | thread 1556492721848328306; Will 1556528729017286717 | Context for text instruments |
| Ideate: units of semantic attribution | thread 1557086221648535663; Will 1557099466039894027, 1557105617796079688, 1557112832787480670, 1557119036448313426 | Deterministic gates; unit hypothesis |
| Ideate: papers and height checks | thread 1555876666113269800; Will 1555939319540097085, 1555941053146595520, 1555942922682376313 | Height inclusion rule; word-detector lesson |
| Fed dual-mandate run 1 (held, not released) | local `~/exports/obelisk-experiments-20261012/fed-dual-mandate/deep-research/real-data-v1/run1/REPORT.md` | Section 2 baseline only |
| Founder-record source | `~/.hermes/profiles/packet-review/packet-catalog/founder-record/<thread>.jsonl` | Verbatim founder lines above |
| Theory-discussion rules | skill `source-faithful-editing`, `references/theory-discussion-rules.md` | Sections 6.3, 8 |
| Semantic exam practice | skill `semantic-exam-preflight` | Sections 5.4, 5.5, 5.10 |

## External sources

Numbers are the citation numbers used in [PROGRAM-DESIGN.md](PROGRAM-DESIGN.md). They follow topic order: philosophy of science (1-10), theory construction and formal modeling (11-18), measurement and validity (19-27), preregistration and blind analysis (28-33), multiverse and robustness (34-37), simulation-based validation (38-42), content-analysis reliability (43-46), text as data (47-55), model-based annotation (56-66), diachronic semantics and invariance (67-74), belief dynamics and cultural evolution (75-87), reproducibility and records (88-98), formal proof practice (99-102).

### [1] Imre Lakatos — Stanford Encyclopedia of Philosophy

- Link: <https://plato.stanford.edu/entries/lakatos>
- Contributes: Hard core, protective belt, progressive and degenerating programmes (P1, P2, section 6). Secondary source for Lakatos.
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://plato.stanford.edu/entries/lakatos/.
- Quote: "It is this protective belt of auxiliary hypotheses which has to bear the brunt of tests and gets adjusted and re-adjusted, or even completely replaced, to defend the thus-hardened core."
- Quote: "Thus a research programme is degenerating if the successive theories do not deliver novel predictions or if the novel predictions that they deliver turn out to be false."

### [2] Falsification and the Methodology of Scientific Research Programmes

- Lakatos · 1970 · Criticism and the Growth of Knowledge
- Link: <https://doi.org/10.1017/CBO9781139171434.009>
- Contributes: Primary source for the methodology of scientific research programmes.
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [3] Karl Popper — Stanford Encyclopedia of Philosophy

- Link: <https://plato.stanford.edu/entries/popper>
- Contributes: Falsifiability and the ad hoc rescue of a theory (P2).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://plato.stanford.edu/entries/popper/.
- Quote: "However, when these predictions were not in fact borne out, the theory was saved from falsification by the addition of ad hoc hypotheses which made it compatible with the facts."

### [4] Underdetermination of Scientific Theory — Stanford Encyclopedia of Philosophy

- Link: <https://plato.stanford.edu/entries/scientific-underdetermination>
- Contributes: Duhem-Quine holism: tests hit groups of hypotheses (P3, section 6.2).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://plato.stanford.edu/entries/scientific-underdetermination/.
- Quote: "the claim that theories or hypotheses can only be subjected to empirical testing in groups or collections, never in isolation."

### [5] Appraising and Amending Theories: The Strategy of Lakatosian Defense and Two Principles that Warrant It

- Meehl · 1990 · Psychological Inquiry
- Link: <https://doi.org/10.1207/s15327965pli0102_1>
- Contributes: Lakatosian defense and the "money in the bank" condition (P4, section 6.2).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://meehl.umn.edu/sites/meehl.umn.edu/files/files/147appraisingamending.pdf.
- Quote: "Defense and amendment of an apparently falsified T are appropriate strategies only when T has accumulated a good track record (“money in the bank”) by making successful or near-miss predictions of low prior probability"

### [6] Theoretical risks and tabular asterisks: Sir Karl, Sir Ronald, and the slow progress of soft psychology.

- Meehl · 1978 · Journal of Consulting and Clinical Psychology
- Link: <https://doi.org/10.1037/0022-006X.46.4.806>
- Contributes: Risky tests and corroboration (P5).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://meehl.umn.edu/sites/meehl.umn.edu/files/files/113theoreticalrisks.pdf.
- Quote: "A th eory is co rroborated to th e ex tent that we have su bjected it to su ch risky tests; the more dangerous tests it h as survived, the bet- ter corrob orated it is."

### [7] Statistical Inference as Severe Testing

- Mayo · 2018
- Link: <https://doi.org/10.1017/9781107286184>
- Contributes: Severe testing requirement (P5, section 5.6).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://www.cambridge.org/core/books/statistical-inference-as-severe-testing/D9DF409EF568090F3F60407FF2B973B2.
- Quote: "if little has been done to rule out flaws in inferring a claim, then it has not passed a severe test."

### [8] Severe Testing as a Basic Concept in a Neyman–Pearson Philosophy of Induction

- Mayo, Spanos · 2006 · The British Journal for the Philosophy of Science
- Link: <https://doi.org/10.1093/bjps/axl003>
- Contributes: Formal severity concept (section 5.6).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [9] Strong Inference

- Platt · 1964 · Science
- Link: <https://doi.org/10.1126/science.146.3642.347>
- Contributes: Strong inference: alternative hypotheses and crucial experiments (P6).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://pages.cs.wisc.edu/~markhill/science64_strong_inference.pdf.
- Quote: "Devising a crucial experiment (or several of them), with alternative possible outcomes, each of which will, as nearly as possible, exclude one or more of the hypotheses"

### [10] The Method of Multiple Working Hypotheses

- Chamberlin · 1965 · Science
- Link: <https://doi.org/10.1126/science.148.3671.754>
- Contributes: Multiple working hypotheses (P6).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [11] Theory Construction Methodology: A Practical Framework for Building Theories in Psychology

- Borsboom, van der Maas, Dalege et al. · 2021 · Perspectives on Psychological Science
- Link: <https://doi.org/10.1177/1745691620969647>
- Contributes: Theory construction methodology; explanatory adequacy against phenomena (section 6.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Fourth, the theorist investigates the explanatory adequacy of the model by formalizing its empirical phenomena and assessing whether it indeed reproduces these phenomena."

### [12] Invisible Hands and Fine Calipers: A Call to Use Formal Theory as a Toolkit for Theory Construction

- Robinaugh, Haslbeck, Ryan et al. · 2021 · Perspectives on Psychological Science
- Link: <https://doi.org/10.1177/1745691620974697>
- Contributes: Formal theory as a toolkit after Meehl (section 6.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "We aim to chart a better path forward for psychological theory by revisiting Meehl’s criticisms, his proposed solution, and the reasons his solution failed to meaningfully change the status of psychological theory."

### [13] Theory Before the Test: How to Build High-Verisimilitude Explanatory Theories in Psychological Science

- van Rooij, Baggio · 2021 · Perspectives on Psychological Science
- Link: <https://doi.org/10.1177/1745691620970604>
- Contributes: Theoretical cycle: plausibility before data (P13).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "We then show how theoretical analyses can endow a theory with minimal plausibility even before contact with empirical data: We call this the theoretical cycle."

### [14] How Computational Modeling Can Force Theory Building in Psychological Science

- Guest, Martin · 2021 · Perspectives on Psychological Science
- Link: <https://doi.org/10.1177/1745691620970585>
- Contributes: Computational modeling forces specification (P13).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "The inherent demands of computational modeling guide us toward better science by forcing us to conceptually analyze, specify, and formalize intuitions that otherwise remain unexamined"

### [15] Why Hypothesis Testers Should Spend Less Time Testing Hypotheses

- Scheel, Tiokhin, Isager et al. · 2021 · Perspectives on Psychological Science
- Link: <https://doi.org/10.1177/1745691620966795>
- Contributes: Derivation chain; measurement and description before hypothesis tests (P3, P7, section 5.5).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://pmc.ncbi.nlm.nih.gov/articles/PMC8273364/.
- Quote: "Forcing researchers to prematurely test hypotheses before they have established a sound “derivation chain” between test and theory is counterproductive."

### [16] Addressing the theory crisis in psychology

- Oberauer, Lewandowsky · 2019 · Psychonomic Bulletin &amp; Review
- Link: <https://doi.org/10.3758/s13423-019-01645-2>
- Contributes: Formalize theories as computational models (P13).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://link.springer.com/article/10.3758/s13423-019-01645-2.
- Quote: "A strong link between theories and hypotheses is best achieved by formalizing theories as computational models."

### [17] The generalizability crisis

- Yarkoni · 2022 · Behavioral and Brain Sciences
- Link: <https://doi.org/10.1017/S0140525X20001685>
- Contributes: Verbal and statistical forms of a hypothesis must match (section 6.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "The validity of the move from qualitative to quantitative analysis depends on the verbal and statistical expressions of a hypothesis being closely aligned"
- Quote: "that the two must refer to roughly the same set of hypothetical observations"

### [18] Models Are Stupid, and We Need More of Them

- Smaldino · 2017 · Computational Social Psychology
- Link: <https://doi.org/10.4324/9781315173726-14>
- Contributes: A model as a logical engine from assumptions to conclusions (section 6.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://smaldino.com/wp/wp-content/uploads/2017/01/Smaldino2017-ModelsAreStupid.pdf.
- Quote: "a model is a logical engine for turning assumptions into conclusions."

### [19] Construct validity in psychological tests.

- Cronbach, Meehl · 1955 · Psychological Bulletin
- Link: <https://doi.org/10.1037/h0040957>
- Contributes: Construct validity; nomological network (section 6.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://psychclassics.yorku.ca/Cronbach/construct.htm.
- Quote: "We shall refer to the interlocking system of laws which constitute a theory as a nomological network"

### [20] Validity of psychological assessment: Validation of inferences from persons' responses and performances as scientific inquiry into score meaning.

- Messick · 1995 · American Psychologist
- Link: <https://doi.org/10.1037/0003-066X.50.9.741>
- Contributes: Unified validity framework (section 6.3; content not reread).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [21] The Concept of Validity.

- Borsboom, Mellenbergh, van Heerden · 2004 · Psychological Review
- Link: <https://doi.org/10.1037/0033-295X.111.4.1061>
- Contributes: Causal concept of validity (section 6.3; content not reread).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [22] On the Theory of Scales of Measurement

- Stevens · 1946 · Science
- Link: <https://doi.org/10.1126/science.103.2684.677>
- Contributes: Scale types (section 5.3).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [23] Quantitative science and the definition of measurement in psychology

- Michell · 1997 · British Journal of Psychology
- Link: <https://doi.org/10.1111/j.2044-8295.1997.tb02641.x>
- Contributes: Showing an attribute is quantitative is a scientific task (P7, section 5.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "It is argued that establishing quantitative science involves two research tasks: the scientific one of showing that the relevant attribute is quantitative; and the instrumental one of constructing procedures for numerically estimating magnitudes."

### [24] Simultaneous conjoint measurement: A new type of fundamental measurement

- Luce, Tukey · 1964 · Journal of Mathematical Psychology
- Link: <https://doi.org/10.1016/0022-2496(64)90015-X>
- Contributes: Conjoint measurement as a route to test quantitative structure (section 5.3).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [25] Measurement Schmeasurement: Questionable Measurement Practices and How to Avoid Them

- Flake, Fried · 2020 · Advances in Methods and Practices in Psychological Science
- Link: <https://doi.org/10.1177/2515245920952393>
- Contributes: Questionable measurement practices (P7).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "we define questionable measurement practices (QMPs) as decisions researchers make that raise doubts about the validity of the measures, and ultimately the validity of study conclusions."

### [26] Measurement Validity: A Shared Standard for Qualitative and Quantitative Research

- Adcock, Collier · 2001 · American Political Science Review
- Link: <https://doi.org/10.1017/S0003055401003100>
- Contributes: Separate measurement issues from concept disputes (P8).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Second, we underscore the need to draw a clear distinction between measurement issues and disputes about concepts."

### [27] Measurement and Fairness

- Abigail Z. Jacobs, Hanna Wallach · 2019 · arXiv
- Link: <https://arxiv.org/abs/1912.05511>
- Contributes: Measurement modeling for computational constructs (P8).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "This process, which necessarily involves making assumptions, introduces the potential for mismatches between the theoretical understanding of the construct purported to be measured and its operationalization."

### [28] The preregistration revolution

- Nosek, Ebersole, DeHaven et al. · 2018 · Proceedings of the National Academy of Sciences
- Link: <https://doi.org/10.1073/pnas.1708274114>
- Contributes: Preregistration separates prediction from postdiction (P9).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Preregistration distinguishes analyses and outcomes that result from predictions from those that result from postdictions."

### [29] The past, present and future of Registered Reports

- Chambers, Tzavella · 2021 · Nature Human Behaviour
- Link: <https://doi.org/10.1038/s41562-021-01193-7>
- Contributes: Registered Reports: review and acceptance before research (section 5.5).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://www.nature.com/articles/s41562-021-01193-7.
- Quote: "Registered Reports are a form of empirical publication in which study proposals are peer reviewed and pre-accepted before research is undertaken."

### [30] False-Positive Psychology

- Simmons, Nelson, Simonsohn · 2011 · Psychological Science
- Link: <https://doi.org/10.1177/0956797611417632>
- Contributes: Analytic flexibility inflates false positives (P9).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "flexibility in data collection, analysis, and reporting dramatically increases actual false-positive rates."

### [31] Gelman & Loken (2013), The garden of forking paths

- Link: <http://www.stat.columbia.edu/~gelman/research/unpublished/forking.pdf>
- Contributes: Forking paths without fishing (P9).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from http://www.stat.columbia.edu/~gelman/research/unpublished/forking.pdf.
- Quote: "Researcher degrees of freedom can lead to a multiple comparisons problem, even in settings where researchers perform only a single analysis on their data."

### [32] Blind analysis: Hide results to seek the truth

- MacCoun, Perlmutter · 2015 · Nature
- Link: <https://doi.org/10.1038/526187a>
- Contributes: Blind analysis outside physics (P9).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://www.nature.com/articles/526187a.
- Quote: "More fields should, like particle physics, adopt blind analysis to thwart bias"

### [33] BLIND ANALYSIS IN NUCLEAR AND PARTICLE PHYSICS

- Klein, Roodman · 2005 · Annual Review of Nuclear and Particle Science
- Link: <https://doi.org/10.1146/annurev.nucl.55.090704.151521>
- Contributes: Blind analysis in nuclear and particle physics (P9, rung 5).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "A blind analysis avoids the possibility of experimenters biasing their result toward their own preconceptions by preventing them from knowing the answer until the analysis is complete."

### [34] Increasing Transparency Through a Multiverse Analysis

- Steegen, Tuerlinckx, Gelman et al. · 2016 · Perspectives on Psychological Science
- Link: <https://doi.org/10.1177/1745691616658637>
- Contributes: Multiverse analysis (P10).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "researchers could perform a multiverse analysis, which involves performing all analyses across the whole set of alternatively processed data sets corresponding to a large set of reasonable scenarios."

### [35] Specification curve analysis

- Simonsohn, Simmons, Nelson · 2020 · Nature Human Behaviour
- Link: <https://doi.org/10.1038/s41562-020-0912-z>
- Contributes: Specification curve analysis (P10).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://www.nature.com/articles/s41562-020-0912-z.
- Quote: "we introduce specification curve analysis, which consists of three steps: (1) identifying the set of theoretically justified, statistically valid and non-redundant specifications; (2) displaying the results graphically, allowing readers to identify consequential specifications decisions; and (3) conducting joint inference across all specifications."

### [36] Many Analysts, One Data Set: Making Transparent How Variations in Analytic Choices Affect Results

- Silberzahn, Uhlmann, Martin et al. · 2018 · Advances in Methods and Practices in Psychological Science
- Link: <https://doi.org/10.1177/2515245917747646>
- Contributes: Many analysts, one data set (P10).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Twenty teams (69%) found a statistically significant positive effect, and 9 teams (31%) did not observe a significant relationship."

### [37] Robustness Analysis

- Weisberg · 2006 · Philosophy of Science
- Link: <https://doi.org/10.1086/518628>
- Contributes: Robustness analysis and robust theorems (section 5.7, 6.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Modelers often rely on robustness analysis, the search for predictions common to several independent models."
- Quote: "such theorems have a degree of confirmation, despite the lack of direct empirical evidence for their truth."

### [38] Validating Bayesian Inference Algorithms with Simulation-Based Calibration

- Sean Talts, Michael Betancourt, Daniel Simpson et al. · 2018 · arXiv
- Link: <https://arxiv.org/abs/1804.06788>
- Contributes: Simulation-based calibration (rung 2, section 5.12).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "This procedure not only identifies inaccurate computation and inconsistencies in model implementations but also provides graphical summaries that can indicate the nature of the problems that arise."

### [39] Validation of Software for Bayesian Models Using Posterior Quantiles

- Cook, Gelman, Rubin · 2006 · Journal of Computational and Graphical Statistics
- Link: <https://doi.org/10.1198/106186006X136976>
- Contributes: Simulation-based software validation (rung 1).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from http://www.stat.columbia.edu/~gelman/research/published/Cook_Software_Validation.pdf.
- Quote: "This article presents a simulation-based method designed to establish the computa- tional correctness of software"

### [40] Bayesian Workflow

- Andrew Gelman, Aki Vehtari, Daniel Simpson et al. · 2020 · arXiv
- Link: <https://arxiv.org/abs/2011.01808>
- Contributes: Iterative modeling workflow with checking and validation (background for rungs 1-2).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "Beyond inference, the workflow also includes iterative model building, model checking, validation and troubleshooting of computational problems"

### [41] Ten simple rules for the computational modeling of behavioral data

- Wilson, Collins · 2019 · eLife
- Link: <https://doi.org/10.7554/eLife.49547>
- Contributes: Parameter and model recovery in computational modeling (rung 2, section 5.12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "By fitting models to experimental data we can probe the algorithms underlying behavior, find neural correlates of computational variables and better understand the effects of drugs, illness and interventions."

### [42] The frontier of simulation-based inference

- Kyle Cranmer, Johann Brehmer, Gilles Louppe · 2019 · arXiv
- Link: <https://arxiv.org/abs/1911.01429>
- Contributes: Simulation-based inference (rung 2).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "Finally, we describe how the frontier is expanding so that a broad audience can appreciate the profound change these developments may have on science."

### [43] Reliability in Content Analysis.

- Krippendorff · 2004 · Human Communication Research
- Link: <https://doi.org/10.1111/j.1468-2958.2004.tb00738.x>
- Contributes: Reliability in content analysis (section 5.4).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [44] Answering the Call for a Standard Reliability Measure for Coding Data

- Hayes, Krippendorff · 2007 · Communication Methods and Measures
- Link: <https://doi.org/10.1080/19312450709336664>
- Contributes: Krippendorff's alpha as a standard reliability measure (section 5.4).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [45] Inter-Coder Agreement for Computational Linguistics

- Artstein, Poesio · 2008 · Computational Linguistics
- Link: <https://doi.org/10.1162/coli.07-034-R2>
- Contributes: Agreement coefficients for corpus annotation (section 5.4).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "argues that weighted, alpha-like coefficients, traditionally less used than kappa-like measures in computational linguistics, may be more appropriate for many corpus annotation tasks"

### [46] On the Reliability of Unitizing Continuous Data

- Krippendorff · 1995 · Sociological Methodology
- Link: <https://doi.org/10.2307/271061>
- Contributes: Reliability of unitizing (section 5.4; expression units).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [47] Text as Data: The Promise and Pitfalls of Automatic Content Analysis Methods for Political Texts

- Grimmer, Stewart · 2013 · Political Analysis
- Link: <https://doi.org/10.1093/pan/mps028>
- Contributes: Text-as-data methods need problem-specific validation (background, section 5.4).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "they are no substitute for careful thought and close reading and require extensive and problem-specific validation."

### [48] How to make causal inferences using texts

- Egami, Fong, Grimmer et al. · 2022 · Science Advances
- Link: <https://doi.org/10.1126/sciadv.abg2652>
- Contributes: Split-sample workflow for discovered text measures (background for D/H roles).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "To address these risks, we introduce a split-sample workflow for making rigorous causal inferences with discovered measures as treatments or outcomes."

### [49] Topics, Concepts, and Measurement: A Crowdsourced Procedure for Validating Topics as Measures

- Ying, Montgomery, Stewart · 2022 · Political Analysis
- Link: <https://doi.org/10.1017/pan.2021.33>
- Contributes: Validating topics as measures (background, section 5.4).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "When applied in social science research, however, they are commonly used for measurement, a task that requires careful validation to ensure that the model outputs actually capture the desired concept of interest."

### [50] Extracting Policy Positions from Political Texts Using Words as Data

- LAVER, BENOIT, GARRY · 2003 · American Political Science Review
- Link: <https://doi.org/10.1017/S0003055403000698>
- Contributes: Reference texts with known positions (rung 3, section 5.4).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://www.kenbenoit.net/pdfs/WORDSCORESAPSR.pdf.
- Quote: "All we do know about the virgin texts is the words we find in them, which we compare to the words we have observed in reference texts with “known” policy positions."

### [51] A Scaling Model for Estimating Time‐Series Party Positions from Texts

- Slapin, Proksch · 2008 · American Journal of Political Science
- Link: <https://doi.org/10.1111/j.1540-5907.2008.00338.x>
- Contributes: Time-series positions from texts (section 5.4).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Recent advances in computational content analysis have provided scholars promising new ways for estimating party positions."

### [52] A Pairwise Comparison Framework for Fast, Flexible, and Reliable Human Coding of Political Texts

- CARLSON, MONTGOMERY · 2017 · American Political Science Review
- Link: <https://doi.org/10.1017/S0003055417000302>
- Contributes: Pairwise comparison coding (method source only; comparative human findings not used).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "In this letter, we build on past efforts by developing and validating a crowdsourced pairwise comparison framework for encoding political texts that combines the human ability to understand natural language with the ability of computers to aggregate data into reliable measures while ameliorating concerns about the biases and unreliability of non-expert human coders."

### [53] Rank Analysis of Incomplete Block Designs: I. The Method of Paired Comparisons

- Bradley, Terry · 1952 · Biometrika
- Link: <https://doi.org/10.2307/2334029>
- Contributes: Paired-comparison model (background for pairwise scales).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [54] Crowd-sourced Text Analysis: Reproducible and Agile Production of Political Data

- BENOIT, CONWAY, LAUDERDALE et al. · 2016 · American Political Science Review
- Link: <https://doi.org/10.1017/S0003055416000058>
- Contributes: Crowd-sourced text coding (method source only; comparative human findings not used).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Using crowd-sourcing to distribute text for reading and interpretation by massive numbers of nonexperts, we generate results comparable to those using experts to read and interpret the same texts, but do so far more quickly and flexibly."

### [55] Text as Data

- Gentzkow, Kelly, Taddy · 2019 · Journal of Economic Literature
- Link: <https://doi.org/10.1257/jel.20181020>
- Contributes: Text as data in economics (background).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "We discuss the features that make text different from other forms of data, offer a practical overview of relevant statistical methods, and survey a variety of applications."

### [56] Automated Annotation with Generative AI Requires Validation

- Nicholas Pangakis, Samuel Wolken, Neil Fasching · 2023 · arXiv
- Link: <https://arxiv.org/abs/2306.00176>
- Contributes: LLM annotation varies by task and needs validation (P11, section 5.1 conflict).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "their performance varies across annotation tasks due to prompt quality, text data idiosyncrasies, and conceptual difficulty."
- Quote: "we argue that any automated annotation process using an LLM must validate the LLM's performance against labels generated by humans."

### [57] Testing the Reliability of ChatGPT for Text Annotation and Classification: A Cautionary Remark

- Michael V. Reiss · 2023 · arXiv
- Link: <https://arxiv.org/abs/2304.11085>
- Contributes: LLM output non-determinism (P11).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "ChatGPT is non-deterministic which means that, as with human coders, identical input can lead to different outputs."

### [58] Large Language Model Hacking: Quantifying the Hidden Risks of Using LLMs for Text Annotation

- Joachim Baumann, Paul Röttger, Aleksandra Urman et al. · 2025 · arXiv
- Link: <https://arxiv.org/abs/2509.08825>
- Contributes: LLM hacking: configuration choices change conclusions (P11, section 5.10).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "We call this phenomenon where configuration choices lead to incorrect conclusions LLM hacking."

### [59] Best Practices for Text Annotation with Large Language Models

- Petter Törnberg · 2024 · arXiv
- Link: <https://arxiv.org/abs/2402.05129>
- Contributes: LLM annotation best practices (section 5.10).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "However, the rapid growth of the field has meant that LLM-based annotation has become something of an academic Wild West: the lack of established practices and standards has led to concerns about the quality and validity of research."

### [60] Codebook LLMs: Evaluating LLMs as Measurement Tools for Political Science Concepts

- Andrew Halterman, Katherine A. Keith · 2024 · arXiv
- Link: <https://arxiv.org/abs/2407.10747>
- Contributes: Codebook adherence of LLMs (section 5.10).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "there is limited empirical evidence on whether "off-the-shelf" LLMs faithfully follow real-world codebook operationalizations and measure complex political constructs with sufficient accuracy."

### [61] Can Large Language Models Transform Computational Social Science?

- Caleb Ziems, William Held, Omar Shaikh et al. · 2023 · arXiv
- Link: <https://arxiv.org/abs/2305.03514>
- Contributes: LLMs for computational social science (section 5.10).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "If zero-shot LLMs can also reliably classify and explain social phenomena like persuasiveness and political ideology, then LLMs could augment the Computational Social Science (CSS) pipeline in important ways."

### [62] ChatGPT outperforms crowd workers for text-annotation tasks

- Gilardi, Alizadeh, Kubli · 2023 · Proceedings of the National Academy of Sciences
- Link: <https://doi.org/10.1073/pnas.2305016120>
- Contributes: LLM versus crowd annotation (method source only; comparative human findings not used).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Across the four datasets, the zero-shot accuracy of ChatGPT exceeds that of crowd workers by about 25 percentage points on average, while ChatGPT’s intercoder agreement exceeds that of both crowd workers and trained annotators for all tasks."

### [63] Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena

- Lianmin Zheng, Wei-Lin Chiang, Ying Sheng et al. · 2023 · arXiv
- Link: <https://arxiv.org/abs/2306.05685>
- Contributes: LLM-as-judge biases (P11, section 5.10).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "We examine the usage and limitations of LLM-as-a-judge, including position, verbosity, and self-enhancement biases, as well as limited reasoning ability"

### [64] Using Imperfect Surrogates for Downstream Inference: Design-based Supervised Learning for Social Science Applications of Large Language Models

- Naoki Egami, Musashi Hinck, Brandon M. Stewart et al. · 2023 · arXiv
- Link: <https://arxiv.org/abs/2306.04746>
- Contributes: Design-based supervised learning with imperfect surrogate labels (P11, section 5.10).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "However, like other scalable ways of producing annotations, such surrogate labels are often imperfect and biased."
- Quote: "surrogate labels are often imperfect and biased"

### [65] Prediction-Powered Inference

- Anastasios N. Angelopoulos, Stephen Bates, Clara Fannjiang et al. · 2023 · arXiv
- Link: <https://arxiv.org/abs/2301.09633>
- Contributes: Prediction-powered inference (P11, section 5.10).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "without making any assumptions on the machine-learning algorithm that supplies the predictions."

### [66] Why open-source generative AI models are an ethical way forward for science

- Spirling · 2023 · Nature
- Link: <https://doi.org/10.1038/d41586-023-01295-4>
- Contributes: Open models for reproducibility (section 5.10).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://www.nature.com/articles/d41586-023-01295-4.
- Quote: "Researchers should avoid the lure of proprietary models and develop transparent large language models to ensure reproducibility."

### [67] Diachronic Word Embeddings Reveal Statistical Laws of Semantic Change

- William L. Hamilton, Jure Leskovec, Dan Jurafsky · 2016 · arXiv
- Link: <https://arxiv.org/abs/1605.09096>
- Contributes: Evaluate semantic-change methods against known historical changes (section 5.9).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "We develop a robust methodology for quantifying semantic change by evaluating word embeddings (PPMI, SVD, word2vec) against known historical changes."

### [68] Diachronic word embeddings and semantic shifts: a survey

- Andrey Kutuzov, Lilja Øvrelid, Terrence Szymanski et al. · 2018 · arXiv
- Link: <https://arxiv.org/abs/1806.03537>
- Contributes: Survey of diachronic embeddings (section 5.9).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "Recent years have witnessed a surge of publications aimed at tracing temporal changes in lexical semantics using distributional methods, particularly prediction-based word embedding models."

### [69] SemEval-2020 Task 1: Unsupervised Lexical Semantic Change Detection

- Dominik Schlechtweg, Barbara McGillivray, Simon Hengchen et al. · 2020 · arXiv
- Link: <https://arxiv.org/abs/2007.11464>
- Contributes: Evaluation as the main problem of semantic change detection (section 5.9).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "Evaluation is currently the most pressing problem in Lexical Semantic Change detection, as no gold standards are available to the community, which hinders progress."
- Quote: "Evaluation is currently the most pressing problem in Lexical Semantic Change detection"

### [70] Dubossarsky, Weinshall & Grossman (2017), Outta Control: Laws of Semantic Change and Inherent Biases in Word Representation Models (EMNLP)

- Link: <https://aclanthology.org/D17-1118>
- Contributes: Matched no-change control conditions (sections 5.6, 5.9).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://aclanthology.org/D17-1118/.
- Quote: "Our claim is that in order to validate a putative law of semantic change, the effect should be observed in the genuine condition but absent or reduced in a suitably matched control condition, in which no change can possibly have taken place."

### [71] A Timely Intervention: Tracking the Changing Meanings of Political Concepts with Word Vectors

- Rodman · 2020 · Political Analysis
- Link: <https://doi.org/10.1017/pan.2019.23>
- Contributes: Changing meanings in small political corpora (section 5.9).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Yet successes with this method have largely been confined to massive corpora where the meanings of words are presumed to be fixed."

### [72] Measurement Invariance, Factor Analysis and Factorial Invariance

- Meredith · 1993 · Psychometrika
- Link: <https://doi.org/10.1007/BF02294825>
- Contributes: Measurement invariance levels (section 5.9).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Implications for item and test bias are developed and it is argued that item or test bias probably depends on the existence of latent variables that are irrelevant to the primary goal of test constructers."
- Quote: "Several concepts are introduced and defined: measurement invariance, structural bias, weak measurement invariance, strong factorial invariance, and strict factorial invariance."

### [73] A Review and Synthesis of the Measurement Invariance Literature: Suggestions, Practices, and Recommendations for Organizational Research

- Vandenberg, Lance · 2000 · Organizational Research Methods
- Link: <https://doi.org/10.1177/109442810031002>
- Contributes: Invariance as a prerequisite for cross-group comparison (section 5.9).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "The establishment of measurement invariance across groups is a logical prerequisite to conducting substantive cross-group comparisons"

### [74] Measurement invariance conventions and reporting: The state of the art and future directions for psychological research

- Putnick, Bornstein · 2016 · Developmental Review
- Link: <https://doi.org/10.1016/j.dr.2016.06.004>
- Contributes: Invariance across groups and time; configural, metric, scalar (section 5.9).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://pmc.ncbi.nlm.nih.gov/articles/PMC5145197/.
- Quote: "Measurement invariance assesses the psychometric equivalence of a construct across groups or across time."
- Quote: "Most tests of measurement invariance include configural, metric, and scalar steps"

### [75] Statistical physics of social dynamics

- Claudio Castellano, Santo Fortunato, Vittorio Loreto · 2007 · arXiv
- Link: <https://arxiv.org/abs/0710.3256>
- Contributes: Statistical physics of social dynamics (section 5.12).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "Here we review the state of the art by focusing on a wide list of topics ranging from opinion, cultural and language dynamics to crowd behavior, hierarchy formation, human dynamics, social spreading."

### [76] Mixing beliefs among interacting agents

- Deffuant, Neau, Amblard et al. · 2000 · Advances in Complex Systems
- Link: <https://doi.org/10.1142/s0219525900000078>
- Contributes: Bounded-confidence opinion dynamics (section 5.12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "High thresholds yield convergence of opinions towards an average opinion, whereas low thresholds result in several opinion clusters"

### [77] Hegselmann & Krause (2002), Opinion dynamics and bounded confidence: models, analysis and simulation (JASSS 5(3))

- Link: <https://www.jasss.org/5/3/2.html>
- Contributes: Bounded-confidence models (section 5.12).
- Verification: IDENTITY ONLY: bibliographic record checked (fetched page). Content not read in this pass; any content claim is unverified.

### [78] The Dissemination of Culture

- Axelrod · 1997 · Journal of Conflict Resolution
- Link: <https://doi.org/10.1177/0022002797041002001>
- Contributes: Local convergence and global polarization (section 5.12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "The model illustrates how local convergence can generate global polarization."

### [79] Flache et al. (2017), Models of Social Influence: Towards the Next Frontiers (JASSS 20(4))

- Link: <https://www.jasss.org/20/4/2.html>
- Contributes: Imbalance of theory and empirical work in social influence models (section 5.12, risks).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://www.jasss.org/20/4/2.html.
- Quote: "Second, the field suffers from a strong imbalance between a proliferation of theoretical studies and a dearth of empirical work."

### [80] Integrating social and cognitive aspects of belief dynamics: towards a unifying framework

- Galesic, Olsson, Dalege et al. · 2021 · Journal of The Royal Society Interface
- Link: <https://doi.org/10.1098/rsif.2020.0857>
- Contributes: Unifying framework for belief dynamics (section 5.12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "We then outline a unifying quantitative framework that enables theoretical and empirical comparisons of different belief dynamic models."
- Quote: "enables theoretical and empirical comparisons of different belief dynamic models"

### [81] Towards a unified science of cultural evolution

- Mesoudi, Whiten, Laland · 2006 · Behavioral and Brain Sciences
- Link: <https://doi.org/10.1017/S0140525X06009083>
- Contributes: Cultural evolution methods (section 5.12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "Existing approaches within anthropology and archaeology demonstrate a good match with the macroevolutionary methods of systematics, paleobiology, and biogeography, whereas mathematical models derived from population genetics have been successfully developed to study cultural microevolution."

### [82] Seshat: The Global History Databank

- Turchin, Brennan, Currie et al. · 2015 · Cliodynamics: The Journal of Quantitative History and Cultural Evolution
- Link: <https://doi.org/10.21237/C7clio6127917>
- Contributes: Systematic historical data for testing theories of cultural evolution (background for long horizon).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "The vast amount of knowledge about past human societies has not been systematically organized and, therefore, remains inaccessible for empirically testing theories about cultural evolution and historical dynamics."

### [83] Quantitative Analysis of Culture Using Millions of Digitized Books

- Michel, Shen, Aiden et al. · 2011 · Science
- Link: <https://doi.org/10.1126/science.1199644>
- Contributes: Quantitative analysis of culture from digitized books (background).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [84] Pattern-Oriented Modeling of Agent-Based Complex Systems: Lessons from Ecology

- Grimm, Revilla, Berger et al. · 2005 · Science
- Link: <https://doi.org/10.1126/science.1116681>
- Contributes: Pattern-oriented modeling (section 5.12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "This strategy provides a unifying framework for decoding the internal organization of agent-based complex systems"
- Quote: "No general framework for designing, testing, and analyzing bottom-up models has yet been established, but recent advances in ecological modeling have come together in a general strategy we call pattern-oriented modeling."

### [85] Grimm et al. (2020), The ODD protocol for describing agent-based and other simulation models: a second update (JASSS 23(2))

- Link: <https://www.jasss.org/23/2/7.html>
- Contributes: ODD protocol for model description (section 5.12).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://www.jasss.org/23/2/7.html.
- Quote: "The Overview, Design concepts and Details (ODD) protocol for describing Individual- and Agent-Based Models (ABMs) is now widely accepted and used to document such models in journal articles."

### [86] Towards better modelling and decision support: Documenting model development, testing, and analysis using TRACE

- Grimm, Augusiak, Focks et al. · 2014 · Ecological Modelling
- Link: <https://doi.org/10.1016/j.ecolmodel.2014.01.018>
- Contributes: TRACE documentation of model development and testing (background for record forms).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [87] Windrum, Fagiolo & Moneta (2007), Empirical Validation of Agent-Based Models: Alternatives and Prospects (JASSS 10(2))

- Link: <https://www.jasss.org/10/2/8.html>
- Contributes: Empirical validation problems of agent-based models (section 5.12).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://www.jasss.org/10/2/8.html.
- Quote: "This paper identifies a set of fundamental validation problems faced by all those engaged in agent-based (AB) economics"

### [88] Ten Simple Rules for Reproducible Computational Research

- Sandve, Nekrutenko, Taylor et al. · 2013 · PLoS Computational Biology
- Link: <https://doi.org/10.1371/journal.pcbi.1003285>
- Contributes: Keep track of how each result was produced (P12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003285.
- Quote: "Rule 1: For Every Result, Keep Track of How It Was Produced"

### [89] A Quick Guide to Organizing Computational Biology Projects

- Noble · 2009 · PLoS Computational Biology
- Link: <https://doi.org/10.1371/journal.pcbi.1000424>
- Contributes: Chronological project organization and lab notebook (P12, dated experiment folders).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1000424.
- Quote: "In parallel with this chronological directory structure, I find it useful to maintain a chronologically organized lab notebook."

### [90] Ten Simple Rules for a Computational Biologist’s Laboratory Notebook

- Schnell · 2015 · PLOS Computational Biology
- Link: <https://doi.org/10.1371/journal.pcbi.1004385>
- Contributes: Lab notebook practice (P12).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1004385.
- Quote: "A lab notebook is an important tool for good record-keeping, research management, to protect intellectual property and prevent fraud"

### [91] Good enough practices in scientific computing

- Wilson, Bryan, Cranston et al. · 2017 · PLOS Computational Biology
- Link: <https://doi.org/10.1371/journal.pcbi.1005510>
- Contributes: Good enough practices in scientific computing (P12, P14).
- Verification: IDENTITY ONLY: bibliographic record checked (Crossref API record). Content not read in this pass; any content claim is unverified.

### [92] The FAIR Guiding Principles for scientific data management and stewardship

- Wilkinson, Dumontier, Aalbersberg et al. · 2016 · Scientific Data
- Link: <https://doi.org/10.1038/sdata.2016.18>
- Contributes: FAIR data principles (background for record forms).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "A diverse set of stakeholders—representing academia, industry, funding agencies, and scholarly publishers—have come together to design and jointly endorse a concise and measureable set of principles that we refer to as the FAIR Data Principles."

### [93] Nygard (2011), Documenting Architecture Decisions

- Link: <https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions>
- Contributes: Decision records; superseded, not deleted (P12, theory-change form).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions.
- Quote: "If a decision is reversed, we will keep the old one around, but mark it as superseded."

### [94] Datasheets for Datasets

- Timnit Gebru, Jamie Morgenstern, Briana Vecchione et al. · 2018 · arXiv
- Link: <https://arxiv.org/abs/1803.09010>
- Contributes: Datasheets (instrument card form).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "we propose that every dataset be accompanied with a datasheet that documents its motivation, composition, collection process, recommended uses, and so on."

### [95] Model Cards for Model Reporting

- Margaret Mitchell, Simone Wu, Andrew Zaldivar et al. · 2018 · arXiv
- Link: <https://arxiv.org/abs/1810.03993>
- Contributes: Model cards (instrument card form).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "Model cards are short documents accompanying trained machine learning models that provide benchmarked evaluation in a variety of conditions, such as across different cultural, demographic, or phenotypic groups (e.g., race, geographic location, sex, Fitzpatrick skin type) and intersectional groups (e.g., age and race, or sex and Fitzpatrick skin type) that are relevant to the intended application d"
- Quote: "provide benchmarked evaluation in a variety of conditions"

### [96] What is replication?

- Nosek, Errington · 2020 · PLOS Biology
- Link: <https://doi.org/10.1371/journal.pbio.3000691>
- Contributes: Definition of replication (section 5.8).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against text fetched from https://journals.plos.org/plosbiology/article?id=10.1371/journal.pbio.3000691.
- Quote: "We propose that replication is a study for which any outcome would be considered diagnostic evidence about a claim from prior research."

### [97] Estimating the reproducibility of psychological science

- Open Science Collaboration · 2015 · Science
- Link: <https://doi.org/10.1126/science.aac4716>
- Contributes: Large-scale replication rate (section 5.8).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "describe the replication of 100 experiments reported in papers published in 2008 in three high-ranking psychology journals."
- Quote: "they find that about one-third to one-half of the original findings were also observed in the replication study."

### [98] Do Frequency Representations Eliminate Conjunction Effects? An Exercise in Adversarial Collaboration

- Mellers, Hertwig, Kahneman · 2001 · Psychological Science
- Link: <https://doi.org/10.1111/1467-9280.00350>
- Contributes: Adversarial collaboration (section 6.3).
- Verification: VERIFIED: identity (Crossref API record); quoted text checked verbatim against the abstract in the Crossref API record.
- Quote: "The approach requires both parties to agree on empirical tests for resolving a dispute and to conduct these tests with the help of an arbiter."

### [99] The Lean mathematical library

- The mathlib Community · 2019 · arXiv
- Link: <https://arxiv.org/abs/1910.09336>
- Contributes: Organization of a large Lean library (section 8).
- Verification: VERIFIED: identity (arXiv API record); quoted text checked verbatim against the abstract in the arXiv API record.
- Quote: "Among proof assistant libraries, it is distinguished by its dependently typed foundations, focus on classical mathematics, extensive hierarchy of structures, use of large- and small-scale automation, and distributed organization."
- Quote: "We explain the architecture and design decisions of the library and the social organization that has led us here."

### [100] Massot, leanblueprint (plasTeX plugin to build formalization blueprints)

- Link: <https://github.com/PatrickMassot/leanblueprint>
- Contributes: Blueprint dependency graphs for Lean projects (section 8).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://github.com/PatrickMassot/leanblueprint.
- Quote: "This information is used to create the dependency graph."

### [101] Lean community (2022), Completion of the Liquid Tensor Experiment

- Link: <https://leanprover-community.github.io/blog/posts/lte-final>
- Contributes: Blueprint-driven completion of a large Lean project (section 8).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://leanprover-community.github.io/blog/posts/lte-final/.
- Quote: "The blueprint for the project can be found here and the formalization itself is available on GitHub ."

### [102] Buzzard et al., Fermat’s Last Theorem formalisation project (Lean)

- Link: <https://imperialcollegelondon.github.io/FLT>
- Contributes: Ongoing multi-author Lean project with a blueprint (section 8).
- Verification: VERIFIED: identity (fetched page); quoted text checked verbatim against text fetched from https://imperialcollegelondon.github.io/FLT/.
- Quote: "An ongoing multi-author open source project to formalise a proof of Fermat’s Last Theorem in the Lean theorem prover."
