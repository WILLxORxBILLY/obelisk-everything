# Sources for candidate predictions in sign-or-order form (tracker #100)

```text
tracker:   #100 (adviser file; owner of PREDICTIONS.md is alpha-trion; reviewer starscream)
author:    skyfire (sources and prior art), 2026-10-29
brief:     records/runs/20261029-predictions/brief.md, "Advisers", skyfire paragraph
base:      worktree obelisk-head-2-a53011 at 45aea6b (read only; nothing in theory/ edited)
log:       records/runs/20261029-predictions/requests.log (every network request, with time, UA, status)
status:    advice only. Nothing here is a prediction of the theory, adopts a claim, or selects a
           drawing, normalization, reading of activation, containment rule or meaning of "agent".
```

Labels used throughout. **[S]** is what a source says, with its locator. **[R]** is what an Obelisk record on disk says, with its path and line or section. **[M]** is my mapping of a source onto Obelisk's objects. **[J]** is my own judgement or derivation. Everything marked [M] or [J] is for alpha-trion to check or reject. None of it carries a source's authority.

## 0. What I did, what I did not cover, and how I behaved on the web

**On disk (read in full or in the parts cited):** `CLAUDE.md`; the brief; `design/PROGRAM-DESIGN.md` §§2-3, 5.1, 5.3, 5.6, 5.7, 5.12, 6.1-6.4, 7.4, 9; `design/PROGRAM-DESIGN-SOURCES.md` (method section and entries [1], [4]-[7], [9], [11], [12], [17], [18], [37], [70], [75]-[81], [84], [85], [87]); `records/runs/20261028-ooda/MEMO.md`; `theory/THEORY.md` §§1-11; `theory/CURRENT-POSITION.md` (searched for hypotheses and predictions); `theory/CLAIMS.jsonl` (every hypothesis and conjecture entry); `theory/conjectures/C-001`, `C-035` to `C-039`; `theory/changes/TC-016`; `theory/proofs/CLAIM-MAP.md` (state-law, normalization, week-facts, never-raises-instances, wedges, attraction, diminishing-returns entries); `records/runs/20261026-attraction-map/PACKET.md`; `records/runs/20261027-lean-attraction/RESULTS.md` §1; `records/runs/20261026-research-packet-review/review.md` (#30 part); `records/runs/20261026-lean-proofs/PACKET.md` §1 and T4; `records/runs/20261026-activation-speed/PACKET.md` §§1-2; `records/runs/20261029-rival-dynamics/brief.md`; the retained sources `theory/sources/geometry-20260930/{seal.md,DISPOSITION.md,visible-source.json}` and `theory/sources/push-20260923/latest-thinking-DIALOGUE.md` (passages cited). I also searched `theory/sources/` as a whole for "predict" and read every hit in context (§3).

**Web (all logged in `requests.log`):** JASSS (three article pages), Europe PMC's REST service on www.ebi.ac.uk (four searches, three full texts, one failure), rdrr.io (one page), one WebSearch discovery query. The robots files of jasss.org, www.ebi.ac.uk, econometricsociety.org and rdrr.io were read before any other request to those hosts.

**Not covered (not opened, so not cited as evidence):**

- Hegselmann and Krause (2002), full text. The JASSS page for it says the article "is only available in Portable Document Format". The brief says "no downloads", so I did not fetch the PDF. Every statement below about the Hegselmann-Krause model comes from Flache et al. (2017) and is marked as secondary.
- Deffuant et al. (2000), full text (publisher paywall). Its results are taken from the abstract quoted in `PROGRAM-DESIGN-SOURCES.md` [76] and from Deffuant et al. (2002) and Flache et al. (2017), and are marked as secondary.
- Axelrod (1997), full text. I used the abstract quoted in `PROGRAM-DESIGN-SOURCES.md` [78] and the account in Flache et al. (2017).
- Lorenz (2007) and Castellano, Fortunato and Loreto (2009), the reviews that Flache et al. ¶2.36 recommend. Both are PDF only, so they were not fetched.
- Meehl (1967, 1978, 1990) originals, which are PDFs. Meehl's point about directional predictions is taken from Szucs and Ioannidis (2017) and is marked as secondary. The Meehl 1978 and 1990 quotations in `PROGRAM-DESIGN-SOURCES.md` [5] and [6] were checked by that file's own pass on 2026-10-15. I did not re-open them.
- Orben and Lakens (2020), "Crud (Re)Defined". Europe PMC returned HTTP 500. I treated that as final for the session and did not retry by any route.
- Samuelson (1947), Lancaster (1962) and Ritschard (1983) on qualitative comparative statics. The search found them, but econometricsociety.org's robots file bars Anthropic's agents (details below), so nothing there was fetched. Their existence is discovery only, not evidence.
- Levins (1966, 1974), Puccia and Levins (1986), Dambacher et al. (2002): named in the LoopAnalyst documentation, not opened.
- Barnett et al. (2005) and Bland and Altman (1994) on regression to the mean. I found them, but Europe PMC does not list them as open access and I did not request them. Linden (2013) was used instead.
- Scheffer et al. (2009), cited inside C-038: not opened.
- The register's hypothesis files `experiments/register/hypotheses/H-001` to `H-017` and the October 12 research pass's `HYPOTHESES.md` (HY1-HY5). These live in the canonicle repository, which is not on this machine. For H-001 to H-017 I have only the statements and notes copied into `theory/CLAIMS.jsonl`.
- No search was made for the "null drift" as a named literature model. §1.6 is my derivation.

"Not found" anywhere below means not found in what I searched. It does not mean the thing does not exist.

**Conduct record (web rule of 2026-10-27, binding through the brief).**

- **User-agent.** Every request went through one curl wrapper that sends the same string, first request included: `Claude-User (Anthropic Claude agent 'skyfire' for Obelisk sources research, tracker #100; not a browser)`. No browser-style string was sent. The user's email was not sent. I did not use WebFetch at all, because I cannot see or set the user-agent it presents.
- **robots.txt.** I read each host's robots file first and obeyed it.
  - jasss.org: `User-agent: *` disallows only `/29/4/` and some admin paths. There is no crawl delay and no agent ban.
  - www.ebi.ac.uk: `User-agent: *` sets `Crawl-Delay: 10` and does not disallow `/europepmc/webservices/`. My requests to that host were 12 to 39 seconds apart (log).
  - rdrr.io: everything is allowed.
  - econometricsociety.org: `User-agent: ClaudeBot`, `anthropic-ai` and `Claude-Web` are each `Disallow: /`. I treated a ban on any Anthropic agent as covering me and made no request beyond the robots file. That refusal stands for the session.
- **Refusals and errors.** Besides the econometricsociety.org ban, one request returned HTTP 500 (Europe PMC, PMC7116247). Neither was retried by another route or under another name.
- **Downloads, sign-ins, terms, spending.** No PDF, dataset or corpus was fetched. There were no sign-ins, no terms accepted and no money spent. *For the head's judgement:* to extract text, the bodies of the HTML/XML pages I read (the three JASSS pages, the Europe PMC search results and full texts, the rdrr.io page) were written to this session's scratchpad. Nothing was written to the repository except this file and `requests.log`. I do not read this as "downloading", but I record it so the head can decide.
- **Lapses noticed: none.** One small logging note: the single SEARCH line was written a few seconds after the search ran, so its time is the time of logging.

## 1. Question 1: what the rival models predict, in sign-or-order form

### 1.1 The classes, as one review sorts them

**[S] Flache, Mäs, Feliciani, Chattoe-Brown, Deffuant, Huet and Lorenz (2017), "Models of Social Influence: Towards the Next Frontiers", JASSS 20(4) 2, https://www.jasss.org/20/4/2.html (read in full, HTML; paragraph numbers ¶ are the article's own).** Table 1 ("Three classes of social-influence models", after ¶2.8) gives each class's core result:

- **Assimilative (classical averaging).** "If relationships form a connected network, influence dynamics (with continuous opinions) inevitably generate consensus in the long run."
- **Similarity-biased (bounded confidence; Axelrod).** "Consensus can be avoided. If the similarity bias is sufficiently strong, then multiple homogenous but mutually different clusters emerge (fragmentation). Opinions, however, never leave the initial range."
- **Repulsive.** "Consensus can be avoided. Clusters form and may even adopt maximally opposing views (bi-polarization). Opinions can leave the initial range."

Further sign and order statements from the same paper:

| Model or class | Statement in sign-or-order form | Locator |
|---|---|---|
| Averaging | "Whenever there is influence, overall opinion differences in the network decline" | ¶2.14 |
| Averaging | Consensus forms "on a 'moderate' position close to the mean initial opinion" | ¶2.6 |
| Averaging | "the averaging assumption implies that opinions will never move outside of the range of initial opinions" | ¶2.20 |
| Voter model (neutral copying, nominal) | "this imitation dynamics typically entails eventual consensus in connected networks" | ¶2.16 |
| Bounded confidence, Deffuant form | One agent moves toward the other by μ(o_j − o_i) when \|o_i − o_j\| ≤ ε, and not at all otherwise (Eqs. 3-4). So the step is proportional to the distance inside the threshold and zero beyond it | ¶¶2.25-2.26 |
| Bounded confidence, Hegselmann-Krause form (secondary) | "every agent i adopts in one time step the average opinion of all those whose disagreement with i did not exceed ε" | ¶2.26 |
| Bounded confidence | "The smaller the confidence level, the smaller and more numerous are the opinion clusters" | ¶2.30 |
| Bounded confidence | "As clusters crystallize out, the differences between them increase until differences exceed the confidence level ε" | ¶2.31 |
| Bounded confidence with confident extremists | Extremization of most or all of a population is possible, including "single extreme convergence" | ¶¶2.32-2.34 |
| Bounded confidence | "in these models a population cannot become more extreme than its initial extremists" | ¶2.46 |
| Axelrod | Interaction probability equals the share of features with the same trait. Interaction "becomes impossible if two neighbors have nothing in common" | ¶2.37 |
| Axelrod | Cultural regions emerge "with maximal consensus within and disagreement on all features between neighboring regions" | ¶2.38 |
| Axelrod | More features mean more interaction and fewer, larger regions. More traits per feature mean the opposite | ¶2.42 |
| Similarity-biased, both forms | "the more similarity is needed to make social influence possible ... the smaller and more numerous are emergent opinion clusters" | ¶2.42 |
| Axelrod and bounded confidence | "A small amount of random noise greatly reduces opinion diversity". A noise form that preserves clusters also exists (Pineda et al.) | ¶¶2.44-2.45 |
| Assimilative vs repulsive | Opposite predictions about the *order* of contacts. Under assimilative influence "the outcome ... hardly depend[s] on who is when interacting with whom". Under repulsive influence, dissimilar-first contact makes bi-polarization likely | ¶3.16 |
| Survey data | Opinion landscapes show a central peak, off-central clusters and extreme peaks, each "consistent with" one class. It "is not possible to model such landscapes with the bounded confidence model and noise alone" | ¶¶3.20-3.22 |

Two remarks from the same paper bear on test design. **[S]** ¶3.15: "Standard opinion measures apply survey methods that provide measures on ordinal scales, making it impossible to directly test key model assumptions, such as the width of confidence intervals". ¶3.13: "there is no research quantifying these thresholds and their distributions in a population".

### 1.2 Bounded confidence, Deffuant-Weisbuch: cluster count and the shape of the pull

**[S] Deffuant, Amblard, Weisbuch and Faure (2002), "How can extremism prevail? A study based on the relative agreement interaction model", JASSS 5(4) 1, https://www.jasss.org/5/4/1.html (read, HTML).**

- ¶2.7: for a uniform initial distribution of width w and a common threshold u, the bounded-confidence model gives "a number of clusters which is roughly the integer part of w/2u (see Deffuant et al. 2000)". This is an order prediction: fewer clusters as the threshold widens.
- ¶1.11: bipolarisation to the two extremes "can almost never be obtained with the BC model". It is more specific to the relative-agreement model.
- Figure 2 caption (relative-agreement model): "When the distance between xi and xj increases, the variation of xj increases until a maximum and then decreases."

**[S] Deffuant et al. (2000)**, abstract only, as quoted and checked in `PROGRAM-DESIGN-SOURCES.md` [76]: "High thresholds yield convergence of opinions towards an average opinion, whereas low thresholds result in several opinion clusters".

### 1.3 Hegselmann-Krause

**[S] Hegselmann and Krause (2002), JASSS 5(3) 2, abstract page only (read).** The paper asks "When does opinion formation within an interacting group lead to consensus, polarization or fragmentation?" and says that "Section 3 presents for all these models major analytical results". I have not read Section 3 (PDF only, see §0). The update rule and the cluster statements above are Flache et al.'s account (¶¶2.26, 2.30). I could not check any analytical result specific to Hegselmann-Krause, for example whether the order of opinions is preserved. alpha-trion should not rely on one unless the head authorizes reading the PDF.

### 1.4 Axelrod's cultural dissemination

**[S]** Abstract, as quoted in `PROGRAM-DESIGN-SOURCES.md` [78]: "The model illustrates how local convergence can generate global polarization." The rest is Flache et al. ¶¶2.37-2.45 (table above).

### 1.5 Regression to the mean

**[S] Linden (2013), "Assessing regression to the mean effects in health care initiatives", BMC Medical Research Methodology 13:119, doi 10.1186/1471-2288-13-119 (read in full via Europe PMC, PMC3849564; CC BY).**

- Section "The regression to the mean concept": "individuals initially identified by their high values will likely have lower values on re-measurement in the absence of an intervention". "RTM is the result of both random measurement error and extremity of scores from the mean". "the more extreme the initial value, the greater the expected change will be in the follow-up score".
- Eqs. (5)-(6): for a group selected beyond a cut-off, expected pre-test mean = μ ± Cσ and expected post-test mean = μ ± Cσρ. So the expected change is ∓Cσ(1 − ρ). Its sign points toward the mean. Its size grows with how extreme the selection is (C) and with the unreliability of the measure (1 − ρ).
- Figure 2 discussion: the group near the overall mean "remained unchanged (because the mean value of this group was already close to the overall mean of the entire sample, there was nowhere to regress to)".

**[J]** What regression to the mean does *not* predict, under the bivariate-normal model of Eqs. (1)-(6) with equal pre and post variance: any change in the unselected population's mean or spread. The effect exists only when windows or units are selected by their starting value. This is standard bivariate-normal algebra. It is not a quotation from Linden.

### 1.6 A null drift (my derivation; no literature opened)

**[J]** Take independent, small, isotropic random steps of variance σ² per step in each coordinate, with no attraction.

1. **Pairs.** The expected squared separation of two cells grows by 2dσ² per step in d free coordinates. So a null drift predicts pairs moving apart in mean square, the opposite sign to every attraction model. For small steps, the share of windows in which a given separation grows is only slightly above one half.
2. **The gap.** To second order, the expected change of a smooth function g of the places is ½σ²Δg per step, plus whatever the walls do (cells may not enter the cone and must stay below height 1). So the sign of the *mean* change of the gap is set by the curvature of the gap in the places and by the walls. It is not zero in general. The *share* of windows with L3 > 0 tends to one half for small steps, because the first-order term dominates the median. A reflecting cone wall pushes cells outward, which on its own raises the gap.
3. **Consequence for #98/#99 (handoff).** The null must be simulated with the same drawing and walls. It cannot be assumed to give "L3 = 0 on average". "Share of windows with L3 > 0" and "mean L3" can disagree under the null. alpha-trion or ratchet should check items 1-2 before any of this is relied on.

**[S]** One neutral process with a literature source behaves differently. The voter model, where agents copy rather than step at random, "typically entails eventual consensus in connected networks" (Flache et al. ¶2.16). So convergence alone is produced by a process with no pull toward any point.

### 1.7 Where these rivals agree with, and where they may differ from, Obelisk-shaped statements ([M]/[J], for alpha-trion)

Each item names the Obelisk record it rests on and what it depends on. The theory selects no dynamics (`theory/THEORY.md` §9: "No particular driving law is selected"). So every *motion* statement below needs some declared law under which cells lower the gap. W-030's law is one such law and is for test worlds only.

1. **"Two cells never push apart" does not tell Obelisk apart from bounded confidence or averaging. It does tell it apart from repulsive influence.**
   - [R] Lean claim `attraction` (`theory/proofs/CLAIM-MAP.md` "attraction"; `records/runs/20261027-lean-attraction/RESULTS.md` §1) proves that, for tent, sector and sweep, turning one cell away from another (same height, same distance from the axis) never lowers the pair's drawn volume. So under a gap-lowering law the sideways part of each cell's pull is toward the other cell or zero.
   - [S] Averaging and bounded confidence make the same sign statement for an isolated pair (Table 1; ¶¶2.14, 2.25-2.26). Repulsive models make the opposite one for dissimilar pairs (Table 1).
   - [M] For three or more agents, bounded confidence predicts that pairs in different emerging clusters move apart (¶2.31). For three or more cells, Obelisk has nothing proved (packet #30 remark (b); the three-cell runs are evidence at two starts only).
2. **How the pull depends on separation may run in the opposite order.**
   - [S] Deffuant-form bounded confidence: the step grows in proportion to separation up to ε, then drops to zero (Eqs. 3-4). Relative agreement: the step rises with separation to a maximum, then falls (Deffuant et al. 2002, Fig. 2 caption).
   - [R] Under W-030 the drawn volume has a corner at zero separation, so the sideways pull "stays finite as the separation goes to zero" (−0.596 sector, −0.400 tent at 0.01°). It is strongest when two cells are close and fades to nothing once their regions stop touching. Sources: `records/runs/20261026-research-packet-review/review.md` #30 F2; `records/runs/20261026-attraction-map/PACKET.md` S1, S3.
   - [M] So near contact, closing speed falls with separation under Obelisk's drawings with a gap-lowering law, but rises with separation under bounded confidence. Status: computed, not proved; it rests on a made-up law; and it compares Obelisk's bearing difference with an opinion distance, which needs a declared mapping (#98).
3. **The no-interaction range depends on place in Obelisk. It is a fixed parameter in basic bounded confidence.**
   - [R] Lean claim `wedges`: halfWidth p = arccos((1 − h)/‖p_xy‖) when the cell is outside the cone's section at its height. When the angle between two cells is at least the sum of their half-widths, the pair's gap is the sum of the lone gaps, so the angle drops out. This holds for tent, sector and sweep alike. The half-width is shown to be sufficient, not least (CLAIM-MAP "wedges", "Not covered"). Packet #30 S1 computes the touching angle from 50° for low cells near the cone up to 180° for high, far cells.
   - [S] In the basic model, ε is one common parameter (¶2.26). Heterogeneous thresholds appear only as added assumptions (Deffuant et al. 2002 ¶1.9).
   - [M] "Cells higher up or farther out can affect each other across wider bearings" is an order statement. It is the same for the three built drawings (the fin is not encoded), does not depend on normalization (it concerns whether the angle matters at all) and does not use L2. Read as a statement about motion, it still needs a law that depends on the gap only.
4. **Obelisk's reference lies outside the cells. The rivals' attractors are built from the cells.**
   - [R] "The model does not infer or select the axiom from the observed expressions" and "If the axiom changes, the space it defines also changes" (`theory/THEORY.md` §2, line 28). The design's A-swap control: "readings that do not change are not readings relative to A" (`design/PROGRAM-DESIGN.md` §5.3).
   - [S] Averaging converges near the initial mean and never leaves the initial range (¶¶2.6, 2.20). Bounded confidence never leaves the initial range (Table 1; ¶2.46). An agent with no one inside its threshold does not move (Eqs. 3-4). Regression to the mean pulls toward the population mean (Linden, Eqs. 5-6).
   - [M] Under a gap-lowering law, a lone cell off the surface still moves, toward A's surface. Cells can end outside their initial range of heights: in W-030 test worlds they land at height 0 (packet #30 S4). Swapping A changes the predicted direction, while all the rivals above are blind to A. These are sign differences. Whether any of them is a prediction *of the theory* depends on whether systems are taken to lower their gap, and the theory does not say they do. That is a question for Will, not a source finding.
5. **Regression to the mean imitates "the gap shrinks, and more from farther out" whenever windows are chosen by their starting gap.**
   - [S] Linden: the sign points toward the mean, and the size grows with extremity and unreliability.
   - [M] Windows that open at a high gap would show L3 > 0 more often, and larger L3 the higher they start, with no dynamics at all. Low-start windows would show L3 < 0. This bears on any prediction of the form "gap falls after a disturbance" or "relative shrink". The register's H-001 is "Empirical form of H1 (relative-shrink bound)" (`theory/CLAIMS.jsonl`); its text is not on disk. The design's matched-control rule is the remedy: the change must be "absent or reduced in a suitably matched control condition" (`design/PROGRAM-DESIGN.md` §5.6, citing [70]). Predictions over all windows on a fixed calendar, not selected by their starting value, do not carry regression to the mean's mean effect.
6. **Clusters that coexist are not distinctive.**
   - [S] Clusters coexist under similarity-biased models (¶¶2.30, 2.38), under the voter model on special structures (¶2.16), and under some noise forms (¶2.44).
   - [R] Under W-030, close pairs merge while far cells go alone (packet #30 S4-S6).
   - [J] "Local merging, global persistence of differences" is common to Obelisk test worlds, bounded confidence and Axelrod. It cannot carry a prediction that would separate them.

## 2. Question 2: prior art on sign-or-order (ordinal, qualitative) predictions as a test form

**Order-constrained ("informative") hypotheses.** [S] van de Schoot, Hoijtink and Romeijn (2011), "Moving beyond traditional null hypothesis testing: evaluating expectations directly", Frontiers in Psychology 2:24, doi 10.3389/fpsyg.2011.00024 (read in full via Europe PMC, PMC3111216).

- Section "What does This Historical Example Teach Us?": prior knowledge is often "available in the form of specific expectations about the ordering of statistical parameters", written for example HI1: μ3 < μ1 < μ5 < μ2 < μ4, or a partial order HI2: μ3 < {μ1, μ5, μ2} < μ4. Such hypotheses are compared with the null and with the unconstrained hypothesis.
- Section "Model selection approach": standard AIC/BIC give HI1 and HI2 the same complexity, "which is unwanted, because HI1 is more parsimonious than HI2, due to more restriction imposed on the five means". Order-aware alternatives are named: F-bar test, ORIC, Bayes factors for inequality-constrained hypotheses (Klugkist et al. 2005; Hoijtink et al. 2008, not opened).
- [M] This is the existing statistical machinery for exactly the form the brief asks for. A full order across k windows is a much more restrictive (riskier) claim than a sign or a partial order. [J] Under exchangeable windows its chance of holding by luck is 1/k!; that arithmetic is mine.

**Why a bare sign prediction is weak.** [S] Szucs and Ioannidis (2017), "When Null Hypothesis Significance Testing Is Unsuitable for Research: A Reassessment", Frontiers in Human Neuroscience 11:390, doi 10.3389/fnhum.2017.00390 (read in full via Europe PMC, PMC5540883). These are secondary reports of Meehl (1967, 1990):

- Section "NHST is unsuitable for large datasets": real parameters "are much more likely to differ than to be the same for reasons completely unrelated to our hypotheses (Meehl, 1967, 1990)" (the "crud factor"). "If sample size is large enough, 50% of directional hypothesis tests should be significant irrespective of the hypothesis", and Waller (2004) found 46%.
- Section "NHST in sciences with and without exact quantitative predictions": in physics, more precision makes a theory's test harder. Where only a vague difference is predicted, more data makes the test easier (Meehl 1967).

[J] For Obelisk this means a sign prediction ("L3 > 0 in these windows") earns credit only to the extent that the rivals of §1 predict the other sign, or no preference, for the same windows. Its prior chance of success is about one half or more under drift, crud or regression to the mean. Order predictions and conjunctions of signs across declared windows are riskier, so they are the better candidates. This matches the design's own principles: P5 (Meehl 1978 [6], Mayo [7]) and P6 (Platt [9]: a crucial experiment "with alternative possible outcomes, each of which will, as nearly as possible, exclude one or more of the hypotheses").

**Sign-only prediction from sign-only structure.** [S] The LoopAnalyst documentation, https://rdrr.io/cran/LoopAnalyst/man/LoopAnalyst-package.html (read, HTML), says loop analysis "makes qualitative predictions of variable change in a system of causally interdependent variables, where 'qualitative' means direct causal relationships and indirect causal effects are coded as sign only (i.e. increases, decreases, non change, and ambiguous)". It cites Levins (1974) and Puccia and Levins (1986), neither opened. Economics has a parallel tradition of qualitative comparative statics (Samuelson 1947; Lancaster 1962; Ritschard 1983), found by search only and not opened (§0).

[M] The design's invariance results (`design/PROGRAM-DESIGN.md` §5.3, items 1-4) are the same kind of reasoning: what survives every admissible normalization is the sign of L3 and the order of L3 within one normalization, while the order of V can depend on L2. The fourth outcome, "ambiguous", is a useful category for Obelisk: a statement that holds under some drawings in play and not others is an ambiguous sign prediction in loop-analysis terms, and should be recorded as such rather than dropped.

**Robustness is two different things here.** [S] Weisberg (2006), abstract as quoted in `PROGRAM-DESIGN-SOURCES.md` [37]: robustness analysis is "the search for predictions common to several independent models", and such theorems "have a degree of confirmation, despite the lack of direct empirical evidence for their truth". [J] For the brief, robustness across *Obelisk's own open choices* is Weisberg's robust theorem and is wanted. Robustness across *Obelisk and its rivals* is the opposite of what is wanted, because a prediction every rival also makes cannot separate them (§1.7, items 1 and 6).

**Other method sources already on record.** These are used as quoted and checked in `PROGRAM-DESIGN-SOURCES.md`; I did not reopen them.

- Lakatos [1]: a programme "is degenerating if the successive theories do not deliver novel predictions".
- Yarkoni [17]: the verbal and statistical forms "must refer to roughly the same set of hypothetical observations".
- Pattern-oriented modelling [84] (abstract only): tests a model against several observed patterns at once. That is the qualitative-pattern counterpart of Flache et al. ¶¶3.20-3.22.
- Flache et al. ¶3.16 is a worked example of the form the brief wants: two model classes making *opposite* order predictions (the timing of contacts), tested in a laboratory.

## 3. Question 3: what in the retained sources and `theory/` already states a prediction of Obelisk's

Status is as the record gives it. "Generic" in the last column is my judgement [J] that a named rival makes the same prediction.

| # | Statement (form) | Where (locator) | Record status | Distinct from rivals? [J] |
|---|---|---|---|---|
| 1 | H1: "the gap is never zero" (sign: g > 0 at every record) | `theory/THEORY.md` §11 "The asymptotic hypothesis"; `theory/CLAIMS.jsonl` C-001 (wording approved W-013 as a hypothesis, "not asserted") | hypothesis | No. Any continuous-noise model also has g > 0 almost surely. Packet #31 T4: under the slowing speed law the surface is approached like 1/t² and never reached; under "speed equals the pull" cells land in finite time. So H1's content in test worlds depends on a speed choice nobody has made |
| 2 | sign V = sign L3; V = 0 iff L3 = 0 | `theory/THEORY.md` §7 lines 234-238; Lean claim `state-law-reading` | definition and proved consequence | Not a statement about the world. It follows from L2 > 0 in any reading |
| 3 | No sign link between activation and change: "High L2 can coexist with a shrinking, unchanged, or growing gap"; "A system can be highly activated with positive, zero, or negative L3" | `theory/THEORY.md` §5 line 166; `theory/CURRENT-POSITION.md` line 112 | carrier text | Rules out a whole family of candidates. Any prediction tying L2's level to L3's sign needs an added application assumption. Packet #32 (T2): *if* activation set speed, V would grow about like x², counting activation twice. That assumption is "not accepted by Will" |
| 4 | sign(L3) = sign(Δg) for every admissible normalization; the order of L3 within one normalization does not depend on which one; the order of V can depend on L2 | `design/PROGRAM-DESIGN.md` §5.3, "Invariance results" items 1-3 ("Hermes derivation ... not in the claim map"); the normalization conditions are Lean claim `normalization` | derivation (proposal file) | Measurement facts, not predictions. They say which predictions survive the open normalization |
| 5 | Under damage: "L2 ≥ τ and L3 ≤ 0" (H-016); "L2 ≥ τ and L3 = 0", with V separating blocked from intact systems (H-017) | `theory/CLAIMS.jsonl` H-016, H-017 (source files in the canonicle register, not on disk) | register notes: H-016 "refuted", H-017 "insufficient-evidence"; both unapproved | The only sign-form hypotheses in the register whose text is on disk. Their test records are not here |
| 6 | H-001 to H-015 (HY1 "relative-shrink bound", HY2 "no free shrink", HY3-HY5 and others) | `theory/CLAIMS.jsonl` (pointers: "See the source") | unapproved | Text not on disk; not assessed. H-001's relative-shrink form is the one regression to the mean would imitate (§1.7 item 5) |
| 7 | C-035 / TC-016: next change is predicted better by configuration plus history than by configuration alone, and a trace narrows but does not close the difference (order of predictive accuracy; Florence 1490-1530) | `theory/conjectures/C-035...md` line 22; `theory/changes/TC-016...md` "New prediction" (line 40) | conjecture (open); TC-016 applied | Generic for any process that is not Markov in its configuration. It tests the state reading, not the geometry |
| 8 | C-036: in a steady regime with L2 > 0, L3 changes little between successive windows and the gap does not decay toward zero | `theory/conjectures/C-036...md` line 33 | conjecture (open) | Largely generic. Any stationary process, regression to the mean included, keeps the level |
| 9 | C-037: (a) equal configuration with different loop phase gives different next configurations; (b) gap variance rises with a cluster's coherence while mean and cycle-averaged L3 stay flat; (c) a faction forms first where a latent catalyst sits | `theory/conjectures/C-037...md` line 24 | conjecture (open) | (b) and (c) are order statements tied to an application's loop model, not to the core |
| 10 | C-038: (a) multiple spectral peaks with cross-scale coupling; (b) before a rearrangement, gap variance and lag-1 autocorrelation rise; (c) asymmetry predicts time to disorder only where coupling weakens with departure | `theory/conjectures/C-038...md` line 27; part 4 calls (b) "the generic early-warning signs of critical transitions (Scheffer et al. 2009)" | conjecture (open); part 6 had a negative first test | (b) is generic by the record's own wording |
| 11 | C-039: change measured on the time-averaged envelope is proportional to window length with small spread, while raw gap change over windows that are not whole multiples of the periods has spread exceeding its mean | `theory/conjectures/C-039...md` line 29 | conjecture (open) | An order of spreads that depends on a declared averaging scale. C-039 records Will's own words (line 16): the gap space "relative to what "regression to the mean" in a sense would be with respect to all the loops" |
| 12 | "Four corners": statements that invoke two adjacent poles equally depart furthest, so departure is larger on the diagonals than on the axes (order by direction) | Will, `theory/sources/geometry-20260930/visible-source.json` row 8188 (message 1555004646123245600): "for things that are equally invoking two adjacent axes, they will naturally be most difficult to say in perfectly efficient terms, because there is more context required". Hermes, row 8189: "a hypothesis about corpora". `seal.md` line 89: "Four corners are a prediction, not a construction ... read residual by angle as the test of the hypothesis". DISPOSITION row 8189: "proposal" | founder statement plus assistant proposal; seal says "Founder rulings, verbatim: None" | An application statement (essay base axes), not core. [J] A surface-feature rival (two-pole statements are longer) would predict the same order if length leaks into departure |
| 13 | Height and updating: "Frequency of updating falls with height; significance of an update rises with height" | `theory/sources/push-20260923/latest-thinking-DIALOGUE.md` line 178 (assistant, row 5644, after Will's row 5643: "the geometry SHOULD say that more departure at the top should represent something more significant"); line 68 (assistant: "your base-volatility mechanism is compatible with the current geometry, not entailed by it"); line 510 (assistant proposal: "Pre-registered predictions: within every period, change hazard falls with height and meaning-size rises with it") | Will's hypothesis as the assistant restated it; Will's original message 1552360795407384673 is not on disk; nothing adopted | See the lesson below |
| 14 | State-level proposals: "Ladder noise should rise as axiom clarity falls", "Stated/operative gap should predict rupture better than ladder shape alone", "Two-pole axioms should show alternating direction of work" | same file, line 587 (assistant, row 6132); line 561 | assistant proposals in a Will-led session; not adopted | Application predictions about states. They need instruments that do not exist |
| 15 | Two cells never push apart; no interaction beyond the wedges' half-widths | Lean claims `attraction`, `wedges` (CLAIM-MAP) | proved; binding unapproved; research consequences | Volume facts. As motion predictions they need a gap-lowering law. See §1.7 items 1-3 |

**The lesson from item 13, which bears directly on the robustness test the brief asks for.** [R] The same 2026-09-23 dialogue records what a synthetic study of Will's timescale hypothesis found (assistant, row 6097, lines 402-404). First: "In raw radial units, the base always looks more volatile, even when the truth is flat or reversed. That's not evidence; it's the cone being wide at the bottom. In relative units (movement over cone radius at that height), falling, flat and rising all recover cleanly." Second: "If you mean 'base updates often, apex updates big,' variance can't see it at all. Frequency times size cancels exactly."

[M] This is a recorded case of an order prediction across heights that (a) the cone's own shape mimics in one unit, so the geometry itself acted as a rival, and (b) flips with the choice of unit. Both failures are the kind the brief's robustness step must screen for. Under TC-020 a cell's height may now change (W-017), and the gap is a volume. Volume is base-weighted (row 5644: "Volume weights the base, because lower slices are bigger"). So any candidate ordering *across heights* should be checked against the same artefact before it is put to Will.

**Nothing else found.** Searching `theory/` and `theory/sources/` for "predict" turned up no other statement of an Obelisk prediction. Every other hit is about method: prospective versus retrospective prediction, Granger, Wolfram, predictive sufficiency. `theory/THEORY.md` §1 says the theory "is not an empirical validation", and §10 leaves every empirical mapping to applications. This matches the OODA memo's observation (§2) that no prediction has been written in a form a rival would not also make.

## 4. Sources opened (external)

1. Flache, A., Mäs, M., Feliciani, T., Chattoe-Brown, E., Deffuant, G., Huet, S., Lorenz, J. (2017). Models of Social Influence: Towards the Next Frontiers. JASSS 20(4) 2. doi 10.18564/jasss.3521. https://www.jasss.org/20/4/2.html. Read in full (HTML).
2. Deffuant, G., Amblard, F., Weisbuch, G., Faure, T. (2002). How can extremism prevail? A study based on the relative agreement interaction model. JASSS 5(4) 1. https://www.jasss.org/5/4/1.html. Read §§1-2 and the Fig. 2-4 captions (HTML); later sections not read.
3. Hegselmann, R., Krause, U. (2002). Opinion dynamics and bounded confidence: models, analysis and simulation. JASSS 5(3) 2. https://www.jasss.org/5/3/2.html. **Abstract page only**; the article is PDF-only and was not fetched.
4. Linden, A. (2013). Assessing regression to the mean effects in health care initiatives. BMC Med Res Methodol 13:119. doi 10.1186/1471-2288-13-119. Europe PMC PMC3849564. Read Background and Methods through Eq. (6).
5. van de Schoot, R., Hoijtink, H., Romeijn, J.-W. (2011). Moving beyond traditional null hypothesis testing: evaluating expectations directly. Front Psychol 2:24. doi 10.3389/fpsyg.2011.00024. Europe PMC PMC3111216. Read in full.
6. Szucs, D., Ioannidis, J. P. A. (2017). When Null Hypothesis Significance Testing Is Unsuitable for Research: A Reassessment. Front Hum Neurosci 11:390. doi 10.3389/fnhum.2017.00390. Europe PMC PMC5540883. Read the two sections cited.
7. Dinno, A. LoopAnalyst: A Collection of Tools to Conduct Levins' Loop Analysis (R package documentation). https://rdrr.io/cran/LoopAnalyst/man/LoopAnalyst-package.html. Read (HTML).

Sources used only as already quoted and checked in `design/PROGRAM-DESIGN-SOURCES.md`, not reopened by me: [1] Lakatos (SEP), [6] Meehl 1978, [7] Mayo 2018, [9] Platt 1964, [17] Yarkoni 2022, [37] Weisberg 2006 (abstract), [70] Dubossarsky et al. 2017, [76] Deffuant et al. 2000 (abstract), [78] Axelrod 1997 (abstract), [84] Grimm et al. 2005 (abstract).

## 5. For the head (decisions not mine to take)

- Should the Hegselmann-Krause (2002) PDF be read? It holds the analytical results, for example order properties, that a rival-dynamics protocol (#98) might rely on. The same question applies to Lorenz (2007) and Castellano et al. (2009), the reviews Flache et al. recommend. Reading them needs the head's word on whether a single-article PDF counts as a "download" under the brief.
- Was writing fetched HTML/XML page bodies to the session scratchpad for text extraction within the rule (§0)?
- Two items are worth sending to #98/#99 (rival dynamics). First, the null drift is not sign-neutral for the gap (§1.6). Second, a regression-to-the-mean control is needed wherever windows are chosen by their starting gap (§1.7 item 5).
