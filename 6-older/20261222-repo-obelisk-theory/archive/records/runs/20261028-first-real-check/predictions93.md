# Predictions for Amendment v2.0's blinding gate (tracker #93; PROTOCOL.md, Amendment v2.0; revised [v2.1] for the three-test gate)

Written by quintus-prime on 2026-10-28, desk only, before the gate has been computed by anyone. The owner did not
compute it on the fetched paragraphs; the only computation behind these numbers is the desk simulation in the
appendix, on made-up score tables with the real stand structure. To be committed by the head with the amendment,
before ratchet runs `format_gate.py` (Amendment A2.6 step 2). If the gate exists by the time of that commit, every
item is marked "made after the outcome existed" and not scored.

These are the owner's odds, not findings. Ranges, not points. **Coin flip** marks a range that reaches 50% or sits
within 40-60%, as in predictions91.md. Scoring: by ratchet's `format_gate.md` and the head's record, item by item,
held or missed, with no edit to this file after its commit.

[v2.1] Revised on 2026-10-28, still before the gate has been computed by anyone, on the head's instruction after
starscream's review (review93.md, finding 1): the gate is now three tests (D1 the combined score, D2 the comma
rate, D3 the sentence-start rate; Amendment A2.3 (d)), so the v2.0 table is kept for the record and **not scored**,
and the [v2.1] table below is the one scored. Its numbers rest on appendix B, a second simulation built on
starscream's synthetic paragraphs (review93-probe-probe_dilution.py and probe_dilution_b.py, with their outputs)
with an essay effect and single-feature drifts added; appendix A (v2.0's simulation) is kept unchanged.

## What follows from the arithmetic and is not predicted

- A writer-constant style offset, and the classifier's log-prior constant, cancel in every step (A2.1, A2.3 (a)).
- In the two-orientation test, AGAINST in either orientation holds exactly when the larger of falls and rises
  reaches the ceiling count (13 of 60 or 61 windows; 10 of 43; 6 of 17), because the larger count is always at
  least M/2. That branch counts movement, not direction. WITH in either orientation holds exactly when the larger
  count meets §5.3's WITH bar (A2.3 (d)). Verified on `stepclass88.verdict` with synthetic step lists: 10 rises of
  10 moved at W = 60 is UNDECIDED one way and WITH the other; ten each way at W = 60 is UNDECIDED both ways; ten
  rises among a side's 43 windows is AGAINST one way and WITH the other.
- [v2.1] Six pooled verdicts (three tests, two orientations) must all pass. With no essay effect and no drift the
  three-test gate failed in 0 of 200 synthetic tables (appendix B, first row), so its false-fail rate from chance
  alone is small; the multiplicity matters through essay-to-essay variation, which each test meets on its own axis.
- With no essay effect and no drift, about 5-8% of windows move by chance (z = 1.96 with a sample standard
  deviation on ~10 paragraphs), so M is about 5 and the gate passes: simulated, 0 of 400 tables fail (Gaussian
  scores), 3 of 400 (heavy-tailed).
- The identity checks of A2.6 step 3 (992 blinded hashes, 689 eligible, AUC 0.6492) reproduce #92's record unless
  an input changed; a mismatch is a broken checkout, not a finding.
- W = 60 distinct available windows: availability depends only on q ≥ 2, and an essay's eligible paragraphs, uncapped,
  are at least its chosen ones, so the eligible set leaves exactly the one window #92's step 0 lost (Cato VII, one
  eligible paragraph) unavailable. 61 distinct windows, 60 available, 43 defender and 17 opponent.

## The question underneath: do a writer's sentence lengths and comma rates trend along a run on one clause?

My answer: **mostly no trend, but real essay-to-essay variation**, and that variation, not a trend, is what
most threatens the gate. Reasons:

1. *Habits are stable over weeks.* Of the 74 gaps between successive looks in runs85.json's clause runs, 51
   are 16 days or less; 11 are three months or more (up to 195 days). Punctuation and sentence-length habits are
   the kind of trait stylometry relies on being stable within a writer over such spans; nothing in the record
   suggests any of these six writers changed habits inside the winter of 1787-88. A trend of more than about half
   a paragraph-standard-deviation across a whole series would surprise me. The long gaps are where a change, if
   any, would show, and with one step each they show as churn more than as a trend.
2. *But the form of the argument changes from essay to essay.* A clause run is not one topic: the clause links
   cover passing mentions (§3), and a writer moves between general argument, history, rebuttal and close reading
   of the text. Form drives punctuation: enumerations and qualified legal exposition run to more commas and
   semicolons and longer sentences; polemic runs to rhetorical questions (the question mark is 1.8 times as common
   on the defenders' side) and shorter sentences. Essays that quote the text or refer back to earlier numbers
   cluster further features (quotation marks; the brackets of "[reference removed]"). This makes the essay-level
   component of the format score real, which drives the churn branch.
3. *Where a trend could come from, it would track the content.* If writers move from general to particular
   along a run (the very move the direction check looks for), style may move with it. The later Publius essays
   in these runs (the executive and treaty numbers of March 1788, the book-dated numbers of May 1788) and the
   later Brutus letters (the judiciary, January to April 1788) are more technical. So the likeliest drift, if
   any, is toward longer sentences and more commas later in a run, which on this classifier is toward the
   opponents' side (they use more commas, and fewer sentence starts per 1,000 words). I give that direction
   only a little better than even.
4. *Paragraph-level noise is large.* Paragraphs of 60-350 words hold roughly two to ten sentences and 4-35
   commas, so each paragraph's rates are noisy, and the look errors (sd of ~10 paragraph scores, over √q) are
   wide. That works toward a pass. The naive-Bayes score is also heavy-tailed (rare characters with small class
   variances give some paragraphs extreme scores), which inflates some looks' errors further.

5. [v2.1] *The combined score hardly moves at all; commas and sentence length decide.* On starscream's synthetic
   paragraphs the combined score's essay-to-essay variation is swamped by the rare marks (its τ̂/s_w has median 0
   in every row of appendix B, essay effects included), so D1 almost never fails, and the gate's outcome is
   carried by D2 and, less, D3. That puts the weight on the question above taken literally: how much do a writer's
   comma rate and sentence length differ from one essay to the next? My answer: by a tenth to a third of their
   level (η 0.1-0.3 in appendix B; essay-level comma rates varying by about 10-30%), which on these paragraph
   lengths is about 0.2-0.6 of the paragraph-to-paragraph variation. Commas vary more from essay to essay than
   sentence starts relative to their noise (the comma count per paragraph is larger, so its paragraph noise is
   smaller), so D2 is the likelier to fail. My own v2.0 model, in which the combined score is a plain sum of an
   essay offset and noise, would let D1 fail too; I weight the two models equally for D1.

The quantity that decides the gate is the ratio of essay-to-essay variation to paragraph-to-paragraph variation
in the format score (τ/σ in the appendix; printed by the gate as τ̂/s_w). The simulation shows the gate's failure
rate climbing steeply with it: about 3% at 0.3, 12-20% at 0.45, 47-63% at 0.6, about 90% at 0.8, with no drift.
My judgement puts it between 0.3 and 0.65, which is why the headline is a coin flip.

## Predictions for the three-test gate [v2.1] (scored)

| # | prediction | odds or range | basis |
|---|---|---|---|
| R1 | τ̂/s_w of D1 (A2.3 (e), the estimator fixed in v2.1) | 0.00-0.45, 70% inside | the two models disagree: about 0 on starscream's paragraphs (appendix B), 0.3-0.65 on v2.0's (appendix A) |
| R2 | τ̂/s_w of D2, the comma rate | 0.20-0.60, 70% inside; central 0.40 | reason 5; appendix B maps η 0.1, 0.2, 0.3 to medians 0.19, 0.41, 0.62 |
| R3 | τ̂/s_w of D3, the sentence-start rate | 0.15-0.50, 70% inside; central 0.33 | reason 5; appendix B: 0.16, 0.33, 0.51 |
| R4 | **the gate passes** (all three tests NO COUNT or UNDECIDED both ways) | **40-75% (coin flip); central 60%** | appendix B weighted over η (0.1: 30%, 0.2: 45%, 0.3: 25%) and drift (none 50%, small comma or sentence drifts the rest) gives a failure near 31%; v2.0's model for D1 adds to it; half weight each |
| R5 | D1 fails | 5-25% | under 2% in appendix B, about 25-30% in appendix A |
| R6 | D2 fails | 15-40% | appendix B: 1-18% at η 0.1, 6-33% at 0.2, 61-75% at 0.3 (drifts up to 0.02) |
| R7 | D3 fails | 5-20% | appendix B: 1-9%, 4-15%, 17-37% |
| R8 | if the gate fails, the churn branch alone carries the failure (no WITH in any test, either orientation) | 65-85% | in appendix B the failures without drift are all churn; drifts this small add little to the direction branch (appendix A: the WITH branch at or under 10% at drifts up to 0.03) |
| R9 | an (f) warning on any of D1-D3, pooled | 8-25% | appendix B: 5-30% across the weighted rows |
| R10 | a side's line qualified (any of D1-D3, either side, either orientation) | 30-55% (coin flip) | appendix A's side-line column, with three tests in place of one |
| R11 | the without-Hamilton line qualified (any of D1-D3) | 20-45% | judgement: about 27 windows, so the ceiling is 8, lower than the pooled 13 |
| R12 | Q6 kept: if there is a pooled sign imbalance on D2 or D3, it points to more commas, or longer sentences, later | 50-60% (coin flip) | reason 3 |
| R13 | Q9 kept: on a pass, the chosen-set (h) gives the same pass on all three | 80-95% | as Q9, three tests in place of one |

## Predictions (v2.0; superseded [v2.1], not scored)

| # | prediction | odds or range | basis |
|---|---|---|---|
| Q1 | τ̂/s_w (A2.3 (e)'s diagnostic), essay-to-essay over paragraph-to-paragraph variation of the format score | 0.30-0.65, 70% inside; central 0.45 | judgement (reason 2 against reason 4) |
| Q2 | pooled M (moved windows, the same in both orientations) | 8-25, 80% inside; central 15 | simulation at τ/σ 0.3-0.6 |
| Q3 | **the gate passes** (pooled (d) NO COUNT or UNDECIDED in both orientations) | **45-75% (coin flip); central 60%** | simulation weighted by Q1, plus a small chance of drift |
| Q3a | it fails by the direction branch (WITH in either orientation) | 5-15% | simulation: the WITH branch fires in 10% or fewer of tables at drifts up to 0.03 sd per essay |
| Q3b | it fails by the churn branch (AGAINST in either orientation) | 20-45% | simulation, Q1 |
| Q3c | if it fails, the churn branch alone carries the failure (no WITH in either orientation) | 70-85% | Q3a against Q3b |
| Q4 | (f) warns (pooled two-sided p < 0.05 on raw step signs) | 5-15% | simulation: 1-3% with no drift, 5-11% at a drift of 0.03 |
| Q5 | at least one side's own (d) fails (the qualifier of A2.3 (d) is printed) | 25-50% (coin flip) | simulation (side-line column) |
| Q6 | if there is a pooled sign imbalance, the format score is more opponent-like later (n₊ > n₋) | 50-60% (coin flip) | reason 3 |
| Q7 | (g) the comma rate alone passes (d) | 50-75% (coin flip) | judgement: one feature, noisy per paragraph, clear essay effects |
| Q8 | (g) the sentence-start rate alone passes (d) | 50-75% (coin flip) | judgement, as Q7 |
| Q9 | (h), after the draws (only on a pass): the chosen-set (d) gives the same pass | 85-95% | the two sets differ only in essays over 15 eligible paragraphs |

What the likeliest outcomes would mean (for the head's report, not a prediction): a pass by NO COUNT or
UNDECIDED says the style signal the reader could pick up does not move along the runs enough to fake this check's
verdict, if the reader tracked it fully; it does not say the reader ignores style. A churn-branch fail says the
style signal differs from essay to essay by more than the check tolerates; it does not say it trends, and it does
not say the reader follows it.

## Appendix A. The v2.0 desk simulation (synthetic tables only)

Model. Stands: runs85.json's clause runs, merged as `step0.py` merges (61 distinct windows). Look sizes: Appendix
A's metadata paragraph counts × 689/992, rounded, at least 1 (a stand-in for the eligible counts; the real counts
were not used). Each paragraph's score = its essay's offset + noise of sd 1 (Gaussian, or t with 4 degrees of
freedom scaled to sd 1, for the heavy tail); essay offset = N(0, τ²) + drift × the essay's rank among its
writer's essays of the 70. The gate exactly as A2.3 (d) (stepclass88 unchanged, rule B, reading A, steps 0, both
orientations); (f) as A2.3 (f). 400 tables per row, `random.Random(93)`. The simulation W is 61, not 60, because
the stand-in gives Cato VII two paragraphs; it changes no ceiling count (13 at both).

Selected rows (Gaussian noise; t₄ in brackets). "fail" = the gate fails; "WITH br." and "AGAINST br." = the share
of tables where that branch fires in either orientation; "side" = at least one side's own line fails.

| τ/σ | drift per essay | fail | WITH br. | AGAINST br. | (f) warns | side | M (10%, median, 90%) |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0.000 (0.007) | 0.000 | 0.000 | 0.020 | 0.000 | 2, 5, 8 |
| 0 | 0.06 | 0.225 (0.325) | 0.225 | 0.007 | 0.430 | 0.077 | 4, 7, 11 |
| 0.3 | 0 | 0.028 (0.025) | 0.028 | 0.003 | 0.007 | 0.022 | 6, 10, 15 |
| 0.3 | 0.03 | 0.100 (0.138) | 0.090 | 0.025 | 0.092 | 0.055 | 7, 11, 16 |
| 0.3 | 0.06 | 0.393 (0.460) | 0.355 | 0.115 | 0.297 | 0.250 | 9, 13, 17 |
| 0.45 | 0 | 0.125 (0.205) | 0.030 | 0.107 | 0.030 | 0.175 | 11, 16, 21 |
| 0.45 | 0.03 | 0.245 (0.343) | 0.070 | 0.200 | 0.072 | 0.258 | 12, 17, 23 |
| 0.45 | 0.06 | 0.517 (0.608) | 0.223 | 0.448 | 0.233 | 0.482 | 13, 18, 24 |
| 0.6 | 0 | 0.475 (0.630) | 0.010 | 0.475 | 0.022 | 0.482 | 16, 22, 27 |
| 0.6 | 0.03 | 0.603 (0.685) | 0.025 | 0.603 | 0.052 | 0.585 | 17, 22, 28 |
| 0.8 | 0 | 0.890 (0.932) | 0.003 | 0.890 | 0.018 | 0.860 | 23, 28, 34 |

Reading: below τ/σ ≈ 0.3 the gate fails only on drift; above ≈ 0.5 the churn branch dominates whatever the
drift. (f) is the more sensitive test of a pure drift when churn is low (43% against the direction branch's 23%
at τ = 0, drift 0.06) and is blind to churn. Simulation figures on declared made-up tables, not properties of
these essays or of the reader.

The script (standard library and `stepclass88` only; run `python3 sim93c.py <worktree root>`; its full output of
30 rows is reproduced by it exactly, seed 93):

```python
"""tracker #93: desk simulation behind predictions93.md. Synthetic format scores only; no fetched paragraph is read.
Stands: runs85.json clause runs, merged as step0.py merges. Look sizes: Appendix A's metadata paragraph counts
x 689/992, rounded, at least 1 (a stand-in for the eligible counts, uncapped). Paragraph score = essay offset +
noise of sd 1 (Gaussian, or t with 4 df scaled to sd 1); essay offset = N(0, tau^2) + drift x (the essay's rank
in its writer's series among the 70). Gate (d): stepclass88 unchanged, rule B, reading A, steps 0, both
orientations, pass iff both NO COUNT or UNDECIDED. (f): two-sided exact binomial on the signs of all available
distinct steps. Run: python3 sim93c.py <worktree root>"""
import json, math, random, re, sys
from math import comb
ROOT = sys.argv[1] + '/records/runs/'
sys.path.insert(0, ROOT + '20261028-step-classing')
import stepclass88 as sc
R = json.load(open(ROOT + '20261028-first-real-check/runs85.json'))
A = open(ROOT + '20261028-first-real-check/PROTOCOL.md').read().split('## Appendix A')[1].split('## Appendix B')[0]
meta = {}
for line in A.splitlines():
    m = re.match(r'\|\s*\d+\s*\|\s*(\S+)\s*\|\s*(\S+)\s*\|\s*([^|]+)\|\s*(\d+)\s*\|', line)
    if m:
        meta[m.group(1)] = (m.group(2), m.group(3).strip().lower(), int(m.group(4)))
tot = sum(v[2] for v in meta.values())
q_of = {d: max(1, round(v[2] * 689 / tot)) for d, v in meta.items()}
merged = {}
for r in R['clause']:
    k = (r['writer'], tuple(r['essays']))
    merged.setdefault(k, {'writer': r['writer'], 'essays': list(r['essays']), 'subjects': []})['subjects'].append(r['subject'])
stands_raw = list(merged.values())
series = {}
for d, (dt, w, n) in meta.items():
    series.setdefault(w, []).append((dt, d))
rank = {d: i for L in series.values() for i, (dt, d) in enumerate(sorted(L))}

def noise(rng, df):
    if df is None:
        return rng.gauss(0, 1)
    z = rng.gauss(0, 1); c = sum(rng.gauss(0, 1) ** 2 for _ in range(df))
    return z / math.sqrt(c / df) / math.sqrt(df / (df - 2))

def p2(k, n):
    lo = sum(comb(n, i) for i in range(0, k + 1)) / 2 ** n
    hi = sum(comb(n, i) for i in range(k, n + 1)) / 2 ** n
    return min(1.0, 2 * min(lo, hi))

def one(rng, tau, drift, df):
    off = {d: rng.gauss(0, tau) + drift * rank[d] for d in meta}
    x = {d: [off[d] + noise(rng, df) for _ in range(q_of[d])] for d in meta}
    def stands(sign):
        out = []
        for s in stands_raw:
            es = [sc.Essay(d, meta[d][0], meta[d][1], sc.side_of_writer(meta[d][1]),
                           [sc.Paragraph(f'{d}-{i}', [(sign * v, 0.0)], planned_reads=1) for i, v in enumerate(x[d])])
                  for d in s['essays']]
            out.append(sc.Stand(s['writer'], tuple(s['subjects']), es))
        return out
    a, b = (sc.direction_check(stands(g), 'format', rule='B', reading='A', steps={'h': 0.0, 'd': 0.0},
                               jitter_complete=True) for g in (1, -1))
    steps = sc._dedupe([s for _, cs in sc.classify_stands(stands(1), 'B', reading='A', steps={'h': 0.0, 'd': 0.0})
                        for s in cs])
    deltas = [s.delta['h'] for s in steps if s.complete and s.available]
    npos, n = sum(1 for v in deltas if v > 0), sum(1 for v in deltas if v != 0)
    return a, b, p2(npos, n) < 0.05

def run(tau, drift, df, n=400, seed=93):
    rng = random.Random(seed); c = dict(fail=0, with_branch=0, against_branch=0, side_line=0, f_warn=0); Ms = []
    for _ in range(n):
        a, b, fw = one(rng, tau, drift, df)
        names = {a['verdict'].name, b['verdict'].name}
        c['fail'] += bool(names & {'WITH', 'AGAINST'}); c['with_branch'] += 'WITH' in names
        c['against_branch'] += 'AGAINST' in names; c['f_warn'] += fw
        c['side_line'] += any(v.name in ('WITH', 'AGAINST') for r in (a, b) for v in r['per_side'].values())
        Ms.append(a['verdict'].M)
    Ms.sort()
    return dict(tau=tau, drift=drift, df=df or 'gauss', W=a['verdict'].W, **{k: round(v / n, 3) for k, v in c.items()},
                M_p10=Ms[n // 10], M_med=Ms[n // 2], M_p90=Ms[9 * n // 10])

if __name__ == '__main__':
    for df in (None, 4):
        for tau in (0.0, 0.3, 0.45, 0.6, 0.8):
            for drift in (0.0, 0.03, 0.06):
                print(json.dumps(run(tau, drift, df)))
```

## Appendix B [v2.1]. The three-test simulation (synthetic paragraphs only)

Model. starscream's synthetic paragraphs (review93-probe-probe_dilution.py): each paragraph 60-350 words, each
feature's count gamma-Poisson at the per-side rate of `blinding_check-2-fix-F1.md`'s table, with his dispersion
shapes; the combined score fitted in-sample by `blinding_check.gnb_scores` as A2.3 (a); the real stand structure
and the look-size stand-in of appendix A; drift as a log-multiplier per centred rank in the writer's series, his
units. Added here: an essay effect, each feature's rate in an essay multiplied by exp(N(0, η²)), with η for the
comma, sentence-start, full-stop and semicolon rates and twice η for the rare marks; a drift in the sentence-start
rate; the three tests and (f) on each; τ̂/s_w by the A2.3 (e) estimator. 200 tables per row, `random.Random(9393)`.
At η = 0 and a comma drift of 0.04 it reproduces starscream's finding in kind (D1 fails in 0%, D2 in 52%; his 60
tables: 0% and 60%).

| η (frequent / rare) | comma drift | sentence-start drift | gate fails | D1 fails | D2 fails | D3 fails | any (f) warns | τ̂/s_w D1, D2, D3 (medians) |
|---|---|---|---|---|---|---|---|---|
| 0.0 / 0.0 | 0.0 | 0.0 | 0.000 | 0.000 | 0.000 | 0.000 | 0.045 | 0.0, 0.0, 0.02 |
| 0.0 / 0.0 | 0.01 | 0.0 | 0.010 | 0.000 | 0.010 | 0.000 | 0.115 | 0.0, 0.13, 0.04 |
| 0.0 / 0.0 | 0.02 | 0.0 | 0.105 | 0.000 | 0.100 | 0.005 | 0.310 | 0.0, 0.28, 0.0 |
| 0.0 / 0.0 | 0.04 | 0.0 | 0.520 | 0.000 | 0.520 | 0.000 | 0.790 | 0.0, 0.57, 0.07 |
| 0.0 / 0.0 | 0.0 | 0.02 | 0.050 | 0.000 | 0.000 | 0.050 | 0.220 | 0.0, 0.0, 0.29 |
| 0.0 / 0.0 | 0.02 | 0.02 | 0.075 | 0.000 | 0.050 | 0.025 | 0.355 | 0.0, 0.27, 0.28 |
| 0.1 / 0.2 | 0.0 | 0.0 | 0.030 | 0.000 | 0.015 | 0.015 | 0.070 | 0.0, 0.19, 0.16 |
| 0.1 / 0.2 | 0.01 | 0.0 | 0.050 | 0.000 | 0.045 | 0.005 | 0.105 | 0.0, 0.24, 0.15 |
| 0.1 / 0.2 | 0.02 | 0.0 | 0.180 | 0.000 | 0.175 | 0.005 | 0.235 | 0.0, 0.35, 0.17 |
| 0.1 / 0.2 | 0.04 | 0.0 | 0.675 | 0.000 | 0.670 | 0.010 | 0.655 | 0.0, 0.61, 0.16 |
| 0.1 / 0.2 | 0.0 | 0.02 | 0.095 | 0.000 | 0.010 | 0.085 | 0.155 | 0.0, 0.19, 0.32 |
| 0.1 / 0.2 | 0.02 | 0.02 | 0.215 | 0.000 | 0.170 | 0.055 | 0.295 | 0.0, 0.34, 0.32 |
| 0.2 / 0.4 | 0.0 | 0.0 | 0.160 | 0.005 | 0.100 | 0.055 | 0.085 | 0.0, 0.41, 0.33 |
| 0.2 / 0.4 | 0.01 | 0.0 | 0.200 | 0.000 | 0.160 | 0.040 | 0.070 | 0.0, 0.44, 0.35 |
| 0.2 / 0.4 | 0.02 | 0.0 | 0.380 | 0.005 | 0.330 | 0.055 | 0.165 | 0.0, 0.5, 0.33 |
| 0.2 / 0.4 | 0.04 | 0.0 | 0.735 | 0.005 | 0.735 | 0.030 | 0.415 | 0.0, 0.71, 0.34 |
| 0.2 / 0.4 | 0.0 | 0.02 | 0.200 | 0.000 | 0.060 | 0.150 | 0.130 | 0.0, 0.41, 0.43 |
| 0.2 / 0.4 | 0.02 | 0.02 | 0.415 | 0.000 | 0.300 | 0.135 | 0.180 | 0.0, 0.51, 0.42 |
| 0.3 / 0.6 | 0.0 | 0.0 | 0.685 | 0.020 | 0.610 | 0.165 | 0.045 | 0.0, 0.62, 0.51 |
| 0.3 / 0.6 | 0.01 | 0.0 | 0.705 | 0.020 | 0.635 | 0.165 | 0.050 | 0.0, 0.63, 0.5 |
| 0.3 / 0.6 | 0.02 | 0.0 | 0.785 | 0.015 | 0.745 | 0.195 | 0.100 | 0.09, 0.69, 0.51 |
| 0.3 / 0.6 | 0.04 | 0.0 | 0.905 | 0.005 | 0.900 | 0.210 | 0.255 | 0.04, 0.84, 0.49 |
| 0.3 / 0.6 | 0.0 | 0.02 | 0.770 | 0.010 | 0.615 | 0.370 | 0.110 | 0.03, 0.63, 0.56 |
| 0.3 / 0.6 | 0.02 | 0.02 | 0.810 | 0.010 | 0.720 | 0.350 | 0.150 | 0.0, 0.68, 0.56 |

Reading: D1 hardly ever fails on these paragraphs; the gate's failure rate follows D2's, rising from a few percent
at η = 0.1 to about 70% at η = 0.3, with small drifts adding to it. Simulation figures on declared made-up
paragraphs, not properties of these essays or of the reader.

The script (standard library, `stepclass88` and `blinding_check` only; run `python3 -I sim93d.py <worktree root>
200`; it reproduces the table exactly):

```python
"""tracker #93 [v2.1]: desk simulation for the three-test gate (Amendment v2.1, A2.3 (d)). SYNTHETIC paragraphs
only; no fetched text is read. Paragraph generator, rates and dispersions, drift units and the fitted classifier are
starscream's (review93-probe-probe_dilution.py: gamma-Poisson counts at the per-side rates of
blinding_check-2-fix-F1.md, drift = log-multiplier per centred rank in the writer's series, the GNB fitted in-sample
with blinding_check.gnb_scores). Added by the owner: an essay effect (each feature's rate in an essay multiplied by
exp(N(0, eta^2)); eta_rare for the rare marks), a drift in the sentence-start rate, the three tests D1 (combined
score), D2 (comma rate), D3 (sentence-start rate) in both orientations, (f) on each, and the A2.3 (e) estimator
tau_hat/s_w for each. Run: python3 -I sim93d.py <worktree root> [n]"""
import json, math, random, re, sys
from math import comb
ROOT = sys.argv[1] + '/records/runs/'
N = int(sys.argv[2]) if len(sys.argv) > 2 else 100
sys.path.insert(0, ROOT + '20261028-step-classing'); sys.path.insert(0, ROOT + '20261028-direction-check-run')
import stepclass88 as sc
import blinding_check as bc
R = json.load(open(ROOT + '20261028-first-real-check/runs85.json'))
A = open(ROOT + '20261028-first-real-check/PROTOCOL.md').read().split('## Appendix A')[1].split('## Appendix B')[0]
meta = {}
for line in A.splitlines():
    m = re.match(r'\|\s*\d+\s*\|\s*(\S+)\s*\|\s*(\S+)\s*\|\s*([^|]+)\|\s*(\d+)\s*\|', line)
    if m:
        meta[m.group(1)] = (m.group(2), m.group(3).strip().lower(), int(m.group(4)))
tot = sum(v[2] for v in meta.values())
q_of = {d: max(1, round(v[2] * 689 / tot)) for d, v in meta.items()}
merged = {}
for r in R['clause']:
    k = (r['writer'], tuple(r['essays']))
    merged.setdefault(k, {'writer': r['writer'], 'essays': list(r['essays']), 'subjects': []})['subjects'].append(r['subject'])
stands_raw = list(merged.values())
series = {}
for d, (dt, w, n) in meta.items():
    series.setdefault(w, []).append((dt, d))
rank = {d: i - (len(L) - 1) / 2 for L in series.values() for i, (dt, d) in enumerate(sorted(L))}
RATES = {'capitalised': (28.32, 21.09, 8), 'char:,': (68.58, 96.17, 8), 'char:.': (27.25, 23.74, 8),
         'char:;': (7.81, 12.59, 4), 'char:?': (2.69, 1.49, 1), 'char:"': (0.96, 1.38, 0.3), "char:'": (0.10, 0.30, 0.3),
         'char:!': (0.10, 0.08, 0.3), 'char:-': (1.32, 1.80, 0.5), 'char:(': (0.26, 0.19, 0.3), 'char:[': (0.43, 0.64, 0.3)}
FREQUENT = {'capitalised', 'char:,', 'char:.', 'char:;'}
PAIR = {'char:(': 'char:)', 'char:[': 'char:]'}

def pois(rng, lam):
    if lam > 30:
        return max(0, round(rng.gauss(lam, math.sqrt(lam))))
    L, k, p = math.exp(-lam), 0, 1.0
    while True:
        p *= rng.random()
        if p <= L:
            return k
        k += 1

def para(rng, side, mult):
    w = rng.randint(60, 350); f = {}
    for key, (rd, ro, shape) in RATES.items():
        r = (rd if side == 'defender' else ro) * mult.get(key, 1.0)
        n = pois(rng, r * w / 1000 * rng.gammavariate(shape, 1 / shape))
        if n:
            f[key] = 1000 * n / w
            if key in PAIR:
                f[PAIR[key]] = 1000 * n / w
    return f, w

def p2(k, n):
    lo = sum(comb(n, i) for i in range(0, k + 1)) / 2 ** n
    hi = sum(comb(n, i) for i in range(k, n + 1)) / 2 ** n
    return min(1.0, 2 * min(lo, hi))

def stands(x, sign):
    return [sc.Stand(s['writer'], tuple(s['subjects']),
                     [sc.Essay(d, meta[d][0], meta[d][1], sc.side_of_writer(meta[d][1]),
                               [sc.Paragraph(f'{d}-{i}', [(sign * v, 0.0)], planned_reads=1) for i, v in enumerate(x[d])])
                      for d in s['essays']]) for s in stands_raw]

def test(x):
    """(fails (d) in either orientation, (f) warns) for one score."""
    a, b = (sc.direction_check(stands(x, g), 'p', rule='B', reading='A', steps={'h': 0.0, 'd': 0.0},
                               jitter_complete=True) for g in (1, -1))
    st = sc._dedupe([s for _, cs in sc.classify_stands(stands(x, 1), 'B', reading='A', steps={'h': 0.0, 'd': 0.0})
                     for s in cs])
    dl = [s.delta['h'] for s in st if s.complete and s.available]
    names = {a['verdict'].name, b['verdict'].name}
    return bool(names & {'WITH', 'AGAINST'}), p2(sum(1 for v in dl if v > 0), sum(1 for v in dl if v != 0)) < 0.05

def tau_ratio(x):
    """A2.3 (e) [v2.1] estimator: distinct looks = (writer, date) with q >= 2; s_w^2 pooled within-look variance
    (divisor sum(q - 1)); s_b^2 = sum over writers of squared deviations of look means about the writer's unweighted
    mean, divisor sum(n_w - 1), writers with n_w >= 2; tau^2 = max(0, s_b^2 - s_w^2 * mean(1/q))."""
    looks = {}
    for d, (dt, w, n) in meta.items():
        looks.setdefault((w, dt), []).extend(x[d])
    byw = {}
    num = den = 0.0
    for (w, dt), v in looks.items():
        if len(v) < 2:
            continue
        m = sum(v) / len(v)
        num += sum((u - m) ** 2 for u in v); den += len(v) - 1
        byw.setdefault(w, []).append((m, len(v)))
    sw2 = num / den
    sb_num = sb_den = 0.0; invq = []
    for w, L in byw.items():
        if len(L) < 2:
            continue
        mw = sum(m for m, _ in L) / len(L)
        sb_num += sum((m - mw) ** 2 for m, _ in L); sb_den += len(L) - 1
        invq += [1 / q for _, q in L]
    t2 = max(0.0, sb_num / sb_den - sw2 * sum(invq) / len(invq))
    return math.sqrt(t2) / math.sqrt(sw2)

def one(rng, eta, eta_rare, comma_drift, start_drift):
    eff = {d: {k: math.exp(rng.gauss(0, eta if k in FREQUENT else eta_rare)) for k in RATES} for d in meta}
    for d in meta:
        eff[d]['char:,'] *= math.exp(comma_drift * rank[d])
        eff[d]['capitalised'] *= math.exp(start_drift * rank[d])
    rows = {d: [para(rng, sc.side_of_writer(meta[d][1]), eff[d]) for _ in range(q_of[d])] for d in meta}
    allr = [(f, 1 if sc.side_of_writer(meta[d][1]) == 'opponent' else 0) for d in meta for f, w in rows[d]]
    keys = sorted({k for f, _ in allr for k in f})
    xs = {'D1': {d: bc.gnb_scores(allr, [f for f, w in rows[d]], keys) for d in meta},
          'D2': {d: [f.get('char:,', 0.0) for f, w in rows[d]] for d in meta},
          'D3': {d: [f.get('capitalised', 0.0) for f, w in rows[d]] for d in meta}}
    return {k: test(v) + (tau_ratio(v),) for k, v in xs.items()}

def run(eta, eta_rare, cd, sd, n=N, seed=9393):
    rng = random.Random(seed); c = {}; taus = {'D1': [], 'D2': [], 'D3': []}
    for _ in range(n):
        r = one(rng, eta, eta_rare, cd, sd)
        anyfail = any(r[k][0] for k in r)
        c['gate_fail'] = c.get('gate_fail', 0) + anyfail
        for k in r:
            c[k + '_fail'] = c.get(k + '_fail', 0) + r[k][0]
            c[k + '_fwarn'] = c.get(k + '_fwarn', 0) + r[k][1]
            taus[k].append(r[k][2])
        c['any_fwarn'] = c.get('any_fwarn', 0) + any(r[k][1] for k in r)
    out = dict(eta=eta, eta_rare=eta_rare, comma_drift=cd, start_drift=sd, n=n, **{k: round(v / n, 3) for k, v in c.items()})
    for k, L in taus.items():
        L.sort(); out[k + '_tau_med'] = round(L[n // 2], 2)
    return out

if __name__ == '__main__':
    for eta, er in ((0.0, 0.0), (0.1, 0.2), (0.2, 0.4), (0.3, 0.6)):
        for cd, sd in ((0.0, 0.0), (0.01, 0.0), (0.02, 0.0), (0.04, 0.0), (0.0, 0.02), (0.02, 0.02)):
            print(json.dumps(run(eta, er, cd, sd)), flush=True)
```

tracker #93
