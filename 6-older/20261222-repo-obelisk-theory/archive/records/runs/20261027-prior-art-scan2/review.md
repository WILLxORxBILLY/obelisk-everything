# Review: prior-art scan 2 (frontier envelopes, errors in variables, pairwise judging)

tracker #54. Reviewer: starscream. Owner: skyfire. Date: 2026-10-27.
Reviewed: commit `f3fe348` on `claude/obelisk-head-handover-a8d468`, files `records/runs/20261027-prior-art-scan2/PRIOR-ART.md` and `sources.json`. Both are byte-identical to the working tree at review time. The diff adds only these two files: no package, Lean or theory change.

**Verdict: pass with changes (9 findings).** The cited figures I re-fetched are reported correctly, with one mislabel. The structural mapping in (a) is right. Nothing is presented as supplying Obelisk's definitions. One substantive technical error must be fixed before (b) is cited in #49's write-up or put to Will. Item 1 of "When is a sum of corrected per-pair scores a valid pooled test?" puts k_look, which takes repeated draws at one start, in the same class as independent starts. That is wrong. The scan also misses a convex-geometry name for the tent's one-cell gap.

## What I reproduced

I re-fetched these sources into a fresh, empty folder with curl, extracted the text with pdftotext, and read the cited locators myself. I did not rely on the owner's downloads.

| Claim in PRIOR-ART.md | Source, locator | Result |
|---|---|---|
| PairS: GPT-4-turbo scoring 0.55 vs PairS-beam 0.64 (NewsRoom CH); 0.44 vs 0.53 (SummEval CH); Llama-2-7B 0.02 vs 0.43 | Liu et al., arXiv:2403.16950, Table 1 p.8 | Confirmed |
| Kim and Jo: GPT-4 rubric 0.567, CJ 0.674, human 0.734, "essay set 7" | arXiv:2407.05733, Table 1 | Numbers confirmed; **the label is wrong** (F5) |
| MT-Bench: G4-Pair 66% / 85%, G4-Single 60% / 85%, human-human 63% / 81% | Zheng et al., arXiv:2306.05685, Table 5(a) | Confirmed |
| Position consistency GPT-4 65.0%, GPT-3.5 46.2%, Claude-v1 23.8%; few-shot 77.5% | same, Table 2 p.5, §3.4 | Confirmed; context omitted (F6) |
| Distractor flips about 35% pairwise vs 9% absolute; pairwise rejects ties | Tripathi et al., arXiv:2504.14716, §1, Tables 2-3 | Confirmed |
| 10-14 comparisons for .70; 26-37 for .90 | Verhavert et al. 2019, abstract (VU Pure record) | Confirmed; counting convention omitted (F7) |
| Kinnear et al.: 101 sessions; median SSR .91, SHR .79; adaptive .92 vs .85; ten comparisons per representation | PMC12246014 | Confirmed |
| Adaptive SSR 0.97 vs all-play-all 0.82 vs non-adaptive 0.70 | Vitello and Bramley 2017, conference abstract | Confirmed. The all-play-all set was a *subset* of the essays, not "the same essays" |
| FDH (3.3) "southeast" orthants; DEA (3.4); CFDH (3.5); CDEA (3.6); (2.10)/(2.11); Table 1 κ values; Weibull (3.25) | Simar and Wilson, ISBA DP 2026/02, pp.6-15 | Confirmed |
| Hall and Simar: deconvolution rates logarithmic; intrinsic bias O(σ²), eq. (2.4) | DP version, abstract, §1, §2 | Confirmed; mechanism caveat (F8) |
| KSVK: lognormal needed for identifiability; Theorem 3.2 rates in powers of 1/log n | ISBA DP 1046 (2010), p.3 lines on identifiability, Theorem 3.2 | Confirmed; wording caveat (F8) |
| VRF: (2.5)-(2.7), Godambe (2.11), CLR → weighted χ² (§2.3), composite KL (4.3) | author preprint | Confirmed (the CKL is in §4.4) |

**Structural claims in (a).** I checked these against the `regions.py` and `polar.py` docstrings at f3fe348 and confirmed every one.
- K = (A + C) ∩ {h ≥ 0}, with C the 45-degree downward cone.
- sweep(p) = (conv{A, p} + C) ∩ slab, which is the DEA-VRS form of eq. (3.4) for the two "observations" A and p with disposal cone C.
- tent ⊆ sweep follows as the scan states. A sharper form also holds: sweep = (tent + C) ∩ slab, because K ⊆ A + C.
- sector(p) = slab ∩ ball(A, s) ∩ (A + cone(sweep − A)). That is a truncated conical hull with its vertex at A, as the scan says.
- The directions are consistent: C points down, so the region "hangs" toward the floor. The FDH's own cut to R₊^{p+q} is the analogue of the floor cut.

All of this is vocabulary and structure, as the scan says. "K is a one-point FDH" is true of any translated cone.

**Computations I ran myself** (scripts in my scratchpad, not committed):
1. A one-dimensional linear-Gaussian simulation of k looks sharing one true start (F1).
2. The package's `gap_one_cell(r, h, 'tent')` against Werner's volume formula, and a midpoint-convexity test of all three drawings' one-cell gaps (F2).

## Findings, by severity

**F1 (major; technical error in (b), "When is a sum…", item 1).** Item 1 groups "different worlds, or distinct independent draws of the same start, as in k_look". It then says that if each term is a proper log density, "the sum is the joint log-likelihood… valid and optimal". For k_look this is false.

- **Why.** The k looks share one unobserved true start. They are independent only *given* that start. A sum of per-look marginals, each integrating over its own start, is an independence (composite) likelihood, not the joint.
- **What it does at a fixed start.** In the linearised model the expected per-look log ratio of truth T to wrong W is ½ ΔᵀΣ_W⁻¹Δ + ½ log(det Σ_W / det Σ_T), with Σ_X = σ²(I + J_X J_Xᵀ). When the separation Δ is small, this is negative for a more contracting W. So the *corrected* per-look sum drifts toward the contracting flow and its error tends to 1, exactly as the scan says the plug-in does.
- **My simulation.** Slopes 1 vs 0.5, σ = 0.03, Δ = 0.01:

  | rule | k = 1 | k = 10 | k = 100 |
  |---|---:|---:|---:|
  | plug-in | 0.63 | 0.91 | 1.00 |
  | per-look linearised marginal | 0.77 | 0.92 | 1.00 |
  | plug-in from the pooled start | 0.61 | 0.34 | 0.085 |

- **The record already says this.** #49's predictions say the same: "per-look linearised scores keep the floor… pooled-start rules have none" (`records/runs/20261027-rule-floor/predictions.md` §0, commit 0ee0beb). That commit predates f3fe348. The scan was written at 8b77aa7, before it existed. I read only those pre-run predictions, not #49's outputs.
- **What is right.** The owner's plug-in reasoning holds as stated (asked in question 3): the bias grows like k and the noise like √k, so the error tends to 1 for starts where the per-look drift is negative.
- **What is wrong.** The reasoning does not single out the plug-in. The scan's implied remedy, per-look correction, does not remove the floor for k_look.
- **Required change.** Restrict item 1 to independent starts. For looks at one start, say that the valid pooled rule integrates over one shared start (or pools the noisy starts). Add "looks sharing one start" to the "Fails or degrades when" column for the Monte Carlo and Laplace rows.

**F2 (medium; missed prior art on the question asked in (a)).** The tent's one-cell gap is a named object in convex geometry. Werner's illumination body is K^δ = {x : |conv[K, x]| ≤ (1 + δ)|K|} (E. M. Werner, "Illumination bodies and affine surface area", Studia Math. 110 (1994) 257-269). I read it as restated in Mordhorst and Werner, arXiv:1709.02424, eq. (1.2). That paper also gives |conv[K, x]| = ½(|K| + (1/n)∫_{∂K} |⟨x − y, u(y)⟩| dμ(y)).

- **The match is exact.** The one-cell tent gap is |conv[K, p]| − |K|, so its sublevel sets are exactly K's illumination bodies.
- **Numerical check.** I integrated that formula over the cone's surface. It matches the package's `gap_one_cell(…, 'tent')` to ≤ 3e-6 at (r, h) = (1.5, 0.2), (0.9, 0.5), (2.0, 0), (3.0, 0.6).
- **Convexity.** The formula is a sum of absolute values of affine functions of x, so the one-cell tent gap is convex in the cell's position. On 4,000 random midpoint pairs: tent 0 violations; sweep up to 0.061; sector up to 0.184.
- **Consequences.**
  - "No name that I found" for the tent holds only within the frontier literature searched.
  - Blur biases a lone cell's tent gap *upward everywhere* (Jensen). This fixes the sign in the scan's (a) Judgment for the tent's single cell.
  - The sweep, the sector and the multi-cell union are still unnamed as far as I checked.
  - I did not find "shadow" used for conv(K ∪ {p}).

  Add this as prior art with Says / Maps kept apart. It is a candidate formula and property, not an adoption.

**F3 (low-medium; (b) item 2 and the Monte Carlo row).** "Corrected terms log p(y_{w+1} | y_w, H) are genuine conditional densities" holds only if the prior on the true place at window w is the hypothesis-specific push-forward of the start distribution under H. The Monte Carlo row prescribes π, "the declared start distribution". That is right for window 0 only. Using π for later windows makes the terms neither genuine conditionals nor equal across hypotheses in their treatment of the prior. Also, "the decision is still consistent" names no limit: a world has at most five windows. State the limit (more worlds) or drop the word.

**F4 (low-medium; (b) item 1, last sentence).** "Consistent with §7.1's note that some starts never reach 5% by k = 100" gives no support to the bias mechanism. §7.1's k_look figures come from the bias-free planning formula Φ(−√k Δ/(2√2σ)). Under that formula every start's error tends to 0, and the slow fall reflects small Δ. The relevant evidence is #29's measured look table, which #49 is testing. Reword.

**F5 (low; Kim and Jo).** 0.567, 0.674 and 0.734 are the table's **Total** column, which covers essay sets 7 and 8. They are not "essay set 7" figures. The paper's text gives 0.674 as the average QWK for GPT-4. The scan also omits the fine-grained CJ arm (GPT-4 0.776, above the human 0.734). That does not change "mixed", but it is the strongest pairwise result in that source.

**F6 (low; position bias, my adversarial case).** I looked for a source contradicting "GPT-4 65.0% consistent on swap" and found none. The source itself limits the figure, though. Table 2 is a stress test on two near-identical GPT-3.5 answers; the paper says "this test is challenging because the answers are very similar". Appendix D.1 reports consistency by category, Table 10: writing 42%, stem 44%, humanities 36%, math and coding 86%. By pair separation, Table 11 runs from 67.5% to 98.8%. Readers of 18th-century argument will judge close, humanities-like pairs, where the measured consistency is nearer 36-44%. Add that context to "Known biases".

**F7 (low; CJ planning figures).** Verhavert's "comparisons per performance" is N_CR = 2N_C/N_R, so each comparison is counted for both items. Kinnear et al. note that the recommendations correspond to CPR ≥ 5 for .70 and CPR ≥ 13 for .90 in judgement-count terms. For an LLM-call budget, 10-14 per item means about 5-7 judge calls per item. The "What transfers" table offers these as "planning figures" without the convention. Kinnear et al. also confirm that Verhavert's sessions were all non-adaptive, which supports using them. Their own guidance is ten per representation and an SSR threshold of .8.

**F8 (low; wording on the noisy-frontier sources).**
- KSVK identify the frontier with a *parametric* (lognormal) error family and *unknown* variance. That is not a "known error law" (commit message; body (ii) "unless the error law is known"). Say "without a known error family".
- Hall and Simar's O(σ²) is the bias of a specific estimator, the steepest point of the corrupted density as σ → 0. It is not the second-order delta-method mechanism the Judgment proposes. "Closest published parallel" is hedged, but name the difference.

**F9 (low; record).** The header still says "Worktree … at HEAD 8b77aa7. Nothing here is committed by the owner". That is true of the owner, but the file is now committed at f3fe348. The run folder has no `brief.md`; the brief is `records/runs/20261027-head-batch-2/PLAN.md` §1 (#54). Cite it in the header.

## Questions 4 and 5 of the brief

- **Definitions.** Nothing supplies Obelisk's definitions or assumptions. The partial-frontier idea is labelled "a new drawing definition… as an idea only". σ "known" is cited as the protocol's own declaration.
- **Metadata-only sources.** None carries a load-bearing claim. Every rate, figure or method attributed to a metadata-only work is attributed to an opened source. This covers Kneip-Park-Simar via KSW 2006 and the survey, Cook-Stefanski via Keogh, Söderström via Markovsky, and Thurstone and Bradley-Terry via Cattelan. Pollitt, Neyman-Scott and the prediction-error decomposition are named as not opened.
- **WebFetch extraction.** Keogh and Kinnear were read through WebFetch's extraction prompt, and the scan says so. I verified Kinnear directly but not Keogh.
- **Traceability.** All 14 rows of "What transfers and what does not" trace to a Says, Maps, Judgment or correction-table passage. The "Marginal likelihood" row inherits F1's restriction.

## What I did not check

- Keogh et al., Markovsky and Van Huffel, Ramsay et al., Tierney and Kadane, Shah et al. Theorem 1, Cattelan, Baldin and Reiß, Kneip-Simar-Wilson 2006 (p.9 "linear or conical"), Heckel et al. These are opened by the owner, not re-fetched by me.
- The abstract-only sources: Wang, Shi, Dubois, Panickssery, Qian.
- Venue and year claims (e.g. "ICML 2026").
- Whether the 24 logged queries were run as logged.
- #49's outputs. Per the brief I read only its pre-run predictions.
- The package test suite. There is no package change in this commit.
- One search of my own (arXiv API, "illumination body convex"). It is not exhaustive: other convex-geometry names for conv(K ∪ {p}) may exist.

REVIEW: pass with changes (9 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-prior-art-scan2/review.md

## Recheck (errata commit 7669015)

tracker #54. Recheck of commit `7669015` (owner's errata, committed by the head) against `f3fe348`, for what changed only. The commit touches only this folder: `PRIOR-ART.md`, `sources.json`, and a new `brief.md`. `review.md` is unchanged from `ef58b41`.

**Recheck verdict: pass.** All nine findings are addressed as worded. I checked each against the sources or my own computations; the results are below. Three notes remain, all cosmetic. None needs another round.

**F1.**
- Item 1 is now limited to independent true starts.
- New item 1b covers looks at one shared start. It says three things, all correct:
  - the per-look sum is a composite likelihood, not the joint;
  - the linearised drift is ½ΔᵀΣ_W⁻¹Δ + ½ log(det Σ_W / det Σ_T), credited to the review;
  - the right construction integrates once over the shared start, or pools the noisy starts.
- My simulation figures are quoted exactly and credited to the review.
- #49's predictions (0ee0beb §0) are cited as pre-run, and the scan states that #49's outputs were not read.
- The correction table gains a joint-likelihood row. I checked its integral, ∫π(x0) Πⱼ φ(y0ⱼ − x0) φ(y1ⱼ − F_H(x0)) dx0, and it is right.
- The Monte Carlo row, the Laplace row and the "What transfers" row now carry the shared-start warning.

**F2.**
- Werner's illumination body is added, with Says and Maps kept apart. My checks are credited to the review.
- The scope is stated: one cell, tent only, not the sweep, the sector or the union.
- The blur consequence is stated as a hypothesis. Its caveats are given: projection near the surface and floor (ident PROTOCOL §5.5 item 4), and no fixed sign for the sweep or the sector.
- Sources:
  - Mordhorst and Werner, eq. (1.2) and the volume formula on p.2: re-fetched and confirmed.
  - Publisher record page: resolves (HTTP 200). It confirms DOI 10.4064/sm-110-3-257-269, the abstract (affine surface area as a limit of vol(K^δ) − vol(K)) and the CC-BY licence.
  - Publisher full-text download (`…/download/product/108437`): returned **403, a bot-check page**, to me, with and without a referer. So I could not independently confirm the owner's "definition p.258" reading.
  - That gap does not matter for the claim. The case.edu Werner paper, which the owner logged as not cited, states the definition as a sublevel set of vol(co[x, K]). Mordhorst and Werner use the relative form. Every published form is a sublevel set of x ↦ |conv(K ∪ {x})|, so "the one-cell tent gap's sublevel sets are illumination bodies" holds whichever form p.258 uses.

**F3.**
- Later windows now need H's own push-forward prior, "strictly also conditioned on the earlier records". That is correct.
- "Consistent" is now tied to many independent worlds, with the five-window limit stated.

**F4.** The §7.1 remark is withdrawn, with the right reason.

**F5.** Kim and Jo now cite the Total column across both essay sets. The fine-grained arm (0.776) is added. Both match Table 1.

**F6.** Table 2 is now placed as a near-identical-answers stress test. The added ranges are:
- by category: 36% humanities, 42% writing, 44% stem, 86% math and coding (Table 10);
- by model pair: 67.5% to 98.8% (Table 11, which the paper states is GPT-4 with the default prompt).

The scan honestly says Table 10's judge is not named in the passage read. The new Judgment bullet on close humanities-like pairs is a fair mapping.

**F7.** Re-checked against Kinnear et al.:
- N_CR = 2N_C/N_R.
- Verhavert's thresholds correspond to CPR ≥ 5 (.70) and CPR ≥ 13 (.90).
- Verhavert's meta-analysis used non-adaptive sessions only.
- Their own guidance is "N_CR ≥ 20 (CPR ≥ 10)" for SSR ≥ .8.

All are confirmed verbatim. The call arithmetic (5-7 and 13-19 judge calls per item) is right.

**F8.**
- The Says bullet now separates Hall and Simar (error unspecified, σ → 0, one estimator's O(σ²) bias) from KSVK (lognormal family, unknown variance).
- The Judgment names the mechanism difference.
- Note 2 below covers one residual sentence.

**F9.** The header names f3fe348 and ef58b41. `brief.md` has been added, holding the original brief and the revision message, with tracker #54.

**sources.json.** It now has 76 fetches (+5) and 25 searches (+1). Each new entry is marked `"added": "revision after review ef58b41"`. Four resolve for me: the Werner record page, the case.edu paper, arXiv:1709.02424 and PMC12246014. The fifth, the Werner full-text download, is bot-blocked for me, as noted under F2. Each entry's note matches what I found at the URL.

**Notes (cosmetic; no recheck needed).**
1. The header says the revision "is uncommitted at the time of writing". It is now committed at 7669015, and the header does not name that commit. This is the same kind of staleness F9 fixed.
2. Answer 2(ii) ends "Without a known error family, identification fails." That is broader than either source says. KSVK call the lognormal form crucial "in our context", and Hall and Simar work with an unspecified error by letting σ → 0. The Says bullet states this correctly; the summary sentence could say "KSVK need a known family".
3. The Werner p.258 locator rests on the owner's reading of page images, which I could not fetch (see F2).

**Not rechecked:** anything outside the diff, the owner's page-image reading of Werner p.258, and #49's outputs, which were not read.

REVIEW: pass
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-prior-art-scan2/review.md
