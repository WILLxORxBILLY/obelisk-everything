# Review: the look-counting rule, amendment draft NOT IN FORCE (tracker #86)

```text
tracker: #86   owner: quintus-prime (second instance)   reviewer: starscream
reviewed: commit 50baf22 (the last commit touching records/runs/20261028-look-counting-rule/); the run folder
  matched the commit (no diff, no untracked files in it) when read.
inputs read: brief.md, predictions.md, AMENDMENT-DRAFT.md, RESULTS.md, rule86.py, rule86-output.txt; #81
  corpus-metadata.json, count81.py, RESULTS.md §3, count-output.txt; #82 RESULTS.md §7-§8, review.md Recheck,
  review-probe-supply82.py and its output; #64 SCOPE-V2.md §2, §3.6, §4 S0, §5.3; #43 SCOPE.md §1.1, §2.5;
  head batch 7 REPORT.md item 34.
probes (scratchpad, not committed):
  /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev86/
    probe86_indep.py   own stand builder from corpus-metadata.json (no count81.py, no rule86.py); own wordings;
                       #82 calendars; safe-range scans
    probe86_runs.py    per-run counts and longest-window shares, 8 readings, own code (output beside it)
    probe86_supply.py  own exact supply search (trimmed, and trimmed to consecutive looks), 6 readings x 8 wordings
    probe86_adv.py     nine new calendars run through rule86.py's own wording functions
    probe86_facts.py   Federalist 21 in the shown-only drop; essays written inside the silences
    probe86_edges-output.txt  where Options A and E stop firing on each run; median conventions
    rerun-output.txt   my rerun of rule86.py
desk only: no reader call, no web request, no commit, no tracker write.
```

## Verdict: PASS WITH CHANGES

The counts are right. I rebuilt the stands from the json with my own code, and every number I checked agrees
with RESULTS.md and AMENDMENT-DRAFT.md. The draft is correctly marked NOT IN FORCE. It keeps the head's lean
and the owner's recommendation apart, and it adopts nothing. Its recommendation (Option E, k 3) also survives
my probes.

Two of the four reasons given for E over A do not, as worded. They rest on a constant for A (k 5) that sits
exactly on a tie with Hamilton's real taxing run. A's wording is also not exact (the median of an even number
of gaps). And the comparison leaves out where E does worse than A. All three need fixing before the question
goes to Will, because the line for Will repeats the tie-based reason as the reason to prefer way 1.

## What I reproduced

- **Rerun.** `/usr/bin/python3 -I rule86.py` exits 0 in 0.5 s, and both gates pass. The output matches the
  committed file except for the order of two tied rows (F5). The sha256 of rule86.py, count81.py,
  corpus-metadata.json and review-probe-supply82.py match the values RESULTS.md records.
- **#81's eight readings, with every date a look.** My own builder gives stands with at least 4 / at least 6
  looks as follows: 8/2, 9/5, 6/1, 8/2 (clause: W1, W2, disputed dropped, shown only) and 10/5, 10/7, 9/4, 10/4
  (section). These equal #81 §3.1 and count-output.txt line 180. My own exact trimmed search gives 7/2 and
  10/4 on W1, and agrees in the other readings I ran. Gate G1's hard-coded expectations match #81's tables.
- **The earlier supply recount.** The 18 gap lists equal the hand-typed RUNS in review-probe-supply82.py. My
  own lead-vs-longest (k 3), lead-vs-median (k 5) and fraction (5%) counts equal that probe's committed output.
- **#82's two calendars, with my own code.**

  | wording | Hamilton 15 : 16 : 4 : 1 : 3 | Madison 82 : 1 : 3 : 3 : 1 |
  |---|---|---|
  | (a) k 3 | 5 | 5 |
  | (e) k 3 | 6 | 5 |
  | (f) k 5 | 6 | 5 |
  | fixed 28 / 42 / 60 days | 6 | 5 |
  | fraction 3.7, 4, 5, 6, 6.25% | 6 | 2 |
  | bursts under 2 / 4 / 7 days | 5 / 4 / 3 | 4 / 2 / 2 |
  | g 60% / 75% | 6 | 5 |

  All of these equal §3.1. My safe ranges are a 4.286-41, e 0.938-27.33, f 4.001-27.33, and fraction
  3.659-6.25% for Hamilton 6 with Madison 2. These equal §3.2.
- **Supply tables.** My exact search reproduces every cell of §3.5 and §3.6 that I ran: wordings I, a3, a5,
  a10, e3, b28, b60 and c5, in clause and section grain under W1, W2 and shown-only. That includes the
  "five in a row" counts (I: 4/2 clause and 4/4 section; a or e: 3/1 and 4/4) and the shown-only clause
  six-look zero.
- **Facts behind the fragilities.**
  - The shown-only reading drops exactly Federalist 21 from Hamilton's taxing run.
  - Inside Madison's 82 days (Federalist 10 to 54) there are 18 attributed Madison essays and 43 Publius
    essays. Inside Brutus's 56 days there are 3.
  - Under E k 3 (W1), 10 of the 17 runs with at least four counted looks have shares from 0.50 to 0.66.
  - Under every relative wording, the ten section stands at four looks are 7 defenders and 3 opponents.

## Findings, by severity

**F1 (major; reasons 2 and 4, and the line for Will). Option A's constant sits on a tie, and the case against A
leans on it.**
- On #81's real taxing run (15 : 16 : 4 : 1 : 3 : 3), the median of the later gaps is 3, so A at k 5 fires on
  15 ≥ 15 exactly. Moving Federalist 12 by one day flips the result (my X5/X6: 14 days keeps it, 16 sets it
  aside). The draft never says so.
- For any k_A above 5, A keeps Federalist 12. The repeated form stops eroding Hamilton above 5.33.
- With k_A anywhere from 5 to 41, reason 2 ("A drops the essay the head's reason keeps") and the erosion half
  of reason 3 no longer hold.
- Reason 4's safe range for A (4.29-41) is computed on #82's six-date calendar only. Add #81's seven-date run
  and A's usable range becomes (5, 41]. The draft's own k_A = 5 then sits at the closed edge, not inside the
  range.
- What survives is the core of reason 3, but in a narrower form (probe86_edges-output.txt):
  - Under the reading that treats Publius as one writer, A still recreates a 0.88-0.89 share on armies and on
    Article I section 3 for any k_A up to 18.7 and 21.8. It does so on apportionment and on Article I section
    2 only up to k_A 6.67.
  - Any k_A high enough to avoid all four (above 21.8) keeps Madison on House elections (78 : 1 : 10) at four
    looks with a share of 0.88, inside the main four-look supply. E k 3 sets it aside.
- So no k_A does what E k 3 does. That is the defensible case for E.
- Required change:
  - Rerun or restate the comparison with k_A inside its range (for example 10, or about 14, the geometric
    middle of 5-41).
  - Disclose the tie at 5.
  - Rewrite reasons 2 to 4 in RESULTS §1 and §7 and in AMENDMENT §5 on that basis.
  - The line for Will's "Hamilton's first essay is also left out (two weeks against a middle gap of three
    days)" is a property of k = 5 only. Drop it, or say that it holds only at that setting.

**F2 (moderate; the brief's "anything that favours (a) left out"). E's weak points are not stated.** Using
rule86.py's own functions (probe86_adv-output.txt):
- **E's choice depends on the last gap of the run.** Take Madison's calendar and add one essay four weeks after
  the burst (X1, 82 : 1 : 3 : 3 : 1 : 28). E keeps the lone essay, because 82 < 3 × 28, and the share stays at
  0.69. A sets it aside, but that leaves 0.78. Only f handles this case (5 looks, 0.38). The same happens with
  Brutus: any later gap of 19 days or more would keep Brutus I.
- **E fires on short absolute silences in dense runs.**
  - X3 (one week, then every two days): E sets the first essay aside, though its share is only 0.47. A at 5
    or 10 keeps it.
  - X4 (9 : 1 : 3 : 1 : 2): E sets aside a nine-day "silence". A at 10 keeps it.
- **E can leave a Madison-like share.** In X9 (30 : 10 : 1 : 1), E leaves 10 : 1 : 1, with a share of 0.83.
  "Never leaves behind a silence comparable to the one it took out" is true in days, but the blinding
  mechanism #82 measured is the share. AMENDMENT §3 admits this once (House elections, 0.88 to 0.91), but
  RESULTS §1 and the line for Will do not.
- Required change: add these to RESULTS §4 under e, to AMENDMENT §5, and to the acceptance list in AMENDMENT
  §6 as declared residuals. X1 is the important one, because it is Madison's own shape. Put one plain sentence
  about it to Will.

**F3 (moderate; wording exactness). Option A's "median" is undefined for an even number of gaps.**
- L2 Option A and §2 row a say "the median of its other gaps". rule86.py uses `statistics.median`, which takes
  the mean of the two middle values.
- On #82's Hamilton calendar the later gaps are 16, 4, 1, 3, with a lower median of 3, an upper median of 4
  and a mean-of-middle of 3.5. Under the lower median, A at k 5 fires (15 ≥ 15). It then reads Hamilton as
  five and fails acceptance case A3.
- The 4.29 edge in §3.2 holds only under the mean-of-middle convention.
- Required change: L2 must name the convention ("the mean of the two middle gaps when their number is even").
  f's "median(all gaps)" needs the same.
- E's wording, and b, c, d and g, are exact enough to run as written.

**F4 (minor; the line for Will, item 8).**
1. The picture of Hamilton's calendar breaks its own rule: "each dash is a week with none". Madison's 82 days
   get 11 dashes and Brutus's 56 get 7, but Hamilton's 15 and 16 days get one dash each, where the same rule
   gives two. The picture makes his fortnights look like single weeks.
2. "Where a writer has two early essays before a long silence" occurs in #81's table only when Hamilton's and
   Madison's essays are counted as one writer, Publius. Say so in plain words.
3. Brutus's line is a whole-section run while the other two are single clauses. Say so ("on the powers of
   Congress as a whole").
4. "Pick (drafted for the head; the head's lean has been way 2): way 1" puts the owner's recommendation where
   the head's pick goes. Label it as the owner's recommendation, with the head's lean beside it, as
   AMENDMENT §5 already does.

There are no labels Will did not make up, and "five looks in a row" is quoted as his.

**F5 (minor; reproducibility). The committed output is not byte-reproducible by default.**
- The row order of tied runs in the block "LOOKS AND LONGEST WINDOW / SPAN" (const-p042 and const-p082, both
  3 : 8 : 21) follows Python's string hashing.
- `PYTHONHASHSEED=0` reproduces the recorded sha256 (1a863337…). A default run gives aa4d4108… for four of
  four seeds I tried. The content is identical.
- Required change: sort ties by key, or record the seed beside the sha.

**F6 (minor; fragility 2). "10 of the 17 runs" counts the same essays more than once.**
- Clause necessary-and-proper (const-p042), clause supremacy (const-p082) and section Article VI are the same
  four Hamilton essays (Federalist 15, 16, 21 and 33, gaps 3 : 8 : 21).
- Clause and section runs overlap elsewhere too: armies and I.8, apportionment and I.2.
- The point stands: no measured share lies between 0.41 and 0.91. But say that the 17 runs overlap, or count
  distinct sets of essays.

**F7 (note, no change needed).** The predictions were not committed before the run. The draft discloses this,
and P1 and P2 are arithmetic. The disclosed gate slip (shown-only, section, six looks: 5 corrected to 4) checks
against #81's count-output.txt line 180.

## On the eight checks in the brief

1. **Rerun.** Reproduced (above). The eight readings and the earlier recount agree.
2. **Wordings.**
   - The 24 wordings cover the reviewer's three: lead-vs-longest is e, lead-vs-median is a, the fraction rule
     is c. They also cover the brief's fixed days (b) and bursts (d).
   - The owner adds b′, e+, f and g.
   - E, b, b′, c, d and g are exact. a and f need the median convention (F3).
   - I found no mis-implementation. My independent code agrees on Madison and Hamilton for every family named
     in the brief.
3. **Recommendation.**
   - Reason 1 (same supply) holds.
   - Reasons 2 and 4 hold only at k_A = 5, a tie (F1).
   - Reason 3 holds in a narrower form (F1).
   - What favours A was left out (F2).
   - The recommendation itself survives, on F1's last point.
4. **Fragilities.** All three are confirmed: Federalist 21; the 0.50-0.66 band, with F6; the silences on a
   subject (18/43 and 3).
5. **Interactions.**
   - The five-essays versus five-steps reading is stated correctly and left to Will.
   - Consecutive counted looks are a contiguous stretch of the dated run under every lead-only and split
     wording, so L6's "in a row" also means in a row on the calendar.
   - G1: 2L − 4 with L counted, so two degrees of freedom are lost per set-aside. That is correct against
     SCOPE-V2.
   - Under the fraction rule, one window means no G, and #64 §3.6 excludes one-window designs. So Madison's
     run cannot be decided there, as the draft says.
6. **Adversarial calendars.**
   - A1-A9 break what they claim to: fixed days fail A9, merging fails A2, bursts fail A3 and A8, lead-only
     wordings leave A4-A6.
   - My X1-X9 add the cases in F1 and F2.
   - One deliberately bad input passes Option E: X1, a Madison calendar with one late essay. It keeps the lone
     essay behind 82 days of silence.
7. **Amendment draft.**
   - The NOT IN FORCE header is present, and it is pending Will's answer to item 34.
   - The head's lean is quoted as the head's, with the owner's recommendation apart.
   - Nothing is stated as adopted, and the drawing stays unselected.
   - The wordings are exact except for F3.
8. **Line for Will.** It is in plain words, with pictures and Will's own words. It is not yet put fairly (F1,
   F2, F4).

There is no application leakage. No simulation result is promoted: the 0.41 and 0.91 shares are attributed to
#82, and the burst and the middle band are marked as not run. The standing checks on simulator equations,
per-seed data and startup resources do not apply to a desk count of 0.5 s.

## Not checked

- Supply cells for b′, d, e+, f, g and the repeated forms under my own code. I checked these per run only,
  for g75 and f5.
- The disputed-dropped supply. I matched only its stand counts (6/1, 9/4).
- The one cell where greedy and exact differ (d, 7 days, section, W2).
- Whether every #43 and #64 sentence quoted in AMENDMENT §0 is verbatim. I checked the Look, Clock and Window
  lines and the S0 stop.
- Any essay text. That is correct: the rule must come before any reading.
- #81's dates and anchors themselves, which are taken as committed.

REVIEW: pass with changes (6 findings)
records/runs/20261028-look-counting-rule/review.md

## Recheck (tracker #86; commit 1f3166b)

```text
reviewed: 1f3166b, the latest commit touching the run folder; the folder matched it when read. The owner's
  changes are AMENDMENT-DRAFT.md, RESULTS.md, rule86.py and rule86-output.txt. review.md and the review-probe-*
  copies are as committed at b91693c.
new probe (scratchpad): .../scratchpad/rev86/probe86_recheck.py and its output (the median conventions on the
  acceptance calendars and on every run in #81's table, own code).
```

**Rerun.**
- `/usr/bin/python3 -I rule86.py` exits 0. Its output is byte-identical to the committed rule86-output.txt
  (sha256 d0a63338…), and identical under PYTHONHASHSEED 0, 1, 7, 123, 99999 and unset.
- Every line of the first version's output is still present (a sorted line comparison). The one exception is
  the script's own sha256 line, which is expected. The first version's two tied rows now appear in key order.
- The new blocks are [F3] median conventions, [F1] where A and E stop firing, [F1] A at each k_A, and [F6]
  the band by essay set.

**Findings.**
- **F1: CLOSED.**
  - The §3.8 edges match my own probe (probe86_edges-output.txt):
    - taxing 5.00, Publius apportionment 6.67, Publius armies 18.67, Publius I.2 6.67, Publius I.3 21.78;
    - House elections 14.18, Brutus I.8 8.00, Madison I.2 39, apportionment 41;
    - the E edges are 0.94, 0.32, 1.00, 0.34, 1.21, 7.80, 4.00, 26 and 27.33.
  - The k_A table follows from those edges. The "rebuilt" intervals (up to 21.78) and the "kept" interval
    (above 14.18) together cover every k_A from 4.3 to 41. So "no k_A does what E k 3 does" holds over the
    whole range, not just at the grid points.
  - The tie is disclosed, and k_A is moved to 10. Reasons 2 to 4 are rewritten in RESULTS §1 and AMENDMENT §5.
  - The new claim that E at k 3 leaves const-p027 at 0.82 under Publius-as-one (9 : 3 : 56, unfired) checks.
- **F2: CLOSED.**
  - All nine X rows in rule86-output.txt equal my probe86_adv output in every column I ran: I, a5, a10, b28,
    e3, f5 and g75.
  - The added columns c5 and e+3 in RESULTS §3.4 equal the script's output, cell by cell.
  - E's weak points are stated in RESULTS §1 and §4, in AMENDMENT §5 and §6, and in one sentence for Will (X1).
- **F3: CLOSED, with residual R1.**
  - The convention is named in L2 and in rows a and f.
  - My own code reproduces the §3.9 table on A2, A3, A9 and X7. It also gives A1, A7 and A8 unchanged under all
    three conventions: under the lower median, a5 fails A3 and A9, and f5 cuts the seven-date taxing run to 5.
  - The safe ranges match.
- **F4: CLOSED.**
  - Pictures, under one dash per full week (dashes = whole weeks in the gap; essays under a week apart side by
    side):
    - Madison 82 : 1 : 3 : 3 : 1 is 11 dashes, then five X side by side;
    - Hamilton 15 : 16 : 4 : 1 : 3 : 3 is 2, 2, then five X;
    - Brutus 56 : 14 : 7 : 7 : 7 : 7 is 8, 2, 1, 1, 1, 1.
  - I counted them by script: 6, 7 and 7 X, and every dash count matches.
  - The clause and section grains are named. The Publius-as-one condition is stated. The k = 5 knife edge is
    said plainly, and way 2's two problems ("below about twenty", "above about fourteen") match 21.78 and 14.18.
  - The owner's recommendation and the head's lean are labelled apart. No labels Will did not make up.
- **F5: CLOSED.** Ties are sorted by key, as shown above.
- **F6: CLOSED.** The [F6] block gives 17 runs in 15 essay sets, 10 runs and 8 sets in 0.50-0.66. That agrees
  with my count: the triple of 0.66 is one set.

**What remains (wording only; no rerun needed):**
- **R1 (F3 residual; moderate-minor).** "At k 10, a gives the same counts under all three conventions"
  (AMENDMENT §2; RESULTS §3.9: "At k 10 every convention gives the same counts") is true on the acceptance
  calendars only. On #81's table, a at k 10 differs by convention on 7 runs across readings
  (probe86_recheck-output.txt):
  - Hamilton Article I section 3 (107 : 1 : 81; later gaps 1 and 81) has 4 looks under the mean and the upper
    median, and 3 under the lower. Under the lower median, then, a at k 10 cuts the section-grain four-look
    stands from 10 to 9, below #64's floor. This happens in W1, disputed dropped and shown only.
  - Madison on House elections (78 : 1 : 10) has 3 looks under the mean and the lower median, and 4 under the
    upper, at a share of 0.88.
  - Hamilton on treaties, shown only (15 : 6 : 1), has 4 looks under the mean and the upper median, and 3 under
    the lower.

  The governing numbers do not move, because L2 now fixes the mean-of-middle convention. But the sentence
  should be scoped to the acceptance calendars, with one line added: "on #81's table the convention still
  moves Article I section 3 (four or three) and House elections (three or four) at k 10, and E needs no
  convention". This is one more point for E.
- **R2 (minor).**
  - AMENDMENT §5 and RESULTS §7 say "Option E at k = 3 **remains** the head's lean". As briefed, the head's
    lean was A, and AMENDMENT §1 says E is the head's lean "after the review". Say "is now the head's lean
    (changed from A after review)".
  - I cannot verify that the head said this. The lead should confirm the attribution, since only the head's
    own words make it the head's lean.
  - Trivial: §3.9 and AMENDMENT §2 give the lower-median safe range as "5.01-60". 60 is the scan's cap; the
    true edge is 82 (Madison's lower median of later gaps is 1).

Recheck verdict: F1-F6 CLOSED. R1 and R2 remain as wording points for the owner. Neither changes a governing
count or the recommendation.

REVIEW (recheck): pass with changes (2 wording residuals, R1-R2)
records/runs/20261028-look-counting-rule/review.md
