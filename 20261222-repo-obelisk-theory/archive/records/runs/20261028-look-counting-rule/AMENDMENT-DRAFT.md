# Amendment draft: counting a writer's looks by their spread in time (tracker #86)

```text
NOT IN FORCE. A draft amendment, pending Will's answer to queue item 34
  (records/runs/20261027-head-batch-7/REPORT.md §2). Nothing here is adopted, and nothing binds a run.
tracker: #86   owner: quintus-prime (second instance)   reviewer: as the issue names (never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011, HEAD 675bdb3; the owner commits nothing
amends (when and only if put in force):
  - #64 records/runs/20261027-real-motion-scope-v2/SCOPE-V2.md §2 "Unit" (the look and window definitions) and
    §4 S0 ("the look rule");
  - #43 records/runs/20261027-real-motion-scope/SCOPE.md §1.1 (the Look, Clock and Window bullets).
  Neither file is edited. Each stays the standing record of everything this draft does not change.
evidence: rule86.py over #81's corpus-metadata.json (output rule86-output.txt) and RESULTS.md here; #82
  RESULTS.md §1, §6, §7 and review.md with its Recheck. Desk only: no reader call, no web request, no simulation.
status of the drawing rule: unselected (tracker #8). W-030's rule stays a declared synthetic law.
first version: committed by the head at 50baf22.
review: starscream, review.md (committed at b91693c): PASS WITH CHANGES, 6 findings (F1 major, F2-F3 moderate,
  F4-F6 minor), with the probes beside it as review-probe-*.
this version: all six applied, each marked [F1]-[F6]. rule86.py was extended (the median convention named;
  Option A over its constant; the reviewer's calendars X1-X9; the deduplicated band count; ties sorted by
  key) and rerun. Its output is now byte-identical under any PYTHONHASHSEED, and no seed remains [F5].
```

Three layers are kept apart, as in #43 and #64. **Ruled** is Will's words. **Found** is what a count or a run
showed, with its record. **Proposed** is this draft, and it binds nothing.

## 0. What is amended, and why (Found)

**The current text.**
- #43 §1.1: "**Look** = one dated piece by that writer that contains at least one paragraph on that subject."
  "**Clock** = the piece's date as the source gives it. Two pieces of one cell with the same date are one look,
  not a window of zero length (proposed)." "**Window** = two consecutive looks of one cell."
- #64 SCOPE-V2 §2: "A *look* is one dated piece of that writer with at least one paragraph on that subject; its
  place is the mean of the paragraphs' placements. A *window* is two consecutive looks." §4 S0 freezes "the look
  rule" without stating one beyond this.

**Why it needs a rule.** #82 put #78's made-up writers on the dated calendars of the corpus's only two six-look
clause runs.
- Hamilton on the taxing power (gaps 15 : 16 : 4 : 1 : 3 days) cost little.
- Madison on the apportionment of representatives (82 : 1 : 3 : 3 : 1) blinded the test. One window carries 82
  of the run's 90 days, and the rule fitted at a free pace then imitates almost any arrival.
- The reviewer's look-number probe showed that the blindness does not rest on the dated-time drift check (#82
  RESULTS §6.3).

The head's pick (#82 RESULTS §7, recorded as the head's): count looks by their spread in time, under a rule fixed
before any essay is read, so that a lone early essay followed by a long silence is set aside. The reviewer
showed that the supply depends on how "a long silence" is worded (#82 review.md, F3 and Recheck R2).

## 1. The amended text (proposed; NOT IN FORCE)

Two operative options are written out exactly, and every other clause is common to both.
- **Option A** was the head's lean when this draft was briefed.
- **Option E** is the owner's recommendation. After the review it is also the head's lean, pending Will, with
  its weaknesses stated beside it (§5) [F4].

**L1. Dated run.** A stand's dated run is its distinct dates in increasing order: the source's date for each
piece, as #43 §1.1's clock, with same-date pieces forming one date. A gap is the whole number of days between
two successive dates of the run.

**L2. The set-aside clause** (applied once, to the first date only):
- **Option A (the head's earlier lean; "compare the first gap with the later ones", median reading).** If the
  run has at least three dates and its first gap is at least **k_A = 10** times the median of its other gaps,
  the first date's pieces are set aside.
  - [F3] The median of an even number of gaps is the mean of the two middle gaps.
  - [F1] The first version had k_A = 5. That sits exactly on a tie with Hamilton's real taxing run
    (15 = 5 × 3), so one day's shift of Federalist 12 decides it. k_A = 10 lies inside the range (5, 41] in
    which A keeps Hamilton at six on #82's calendar and at seven on #81's. No k_A matches Option E (§5).
- **Option E (owner's recommendation, and the head's lean after review, pending Will [F4]; "compare the first
  gap with the longest later one").** If the run has at least three dates and its first gap is at least
  **k_E = 3** times the longest of its other gaps, the first date's pieces are set aside.

  In words: the first essay is left out only when the silence after it is at least three times longer than
  any silence that follows.

Nothing else is set aside. The clause is not repeated on what remains, and it does not look at the run's end.

**L3. Looks and windows.** Each remaining date is one look. Its place is the mean of the placements of the
paragraphs on that subject, over all pieces of that date (unchanged from #64 §2). A window is two successive
looks among those counted. So after a set-aside, the first window runs from the second date to the third.

**L4. Dates only, and when.**
- The clause reads dates and nothing else: no placement, no text, no reader output, no side.
- It is applied at S0, in the commit that freezes the stand list, before S1 buys anything.
- A set-aside piece is listed in the frozen stand list as set aside, with its date. Its paragraphs are not
  read for the motion test. If S1 or the sign test reads it for another purpose, that reading does not enter
  any motion check, fit or decision.

**L5. The constant is frozen with the clause.** k_A or k_E is written in the S0 commit beside the clause. A
change of wording or constant after any placement of any essay in the population exists is a new protocol
version. The run under the old version is still reported.

**L6. Trimming (#81 D6) comes after L2.** A stand with more counted looks than the design's L may be shortened
to L of its counted looks, choosing looks whose pieces no other selected stand uses.
- **For the relaxed bar of W-032** (Ruled: "three hundredths only with five looks in a row"), a trimmed stand
  counts only if its kept looks are consecutive among its counted looks.
- Which of "five dated essays" or "five steps between six" the ruling means stays Will's open question (#43
  §2.5, §7 question 6). This amendment does not answer it.

**L7. Reported beside every stand, never used to filter** (beyond L2):
- the set-aside piece, if any, with its date and the days of silence after it;
- the number of the same writer's dated pieces on any subject inside that silence;
- the longest window's share of the counted span (the longest gap divided by the sum of the counted gaps).
  #82 measured this share twice only: 0.41 (Hamilton, little cost) and 0.91 (Madison, blind).

**L8. Sensitivity, printed beside the governing count and never governing.** The supply under every date a look
(#81 as frozen), under the other option of L2, and under the fixed thresholds of 28 and 60 days (§2, b).

**L9. The S0 stop applies to the counted supply.** #64 S0's stop, NO RESULT when the population is smaller
than the smallest N that counts in the pilot, is read on stands counted under L2 and L6. The smallest N that
counted in #64's pilot is 10 stands of four looks (default pool, a hundredth).

**What does not change.**
- #64's checks W, M, G1 and G2 apply to the counted looks and windows: M from the first counted look to the
  last; G1's degrees of freedom 2L − 4, with L counted.
- The pace is fitted per stand from its counted windows only.
- The bridge premise (#64 §0) and every ruling quoted in #64 §0 stand as written.

## 2. The candidate wordings (exact; all run by rule86.py)

Notation: a run's gaps are g₁, …, g_{n−1} (days), and the rest means g₂, …, g_{n−1}. Every wording is a function
of the dates alone and can only lower a stand's look count.

| | wording | constants tried | what it does |
|---|---|---|---|
| a | set the first date aside if n ≥ 3 and g₁ ≥ k · median(rest) [F3: the mean of the two middle values when their number is even] | k = 3, 5, 10 (and 4.3-41 in §5) | lead only, relative |
| b | set the first date aside if n ≥ 3 and g₁ ≥ D days | D = 28, 42, 60 | lead only, fixed days |
| b′ | split the run at every gap ≥ D days; keep the longest part (earliest on a tie) | D = 28, 42, 60 | anywhere, fixed days |
| c | a date opens a new look only if the gap before it is ≥ f · max gap; otherwise it joins the previous look (a cluster) | f = 4, 5, 6, 10% | merges, relative (#82 owner's example) |
| d | a look is a maximal cluster of dates whose successive gaps are under d days | d = 2, 4, 7 | merges, fixed days |
| e | set the first date aside if n ≥ 3 and g₁ ≥ k · max(rest) | k = 2, 3, 5 | lead only, relative (the reviewer's lead_vs_max) |
| e+ | e, then also set the last date aside if its gap ≥ k · max(other gaps) | k = 3 | both ends, relative |
| f | split the run at every gap ≥ k · median(all gaps) [F3: same convention]; keep the longest part | k = 5, 10 | anywhere, relative |
| g | while the longest gap exceeds s of the run's span, cut there and keep the side with more dates (the later on a tie) | s = 60%, 75% | anywhere, aimed at #82's mechanism |

A cluster's look date is the mean of its dates, which is used for the gaps printed in rule86-output.txt only.

**[F3] The median convention matters for a, and less for f** (rule86-output.txt, "[F3] MEDIAN CONVENTIONS").
Look counts on Madison (A2), Hamilton's #82 calendar (A3), the slower Hamilton (A9) and #81's seven-date taxing
run:

| convention | a, k 5 | a, k 10 | f, k 5 | safe range for a (#82 pair; with #81's seven dates) |
|---|---|---|---|---|
| mean of the two middle (used here) | 5 / 6 / 6 / 6 | 5 / 6 / 6 / 7 | 5 / 6 / 6 / 7 | 4.29-41; 5.01-41 |
| lower of the two | 5 / **5** / **5** / 6 | 5 / 6 / 6 / 7 | 5 / 6 / 6 / **5** | 5.01-82; 5.01-82 (the scan's cap was 60; the true edge is 82) [recheck R2] |
| upper of the two | 5 / 6 / 6 / 6 | 5 / 6 / 6 / 7 | 5 / 6 / 6 / 7 | 3.76-27.3; 5.01-27.3 |

Under the lower-median convention, a at k 5 reads Hamilton as five and fails acceptance case A3, and f at k 5
cuts #81's taxing run to five. At k 10, a gives the same counts under all three conventions on the acceptance calendars only [recheck R1]: on #81's table, Article I section 3 (107 : 1 : 81) falls from four looks to three under the lower median (section-grain runs of four or more then 9, below the floor of 10) and House elections rises from three to four under the upper median; the draft fixes the mean-of-middle convention, so the governing numbers stand. Option e needs no median convention at all [recheck R1].
Repeated application of a and e was also run as a sensitivity check.

**Windows on #82's pair**, over the constants for which Hamilton (15 : 16 : 4 : 1 : 3) stays at six and Madison
(82 : 1 : 3 : 3 : 1) becomes the five-look burst 1 : 3 : 3 : 1 (rule86-output.txt, PARAMETER WINDOWS):

| wording | constant window | outside it |
|---|---|---|
| a | k from 4.29 to 41; [F1] (5, 41] if #81's seven-date taxing run must also keep Federalist 12 (at k = 5 exactly, 15 = 5 × 3 sets it aside) | below 4.29 Hamilton's first essay goes too (five looks) |
| e | k from 0.94 to 27.3 | |
| b | D from 16 to 82 days | |
| b′ | D from 17 to 82 days | |
| f | k from 4.01 to 27.3 | |
| g | s from 41.03% to 91.11% | |
| c | never: Madison is never 5 (6 or 4 below f = 3.66%, 2 above it) | Hamilton 6 and Madison 2 for f from 3.66 to 6.25% (the #82 owner's example); Hamilton 5 or fewer above 6.25% |
| d | never: d = 2 to 3 gives Hamilton 5 and Madison 4; d ≥ 4 gives Madison 2 | |

## 3. What each wording does (Found; rule86-output.txt)

**#81's primary reading (W1, omitted anchors in): usable stands, trimmed (exact), at four / six looks.**

| wording | clause | section | runs whose count changes (W1) |
|---|---|---|---|
| every date a look (#81) | 7 / 2 | 10 / 4 | none |
| a, k 3 · 5 · 10 | 6 / 1 | 10 / 4 | Madison apportionment 6 → 5; House elections 4 → 3; armies 5 → 4; Madison I.2 8 → 7; Brutus I.8 7 → 6 (k 3, 5); Hamilton taxing 7 → 6 (k 3, and k 5 only by the tie 15 = 5 × 3 [F1]) |
| b, 28 · 42 · 60 days | 6 / 1 | 9 / 4 | Madison apportionment 6 → 5; House elections 4 → 3; Madison I.2 8 → 7; Hamilton I.3 4 → 3; armies 5 → 4 at 28 only; Brutus I.8 7 → 6 at 28 and 42; Hamilton taxing keeps 7 |
| b′, 28 · 42 · 60 days | 6 / 1 | 9 / 4 | as b, except Hamilton I.3 4 → 2 and Brutus I.8 keeps 7 at 60 |
| c, 4 · 5 · 6% | 4 / 1 | 8 / 3 | Madison apportionment 6 → 2, Madison I.2 8 → 2, armies 5 → 3, House elections and Hamilton I.3 4 → 3 |
| d, 2 · 4 · 7 days | 4 · 1 · 0 / 1 · 0 · 0 | 7 · 3 · 2 / 2 · 2 · 1 | everything with gaps of a few days collapses |
| e, k 2 · 3 · 5 | 6 / 1 | 10 / 4 | as a, except Hamilton taxing keeps 7 and Brutus I.8 keeps 7 at k 5 |
| f, k 5 | 6 / 1 | 10 / 4 | as e (k 3) in W1 |
| g, 60% | 5 / 1 | 9 / 4 | also cuts the 3 : 8 : 21 runs (necessary and proper, supremacy, Article VI) to two |
| g, 75% | 6 / 1 | 10 / 4 | as e (k 3), except Brutus I.8 keeps 7 and House elections falls to 2 |

Under every relative set-aside wording (a, e, f, g at 75%), the section-grain four-look supply stays at exactly
the floor of 10. Fixed day thresholds and g at 60% put it at 9, below the floor. At clause grain every wording
leaves at most 6, below the floor.

**Sensitivity readings that change the picture** (§3 of RESULTS.md has every reading):
- **Shown anchors only.** Hamilton's taxing run loses Federalist 21 and becomes 31 : 4 : 1 : 3 : 3, a small
  copy of Madison's shape. Every relative set-aside wording then sets Federalist 12 aside, and the
  clause-grain six-look supply falls to **0**.
- **Publius as one writer (W2).** On apportionment (20 : 62 : 1 : 3 : 3 : 1) two early essays precede the
  silence.
  - Lead-only wordings keep the 62-day window, so 0.69 of the span stays in one window.
  - Option A, single pass, sets aside the first of the two and leaves 62 : 1 : 3 : 3 : 1: the share **rises to
    0.89**, close to Madison's 0.91.
  - The same happens on armies (0.47 → 0.88), on Article I section 2 (0.64 → 0.83) and on Article I section 3
    (0.52 → 0.89).
  - In W1, Option A at k 5 raises Hamilton's taxing share from 0.38 to 0.59. [F1] That holds at k 5 only,
    by a tie (15 = 5 × 3); above 5 it keeps Federalist 12.
  - [F1] Over its constant: A rebuilds a share of 0.88-0.89 in two of these runs (armies for k_A up to 18.67,
    Article I section 3 up to 21.78), and in apportionment and Article I section 2 (0.89, 0.83) up to 6.67.
  - Option E sets the first essay aside only when every later silence is at most a third as long, so it never
    leaves behind a silence comparable to the one it removed. The share can still rise when what remains is
    short and uneven: House elections, 0.88 → 0.91, at three looks, below four. Wordings f and g remove the W2
    cases.
- **Repeated application of Option A** (k 5) erodes Hamilton's taxing run to five looks, so the clause-grain
  six-look supply falls to 0. Repeating Option E changes nothing in any reading.

## 4. Interactions

**With W-032's "five looks in a row"** (Ruled; its open reading in #43 §2.5).
- Under Option E (W1), the clause runs with five or more counted looks in a row are Hamilton on the taxing
  power (7), Madison's apportionment burst (5) and Hamilton on treaties (5). Three are usable at five essays,
  one at six.
- At section grain, 4 are usable at five and at six.
- So Madison's burst meets the relaxed bar only if "five looks" means five dated essays. If it means five
  steps, as #29's measurement did, it does not.
- Trimming can skip a look. L6 therefore requires consecutive counted looks for the relaxed bar. Without that,
  the clause-grain four-look count is 6, and with it 5 (§3 of RESULTS.md).

**With #64's per-writer checks.**
- Windows need successive looks. Under L2 the first counted window starts at the second date, so a stand set
  aside to four looks has three windows. G1's degrees of freedom drop from 2L − 4 to 2L − 6 relative to the
  uncounted run.
- M then measures from the second date. Under W-030's rule the set-aside window is the one that would carry
  the most motion, which is exactly why it dominates the fit. Setting it aside trades the largest predicted
  displacement for a pace that the burst itself must show.
- Whether a five-essay burst over eight days shows visible motion depends on how many days make one unit of
  the rule's time. #82 could not defend a conversion and held the span fixed (#82 predictions §1.2). Under that
  convention, 1 : 3 : 3 : 1 (longest gap three times the shortest) is a milder shape than Hamilton's
  (sixteen times), which cost little. **The burst was not run** (#82 §8).
- The merging wordings (c, d) would change what a look's place is: the mean over several essays, possibly
  across days of motion. That moves within-cluster motion into the blur, which the blur study (S1) measures
  within one essay, not across a cluster. That is one reason they are not proposed.

**With the S0 stop and with conditions (a) and (b).**
- The clause-grain supply under any wording is below #64's floor, so S0 would stop there. At section grain the
  relative set-aside wordings keep exactly 10.
- The rule reads dates, not positions. So it cannot select stands by where they sit or by the answer. But the
  stands it keeps are known by name now: all ten section-grain stands at four looks are 7 defenders and 3
  opponents under every relative wording. Choosing among wordings after seeing this list is selection on
  names and dates, not on outcomes. It should be recorded as such.

## 5. The head's pick and the owner's recommendation

**The head's lean, as briefed (the head's, not the owner's).** Option A, comparing the first gap with the later
gaps, "because it needs no day constant and reads Madison as a five-look burst and Hamilton as six".

**[F4] The head's lean after the review (the head's, pending Will).** Option E at k = 3 is now the head's lean, changed from option A after this review (the head confirms: its lean as briefed was A, the median rule) [recheck R2].
Its weaknesses, below, are stated beside it.

**What the tables show** (the owner's reading, rewritten after review F1; rule86-output.txt, "[F1]" blocks):
1. **Same supply.** On the primary reading, A at k 3, 5 or 10 and E at k 2, 3 or 5 give the same usable supply
   at both grains: 6 / 1 by clause and 10 / 4 by section. The choice therefore does not move #64's numbers. It
   moves which essays are counted and what shape is left.
2. **[F1] What the head's stated reason says, at every k.**
   - #82 §7 says Hamilton's first gap of 15 days "is no lone silence beside his second of 16". That is a
     comparison with the longest later gap, which is E's arithmetic.
   - A agrees with that reason only above k_A = 5. At k_A = 5 the test is a tie (15 = 5 × 3, the median of his
     later gaps being 3), and one day's shift in Federalist 12's date decides it (the reviewer's X5, X6). Below
     5, A sets Federalist 12 aside, and below 4.29 it reads #82's six-date Hamilton calendar as five.
   - Above 5, A keeps Federalist 12, and its repeated form stops eroding Hamilton above 5.33. The first
     version's "A drops the essay the reason keeps" and "repeated, A erodes Hamilton" hold only at or below
     those settings.
3. **[F1] Why no k_A does what E at k 3 does** (the narrower form of the first version's reason 3):
   - For any k_A up to 21.78, A rebuilds a Madison-like share of 0.88-0.89 in two runs with Publius counted as
     one writer: armies (28 : 1 : 2 : 1 : 28) up to 18.67, and Article I section 3 (98 : 3 : 6 : 1 : 81) up to
     21.78. Apportionment (20 : 62 : …) and Article I section 2 also rise to 0.89 and 0.83 up to 6.67. Each
     time it sets aside the first of two early essays and leaves the later long silence in place.
   - For any k_A above 14.18, A keeps Madison's House elections run (78 : 1 : 10) at four looks, with 0.88 of
     its span in one window, inside the main four-look supply. E at k 3 sets that essay aside. Between 14.18
     and 21.78 both happen.
   - So at every k_A tried from 4.3 to 41, A differs from E at k 3 on 4 to 13 runs across the readings, and
     leaves at least one run of four or more looks with a share of 0.80 or more that E does not.
   - E at k 3 leaves one such run itself: Publius as one writer on const-p027 (9 : 3 : 56), with a lone last
     essay (0.82). Neither A nor E looks at the end of a run.
4. **[F1] Safe ranges.** On #82's pair E's range is k from 0.94 to 27.3. A's is 4.29 to 41, and (5, 41] once
   #81's seven-date run must also keep Federalist 12, under the mean-of-middle convention (it moves under the
   others, [F3] §2). A constant of 3 sits far inside E's range. Changing k_E from 2 to 5 changes one W1 run
   (Brutus I.8, 6 or 7).
5. **Neither option handles a silence that is not at the start**: two early essays before the silence (W2
   apportionment), a lone last essay, or two bursts. Wording f (split at a silence five times the run's median
   gap, keep the longest part) handles all three in A4–A6 (RESULTS §3.4) and equals E on the primary reading.
   It is the fallback if Will or the head wants silences anywhere treated alike. Its safe range on #82's pair
   is narrower (k from 4.01 to 27.3), and it needs the median convention ([F3]).

**[F2] Where E does worse** (the reviewer's calendars X1-X9, run through rule86.py's own functions; RESULTS
§3.4):
- **E's choice depends on the last gap of the run.**
  - X1 is Madison's calendar with one more essay four weeks after the burst (82 : 1 : 3 : 3 : 1 : 28). E keeps
    the lone essay, because 82 < 3 × 28, and the share stays 0.69.
  - A sets it aside but leaves 0.78. Only f handles X1 (5 looks, 0.38).
  - Likewise Brutus I.8 would keep Brutus I under E if any later gap were 19 days or more (56 < 3 × 19).
  - This is Madison's own shape, so it is the important one.
- **E fires on short silences in dense runs.**
  - X3 is one week, then every two days. E sets the first essay aside although its share is 0.47; A at 5 or 10
    keeps it.
  - X4 is 9 : 1 : 3 : 1 : 2. E sets aside a nine-day "silence"; A at 10 keeps it.
- **E can leave a Madison-like share.** "Never leaves behind a silence comparable to the one it removed" is
  true in days, but the mechanism #82 measured is the share.
  - X9 (30 : 10 : 1 : 1): E leaves 10 : 1 : 1, with a share of 0.83.
  - House elections: 0.88 → 0.91, at three looks.

**Owner's recommendation (the owner's, not the head's):** Option E with k = 3, as the operative clause.
- Wording f at k = 5, with the convention named, is the alternative if the W2 reading is ever used, or if X1's
  shape is judged worse than E's dense-run cases.
- The report in L7 (the longest window's share) is what shows any remaining Madison-like run, including X1-
  and X9-like ones.

## 6. Acceptance for the clause itself (desk checks, all met by Option E; Found in rule86-output.txt)

Before this amendment is put in force, the adopted clause must, on the made-up calendars of RESULTS §3.4:
- A1 (even weekly) and A8 (even, every two days): keep every date;
- A2 (Madison's shape): give 5 looks, 1 : 3 : 3 : 1;
- A3 (Hamilton's shape): give 6 looks;
- A7 and A9 (A2 and A3 with every gap tripled, a slower writer with the same shape): give the same as A2 and
  A3.

Option A at k 5 and 10, Option E at k 2, 3 and 5, f at k 5 and 10, and g at 60% and 75% meet all five,
under the mean-of-middle median.
- Option A at k 3 fails A3.
- [F3] Under the lower-median convention, Option A at k 5 fails A3 (and A9): the later gaps 16, 4, 1, 3 give
  3, and 15 ≥ 5 × 3. At k 10 it passes under every convention.
- b and b′ fail A9 at 28 and 42 days. Any fixed threshold fails for some slower copy of Hamilton's calendar.
- c fails A2.
- d fails A2, A3 and A8.

**Declared residuals, not acceptance criteria.**
- For a lead-only clause, A4 (two early essays), A5 (lone last essay) and A6 (two bursts) keep a window
  carrying 0.69-0.91 of the span.
- [F2] For Option E in particular:
  - X1 (Madison plus a late essay) keeps the lone essay, at a share of 0.69;
  - X9 leaves a share of 0.83;
  - X3 and X4 lose a first essay after a silence of a week or nine days;
  - in #81's table, const-p027 with Publius as one writer keeps a lone last essay, at 0.82.
- L7's share report is how a remaining case is seen. A clause that passes A2 has not been shown to remove the
  blinding shape in general.

## 7. Not in this draft

- **The synthetic check of the counted calendars.** #64 S5 (the twin at the real starts, date gaps and
  measured blur) is where the counted calendars are tried. It must run on the calendars as counted under L2.
  Under Option E, 10 of the 17 runs with four or more counted looks sit at longest-window shares of
  0.50-0.66. [F6] Counted by distinct sets of essays, that is 8 of 15: the clause runs on necessary and proper
  and on supremacy, and the section run on Article VI, are the same four essays. Other runs overlap in part:
  armies lies within Article I section 8, and apportionment within Article I section 2. Either way the band
  lies between the two shares #82 measured (0.41 and 0.91), and no run has measured it.
- **The five-look burst** (Madison as 1 : 3 : 3 : 1). #82 §8 lists it as not run.
- **Any check that a set-aside essay differs in content.** The clause replaces a judgement of content ("the
  early essay touches the clause in passing") with a proxy from dates. Madison wrote 18 other essays during
  his 82-day silence on apportionment (Publius 43), and Brutus wrote 3 during his 56 days. So the silence is a
  silence on the subject, set by the order in which the series took up topics, not a pause by the writer.
  Whether the proxy matches the content can be checked only by reading, and the rule must come before any
  reading.
- Any edit to #43's SCOPE.md or #64's SCOPE-V2.md, any reader call, any spending.
