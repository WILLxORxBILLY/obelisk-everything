# Review: rule floor (tracker #49)

```text
reviewer: starscream          owner: ratchet          tracker: #49
reviewed: predictions and script at 0ee0beb; results at 00f58d6 (run folder unchanged in git from 00f58d6 to the HEAD at review time)
inputs used: work/scores.json.gz (uncommitted, sha256 f81a9f7f... as posthoc-output prints);
  records/runs/20261027-ident-test-v5/work/sector_cache.json (git hash-object 5ec09901ab5199ccddd8946c2c515a40c839dfb9, checked)
reproductions: run with /usr/bin/python3 -I from an empty scratch directory, at most 4 workers, importing the committed rule_floor.py
  (scripts: <scratchpad>/rv49/repro_A.py, repro_B.py, adv_B.py, cluster.py; not committed)
probe files (copied into this folder after the review, at the lead's request; written during the review and not committed in advance; outputs captured by an unchanged rerun with the same results):
  review-probe-repro_A.py, review-probe-repro_B.py, review-probe-adv_B.py, review-probe-cluster.py, each with a matching review-probe-<name>-output.txt
```

## Verdict

**Pass with changes (8 findings).** The run is what it says it is. Commit order holds, the generation path and the plug-in rule reproduce bit for bit, the k = 1 figure and design B reproduce exactly, the rules are implemented as predictions.md defines them, and the missed predictions are listed honestly. The changes are about wording and scope. The design B conclusion ("ten stands with one look each is enough") holds only for start mixes like the default one and only for independent blur. RESULTS states neither condition, and it frames this for "a reader". The headline "pooling removes the floor" is measured clearly at blur 0.05 and 0.1. At 0.03 the measurement is weak, and the pooled rules flatten from 32 to 100 looks there. The inference also treats the three truths of a draw as independent although they share the same noise.

## What I reproduced

- **Predictions before the run.** 0ee0beb (14:46:35) holds predictions.md, rule_floor.py, plan.json and brief.md. `git show 0ee0beb:.../predictions.md | shasum -a 256` gives 9fa75ad23fea…, and the committed script's blob is 88d9c1a9…. run-output.txt prints HEAD 0ee0beb, the same sha256 and the same blob at 14:46:49, and results.json records the same three values. The #49 commits touch only this run folder. Nothing in records/runs/20261025-ident-test-v4 or 20261027-ident-test-v5 changed.
- **Generation path and plug-in rule against #29's v5 records.** I went beyond the two-world spot check and covered all 19 informative G starts at blur 0.03. I regenerated the truths with `rf.gen_G` and the noisy looks with #29's own keys (`ident27-look|G|g|0.03|j`, 800 looks). I then scored them with `rf.pred_jac`'s prediction and compared against the per-look scores stored in `ident-test-v5/out/look-G-*-0.03.json.gz`: **45,600 of 45,600 equal bit for bit.**
- **Plug-in at one look, blur 0.03.** From v5's stored scores I get 14,430 of 45,600 = **31.64%**, which is #29's 31.6% (555 exact ties broken by first index, so it may differ from #29's seeded tie-break by a few). Rerunning `task_A` on this run's keys reproduces all 7,600 rows of scores.json.gz bit for bit (plug and lin), with 7,231 of 22,800 = **31.71%**, as in RESULTS. The run's 31.7% is a fresh draw on new keys that agrees with #29 statistically. It is not a replay. RESULTS says so ("on its own keys").
- **Design B, blur 0.03, N = 10.** I regenerated stands 0–2,999 (seeds 4,900,000 + i) with the committed `task_Bgen` and scored them with `task_Bscore`. All 3,000 stands and all 3,000 score rows equal scores.json.gz, and 2,983 are informative. Plug-in errs **1 of 900** (true sector, once), as in results.json. Lin errs 0 of 900.
- **Rules as defined.** `score_lin` computes A = I + JJᵀ on (radial, height) with J = [[∂r'/∂r, ∂r'/∂h], [∂h'/∂r, ∂h'/∂h]]. The inverse and the determinant are correct. The tangential factor 1 + (r'/r₀)² is right for a map that conserves azimuth. The score is eᵀA⁻¹e/σ² + log det A, which is the brief's eᵀΣ⁻¹e + log det Σ up to the dropped common 3 log σ². The perturbed starts go through `onto_domain`, as the docstring says.
- **What "pooling the starts" does (the head's question).** Starts are averaged in Cartesian (x, y, h), not in (r, h). That is the right average for isotropic blur in x, y, h. `pplug` scores k·|Ē − P_X(S̄)|² against the **mean end**. This equals the sum over the k ends of |R1_j − P_X(S̄)|², minus Σ|R1_j − Ē|², which is the same for every hypothesis. Scoring against the k ends and scoring against the mean end therefore give the same decision.
  - `pplug` is not a likelihood. It is the plug-in at the pooled start: it ignores the pooled start's remaining blur σ²/k and keeps a lean of about σ² tr(JJᵀ) that does not grow with k.
  - `plin` is the correct linearised marginal likelihood of k looks sharing one start under a flat prior. Σ_j N(R0_j; s) reduces to N(s; S̄, σ²/k) times a constant, Σ_j N(R1_j; P(s)) reduces to N(Ē; P(s), σ²/k) times a constant, and the integral is N(Ē; P_X(S̄), (σ²/k)(I + JJᵀ)). That is `score_lin` at σ/√k.
  - `mcj` is the Monte-Carlo version of the same marginal. Its exponent −k|Ē − P|²/(2σ²) and its sampling at σ/√k are correct.
  - The one modelling gap shared by `plin` and `mcj`: the flat prior runs over all of space, while predictions project samples onto the domain.
- **Lowest start, blur 0.03, 100 looks.** posthoc §2 and my recount agree: plug-in decided sweep in all 12 groups (start 0: [[0,0,4],[0,0,4],[0,0,4]]).
- **Scope quotation.** RESULTS quotes W-030's `scope` field and it matches `theory/APPROVALS.jsonl` character for character (970 characters). W-032's wording matches its record, and the record is unchanged. RESULTS makes no claim about real text.
- **Missed predictions.** I went through predictions.md §1–§3 line by line. Every miss I found is in RESULTS §4. The "seven" are listed honestly, plus one "partly held".
- **Monte-Carlo limits.** RESULTS states both: 48 decisions per cell at k = 100, and an effective sample size below 20 for about 7% of true-hypothesis estimates (posthoc: 0.067–0.071).
- **Runtime.** `/usr/bin/time -l` wraps the whole process, startup included: 1,489.6 s wall and 6,156 s CPU.

## Findings, by severity

### Major

**F1. Design B's "ten stands are enough" depends on the start mix and on independent blur, and RESULTS states neither condition. §1 frames it as "What this means for a reader whose positions are blurred by about 0.03."** Under a summed plug-in (or lin) score, each stand contributes signal Δ² and a lean of about σ²(tr J_T J_Tᵀ − tr J_X J_Xᵀ). Pooling over stands converges to the truth only if the start mix's average signal beats its average lean. The success is not explained by "different starting places lean in different directions": every hard start in the record leans the same way, to sweep. My adversarial check resampled one look per stand from the per-draw scores at the G grid, adding the six non-informative starts (3, 4, 10, 15, 20, 21) run with the committed `task_A` (adv_B.py):

| start mix (blur 0.03, plug-in) | N = 1 | 10 | 30 | 100 | 300 | many stands decide |
|---|---:|---:|---:|---:|---:|---|
| whole G grid (25, landed and floor riders included) | 37.8% | 0.8 | 0 | 0 | 0 | the truth |
| the 19 informative G starts | 30.4 | 0.2 | 0 | 0 | 0 | the truth |
| lowest row, height 0.1 (starts 0–4) | 63.4 | 53.9 | 50.4 | 55.8 | 63.0 | sweep for every truth |
| four low starts near the surface (0, 1, 2, 5) | 60.3 | 49.4 | 46.9 | 52.8 | 57.9 | sweep for every truth |

At blur 0.1 the whole grid gives 0.2% at N = 100, against 0.7% on D. The low mixes sit at about 66.7% from N = 30 onward. Lin behaves the same way.

So the 0.1% is **not** an artefact of D compared with the grid. The grid, reweighted, behaves the same. But for stands that sit low near the surface, more stands make the plug-in rule **surer of the wrong answer**. RESULTS also nowhere says that design B assumes the blur is independent from stand to stand. A reader with a shared bias (a systematic offset, or rounding, which is a fixed function of position) does not average out over stands, and such a bias can produce exactly this kind of one-sided lean. The brief's link to the present reader's rounding (#43) makes this matter: rounding does not even give independent repeat looks at one start, which design A assumes.

**Required:** §1 and §6 should say that the stand result holds for the default start mix (and the G grid) with independent Gaussian blur. They should say that a mix concentrated low near the surface converges to "sweep" under these rules, and that a bias shared across stands is not covered. The "What this means for a reader" paragraph should either carry those conditions or be reworded as a statement about the synthetic observer.

### Moderate

**F2. "Pooling the starts removes the floor" and "it is not a limit of the blurred data" are stronger than what was measured at blur 0.03.**
- At blur 0.03, pplug runs 9.9 → 7.0 → 8.8 and plin 9.9 → 6.7 → 7.9 at k = 32, 64, 100. The pre-registered shape prediction failed at 0.03 (§4), and refutation 1's "falls from 32 to 100" clause is met by 1.1 points, inside the noise.
- At blur 0.1, the pooled rules **and the joint Monte-Carlo reference** still decide one-sidedly at the hardest starts at k = 100. pplug at start 1 picks sweep 10 of 12; plin at start 0 picks sweep 11 of 12; mcj at start 0 picks sweep 11 of 12 (posthoc §2). §1's "At the hard low starts it is no longer one-sided" is true at 0.03 only.
- That per-look rules keep the lean and pooled rules lose it follows from the expected-score algebra alone: the per-look lean σ² tr(JJᵀ) grows with k like the signal, while the pooled lean stays fixed. The owner wrote this down first (predictions §0), which is the discipline the standing check asks for. The result should be framed that way: the run **confirms** an analytic expectation and measures how large the effect is at finite k. Whether the pooled rules keep falling beyond 100 looks at 0.03 rests on the model, not on this run.

**Suggested wording:** "with many looks at one start, the plug-in plateau is largely the rule's one-sided lean. A rule that pools the start lowers the 100-look error clearly at blur 0.05 and 0.1 and modestly at 0.03, and removes the one-sidedness at 0.03 (not at 0.1 at the lowest starts). That it keeps falling beyond 100 looks is the model's expectation, not measured."

**F3. Intervals and sign tests treat the three truths of a draw as independent, but they share identical noise.** Each look's key has no truth in it, and record 0 and record 1 both draw their blur from `Random(key)` in the same order. So the three truths get the same e₀ **and** the same e₁, not just the same start record. The 228 decisions at k = 100 are 76 clusters of three, and the Clopper–Pearson intervals and posthoc's sign tests overstate precision. Re-done at cluster level ((start, group) as the unit; cluster.py):
- blur 0.03, k = 32: pplug p = 0.029 (posthoc: 0.015); bootstrap error difference 3.4 points [1.2, 5.7].
- blur 0.03, k = 64: p = 0.003; difference 5.3 [1.8, 9.1].
- blur 0.03, k = 100: p = 0.09 (pplug) and 0.06 (plin).
- blur 0.05 and 0.1: unchanged in substance (p ≤ 0.001 at k = 100).

The direction holds. RESULTS should state the shared noise and either report cluster-level p-values or say that the reported ones are anti-conservative. Design B has the same structure (stand keys carry no truth), but its error counts are near zero, so it matters little there.

### Minor

**F4. Wrong decision counts.** RESULTS §3.1 says "1,140 decisions at k = 1"; results.json has **22,800** (19 starts × 3 truths × 400 draws). §3.4 says "1,200 decisions at k = 1" for the Monte-Carlo subset; results.json has **4,800**. predictions.md §1 and §2 carry the same two errors, and §2's interval estimates were built on them. The k = 100 counts (228 and 48) are right.

**F5.** §6 says the linearised and Monte-Carlo per-look rules "differ from plug-in by at most 1.3 points at k = 100". On the Monte-Carlo subset at blur 0.1, mc is 47.9 against plug 50.0, a difference of 2.1. The sentence should say "lin by at most 1.3 points; mc by at most 2.1 on its subset".

**F6. Post-hoc figures in §1 without a label.** §1's "head to head" counts (48 against 5, and so on) come from posthoc.py, which was written after the run. §2 and §5 label them as post-hoc; §1 does not. §1 also ends "The planning model written before the run predicted all of this", which is too strong next to seven missed predictions. "the headline numbers" would be accurate.

**F7. Pre-run activity is not recorded.** §8 mentions "two timing scripts (about 1 min each, scratchpad)" and a wiring test run before the predictions were committed. The wiring test uses the `smoke49` prefix, so it does not touch this run's keys. The timing scripts are not in the record. The statement that no blurred record of the run's keys was scored before predictions.md therefore rests on the owner's word for them. Please state what they computed and on which keys. Separately, predictions.md §4 still reads as a "proposal". The head's ruling that it governs appears only in the 0ee0beb commit message, and a line in RESULTS citing that ruling would close the loop. RESULTS §2 does say "the head's ruling at 0ee0beb", so this part is cosmetic.

**F8. Memory is not reported.** `time-output.txt` gives the parent's peak RSS (about 484 MB). The five forked workers are not covered. RESULTS makes no memory claim, so nothing is wrong. It is noted only because past reviews asked for resource accounting to be complete.

## Items checked and found correct

- The brief's linearised and Monte-Carlo rules, summed look by look, keep the plug-in level: 13.2% against 13.2% at blur 0.03 and k = 100 (results.json), and 39.6% against 39.6% on the Monte-Carlo subset.
- The pooled rules at blur 0.03 give 7.9–8.8%; at blur 0.1 they give 16.2–16.7% against plug-in's 35.1% (results.json).
- Design B: 0.1% (1 of 900) at N = 10; 0 of 900 at N = 30 and N = 100; 0.7% (6 of 900) at blur 0.1, N = 100.
- The per-truth breakdown at blur 0.1, N = 30 is tent 57, sector 19, sweep 0 (results.json).
- RESULTS says that W-032 is unchanged, that none of the rules other than plug-in is the protocol's rule, and that #29's record is unchanged. The git record agrees.
- Application leakage: none in the claims. F1 is the one place where the framing leans toward the real reader without carrying the conditions.

## What I did not check

- Reruns of the Monte-Carlo and joint Monte-Carlo arms, of the pooled-start arms, and of design A at blur 0.01, 0.05 and 0.1. I read these from scores.json.gz and results.json; my reruns covered plug and lin at 0.03 and design B at 0.03 with N = 10.
- The planning model's determinism (`rule_floor.py plan`), and plan.json's numbers.
- Design B stands beyond index 2,999, and D-distribution worlds against v5's `out/` files. The run's V1 checks D seeds 0–9 against v5's state.json.gz. I checked G worlds against `out/` through the stored look scores.
- Whether the central-difference Jacobian is accurate near landing and the cone surface, where the composed map has kinks. The owner reports stability over step sizes at five G starts. I did not repeat that.
- The claimed projection counts (636 draw-starts and so on), and the tie-break reproducibility for the 300 exact ties at k = 1.
- My G-grid reweighting in F1 resamples draws with replacement across trials. It is an estimate of the trend, not a replay of design B.

REVIEW: pass with changes (8 findings)
records/runs/20261027-rule-floor/review.md

## Recheck (errata at 49ae2a0; tracker #49)

```text
rechecked: 49ae2a0 (RESULTS.md, predictions.md, posthoc.py, posthoc-output.txt, dev/); diff read against 00f58d6
probe files: review-probe-{repro_A,repro_B,adv_B,cluster}.py and -output.txt, committed by the head at 012867b
```

**Verdict on the errata: pass with changes (3 cosmetic findings).** F1–F8 are applied as worded, and the two numeric items reproduce. None of the three findings below affects a number or a claim.

What I checked:
- **F1.** §1 now heads the stand result "under two conditions". It states that blur must be independent from stand to stand, including shared bias and rounding, and notes that rounding also breaks design A's repeat looks. It states that low starts grow surer of "sweep" with more stands, and it attributes the reweighting to the reviewer. The "lean in different directions" explanation is replaced by the correct one: most starts carry enough signal to outweigh the lean, and the hard starts all lean toward the sweep. The "what this means" paragraph is reworded as a statement about the synthetic observer, with #43 explicitly excluded. §6 (establishes; real text) and §7 (the reweighting is a resampled estimate, not a design B run) carry the same conditions.
- **F2.** The title is now "mostly the rule's lean". §1, §2 and §6 say the result confirms the expected-score algebra written down in predictions §0 and is not a discovery. They say 0.03 is the weak case (9.9 → 7.0 → 8.8), that a continued fall beyond 100 looks is the model's expectation and was not measured, and that the lowest starts at blur 0.1 stay one-sided for pplug, plin and mcj.
- **F3.** I reran `posthoc.py` from a scratch directory (`/usr/bin/python3 -I -B`). Its output is **identical** to the committed posthoc-output.txt. Section 4 uses (start, group) clusters, a cluster bootstrap and paired sign tests at cluster level. At blur 0.03 it gives p = 0.0288 (pplug) / 0.0243 (plin) at k = 32, 0.00258 at k = 64, and 0.0923 / 0.0574 at k = 100. At blur 0.05 and 0.1, k = 100, it gives p ≤ 0.001 (largest 0.000977, plin at 0.05). These match my cluster.py; the bootstrap intervals differ by a tenth of a point because the seed and resample count differ. The original independent-truths tests are labelled anti-conservative and kept as first reported (§5 heading, §2). §3's Clopper–Pearson note gives a cluster interval as an example.
- **F4.** RESULTS has 22,800 and 4,800, each marked as a correction. predictions.md's only change is the two count lines, struck through and marked "post-run correction of a count … The pre-run text is at 0ee0beb". The pre-run text still hashes to 9fa75ad2… at 0ee0beb.
- **F5, F6, F8** are applied as worded. The mc gap is now given as 2.1 points; the head-to-head figures are labelled post-hoc and use the cluster unit; "predicted all of this" now reads "headline numbers … seven secondary failed"; worker memory is noted as not measured.
- **F7.** `dev/NOTES.txt` records the three pre-run scripts and gives their keys.
  - `dev_timing.py` works on noise-free quantities only.
  - The wiring test used `smoke49`. smoke-results.json carries prefix smoke49 and HEAD 7df024a, which is before 0ee0beb.
  - `timing_rf.py` sets `rf.PREFIX = "timing49"`, which the task functions read at call time. Its stand generation uses the run's stand seeds, noise-free only.
  - The printed outputs are described as transcribed from the session. I spot-checked one: the noise-free Jacobian at G start 9 under the tent is (0.9974, −0.0091, −0.0091, 0.9679) at steps 3e-3, 1e-3 and 3e-5, as NOTES says.
  - I cannot verify that the timing script's return values were never inspected. That rests on the owner's account, which is now recorded.

Recheck findings (cosmetic):
- **R1.** predictions.md now hashes to **254f52fe…**, not 9fa75ad2…. RESULTS' header and §9 (`rule_floor.py check` "prints predictions.md sha256") do not say so. Anyone rerunning `check` will see a different hash. Add one line: the pre-run hash is that of `git show 0ee0beb:records/runs/20261027-rule-floor/predictions.md`, and the current file differs only by the F4 count correction.
- **R2.** RESULTS refers to the reviewer's scripts as `cluster.py` (§5) and `adv_B.py` (§7). In this folder they are `review-probe-cluster.py` and `review-probe-adv_B.py`.
- **R3.** §1 gives the low-start stand result as "63% at 300 stands, against 66.7% for pure guessing". But 66.7% is also the error of always answering "sweep", which is where these mixes are heading (my review-probe-adv_B output shows the many-stands decision is sweep for every truth). It is a confident wrong answer, not something near guessing. A wording such as "heading to 66.7%, the error of always answering sweep" would avoid the misreading.

Not rechecked: anything outside the 49ae2a0 diff; the rest of `dev_timing.py`'s transcribed timings; `smoke-results.json` beyond its prefix, HEAD and outcome.

REVIEW: pass with changes (3 findings)
records/runs/20261027-rule-floor/review.md
