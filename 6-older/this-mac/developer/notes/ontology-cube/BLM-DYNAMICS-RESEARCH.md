# Modelling the dynamics of Black Lives Matter in the ontology cube

Research synthesis, 2026-11-07 (agent-written). Findings, not decisions: what to fold into the formal model is Billy's call. The four strand reports this draws on are in `research/01` to `research/04`; every empirical number below is sourced there. Sections marked **[pending]** are waiting on a strand report.

## 0. The question

Can the unit cube, read as a space of facts, carry a model of the Black Lives Matter movement (2013 to 2025) that is (a) mathematically consistent, (b) conceptually coherent with the ontology as settled in conversation, and (c) representative of how human social systems actually move, in the sense of the "social physics" literature.

The short answer this document argues for: yes, provided the three axes are made into measures, the movement is represented as a small set of facts rather than as one point, and the dynamics are stated as constraints on paths rather than as forces. The rest of the document is the case, the evidence, and the gaps.

## 1. The formal core (independent of the empirical literature)

### 1.1 What is placed

- F is the set of facts: states of affairs that obtain, each with a bearer. Falsehoods, sentences, meanings, beliefs and attitudes are not members of F; facts *about* them are.
- c: F → [0,1]³, c(f) = (x(f), y(f), z(f)), the coordinate map.
- The ontology's claim of perfect representation is the pair: c is total (every fact gets one point) and its components are independent (no component is a function of the other two; every octant is non-empty).

### 1.2 The three coordinate functions, as measures

Each axis is a question. A measure is a rule that turns the answer into a number in [0,1] by a stated test. Proposed measures, to be checked against strand 1:

| axis | question | proposed measure | 0 | 1 |
|---|---|---|---|---|
| x | how firmly does f hold | the smallest change to everything else that would make f fail, normalised | the least change undoes it | no change undoes it |
| y | does f answer to the world, or the world to f | the share of f that ceases to hold if every bearer stops treating it as holding | none ceases: f is indifferent to treatment | all ceases: f exists only by being treated so |
| z | who bears f | the share of f that does not survive when the bearers are taken one at a time | none lost: f is a sum of individual facts | all lost: f is irreducibly joint |

### 1.3 Time and trajectories

- Facts do not move. Time-indexed facts are facts: "that at t, bearer B holds p as a rule" is a member of F for each t.
- A **content line** is a family {f_t} of facts sharing a content p and a bearer type, indexed by time. The identity criterion for "same content" has to be stated; for this study it is: same proposition p, same bearer population B (for example, the US adult public), standing allowed to vary.
- A **trajectory** is c applied to a content line: t ↦ c(f_t) ∈ [0,1]³.
- A **movement** is represented as a finite set of content lines, not as one point. Which content lines represent Black Lives Matter is itself a modelling choice and is listed in §3.

### 1.4 Dynamics as constraints

The provable part of a geometry is which paths are impossible. The model's laws are therefore statements of the form:

- **ordering**: no trajectory reaches region B from region A without passing through C;
- **irreversibility**: from region D, no trajectory returns to E by a continuous path (only by a discontinuity, a shock);
- **invariance**: a trajectory that starts on line L stays on L;
- **rate**: motion along axis a is bounded by a function of position on axis b.

Each constraint must come with the empirical or theoretical result that supports it (§4) and with the BLM data that confirms or violates it (§5).

## 2. Measures: what the literature supports (from `research/01-axis-measures.md`)

The finding that matters most: **no axis has an existing scalar measure.** Every graded account in the literature is ordinal or a partial order. A number in [0,1] therefore has to be imposed by a declared rule, and the rule must be written into the definitions document. That is not a weakness peculiar to this cube; it is the state of the field.

### 2.1 x, firmness: range of invariance

- Best template: Woodward's degrees of invariance (BJPS 2000 §5), a fact is more invariant if it survives a larger or more important set of interventions. Kment (2014) and Lange (1999, 2009) give the same shape from the modal side: nested spheres of closeness, nested stable sets of laws. All three are orderings, not distances; Lewis (1973) has no metric on worlds.
- Adopt: declare a finite, weighted set I of admissible interventions, nested by stratum (logical > metaphysical > nomic > rule-relative > local). x(f) = weighted share of I under which f still obtains.
- Failure modes to carry: x depends on I and its weights; only partial comparability across different I; Woodward's warning that **scope is not invariance** (how many cases a fact covers must not count toward x); the number of strata is an empirical question (Lange).
- For social facts, x is entrenchment: Pierson's increasing returns give x rising with time held (strand 4), and the interventions in I are things like "repeal", "withdraw funding", "elect the other party", "a generation passes".

### 2.2 y, direction of fit: acceptance-dependence by content share

- The material/constitutive distinction is binary in every treatment found except Brigaglia et al. (Ratio Juris 2021), who call the significance of symbolisation "a matter of degree", and Hindriks (2006), who orders material < response-dependent < acceptance-dependent.
- The graded region comes from Guala and Hindriks' decomposition of a constitutive rule into a base rule (conditions that hold regardless) and a status rule (deontic content that holds only while accepted). A pure status fact scores 1; a fact with mixed content scores the share that is status.
- Adopt: y(f) = share of f's truth-conditions that fail under the intervention "no bearer treats f as holding".
- Empirical test: Bicchieri's elicitation (The Grammar of Society 2006; Norms in the Wild 2017; Bicchieri, Lindemans and Jiang 2014): vary empirical and normative expectations, measure how much judgement and behaviour shift. The normalised shift is y.
- Failure modes: circularity (treating-as is itself a fact with its own y); saturation at 1 (Searle); Epstein's point that acceptance is only one kind of anchor, so a second variant should intervene on the anchor (legislative act, court ruling) rather than on acceptance.

### 2.3 z, plurality: synergy ratio, with common p-belief as companion

- Philosophy offers no degree: Bratman (reducible), Gilbert (irreducible joint commitment, rescindable only jointly), Tuomela (we-mode in "different strengths"). Common knowledge offers two graded notions, and only one is safe: k-level mutual knowledge is discontinuous (Rubinstein's e-mail game, AER 1989), while common p-belief (Monderer and Samet, GEB 1989) is a genuine scalar p in [0,1].
- Adopt: z(f) = synergistic information about f carried only by the bearers' joint state, divided by total information they carry (partial information decomposition, Williams and Beer 2010; Bertschinger et al. 2014). Cross-check with Gilbert's test (can one bearer rescind alone?) and report p of common p-belief alongside.
- Failure modes: the redundancy measure in PID is contested, so pick one (BROJA or I_min) and say so; it needs a probabilistic model of bearers; **head-count is scope, not plurality** and must not enter z.
- For BLM this matters at once: poll support (a head-count) is a proxy for z only under a stated assumption, and strand 4 shows the 2020 street plurality fails Gilbert's test while the Foundation passes it. Bearer and content need separate z.

### 2.4 Independence

| pair | against | for |
|---|---|---|
| x, y | Quine, "Truth by Convention" (1936): convention cannot be the source of necessity, so the necessary-constitutive corner collapses | rule-relative necessity (Kment, Lange strata); Kripke's contingent a priori gives y high, x low |
| y, z | Searle and Hindriks tie acceptance-dependence to groups by definition | Epstein: anchors are heterogeneous, a rule can be anchored by one act; Gilbert: a plural subject can jointly hold a material fact (z high, y low) |
| x, z | "remove the bearers one at a time" is itself an intervention, so z is a sub-family of x unless the families are declared disjoint | Lewis's conventions: arbitrary (x low) yet sustained by common knowledge (z high) |

Proof sketch adopted: exhibit facts at the pairwise extreme corners and declare the three intervention families disjoint, so that no measure is a restriction of another. The Quine problem remains the live threat to the top corner and is listed in §7.

### 2.5 Frameworks that already hold two axes at once

Crawford and Ostrom's institutional grammar (strategy → norm → rule) is an ordinal y with sanction mixed in. Bicchieri's two conditions are a y-step and a z-step together. Finnemore and Sikkink's life cycle is a trajectory in z then x. Guala and Hindriks' rules-in-equilibrium hold y and z in one formalism. Graded deontic logic is nearly empty (Fermüller 2025).

## 3. The content lines that represent the movement

Candidate facts, each a content line with bearer population named. Final coordinates in §5.

| id | content p | bearer population B | kind |
|---|---|---|---|
| F1 | that police killings of Black Americans are a systemic injustice | US adult public | descriptive claim, held jointly to varying degree |
| F2 | that "Black lives matter" is an acceptable and expected thing to say | US public discourse | speech norm, constitutive |
| F3 | that the Black Lives Matter movement is to be supported | US adult public | evaluative stance; the polled quantity |
| F4 | that police use of lethal force is to be constrained by law (chokehold bans, duty to intervene, 50-a repeal) | US states and cities | institutional fact, constitutive, with measurable entrenchment |
| F5 | that Juneteenth is a federal holiday | United States | institutional fact created 2021-06-17 |
| F6 | that Black Lives Matter is a movement with joint agency | movement participants and organisations | plural-subject fact; its z is the question |
| F7 | that police are to be defended, "Blue Lives Matter" | counter-public | countermovement fact |
| F8 | that police funding is to be reduced, "defund the police" | movement and public | demand that failed to institutionalise |

## 4. Models and constraints from the literature (from `research/02` and `research/04`)

### 4.1 What "social physics" actually has

Of the whole formal literature, five model families have been fitted to data and held up:

| family | what it moves | validation |
|---|---|---|
| Friedkin–Johnsen influence networks | continuous opinions anchored to initial positions | small-group experiments; the 2003–05 US shift on Iraqi WMD (Science 2016) |
| noisy voter model | binary states copied from neighbours with noise | spatial statistics of US presidential vote shares (PRL 2014) |
| complex contagion and tipping | adoption needing reinforcement from several sources; committed-minority tipping near 25% | randomised online experiments (Science 2010, 2018); lab coordination games predicted tipping in 23 of 24 societies (PNAS 2021) |
| metapopulation SIR for riots | event intensity fed by a depletable reservoir, spatially coupled | 2005 French riots, 853 municipalities, 44 days of police data (Sci. Rep. 2018) |
| Hawkes self-exciting point processes | event rates that excite further events, decaying | crime, ICEWS conflict counts, Euromaidan |

Everything about norm dynamics and institutionalisation (Bicchieri, Young, Finnemore and Sikkink, Pierson, Baumgartner and Jones, Meyer and Staggenborg, Mahoney and Thelen) is qualitative or theory-only. The reviews say so themselves: Castellano, Fortunato and Loreto (2009) and Flache et al. (2017) on the imbalance between models and evidence.

### 4.2 Which axis each model reaches

- **z.** Every candidate state variable is a count of individuals: opinion share, adoption fraction, Granovetter's r, Hawkes intensity. A count is a proxy for joint holding only under a common-knowledge assumption, and Kuran's preference falsification is the standing demonstration that the assumption fails (private majorities, public silence). The honest reading: the count models move **scope**, and strand 1's warning applies, scope is not z. Bicchieri's normative-expectation measure and Lohmann's costly-signal turnout are the only operational quantities that carry "jointly".
- **x.** Best proxies are Young's expected exit time from a norm (grows exponentially with population under global interaction), Arthur and Pierson's rising reversal cost, and Baumgartner and Jones' policy-monopoly stability. All equate firmness with stability under noise, which is defensible only if "entrenched" is what x means for social facts. Strand 1's range-of-invariance measure makes that explicit: the interventions in I are the perturbations, and x is the share survived.
- **y.** No surveyed model has it. The nearest things are Bicchieri's split between empirical and normative expectations (a fact sustained only by normative expectations is rule-like), Kuran's latent material fact versus the public act that constitutes it, and Pierson's policy feedback (a policy becoming what the world answers to). y has to come from strand 1's acceptance-dependence measure. This is the cube's genuine contribution: it names a variable the dynamics literature has been moving implicitly without a coordinate for it.

### 4.3 Path constraints the literature supports

Merged from strand 2's ten and strand 4's ten, deduplicated, ordered by how well supported they are. Each is a candidate law of the form in §1.4.

| # | constraint | form | support | contested |
|---|---|---|---|---|
| C1 | **z moves by tipping.** Stable fixed points are separated by unstable ones; crossing is abrupt. | ordering / rate | Granovetter 1978; Centola 2018 (≈25% committed); Andreoni et al. 2021 | thresholds are not transferable constants (25% vs one-third vs f_TT) |
| C2 | **Hysteresis in z.** Undoing a tipped state needs a push well past the tipping value. | irreversibility (weak) | Schelling 1971; Kirman 1993; Scheffer et al. 2009; BLM support 67% → 51% while the speech norm stayed sayable | low |
| C3 | **Constitutive facts for a plurality require joint bearing: y high ⇒ z high.** | ordering | Searle, Hart, Gilbert | Foucault's distributed normalisation; Hart's officials can be few. Strong form (Gilbertian) contested, weak form not |
| C4 | **The y-jump follows the z-peak with a short lag and coincides with the mobilised body's z falling.** | ordering / rate | Piven and Cloward; Tarrow; BLM: 50-a repeal and chokehold bans within weeks of the June 2020 peak | Zald and Ash allow radicalisation instead; lag is days for cities, years for Congress |
| C5 | **x rises with time held.** Reversal cost is monotone in time since adoption. | rate | Arthur 1989; Pierson 2000; Young 1993 exit times | Baumgartner and Jones: plateaus then punctuation, so monotone in shape but not in direction |
| C6 | **Reversal from high x is discontinuous, not drift.** | irreversibility | Baumgartner and Jones; Kuran; Bourdieu (crisis makes doxa speak) | BLM support decay looks like drift, but that fact never reached high x |
| C7 | **Constitutive facts reverse by withdrawal of recognition faster than material facts reverse by evidence, conditional on x.** | rate | Searle's collapse mode; F2 versus F1; F3's codified facts reverse slowest | high confidence once conditioned on x |
| C8 | **Countermovements lag movements and are triggered by success signals.** | coupling | Meyer and Staggenborg 1996; Mansbridge and Shames 2008; Alter and Zürn 2020; ICNL anti-protest tracker waves 2017 and 2021 | Vüllers et al. 2021: counter-mobilisation can grow the original movement; sign of feedback contested, lag not |
| C9 | **Denaturalisation precedes mobilisation; renaturalisation is countermovement work.** Motion along the sophists' line comes first in a cycle. | ordering | McAdam's cognitive liberation; Bourdieu; Barthes; Hirschman | Bourdieu: orthodoxy never fully restores doxa, so renaturalisation is bounded below |
| C10 | **Waves are single-passage and self-excitation decays.** No re-ignition without a new shock or replenished reservoir. | rate | Bonnasse-Gahot et al. 2018; Hawkes branching ratios < 1 | low |
| C11 | **Identity coding can cap z below the tipping value indefinitely.** | bound | Ehret et al. 2022 | single study |
| C12 | **Moderate forms expand before radical ones within a wave.** | ordering | Koopmans 1993; Tarrow | descriptive |
| C13 | **The necessary-constitutive corner is reached only through ritual and interdiction; questioning it is itself a violation.** | bound | Durkheim; Rappaport; Alexander | acceptance-dependence means x never reaches 1 there |
| C14 | **Bearer and content have separate z.** | bookkeeping rule | Gilbert versus Tufekci; F4 | not a constraint, a requirement to track two trajectories |

Two structural findings cut across the table. First, **hysteresis is modelled in z alone**, but the test case needs x rising while z falls (the speech norm hardened as support dropped), so the constraint language needs x and z coupled. Second, **standing depends on history** (Searle's Background, Pierson's increasing returns), so trajectories are not memoryless; any equation of motion needs a memory term.

## 5. BLM as trajectories (from `research/03-blm-evidence.md`)

### 5.1 The evidence in one paragraph

The hashtag dates from July 2013; Ferguson (November 2014) took it from 2,309 to 103,319 tweets in a day. Support was near even in 2017 (Civiqs) and 55% in a 2017 Pew phone poll. The George Floyd wave peaked on 6 June 2020 with 700+ events in 600+ localities; 15 to 26 million people took part by poll-based estimate (Crowd Counting Consortium counted 2.7 million, an explicit undercount); 47.8 million tweets in a fortnight. Pew support went 67% (June 2020) → 55% (September 2020) → 55% (2021) → 56% (2022) → 51% (2023) → 52% (February 2025); the fall is white and Republican, Black support stays above 76%; Civiqs sits at 42 support / 41 oppose in November 2026. Institutions: New York repealed 50-a and banned chokeholds on 12 June 2020, Colorado passed SB20-217 on 19 June; 21 states enacted reforms in 2020 and 33 in 2021; neck-restraint limits went from 2 states to 25+; the George Floyd Justice in Policing Act passed the House twice and died in the Senate on 22 September 2021; Juneteenth became a federal holiday on 17 June 2021 (Public Law 117-17, Senate unanimous, House 415–14); Minneapolis voted 56–44 against replacing its police department in November 2021. Of $49.5 billion in corporate pledges, $1.7 billion was confirmed disbursed by August 2021. Backlash: Louisiana's Blue Lives law (May 2016), 32 Blue Lives bills in 2017, 81 anti-protest bills in 2021 (61 enacted cumulatively by September 2026), 750+ counter-demonstrations by April 2021, 28 anti-DEI laws since 2023, federal executive orders of January and April 2025 rescinding EO 14074 and ending federal DEI programmes, and the Minneapolis and Louisville consent decrees dropped in May 2025. Peer-reviewed: the 2020 protests moved low-prejudice and liberal respondents and polarised the rest (Reny and Newman 2021); implicit bias fell during protest peaks and drifted back as attention faded (Sawyer and Gampa 2018; Primbs et al. 2024); attention to the movement's concepts rose and was sustained (Dunivin et al. 2022); early-protest places saw 10 to 15% fewer police homicides 2014–19 (Campbell 2023) while national counts did not fall; no city defunded, and Republican-voting cities with protests raised police budgets (Ebbinghaus, Bailey and Rubel 2024).

### 5.2 From evidence to coordinates: the rules used

The measures in §2 are what a real measurement would require: an intervention set for x, a Bicchieri elicitation for y, a partial-information decomposition for z. None of those exist for these facts. The coordinates below are therefore **first-pass estimates by stated rule**, good enough to draw the trajectories and test the constraints, and labelled as such in every layout file. The rules:

- **z (bearer).** For claims held by the public (F1, F2), z = support share × a publicity factor standing in for common p-belief: 0.3 before 2014 (no national attention), 0.6 for 2014–19, 0.95 at the June 2020 peak, 0.9 in September 2020, 0.8 in 2021, 0.7 from 2023. This is exactly the head-count proxy strand 1 warns against, corrected by the one quantity that carries "jointly"; it is provisional. For institutional facts (F4, F5) z is high because a statute is borne by a body that passes Gilbert's test (it can only be repealed jointly). For the bearer itself (F6) z is **irreducibility**, not size: three founders in joint commitment score high, a networked crowd with free exit scores low.
- **y (direction of fit).** A descriptive claim about the world scores low (F1 at 0.15). A statute or holiday scores 1. A speech norm scores high only while institutions are expected to utter it (F2 rises from about 0.5 to 0.85 in 2020 and decays as the expectation lapses). A demand scores in the middle (F8 at 0.55). The countermovement claim rises in y as it is written into law (F7 from 0.4 to 0.8).
- **x (firmness).** Scored by what would have to change to undo the fact: a federal statute passed unanimously in the Senate and observed for four years scores high (F5 rising 0.70 → 0.82); state statutes in 25+ states score in the middle and barely move under federal rollback (F4 about 0.6); a public claim's firmness rises with court verdicts and official findings (F1 peaks at 0.45 in 2021 with the Chauvin conviction and the DOJ investigations) and falls when the federal apparatus withdraws (0.38 in 2025); a failed demand scores near zero (F8).

F3 from §3, "the movement is to be supported", is not drawn separately: the Pew series is used as F1's z proxy instead.

### 5.3 The coordinate table

Time slices 2013, 2014, 2016, 2018, June 2020, September 2020, 2021, 2023, 2025. Values (x, y, z). Full table in `layouts/blm-coordinates.csv`.

| content line | 2013 | 2014 | 2016 | 2018 | 2020-06 | 2020-09 | 2021 | 2023 | 2025 |
|---|---|---|---|---|---|---|---|---|---|
| F1 systemic injustice (public claim) | .10 .15 .10 | .15 .15 .25 | .20 .15 .35 | .22 .15 .35 | .35 .15 .64 | .38 .15 .50 | .45 .15 .44 | .42 .15 .36 | .38 .15 .34 |
| F2 "Black lives matter" speech norm | — | .05 .45 .15 | .10 .50 .25 | .12 .50 .25 | .45 .85 .80 | .50 .85 .65 | .55 .80 .55 | .50 .75 .45 | .45 .70 .38 |
| F4 state use-of-force statutes | — | — | — | — | .45 1.0 .70 | .50 1.0 .72 | .58 1.0 .78 | .60 1.0 .78 | .58 1.0 .75 |
| F5 Juneteenth federal holiday | — | — | — | — | — | — | .70 1.0 .90 | .78 1.0 .92 | .82 1.0 .92 |
| F6 BLM as a plural subject | .05 .85 .85 | .10 .85 .60 | .20 .90 .55 | .22 .90 .50 | .25 .85 .30 | .28 .90 .40 | .25 .90 .30 | .20 .90 .30 | .18 .90 .28 |
| F7 police to be defended (countermovement) | — | .15 .40 .20 | .30 .70 .35 | .40 .75 .45 | .35 .70 .40 | .40 .70 .50 | .45 .75 .55 | .50 .75 .55 | .60 .80 .60 |
| F8 "defund the police" | — | — | — | — | .08 .55 .30 | .08 .55 .22 | .05 .55 .15 | .04 .55 .10 | .03 .55 .08 |

### 5.4 What the picture shows

Read in the cube, the movement is not one trajectory but a fan.

- **F1** rises along z to 2020, comes back about halfway, and ends above where it started: a cascade with hysteresis, never leaving the material floor.
- **F2** is the clearest crossing of the cube: a slogan near the Oikos corner in 2014 jumps toward the Polis corner in June 2020 (constitutive, jointly held, contingent) and has been sliding back since, along z and y together, with x holding. That is Searle's collapse mode in slow motion: withdrawal of recognition, no repeal.
- **F4 and F5** are what the movement left behind: facts at y = 1 that the mobilised plurality created in weeks and then departed from. F5 is the one fact moving steadily toward the necessary end.
- **F6** runs the opposite way to F1: as the claim became more widely held, the bearer became less of a joint subject. The movement's content and its body have opposite z-trajectories. Strand 4's Gilbert analysis predicted this; the data table confirms it.
- **F7** tracks F1 with a lag and overtakes it on x and y by 2025: the countermovement's facts got written into law and executive order while the movement's federal facts were rescinded.
- **F8** is a demand that never left the contingent floor and fell to near zero within eighteen months.

## 6. Consistency and coherence checks

### 6.1 The trajectories against the constraints of §4.3

| constraint | verdict on BLM | evidence |
|---|---|---|
| C1 tipping in z | **consistent** | F1 and F2 jump between 2018 and June 2020 with no intermediate points; 15 to 26 million participants in a fortnight |
| C2 hysteresis | **confirmed** | support 67 → 51 while "Black lives matter" stayed sayable; F1 ends above its 2013 start |
| C3 y high ⇒ z high | **consistent (weak form)** | F4 and F5 were created by legislatures, bodies that pass Gilbert's test; the strong form (mass joint commitment) is not needed |
| C4 y-jump follows z-peak with short lag | **confirmed** | peak 6 June 2020; New York 50-a repeal 12 June; Colorado 19 June; 21 states by year end |
| C5 x rises with time held | **consistent** | F5 0.70 → 0.82 with no repeal attempt; F4 steady |
| C6 reversal from high x is discontinuous | **consistent** | EO 14074 rescinded by a single order on 20 January 2025; consent decrees dropped in one filing; nothing at high x drifted |
| C7 constitutive facts reverse faster by withdrawal of recognition, conditional on x | **confirmed** | F2 (low x) decayed fastest; F1 (material) decayed slower; F4, F5 (high x) did not reverse |
| C8 countermovement lags and tracks success | **confirmed** | Blue Lives laws 2016–17 after the 2014–15 wave; 81 anti-protest bills in 2021 after 2020; federal rollback 2025 |
| C9 denaturalisation precedes mobilisation | **consistent, not tested** | 2014–16 framing work (Freelon et al.) preceded 2020; no measure of naturalness over time was found |
| C10 waves single-passage | **confirmed** | no re-ignition after summer 2020 beyond a 500-event month in April 2021 |
| C11 identity caps z | **confirmed** | Republican support 40 → 17 → 22; Civiqs Republicans 3 / 87; the fact is partisan-coded and z has a ceiling |
| C12 moderate before radical | **consistent** | "defund" (F8) peaked after the main wave and died first |
| C13 sacred corner only via ritual | **untestable here** | no BLM fact approaches the necessary-constitutive corner; Juneteenth, an annual observance, is the only candidate moving that way |
| C14 bearer and content have separate z | **confirmed** | F1 and F6 run in opposite directions |

No constraint is violated by the estimated trajectories. That is weaker than it sounds: the coordinates were estimated with these mechanisms in mind, so the test is for coherence, not confirmation. A genuine test needs measured coordinates (§2) estimated blind to the constraints.

### 6.2 Mathematical consistency

- **The state space is sound.** Facts, the coordinate map c, content lines and trajectories are well-defined (§1). What is not yet defined to the standard of a proof are the three measures: each exists as a stated rule with named failure modes (§2), not as a theorem-grade definition. The missing pieces are a declared intervention set I with weights (x), a content-decomposition rule for base versus status content (y), and a chosen redundancy measure for the information decomposition (z).
- **Independence is argued, not proved.** Pairwise exemplars exist for every corner but one. Quine's regress still threatens the necessary-constitutive corner; the cube is consistent if rule-relative necessity (Kment, Lange) is admitted as a stratum of x, and that admission must be written down.
- **The dynamics are constraints, not equations.** That is a choice, and the right one given §4.1: the only validated equations of motion (influence networks, voter, contagion, SIR, Hawkes) all move scope, which is a proxy for z and nothing else. Writing equations for x and y now would be inventing them. The constraint set C1 to C14 is the provable content, and each item names what would falsify it.
- **Trajectories are not Markov.** Hysteresis (C2) and increasing returns (C5) make the next position depend on the path. Any later equation of motion needs a memory term; the layouts carry the full path so this is representable now.

### 6.3 Conceptual coherence with the ontology

- Everything placed is a fact with a bearer (§1.1). Beliefs, slogans and demands enter only as facts about their standing. The one place this was strained, the speech norm F2, resolved cleanly: the fact is "that uttering the sentence is expected of institutions", bearer the US public discourse, and it has a y and a z like any other.
- The home corners and diagonals do work. F2's path is a traverse from Oikos toward Polis. F7 versus F1 is a fight along the sophists' line over whether policing outcomes are "how things are" or "an arrangement". F4 and F5 sit at the constitutive end as the residue of craft: a plurality making a standard and leaving it behind.
- The cube adds one thing the dynamics literature lacks: a coordinate for y. Every surveyed model moves z and, at most, x. Bicchieri's split between empirical and normative expectations is the only measurable thing close to y, and it is exactly what distinguishes F1 from F2 in the data.

## 7. Open problems

Merged from the four strands and this synthesis, in order of how much they block a provable formalization.

1. **No metric on worlds.** x needs a declared, weighted intervention set; different sets give different x. (Lewis 1973; Kment 2015; Woodward 2000.)
2. **z has no measurement.** Partial information decomposition needs a probabilistic model of bearers and a choice of redundancy measure; k-level mutual knowledge is discontinuous (Rubinstein 1989); every available series is a head-count. The layouts use a head-count times publicity, which is a stopgap.
3. **y saturates and circles.** Pure status facts score 1; the graded region needs a content-decomposition rule; treating-as is itself a fact with its own y.
4. **Quine's regress** against the necessary-constitutive corner. Resolved only if rule-relative necessity is admitted as a stratum of x.
5. **Overlapping intervention families.** "Remove the bearers one at a time" (z) is a sub-family of x's interventions unless declared disjoint; acceptance-dependence (y) entails plurality (z) by definition unless y is re-based on anchors (Epstein).
6. **Firmness versus stability.** The validated dynamics proxy x by exit time or reversal cost; whether that is what "necessary" means for social facts is a decision not yet made.
7. **Thresholds are not constants.** 25% (Centola), one-third (Finnemore and Sikkink, unverified today: the figure could not be found in any open text and the article is paywalled), f_TT (Andreoni et al.). A constraint can say "tipping exists", not "at 25%".
8. **Private preferences are unobservable** (Kuran), so "real" support is not a measurable coordinate; only public standing is.
9. **Memory.** Standing depends on history; the constraint language needs a path-dependent term.
10. **Measured naturalness.** No source treats motion along the sophists' line as one scalar; the nearest measured quantities are psychological-essentialism scores (Haslam et al. 2000) and Kuran's public/private gap.
11. **Data gaps for the test case.** Civiqs 2022–25 points; protest counts after April 2021; Google Trends; BLM Global Network Foundation filings 2023–25; conflicting figures on pledges, monument removals and anti-DEI law counts (carried side by side in `research/03`).
12. **The coordinates are estimates.** Every value in §5.3 is a rule-based estimate, not a measurement. The constraint check in §6.1 is therefore a coherence check, not a test.

## 8. What the cube page needs to show this

Nothing new for a first pass. Files in `layouts/`:

- `blm-coordinates.csv`: the table in §5.3, one row per fact per time slice, editable.
- `blm-2013.json` … `blm-2025.json`: one layout per time slice, points only, with a caption.
- `blm-trajectories.json`: every content line as chained segments between successive slices, with an end point, 47 objects.
- `make_layouts.py`: regenerates all of the above from the CSV (`python3 make_layouts.py blm-coordinates.csv .`).

Load any of them with Import JSON on the page (paste the file's contents or choose the file). Present mode shows the caption. The one addition worth making to the page once the coordinates are agreed is a time slider that steps through the slices in place.
