# PLACE: which statement is A, is it in force, and where does an observed thing sit (agent-written, 2026-11-11)

Reader: PLACE. Cluster: gaps (i) and (ii). Everything below is agent-written; read-depth marks on every source.
threadC (embedding geometry, Lorentzian MDS, membership-fraction coordinates, generality-by-sum) is not repeated;
this file concentrates on what the record's own structure gives without a reader.

## Findings

1. **"In force" has a usable operational test that works outside human society: is a departure corrected?**
   Perceptual control theory's Test for the Controlled Variable says a system controls a variable if
   disturbances to it are opposed, and that observers routinely misread controlled behaviour unless they apply a
   disturbance [Marken et al. 2013, ABSTRACT; Mansell et al. 2019, ABSTRACT; Parker et al. 2020, ABSTRACT]. The
   legal literature reaches the same two-key shape from the other side: a provision is in force when it is in the
   text (de jure) *and* practice complies (de facto); the Comparative Constitutional Compliance Database codes
   exactly this pair for 175 countries, 1900-2020 [Gutmann et al. 2023, ABSTRACT], and desuetude names the case of
   a text on the books whose violations go uncorrected [Encarnacion 2006, ABSTRACT]. Record-native versions exist:
   a moderator removal, a reverted edit, an archived package, a struck-down statute. Proposed test: A is in force in
   a window if departures from A are corrected faster (higher hazard) than departures from a matched rule that is
   not A. It needs no placement.

2. **Sanction traces cannot see an A that nobody violates.** Chandrasekharan et al. state it outright: their
   classifiers learn only norms that are actively enforced; "passive norms" that no one has thought to violate are
   blind spots [Chandrasekharan et al. 2018, PART]. For the model this matters most at the top: the most
   constitutive, most taken-for-granted statement may leave the fewest corrections. So "no corrections seen" must
   never be read as "not in force"; the test in Finding 1 is valid only in windows where departures actually occur
   (or are deliberately introduced, as the PCT test does). Kept separate from activation: correction rate is a test
   of whether A operates, not a measure of how strongly actors recognise it (Brief §1; nothing here redefines it).

3. **A height that is read from the record, not judged, already exists and is deterministic: the trophic level of
   a node in a directed network.** MacKay, Johnson & Sansom define levels h as the solution of one linear system
   Λh = v (graph Laplacian, v = in-weight minus out-weight), unique up to one constant per connected component, with
   no need for basal nodes; trophic incoherence F0 in [0,1] says how well the edges line up in one direction (0 =
   perfectly layered, 1 = no direction at all) [MacKay et al. 2020, PART: §1-6 and SI]. They show it on food webs,
   gene regulation, supply chains and translation networks. SpringRank solves the same quadratic with a physical
   reading, adds a significance test (ground-state energy against an edge-direction-randomised null) and
   cross-validated edge-direction prediction, and was validated on parakeet and elephant dominance as well as
   human data [De Bacco et al. 2018, PART: pp1-7, SI S1]. Two passes over the same snapshot give the same numbers
   to machine precision. This is the best stand-in for height I found; its distortion is that "height" here means
   "how far downstream of the sources", which equals material-to-constitutive only if the edges are chosen so
   (e.g. "x is constituted by / derives authority from y").

4. **Legal codes carry the hierarchy of norms in their own record types, and the upward/downward/lateral direction
   of every citation is computable.** Coupette, Beckedorf, Hartung, Bommarito & Katz model US and German statutes and
   regulations, 1998-2019, as annual multi-layer graphs (hierarchy, sequence, reference edges), classify every
   reference as upward (regulation to statute), downward or lateral, and type each hub by in/out-degree ratio as
   sink, hinge or source [Coupette et al. 2021, PART: §2-3, §5, SI §3]. Katz & Bommarito give the hierarchy-plus-
   citation representation of the US Code and its growth across snapshots [Bommarito & Katz 2010, FULL]. So a
   Kelsen-style ordering (constitution > statute > regulation) is given by the record type, and a structural height
   computed from citations alone can be checked against it with no reader.

5. **Both crossed direction pairs have structural candidates, and the input/output one is already a signed scalar.**
   Input/output: the node imbalance v = in-weight minus out-weight (the right-hand side of the trophic system), the
   sink/hinge/source typing (ratio ≥ 10 or ≤ 1/10) of Coupette et al., and Martin's instability I = Ce/(Ca+Ce) in
   software packages [Martin, MEMORY; definitions confirmed on secondary pages, PAGE] are all the same quantity in
   different clothes: share of a node's traffic that flows out. Local/global: breadth of reach, i.e. the fraction
   of independent units that would act on the item. Chandrasekharan et al. make this concrete: train one remover per
   community, ask all 100 whether they would remove each comment, call a norm macro if ≥96 of 100 agree, meso if a
   cluster agrees and outsiders do not, micro if one community alone [PART: §4-6]; package ecosystems give reverse-
   dependency reach (packages transitively required by ≥5% of all packages) [Decan et al. 2017/2019, PART: §3-7];
   Coupette et al. place legal outputs on local/intermediate/national/supranational levels [PART: §2.1].

6. **Distance from a fixed reference statement is measurable three ways, and only one is deterministic.**
   (a) Rule-check against a stated constraint: Wikidata properties carry machine-checked constraints (type, value
   type, single-value, conflicts-with, range...), each a timestamped statement with status mandatory or suggestion,
   explicit exceptions, and a rank; deprecated constraints are switched off; violations are computed by an
   extension and published as reports [Wikidata Help:Property constraints portal, PAGE 2026-11-11]. Deterministic,
   but it gives counts of violations, not a graded distance. (b) Graded entailment to A: human probability judgments
   of "how likely is h given p" reach r = 0.70 between annotator sets, a model r = 0.63 [Chen et al. 2020, FULL];
   with 100 annotators per item, 20-31% of majority labels flip, and models fall to near-chance exactly on
   low-agreement items [Nie et al. 2020, PART: §1-5]. So entailment distance is least reliable in the middle band,
   which is where the surface sits. (c) Semantic axes in embeddings: projections onto averaged antonym-pair axes
   correlate with surveys at 0.78-0.90 for gender but 0.40-0.60 for class and 0.17-0.70 for race, with bootstrap
   intervals over 20 subsamples [Kozlowski et al. 2019, PART]; nearest-neighbour distances move with small corpus
   changes, so single models must not be trusted [Antoniak & Mimno 2018, ABSTRACT].

7. **Language-model readers fail the two-passes bar by construction, and the literature quantifies it.** Same
   input, same prompt: Krippendorff α above 0.9 only at low temperature; one-word prompt changes ("classify" vs
   "rate") gave α ≤ 0.6; across ten equivalent instructions α ranged 0.24-0.70 [Reiss 2023, FULL]. A frozen prompt
   at temperature 0 gave ICC 0.999 over weeks but 0.944 against a run months later, i.e. the reader itself drifts
   [Hackl et al. 2023, FULL]. The best structured-trace annotator I read (14 failure modes over multi-agent logs)
   reached κ = 0.77 against humans [Cemri et al. 2025, PART]. This confirms the earlier lesson: a reader can be a
   validation instrument, never the placement instrument.

8. **A software-engineering metric already uses a fixed 45° line on a unit square and distance from it, read from
   dependency records.** Martin's "main sequence": abstractness A and instability I in [0,1], ideal line A + I = 1,
   distance D = |A + I − 1| [Martin, MEMORY; PAGE secondary]. In cone terms the surface is r + h = 1 at slope 45°;
   the analogy is in form only (A is not "constitutive", I is not "radius"), and empirical support for the line is
   thin (one defect study, one distribution study, not read). Its value is as a precedent: a fixed, not fitted,
   45° boundary on record-derived coordinates is a practice engineers live with, and it shows what a test of "is
   this boundary privileged?" would look like on cheap, timestamped, non-human records.

9. **Specificity by depth is a known trap; information content is the usual repair.** In the Gene Ontology, sister
   terms can be semantically close in one branch and far apart in another ("shallow annotation problem"), so edge
   counts are a poor specificity measure; information-theoretic measures help but need annotation frequencies,
   which are themselves biased by species, evidence code and curation team and jump between releases [Gaudet &
   Dessimoz 2016, FULL]. Wikidata subclass depth will have the same problem. Use trophic level (Finding 3) or
   information content, not raw depth.

10. **The Institutional Grammar gives a parse that separates the constitutive end from the regulative layer.**
    IG 2.0 codes constitutive statements as Constituted Entity, Constitutive Function, Modal, Constituting
    Properties, Context, Or else, and regulative ones as Attribute, Deontic, Aim, Object, Context, Or else; a
    constitutive Or else can be existential (invalidating), a regulative one a sanction; consequences are nested
    statements, so nesting depth is explicit [Frantz & Siddiki IG 2.0 Codebook v1.4, PART: §1-2.5, §3.1, §4.1,
    §4.6]. This is the closest the literature comes to a typed height for statements: plain fact or action
    (background) < regulative < constitutive. Reliability of automated IG coding was not read (see Not done).

## Stand-ins

| Model variable | Source family | Observable | Extraction method | Evidence it measures what it claims (read depth) | Main distortion | Time grain / history depth | Outside human systems? | Test it makes possible |
|---|---|---|---|---|---|---|---|---|
| A in force (switch) | Wikidata; package registries (CRAN policy checks); moderation logs; constitutions | correction of departures from A vs from matched non-A rules | hazard of revert / removal / archiving after a departure; two-key with "stated in record" | PCT disturbance test (Marken 2013 ABSTRACT; Parker 2020 ABSTRACT); de jure/de facto coding (Gutmann 2023 ABSTRACT) | blind to passive norms (Chandrasekharan 2018 PART); correction capacity confounds | edit-level timestamps (Wikidata, registries); annual (compliance DB, 1900-2020) | yes: any control system; food-web or physiological set-points in principle | T4 correction-hazard test |
| A in force (de jure key) | codified law; Wikidata constraints | statement present, not repealed, not deprecated rank, status mandatory | read flags from the record | Wikidata rank/constraint docs (PAGE); Coupette 2021 annual "in effect" snapshots (PART) | consolidation lag (US Code lags years; Coupette PART; Bommarito & Katz FULL) | annual (law), per edit (Wikidata) | software policies, protocol specs | precondition for T4 |
| Which statement is A | community rules, constitutions, specs | the statement enforced by ≥96% of independent enforcers | per-unit enforcement models, cross-unit agreement | Chandrasekharan 2018 (PART): 8 macro, 21 meso, 15 micro norms; 68 of 100 coded topics agreed by 3 coders | classifier F1 only 0.714; outsiders' coding; auto- and human-moderation mixed | 10 months of removals (2016-17) | multi-agent LLM systems with role specs (Cemri 2025 PART) | macro-norm as A candidate; scope as local/global |
| Height | any directed record (citations, authority, dependency, predation, regulation) | trophic level h, coherence F0 | solve Λh = v; normalise between basal set and A | MacKay 2020 (PART); SpringRank significance and edge prediction (De Bacco 2018 PART) | measures "downstream of sources", not "constitutive" unless edges are chosen so; unbounded, needs normalisation | as fine as the record's snapshots | yes: food webs, gene regulation, supply chains, animal dominance | T1 layering test; T2 A-at-top test; T6 Kelsen check |
| Height (typed) | statutes/regulations; institutional statements | record type (constitution / statute / regulation); IG statement type | read record type; IG parse | Coupette 2021 upward/downward refs (PART); IG 2.0 codebook (PART) | categorical, 3-4 levels only; IG parse needs a coder | annual 1998-2019 (US, DE) | software: spec > API > implementation (by analogy, not read) | validates structural height (T6) |
| Height (lexical) | dictionaries, text | concreteness of words | embedding regression trained on 40k human norms | Spearman 0.887 in English, ~15% loss across languages (Ljubešić 2018 FULL); norms (Brysbaert 2014, via Ljubešić) | word-level, trained on human ratings, embedding-dependent | static | no | weak; only a cross-check |
| Direction: input/output | directed records | imbalance v = in − out; sink/hinge/source; instability I | from edge counts | Coupette 2021 star typing (PART); MacKay 2020 (PART); Martin (MEMORY) | depends on what an edge means; weighting choices | per snapshot | yes | T3 crossed-pairs test |
| Direction: local/global | moderation; package ecosystems; law levels | share of independent units that act on the item; reverse-dependency reach; jurisdiction level | cross-unit agreement; transitive closure | Chandrasekharan 2018 (PART); Decan 2017 (PART); Coupette 2021 (PART) | reach correlates with generality, hence with height | monthly (packages), per removal | yes (dependency, regulatory reach) | T3 |
| Distance beyond surface | Wikidata constraints; code-quality rules | violation count against A's constraints | deterministic checker | Wikidata constraints portal (PAGE) | counts, not graded; constraints advisory with exceptions | per edit | software (linters, type checkers; not read) | T4 and graded variants |
| Distance (graded) | text | entailment probability to A | NLI regression | UNLI r 0.63 vs human 0.70 (Chen 2020 FULL); ChaosNLI (Nie 2020 PART) | worst near 0.5, i.e. near the surface; reader drift | static | no | validation only |
| Distance (axis) | text corpora | projection on A-vs-not-A axis | averaged pole-pair difference, bootstrap | Kozlowski 2019 (PART); Antoniak & Mimno 2018 (ABSTRACT) | corpus-sensitive; 0.4-0.9 survey agreement | decade-level corpora | no | validation only |
| Distance (form precedent) | software packages | D = |A + I − 1| | from class and dependency counts | Martin (MEMORY); secondary pages (PAGE) | analogy only; thin validation | per release | yes (software) | T5 boundary-privilege test |

## Candidate tests

**T1. Is there a height axis in this record at all? (no hand placement; works outside human society)**
- Hypothesis: the chosen directed record (authority, citation, dependency, predation) is layered.
- Prediction: trophic incoherence F0 well below 1 and SpringRank ground-state energy far below the
  edge-direction-randomised null (p < 10^-3).
- Rival: F0 near 1, energy inside the null; the record has no global direction, so no height can be read from it.
- Data: one snapshot of the directed record.
- Why testable: F0 = 0 iff every edge rises by exactly one level; the null is exact. If it fails, the model is not
  applied to that record type (a precondition, like threadC's eigenvalue-gap test, but on raw edges).

**T2. Does A come out at the top without being put there? (no hand placement)**
- Hypothesis: the record of A (constitution article, core policy, root specification) has the highest trophic level
  in its component when levels are computed from edges alone, with A not pinned.
- Prediction: A in the top 1% of levels, and the result holds across snapshots.
- Rival: A is a hub mid-way (high degree, middle level), meaning "reference" in the record is centrality, not apex.
- Data: legal codes with constitution included; CRAN or npm with the language core; Wikidata property-constraint graph.
- Why geometric: the model puts A at the apex by construction; this asks whether the record agrees before we impose it.

**T3. Are the two direction pairs really crossed? (no hand placement)**
- Hypothesis: breadth of reach (local/global) and net flow imbalance (input/output) are independent of each other
  and of height.
- Prediction: near-zero partial correlation between reach and imbalance, controlling for height; Kozlowski-style
  angle between the two induced axes near 90° with bootstrap interval covering it.
- Rival: reach and imbalance collapse into one axis (global items are sources), or reach is mostly height
  (general items are reached by many; threadC's NK2018 assumption 2).
- Data: package ecosystems (monthly snapshots, 7 ecosystems), legal codes.
- Why geometric: the model's directions are two crossed pairs at 90°; this tests the crossing itself.

**T4. Is A in force in this window? Correction-hazard test (no hand placement; works outside human society)**
- Hypothesis: departures from A are corrected faster than departures from a matched rule that is not A.
- Prediction: hazard ratio > 1 with interval excluding 1; e.g. Wikidata violations of mandatory constraints fixed
  sooner than violations of suggestion constraints on comparable properties; CRAN packages failing policy checks
  archived sooner than packages with comparable non-policy faults.
- Rival: equal hazards (A stated but not operative: the sham or desuetude case), or no departures at all (test
  undefined; do not infer "not in force").
- Data: timestamped departure and correction events; a natural matched contrast (mandatory vs suggestion is built in).
- Why testable: this is the disturbance test of control theory applied to records; it switches the model on or off
  per window, as the brief requires, without bending the geometry.

**T5. Is a fixed 45° boundary privileged on record-derived coordinates? (needs a declared mapping, no hand placement)**
- Hypothesis: with height = normalised trophic level and radius = a declared record quantity (e.g. normalised reach
  or imbalance magnitude), later removal/deprecation is best separated by r + h = 1.
- Prediction: logistic boundary in (h, r) with slope −1 and intercept 1 inside the confidence region.
- Rival: any other slope or a curved boundary fits better (cross-validated).
- Data: package registries (removal/archiving as label), Wikidata (deprecated rank as label).
- Why geometric: it is threadC's 45° test moved from embeddings to structure; Martin's main sequence shows the same
  shape of test on software. Flag: the radius mapping is a declared choice, so a failure implicates the mapping first.

**T6. Kelsen check: does structural height reproduce the record's own hierarchy of norms? (no hand placement)**
- Hypothesis: trophic levels computed from citation edges alone order constitution > statute > regulation.
- Prediction: rank correlation between level and record type > 0.5 in both US and German codes, stable 1998-2019.
- Rival: level tracks age or size (older, longer sections higher), not normative rank.
- Data: annual codified-law snapshots (as in Coupette et al.); amendment histories.
- Why: a cheap validation that the structural height means "nearer the constitutive end" in at least one domain
  where the answer is written down independently.

## What should change how the theory is built

1. **Let height come with its own unit, then normalise to the cone.** Structural height has a natural unit: one
   step per edge (trophic level difference 1), and a natural existence condition: coherence F0 well below 1. A
   constructive rule would be h = (ℓ − ℓ_base) / (ℓ_A − ℓ_base) with A pinned at 1 and the basal set at 0, and
   F0 reported as a precondition. This keeps the fixed cone and gives the "same two passes" property for free.

2. **Treat input/output as a signed quantity and test the crossing before assuming it.** In every structured record
   read here, input/output arrives as one signed number (net flow), and local/global as a breadth that tends to rise
   with generality. If T3 shows reach correlating with height, define local/global as reach residualised on height,
   so the two direction pairs are orthogonal by construction rather than by assumption.

3. **Make "in force" a two-key switch with a disturbance requirement.** Key 1: A is stated in the record and not
   repealed or deprecated. Key 2: departures from A in the window are corrected faster than matched departures.
   If no departures occur, record "untested", not "off". This keeps the passive-norm case (the most constitutive A)
   from being switched off by mistake.

## Sources

- Frantz & Siddiki, Institutional Grammar 2.0 Codebook v1.4, arXiv 2008.08937 [PART: §1, §2.1-2.5, §3.1, §4.1, §4.6]: constitutive vs regulative component sets; existential Or else; nesting.
- Chandrasekharan et al. 2018, The Internet's Hidden Rules, CSCW [PART: §1-6, Tables 1, 3, 4]: cross-community enforcement agreement; macro/meso/micro; passive-norm blind spot.
- Bommarito & Katz 2010, A Mathematical Approach to the Study of the United States Code, arXiv 1003.4146 [FULL]: hierarchy + citation representation; snapshot growth; codification lag.
- Coupette, Beckedorf, Hartung, Bommarito & Katz 2021, Measuring Law Over Time, arXiv 2101.11284 [PART: §1-3, §5, SI §3]: statutes/regulations 1998-2019; upward/downward refs; sink/hinge/source; levels local to supranational.
- MacKay, Johnson & Sansom 2020, How directed is a directed network?, arXiv 2001.05173 [PART: §1-6, SI]: deterministic trophic levels and coherence on any digraph.
- De Bacco, Larremore & Moore 2018, SpringRank, arXiv 1709.09002 [PART: pp1-7, SI S1]: real-valued ranks by linear solve; significance test; animal dominance data.
- Decan, Mens & Grosjean 2017/2019, Dependency network evolution in seven packaging ecosystems, arXiv 1710.04936 [PART: §1, §3-7 partial, §8-9]: timestamped dependency records; reverse-dependency concentration; CRAN policy.
- Wagner & Deissenboeck, Abstractness, specificity and complexity in software design, arXiv 1709.01304 [FULL]: abstractness vs specificity; not Martin's metrics.
- Martin, OO design quality metrics (main sequence) [MEMORY], definitions checked on secondary pages [PAGE: en.wikipedia.org/wiki/Software_package_metrics and depfind.sourceforge.io/AvsI.html via search snippets, 2026-11-11]: D = |A + I − 1|.
- Kozlowski, Taddy & Evans 2019, The Geometry of Culture, arXiv 1803.09288 [PART: pp1, 13-19, 29-37, 41-44, 50, tables]: axes from pole pairs; survey validation; bootstrap; angles between axes.
- Chen et al. 2020, Uncertain Natural Language Inference, arXiv 1909.03042 [FULL]: graded entailment; human r 0.70, model r 0.63.
- Nie, Zhou & Bansal 2020, ChaosNLI, arXiv 2010.03532 [PART: §1-5, App D]: inherent disagreement; models near chance on low-agreement items.
- Reiss 2023, Testing the reliability of ChatGPT for text annotation, arXiv 2304.11085 [FULL]: α by temperature, prompt wording, repetition.
- Hackl et al. 2023, Is GPT-4 a reliable rater?, arXiv 2308.02575 [FULL]: ICC 0.999 within weeks, 0.944 months later.
- Cemri et al. 2025, Why do multi-agent LLM systems fail?, arXiv 2503.13657 [PART: §1-5, App C, E, J, K]: 1642 traces; κ 0.88 human, 0.77 LLM judge; role-spec violations.
- Ljubešić, Fišer & Peti-Stantić 2018, Predicting concreteness and imageability, arXiv 1807.02903 [FULL]: concreteness regression from embeddings; cross-lingual loss.
- Brysbaert, Warriner & Kuperman 2014, Concreteness ratings for 40 thousand lemmas [ABSTRACT via OpenAlex; details via Ljubešić]: 20 raters per word, 1-5 scale.
- Gaudet & Dessimoz 2016, Gene Ontology: pitfalls, biases, remedies, arXiv 1602.01875 [FULL]: depth vs information content; release-to-release jumps; open world.
- Antoniak & Mimno 2018, Evaluating the stability of embedding-based word similarities, TACL [ABSTRACT]: bootstrap needed; small corpora unstable.
- Gutmann et al. 2023, The comparative constitutional compliance database, Rev. Int. Organizations [ABSTRACT]: de jure (CCP) x de facto (V-Dem) compliance, 175 countries, 1900-2020. Author list beyond the first not checked.
- Skaaning 2025, A global historical rule of law index [ABSTRACT]: de jure provisions weakly, negatively associated with de facto rule of law.
- Law & Versteeg 2013, Sham Constitutions, Calif. L. Rev. 101:863 [not opened; described only through a search summary of a later paper]: de facto from CIRI etc.
- Encarnacion 2006, Desuetude-based severability [ABSTRACT]: unenforced, widely violated statutes.
- Mehta, Starmer & Sugden 1994, Focal points in pure coordination games [ABSTRACT]: salience hypotheses confirmed experimentally.
- Marken & Mansell 2013 [ABSTRACT]; Mansell et al. 2019 [ABSTRACT]; Parker et al. 2020 [ABSTRACT]: the Test for the Controlled Variable; observers miss control.
- Easton 1965 via Klonoski review 1966 [ABSTRACT of a review]: demands/supports in, decisions out; critics: output restricted to authorities, "operational" claim unproven.
- Rheault & Cochrane 2020, Word embeddings for ideological placement [ABSTRACT]: party embeddings on parliamentary corpora.
- Sebők et al. 2024, CAP Babel Machine [ABSTRACT]: automated 21-topic policy coding.
- Wikidata Help:Ranking [PAGE, https://www.wikidata.org/wiki/Help:Ranking, 2026-11-11]: preferred/normal/deprecated; best-rank ("truthy") semantics; start/end time for history.
- Wikidata Help:Property constraints portal [PAGE, https://www.wikidata.org/wiki/Help:Property_constraints_portal, 2026-11-11]: constraint statements, mandatory vs suggestion, exceptions, violation reports.
- Searle (constitutive/regulative), Crawford & Ostrom 1995 (ADICO), Krippendorff 2004, Slapin & Proksch 2008 (Wordfish), Lauderdale & Herzog 2016, Fiesler et al. 2018, An et al. 2018 (SemAxis), Pavlick & Kwiatkowski 2019 [MEMORY, not opened this pass].
- Emergent Mind queries: 38 run (raw/em_place.out, raw/em_place2.out; query files em/q_place.txt, em/q_place2.txt).

## Not done

- Automated IG coding reliability (Rice, Siddiki et al.; "IG parser" work) not found or read; the IG height is therefore a design suggestion only.
- Fiesler et al. 2018 subreddit rules, Law & Versteeg 2013, the Comparative Constitutions Project codebook, Lauderdale & Herzog, Slapin & Proksch, SemAxis, Rheault & Cochrane: not read beyond abstract or memory.
- Wikidata subclass-hierarchy quality studies: search returned nothing usable; not read.
- No study found that measures how fast constraint violations in Wikidata are fixed, or how CRAN archiving relates to policy failure; T4 is unvalidated.
- Martin's main-sequence validity: only secondary pages; the defect study and the 2009 ICPC distribution study were not opened.
- Local/global coding in event data (ACLED/ICEWS geoprecision) and subsidiarity indices: searches gave nothing on point; not covered.
- Comparative Agendas Project agenda-vs-enactment as input/output: only the Babel Machine abstract; not covered.
- Process note: one WebFetch of a PDF (the Chandrasekharan paper) was automatically saved by the tool to the session's tool-results folder; I did not open or keep it further and read the paper through the alphaXiv reader instead.
