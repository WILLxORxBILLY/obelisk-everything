# Prior art 3: many short series, shared reading error, population tests of motion laws (tracker #69)

tracker #69. Owner: skyfire. Date: 2026-10-27. Brief: `brief.md` in this folder (the head's message, verbatim); plan entry `records/runs/20261027-head-batch-3/PLAN.md` line 13.
Worktree `obelisk-head-handover-a8d468`. The branch was at 675e1b2 when the session started and at 48c7ea2 when the first version was written; other agents were working in the same worktree. The first version was committed by the head at **86b03ee**. starscream's review (pass with changes, 7 findings: M1–M4, m1–m3) is committed at **cfa62a2** (`review.md`). This revision applies all seven; each change is marked with its finding number in brackets, and the list is in "Revision after review" at the end. The revision is committed at 2207691; recheck pass. The fetch and query log is `sources.json`: 42 fetches (3 added in the revision) and 23 searches. Downloads stayed in the owner's session scratchpad.

**Obelisk inputs read:**
- `records/runs/20261027-rule-floor/RESULTS.md` §1, §6, §7 (#49), and, for the revision, `predictions.md` §0 [M1];
- `records/runs/20261027-real-motion-scope/SCOPE.md` §3.2 (#43, pace);
- the head's batch-3 plan, `records/runs/20261027-head-batch-3/PLAN.md`;
- `records/runs/20261027-prior-art-scan2/review.md` (#54's review, for its lessons).

#52's blur result is known here only from the plan's one-line summary. #64's design was not read: it is running.

**How to read this file.** Each source gets three paragraphs, kept apart:
- **Says:** what the source states, with a locator.
- **Maps:** how that lines up with an Obelisk object. This is structure, not a shared ontology.
- **Judgment:** my own view.

Every figure is labelled with the setting it comes from. Nothing below adopts anything. Applications never supply Obelisk's definitions: the cone, the drawings, the gap, the motion law (W-030, declared synthetic) and the reader are Obelisk's own.

## 0. Reading depth

| Source | Opened as | Depth |
|---|---|---|
| Bond 2002, CeMMAP CWP09/02 (survey, target a) | author working paper | §1–§3.3 (pp.1–23) read; §4 not read |
| Shin, Pesaran, Smith 1998, Edinburgh DP 16 (PMG) | working paper | abstract, §1, §2 only |
| Phillips and Sul 2007, J. Econometrics 137 | author copy of journal version | §1, §3.1, §4 to Remark 2 |
| Pesaran and Yamagata 2005, CESifo WP 1438 | working paper | abstract, §1, §2 assumptions only |
| Chudik, Pesaran, Smith 2021, Dallas Fed WP 409 | working paper | abstract and §1; not load-bearing |
| Nickell 1981; Arellano and Bond 1991; Pesaran and Smith 1995; Lancaster 2000 | abstract or record only | **not opened** |
| Neyman and Scott 1948 [m3] | not fetched | **not opened**; known here only as cited by Phillips and Sul 2007, p.165 |
| JCGM 100:2008 (GUM) [M2] | BIPM PDF | §3.2 (3.2.1–3.2.4), p.5 only |
| Schennach 2007, Econometrica 75 [M4] | abstract only (RePEc) | **not opened** |
| Amemiya 1985, J. Econometrics 28 [M4] | RePEc record, title only (no abstract) | **not opened** |
| Griliches and Hausman 1986, J. Econometrics 31 | journal version (MIT copy) | pp.93–95 only |
| King, Murray, Salomon, Tandon 2004, APSR 98 | author PDF of journal version | pp.191, 194, 199 |
| Shavelson and Webb 1981 (G theory review, RAND copy) | scanned; read as page images | report pp.iii, 3, 5 only |
| Gagnon-Bartsch and Speed 2011, Berkeley TR 800 (RUV) | preprint of Biostatistics 2012 | abstract, §1, p.5, §4 (pp.16–17) |
| Podsakoff et al. 2003; Pesaran 2006 (CCE) | abstract only | **not opened** |
| Metzler, Jeon, Cherstvy, Barkai 2014, PCCP 16 (review, target c) | author-hosted copy of open-access article | §1, eq.(25) in §3, "Scatter of time averages" in §9 |
| Michalet 2010, Phys. Rev. E 82 | PMC author manuscript | abstract, §1 summary, §2 eqs (11)–(14) |
| Muñoz-Gil et al. 2021, Nat. Commun. 12 (AnDi challenge) | arXiv author version | intro, task-1 length and noise results, discussion, Methods datasets and definitions; supplement and task-2 results not read |
| Thurfjell, Ciuti, Boyce 2014, Movement Ecology 2 (review) | PMC | abstract plus three sections, read by keyword; not in full |
| Muff, Signer, Fieberg 2018, bioRxiv | preprint (journal version not opened) | abstract, §1, pp.11, 19–20, 25 |
| Jonsen, Myers, Mills Flemming 2003, Ecology 84 | repository copy of journal version | abstract, intro, meta-analysis section p.3059 |
| Petersen 2005/2006, NBER WP 11280 | working paper (RFS 2009 version not opened) | §I, §III, §IV opening, §VII |
| Pasquariello 1999, "The Fama-MacBeth approach revisited" | unpublished working paper | pp.1, 4–6, 9–10; used only as an account of Fama and MacBeth 1973, which was **not opened** |

## (a) Identifying a dynamical rule from many short series: dynamic panels

### Survey first: Bond (2002)

S. Bond, "Dynamic panel data models: a guide to micro data methods and practice", CeMMAP working paper CWP09/02. Stable URL fetched: https://cemmap.ac.uk/wp-content/uploads/2020/08/CWP0902.pdf. Also in Portuguese Economic Journal 1(2), 2002, which was not opened. Page numbers are the paper's own.

**Says.**
- *Setting and assumption (§2, p.4).* The model is y_it = α·y_i,t−1 + (η_i + v_it), with η_i a unit-specific effect. N is large and T small, and the asymptotics take N → ∞ with T fixed. The disturbances are assumed independent across individuals ("a key assumption we maintain throughout").
- *Common time effects (fn.3, p.4).* Effects common to all individuals in a period are absorbed by period intercepts, or by deviations from period-specific means.
- *Two biases in opposite directions (pp.4–5).*
  - Pooled OLS is biased upward, because the lagged value is correlated with η_i.
  - The within-groups estimator is biased downward for small T. The bias does not vanish as N grows (citing Nickell 1981, fn.5).
  - So a consistent estimate should lie between the two. That bracket serves as a check.
- *Initial conditions (p.6).* In short panels, maximum likelihood depends "in a non-negligible way" on what is assumed about the initial conditions. A misspecified initial-conditions process makes it inconsistent.
- *First differences and lagged instruments (p.7).* First-differencing removes η_i. Lagged levels then serve as instruments. This needs serially uncorrelated v_it and "predetermined" initial conditions, and it identifies α only when T ≥ 3.
- *Arellano–Bond GMM (pp.8, 10).* The GMM estimator uses the instrument matrix (2.3) and the moment conditions (2.4). The assumptions are testable: Sargan's overidentification test, and a test for no second-order serial correlation in the differenced residuals.
- *Persistent series (pp.19–20).* Near a unit root, lagged levels become weak instruments. A stationarity assumption on the initial conditions adds moment conditions ("system GMM").
- *Measurement error (pp.22–23).* Transient measurement error makes the differenced error a moving average. The instrument set must then move one lag further back.

**Maps.**
- A **stand** is a unit i; a **window** is a time step. #49's design B ("one window each from many stands") is the extreme of large N and small T.
- The **noisy start** that the protocol's rule takes as exact is a lagged regressor observed with error.
- The **start mix** plays the part of Bond's initial-conditions distribution. #49 found that whether pooling over stands converges to the right drawing depends on that mix (RESULTS §6: "a start mix whose average signal beats its average lean"). Bond's p.6 statement is the econometric form of the same dependence.
- [m2] Bond's **T ≥ 3** is the condition for lagged levels to identify α *after* first-differencing has removed η_i (p.7): differencing costs one period and the instrument another. The parallel to #43's finding (SCOPE §3.2, "equations alone": with a per-writer pace fitted, one window carries only the route, and speed helps only from two windows on) is loose. Both say a per-unit nuisance uses up observations before the parameter of interest is identified; the mechanisms differ.

**Judgment.**
- Two habits transfer as method, not result.
  - *The bracket.* Report a rule known to lean one way beside a rule known to lean the other, and treat a "consistent" rule falling outside them as a warning.
  - *Test the moments.* Test the assumptions that make the pooled rule valid, as Sargan and AR(2) do.
- Bond's model has process noise, a scalar parameter and linear dynamics. Obelisk's declared law is deterministic and nonlinear, its question is a choice among three drawings, and all its noise is in the reading. Arellano–Bond's moment conditions do not carry over.

### Primary: Nickell (1981) (not opened) and Phillips and Sul (2007)

S. Nickell, "Biases in dynamic models with fixed effects", Econometrica 49(6):1417–1426, JSTOR 1911408. Only the abstract was read (Econometric Society page, fetched). The abstract says the within-group estimator is inconsistent for fixed T and gives "analytical expressions" for the AR(1) case.

P.C.B. Phillips and D. Sul, "Bias in dynamic panel estimation with fixed effects, incidental trends and cross section dependence", J. Econometrics 137 (2007) 162–188, doi 10.1016/j.jeconom.2006.03.009. Author copy fetched: https://personal.utdallas.edu/~dxs093000/papers/JoE07.pdf.

**Says.**
- *Nickell's bias (§3.1, eq.(1), p.165).* Phillips and Sul restate it as plim over N of (ρ̂ − ρ) = A(ρ,T)/B(ρ,T). For large T this is of size (1 + ρ)/T, downward. The direction is from Bond p.5; the minus sign did not survive text extraction.
- *Incidental parameters (p.165).* The bias "is not diminished as N → ∞, as is well understood from Neyman and Scott (1948) and Nickell (1981)."
- *Shared shocks (§4, eqs (19)–(22), pp.169–170; Remark 1, p.173).* When the errors share a common factor across units (u_it = δ_i·θ_t + ε_it), the pooled estimator's probability limit as N → ∞ "is a random variable rather than a constant." For fixed T the bias depends on the realised common factor. It becomes small only for large T with temporally independent common shocks. [m3] The factor sits in the process innovations u_it of the dynamic equation (eq.(19)). It is a shared *shock to the process*, not a shared *measurement* error.

**Maps.**
- *Per-stand nuisance, design B only [M1].* In #49's design B (one window each from many stands), each stand's true start is a per-unit nuisance, and the plug-in rule replaces it with that stand's single blurred look. For start mixes concentrated low near the surface, the summed score grows surer of "sweep" as stands are added, whatever the truth (RESULTS §1, condition 2; §6). Structurally this is the incidental-parameter (functional errors-in-variables) pattern of Neyman and Scott as Phillips and Sul cite it: the number of units grows, but each unit's nuisance is estimated from the same one observation.
- *Not design A [M1].* In design A the looks share **one** true start. That is not an incidental-parameter setting. RESULTS §1's sentence "the lean is paid again at every look" belongs to design A, where the per-look rules act as if each look had its own start. Pooling the start there is the analogue of letting T grow for one unit, not of integrating out a growing set of nuisances. (The first version cited that design-A sentence for design B; corrected.)
- *Shared error, by analogy only [m3].* Phillips and Sul's §4 parallels #49's first condition: if an error is shared across units, adding units does not average it away, and the pooled answer converges to something that depends on the shared error. Their shared term is a process shock, though, not a reader's error. The parallel is in the consequence, not in the source of the error.

**Judgment.**
- [M1] The plug-in rule's per-stand lean in design B is *structurally* the incidental-parameter pattern. The textbook cures map onto #49's record as follows, and none is shown to work in design B:
  - **Integrate the nuisance out** against a declared distribution. #49 did this per look or per stand under a flat prior with `lin` (designs A and B) and `mc` (design A, Monte-Carlo subset). It did **not** remove the lean. In design A, `lin` gave 13.2% against plug-in's 13.2% at blur 0.03 with 100 looks (RESULTS §1). In design B at low start mixes, plug-in and `lin` both grow surer of "sweep" (RESULTS §6). predictions.md §0 gives the reason: the log-determinant term rewards the more contracting flow at every unit. Integration can cure the lean only if the declared start distribution is the right one; that caveat applies to the start just as it does to pace.
  - **The pooled-start and joint rules** (`pplug`, `plin`, `mcj`) belong to design A. They use the fact that the looks share one start, and they are not an incidental-parameter cure.
  - **Transform it away.** Obelisk's route-only answer removes the per-writer **pace**, not the blurred start. It still uses the blurred start, and it comes from #43, not #49. It is not a cure for this nuisance.
  - **Instrument it** with an independently blurred earlier look (Griliches and Hausman, target b). #49 never tried this, and see the linearity limit under (b) [M4].
- The common-factor result is the strongest published reason to treat "blur independent from stand to stand" as a premise the population test must check, not assume. Phillips and Sul's factor is a process shock common to all units at a date [m3]. A reader bias that is a fixed function of position is a measurement error, and a different kind of shared error, discussed under (b).

### Primary: heterogeneous slopes, mean group and pooled mean group

Shin, Pesaran, Smith (SPS 1998 below), "Pooled Mean Group Estimation of Dynamic Heterogeneous Panels", Edinburgh School of Economics DP 16, November 1998. Fetched: http://www.econ.ed.ac.uk/papers/id16_esedps.pdf. Published as Pesaran, Shin, Smith, JASA 1999; that version was not opened. Pesaran and Smith (1995), J. Econometrics 68(1):79–113, was **not opened**: only its RePEc record was read, which has no abstract. What it showed is cited below only as its own authors restate it in this DP.

**Says (DP, §1 at PDF p.3; §2 at PDF p.5).**
- *Mean group (MG).* Estimate each group separately and average the coefficients. Pesaran and Smith (1995) show this gives consistent estimates of the average parameters.
- *Pooled estimators, for larger T [m1].* The sentence opens "For larger T, Pesaran and Smith (1995) show that" fixed effects, IV and GMM (Anderson–Hsiao, Arellano–Bond and others) "can produce inconsistent, and potentially very misleading estimates of the average values of the parameters in dynamic panel data models unless the slope coefficients are in fact identical."
- *Small T.* A cross-section regression on time averages is consistent only if the group-specific parameters are "distributed independently of the regressors" and the regressors are strictly exogenous.
- *Pooled mean group (PMG).* Long-run coefficients are constrained to be equal across groups; short-run dynamics and error variances may differ. The asymptotics are as T → ∞.
- *Common effects.* Cross-sectional demeaning removes common time effects completely only "in the special case where the slope coefficients are identical." The authors then "assume that the errors are independent between groups."

Pesaran and Yamagata, "Testing slope homogeneity in large panels", CESifo WP 1438 (2005). Fetched: https://www.ifo.de/DocDL/cesifo1_wp1438.pdf. Published in J. Econometrics 2008; not opened.

**Says.**
- *The test (abstract; §1, p.[1]).* A dispersion test of slope homogeneity. For stationary dynamic models it needs √N/T → 0. That is, the test is valid only when T grows faster than √N.
- *Simulation figure (§1, p.[1]).* Good size and power "for T as small as 10 with N as large as 200", in models with **strictly exogenous regressors only**. This is a statement about their simulation design. It is not a general figure, and it does not cover autoregressive models.
- *Independence (§2, Assumption 1, p.[2]).* Errors are assumed independent across units and over time.

**Maps.**
- *Pace is a heterogeneous slope.* #43's finding is a parallel to the SPS 1998 warning, not a case of it [m1]. Forcing a shared clock rate on writers whose paces differ by up to a factor of two cost more than it bought. In SCOPE §3.2's synthetic pilot, at a hundredth with five windows, the shared fitted rate erred about 20% (20.3%) against 8.5% for a per-writer rate. Two differences [m1]:
  - SPS state the pooled inconsistency for larger T. At one to five windows the published result does not apply as stated, and #43's own pilot is the evidence.
  - #43's cost is a misspecified common clock rate. SPS's mechanism is heterogeneity leaking into a serially correlated error that is correlated with the regressors.
- *PMG has the right shape.* The drawing is common to all units; the per-writer pace is unit-specific.

**Judgment.**
- PMG and MG are the right *shape* for the population test but the wrong *asymptotics*. Both need long series per unit, and Obelisk has one to five windows per stand. So does the homogeneity test.
- With T this short, the published options are these.
  - **A random-coefficients model**: pace drawn from a declared distribution and integrated out. This is the hierarchical approach of Jonsen et al. 2003 and Muff et al. 2018 under (c). It works with few observations per unit only if the distribution is right.
  - **A transformation that removes pace**: the route-only answer.
- SPS 1998's condition that unit parameters be "distributed independently of the regressors" also applies to Obelisk. If writers' paces, or the per-stand evidence, depend on start height, the pooled answer depends on the height mix.

### Primary: Arellano and Bond (1991) (not opened)

M. Arellano and S. Bond, Rev. Econ. Stud. 58(2):277–297, doi 10.2307/2297968. Abstract only (RePEc record, fetched). The GMM estimator and its serial-correlation and Sargan tests are cited from Bond (2002) above, not from the paper.

## (b) Shared measurement error across units and raters: detection and removal

### Textbook or survey first

No open textbook was obtained. Brennan's *Generalizability Theory* (2001), Shavelson and Webb's *Primer* (1991) and Carroll et al. on measurement error were not searched for or not found openly; see "Not found". The survey-level source read is a review article.

R.J. Shavelson and N.M. Webb, "Generalizability theory: 1973–1980", Brit. J. Math. Stat. Psychol. 34 (1981) 133–166, RAND P-6580 copy. Fetched: https://www.rand.org/content/dam/rand/pubs/papers/2008/P6580.pdf. The scan has no text layer; four pages were read as images (see §0).

**Says (report p.5, eqs [4]–[6]; p.3, Table 1).**
- *Relative decisions* (ranking persons) carry error variance σ²_pi,e / n′_i.
- *Absolute decisions* add σ²_i / n′_i, "the variance of constant errors associated with facet i." The paper's example is the difficulty of the particular test form.
- For relative decisions, "the effect of test form is constant for all persons and so does not influence the rank ordering."
- Variance components are estimated from a crossed G study (Table 1). To reduce the error, n′_i "may be increased" (p.5): sampling more levels of the facet is the D study's design lever. [M2] The page does not say this is the only remedy. Correction lies outside the variance-components frame; it is not ruled out by it.

**Maps.**
- The **reader** (or a reader configuration: prompt, model, temperature) is a facet. A reader-specific offset common to every stand is G theory's constant error σ²_i.
- Placing a stand on the cone, and deciding the drawing from where cells sit relative to the cone and the surface, is an **absolute** decision in this sense. So the constant error does not cancel. More stands do not reduce it. Absent anchors or calibration items, more independent readers do [M2].

**Judgment.**
- This is the cleanest published statement of #49's first condition in measurement language. More stands do not reduce a constant reader error. It shrinks with more readers, or it is removed by calibration against items of known value (GUM, below) or by anchors (King et al., below) [M2].
- The premise mismatch is real, though. G theory treats facet effects as random and exchangeable. A reader bias that is a *systematic function of position* (rounding to a grid, compression near the surface) is neither. It is a distortion of the measurement map, and no variance-components design estimates it without items whose true positions are known. That leads to anchors.

### Metrology: correcting a recognised systematic error (JCGM 100:2008) [M2]

JCGM 100:2008, *Evaluation of measurement data — Guide to the expression of uncertainty in measurement* (GUM 1995 with minor corrections), BIPM. Fetched: https://www.bipm.org/documents/20126/2071204/JCGM_100_2008_E.pdf. Only §3.2 (p.5) was read. Added at the reviewer's pointer (review M2).

**Says (§3.2.2–3.2.4, p.5).**
- *Random error* "can usually be reduced by increasing the number of observations" (§3.2.2).
- *Systematic error* "cannot be eliminated but it too can often be reduced. If a systematic error arises from a recognized effect … the effect can be quantified and … a correction … or correction factor … can be applied to compensate for the effect" (§3.2.3). After correction its expected value is assumed zero, and the correction's own uncertainty still counts (Note to §3.2.3).
- A result is assumed "corrected for all recognized significant systematic effects" (§3.2.4).

**Maps.** A reader's constant or position-dependent distortion is a systematic effect of the measuring instrument. GUM's route is to quantify it, typically against reference items of known value, and correct it, with one instrument. More readers are not required.

**Judgment.** This is the standard measurement answer to #49's first condition, and the scan's first version missed it. It needs what Obelisk lacks for real text: reference items whose positions are known in the cone's own units. The correction then carries its own uncertainty, which belongs in the bar check.

### Primary: anchors with levels fixed by restriction (King, Murray, Salomon, Tandon 2004) [M2]

G. King, C.J.L. Murray, J.A. Salomon, A. Tandon, "Enhancing the validity and cross-cultural comparability of measurement in survey research", APSR 98(1) (2004) 191–207. Fetched: https://gking.harvard.edu/files/vign.pdf (author copy of the corrected version).

**Says.**
- *Mechanism (abstract, p.191).* Respondents rate hypothetical people in vignettes on the same scale as themselves. "Because the actual … levels of the vignettes are invariant over respondents, variability in vignette answers reveals incomparability."
- *Two assumptions (p.194).* "Response consistency": each respondent uses the categories the same way for self and vignettes. "Vignette equivalence": every respondent perceives a vignette's level the same way, apart from random error.
- *Linear illustration (p.199).* With y_i = τ_i1 + τ_i2·μ_i and two vignettes, "since their values are arbitrary, we make the identifying restrictions θ1 = 0 and θ2 = 1". The corrected level is then μ_i = (y_i − z_i1)/(z_i2 − z_i1). [M2] The vignettes' levels are not known; they are fixed by restriction. The method targets response-scale differences (DIF) that vary *across respondents*.
- *Tests (p.199).* Vignette equivalence can be checked by whether the estimated vignette levels θ come out in the expected order.

**Maps.**
- A **reference text** with a declared cone position, read by the same reader in the same session as the real stands, is a vignette.
- [M2] King's method corrects each respondent *relative to the vignette scale*. A distortion common to every respondent is absorbed into that scale, so King's method alone cannot remove one reader's distortion relative to the cone. If the anchors' positions are known in the cone's own units (calibration, GUM above), King's p.199 formula then applies: two anchors at known heights recover a per-reader (or per-session) affine distortion.
- "Response consistency" becomes: the reader treats anchors and real stands alike.

**Judgment.**
- Anchors at known positions, that is, calibration (GUM §3.2.3) applied through King's formula, are the published routes found that *remove* a shared, possibly position-dependent reader distortion, rather than just widening error bars for it [M2]. Two anchors fix an affine map. A curved distortion, such as compression near the surface, needs more anchors spread over heights.
- The premise mismatch is the hard part. King et al.'s vignettes have levels fixed *by design*: invariant across respondents and identified by restriction. Obelisk's anchors would need positions that are known independently of the reader, and real 18th-century text has no ground-truth cone position.
- Synthetic anchors written to sit at declared positions are a possible proposal, not something this source supplies. Whether they would satisfy "response consistency" is an empirical question.

### Primary: control items that carry only the unwanted variation (Gagnon-Bartsch and Speed)

J.A. Gagnon-Bartsch and T.P. Speed, "Using control genes to correct for unwanted variation in microarray data", UC Berkeley Statistics TR 800 (March 2011). Fetched: https://statistics.berkeley.edu/sites/default/files/tech-reports/800.pdf. Published in Biostatistics 13(3):539–552 (2012), doi 10.1093/biostatistics/kxr034; journal version not opened.

**Says.**
- *Model (§4, eqs (1)–(5), p.16).* Y = Xβ + Zγ + Wα + ε, with W unobserved unwanted factors ("batch effects", "a different technician, or even just on a different day", §1 p.1).
- *Negative controls (eqs (6)–(8), p.16).* For negative control genes β_c = 0. Factor analysis of the controls alone then estimates W.
- *Requirements (p.5; p.17).* Controls must be "uninfluenced by the factor(s) of interest" and also "influenced by the unwanted factors". As p.17 puts it, "the negative controls must exhibit the unwanted variation so that the factor analysis can detect it!"
- *Checking the adjustment (p.4) [m2].* Use two different control sets, because judging an adjustment on the controls it was fitted to is circular.

**Maps.**
- A **negative control** for the reader is an item whose true motion is known to be nil. Example: the same text read on different days or in different batches. Any drift in its placement is reader drift (W).
- This handles *time-varying* shared error, the analogue of a time effect: session or batch drift common to all stands read together. It needs no known absolute position, only known *constancy*.

**Judgment.**
- This is complementary to anchors. Re-reading fixed texts across sessions detects and removes shared *drift* without ground truth. Anchors at known positions are still needed for a fixed *distortion*.
- Both rest on the stated requirement that controls show the same unwanted variation as the real items. For a language-model reader that is an assumption to test, for example by checking that two disjoint control sets give the same correction.

### Primary: instruments from independent repeat measurements (Griliches and Hausman 1986)

Z. Griliches and J.A. Hausman, "Errors in variables in panel data", J. Econometrics 31 (1986) 93–118. Fetched via https://economics.mit.edu/research/publications/errors-variables-panel-data (redirects to the MIT-hosted PDF). The NBER scan, TWP t0037, has no text layer and was not read.

**Says.**
- *Within estimates are too low (abstract, p.93).* Within-dimension estimates are often "'too low' and insignificant" because measurement error is magnified in the within dimension.
- *Identification without outside instruments (p.94).* If measurement errors are serially uncorrelated, lagged values can serve as instruments. Different transformations (first differences versus deviations from unit means) change the measurement-error bias in different, deducible ways, which identifies the error variance and the true slope (eqs (4)–(6), p.95).
- *Direction (p.95).* Measurement error "will usually bias the first difference estimators downward (toward zero) by more than" the within estimators.

**Maps.**
- *Attenuation is the lean.* Regressing a stand's later position on its blurred earlier position attenuates the fitted map toward zero, so it looks more contracting than it is. That is the same direction as #49's plug-in lean toward "the drawing that squeezes nearby starts together" (RESULTS §1).
- *An instrument needs a third look.* With three or more looks per stand, an earlier look with independent blur instruments the noisy start of a later window.

**Judgment.**
- The Griliches–Hausman route needs exactly what a shared reader bias denies: measurement errors uncorrelated over time and uncorrelated with the true value. Rounding to a grid, or any fixed function of position, violates both. So this route helps against independent blur, not against shared bias.
- With one window per stand there is no within-stand instrument at all.
- [M4] Griliches and Hausman's identification (eqs (1)–(7)) is for a **linear** model. Obelisk's declared law is nonlinear, and with a nonlinear map the textbook linear IV estimator is not consistent under errors in variables. That problem is the subject of Amemiya (1985), "Instrumental variable estimator for the nonlinear errors-in-variables model", J. Econometrics 28(3):273–289, known here by its RePEc record and title only. Schennach (2007), "Instrumental variable estimation of nonlinear errors-in-variables models", Econometrica 75(1):201–239, was read as its RePEc abstract only. The abstract says instruments do identify nonparametric regression under measurement error, through a closed form in "Fourier transforms of conditional expectations of observable variables", with a GMM estimator that plugs in a nonparametric kernel density estimate. So instruments remain possible for Obelisk's nonlinear map, but through deconvolution machinery, not lagged-value linear IV.

### Abstract only: shared method variance and common factors

- **Common method variance.** P.M. Podsakoff, S.B. MacKenzie, J.-Y. Lee, N.P. Podsakoff, "Common method biases in behavioral research: a critical review of the literature and recommended remedies", J. Appl. Psychol. 88(5) (2003) 879–903, doi 10.1037/0021-9010.88.5.879. Only the PubMed abstract was read. It is a review of the sources of method bias and of "procedural and statistical techniques" to control it. No remedy from it is cited here.
  - The marker-variable technique (Lindell and Whitney 2001) surfaced in search snippets only and was not opened.
  - **Structurally**, a marker variable is a negative control as in RUV above. That is my mapping; the sources were not compared.
- **Common correlated effects.** M.H. Pesaran, "Estimation and inference in large heterogeneous panels with a multifactor error structure", Econometrica 74(4) (2006) 967–1012, doi 10.1111/j.1468-0262.2006.00692.x. Only an abstract, through WebFetch's extraction, was read. Unobserved common factors are filtered out by adding cross-section averages as regressors, as N grows.
  - **Maps:** this removes shared *time* shocks. It does not remove a *position*-dependent reader distortion, because that distortion is not a time effect.

## (c) Population-level tests of motion laws when single trajectories are too noisy

### Review first: Metzler, Jeon, Cherstvy, Barkai (2014)

R. Metzler, J.-H. Jeon, A.G. Cherstvy, E. Barkai, "Anomalous diffusion models and their properties: non-stationarity, non-ergodicity, and ageing at the centenary of single particle tracking", PCCP 16 (2014) 24128–24164, doi 10.1039/C4CP03465A. The article is CC BY. Fetched: https://www.agnld.uni-potsdam.de/papers/2014_MeJeoCherBa_PCCP16.pdf (author-hosted).

**Says.**
- *Two averages (p.24130, eq.(6); p.24131, eq.(7)).* Single-particle tracking evaluates the *time-averaged* MSD along one trajectory. A process is ergodic when this equals the *ensemble* MSD in the long-measurement limit.
- *Scatter from one trajectory to the next (p.24132, Fig.4 caption) [m2].* mRNA in E. coli shows "pronounced trajectory-to-trajectory scatter" in amplitude, with a common exponent near 0.7.
- *Einstein's conditions (p.24132).* They include "the independence of individual particles."
- *The ergodicity-breaking parameter (p.24138, eq.(25); p.24155).* EB is the variance of the normalised single-trajectory amplitude.
  - For Brownian motion, EB → 0 like Δ/t (lag over measurement time). Finite trajectories therefore scatter even when the process is ergodic.
  - For subdiffusive continuous-time random walks, EB tends to a non-zero limit. Single-trajectory averages never converge to the ensemble.

**Maps.**
- *Two designs.* Many looks at one stand is a time average. One window each from many stands is an ensemble average.
- *What an EB-like diagnostic would compare.* The spread of per-stand evidence across stands, against the spread that the measured blur alone predicts.

**Judgment.**
- The ergodicity framing transfers only in part. Obelisk's declared law is deterministic, and each stand has its own start and possibly its own pace. The "ensemble" is therefore a mixture of different deterministic paths, not repeated realisations of one stationary process.
- The transferable piece is the diagnostic. If per-stand statistics scatter more than measurement error explains, the stands are heterogeneous (pace, law) and a pooled verdict must be read as a verdict about the mixture.
- The finite-t scatter under ergodicity (EB ~ Δ/t) warns that, with one to five windows, large per-stand scatter is expected even for one shared law.

### Primary: localisation error as a known offset (Michalet 2010)

X. Michalet, "Mean square displacement analysis of single-particle trajectories with localization error: Brownian motion in an isotropic medium", Phys. Rev. E 82 (2010) 041914. Fetched: https://pmc.ncbi.nlm.nih.gov/articles/PMC3055791/ (NIH author manuscript).

**Says.**
- *Offset (§2, eqs (11)–(14)).* Localisation uncertainty σ adds a positive offset ε = 4σ² (two dimensions) to the MSD: ⟨d²(t)⟩ = ε + 4Dt.
- *Control parameter (§1).* The reduced localisation error x = σ²/(DΔt) governs how many MSD points an unweighted fit should use.
- *Scope.* The setting is Brownian motion in an isotropic medium only.

**Maps.** This is the tracking-literature form of "blur of known size": an additive, known-form term that is fitted jointly with the motion parameter instead of being ignored.

**Judgment.** It confirms that a modelled independent blur is routine to correct. It assumes blur independent from frame to frame and isotropic, which is #52's concern in reverse (per the head's plan, the reader's blur is not the Gaussian assumed). Nothing in it addresses a shared or position-dependent localisation bias.

### Primary: short, noisy single trajectories (AnDi challenge, Muñoz-Gil et al. 2021)

G. Muñoz-Gil et al., "Objective comparison of methods to decode anomalous diffusion", Nat. Commun. 12 (2021) 6253, doi 10.1038/s41467-021-26320-w. Fetched: https://arxiv.org/pdf/2105.06766 (author version, CC BY).

**Says.**
- *Design (Methods).* A community benchmark on **simulated** trajectories of length L ∈ [10, 1000]. Independent Gaussian localisation noise was added at SNR = 1, 2 or 10.
- *Averages (Methods, eqs (1)–(4)).* The ensemble-averaged, time-averaged and time-ensemble-averaged MSDs are defined there, with EB = ⟨ζ²⟩ − 1.
- *Bias from noise (task 1, Fig.2e text).* The time-averaged MSD fit "systematically underestimates the value of α as a consequence of localization error".
- *Length and noise (Fig.2f–g).*
  - The best methods' mean absolute error falls toward about 0.1 as trajectory length grows, in the challenge's simulated task-1 data.
  - Even at SNR = 1 they improve more than twofold on the TA-MSD fit.
  - The discussion notes some loss of performance for L < 200 at SNR = 1.

**Maps.**
- Task 2 (classify one of five diffusion models from a single trajectory) is the closest published analogue of "decide the drawing from one stand". Its results were **not read** here.
- The noise model is independent per point and per trajectory, which is #49's condition, not the shared-reader case.

**Judgment.** Supports the general point that a naive estimator fed noisy positions is biased in a fixed direction, and that the bias shrinks with better use of each trajectory rather than with more trajectories. The "≈ 0.1" and "two-fold" figures are properties of that benchmark's simulated models and noise, not general figures.

### Review and primaries: animal movement

J. Thurfjell, S. Ciuti, M.S. Boyce, "Applications of step-selection functions in ecology and conservation", Movement Ecology 2 (2014) 4, doi 10.1186/2051-3933-2-4. Fetched: https://pmc.ncbi.nlm.nih.gov/articles/PMC4267544/ (read by keyword, not in full).

**Says.**
- *What an SSF is (abstract).* SSFs compare each observed step with random alternative steps from the same start. How to "account for individual variation" is listed as unsettled.
- *Pooling assumption ("Calculating available steps").* Drawing step lengths and turning angles from a distribution pooled over other animals assumes "that all sampled animals have similar behaviour."
- *Options for individual variation ("Statistical tools for SSFs").*
  - Mixed conditional logistic regression handles among-individual heterogeneity.
  - Alternatively, a two-stage approach fits each animal separately and then averages the coefficients, which needs "abundant relocations".
- *Autocorrelation ("Statistical tools for SSFs").* Temporal autocorrelation "will not affect the beta estimates but will result in underestimated variance." It is handled by rarefying, by an autocorrelation structure, or by covariates.

S. Muff, J. Signer, J. Fieberg, "Accounting for individual-specific variation in habitat-selection studies: efficient estimation of mixed-effects models using Bayesian or frequentist computation", bioRxiv 2018, doi 10.1101/411801. Fetched: https://www.biorxiv.org/content/10.1101/411801v1.full.pdf. The later J. Anim. Ecol. version was not opened.

**Says.**
- *Pseudoreplication (p.11).* Pooling animals creates non-independence ("often denoted as pseudoreplication").
- *Random intercepts only (pp.19–20, mountain-goat example: a resource-selection analysis of 10 goats, not a step-selection one).* Models with random intercepts only "underestimate standard errors".
- *Random slopes (pp.24–25, their simulation of 20 animals with 200 steps each).* Ignoring random slopes "leads to biased estimators of fixed-effects parameters when there is inter-individual heterogeneity in the slopes."

I.D. Jonsen, R.A. Myers, J. Mills Flemming, "Meta-analysis of animal movement using state-space models", Ecology 84(11) (2003) 3055–3063, doi 10.1890/02-0670. Fetched: https://dal.scholaris.ca/bitstreams/67940f93-652e-4214-b05a-f4630e885948/download.

**Says.**
- *What the models do (abstract).* State-space models separate "measurement error and process noise". A hierarchical (meta-analytic) layer combines individual trajectories.
- *Simulation result (p.3059, Fig.2 and Table 2).* The design was 15 simulated turtle pathways with 10, 50 or 100 observations each. Individual estimates improve over separate fits. For 10-observation pathways, "the among-pathway variation is underestimated", which the authors attribute possibly to the small number of pathways. That is one simulation, not a general figure.

**Maps.**
- An **animal** is a stand; a **GPS fix** is a dated look; **habitat-selection coefficients** play the part of the law's parameters; **individual variation** is writer heterogeneity (pace).
- The **two-stage approach** is the ecologists' mean-group estimator.
- The **mixed or hierarchical model** is the random-coefficients route for short series.

**Judgment.**
- Two-stage needs many fixes per animal and fails at Obelisk's one to five windows. The hierarchical route works at short lengths, but on its own evidence it misjudges heterogeneity when tracks are very short.
- Thurfjell's remark that autocorrelation leaves estimates unbiased and only understates variance is about *independent-but-correlated-in-time* errors. It does not cover a *shared* error correlated with position, which can bias the estimate itself.
- The premise mismatch is that SSFs are about *choice relative to available alternatives* in a landscape. Obelisk's law is a declared deterministic flow, and nothing corresponds to "available steps."

### Primaries: finance panels

M.A. Petersen, "Estimating standard errors in finance panel data sets: comparing approaches", NBER WP 11280 (2005, rev. 2006). Fetched: https://www.nber.org/system/files/working_papers/w11280/w11280.pdf. Published in RFS 2009; not opened.

**Says.**
- *Two kinds of shared error (§I, p.2).* A "firm effect" is the same unit correlated over time. A "time effect" is different units correlated in the same period.
- *Which correction fits which (§I–§III, §VII).* Fama–MacBeth is "designed to address a time effect" and gives unbiased standard errors under it, but is biased under a firm effect. Clustering fits the dimension clustered on, provided there are enough clusters.
- *Too few clusters (§III, pp.21–22; his simulation).* The design was 5,000 observations with a time effect carrying 25% of the variability. Clustered standard errors were biased by 27% with 5 clusters, 3% with 40 and 1% with 100 (Fig.5). With 10 years and a time effect carrying 25–75% of the variability, the clustered standard errors fell short by 13–19%. Petersen concludes "10 clusters is too small and 500 is sufficient". These are simulation figures.
- *Detection (§IV, p.23; §VII, pp.38–39).* Time dummies remove a time effect only if it is fixed ("the parametric approach only works when the dependence is correctly specified"). Comparing standard errors computed different ways is offered as a way to detect which dependence is present.

P. Pasquariello, "The Fama-MacBeth approach revisited", NYU Stern working paper, August 1999 (unpublished). Fetched: https://webuser.bus.umich.edu/ppasquar/famamacbeth.pdf. It is used only as an account of Fama and MacBeth (1973), JPE 81(3):607–636, which was **not opened**.

**Says.**
- *Errors in variables (pp.5, 9).* FM's second-pass regressions treat estimated betas as true, an "error-in-variable" problem. FM grouped stocks into 20 portfolios to sharpen the betas.
- *Separate ranking period (p.5).* Stocks were ranked on betas from an earlier, separate period.
- *Precision gain (p.6, Table 2).* In Pasquariello's replication on FM's 1926–1968 data, portfolio betas have standard errors one-third to one-seventh of individual betas.
- *Precision still overstated (p.10).* Shanken (1992), as Pasquariello reports it, finds the FM standard errors still overstate the precision of the second-pass estimates.

**Maps.**
- *Time effect versus firm effect.* A reader shift common to all stands read in one session is a time effect. A per-writer offset that persists across his windows is a firm effect.
- *Grouping.* FM's portfolio grouping is the finance form of averaging noisy unit-level regressors before testing a law across units. The only rationale Pasquariello states for it is "in order to increase the precision" of the betas (p.5) [M3].
- *Separate ranking period [M3].* Reading the separate ranking period as a guard against sorting units on the same noisy quantity that is then used in the test is **my inference**. It may be in Fama and MacBeth (1973), which was not opened.

**Judgment.**
- *Bias versus standard errors.* Petersen's results concern standard errors when shared errors are independent of the regressor. A reader bias that is a function of position is correlated with the regressor, and so biases the answer itself, which no standard-error correction fixes.
- *Stratifying by height (owner's inference, not FM's stated reason) [M3].* If #64 stratifies stands by start height (for example to keep them from sitting "mostly low near the surface"), one could take the heights used for stratifying from a look not used in the decision, so that the strata are not selected on the deciding look's own blur. The conditions are these:
  - **Independent blur only.** The rule is sound only if blur is independent from look to look. Under a shared, position-dependent reader bias (rounding to a grid, compression near the surface), the stratifying look carries the same error as the deciding looks, and the guard does nothing.
  - **Cost.** It costs one extra look per stand, which matters at one window per stand.
  - **Real data only.** In a synthetic pilot the true heights are known, so the rule bites only on real data.

## What transfers and what does not

| Idea (source, locator) | Transfers to the population test | Does not transfer / premise mismatch |
|---|---|---|
| Incidental-parameter bias does not shrink as N grows (Phillips and Sul p.165; Bond p.5) | [M1] Structurally names the plug-in lean in #49's design B (many stands, one window each; RESULTS §1 condition 2, §6). Per-stand integration under a flat prior (`lin`, `mc`) was tried and did not remove it; instruments were not tried | Not design A (one shared start: the pooled-start and joint rules are that design's remedy). Route-only removes pace, not the start (#43). Their target is a consistent scalar estimate; Obelisk's is a three-way decision, which can still be right if the lean is smaller than the signal |
| Shared shocks make the pooled limit random (Phillips and Sul §4, p.170) | By analogy: shared reader error is not averaged away by more stands; test independence, don't assume it | [m3] Their factor is a process shock (in u_it, eq.(19)), not a measurement error; a fixed function of position is a different kind of shared error |
| Initial conditions matter in short panels (Bond p.6) | The start mix must be declared and reported; a pooled verdict is conditional on it | Bond's processes are stochastic and stationary; Obelisk's law is deterministic |
| Opposite-bias bracket; Sargan and AR(2) checks (Bond pp.5, 10) | Report rules with known opposite leans side by side; test what makes pooling valid | The specific moment conditions are linear-AR; not applicable |
| Pooled estimates are inconsistent under heterogeneous dynamics, for larger T (SPS 1998 §2, PDF p.5) [m1] | A parallel to #43 (whose own pilot is the evidence): do not force one pace on all writers | [m1] Stated for larger T; #43's mechanism (a misspecified common clock) differs. MG, PMG and the homogeneity test need long series (T → ∞; √N/T → 0); Obelisk has 1–5 windows |
| PMG shape: common long-run, unit-specific short-run (SPS 1998 §1) | Matches common drawing and per-writer pace | Asymptotics are T → ∞ |
| Unit parameters independent of regressors (SPS 1998 §2) | Pooling is valid only if pace and evidence are unrelated to start height, or if heights are stratified | — |
| Constant facet error in absolute decisions (Shavelson and Webb p.5) | [M2] More stands do not reduce a reader offset; absent anchors or calibration items, more readers do; sample readers as a facet | Assumes random, exchangeable facet effects; a position-dependent bias is neither |
| Correction of a recognised systematic effect (JCGM 100:2008 §3.2.3, p.5) [M2] | One reader's distortion can be quantified against reference items of known value and corrected; the correction's uncertainty counts | Needs reference items with positions known in cone units; none exist for real text |
| Anchoring vignettes, μ = (y − z₁)/(z₂ − z₁) (King et al. pp.194, 199) | With positions known in cone units (calibration), reference texts read with the stands remove a per-reader affine distortion | [M2] King's levels are arbitrary, fixed by restriction (p.199), and correct differences across respondents; a distortion common to all is absorbed into the vignette scale. Real text has no ground truth |
| Negative controls estimate unwanted factors (RUV, pp.5, 16–17) | Re-reading fixed texts across sessions detects and removes reader drift without ground truth | Removes time-varying shared error, not a fixed distortion; controls must show the same unwanted variation |
| Lagged values as instruments (Griliches and Hausman p.94) | With ≥ 3 looks per stand, an earlier independently blurred look could instrument the start (not tried by #49) | Needs errors uncorrelated over time and with the truth; shared rounding or bias violates both; impossible with one window. [M4] Linear model; nonlinear errors-in-variables needs different machinery (Schennach 2007, abstract) |
| Known-form blur offset (Michalet eqs (11)–(14)) | Model independent blur jointly instead of ignoring it | Isotropic, independent per frame; nothing on shared or position-dependent error |
| Time versus ensemble averages; EB scatter (Metzler pp.24130–31, 24138, 24155; AnDi eqs (1)–(4)) | A diagnostic comparing across-stand scatter of per-stand evidence with what blur alone predicts | Stationary stochastic processes; Obelisk's stands are distinct deterministic paths |
| Naive estimator biased by localisation noise (AnDi task 1) | Same direction-of-bias lesson as #49 | Figures are benchmark-specific (simulated models, SNR 1/2/10) |
| Two-stage and hierarchical individual variation (Thurfjell; Muff pp.19–20, 25; Jonsen p.3059) | Random-coefficient pace with a declared distribution; random slopes, not intercepts only | Two-stage needs long tracks; hierarchical fits misjudge heterogeneity at 10 observations (one simulation) |
| Time effect versus firm effect; Fama–MacBeth; clustering (Petersen §I–§IV, §VII) | Session-wide reader shift = time effect; per-writer offset = firm effect; diagnose by comparing standard errors | Fixes standard errors only, not bias from errors correlated with position; needs ≥ 40 clusters in his simulation |
| Portfolio grouping and separate ranking period (FM via Pasquariello pp.5–6) | [M3] Stated reason: precision. Owner's inference: stratify stands by height from a look not used in the decision | Sound only under blur independent from look to look; void under a shared position-dependent bias; costs one look per stand; bites only on real data. FM's betas are estimated slopes; Obelisk strata would be noisy positions |

## Premises shared by all three literatures that Obelisk does not meet

1. **The model.** They estimate parameters of a stochastic process with process noise. Obelisk chooses among three declared drawings under a deterministic declared law (W-030, synthetic only), and all its noise is in the reading.
2. **Independence.** Unit independence and shared error are assumed or modelled as time shocks, unit effects or random facets. Obelisk's live worry is a bias that is a fixed function of position (#49 §6–§7; the reader is not Gaussian per the head's plan for #52). None of the three literatures read has a standard tool for that except calibration against items of known value (GUM §3.2.3), which can be applied through anchors (King et al.'s formula, whose own levels are arbitrary) [M2].
3. **Exchangeable units.** Obelisk's per-stand evidence depends systematically on start height. Near the surface it points the wrong way and gets surer as stands are added (#49 §1, condition 2).
4. **Series length.** One to five windows per stand rules out every method whose theory needs long per-unit series (MG, PMG, the homogeneity tests, two-stage SSF, time-averaged MSD).
5. **Definitions.** None supplies, or could supply, Obelisk's cone, drawings, gap, law, clock or reader.

## Not found (what I searched for and did not obtain)

The queries are logged verbatim in `sources.json` ("searches").

- **Not found openly:**
  - Bun and Sarafidis, "Dynamic Panel Data Models" (Oxford Handbook chapter);
  - Pesaran and Smith (1995) full text;
  - Nickell (1981) full text;
  - Arellano and Bond (1991) full text;
  - Fama and MacBeth (1973) full text;
  - Lancaster (2000);
  - Webb, Shavelson and Haertel (2006);
  - an authorised open copy of Podsakoff et al. (2003);
  - Lindell and Whitney (2001).
- **Found but blocked:**
  - Pesaran (2006) working paper (HTTP 403);
  - Pesaran (2004) CD test (bot page);
  - the Iowa CASMA G-theory report (404);
  - the DTIC copy of Shavelson and Webb (bot page).
- **Not searched [M2]:** the calibration and metrology literature beyond GUM §3.2 (reference materials, calibration curves), and test equating through anchor items, the standard psychometric removal of Shavelson and Webb's own example (test-form difficulty).
- **Not searched as such:** a source on choosing among a few discrete deterministic laws from many short noisy trajectories under a shared, position-dependent observer distortion. The nearest found is AnDi's model-classification task, whose results were not read.

## What I did not cover

- **Textbooks** not opened: Arellano (2003), Baltagi, Hsiao, Brennan (2001), Shavelson and Webb's Primer (1991), Carroll et al. (2006), Fuller (1987).
- **Papers** not opened:
  - Hsiao, Pesaran and Tahmiscioglu (1999), on Bayes and MG with small T;
  - Blundell and Bond (1998);
  - Biørn (2000), on measurement error in panel GMM;
  - Cameron, Gelbach and Miller (two-way clustering);
  - Shanken (1992);
  - Vestergaard et al. (2014), on optimal diffusion estimators with localisation error;
  - Avgar et al. (2016), on integrated SSA;
  - Fieberg et al. (2010);
  - Leek et al. (2010), on batch effects;
  - the many-facet Rasch rater-effect literature;
  - Amemiya (1985) (record and title only) and Schennach (2007) (abstract only) [M4];
  - Fama and MacBeth (1973), so the stated reason for its separate ranking period is unchecked [M3];
  - instrumental-variable treatments of a second independent reader as an instrument for the first. This is standard in the measurement-error literature by my understanding, but not opened here.
- **Not read:** #64's design (running), #52's results, and anything in `theory/` beyond what the brief named. REFERENCES.md was not edited.

## Revision after review (cfa62a2)

Applied by skyfire on 2026-10-27 in response to starscream's review of 86b03ee, as relayed by the head. Each change is marked in the text with its finding number.

- **M1. The incidental-parameter analogy.** It is restricted to design B and called structural, with RESULTS §1 condition 2 and §6 cited instead of the design-A sentence. The cures are re-mapped:
  - per-stand integration under a flat prior (`lin`, `mc`) was tried and did not remove the lean (RESULTS §1, §6; predictions.md §0);
  - the pooled-start and joint rules belong to design A;
  - route-only removes pace, not the start, and is #43's;
  - instruments were never tried.

  This applies to (a) Maps, (a) Judgment and the first table row.
- **M2. Constant reader error.** "Only" is dropped. The error does not shrink with more stands; it shrinks with more readers, or is removed by calibration or anchors. Added JCGM 100:2008 §3.2.3 (p.5, fetched). King's levels are now described as arbitrary and fixed by restriction (p.199), with known levels credited to calibration. Section title, Maps, Judgment, table rows and Premise 2 were changed. Calibration literature and test equating were added to "not searched".
- **M3. The stratification rule.** Pasquariello's stated reason is precision (p.5). The selection-guard reason is labelled as the owner's inference. The rule is stated as void under a shared position-dependent bias, with its one-look-per-stand cost and the note that it bites only on real data.
- **M4. The instrument route.** It assumes a linear model (Griliches–Hausman). Nonlinear errors-in-variables needs other machinery: Schennach (2007), abstract fetched. Amemiya (1985) is cited by title only (record fetched). Both are added to the reading-depth table and to "not covered".
- **m1. SPS 1998.** The pooled inconsistency is stated "for larger T". #43 is now "a parallel to", not "a case of", and the mechanism difference is named.
- **m2. Locators.**
  - RUV's two-control-sets advice is on p.4.
  - Metzler's Fig.4 scatter quote is on p.24132.
  - Bond's T ≥ 3 is the identification condition after differencing, and its parallel to #43 is called loose.
- **m3. Phillips and Sul.** Their shared factor is a process shock, not a measurement error (Says, Maps, Judgment, table). Neyman and Scott (1948) is listed in the reading-depth table as not opened, known only through Phillips and Sul p.165.

tracker #69
