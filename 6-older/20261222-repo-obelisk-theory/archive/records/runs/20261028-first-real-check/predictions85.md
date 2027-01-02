# Predictions for the desk scripts (tracker #85)

Written before `signtest85.py` was first run. `runs85.py` is a deterministic count over #81's committed
metadata and needs no prediction beyond agreeing with #81's tables (8 clause stands with four or more looks,
2 with six; 10 and 5 at section grain), which it must reproduce exactly.

`signtest85.py` applies #58's verdict rule (BLUR-STUDY A.1, thresholds unchanged) to declared score tables.
Expected, from the arithmetic of the rule alone (so these are checks of the code and of the rule's wording,
not findings about essays):

| table | expected under n = W (frozen here) | expected under n = M |
|---|---|---|
| T1, T1b (fewer than 8 moved) | NO COUNT | NO COUNT |
| T2 rule holds, 53 still, 4 spurious rises, 4 spurious falls | UNDECIDED | **AGAINST** (V = 4 of M = 8, P(X >= 4; 8, 0.1) = 0.005): the reason n = W is frozen |
| T3 random signs, all moved | AGAINST | AGAINST |
| T4 height falls every window, departure never moves | WITH, inward bit fails | same |
| T5 departure falls, height rises every window | AGAINST | AGAINST |
| T6 C = 6 of M = 8 | UNDECIDED (p = 0.145) | same |
| T7 C = 7 of M = 8 | WITH (p = 0.035) | same |
| T8 defenders all with, opponents all against | pooled WITH; opponent stratum AGAINST | same |

Monte Carlo (61 windows, 20,000 tables each):
- B1 (rule holds, all landed, exact se): AGAINST under n = W below 0.5%; under n = M 10-25%, NO COUNT most of the rest.
- B2 (crossing 5% each way): n = W AGAINST below 5%; n = M AGAINST 40-70%.
- B3 (crossing 10% each way): n = W AGAINST 20-50%. The per-window ceiling of 0.10 protects only while the
  jitter estimate is no worse than about half the true spread; the jitter subsample must be large enough.
- B4, B5 (rule holds, some true movers): n = W AGAINST below 2%; WITH in B4 most of the time (over 60%).
- B6 (random signs, 60%): AGAINST over 99%.
- B7 (random signs, 20%): AGAINST 25-60%, UNDECIDED most of the rest; WITH under 1%.
- B8 (arc, height falls 80%): mostly UNDECIDED, WITH under 30%, AGAINST under 10%.
- B9 (arc, height falls 95%, departure rarely moves): WITH over 95%. A writer's habit of moving from principle
  to detail passes the direction check without our rule being involved; this is why a pass validates nothing.

## Scored after the first run of `signtest85.py` (signtest85-output.txt)

All held except two:
- **T8 missed.** Pooled over 43 defender windows all "with" and 18 opponent windows all "against", C/M =
  43/61 = 0.70 < 0.75, so the pooled verdict is UNDECIDED, not WITH. The point the table was written for
  survives in a smaller form, by hand arithmetic after the run (not in the script): with 8 opponent windows
  instead of 18, C/M = 43/51 = 0.84 and the pooled verdict is WITH while the opponent stratum is AGAINST
  (V = 8 of 8). Either way the pooled verdict can hide a stratum's AGAINST; per-side verdicts are printed.
- **B6 missed.** Random signs with each coordinate moving 60% of the time gave AGAINST in 94.7%, not over 99%:
  windows moved on one coordinate only are against half the time, so V/M sits near 0.61 and falls below 0.5
  in about one table in twenty.

## Added before `signtest85b.py` was first run: paragraph mix inside a look

A look's place is the mean of its q paragraphs. Successive essays have different paragraphs, so even a stand
that does not move shows look-to-look differences from the paragraph mix (#43 §2.4, the within-look spread).
A.1's se counts only re-read jitter. Declared generator: the rule holds and every stand is still; each
paragraph's true place scatters around the stand's place with sd 0.15 per coordinate (height in h; departure
in the same units, a declaration); one read per paragraph with jitter sd 0.10; q = 11 paragraphs per look (the
direction set's median under the cap is 11-15); 61 windows; no rounding.
- With A.1's se (re-read jitter only, sd known): the look difference has sd about 0.077 against t about 0.084,
  so each coordinate crosses about 14% each way: **AGAINST in more than half of tables** (like B3).
- With the look's own standard error (the spread of its paragraph values over the square root of q, which
  holds both the jitter and the mix): crossings about 2.5% each way: **AGAINST under 2%**, NO COUNT or
  UNDECIDED otherwise.

## Scored after `signtest85b.py` (signtest85b-output.txt)

The first launch, at 20,000 tables per cell, overran the 120-second tool limit and was stopped before it printed
anything; REPS was cut to 2,000 and nothing else changed. Both predictions held: with A.1's jitter-only se and a
paragraph mix of sd 0.15, AGAINST in 68.4% of tables; with the look's own standard error, AGAINST in 0.0% (NO
COUNT 52.0%, UNDECIDED 47.0%, WITH 1.1%). At mix sd 0 and 0.05 neither form gave AGAINST above 0.1%.
