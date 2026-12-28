# Review: scope of the first real-motion test (tracker #43)

```text
tracker: #43   owner: quintus-prime   reviewer: starscream   date: 2026-10-27
reviewed: commit 6de17b71667a599bbc5ce1ccb70fd017bfee4713 on claude/obelisk-head-handover-a8d468
  ("Real-motion test scope (#43, quintus-prime) ..."): SCOPE.md, brief.md, timescale_check.py,
  timescale-output.txt. The run folder was clean against that commit when reviewed; uncommitted
  changes elsewhere in the worktree (theory/, .github/, other run folders) were not used.
verdict: PASS WITH CHANGES (10 findings; F1 and F2 must be fixed before §7 question 4 or the §5.3
  adversary table go to Will or into a protocol)
reviewer files added: review.md, review-probe-adversary.py, review-probe-rategrid.py,
  review-probe-output.txt (scratch probes, not part of the scope; nothing of the owner's was edited)
```

## What I reproduced

- **The pilot, bit for bit.** Rebuilt the #29 sector grid (`build_cache.py 0.005 0.005 1.9 5`, 107 s wall on 5 workers); its git blob is `5ec09901ab51`, as SCOPE says. Package blobs at HEAD: flow `e95d53385ea6`, polar `d218bc27c520`, regions `6fff659ebe70`, as SCOPE says. Reran `timescale_check.py` (26.2 s wall): every line of `timescale-output.txt` is identical except the wall time. The §3.2 table matches the output in every cell.
- **#29 figures cited.** Against `20261025-ident-test-v4/report.json`: timed 1.9% / 0.42% (0.01), 19.8% / 5.6% (0.03); route 19.7% / 9.9% (0.01), 46.0% / 31.1% (0.03), 12.0% at n = 2 (0.01); the wrong speed law at 24.8% with no blur; and the clock arm at 0.03 with four windows 5.86% ("5.9%"). All correct.
- **Rounding blur.** 0.1/√12 = 0.02887, so "about 0.029" is correct arithmetic for the height scale (`h = s/10`, reader PROTOCOL §4). F4 covers what the number does and does not mean.
- **Will's words.** Every quotation of W-030 to W-035 in §0 and §7 matches `theory/APPROVALS.jsonl` at 6de17b7 character for character. That covers "okay agreed", the W-030 scope sentence, W-031's sentence and its recorded reading ("requires a route from real text to positions ... designed"), "Ok" with the head's wording, "go" with the pick, "we can determine later", and "ok" with the pick. The D5 quotation and §13's "at least ten times too coarse" match the reader PROTOCOL v3.4.
- **The equations-alone claim, checked by reasoning and by numbers.** Under an autonomous flow with a positive rate k, the set {P_X(R, k·Δt) : k > 0} is X's route from R. So minimising the window score over k is minimising the squared distance to the route, and with one window the per-cell fitted-rate answer *is* a route answer (E1). With two or more windows one k is shared across the cell's windows, so the relative pace carries information. The claim follows from the equations and is labelled as such. Numerically, free_cell at n = 1 is 20.5% against #29's route arm at 19.7% (0.01).
- **Rate grid (my probe, `review-probe-rategrid.py`).** I suspected that the true rate k = 1 sitting exactly on the grid flattered the fitted-rate arms. It does not, materially. With the truth half a step off the grid, free_cell moves by 0.4 points or less. With a 4× finer grid, on or off the truth, every figure is within 0.6 points of the table. The one exception is free_global under the coarse grid with the truth off-grid: 11.0% against 9.2% at 0.01, n = 1. The table is robust; a protocol should use the fine grid.

## Findings, ranked

### F1 (major). The shared-rate figures (9% and 4%) hold only if every writer moves at the same pace, and the pilot assumed that silently. Question 4 offers it to Will as the cheapest option on that basis.

The pilot generated every cell at the same true rate (1) and then fitted one rate per batch of 60 cells. §3.2 says "on real data, with one shared fitted rate, the same bar buys about 9% from one window and about 4% from five". Question 4 offers this as the cheapest option and gives those numbers. I reran the pilot with each cell's true pace drawn log-uniformly between half and double (`review-probe-adversary.py hetero`, same seeds, keys and grid). At blur 0.01 the shared-rate arm then errs **29.8%** from one window and **20.3%** from five. That is worse than letting each writer have his own pace (20.9% / 8.5%) and worse than #29's route alone (19.7% / 9.9%). At 0.03 the shared-rate arm errs 41.5% and 27.6%.

So the cheapest option has its stated benefit only under an assumption that nothing in the corpus supports, and it is the worst option if the assumption fails by a factor of two. The figures also carry #29's design: its starts, its equal spacing (Δt = 0.25 law units, so a known amount of motion per window), and a 60-cell batch, against "tens" of real cells and about 10 in the small test. None of these is stated beside the 9%.

**Required.**
- Reword §3.2 and question 4: "in our simulation, at #29's starts and spacing, if every writer moves at the same pace".
- Add a mixed-pace arm and a batch-size arm to the pilot, or drop the numbers from question 4.
- Tell Will in plain words that the shared pace is a bet, and what losing it costs.

### F2 (major). With a fitted rate, the rule-fit check does not catch stands that do not move, so adversary 2 in §5.3 is not caught. A reader that sees no motion gets a drawing anyway.

§3.4 and adversary 2 say that "stands off the surface that do not move contradict every drawing, giving NO RESULT (rule)". I fed the pilot's decision rule six identical looks at each D start, with only the blur added (`review-probe-adversary.py stationary`). Both fitted rates went to the grid's floor (k* = 1/64 in almost every batch). The best misfit stayed within the blur: the median misfit divided by 6σ²n was 0.60–0.91 and the 95th percentile 1.71–2.22. On real motion under the true drawing the same ratio is 0.29–0.81 and 1.54–1.64. No threshold on misfit separates the two. Every arm then returns a drawing, chosen by which drawing moves least in a sliver of time from that start:

- per-cell rate, five windows, blur 0.01: tent 678 / sector 678 / sweep 84;
- shared rate, five windows, blur 0.03: sector 615 / sweep 573 / tent 252;
- known rate, any blur: never the sweep (0–3 of 1,440).

This is the adversarial case the brief asked for: a reason unrelated to the drawing that still yields "favoured". It is also realistic. A reader whose placements come in tenths returns the same numbers for any stand that moves less than a step between essays, and at the hundredth bar that is most of them.

**Required.**
- Add a motion-present precondition, frozen before S4: displacement across a cell's looks beyond the measured blur by a stated margin, and a fitted rate not at the grid's lower edge. Otherwise the outcome is NO RESULT (no motion).
- Add the stationary reader and the coarse, unchanging reader to the adversary table with the outcome measured here.
- Correct adversary 2's "caught by".

### F3 (medium). The matched twin cannot be "at the real design" before the looks are read, because the design depends on the unknown rate.

§3.3 and S3 run the twin "at the real design ... their real date gaps under the clock rule ... before any decision on the real looks". How much a cell moves in a real gap, in law units, is exactly the unknown rate of §3.2, and it is estimated only from the S4 looks. The twin's per-pair error therefore depends on a number not available at S3.

**Required.** Freeze the twin over a declared range of rates, including mixed paces (F1), with the decision rule applied as it will be applied to the real data, fitted rate included. Report the twin's error across that range, not at a single design.

Related, for the lead: W-035's recorded reason ("since one cell already decides the drawing at a hundredth of blur") rests on the known-clock figure. The ruling stands, but the premise Will was shown is weaker under an unknown rate. Question 4 covers part of this; the lead may want to say so plainly when it is put.

### F4 (medium). Rounding to tenths is not blur in the sense the scope measures, and averaging reads does not remove it.

§2.3 defines blur as how much the placement of the same look scatters on re-reading. A deterministic reader that rounds to tenths scatters by zero on re-reading. So none of the five rows of §2.4 measures its 0.029; only the second reader's disagreement might show part of it.

Three related problems:
- **Averaging.** §2.2's "so many independent reads per look that averaging closes the gap" holds only if the reader's jitter dithers across step boundaries. That has to be shown, not assumed.
- **Correlated error.** Rounding error is shared by successive looks of a slowly moving cell, against #29's independent noise at every record. This is the F2 failure mode.
- **Scales.** "Per coordinate" is right for height only. Departure (0–4) has no stated distance per step, and the direction items are not in cone units, so the 0.029 does not carry to them.

**Required.**
- Add a quantisation row to §2.4: the step size in cone units after the declared conversion, and whether reads dither.
- Restrict the 0.029 claim to height.
- State that a reader with a fine scale is the route, unless dithering is demonstrated.

### F5 (medium). The pilot is a stand-in for the protocol's rule, in four named ways. Only one of them affects its numbers, and that one only slightly.

1. **Ties.** `argmin3` breaks exact ties toward the first drawing, and `lik.DRAWINGS = ("tent", "sector", "sweep")`, so ties go to the **tent**. #29 §5.4 breaks ties at random with a seeded draw. I counted 0 ties in every arm of the pilot, so the table is unaffected. On real data, any stand projected onto the surface (`lik.onto_domain` → landed) makes the three predictions identical and votes tent. §1.1 expects most defenders' stands to be there.
2. **The clock prediction.** The script interpolates linearly along one integration to t = 8, rather than taking #29's clipped last step. P4 holds on matched seeds: #29's clock arm on seeds 0–59 (`per_start_D_clock_n1`) is 2.15% at 0.01 and 19.4% at 0.03, against the pilot's 2.2% and 17.8%. SCOPE compares with the all-seed 1.9% and 19.8%; the seed-matched figures are the right comparison.
3. **The route arm.** free_cell at n = 1 is the distance to 45 points on the route, not #29's polyline with the v4 receding rule. The grid probe shows this matters little.
4. **The comparison column.** The "#29 route only" column is a different sample (seeds 0–199, other keys, 204 random-broken ties at 0.03, n = 1). Question 4's "about 8 against 10" ("speed then adds almost nothing") is a cross-sample comparison. It should be computed on the same draws, or stated as cross-sample.

The unexplained 42.4% against 46.0% at 0.03 is labelled a conjecture, which is acceptable; the different sample and the ties are further candidate causes.

### F6 (medium). Pooling cells near the surface or the floor pulls the decision away from the tent for reasons unrelated to the drawing.

#29's §5.5 item 4 and its null control show that on landed and floor windows the plug-in rule leans to the sector and the sweep. On non-tied landed windows the route arm chose the tent 0 times out of 461. §1.1 says these cells "carry no information". Section 5.2 even predicts "near chance" for them. But nothing excludes them from the summed decision. A real pool dominated by accurate defenders' descriptions (near the surface) therefore adds a systematic lean against the tent, set by how many such essays exist and how long they are, not by the drawing. The twin would show it only if its per-truth confusion is reported and read that way.

**Required.** A frozen rule, before S4, that removes landed and floor windows (or cells below a stated departure) from the decision, with the count reported. Also a declared tie rule matching #29's (F5.1).

### F7 (low). The prediction record points to a section that does not exist, and the ordering cannot be checked.

The script's docstring says the predictions were "written before running (SCOPE.md section 5.0)". SCOPE.md has no §5.0. The script and its output arrived in one commit, so git cannot show the order. File times (script 11:25, output 11:27) are consistent with predictions written first but do not establish it. The misses are reported honestly: P1 low at 0.03, and P2 at 0.01 just above its "most likely 2–8%", though inside its stated outer range.

**Required.**
- Fix the reference.
- Describe the predictions as "in the script's docstring, committed with the output; order not independently recorded".

### F8 (low). The worked examples' sources are not recorded.

§1.2 cites "Founding Reader tools" but saves no tool output. The paragraph IDs and the five quotations ("a proper one", "one of the most objectionable parts of the constitution", "there ought to be an increase of the numbers of representatives", and the f31-p010 and b7-p006 descriptions) are in no committed file, and neither are the "Second installment" headings, the newspapers or the authorship notes. I have no Founding Reader access and could not check them.

Eight dates are independently corroborated by #44's `probe-sources-20261027.json`, at the same source version: Brutus V (1787-12-13), VI (12-27), VII (1788-01-03), XIV (02-28), XV (03-20); Federalist 33 (01-02) and 36 (01-08); Federal Farmer X (01-07). The rest (Brutus XI–XIII, Federalist 30, 31, 34, 35, Federal Farmer II, III, VII–IX) are not.

The arithmetic is internally consistent:
- Brutus's gaps of 7, 14, 7 and 21 days hold (1788 is a leap year).
- Hamilton's six essays have five distinct dates, so five looks and four windows.
- Federal Farmer III to VII is 82 days, about twelve weeks.
- Nothing is called verified beyond "dates and attributions from the Founding Reader tools; nothing here was read or placed".

The look counts also assume topic membership that the reader protocol's §3 rule was not run to establish. Its candidate documents come only from provision connections and the curated debates, and its own spot check names Federal Farmer IX–X, not II, III, VII or VIII, for T5.

**Required.** A sources file with hashes, as #44's errata required, or the examples marked "unrecorded".

### F9 (low). Plain words in §7 are mostly good, with three slips.

**What passes.** No labels appear (no W-, D-, T- or # numbers in §7), the cheapest option comes first in every question, and nothing is presented as Will's decision that is not. Question 7 correctly leaves "decide" to Will.

The slips:
- **"Look" changes meaning.** Question 4 says "one look at one cell" and "five looks in a row" to mean one window and five windows. §1.1 defines a look as one dated essay, and question 6 asks Will exactly which is meant. Question 4 should say "from two dated essays" and "from six dated essays in a row", so it does not settle question 6 in advance. §2.5 states the relaxed bar as "five windows" before it raises the ambiguity.
- **"Your blur bar"** is agent shorthand. Per the plain-words rule, refer to the ruling by its words: "positions known to a hundredth of the cone's height".
- **Question 4's cheapest option** needs F1's caveat in plain words.

### F10 (low). Smaller accuracy points.

- §4's "within about 30 degrees ... under all three drawings; #30" overstates W-035's record: about 30 degrees under the sector, about 25 under the tent and the sweep, at the one start tried.
- §1.1's "until it reaches the cone's surface, where it stops" omits the slide along the floor (#29 §16).
- E2 and §3.4 say the route answer is "unchanged" by the speed rule. That is exact for the true routes, but #29 measured route against route_dep decision agreement of only 97.5% at 0.05 and 91.9% at 0.1 (integrator step error). Say "unchanged in exact arithmetic".
- §6 budget:
  - The small test's formula gives 3,360 reads plus the writes, not "about 3,400 in all".
  - With p paraphrase reads per paragraph from independent paraphrases, the writes are C·L·m·p, not C·L·m.
  - The blur-study range omits the writes.
  - The "25 s" pilot figure excludes the sector-grid build (about 107 s here) and interpreter start. Resource accounting should include start-up.
- The per-look combination is "proposed: the median", but σ_look² uses a mean's /m. A median's variance is about π/2 times larger for Gaussian scatter.

## Checks asked for in the brief, in short

1. **Unknown clock rate.**
   - Reproduced exactly.
   - The predictions sit in the docstring, but their order is not recorded (F7). The misses were P1 at 0.03 and P2 at 0.01, both disclosed.
   - The rule is a stand-in for #29's in named ways (F5). P4 holds on matched seeds.
   - "Per-cell fitted rate carries only the route in one window" follows from the equations, and the numbers agree.
   - The shared-rate figures rest on an unstated common pace (F1).
2. **Rounding blur 0.029.** Correct for height. The framing has gaps (F4).
3. **Worked examples.** Internally consistent. 8 dates corroborated by #44's sources, the rest unrecorded, and nothing over-claimed (F8).
4. **Conclusion forms.** §3.3 never says "the tent is right". It lists that and three other forms as unreachable, keeps W-030's scope ("ours, not a claim about real writers") and leaves the decision to Will. Pass.
5. **Questions for Will.** Plain, cheapest first, nothing presented as ruled that is not, with three slips (F9). Question 4 must not go to Will until F1 is fixed.
6. **Adversarial case.** A reader that sees no motion yields a "favoured" drawing under a fitted rate (F2). Surface-heavy pools lean against the tent (F6). Ties go to the tent in the pilot's code (F5.1).

## What I did not check

- The Founding Reader text: dates beyond the eight corroborated, the quotations, paragraph IDs, newspapers and authorship notes. I have no access.
- The identifiability scope (`20261024-identifiability-scope/SCOPE.md`), beyond what SCOPE.md quotes through APPROVALS.
- #30's pair figures beyond W-035's record.
- The reader protocol beyond §3, §4, D5, D7 and §13.
- The tracker itself: I have no tracker access, and the lead records the status.
- Whether the mixed-pace range I chose (½× to 2×) is realistic. It is an adversarial probe, not an estimate.
- Any Lean: the commit touches none.
- `python -m pytest package/tests`: the commit touches no package file.

REVIEW: pass with changes (10 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope/review.md

---

## Recheck (2026-10-27): errata commit 45138cabe75c (tracker #43)

```text
reviewed: commit 45138cabe75c4abfdfc29d7ca06c274ea506c610 ("review findings 1-10 applied"): SCOPE.md,
  timescale_check_v2.py, predictions-v2.md, timescale-v2-output.txt, the docstring fix in
  timescale_check.py. Run folder clean against that commit.
verdict: PASS WITH CHANGES (3 new findings, R1-R3). F1-F10 are closed.
reviewer files added: review-probe-drift.py, review-probe-drift-output.txt
```

### What I reproduced

- **The v2 pilot, bit for bit.**
  - Reran `timescale_check_v2.py` on the same grid (blob 5ec09901ab51). All 116 lines of `timescale-v2-output.txt` are identical except the wall time.
  - That includes the mixed-pace table (29.8% / 20.3% shared rate, 20.9% / 8.5% per writer, 20.7% / 10.1% route at 0.01; the 0.03 row and the batch-of-10 figures in brackets).
  - It also includes the stationary probe under M: **0 of 24 batches of 60 and 0 of 144 batches of 10** named a drawing, with 0.2–1.0% of cells passing M.
  - Every figure in §3.2's two tables and in §4's "Measured in v2" matches the output.
- **The predictions hash.** `shasum -a 256 predictions-v2.md` = e99f291f688e54012b195050c4863df7976195b09b47f51fabde65aee1a25692, the value the run prints on its first line and the one SCOPE quotes. The file was committed in the same commit as the output, so its order is not independently recorded. SCOPE says exactly this, and §5.2 and S0 now require an earlier commit for predictions.
- **The predictions.** Q1–Q8 against the output:
  - Q2 at five windows: 3.7%, just below its 4–7%, as reported.
  - Q6: the sector passes 437 of 475 cells (92%) at 0.03 with five windows; the tent is lowest at one window (207 of 475). Both as reported.
  - Q7: within 1.5 points at 0.01 (route 20.9 → 19.5, free_cell 20.5 → 19.2).
- **Budget arithmetic.** 18–180 paragraphs give 288–2,880 calls; the small test gives 3,840. Correct.

### Check M as defined

The definition matches the brief:
- first-to-last displacement |R_last − R_first|²/(2σ²) > 11.345, the 99% point of chi-square with 3 degrees of freedom, which is the right null for the difference of two independent isotropic Gaussian records;
- σ_look at its upper bound on real data;
- k_min = 4 of 60 and 2 of 10. I recomputed both from the binomial tail.

**Can a reader that rounds to tenths pass M spuriously? Not from rounding alone.**
- A deterministic rounder gives a stationary stand identical scores, so the displacement is 0 and M fails.
- With σ_quant ≈ 0.029 in σ_look (undivided, as §2.4 now says), the threshold is 4.76 × 0.029 ≈ 0.14 in height. A one-step flip (0.1) fails, and such a reader fails the bar before M is reached.

Rounding's real effects on M run the other way:
- real motion of less than a step reads as none, a false NO RESULT, which is the safe direction;
- motion that crosses step boundaries is exaggerated by up to a step.

A spurious pass needs a systematic shift between the first and last essays that is not blur. That is R1.

### R1 (medium-high). A straight-line drift that is not the rule's motion passes M and the misfit check, and its direction alone picks the drawing.

My adversarial try against M (`review-probe-drift.py`). Each look moves the stand a fixed step inward and/or downward in a straight line from the D starts, with blur added. This models two things:
- a reader that drifts with the date it guesses (adversary 1);
- a change in the mix of clauses between a writer's essays (Example A).

At blur 0.01 with five windows, **every cell passes M** and every batch names a drawing. The per-cell-rate misfit of the straight drift is nearly indistinguishable from true rule motion: medians 0.88–0.99 against 0.80, and only 30–51 of 480 cells above true motion's 95th percentile, against 24 expected. The drawing named is set by the drift's direction:

| drift per look (axis distance, height) | per-cell rate | shared rate | route |
|---|---|---|---|
| (−0.02, −0.02), diagonal | tent 888 / sector 462 / sweep 90 | **tent 1251** / 138 / 51 | tent 774 / 504 / 162 |
| (−0.03, −0.01), mostly inward | **sector 1440 of 1440** | sector 804, tent 636 | sector 1431 |
| (−0.01, −0.03), mostly downward | **sweep 1404 of 1440** | sweep 783, tent 657 | sweep 1386 |

So the decision largely reads the *ratio of inward to downward travel*. Anything that tilts that ratio sets the answer, whatever the drawing:
- a reader's date-linked drift in height or departure;
- a clause-mix shift;
- the declared conversion between height and departure units (question 5).

With the diagonal drift it favours the tent, the drawing Will leans toward, and that makes it the case most likely to pass unnoticed.

The scope's listed guards do not catch this:
- **The shuffled-date control (adversary 1)** collapses the margin for genuine ordered motion too, so it cannot tell a date-drifting reader from a moving stand.
- **The twin** simulates only rule motion.
- **Rule fit** passes, as measured above.

**Required.**
- Add the straight-drift case to §5.3 as tested and **not caught** by M or rule fit.
- Replace or supplement the shuffled-date control with one that discriminates. Candidates:
  - a non-rule-motion arm in the twin (straight drifts over a frozen range of directions), with the conclusion required to beat what those drifts produce for each pair;
  - two-reader agreement on each cell's direction of travel (inward against downward);
  - fixed clause composition per look.
- State in §2.3 and question 5 that the height-to-departure conversion directly sets the direction of travel the decision reads. The alternative-conversions check is therefore a primary guard, not a robustness extra.

### R2 (low). Stale status lines and overstated replication.

- **Stale wording.** The header and "Errata applied" say "applied in the worktree, uncommitted". They are committed at 45138ca.
- **"0 of 24 batches" is not 24 independent tests.** The stationary worlds are identical across the three nominal truths, with shared noise. So it is 8 independent batches of 60 (48 of 10), and 3 / 1 / 5 passing cells repeat across truths. The result stands; the count should say so.

### R3 (low). Check M itself is untested at the conservative σ it will use on real data.

v2 applies M at the true σ. On real data M uses σ_look's upper bound, which raises the threshold and removes more slow cells. §4 already notes that M's pass rate depends on the drawing in force (at 0.03, one window: tent 207, sector 238, sweep 440 of 475). A conservative σ amplifies that selection. The twin must use the same upper-bound σ, not the true one, and §3.3 or S5 should say so.

### F3–F10 against the original findings

| finding | status |
|---|---|
| F1 | closed. Mixed-pace and batch-10 arms reproduced. Question 4 now puts each writer's own pace first as the cheapest workable option, with the shared pace as a stated bet |
| F2 | closed for the no-motion reader (M, E6, rows 2a and 2b; reproduced). R1 is a different reader that M does not stop |
| F3 | closed. The twin runs after reading, over a frozen range of paces including mixed, with the fitted-rate rule and W and M as in S6. See R3 |
| F4 | closed. The 0.029 is restricted to height, a quantisation row is added, σ_quant enters undivided, and averaging needs dithering |
| F5 | closed. Seeded random ties, the same-draw route arm (most of the old 42.4 against 46.0 gap was cross-sample: same-draw 43.1%), P4 on matched seeds, and the stand-ins named |
| F6 | closed as far as it can be on these starts. W is defined and adversary 10 added. W rarely fired, which is stated honestly as "argued, not measured" |
| F7 | closed. Pointer fixed, order stated as unverifiable, and future predictions to be committed earlier |
| F8 | closed. The eight corroborated dates are listed, everything else marked unrecorded or unverified, topic membership noted unchecked, and question 2 no longer quotes |
| F9 | closed. Question 4 defines "window" and quotes Will's words, and §2.5 leaves "five looks" open |
| F10 | closed. 30 and 25 degrees, the floor slide, "exact arithmetic" with 97.5% and 91.9%, the budget, the grid build time, and the mean with the π/2 note |

Nothing is presented as adopted or as Will's decision. The conclusion forms are unchanged and still exclude "the tent is right".

### Not checked in the recheck

- Founding Reader text (no access).
- W on a surface-rich pool (the scope itself says it is argued, not measured).
- My drift probe at other magnitudes, at three hundredths with conservative σ, or with mixed paces.
- Any Lean or package tests (none touched).

REVIEW: pass with changes (3 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope/review.md

---

## Final recheck (2026-10-27): commit 8289f6120456 with predictions at 2fedc47 (tracker #43)

```text
reviewed: 2fedc47 (predictions-v3.md, timescale_check_v3.py) and 8289f61 ("recheck R1-R3 applied":
  SCOPE.md, timescale-v3-output.txt). Run-folder inputs unchanged from 2fedc47 to HEAD.
verdict: PASS WITH CHANGES (3 findings, S1-S3). R1-R3 are closed as worded. S1 must be applied
  before §5.3 or §7 question 5 goes to Will or into a protocol.
reviewer files added: review-probe-drift-v3.py, review-probe-drift-v3-output.txt
```

### What I reproduced

- **The pre-commit order, from git.**
  - 2fedc47 adds `predictions-v3.md` and `timescale_check_v3.py` and no output. It is an ancestor of 8289f61, which adds `timescale-v3-output.txt`.
  - The committed output's first line prints HEAD 2fedc47 and "predictions last committed: 2fedc47 … 12:07:22". So the run happened with HEAD at the predictions commit.
  - The predictions hash prints 6cc5b60b…3568 in both the committed run and mine.
  - The script, the predictions, v2 and v1 are byte-identical from 2fedc47 to HEAD.
  - This is the first pilot in this folder whose predictions are provably earlier than its run.
- **The v3 pilot.**
  - Reran from a clean working directory: 113 lines, identical to the committed output except the wall time and the HEAD shown on the first line (mine was run later).
  - That includes "0/24" batches with a result in all 24 drift settings and all 8 stationary settings, i.e. 0 of 8 independent batches each.
  - It also includes the tent's G1 pass at a hundredth with five windows at ×1.0, **321/480** (sector 320, sweep 476), with 8.8% per-cell error among decided cells.
  - Also: ×1.25 197/265/473; mixed paces 314/326/474 with 7.6% per-cell and 22.9% shared-rate error; three hundredths 34/99/409 with 20/24 batches (9/24 at ×1.25); three looks 2/65/410; drift G1 0.2–1.5% at ×1.0 and 0 at ×1.25.
  - V1–V8 are reported correctly, including the two misses (V4 at 41.0%, V6 at 0.4%) and V3's unmet reason.
- **Run hygiene, a note for whoever reruns.** My first rerun hung: its pool workers died and respawned endlessly. The shared scratch directory I had started it from now contains another session's `re.py`, and spawned workers put the working directory first on their path, so it shadowed the standard library. The rerun from an empty directory is the one reported. The owner's scripts are not at fault, but the reproduce block should say "run from a clean directory".

### The guard as defined

G1 asks that the path is not a straight line at constant speed: a least-squares fit R_i = a + b·t_i, with SSE_L/σ² compared against chi-square with 3(n+1) − 6 degrees of freedom at 99%. G2 asks that the rule's per-cell-rate misfit, per its blur expectation, is below the line's.

Both match the script, with one note. The script uses the look index as t_i; SCOPE says the looks' dates. They agree in the pilot's even spacing, and on real dates SCOPE's version is the right one.

Against my original drift probe G does what the scope says: a straight line at constant speed is rejected about 1% of the time, as designed.

### S1 (medium-high). G does not reject a straight drift that slows. Its direction still picks the drawing.

My new adversarial try (`review-probe-drift-v3.py`, run from a clean directory) used five shapes, each from the D starts with blur added and identical under the three nominal truths:
- three straight paths that slow (step × 0.6 each look; diagonal, mostly inward, mostly downward);
- a two-segment line (three steps mostly inward, then two mostly downward);
- a steady bend from mostly inward to mostly downward.

At a hundredth with five windows and the true σ:

| drift | cells passing M+G1+G2 | batches naming a drawing | per-cell-rate decisions (tent/sector/sweep) |
|---|---|---|---|
| straight, slowing, diagonal | 243/480 | 24/24 (8 of 8) | 18 / 471 / 240 |
| straight, slowing, mostly inward | 249/480 | 24/24 | **0 / 747 / 0** |
| straight, slowing, mostly downward | 235/480 | 24/24 | **0 / 0 / 705** |
| two-segment line | 87/480 | 24/24 | 48 / 210 / 3 |
| steady bend | 54/480 | 24/24 | 72 / 90 / 0 |

At ×1.25 the slowing straight drifts still name drawings in 18, 18 and 21 of 24 batches (about 37 cells each, same direction-set answers). The two-segment line and the bend fall to 0/24. At three hundredths, or with three looks, every shape gives 0/24.

**What follows.**
- A straight path in space that slows passes G1, because G1 tests "straight *at constant speed*", and slowing is not constant speed.
- It passes G2 because the rule slows too.
- Half of such cells pass, about the tent's own true-motion pass rate, and the answer is again set by the direction of travel: inward gives the sector, downward the sweep.

This is the R1 failure with one more property added. It is not the "curves and slows like the rule" case that §3.4 and row 12 concede, because the path does not curve. A reader whose date-linked drift saturates, or a clause mix that shifts most at first, gives exactly this. So the commit message's "rejects all straight drifts" and §3.4's "it asks whether the path bends or changes speed" overstate G: a change of speed alone is counted as rule-like evidence.

**Required.**
- Either add a speed-free straightness test (residual about a straight line in space, ignoring time), requiring the path to *bend* beyond the blur, and measure its cost to the tent, whose paths are nearly straight (the planning median of SSE_L/σ² over three looks was 0.2).
- Or move "a straight drift that slows" into row 12's not-catchable-by-geometry class, with the same non-geometric guards, and correct row 11, §3.4, the summary and the commit wording to "rejects straight drifts at constant speed".
- Either way, state that the two-segment line and the steady bend pass at the true σ (24/24 batches) and are stopped only by the ×1.25 σ. That is a margin of one blur assumption, not a guard.

### S2 (low). Row 12's named guards leave one gap open.

The guards are: two readers agree on direction, a fixed clause mix, the conversion declared and varied, and blind reads. They are the right family. "Two readers agreeing beyond chance" catches a drift specific to one reader. It does not catch a drift both share, for example two language models that both infer an essay's period from its content and score it alike. Blind reads do not remove content cues to the date.

**Required.** Say so in row 12, and name what would catch a shared drift: a reader that is not a language model (for example the frozen lexical control), or looks whose dates cannot be inferred from content. Otherwise list it as open.

### S3 (low). Bookkeeping.

- **Stale wording, again.** SCOPE's header ("Version 3 … applied in the worktree, not yet committed") and the "Recheck errata (R1–R3), applied in the worktree, not yet committed" heading are stale: both are committed at 8289f61.
- **Files from another tracker issue.** 8289f61 also carries `records/runs/20261022-ratification-reader/review-v2.md` and `review-v34-quote-adversary.py`, which belong to #5/#44, under a #43-only message. The lead should note it on #5.
- **The reproduce block** should run from an empty directory, as noted above.

### R1–R3 against the recheck

| finding | status |
|---|---|
| R1 | closed as worded. My straight constant-speed drifts give 0 of 8 independent batches in every setting, reproduced. Row 1's shuffled-date control is withdrawn. The conversion is made a primary guard, committed before reading, with NO RESULT (conversion). The cost of G to the tent is stated plainly in §4 and in question 5 (the errata list says question 6). The straight-but-slowing case is new (S1) |
| R2 | closed (8 independent batches; wording fixed for v2). See S3 for the new stale lines |
| R3 | closed. The upper-bound σ is used in M, G and the twin (§3.3, S4, S5) and measured at ×1.25 |

§3.3's conclusion form still excludes "the tent is right" and names the conversion. Nothing is presented as Will's decision. Question 5's new paragraph is in plain words, with no labels.

### Not checked in the final recheck

- Founding Reader text.
- A speed-free straightness test's cost to the tent: proposed, not measured.
- Drift magnitudes or slowing factors other than the one tried (step × 0.6, first step about 0.06).
- Uneven real date gaps in G1.
- Check W on a surface-rich pool.
- Lean and package tests (none touched).

REVIEW: pass with changes (3 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope/review.md

---

## Last recheck (2026-10-27): commit c1eb638 with predictions at ba26345 (tracker #43)

```text
reviewed: ba26345 (predictions-v4.md, timescale_check_v4.py) and c1eb638 ("final recheck S1-S3
  applied": SCOPE.md, timescale-v4-output.txt). v4 inputs byte-identical from ba26345 to HEAD.
verdict: PASS WITH CHANGES (2 findings, T1-T2, both wording only; no rerun needed). S1-S3 closed.
```

### What I reproduced

- **The pre-commit order.**
  - ba26345 adds only `predictions-v4.md` and `timescale_check_v4.py`. It is an ancestor of c1eb638, which adds `timescale-v4-output.txt`.
  - The committed output's first line prints HEAD ba26345, "predictions last committed: ba26345 … 12:43:43", and an empty working directory.
  - The predictions hash prints dda90cd6…493a in both the committed run and mine.
  - The choice rule between (a) and (b) is written in the predictions file, so it was fixed before the run.
- **The v4 run.** Reran `timescale_check_v4.py` from a newly made empty directory (0 entries before the run). All 384 lines are identical to the committed output except the wall time and the HEAD shown on the first line. The figures the scope cites hold, at a hundredth, five windows, true σ:
  - **Candidate (a), the bend test.**
    - Tent 4, sector 5 and sweep 107 of 480 cells pass all checks; the batches naming a drawing are 0/0/8 of 8. So under (a) only the sweep could ever be named.
    - The three slowing drifts are stopped: 0 of 8 batches, with 3, 2 and 5 cells.
    - The two-segment line keeps 78 and the bend 49 cells, each with 8/8 batches. W4 missed, as reported.
    - Across all 56 drift and stationary settings, 0 of 8 batches named a drawing.
  - **Candidate (b), no new test.** This reproduces v3 and my probe exactly:
    - true motion: tent 320 (197 at ×1.25), sector 320, sweep 474, with 8/8/8 batches;
    - slowing drifts: 243, 249 and 235 cells with 8/8 batches, and 6, 6 and 7 of 8 at ×1.25;
    - two-segment line 87, bend 54.
  - **The choice rule applied as written.** Condition (1) held. Condition (2) failed (4 < 144 tent cells). So (b) was chosen.
- **Reproduce note.** The run instructions now make an empty directory and `cd` into it before any command, and say why. The script docstring repeats it. Closed.
- **Row 12 and §3.4 on a drift shared by two language-model readers.** Both state it directly:
  - two models that infer an essay's period from its content would drift alike and agree;
  - blind reads hide the date but not the content cues to it;
  - a reader that is not a language model (the frozen lexical control, or a person), or looks whose dates cannot be inferred from content, could catch it;
  - neither is designed, so it is **open**.

  Closed.

### T1 (low). Three sentences still claim more for the guard than "stationary looks and straight drifts at constant speed".

Everything else now says only that, including §3.4 and §3.3's form, row 11 ("yes, for drifts at constant speed only … a straight drift that slows is not caught"), row 12, E7, question 5's paragraph and the summary. Three places remain:
- **§4, the heading of check G (line 294):** "G (the rule's motion, not a straight-line drift …)". Should read "not a straight drift at constant speed".
- **§4, NO RESULT (not the rule's motion) (line 352):** "the looks are no more than a straight drift". Should read "a straight drift at constant speed".
- **§5.3, row 1 (line 390):** "check G if the drift is straight (row 11)". Should read "if the drift is straight and at constant speed (row 11); a slowing drift is row 12".

### T2 (low). Stale counts and one cross-reference.

- **The header:**
  - says "Three pilots were run"; there are four (v1–v4);
  - says Version 4 is "in the worktree and not committed by the owner". That is true of the owner, but the lead committed it at c1eb638, and the header names the lead's commits for Versions 2 and 3.
- **The S1 errata line** says the corrected sentence is in "question 6". The paragraph about the guard is in question 5 (line 468). Question 6 is about "a hundredth" and "five looks".

### Status of S1–S3

| finding | status |
|---|---|
| S1 | closed. Pilot v4 measured the bend test against no new test, under a choice rule committed before the run. It chose (b), and "a straight drift that slows" moved into row 12's class with its numbers. The two-segment line and the bend are stated to pass at the true σ and to be stopped only by the ×1.25 margin. The cost of the bend test to the tent (4 of 480) is stated as the reason. Residual wording in T1 |
| S2 | closed (row 12, §3.4, open gap named) |
| S3 | closed (stale wording, the reproduce note, G1's index against dates). New stale lines in T2 |

Nothing is presented as adopted or as Will's decision. §3.3's conclusion form still excludes "the tent is right". The one structural cost the pilots expose is now in plain words in question 5: under the tent, stands are dropped more often, so "no result" is likelier when the tent is in force.

### Not checked in the last recheck

- Founding Reader text.
- Any drift shape beyond those already probed.
- Check W on a surface-rich pool.
- Lean and package tests (none touched).

REVIEW: pass with changes (2 findings)
/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope/review.md
