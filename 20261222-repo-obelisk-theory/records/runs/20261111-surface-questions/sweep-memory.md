# Sweep: the surface's memory (brief question 2)

tracker: pending

Agent-written 2026-11-11 by `skyfire` (subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`). Not reviewed. Adopts nothing. Recommends no choice between hardening and softening, or between lasting and leaking; that choice is the owner's.

**What this answers.** The question comes from `theory/conjectures/C-045-the-interiors-store.md` and `C-040-the-surface-ledger.md` (branch `claude/session-e13cf057-20261111`, read in this run). A spot's store σ grows with what it takes in and loses at rate λ. The share sent back, r(σ), depends on the store. "Hardening" means r rises with σ; "softening" means r falls. The record proves three things. Hardening with any loss gives one rest state, reached from every start. A second rest state needs k·I·sup(−r′) > λ somewhere. A pure downhill flow cannot pulse.

**Evidence rules used.** Only sources opened in this run are cited, with the part read. Read depth is marked: [FULL] means the whole text was read; [PART] names the sections read; [ABSTRACT] means a landing page or abstract only. Each entry keeps apart *says* (what the source says), *maps* (how it lines up with the question) and *breaks* (where the mapping fails). My own judgment is marked **Judgment**. Nothing here is evidence about the theory. A resemblance is only a resemblance.

The unreviewed measurement notes copied into `records/runs/20261111-order-and-watch/snapshots/measurement-first-pass-20261111T2131Z/` (`SURF.md`, `VERIFY-S.md`, `REPORT-2026-11-11.md`) were read for orientation only. Their claims are not reused here unless I opened the source myself. Where my reading differs from theirs, the difference is flagged.

---

## (A) Measured share sent back against what has already accumulated at the spot

| # | System | What arrives | The store | Measured dependence of the share sent back on the store | Method | Does the store leak? | Read depth |
|---|---|---|---|---|---|---|---|
| A1 | O₂ on Cu(111) | O₂ molecules from a molecular beam | oxygen coverage θ | Sticking falls linearly with θ to zero at θ_max, so the share sent back **rises** with the store. The form is S(θ)=S₀(1−θ/θ_max)^N with N=1; N=2 does not fit | King–Wells beam reflectivity, 90–670 K | Not addressed in the paper | [FULL via PMC page] |
| A2 | Ar on Ru(001) | Ar atoms, 300 K thermal beam | Ar adlayer | Sticking **rises** linearly with coverage from 0 to about 0.7 ML and approaches 1 beyond about 2 ML, so the share sent back **falls** with the store | Thermal desorption plus molecular dynamics | Physisorbed and held only on a cold surface; at high impact energy the simulations show collision-induced desorption | [ABSTRACT] |
| A3 | Langmuir kinetic model (textbook, not a measurement) | gas molecules | fraction of sites filled, θ | Adsorption rate ∝ (1−θ)P; desorption rate ∝ θ; rest at θ = bP/(1+bP) | Derivation | Yes, by desorption | [PART] |
| A4 | English Wikipedia, 2008 snapshot | edits | how many revisions the words an edit removes have already survived ("persistence") | Revert probability **rises** about log-linearly from about 0.016 to 0.25 across 1 to 2048 revisions survived. The logistic coefficient is +0.164 per s.d. (p<.0001), with words added and removed, editor history and "toes stepped on" controlled | Identity-revert detection on about 1.4 M revisions by registered editors, bots removed | Words leave only when removed; no decay | [FULL] |
| A5 | GitHub pull requests (291 projects, 2013) | pull requests | commits on the files touched in the 3 months before the PR | This feature dominated the random-forest prediction of merging (AUC 0.94 with it, file count and code size). The share rejected **falls** where the area is active | Random forest on GHTorrent | It is a 3-month window, so it measures recent activity, not a lasting store | [FULL] |
| A6 | GitHub pull requests (11,230 projects, about 3.3 M PRs) | pull requests | "# commits on files touched" | Odds of merge **rise** (OR 1.09 per s.d.), so rejection falls. The effect is OR 1.30 before mid-2016 and about 0.99 after, i.e. it vanishes | Mixed-effects logistic regression | Window not stated in the paper | [PART: HTML, about 100k of 124k characters] |
| A7 | Web of Science, 241 fields, 1960–2014 | new papers | the field's established canon (the variable is *papers per year*, a flow) | Larger yearly output goes with lower chance that a new paper reaches the top 0.1% and with more stable top-cited lists, so the "entry refused" share **rises** with field size | Regressions and lowess, with time checks in the SI | Citations to non-top papers decay (about 17–25% a year); top papers do not | [PART via PMC page] |
| A8 | Habituation (behavioural review) | repeated stimuli | not measured; inferred decrement | The response falls with repeated stimulation to an asymptote. Spontaneous recovery comes when the stimulus is withheld. Some protocols last days to weeks | Review of characteristics | Short-term: yes (recovery). Long-term: slower | [FULL via PMC page] |

### Notes on the best-documented cases

**A1. Zhang, Jansen, Kleyn & Juurlink 2023, "Adsorption dynamics of O₂ on Cu(111): a supersonic molecular beam study", Phys. Chem. Chem. Phys. 25:14862–14868, doi:10.1039/d3cp01215h.** Read: §2 methods, §3 Fig. 3, §4 Eq. 2.
- *Says:* Sticking falls strictly linearly with coverage at every energy and surface temperature measured. The authors take this as evidence against a long-lived mobile ("extrinsic") precursor, which would hold sticking roughly flat up to intermediate coverage and then drop it sharply (§4).
- *Maps:* This is the record's simplest hardening law, measured directly. The share sent back is 1 − S₀(1 − θ/θ_max), which rises linearly with the store.
- *Breaks:* Desorption is not measured. On this surface the store may not leak at all on the time of the experiment, so the record's "with any loss" condition is not shown. Coverage is normalised per run, so θ_max is not known absolutely. The share sent back also depends on incident energy and angle, i.e. on the arrival, not only on the store.

**A2. Head-Gordon, Tully, Schlichting & Menzel 1991, "The coverage dependence of the sticking probability of Ar on Ru(001)", J. Chem. Phys. 95:9266–9276, doi:10.1063/1.461207.** Read: abstract on the TUM portal page.
- *Says:* Sticking rises with coverage. The abstract attributes this to efficient energy transfer into the adsorbed layer (well-matched masses and a deformable adlayer).
- *Maps:* This is a measured **softening** surface: the more is held, the less is sent back.
- *Breaks:* Only the abstract was read. The layer is physisorbed on a cold crystal; the abstract gives no number for its loss rate. The paper is not about memory or bistability, and whether the softening is steep enough to meet the record's condition is not given anywhere I read.
- *Not verified:* the search snippet's report that O₂ on W(110) rises to a maximum near 0.2 ML at some energies (core.ac.uk record); not opened.

**A3. LibreTexts, Nix, "Surface Science", §2.3 "Kinetics of Adsorption" and §3.3 "Langmuir Isotherm from a Kinetics Consideration"** (chem.libretexts.org, read 2026-11-11).
- *Says:* R_ads = c(1−θ)P(2πmkT)^(−1/2)e^(−Ea/RT) and R_des = νc′θe^(−Ed/RT). Setting them equal gives θ = bP/(1+bP). The stated assumptions are localised sites, saturation at full occupancy, and b constant only if the adsorption enthalpy does not depend on coverage.
- *Maps:* This is the record's simplest law term for term: rate = kI(1−ρ) − λρ, rest ρ* = kI/(kI+λ), with I ↔ P and λ ↔ the desorption rate. The record's lead from memory is **confirmed**.
- *Breaks:* In Langmuir the store *is* the coverage that blocks arrivals. Nothing is "worked into structure" beneath. The page also notes that a coverage-dependent enthalpy breaks the form, and that is exactly where non-monotone sticking enters.

**A4. Halfaker, Kittur, Kraut & Riedl 2009, "A jury of your peers: quality, experience and ownership in Wikipedia", WikiSym '09** (opensym.cs.fau.de/ws2009/Proceedings/p115-halfaker.pdf). Read in full: §3 methods, §4.1 with Fig. 2, §4.5 with Tables 1–2, §5.
- *Says:* The sample is about 1.4 M revisions by registered editors, bots removed, from the January 2008 English snapshot; self-reverts are excluded (§3). Identity reverts are detected and said to capture about 94% of revert activity (§3.1). An edit is more likely to be reverted the longer the words it removes have survived (Fig. 2). There is a spike for removing words just added. Table 1 gives the regression: persistence of removed words +0.164 per s.d.; number of *active* editors (edited article or talk page in the last two weeks) whose words are removed +0.231; the editor's recent quality −0.183; the editor's recent reverts +0.318. The authors read the active-editor effect as ownership (§5: "feelings of ownership may inappropriately lead them to discard high quality edits").
- *Maps:* This is the closest published test of "the chance an arrival is sent back rises with accepted work already at that spot". The spot is the set of words an edit would remove. It controls for the sender's history and for recently active owners, which is a stand-in for recent activity.
- *Breaks:* (i) The arrival is rejected for *removing* stored work, not for landing where work is stored. An edit that only adds text has no "persistence of removed words". (ii) Persistence is counted in later revisions, so "store" and "arrivals that left it untouched" are the same count. (iii) The authors read persistence as *quality*. A quality reading and a hardening reading predict the same sign. (iv) There is no control for article age, article length, page protection or tools. (v) The store never leaks, which is outside the record's "with any loss" case.

**A5. Gousios, Pinzger & van Deursen 2014, "An exploratory study of the pull-based software development model", ICSE 2014, doi:10.1145/2568225.2568260** (TU Delft accepted manuscript). Read: Table 1 (p. 8), §6–7, Table 3.
- *Says:* 84.73% of PRs are eventually merged. `commits_on_files_touched` is "Number of total commits on files touched by the pull request 3 months before the pull request creation time" (Table 1). It dominates the merge classifier. The authors read it as touching "an actively developed part of the system" ("yesterday's weather", §7). Of the non-merged PRs, 18% were "superseded" (Table 3).
- *Maps:* This is the record's named rival, "recent activity", measured. More recent work at the spot goes with *less* rejection.
- *Breaks:* A 3-month window is not an accumulated store. Rejection is a project decision, not a property of the files. Merges made outside GitHub are hard to detect, and the paper discusses its merge heuristics (§4).

**A6. Zhang, Yu, Gousios & Rastogi, "Pull request decisions explained: an empirical overview", IEEE TSE 49(2):849–871, 2023, doi:10.1109/TSE.2022.3165056; arXiv 2105.13970v1 (HTML).** Read: §II-B Table II, §III-A Table V, §III-B5 Table VI, §V. The last 24k characters were not read.
- *Says:* The data are the GHTorrent dump of 1 June 2019 plus API data. In the base model, `commits_on_files_touched` has OR 1.09 for merge; `project_age` OR 1.11; `prev_pullreqs` OR 1.15. In the period split, the files-touched effect goes from OR 1.30 (7% of explained variance) before 2016-06 to about 0.99 after. The authors' untested reading is that contributions spread out as projects mature. The model has no interactions and no variable for prior *merged* work on the same files. The dataset is on Zenodo (record 4837134) and the scripts on GitHub (§IV-C). The licence is not stated in the text read.
- *Maps:* At the scale of projects and files, accepted work nearby goes with slightly *less* rejection, the softening sign, and the effect fades with time.
- *Breaks:* Same as A5. Older projects also differ in who submits. The authors themselves warn against comparing explained variance across models (§V).

**A7. Chu & Evans 2021, "Slowed canonical progress in large fields of science", PNAS 118(41):e2021636118, doi:10.1073/pnas.2021636118.** Read: Results Figs. 1–4, Materials and Methods, Discussion, via the PMC page (summarised).
- *Says:* Field size is "the number of papers published in a field in a given year". Larger fields have more concentrated citations (Fig. 1A), a more stable top-50 (rank correlation about 0.25 at 1,000 papers a year to about 0.74 at 100,000; Fig. 1B), a lower chance for a new paper to reach the top 0.1% (Fig. 3A), and fewer disruptive papers (Fig. 4). Time is checked in SI Table S1. The authors say other causal explanations cannot be ruled out.
- *Maps:* A canon that refuses entry more often as the field grows looks like hardening at the scale of a field.
- *Breaks:* The driver is the *flow* of arrivals, not the accumulated stock. Under the record's law, a larger I gives a harder rest anyway (C-045 item 2). So this pattern cannot tell "harder because more is stored" from "harder because more is arriving". There is no single spot, and "taken in" (citation) is graded, not split two ways.

**A8. Rankin et al. 2009, "Habituation revisited: an updated and revised description of the behavioral characteristics of habituation", Neurobiol. Learn. Mem. 92:135–138, doi:10.1016/j.nlm.2008.09.012.** Read: the ten characteristics and the sections on sensitization and adaptation (PMC2754195).
- *Says:* The response decreases progressively to an asymptote (#1). It recovers spontaneously when the stimulus is withheld (#2). Habituation gets faster over repeated series (#3). Weaker stimuli habituate more (#5). Stimulation past the asymptote can delay recovery (#6). The decrement is specific to the stimulus (#7) and can be reversed by dishabituation (#8). Long-term habituation can last days to weeks (#10). Sensitization can come before the decrement, which is the dual-process view of Groves & Thompson 1970 (not opened).
- *Maps:* If "sent back" means "not responded to", then habituation is a falling response, i.e. hardening against a repeated arrival, with leakage (#2). Characteristic #3 (faster re-habituation) and #10 (long-term) are history dependence of a kind the record does not model, carried by a slower second process.
- *Breaks:* The response is the organism's output, not a split of the arriving energy, and the "store" is not observed. #7 and #8 show that the effect depends on *which* stimulus arrives, which a single scalar store cannot represent.

**Judgment on (A).** Measured dependences run both ways. Hardening (A1, A4, A7) and softening (A2, A5, A6) are both on record, often in the same field depending on the material or the scale. None of the measured cases also measures the store's loss rate together with the share function, which is what the record's condition k·I·sup(−r′) > λ needs. No case found shows two resting levels at the same arrival rate *caused* by softening at a single spot.

---

## (B) The two general theorems the record's results are instances of

### B1. Multiple rest states need a positive circuit (Thomas's first rule)

**Soulé 2003, "Graphic requirements for multistationarity", ComPlexUs 1:123–133; arXiv q-bio/0403033.** Read: §§1–5 (pp. 1–15 of the arXiv text).
- *Says (Theorem 1, p. 10):* Take a differentiable F on an open product of intervals Ω ⊂ ℝⁿ. Let G(a) be the signed graph of the Jacobian at a. If dx/dt = F(x) has at least two **nondegenerate** zeros (det J ≠ 0) in Ω, then for some a, G(a) contains a positive circuit (product of edge signs +1). The proof goes through Gale–Nikaido univalence (§3.2).
- *Says, limits:* Degenerate zeros are needed. F(x,y)=(−xy², −y) has a line of zeros and no positive circuit (§3.4). An **open** domain is needed. On the closed quadrant, an explicit F has two nondegenerate zeros and no positive circuit (§3.5). Theorem 6 (§5.2) restores the rule on any domain if positive decay terms are left out of the graph.
- *Says, on lineage:* Earlier proofs, for Jacobian signs that do not depend on the state, are by Snoussi and Gouzé (§2.3 remark; neither opened).

**Richard & Comet 2011, "Stable periodicity and negative circuits in differential systems", J. Math. Biol.** (author copy dated September 2010). Read: §§1–3, pp. 1–5.
- *Says:* They state the rules in global and local versions. Conjecture 1′ (local, positive circuit) is proved by Soulé (p. 2).

**How the record's result 3 maps.** The record has one variable, the store σ, with F(σ) = kI(1 − r(σ)) − λσ. Its Jacobian is the single self-loop F′ = −kI·r′(σ) − λ. A positive circuit in a one-variable system is a positive self-loop: F′ > 0 somewhere, i.e. kI·(−r′) > λ. That is exactly the record's softening condition. The record's result 3 is the one-variable case of Thomas's first rule, and in one dimension it follows from the mean value theorem.
- *Stronger than Soulé:* the record also proves global convergence (items 1–2). That holds because the system is one-dimensional, not because of Thomas's rule.
- *Weaker than Soulé:* it covers one store with no coupling between stores.
- *Hypotheses to check:* the store lives on [0, ∞), a closed set, and Soulé §3.5 shows that closed domains can break the rule in two dimensions. In one dimension a rest at σ = 0 needs F(0) = kI(1 − r(0)) = 0, i.e. full reflection at zero store. That is the one boundary case to state.
- *Wording:* C-045 says a second rest is proved "separated from the first, not as stability". Soulé's hypothesis is nondegeneracy, also not stability. The two match.

**Consequence the record does not state.** In more than one variable, a positive circuit can be made of **two negative edges**, since the circuit's sign is the product of its edge signs (Soulé §1.1). Two stores that each harden (negative self-loop), but each of which *reduces* what the other takes in, form a positive circuit. Thomas's rule then allows bistability with no spot softening in its own store. This is a route to history that the record's one-variable theorem does not cover; see C2.

### B2. Sustained oscillation needs a negative circuit of length at least two, and gradient flows cannot oscillate

**Richard & Comet 2011** (as above). Read: pp. 2–5.
- *Says:* Conjecture 2 (global): if dx/dt = f(x) has a stable periodic solution, then the union graph G(f) has a negative circuit of length at least two. Snoussi (1998) proved it when the Jacobian signs do not depend on x and G(f) is strongly connected. Gouzé (1998) proved a semi-circuit version under constant signs (p. 4, remarks). Richard & Comet then prove Conjecture 2 in general by induction on dimension (pp. 4–5).
- *Says:* the **local** version 2′ (a negative circuit of length ≥ 2 at some single point) is **false**. They give a smooth two-variable counterexample with a stable limit cycle in which, at every point, the two cross-derivatives are never both nonzero (pp. 2–3).

**Durey 2020, "On the existence of limit cycles", MIT 18.353J notes** (math.mit.edu). Read: p. 1.
- *Says:* If ẋ = −∇V(x) for a continuously differentiable, single-valued V, then no closed orbits exist. If a Lyapunov function strictly decreases away from x*, then no closed orbits exist and x* is globally attracting.

**Bernstein 2007, "Ivory Ghost" (Ask the Experts), IEEE Control Systems Magazine 27(5):16–17, doi:10.1109/MCS.2007.903688** (umich author copy). Used for G1 below.

**How the record's result 5 maps.** C-045 item 5 (a periodic run of a downhill flow never moved) is the standard gradient theorem in Durey. Two further points the record does not state:
- Any one-variable autonomous flow is a gradient flow, with V = −∫F. So a single store under constant arrivals cannot pulse at all, whatever r is.
- Pulsing needs at least two coupled variables and, by Richard–Comet, a negative circuit of length ≥ 2 somewhere in the global graph. A self-loop does not count.

The record's "what it must be instead is not proved" can be narrowed from the literature: the inside must have at least two variables, and its global graph must contain a negative circuit of length ≥ 2. That condition is necessary, not sufficient. The record's weaker statement, that the slope becomes small arbitrarily late, is consistent with Durey's notes. Neither source gives convergence without further hypotheses.

---

## (C) Routes to memory, and counterexamples to "memory needs softening"

The record's memory theorem is about **rest states of one store under constant arrivals with positive loss**. The literature read here shows at least five other ways history persists. Each falls outside one hypothesis of that theorem, and none contradicts the theorem inside its hypotheses.

**Keim, Paulsen, Zeravcic, Sastry & Nagel 2019, "Memory formation in matter", Rev. Mod. Phys. 91:035002; arXiv 1810.08587.** Read: full section list; §§I, II.2, II.3, III, IV.1–IV.3, VI, VII.3, X.1 (ar5iv HTML, read in two passes).
- *Says:* A system in equilibrium "has no memory of its past" (§I), and many memories are tied to far-from-equilibrium behaviour (abstract).
  - Memory of the largest input: the Kaiser effect (a crumpled sheet remembers its largest strain) and the Mullins effect (rubber remembers its largest stress) (§II.2).
  - Return-point memory comes from bistable "hysterons", as in the Preisach model, where each domain switches at its own thresholds (§III.1). It holds "as long as the interactions are ferromagnetic" (Sethna et al. 1993, §III.3).
  - Under cyclic shear, a steady state remembers the largest amplitude and persists only while the strain stays inside the past extremes (§IV.1). Multiple transient memories collapse to that over long times (§IV.2).
  - Aging can proceed logarithmically, and the Kovacs effect is explained by modes with different relaxation times (§VI, §VII.3).

| Route | Example (source) | Mechanism | Which hypothesis of the record's theorem it leaves |
|---|---|---|---|
| C1. No loss, plus a threshold | Kaiser and Mullins memories of the largest input (Keim §II.2); dry friction (Bernstein 2007) | Irreversible change that does not relax; below the past maximum nothing new is taken in | λ > 0. With λ = 0 the record's law has a continuum of rests (Bernstein: friction has "a continuum of equilibria") |
| C2. Many stores, coupled | Positive circuits of two negative edges (Soulé §1.1); Preisach populations of hysterons (Keim §III) | Bistability made by interaction, or many independent bistable elements | one variable. Each hysteron is itself bistable, but a population of stores can show return-point memory although no single "patch law" was written |
| C3. Many slow timescales (transient memory) | Cascade synapses (Fusi, Drew & Abbott 2005); logarithmic aging (Keim §VI) | Memory decays as a power law over a wide window, yet a unique equilibrium exists | "rest state" as the test. Memory is a long transient, not a second rest |
| C4. Hardening that produces long memory | Cascade model: repeated same-direction events push a synapse to states with lower transition probability (Fusi 2005, Fig. 2) | Metaplastic hardening, i.e. less change per later arrival | it gives slow forgetting, not multistability. It is a **hardening** route to long-lived memory |
| C5. Discrete, rate-independent elements | Thermostat; Preisach (Bernstein 2007; Keim §III.1) | Two attracting equilibria per element at the same input | each element is a softening (positive-feedback) unit in the record's sense, so this route *needs* softening inside the element |

**Fusi, Drew & Abbott 2005, "Cascade models of synaptically stored memories", Neuron 45:599–611, doi:10.1016/j.neuron.2005.02.001** (copy on a journal-club site, itb.biologie.hu-berlin.de; I cannot confirm it is authorised). Read: pp. 599–605, "Memory Lifetimes", "Power-Law Forgetting", "The Cascade Model", "Model Results", Figs. 2–4.
- *Says, binary bounded synapses:* With transition probability q and plasticity events at rate r, a trace decays as exp(−qrt). Its lifetime grows only as ln(q√N)/(qr). The authors note the cause is ongoing plasticity, "not to any intrinsic decay mechanism" (p. 601, citing Amit & Fusi 1992, 1994, not opened). Any biophysically plausible model must have an equilibrium distribution of strengths. Unbounded models have none (p. 602).
- *Says, cascade:* Each strength has a cascade of n states. Plastic transitions occur with probabilities qᵢ = x^(i−1). Metaplastic transitions push a synapse deeper on repeated same-sign events (Fig. 2). The signal decays as t^(−3/4) until qₙrt ~ 1, then exponentially (Fig. 4).
- *Maps:* Here forgetting comes from *later arrivals overwriting*, not from a leak, and a hardening rule (deeper means less plastic) lengthens memory. Long memory with hardening is possible in the sense of slow forgetting. The cascade still has a unique equilibrium, as the record's theorem would lead one to expect.
- *Breaks:* Synapses are units in a network, not surfaces splitting an energy. "Memory" here is a signal-to-noise ratio across many synapses.

**Judgment on (C).** Inside its own hypotheses (one store, constant arrivals, positive loss, rest states as the test), "a second rest state needs softening" is the one-variable Thomas rule and is not contradicted by anything read. Outside them, history persists without any spot softening in at least four ways:
- with no loss (C1);
- through coupling between stores (C2);
- through slow, many-timescale relaxation, including hardening cascades (C3, C4);
- through rate-independent threshold behaviour with a continuum of equilibria (C1, and G1 below).

The counterexamples to "memory needs softening" are therefore counterexamples to the *informal* reading, not to the theorem.

---

## (D) Human records: what is published, what was controlled, which public data could carry the design

| Record | Studies opened in this run | Direction of "rejected given accepted work at the spot" | Controls reported | Main uncontrolled factors |
|---|---|---|---|---|
| Wikipedia | Halfaker et al. 2009 [FULL] | Rises (removing long-surviving words is reverted more) | the editor's recent quality and reverts, experience, tenure, future activity, words added and removed, active editors whose words are removed (two-week window) | article age and length, protection, tools and bots beyond bot removal, the topic |
| GitHub PRs | Gousios et al. 2014 [FULL]; Zhang et al. 2023 [PART] | Falls (activity on the touched files goes with merging); fades after 2016 | Zhang: about 95 factors incl. core member, submitter's prior PRs, CI, project age, team size, random intercept per project | no prior-*merged*-work variable; no interactions; window of files-touched unstated in Zhang |
| Science canon | Chu & Evans 2021 [PART] | Rises with yearly field output | year (SI); per-field analyses | flow versus stock; citation practices |
| Patents | none on rejection against accumulated prior art | not found | — | — |

**Suh, Convertino, Chi & Pirolli 2009, "The singularity is not near: slowing growth of Wikipedia", WikiSym '09.** Not opened in this run. The PDF URL was found (opensym.cs.fau.de/ws2009/Proceedings/p108-suh.pdf), but I did not fetch it. Halfaker et al. 2013 ("The rise and decline of an open collaboration system") was not opened either. Their findings as reported in the snapshot's `VERIFY-S.md` are not reused here.

**Not found: patents.** I found no study, in the searches run, that relates the chance a patent application is rejected to accumulated prior art in its class. That is "not found", not "does not exist".

**Benchmark for the science-of-science line.** Jones, "The burden of knowledge and the 'death of the Renaissance man': is innovation getting harder?", Rev. Econ. Stud. 76:283–317, 2009; NBER w11360. Read: abstract page.
- *Says:* A growing stock of knowledge raises the burden of education, which pushes toward specialisation and teams. The tests are "consistent with" the model; no causal identification is claimed.
- *Maps:* A stock that raises the cost of a *later arrival's entry*. This is a hardening reading at the scale of a field.
- *Breaks:* It concerns the inventor's training, not rejection at a spot.

**Park, Leahey & Funk 2023** (Nature 613:138–144). The page redirected to a publisher sign-in/cookie endpoint. I did not follow it and did not seek another copy; see F.

**Public datasets that could carry the design on file.** Named and described only; none fetched or downloaded.

| Dataset | What it records | Access as seen in this run | Fit to the design |
|---|---|---|---|
| Wikimedia database snapshots (used by Halfaker et al. 2009, §3) | every revision; identity reverts recoverable by text checksum | "made available by the Wikimedia Foundation" (Halfaker §3); licence terms **not verified in this run** | Best fit. Per-spot stores can be built at word or section level, recent activity by time window, sender history by editor |
| GHTorrent dump of 1 June 2019 (Zhang §II-B) | PRs, commits, merge state | described as "publicly available" (Zhang §II-B); terms not verified | Per-file accumulated merged work can be computed; recent activity is separable from it |
| Zhang et al. replication data, Zenodo 4837134 (Zhang §IV-C) | 3.3 M PRs × about 95 factors | licence not stated in the text read | Ready table, but it has no prior-merged-work variable |
| USPTO Patent Examination Research Dataset (PatEx) | application data and transaction histories for about 9.2 M applications in Public PAIR, complete to Jan 2015 | Graham, Marco & Miller, USPTO Economic Working Paper 2015-4 [PART: pp. 1–3], released under the Open Government Initiative. Applications before late 2000 are badly selected (abstract) | Grant versus abandonment per application. Accumulated prior art per class would need a separate citation source |
| Web of Science (Chu & Evans) | papers and citations | commercial licence | not public |

Note on PatEx: that working paper carries a notice that it may be cited in published work only with the authors' agreement (p. 1). The peer-reviewed version is J. Econ. Manag. Strategy 27(3):554–578, 2018, doi:10.1111/jems.12263 (not opened).

**What the design would need to separate (judgment, drawn from the controls above).**
- Hardening by store: the store (accepted work still standing at the spot) against the share later rejected, with recent arrivals held fixed.
- The recent-activity rival: Gousios's "yesterday's weather", which pulls the other way.
- Sender effects: Halfaker's editor history.
- Ownership: Halfaker's active editors with words removed.
- Time and tools: Zhang's period split.

The published studies each control some of these and none controls all.

---

## (E) Where each analogy breaks

- **Surface adsorption (A1–A3).** The store *occupies* the spot. It blocks arrivals rather than being "work changing the structure beneath". Loss (desorption) is thermally activated and usually not measured in the same run as sticking. Sticking also depends on the arrival's energy and angle, so the share sent back is not a function of the store alone.
- **Wikipedia (A4).** An arrival is rejected for what it would *remove*, not for where it lands. The store never leaks. The count of "survived revisions" is also a count of arrivals, so store and arrivals are entangled. Quality, ownership and hardening all predict the same sign.
- **Pull requests (A5, A6).** Rejection is a decision by a project's maintainers. The measured variable is recent activity, a flow over a window, and it predicts the softening sign. A project is not a surface.
- **Science canon (A7).** The driver is the arrival flow. Under the record's hardening law a larger flow already gives a harder rest, so the observation cannot single out a stock effect. Entry is graded.
- **Habituation (A8).** The response is an output, not a split of arriving energy. The decrement is specific to the stimulus, which a scalar store cannot carry.
- **Memory in matter (C1, C5).** Rate-independent, often without loss, often driven by an *input amplitude* rather than a flow of arrivals.
- **Cascade synapses (C3, C4).** Memory is a population signal against noise; the units are not spots on a surface.
- **Thomas's rules (B).** These are theorems about the sign structure of a Jacobian. They give necessary conditions only, never sufficient ones. Their proofs need an open domain and nondegenerate zeros.

---

## (F) What was searched, what was not covered, refusals and lapses

**Searched (web search, generic scientific queries only):**
- Keim et al. memory in matter; Soulé's proof of Thomas's conjecture; Gouzé 1998; Snoussi 1998;
- the gradient-system theorem; King–Wells sticking against coverage; sticking that rises with coverage; the Kisliuk precursor model;
- the Kaiser effect and felicity ratio; the Mullins review (Diani et al. 2009); habituation (Rankin 2009); Fusi–Drew–Abbott cascade;
- Scheffer et al. 2001; Carpenter, Ludwig & Brock 1999; Halfaker 2009; Suh 2009; Zhang et al. PR decisions; Gousios 2014;
- Chu & Evans 2021; Park, Leahey & Funk 2023; Jones 2009; patent rejection and prior art; PatEx;
- rate-independent versus rate-dependent hysteresis; plant–soil feedback designs; Kirkwood, Rioult & Bear 1996.

**Leads from the coordinator's memory and their status:**
- *Confirmed by a source opened:* Langmuir form; King–Wells method (A1); Thomas's rules and Soulé's proof (B); Keim et al. RMP (C); Kaiser and Mullins effects (via Keim §II.2); Preisach / return-point memory (via Keim §III); habituation (Rankin, which updates Thompson & Spencer 1966 and Groves & Thompson 1970, neither opened); Fusi, Drew & Abbott 2005; Halfaker 2009 (found in place of the 2013 paper); Gousios 2014; Chu & Evans 2021; Jones 2009 (abstract only).
- *Read only as citations inside another source:* Amit & Fusi 1994.
- *Not opened:* Bienenstock, Cooper & Munro 1982 (refused, see below); Scheffer et al. 2001 (only unofficial copies found, and the government copy's host did not resolve); Carpenter, Ludwig & Brock 1999 (no full text found); Suh et al. 2009 (found, not fetched for time); Halfaker et al. 2013; Park et al. 2023 (sign-in redirect); Kisliuk 1957; Diani et al. 2009 (on HAL, which refused); Kirkwood et al. 1996 (paywalled; the PMC follow-up hit a CAPTCHA).
- *Not covered at all:* immune priming, tolerance and trained immunity; ecology beyond the plant–soil feedback editorial; work hardening with static recovery in metals.

**Refusals (final for this session, not retried by any other route):**
- mdpi.com (403, the rock Kaiser-effect paper);
- hal.science robots file (Anubis "Access Denied");
- jneurosci.org (403, BCM 1982);
- data.commerce.gov (403, the office-action dataset page);
- nature.com (303 to a sign-in endpoint, not followed);
- pmc.ncbi.nlm.nih.gov (reCAPTCHA on the last request, PMC33630). Earlier PMC reads (A1, A7, A8) came before it;
- documents.deq.utah.gov (host did not resolve).

**Conduct lapses (recorded here because this run writes only this file; the lead is asked to carry them to `RESULTS.md`):**
1. arxiv.org's robots file asks for a 15-second crawl delay. I made five requests to arxiv.org and did not time the gaps. Most were minutes apart, but the Soulé PDF request followed the robots read closely and may have come within 15 s.
2. ar5iv.labs.arxiv.org was fetched twice without reading that host's own robots file.
3. chem.libretexts.org was fetched twice before its robots file was read (crawl delay 5 s); the third request came after reading it.
4. Four PDFs (Soulé; Richard & Comet; Fusi et al.; Halfaker et al. 2009) plus the Gousios, PatEx, Durey and Bernstein PDFs were cached by the fetch tool. Their text was extracted locally with macOS PDFKit inside the session scratchpad. They are single papers, not corpora, and nothing was saved into the repository.
5. The Fusi et al. copy came from a university journal-club page whose authorisation I cannot confirm.

No browser-style user agent was set; I used only the fetch tool's own identification.

---

## (G) Coordinator's additions

### G1. Lag against true history dependence

**Bernstein 2007, "Ivory Ghost", IEEE Control Systems Magazine 27(5):16–17, doi:10.1109/MCS.2007.903688.** Read in full (pp. 16–17).
- *Says:* A stable linear system under sinusoidal forcing traces a loop because of phase shift. As the frequency goes to zero, "the loop begins to narrow until, in the dc limit, the loop collapses". A mass on a spring with a viscous dashpot is the example: loop area is the energy dissipated per cycle, and it vanishes as forcing slows. A loop that persists in the dc limit is hysteresis, and "No linear system can be hysteretic". Dry friction is the example: a book slid back and forth dissipates energy however slowly it moves, and "experiments confirm" this. Ferromagnets have a loop of the same shape at every frequency (rate-independent hysteresis). Under very slow forcing, hysteresis requires the system to be **multistable**, with more than one attracting equilibrium at the same input. Friction has "a continuum of equilibria" (bristles bent either way); a thermostat has a finite set.
- *Observable that separates them:*
  - Rate-dependent lag (inertia, viscous relaxation): any constant push eventually moves the state, and the cycle's area goes to zero as the driving slows.
  - Rate-independent hysteresis (friction, pinning, bistable elements): the area tends to a nonzero limit as driving slows, and there is a threshold push below which nothing moves.
  - The two tests: loop area against driving rate, extrapolated to zero rate; and the existence of a threshold push.
- *Examples in the sources read:* the viscous dashpot (rate-dependent, loop collapses) and dry friction (persistent, "experiments confirm"), both Bernstein. Return-point memory in cyclically sheared solids and the Kaiser effect show persistence below past extremes (Keim §§II.2, IV.1). No source opened gave a numerical rate sweep.
- *Maps:* The record's store with loss is a rate-dependent relaxation. It produces lag, and a slow enough cycle leaves no loop. So the "inertial mass" proposal belongs on the *lag* side: a heavy store moves slowly and still moves under any push. Persistent history needs multistability (Bernstein), which in one store needs softening (B1), or a continuum of equilibria, which needs zero loss in the relevant direction (C1).
- *Breaks:* Bernstein's discussion concerns a driven input–output map, not a store fed by arrivals. "Continuum of equilibria" for friction is his physical picture, not a proof.

### G2. Where the memory sits, and permanent against leaking records

**Located in the receiver as opposed to the sender.**
- *Wikipedia (Halfaker et al. 2009, Table 1).* The sender's history (recent quality, recent reverts, experience) and the receiving text's history (persistence of removed words, active editors whose words are removed) enter one regression. Both stay significant, also in the subsample of editors older than 90 days. This is a statistical separation, not an experiment.
- *Pull requests (Zhang et al., Table V).* Sender factors (core member, prior PRs) and spot factors (commits on files touched) are separated the same way, also observationally.
- *Habituation (Rankin et al. 2009).* This is the cleanest separation found, though it is within the receiver: it splits central habituation from receptor adaptation or fatigue. Stimulus specificity (#7) and dishabituation (#8) locate the decrement downstream of the sense organ, since adaptation or fatigue would generalise within a modality.
- *Swap designs.* The two-phase plant–soil feedback design conditions soil with one set of plants and then grows fresh plants on it: fresh senders on an aged receiver. It is the closest standard version of the coordinator's swap test. Heinze, Bezemer & Joshi 2020 (Front. Ecol. Evol. 8:231, doi:10.3389/fevo.2020.00231; editorial, read in full) shows the design in use. It reports that field environmental factors mostly overwhelm the soil effects. It does not describe sterile controls or how fast the legacy decays. The original design paper (Bever et al. 1997) was not opened. The deprivation experiments in visual cortex (Kirkwood et al. 1996) test tissue with different histories under identical stimulation, but were not opened in this run (paywall, then CAPTCHA).
- **Not found:** an experiment that swaps an aged sender onto a fresh surface *and* a fresh sender onto an aged surface in the same study.

**Permanent against leaking records, and what permanence does to the long run.**
- *Permanent:* Wikipedia persistence (no decay; A4). Kaiser and Mullins damage (Keim §II.2). Unbounded synaptic weights (Fusi et al. p. 602, which "is no equilibrium distribution" for unbounded models, so the state drifts without limit).
- *Leaking:* desorbing adsorbates (A3); habituation's spontaneous recovery (A8 #2); bounded synapses, which leak through overwriting rather than decay (Fusi et al. p. 601).
- *What a permanent record does, in the sources read:*
  - Below the past maximum, new input is not taken in, so the record freezes. Above it, the record grows (Kaiser and Mullins, Keim §II.2; return-point memory, §III).
  - An unbounded store has no equilibrium (Fusi p. 602).
  - The cascade model avoids freezing only by a reset that stops synapses progressing ever deeper and becoming "highly resistant to further plasticity" (Fusi p. 603).
- **Judgment.** In the record's terms, λ = 0 with hardening gives a store that rises monotonically toward full reflection (ρ → 1 under any steady I > 0). The spot ends up sending everything back: resistance rises toward a ceiling and the spot freezes. With a share function capped below one, the store instead grows without limit, since nothing pays it out. Which of these the record's law allows is the owner's choice of r and λ, not something the sources decide.
