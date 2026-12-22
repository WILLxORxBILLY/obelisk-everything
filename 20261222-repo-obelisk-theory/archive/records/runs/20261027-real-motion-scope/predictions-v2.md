# Predictions for timescale_check_v2.py (tracker #43), written before it runs

Written by quintus-prime on 2026-10-27 after starscream's review (review.md, F1, F2, F5, F6), before
`timescale_check_v2.py` was run. The owner may not commit (brief), so git cannot record the order. What
can be recorded: the v2 script prints this file's sha256 on its first output line. That proves this
text existed unchanged when the run happened, but not that it was written first. From here on,
pre-registered predictions go in a separate, earlier commit (the lead's instruction for #43, F7).

Same seeds (D 0-59), noise keys ("rm43|..."), rate grid and sigmas as v1. New: seeded random tie
breaking as #29 §5.4; the same-draw route arm (lik.route_distance); a mixed-pace mode (each start's
true pace 2^U(-1,1), drawn with random.Random("starscream-hetero") in seed order, as the reviewer's
probe); a shared-rate batch of 10 cells beside 60; a stationary mode (the reviewer's: six identical
looks, record 0 of the tent world); and the checks proposed for SCOPE §4: (a) window exclusion of
starts within 3 sigma of the surface or the floor, (b) a per-cell motion check (first-to-last
displacement over the n windows, |D|^2 / (2 sigma^2) > 11.345, the 99% point of chi-square with 3
degrees of freedom), (c) a per-batch rule: a batch of C cells names a drawing only if at least
k_min(C) cells pass (b), with k_min the smallest k such that P(Binomial(C, 0.01) >= k) <= 0.01.

| id | prediction |
|---|---|
| Q1 | Mixed pace, shared rate, batch 60, no checks: reproduces the reviewer exactly where ties are absent: 29.8% (0.01, n=1), 20.3% (0.01, n=5), 41.5% (0.03, n=1), 27.6% (0.03, n=5). |
| Q2 | Equal pace, shared rate, batch 10, no checks, 0.01: n=1 9-13%, n=5 4-7% (a little worse than batch 60's 9.2% and 3.7%). |
| Q3 | Mixed pace, shared rate, batch 10, 0.01: n=1 24-32%, n=5 14-22%. |
| Q4 | Same-draw route arm, equal pace, no checks, 0.01: n=1 within 1.5 points of free_cell's 20.5%; n=5 between 7% and 11%. Route is identical in the equal-pace and mixed-pace modes up to sampling (pace does not change a route). |
| Q5 | Stationary, with checks: per-cell motion pass rate about 1% (between 0.2% and 2.5%); every batch, at both sizes and both sigmas, ends NO RESULT (no motion). Without checks every stationary trial gets a drawing (as the reviewer found). |
| Q6 | Equal pace, with checks: at 0.01, n=5, at least 95% of cells pass the motion check under each truth; at 0.03, n=5, tent and sweep at least 85%, sector 50-90% (the sector creeps). At n=1 the pass rates are lower, the sector's lowest. Every batch of 60 names a drawing. |
| Q7 | Equal pace, with checks, 0.01: errors among the cells kept are within 1.5 points of the no-check errors (the D starts are mostly far from the surface and floor). At 0.03 no prediction on direction. |
| Q8 | Ties: none in clock, free_cell or free_global (continuous scores); possible only where every window is projected onto the surface, which the checks exclude. |
