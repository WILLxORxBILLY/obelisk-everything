# Review: prior art 3, many short series, shared reading error, population tests (tracker #69)

```text
reviewer: starscream          owner: skyfire          tracker: #69
reviewed: commit 86b03ee (PRIOR-ART.md, sources.json, brief.md); the run folder in the worktree is identical to 86b03ee
Obelisk inputs read: records/runs/20261027-rule-floor/RESULTS.md §1-§7, predictions.md §0, review.md (#49);
  records/runs/20261027-real-motion-scope/SCOPE.md §3.2 (#43); records/runs/20261027-head-batch-3/PLAN.md
re-fetched by the reviewer (curl into the reviewer's scratchpad, pdftotext; Bond's shifted text layer and SPS's
  font substitution decoded independently; Shavelson and Webb read as page images): 12 of the cited sources, listed below
tracker: not read by the reviewer (no tracker tool in this session); the number is from the lead's brief
```

## Verdict

**Pass with changes (7 findings: 4 moderate, 3 minor).** The sources say what the file says they say. I re-fetched twelve of them and found every quote and almost every page as cited. The reading-depth table is honest, sources opened only as abstracts are not load-bearing, and nothing is presented as supplying Obelisk's definitions. The changes concern the mappings onto Obelisk, which the commit message turns into headlines:

- "The incidental-parameter name fits the plug-in rule's per-stand lean exactly" holds only structurally, and only for #49's design B. Two of the three "cures #49 already reached for" are mis-mapped.
- "A reader's constant error shrinks only with more readers" is not what the cited page says. The file's own anchor section contradicts it, and so does the measurement-calibration literature, which the scan did not search.
- The Fama–MacBeth design rule for #64 rests on a rationale that the opened source does not state. It is also sound only under the independent blur whose failure is the live worry.
- The instrument route omits that the declared law is nonlinear.

## What I re-fetched and checked (12 sources)

| Source, locator as cited | Result |
|---|---|
| Phillips and Sul 2007, p.165 | Confirmed: "this additional source of bias is not diminished as N → ∞, as is well understood from Neyman and Scott (1948) and Nickell (1981)"; eq.(1) plim = A/B, G ≈ (1+ρ)/T for large T |
| Phillips and Sul 2007, §4 eqs (19)-(22), p.170; Remark 1, p.173 | Confirmed: for fixed T "the bias is random and depends on the process F_t"; it is small only for large T with temporally independent common shocks; Remark 1 says "the inconsistency ... as N → ∞ is random". The factor sits in the **process innovations** u_it (see m3) |
| Bond 2002, pp.4-6 (decoded) | Confirmed: "A key assumption we maintain throughout is that the disturbances ... are independent across individuals" (p.4); OLS upward (p.4); Within Groups downward, fn.5 cites Nickell (p.5); the bracket "a candidate consistent estimator will lie between" (p.5); ML depends "in a non-negligible way" on initial conditions (p.6); fn.3 on period intercepts. First differences with lagged levels identify the parameter "provided at least 3 time series observations are available" (p.7) |
| Shin, Pesaran, Smith 1998, §1-§2 (decoded) | Quotes confirmed: MG consistent for averages; pooled FE/IV/GMM "can produce inconsistent, and potentially very misleading estimates ... unless the slope coefficients are in fact identical"; small-T cross-section needs parameters "distributed independently of the regressors"; demeaning removes common effects only when slopes are identical; "assume that the errors are independent between groups". **Omitted qualifier:** the pooled-inconsistency sentence opens "For larger T, Pesaran and Smith (1995) show ..." (see m1) |
| Shavelson and Webb 1981, report p.5 (PDF p.13, image) | Eqs [4]-[6] and both quoted sentences confirmed. The page says that in order to reduce σ²_δ, "n′_i may be increased". It does **not** say "only" (see M2) |
| King et al. 2004, pp.194, 199 | Confirmed: response consistency and vignette equivalence (p.194); μ_i = (y_i − z_i1)/(z_i2 − z_i1) (p.199); the vignette-equivalence test "checking whether the θ values are ordered as expected" (p.199). Also p.199: "Since their values are arbitrary, we make the identifying restrictions θ1 = 0 and θ2 = 1" (see M2) |
| Gagnon-Bartsch and Speed 2011, pp.5, 16-17 | Confirmed: controls "uninfluenced by the factor(s) of interest and ... influenced by the unwanted factors" (p.5); eqs (1)-(8) (p.16); "the negative controls must exhibit the unwanted variation" (p.17). The two-control-sets advice is on p.4, not pp.2-3 (m2) |
| Griliches and Hausman 1986, pp.93-95 | Confirmed: "'too low' and insignificant" (p.93); lagged values as instruments under serially uncorrelated errors, and different transformations giving "different and deducible changes in the biases" (p.94); first differences biased toward zero by more than within (p.95, eqs (4)-(7)). The model is linear (eq.(1)) (see M4) |
| Jonsen et al. 2003, p.3059 | Confirmed: three sets of 15 pathways with 10, 50 or 100 observations; for the 10-observation group "the among-pathway variation is underestimated ... this may be due to the small number of pathways considered" |
| Muff et al. 2018 (bioRxiv v1), pp.11, 20, 24-25 | Confirmed: "pseudoreplication" (p.11); random-intercept-only models "underestimate standard errors" (p.20, 10 goats, an RSF analysis); SSF simulation of 20 animals with 200 time steps each (pp.24-25); "ignoring random effects leads to biased estimators of fixed-effects parameters when there is inter-individual heterogeneity in the slopes" (p.25). The file paraphrases the subject as "ignoring random slopes"; harmless |
| Petersen 2005/06, pp.21-22 | Confirmed: underestimate of 13% to 19% with 10 years; bias of 27% at 5 clusters, 3% at 40 and 1% at 100 (5,000 observations, 25% time effect in both X and the residual); "10 clusters is too small and 500 is sufficient". The "≥ 40 clusters" in the table is the file's reading of the 3% figure, labelled as from his simulation |
| Metzler et al. 2014 | Confirmed: eq.(25), EB = 2Γ²(1+α)/Γ(1+2α) − 1, on p.24138; "the independence of individual particles" on p.24132. "pronounced trajectory-to-trajectory scatter" is also on p.24132, not p.24131 (m2) |
| Pasquariello 1999, pp.5-6, 10 | Confirmed: "error-in-variable" complication; betas ranked in the first of three non-overlapping sub-periods; 20 portfolios; portfolio-beta standard errors one-third to one-seventh of individual (p.6); Shanken's finding that FM standard errors overstate precision (p.10). The only rationale stated is "in order to increase the precision" (see M3) |

Bookkeeping: sources.json has 39 fetch entries (failures included) and 23 searches, as stated. The commit adds only the three files. The headline sources used only as abstracts (Nickell, Arellano–Bond, Pesaran–Smith 1995, Podsakoff, Pesaran 2006, Lancaster) are labelled and are not load-bearing: each claim attributed to them is cited through a source that was opened.

## Findings, by severity

### Moderate

**M1. The incidental-parameter mapping is structural and holds for design B only. The "standard cures #49 already reached for" are mis-mapped.**

*What fits.* In #49's design B (one window each from many stands), each stand's true start is a per-unit nuisance. The plug-in rule replaces it with that stand's single blurred look. Its lean is paid once per stand and does not shrink with N: for low start mixes the summed score converges to "sweep" (RESULTS §1 condition 2, §6; #49 review F1). That is the functional errors-in-variables form of the Neyman–Scott pattern.

*Where it does not fit.*
- **The citation.** PRIOR-ART cites "RESULTS §1" for "paid once per stand and does not shrink as stands are added". §1's sentence ("Each look brings its own blurred start, so the lean is paid again at every look") is about design A, where the k looks share **one** true start. That is not an incidental-parameter setting. There the per-look rules act as if each look had its own start, and the fix (pooling the start) is the analogue of letting T grow for a single unit. It is not "integrating out" a growing set of nuisances.
- **The cures, one by one** (PRIOR-ART (a), Judgment on Phillips and Sul):
  - "Integrate the nuisance out against a declared distribution (the pooled-start and joint rules; random effects)." The pooled-start and joint rules exist only in design A and use the shared start. #49's actual per-unit integration is `lin` and `mc`: the start is integrated out per look or per stand under a flat prior. It did **not** remove the lean. In design A it gives 13.2% against 13.2% (RESULTS §1). In design B, at low mixes, "the plug-in and linearised rules grow surer of 'sweep'" (RESULTS §6). The reason, predictions.md §0, is that the log-determinant term rewards the more contracting flow at every stand. Integration cures this only if the declared start distribution is right, and the file says so for pace but not for the start.
  - "Transform it away (differencing; Obelisk's route-only answer, which is invariant to pace)." Route-only removes the per-writer **pace**. The lean comes from the per-stand **start**, and route-only still uses the blurred start. It is not a cure for this nuisance. It comes from #43, not #49.
  - "Instrument it" was never tried by #49 (see also M4).

**Required:** replace "fits ... exactly" with "is structurally the incidental-parameter (functional errors-in-variables) pattern in design B". Cite §1 condition 2 and §6 rather than the design-A sentence. Rewrite the cures paragraph: pooling the start is the design-A remedy; per-stand integration under a flat prior was tried and failed; route-only addresses pace, not the start; instruments were not tried. The commit message's first clause carries the same overstatement.

**M2. "A reader's constant error shrinks only with more readers" is stated more strongly than any opened source says, and the file contradicts it itself.**
- **"Says" attributes the "only" to the source.** The paragraph reads "The constant error shrinks only by sampling more levels of the facet (n′_i)", but Shavelson and Webb p.5 says only that n′_i "may be increased" to reduce the error. Within a variance-components D study, n′_i is the one design lever. Correction is outside that frame, not ruled out by it.
- **Adversarial check: sources that remove a constant error with one reader.**
  - *King et al. 2004*, already in the file. The vignettes estimate each respondent's own DIF, and the authors "'subtract off' this estimated DIF" (p.194), one respondent at a time. With anchors at known positions, one reader's affine distortion is removed with no second reader.
  - *GUM, JCGM 100:2008 §3.2.3, p.5* (fetched by the reviewer; not in the file). "If a systematic error arises from a recognized effect ... the effect can be quantified and ... a correction ... can be applied to compensate for the effect." This is the metrology answer: calibration against reference standards of known value, one instrument.
  - *Test equating*, the standard psychometric removal of exactly Shavelson and Webb's example (the difficulty of a particular test form) through anchor items. Not fetched; named as a lead.

  So PRIOR-ART covers the substance under (b) "anchors". But the G-theory Judgment ("only more readers do"), the table row ("A reader offset shrinks only with more readers, not more stands") and the commit message ("a reader's constant error shrinks only with more readers ...; anchors ... are the published removals") state the unqualified "only". The commit message contradicts itself within one sentence.
- **King's levels are not known.** The section title "anchors with known levels" and Premise 2 ("except anchors with known levels (King et al.)") credit King with known levels. King's θ are "arbitrary" and fixed by restriction (p.199), and the method targets DIF that **varies across respondents**. A distortion common to every respondent is absorbed into the vignette scale. Removing a single reader's distortion relative to the cone needs anchors whose positions are known in the cone's own units. That is calibration (GUM), which King's formula then applies. The Judgment paragraph says this; the title and Premise 2 do not.
- **Required:**
  - Qualify every "only" to "absent anchors or calibration items: more stands do not reduce it, more readers do";
  - drop "only" from the "Says" paragraph;
  - credit known levels to calibration, not to King;
  - add the calibration and metrology literature (GUM; reference materials) and test equating to "not searched".

**M3. The Fama–MacBeth design rule for #64 is attributed beyond its opened source, and its soundness rests on the premise in doubt.**
- **Attribution.** Pasquariello, the only source opened, describes the three non-overlapping sub-periods. The only rationale it gives is "in order to increase the precision" (p.5). The selection rationale, "a guard against sorting units on the same noisy quantity that is then used in the test", appears in PRIOR-ART's "Maps" and is then called something that "transfers directly". It may well be in Fama and MacBeth 1973, which was not opened. As it stands it is the owner's inference with an FM label.
- **Soundness.** Stratifying on a look not used in the decision removes the selection effect only if that look's error is independent of the deciding looks' errors. Under the shared, position-dependent reader bias that PRIOR-ART itself names as Obelisk's live worry (Premise 2; rounding to a grid), the stratifying look carries the same rounding as the deciding looks. The guard then does nothing.
- **Further conditions** the rule needs stated:
  - it costs one extra look per stand, which matters at one window per stand;
  - in a synthetic pilot the true heights are known, so the rule bites only on real data.
- **Required:**
  - label the rationale as the owner's inference, or open FM 1973 and cite the page;
  - state the rule as "sound under blur independent from look to look; void under a shared bias that is a function of position";
  - note the extra-look cost.

**M4. The instrument route (Griliches–Hausman) is listed as transferring without noting that Obelisk's map is nonlinear.** G–H's identification (eqs (1)-(7)) is for a linear model. With a nonlinear map the textbook linear IV estimator is not consistent for errors-in-variables. That is the subject of Amemiya (1985, J. Econometrics 28:273-289, title confirmed from the RePEc record, which carries no abstract; the content is the reviewer's knowledge, not fetched). Schennach (2007, Econometrica 75:201-239, abstract fetched) shows that instruments do identify nonlinear errors-in-variables models, but through Fourier and deconvolution machinery, not lagged-value IV. PRIOR-ART notes nonlinearity against Bond but not against G–H, whose row says the route transfers with ≥ 3 looks. **Required:** add "linear model; nonlinear errors-in-variables needs different machinery (Schennach 2007)" to the row's "does not transfer" column, and list Amemiya and Schennach under "not opened".

### Minor

**m1. SPS 1998's pooled-inconsistency result is a larger-T result.** The decoded text opens "For larger T, Pesaran and Smith (1995) show ...". The table row "Pooled estimates are inconsistent under heterogeneous dynamics ... Supports #43" omits this. At Obelisk's one to five windows the published result does not apply as stated. #43's own pilot (SCOPE §3.2: 20.3% against 8.5%, checked) is the evidence. #43's cost is a misspecified common clock rate, a different mechanism from SPS's (heterogeneity leaking into a serially correlated, regressor-correlated error). "Obelisk case of the SPS warning" should read "a parallel to".

**m2. Locators.**
- RUV's two-control-sets advice: p.4, not pp.2-3.
- Metzler's "pronounced trajectory-to-trajectory scatter" (Fig.4 caption): p.24132, not p.24131.
- Bond's T ≥ 3 is the condition for lagged levels to identify the parameter **after** differencing (p.7). It is not a condition "for a per-unit nuisance to be differenced out". The parallel to #43's "speed helps only from two windows on" should be called loose.

**m3. Phillips and Sul's common factor sits in the process innovations, not in measurement.** The model is eq.(19), u_it = Σ δ_is θ_st + ε_it. The file maps it to "shared reading error" and notes only that it is a time shock. Add "a process shock, not a measurement error" to the table's mismatch column. Separately, Neyman and Scott (1948) appears in the headline (commit message) but was neither opened nor listed in §0. It is known here only through Phillips and Sul p.165, and §0 should say so.

## Items checked and found correct

- Reading depth. Every source I opened was read at least as deeply as §0 claims. Abstract-only sources are flagged, and no claim rests on them alone.
- No adoption and no leakage. W-030 is cited as declared synthetic. #52 is attributed to the plan's one line, and #64 is marked not read. Premise 5 states that none of the sources supplies the cone, drawings, gap, law, clock or reader.
- The "what transfers" table maps one-to-one onto the sections' Says, Maps and Judgment paragraphs. Every row has a locator I could find, apart from the corrections above.
- Simulation figures are labelled as such: Petersen, Jonsen, Muff, AnDi and Pesaran–Yamagata. This applies the #54 review lesson.
- The heterogeneous-slopes mapping (pace as a unit-specific dynamic parameter, with PMG as the right shape and the wrong asymptotics) is sound as structure, subject to m1.

## What I did not check

- I did not re-fetch Pesaran–Yamagata, Michalet, AnDi (Muñoz-Gil et al.), Thurfjell et al., Chudik et al., or the abstract-only records (Nickell, Arellano–Bond, Pesaran–Smith 1995, Lancaster, Podsakoff, Pesaran 2006). I resolved 12 of the 39 logged URLs, not all of them.
- Metzler beyond eq.(25) and the two quoted phrases: the EB ~ Δ/t claim and p.24155 were not checked.
- Fama and MacBeth 1973 and test equating were not opened, and Amemiya 1985 only as a record. Each is named only as a lead.
- No computation. I did not test whether route-only shares the plug-in lean, or how the stratification rule behaves under rounding. Both are argued from the equations and #49's record.
- #64's design (running) and #52's results.
- The tracker itself.

REVIEW: pass with changes (7 findings)
records/runs/20261027-prior-art-scan3/review.md

## Recheck (errata at 2207691; tracker #69)

```text
rechecked: commit 2207691 (PRIOR-ART.md, sources.json); diff read against 86b03ee; the worktree folder is identical to 2207691
review.md: unchanged between cfa62a2 and 2207691 (this section is appended after 2207691)
against: rule-floor RESULTS.md §1, §6, §7 and predictions.md §0; JCGM 100:2008 and King et al. 2004 as fetched for the review
```

**Verdict on the errata: pass.** All seven findings are applied as worded, and every new claim matches its source. Three cosmetic notes follow; none affects a claim or a locator.

What I checked:
- **M1.**
  - The design-B scoping is in (a) Maps, (a) Judgment and the first table row. It is called "structural", and it cites RESULTS §1 condition 2 and §6. The design-A sentence is now marked as design A, with the misuse noted ("corrected").
  - The cures are re-mapped against the record:
    - `lin` 13.2% against plug-in 13.2% at blur 0.03 and 100 looks matches RESULTS §1.
    - "plug-in and `lin` grow surer of 'sweep'" at low mixes matches RESULTS §6.
    - The log-determinant reason matches predictions.md §0.
    - `mc` is correctly placed in design A only.
    - The pooled-start and joint rules are assigned to design A.
    - Route-only is now "removes pace, not the start; #43's".
    - Instruments are "never tried".
  - "None is shown to work in design B" is accurate.
- **M2.**
  - "Only" is gone from the Shavelson–Webb "Says" paragraph, Maps, Judgment and the table. The page's own "may be increased" is quoted.
  - The JCGM 100:2008 section quotes §3.2.2 ("can usually be reduced by increasing the number of observations") and §3.2.3 verbatim against my copy, p.5. The Note on the correction's own uncertainty is reported correctly.
  - King's θ is now "arbitrary … identifying restrictions θ1 = 0 and θ2 = 1" (p.199, verbatim). The section title reads "levels fixed by restriction". The Maps paragraph states that a distortion common to all respondents is absorbed into the vignette scale, and known levels are credited to calibration. Premise 2 and both table rows are consistent with this.
  - Calibration and test equating are listed under "Not searched".
- **M3.**
  - Pasquariello's stated reason, "in order to increase the precision" (p.5), is quoted.
  - The selection-guard reason is labelled as the owner's inference, possibly in FM 1973, which was not opened.
  - The rule carries the independent-blur condition, void under a shared position-dependent bias, plus the one-look cost and the note that it bites only on real data. FM 1973 is added to "not covered".
- **M4.**
  - The linear-model limit is added to the Griliches–Hausman Judgment and to the table row.
  - Amemiya (1985) is labelled "RePEc record and title only". Schennach (2007) is labelled "RePEc abstract only", and its paraphrase matches the abstract I fetched. Both are in §0 as not opened.
- **m1.** "For larger T" is quoted. #43 is now "a parallel to", with the mechanism difference named, in Maps and in the table.
- **m2.** RUV p.4, Metzler p.24132 and Bond's T ≥ 3 after differencing (p.7, "loose" parallel) are all correct.
- **m3.**
  - The process-shock wording (eq.(19), u_it) is in Says, Maps, Judgment and the table.
  - Neyman and Scott (1948) is in §0 as not opened, known through Phillips and Sul p.165.
- **sources.json.** It parses, with 42 fetches and 23 searches, matching the header. The three added entries, each marked "added", resolve today: BIPM PDF HTTP 200 (application/pdf); Amemiya RePEc HTTP 200 (title page, no abstract, as logged); Schennach RePEc HTTP 200.
- **Wording.** A search of PRIOR-ART.md finds no "only more readers", "only with more readers", "fits exactly" or "transfers directly". "known levels" survives only in the revision log, describing the change. "exactly" survives once, in an unrelated sentence (Griliches–Hausman "needs exactly what a shared reader bias denies").

Cosmetic notes (optional; nothing required):
- **R1.** Premise 2 says "None of the three literatures read has a standard tool for that except calibration (GUM §3.2.3)". GUM is not one of the three target literatures. "None of the sources read, apart from calibration …" would be exact.
- **R2.** The header says "The revision is uncommitted at the time of writing". It is now committed at 2207691.
- **R3.** The design-B low-mix result cited in M1 rests on the #49 reviewer's reweighting of design-A per-draw scores, not on a design-B run (RESULTS §7). The cure paragraph could say so where it cites §6.

Not rechecked:
- anything outside the 86b03ee → 2207691 diff;
- GUM beyond §3.2;
- the full Schennach paper and the Amemiya paper (neither the owner nor I opened them).

REVIEW: pass
records/runs/20261027-prior-art-scan3/review.md
