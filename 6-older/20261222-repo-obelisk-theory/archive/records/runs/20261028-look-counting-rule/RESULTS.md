# Results: the look-counting rule, candidate wordings and what each does to the supply (tracker #86)

```text
tracker: #86   owner: quintus-prime (second instance)   reviewer: as the issue names (never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011, HEAD 675bdb3; nothing committed by the owner
kind: desk only. No reader call, no web request, no spending, no simulation. One script over committed tables.
predictions: predictions.md, written by hand before rule86.py existed (not committed before the run, since the
  owner commits nothing; every number in it follows from #81's gap lists by arithmetic).
script: rule86.py, run as /usr/bin/python3 -I rule86.py > rule86-output.txt (Python 3.9.6), under 1 s.
  First version (committed at 50baf22): rule86.py sha256 db95bd9d…, output 1a863337… (that output was
  reproducible only under PYTHONHASHSEED=0, review F5).
  [F5] This version: rule86.py sha256 9709ba38…, rule86-output.txt sha256 d0a63338…. The output is identical
  under PYTHONHASHSEED 0, 1, 5, 7, 99, 123 and unset; ties are sorted by key and no seed remains. It imports, unchanged:
  - #81's count81.py (sha256 822161b1…, as #81 records) and corpus-metadata.json (sha256 0f6d08b5…, as #81
    records);
  - #82's reviewer probe review-probe-supply82.py (starscream; sha256 594eafd3…). Its printed table is captured
    and checked against its committed output.
status: complete as a desk count. AMENDMENT-DRAFT.md is NOT IN FORCE, pending Will's answer to queue item 34.
  Nothing is adopted. The drawing rule stays unselected (#8).
review: starscream, review.md (committed at b91693c): PASS WITH CHANGES, 6 findings. All six are applied here,
  in AMENDMENT-DRAFT.md and in rule86.py, each marked [F1]-[F6]. The counts the review reproduced are
  unchanged; rule86.py only gained sections and the F5 tie order.
```

## 1. In plain words

#82 found that the timing of a writer's essays matters. Madison's calendar on the apportionment of
representatives blinds the six-essay test: one essay, nearly twelve weeks with nothing on that clause, then
five essays in eight days. Hamilton's on the taxing power costs little: a fortnight apart, then every few days.
The head's pick is to count essays by their spread in time, under a rule fixed before any essay is read, and to
set aside a lone early essay followed by a long silence. This run wrote that rule out in nine exact ways, with
three or four settings each. It applied every one by code:
- to the two calendars #82 tried;
- to every run of four or more dated essays in #81's count, by single clause and by whole section, under
  #81's main reading and its three alternative readings;
- to nine made-up calendars built to break the rule.

What it found:
- **Every wording that sets the first essay aside by comparing silences reads Madison as a five-essay burst**
  (gaps 1 : 3 : 3 : 1) **and Hamilton as six**, for a wide range of settings. The wordings that lump bunched
  essays into one look read Madison as two (the #82 owner's fraction rule) or collapse most runs (fixed burst
  windows). Fixed day thresholds work on these two calendars, but they treat a slow writer's normal gap as a
  silence (a slower copy of Hamilton's calendar loses its first essay).
- **The supply barely moves under the relative set-aside wordings.**
  - By whole section, 10 runs of four or more essays stay usable, exactly the smallest number that counted in
    #64's made-up test, and 4 of six or more.
  - By single clause, usable runs fall from 7 to 6 at four, and from 2 to 1 at six (only Hamilton on the taxing
    power).
  - Fixed day thresholds drop one more run by section (Hamilton on Article I section 3, 107 : 1 : 81), to 9,
    below that floor.
- **Option A (the head's lean when briefed: compare the first gap with the median of the later gaps) and Option E
  (compare it with the longest later gap) give the same supply on #81's main reading, but they differ in what
  they leave.** [F1] Rewritten after review, to hold at every setting of A, not at k 5:
  - **The tie at 5.** On Hamilton's real taxing run the median of his later gaps is 3, so A at k 5 meets
    15 = 5 × 3 exactly. One day's shift in Federalist 12's date decides it.
    - Below 5, A sets Federalist 12 aside, which the head's own reason in #82 §7 says is no lone silence.
    - Above 5, A keeps it, as E does.
    - The first version's "A drops Federalist 12" and "repeated, A erodes Hamilton to five" hold only at or
      below 5 (5.33 for the repeated form).
  - **What survives, in a narrower form.** No setting of A does what E at k 3 does:
    - for any setting up to 21.8, A rebuilds a share of 0.88-0.89 in one window in two runs with Publius counted
      as one writer (armies, and Article I section 3), by setting aside the first of two early essays;
    - for any setting above 14.2, A keeps Madison's House elections run (78 : 1 : 10) at four looks with 0.88 in
      one window, inside the main supply, where E sets its lone essay aside.
  - E's safe range on #82's pair is 0.94 to 27.3. A's is 4.29 to 41, and (5, 41] once #81's seven-date taxing run
    must also keep Federalist 12.
- **[F2] Where E does worse.** These are the reviewer's made-up calendars, run through this script's own wording
  functions:
  - With one more essay four weeks after Madison's burst (82 : 1 : 3 : 3 : 1 : 28), E keeps the lone essay,
    because 82 < 3 × 28. Only the split rule f handles it.
  - E sets aside a first essay after only a week, or nine days, in a dense run, where A keeps it.
  - E can leave a share of 0.83 (30 : 10 : 1 : 1): it removes the longest silence, not the dominant share.
- **Two fragilities remain whatever the wording.**
  - Hamilton's taxing run, the only six-essay clause run left, depends on one essay: if #81's hidden anchors are
    not counted, Federalist 21 drops out. His run then becomes a small copy of Madison's (31 : 4 : 1 : 3 : 3),
    and the clause-level six-essay supply is zero.
  - Under the recommended wording, 10 of the 17 runs with four or more counted essays have their longest window
    at 0.50-0.66 of the span, between the two shapes #82 measured (0.41, little cost; 0.91, blind). [F6] Counted
    by distinct sets of essays, that is 8 of 15: three of the runs are the same four Hamilton essays. No run has
    measured that middle band.
- **The silences are silences on a subject, not pauses by the writer.** Madison wrote 18 other essays during his
  82 days (Publius 43), and Brutus 3 during his 56. The rule therefore stands in for a judgement about content
  ("the early essay touches the clause in passing"), which dates cannot check.

## 2. What was run

- **Gate G1 (passed).** With every distinct date a look, rule86.py reproduces #81 §3.1 and §3.3 in all eight
  readings: clause and section grain under W1, W2, disputed dropped and shown anchors only, for all stands,
  usable whole (literal) and usable trimmed, at four and six looks. Its exact trimmed search equals #81's
  greedy in every cell.
  - **Disclosed slip.** My hand list of expected values first had 5 for section, shown anchors only, at six
    looks. #81's count-output.txt line 180 says 4. #81's §3.1 has no such row, and the slip was mine. The gate
    stopped the first run. The value was corrected to #81's and noted in the script.
- **Gate G2 (passed).** The 18 gap lists built from the json equal the reviewer's hand-typed RUNS in
  review-probe-supply82.py. Its lead_vs_max(3), lead_vs_median(5) and fraction(5%) give the same counts as
  wordings e(3), a(5) and c(5%) here, and its printed table equals its committed output.
- **The wordings** (exact text in AMENDMENT-DRAFT.md §2):

  | | wording | settings |
  |---|---|---|
  | a | first gap vs the median of the later gaps [F3: for an even number, the mean of the two middle] | 3, 5, 10; 4.3-41 in §3.8 |
  | b | first gap vs a fixed number of days | 28, 42, 60 |
  | b′ | split anywhere at a fixed number of days, keep the longest part | 28, 42, 60 |
  | c | merge, against a fraction of the longest gap | 4, 5, 6, 10% |
  | d | merge bursts under d days | 2, 4, 7 |
  | e | first gap vs the longest later gap | 2, 3, 5 |
  | e+ | e at both ends | 3 |
  | f | split anywhere at k times the run's median gap (same convention), keep the longest part | 5, 10 |
  | g | no window may carry more than s of the span | 60, 75% |

  The repeated forms of a(5) and e(3) were run as a sensitivity check. Every wording reads dates only and can
  only lower a count.
  - [F3] The median convention is now named in the code (`med`). The default, used for every table, is
    Python's `statistics.median`: the mean of the two middle values. The lower and upper conventions were rerun
    for a and f on the acceptance cases (§3.9).
- **Added after review:**
  - §3.8, A over its constant against E at k 3 [F1];
  - the reviewer's calendars X1-X9 [F2];
  - §3.9, the median conventions [F3];
  - the band count deduplicated by essay set [F6];
  - ties sorted by key [F5].
- **Trimming** follows #81's semantics (D6): a stand longer than k may keep k of its counted looks whose
  essays no other kept stand uses. Exact and greedy counts are both printed. They differ in one cell (d, 7 days,
  section, W2: greedy 3, exact 4). New here is "trimmed to consecutive looks", which matters for "five looks in
  a row".
- **Predictions.**
  - P1 (#82's calendars) held in every cell.
  - P2 (the hand reading of #81's table) held: clause six-look supply 1 under set-aside wordings and the
    fraction rule, 0 under bursts of four days or more; seven clause stands at four looks, six usable; Hamilton
    I.3 four under relative wordings and three under fixed ones; Brutus I.8 and Hamilton on armies as stated.
  - **Not predicted:** the shown-only six-look collapse to zero; the median reading creating Madison-like shares
    under W2; the repeated median reading eroding Hamilton.

## 3. Tables (rule86-output.txt)

### 3.1 #82's two six-look calendars

| wording | Hamilton (15 : 16 : 4 : 1 : 3) | Madison (82 : 1 : 3 : 3 : 1) |
|---|---|---|
| every date a look | 6 | 6 |
| a, median, k 3 | **5** (16 : 4 : 1 : 3) | 5 (1 : 3 : 3 : 1) |
| a, median, k 5 · 10 | 6 | 5 |
| b, fixed 28 · 42 · 60 days | 6 | 5 |
| b′, split at 28 · 42 · 60 days | 6 | 5 |
| c, fraction 4 · 5 · 6% | 6 | **2** |
| c, fraction 10% | 5 | 2 |
| d, bursts under 2 · 4 · 7 days | 5 · 4 · 3 | 4 · 2 · 2 |
| e, longest later, k 2 · 3 · 5 | 6 | 5 |
| e+, both ends, k 3 | 6 | 5 |
| f, split at 5 · 10 × median gap | 6 | 5 |
| g, no window over 60 · 75% | 6 | 5 |

### 3.2 Safe ranges on #82's pair (Hamilton 6, Madison 5)

| wording | settings that give Hamilton 6 and Madison 5 |
|---|---|
| a (median) | k from 4.29 to 41 |
| e (longest later) | k from 0.94 to 27.3 |
| b (fixed days) | 16 to 82 days |
| b′ (split, fixed days) | 17 to 82 days |
| f (split, × median) | k from 4.01 to 27.3 |
| g (share cap) | 41.03% to 91.11% |
| c (fraction) | none (Madison 2 for 3.66-6.25%, the owner's example window) |
| d (bursts) | none |
| [F1] a, also keeping Federalist 12 on #81's seven-date taxing run | k from 5.01 to 41 (at k 5 exactly, 15 = 5 × 3 sets it aside) |

### 3.3 Look counts per run, #81's main reading (W1, hidden anchors counted)

Columns: I every date; a3, a5; b28, b60; b′28; c5; d2, d7; e3; f5; g60, g75.

**Clause grain**

| run | gaps | I | a3 | a5 | b28 | b60 | b′28 | c5 | d2 | d7 | e3 | f5 | g60 | g75 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Hamilton, taxing | 15:16:4:1:3:3 | 7 | 6 | 6 | 7 | 7 | 7 | 7 | 6 | 3 | 7 | 7 | 7 | 7 |
| Madison, apportionment | 82:1:3:3:1 | 6 | 5 | 5 | 5 | 5 | 5 | 2 | 4 | 2 | 5 | 5 | 5 | 5 |
| Hamilton, armies | 28:1:2:1 | 5 | 4 | 4 | 4 | 5 | 4 | 3 | 3 | 2 | 4 | 4 | 4 | 4 |
| Hamilton, treaties | 3:12:6:1 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 4 | 2 | 5 | 5 | 5 | 5 |
| Hamilton, necessary and proper | 3:8:21 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 3 | 4 | 4 | 2 | 4 |
| Hamilton, supremacy | 3:8:21 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 3 | 4 | 4 | 2 | 4 |
| Hamilton, executive | 1:3:1 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 2 | 1 | 4 | 4 | 4 | 4 |
| Madison, House elections | 78:1:10 | 4 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 2 | 2 |

**Section grain**

| run | gaps | I | a3 | a5 | b28 | b60 | b′28 | c5 | d2 | d7 | e3 | f5 | g60 | g75 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Hamilton I.8 | 16 gaps of 1-8 | 17 | 17 | 17 | 17 | 17 | 17 | 17 | 13 | 2 | 17 | 17 | 17 | 17 |
| Madison I.2 | 78:1:3:1:3:3:1 | 8 | 7 | 7 | 7 | 7 | 7 | 2 | 5 | 2 | 7 | 7 | 7 | 7 |
| Brutus I.8 | 56:14:7:7:7:7 | 7 | 6 | 6 | 6 | 7 | 6 | 7 | 7 | 7 | 6 | 6 | 7 | 7 |
| Hamilton II.1 | 2:1:3:1:2 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 4 | 1 | 6 | 6 | 6 | 6 |
| Hamilton II.2 | 3:11:1:6:1 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 4 | 2 | 6 | 6 | 6 | 6 |
| Brutus III.2 | 7:14:7 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 |
| Hamilton I.3 | 107:1:81 | 4 | 4 | 4 | 3 | 3 | 2 | 3 | 3 | 3 | 4 | 4 | 4 | 4 |
| Hamilton VI | 3:8:21 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 3 | 4 | 4 | 2 | 4 |
| Madison I.8 | 3:1:2 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 3 | 1 | 4 | 4 | 4 | 4 |
| Federal Farmer I.2 | 4:3:5 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 1 | 4 | 4 | 4 | 4 |

Every column for every reading, and the 25 wordings, are in rule86-output.txt ("PER RUN").

### 3.4 Made-up calendars built to break a rule (looks / longest window's share of the span)

| calendar (gaps, days) | I | a5 | b28 | b60 | c5 | d4 | e3 | e+3 | f5 | g75 |
|---|---|---|---|---|---|---|---|---|---|---|
| A1 even weekly (7×5) | 6/.20 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 |
| A2 Madison (82:1:3:3:1) | 6/.91 | 5/.38 | 5 | 5 | 2/1.0 | 2 | 5/.38 | 5 | 5 | 5 |
| A3 Hamilton (15:16:4:1:3) | 6/.41 | 6 | 6 | 6 | 6 | 4 | 6 | 6 | 6 | 6 |
| A4 two early, silence, burst (20:62:1:3:3:1) | 7/.69 | 6/**.89** | 7/.69 | 7/.69 | 3/.77 | 3 | 7/.69 | 7/.69 | 5/.38 | 7/.69 |
| A5 burst, lone last (1:3:3:1:82) | 6/.91 | 6/.91 | 6/.91 | 6/.91 | 2 | 2 | 6/.91 | 5/.38 | 5/.38 | 5/.38 |
| A6 two bursts (1:2:60:1:2) | 6/.91 | 6/.91 | 6/.91 | 6/.91 | 2 | 2 | 6/.91 | 6/.91 | 3/.67 | 3/.67 |
| A7 A2 × 3 | 6/.91 | 5 | 5 | 5 | 2 | 4 | 5 | 5 | 5 | 5 |
| A8 even, every 2 days | 6/.20 | 6 | 6 | 6 | 6 | **1** | 6 | 6 | 6 | 6 |
| A9 A3 × 3 (a slower Hamilton) | 6/.41 | 6 | **5** | 6 | 6 | 5 | 6 | 6 | 6 | 6 |

The acceptance cases are A1, A2, A3, A7, A8 and A9. Options A (k 5), E (k 3), f and g meet all six under the
mean-of-middle median. [F3] Under the lower median, A at k 5 fails A3 and A9 (§3.9).
- Fixed days at 28 and 42 fail A9, and any fixed number fails some slower copy of Hamilton.
- Merging fails A2, and bursts fail A2, A3 and A8.
- The lead-only wordings leave A4-A6 as they were, and the median reading makes A4 worse.

**[F2] The reviewer's calendars** (starscream, review-probe-probe86_adv.py; added to rule86.py unchanged):

| calendar (gaps, days) | I | a5 | a10 | b28 | c5 | e3 | e+3 | f5 | g75 |
|---|---|---|---|---|---|---|---|---|---|
| X1 Madison + one essay 4 weeks later (82:1:3:3:1:28) | 7/.69 | 6/.78 | 6/.78 | 6/.78 | 3/.73 | **7/.69** | 7/.69 | **5/.38** | 7/.69 |
| X2 Madison + one essay 2 weeks later (…:14) | 7/.79 | 6/.64 | 6/.64 | 6/.64 | 3/.83 | 6/.64 | 5/.38 | 6/.64 | 6/.64 |
| X3 a week, then every 2 days (7:2:2:2:2) | 6/.47 | 6/.47 | 6/.47 | 6/.47 | 6/.47 | **5**/.25 | 5/.25 | 6/.47 | 6/.47 |
| X4 9 days, then dense (9:1:3:1:2) | 6/.56 | 5/.43 | 6/.56 | 6/.56 | 6/.56 | **5**/.43 | 5/.43 | 6/.56 | 6/.56 |
| X5 Hamilton taxing, Federalist 12 a day later (14:16:…) | 7/.39 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 |
| X6 Hamilton taxing, a day earlier (16:16:…) | 7/.37 | **6/.59** | 7 | 7 | 7 | 7 | 7 | 7 | 7 |
| X7 Hamilton taxing as dated (15:16:4:1:3:3) | 7/.38 | **6/.59** | 7 | 7 | 7 | 7 | 7 | 7 | 7 |
| X8 lone, silence, burst, mid-silence, burst (60:1:2:25:1:2) | 7/.66 | 6/.81 | 6/.81 | 6/.81 | 3/.69 | 7/.66 | 7/.66 | 3/.67 | 7/.66 |
| X9 lone 30, then 10:1:1 | 5/.71 | 4/.83 | 4/.83 | 4/.83 | 3/.73 | **4/.83** | 4/.83 | 4/.83 | 5/.71 |

X1 is Madison's own shape with one late essay. E keeps the lone essay (0.69), A sets it aside but leaves 0.78,
and only f gets to 0.38. X5-X7 show the tie: A at k 5 flips with one day of Federalist 12's date.

### 3.5 The supply per wording, #81's main reading

Columns at each count: stands with at least that many counted looks / usable, trimmed / usable, trimmed to
consecutive looks. Floor: #64's smallest counting population is 10 stands of four looks (default pool, a
hundredth).

| wording | clause, 4 | clause, 6 | section, 4 | section, 6 |
|---|---|---|---|---|
| every date a look (#81) | 8 / 7 / 5 | 2 / 2 / 2 | 10 / 10 / 10 | 5 / 4 / 4 |
| a, median, k 3 · 5 · 10 | 7 / 6 / 5 | 1 / 1 / 1 | 10 / 10 / 10 | 5 / 4 / 4 |
| b, fixed 28 · 42 · 60 days | 7 / 6 / 5 | 1 / 1 / 1 | 9 / 9 / 9 | 5 / 4 / 4 |
| b′, split at 28 · 42 · 60 days | 7 / 6 / 5 | 1 / 1 / 1 | 9 / 9 / 9 | 5 / 4 / 4 |
| c, fraction 4 · 5 · 6% | 5 / 4 / 3 | 1 / 1 / 1 | 8 / 8 / 8 | 4 / 3 / 3 |
| d, bursts under 2 days | 5 / 4 / 4 | 1 / 1 / 1 | 8 / 7 / 7 | 2 / 2 / 2 |
| d, bursts under 4 · 7 days | 1 · 0 / 1 · 0 / 1 · 0 | 0 | 3 · 2 / 3 · 2 / 3 · 2 | 2 · 1 |
| e, longest later, k 2 · 3 · 5 | 7 / 6 / 5 | 1 / 1 / 1 | 10 / 10 / 10 | 5 / 4 / 4 |
| f, split at 5 × median gap | 7 / 6 / 5 | 1 / 1 / 1 | 10 / 10 / 10 | 5 / 4 / 4 |
| g, no window over 60% | 5 / 5 / 4 | 1 / 1 / 1 | 9 / 9 / 9 | 5 / 4 / 4 |
| g, no window over 75% | 7 / 6 / 5 | 1 / 1 / 1 | 10 / 10 / 10 | 5 / 4 / 4 |
| a, k 5, repeated | 7 / 6 / 5 | **0** | 10 / 10 / 10 | 5 / 4 / 4 |

Under the relative set-aside wordings the section stands at four looks are 7 defenders and 3 opponents, as under
#81.

### 3.6 Every reading: usable trimmed stands at four / six looks

| wording | clause W1 | clause W2 | clause disputed dropped | clause shown only | section W1 | section W2 | section disputed dropped | section shown only |
|---|---|---|---|---|---|---|---|---|
| every date (#81) | 7 / 2 | 8 / 5 | 5 / 1 | 7 / 2 | 10 / 4 | 10 / 7 | 9 / 3 | 10 / 4 |
| a, k 5 | 6 / 1 | 7 / 3 | 5 / 1 | 6 / **0** | 10 / 4 | 10 / 6 | 9 / 3 | 10 / 4 |
| b, 28 days | 6 / 1 | 7 / 3 | 5 / 1 | 6 / 0 | 9 / 4 | 10 / 6 | 8 / 3 | 9 / 4 |
| b, 60 days | 6 / 1 | 7 / 5 | 5 / 1 | 6 / 1 | 9 / 4 | 10 / 6 | 8 / 3 | 9 / 4 |
| c, 5% | 4 / 1 | 6 / 2 | 4 / 1 | 4 / 0 | 8 / 3 | 9 / 5 | 8 / 3 | 8 / 3 |
| e, k 3 | 6 / 1 | 7 / 5 | 5 / 1 | 6 / **0** | 10 / 4 | 10 / 7 | 9 / 3 | 10 / 4 |
| f, k 5 | 6 / 1 | 6 / 3 | 5 / 1 | 6 / 0 | 10 / 4 | 10 / 6 | 9 / 3 | 10 / 4 |
| g, 75% | 6 / 1 | 6 / 5 | 5 / 1 | 6 / 1 | 10 / 4 | 10 / 7 | 9 / 3 | 10 / 4 |

**"Five looks in a row"** (usable stands trimmed to consecutive counted looks, at five / six counted looks; W1):

| | clause | section |
|---|---|---|
| every date a look | 4 / 2 | 4 / 4 |
| a (k 5) or e (k 3) | 3 / 1 | 4 / 4 |

### 3.7 What gets set aside, and the silence it is cut at (main reading)

| run | set aside | silence after it | same writer's dated essays on any subject in the silence (attributed / Publius) | wordings that set it aside |
|---|---|---|---|---|
| Madison, apportionment (clause) | Federalist 10 | 82 days | 18 / 43 | all 17 set-aside wordings |
| Madison, House elections (clause) | Federalist 10 | 78 days | 16 / 41 | all |
| Madison I.2 (section) | Federalist 10 | 78 days | 16 / 41 | all |
| Hamilton, armies (clause) | Federalist 8 | 28 days | 9 / 14 | all relative ones; fixed days only at 28 |
| Brutus I.8 (section) | Brutus I | 56 days | 3 | a 3 · 5, b 28 · 42, b′ 28 · 42, e 2 · 3, e+, f 5 |
| Hamilton I.3 (section) | Federalist 9 (and 84 under b′) | 107 days | 25 / 55 | fixed days only |
| Hamilton, taxing (clause) | Federalist 12 | 15 days | 4 / 8 | a 3 · 5 only |

### 3.8 [F1] Option A over its constant, against Option E at k 3 (all four readings, both grains)

Where each stops firing (a run's first essay is set aside for k_A up to g₁ / median of the rest, and for k_E up
to g₁ / longest later gap). Only runs where A's set-aside changes the share that matters are shown; the full
list is in rule86-output.txt.

| run | gaps | A fires up to | E fires up to | share whole → after set-aside |
|---|---|---|---|---|
| W1 Hamilton, taxing | 15:16:4:1:3:3 | **5.00** (tie) | 0.94 | 0.38 → 0.59 |
| W1 Hamilton, armies | 28:1:2:1 | 28.0 | 14.0 | 0.88 → 0.50 |
| W1 Madison, House elections | 78:1:10 | **14.18** | 7.80 | 0.88 → 0.91 (3 looks) |
| W1 Madison, apportionment | 82:1:3:3:1 | 41.0 | 27.3 | 0.91 → 0.38 |
| W1 Brutus I.8 | 56:14:7:7:7:7 | 8.0 | 4.0 | 0.57 → 0.33 |
| W1 Madison I.2 | 78:1:3:1:3:3:1 | 39.0 | 26.0 | 0.87 → 0.25 |
| W2 Publius, apportionment | 20:62:1:3:3:1 | 6.67 | 0.32 | 0.69 → **0.89** |
| W2 Publius, armies | 28:1:2:1:28 | **18.67** | 1.00 | 0.47 → **0.88** |
| W2 Publius I.2 | 20:58:1:3:1:3:3:1 | 6.67 | 0.34 | 0.64 → **0.83** |
| W2 Publius I.3 | 98:3:6:1:81 | **21.78** | 1.21 | 0.52 → **0.89** |
| shown only, Hamilton taxing | 31:4:1:3:3 | 10.33 | 7.75 | 0.74 → 0.36 |

A at each setting, against E at k 3 (rule86-output.txt, "[F1] A AT EACH k_A"):

| k_A | runs where A keeps other dates than E k 3 | A leaves ≥ 4 looks at share ≥ 0.80 that E does not |
|---|---|---|
| 4.3 · 5 | 8 | W2 apportionment, armies, I.2, I.3 (rebuilt) |
| 5.01 · 6 | 6 | the same four (rebuilt) |
| 6.68 · 8 · 10 · 14 | 4 · 4 · 8 · 8 | W2 armies, I.3 (rebuilt) |
| 14.19 · 18.68 | 10 · 9 | W2 armies (to 18.67) and/or I.3 (rebuilt); House elections, W1, W2 and shown only (kept at 4 looks, 0.88) |
| 21.79 · 30 · 41 | 8 · 11 · 13 | House elections (kept); from 30, armies (kept, 0.88); at 41, Madison I.2 (kept, 0.87) |

So at every setting tried, A leaves at least one run of four or more looks with a share of at least 0.80 that E
at k 3 does not. E at k 3 leaves one such run itself: Publius on const-p027 (9 : 3 : 56), a lone last essay
(0.82), which neither option looks at.

### 3.9 [F3] The median convention

Look counts on Madison (A2) / Hamilton's #82 calendar (A3) / the slower Hamilton (A9) / #81's seven-date
taxing run:

| convention for an even number of gaps | a, k 5 | a, k 10 | a, k 14 | f, k 5 | f, k 10 |
|---|---|---|---|---|---|
| mean of the two middle (used for every table) | 5/6/6/6 | 5/6/6/7 | 5/6/6/7 | 5/6/6/7 | 5/6/6/7 |
| lower of the two | 5/**5**/**5**/6 | 5/6/6/7 | 5/6/6/7 | 5/6/6/**5** | 5/6/6/7 |
| upper of the two | 5/6/6/6 | 5/6/6/7 | 5/6/6/7 | 5/6/6/7 | 5/6/6/7 |

On #82's Hamilton calendar the later gaps are 16, 4, 1 and 3: the lower median is 3, the upper 4 and the mean
of the two 3.5. Under the lower median, a at k 5 fires (15 ≥ 15) and fails acceptance case A3. Its safe range
on #82's pair is 4.29-41 (mean), 5.01-82 (lower; the scan's cap was 60, the true edge is 82) [recheck R2] and 3.76-27.3 (upper). The 4.29 edge holds only under the
mean-of-middle convention. At k 10 every convention gives the same counts. E, b, b′, c, d and g need no
convention.

## 4. What each wording assumes, and what it cannot tell apart

**Common to all.** A silence on one subject is taken to mean something about the writer's stand, but the
writers were not silent. Publius kept writing through each gap, on other subjects, in an order set by the
series' plan (§3.7). A rule from dates therefore stands in for a judgement about content that only reading
could make: that the early essay touches the clause in passing, inside a different argument, rather than
stating the stand the later essays continue. No rule from dates can separate "a passing mention, then the real
treatment" from "a first statement, a long interval, then a return". The set-aside essay may be either.

- **a (first gap against the median of the later gaps).**
  - *Assumes:* a silence is long relative to the writer's typical pace once he is on the subject.
  - *Cannot tell apart:* a run whose later gaps include one long silence from a run that is all burst, because
    the median ignores the long one. That is why it can set the first essay aside and leave a second long
    silence in place (A4; W2 apportionment, armies, I.2, I.3).
  - *Constant:* k, with a safe range on #82's pair of 4.29 to 41 (mean-of-middle convention, [F3]). At 3 it
    removes Hamilton's first essay from his six-look calendar.
  - [F1] At 5 it sits on a tie with Hamilton's real taxing run (15 = 5 × 3). Up to 21.8 it can rebuild a 0.88-0.89
    share with Publius as one writer. Above 14.2 it keeps Madison's House elections run at four looks with 0.88.
    No setting avoids both (§3.8).
  - [F2] Where it does better than e: it keeps a first essay after a short silence in a dense run (X3; X4 at
    k 10), and it sets aside Madison's lone essay in X1, though it leaves 0.78.
- **b, b′ (fixed days).**
  - *Assumes:* a silence of D days means the same for every writer: four weeks is four Brutus essays and about
    twelve Publius essays.
  - *Cannot tell apart:* a slow writer's normal gap from a fast writer's silence (A9).
  - b′ also cuts at a silence anywhere, so Hamilton I.3 (107 : 1 : 81) falls to two. Needs a day constant.
- **c (fraction of the longest gap, merging).**
  - *Assumes:* essays close together compared with the run's longest gap are one look, the same stand restated.
  - *Cannot tell apart:* motion within a burst from repetition. Every look's threshold rescales with one
    outlier gap.
  - It reads Madison as two looks, the opposite of the head's pick, and it changes what a look's place is (a
    mean across essays).
- **d (bursts under d days, merging).**
  - *Assumes:* a writer cannot move within d days.
  - *Cannot tell apart:* a writer who writes often and moves from one who writes often and repeats himself.
  - It is not scale-free: at d ≥ his pace an evenly spaced writer collapses to one look (A8).
- **e (first gap against the longest later gap; recommended).**
  - *Assumes:* the first essay is separate only if its silence dwarfs every later one, so that it stands apart
    from the whole rest of the run.
  - *Cannot tell apart:* anything not at the start (A4-A6).
  - *Constant:* k, with a safe range of 0.94 to 27.3. Between k 2 and 5 only Brutus I.8 changes (6 or 7).
  - [F2] Where it does worse:
    - **Its choice depends on the run's last gap.** One more essay four weeks after Madison's burst (X1) makes
      it keep the lone essay, at a share of 0.69. Brutus I would be kept if any later Brutus gap were 19 days or
      more.
    - **It fires on short silences in dense runs**: a week (X3) or nine days (X4).
    - **It removes the longest silence, not the dominant share.** X9 (30 : 10 : 1 : 1) is left at 0.83, and
      House elections at 0.91 (three looks).
    - In #81's table, with Publius as one writer, it keeps a lone last essay at 0.82 (const-p027, 9 : 3 : 56).
- **e+ (both ends).** As e, and it also sets aside a lone last essay (A5). It costs Madison's House elections run
  one more look.
- **f (split anywhere at k times the median gap, keep the longest part).**
  - *Assumes:* any silence much longer than the writer's typical gap separates two stands, and the longer one
    is his stand on the subject.
  - Handles A4-A6. It equals e on #81's main reading and differs under W2.
  - *Constant:* k, with a safe range of 4.01 to 27.3, so Hamilton's margin is narrower.
- **g (cap the longest window's share).**
  - *Assumes:* nothing about writers. It is aimed at #82's mechanism, one window carrying most of the span.
  - *Cannot tell apart:* a long window that carries real motion from one that hides a change of stand.
  - At 60% it halves the 3 : 8 : 21 runs. Between 41% and 91% it is untested by any run.

## 5. Interactions

- **With "five looks in a row" (W-032).**
  - Madison's counted burst is five essays in a row, so it meets the relaxed bar only if "five looks" means
    five dated essays. If it means five steps, as #29 measured, it does not.
  - Under a or e, three clause runs and four section runs are usable at five consecutive counted looks; one
    clause run and four section runs at six (§3.6).
  - Trimming can skip a look, so the draft requires consecutive counted looks for the relaxed bar.
    Which reading of "five" is meant is still Will's open question (#43 §7, question 6).
- **With #64's per-writer checks.**
  - Windows run between successive counted looks: the first window starts at the second essay, and G1 loses
    two degrees of freedom.
  - Under W-030's rule the set-aside window would carry the largest predicted motion. Setting it aside is not
    neutral: the burst must then show the motion by itself.
  - Under #82's convention (only gap ratios carry over, span held fixed), 1 : 3 : 3 : 1 is a milder shape than
    Hamilton's, which cost little. In real days, whether eight days show motion depends on a days-to-rule-time
    conversion nobody can defend yet.
  - The merging wordings would also put within-burst motion into a look's blur, which the blur study measures
    within one essay.
- **Per wording, on Madison's run:**

  | wording | Madison's counted looks | "five in a row" | #64's windows and checks |
  |---|---|---|---|
  | a, b, b′, e, e+, f, g (set aside) | 5 (1 : 3 : 3 : 1) | met only if five means five essays | 4 windows between successive counted essays; M from Federalist 54; G1 on 5 looks |
  | c (fraction) | 2 clusters | never | 1 window, so no G1. One-window stands do not count in #64 (§3.6), so the stand cannot be decided |
  | d, 2 days | 4 clusters | never | 3 windows between cluster means; a look's place is a mean across days |
  | d, 4 or 7 days | 2 clusters | never | as c |

- **With the S0 stop.** By single clause every wording is below #64's floor of 10, so S0 stops there. By whole
  section the relative set-aside wordings keep exactly 10, while fixed days and the 60% cap give 9.
- **With choosing.** The rule reads dates only, so it cannot select by placement or by answer. But the names
  of the stands it keeps are visible now. A choice among wordings made after this table is a choice made with
  sight of names and dates, and should be recorded as such.

## 6. What this establishes, and what it does not

**Establishes (desk counts on #81's committed metadata):**
- what each of 24 exact candidate wordings (nine families), #81's every-date rule and two repeated forms do to every run of four or more dated essays at
  both grains in all four of #81's readings, and to #82's two calendars;
- that the relative set-aside wordings leave the section-grain supply at the floor of 10 and cut the clause
  grain to 6 and 1;
- that the median reading, at every setting from 4.3 to 41, leaves at least one run of four or more looks with
  a share of 0.80 or more that the longest-later-gap reading at k 3 does not [F1]; and that the
  longest-later-gap reading has its own failure cases (X1, X3, X4, X9; const-p027 under W2) [F2].

**Does not establish:**
- that any wording makes the test see. The five-look burst, the counted calendars, and shares between 0.41 and
  0.91 were not simulated (§7 of AMENDMENT-DRAFT.md);
- that a set-aside essay differs in content from the run it is cut from;
- anything about real writers, their motion, or the drawing (#8 stays unselected; W-030's law stays a declared
  synthetic law);
- #81's dates or anchors themselves, which are taken as committed.

## 7. A line for Will (plain words), with the owner's recommendation and the head's lean

[F1, F2, F4] Rewritten after review.

> When a writer's essays on one part of the Constitution come unevenly, we have to decide, before we read any of
> them, which ones to count. Here are three real calendars. Each X is an essay on that subject. Each dash is one
> full week between two essays, and essays less than a week apart are written side by side. The first two are
> about one clause each. Brutus's is about a whole section, the one listing Congress's powers:
>
> ```
> Madison, on the size of the House (one clause):       X — — — — — — — — — — — XXXXX
> Hamilton, on the taxing power (one clause):            X — — X — — XXXXX
> Brutus, on Congress's powers (the whole section):     X — — — — — — — — X — — X — X — X — X — X
> ```
>
> Madison's first essay stands alone, with nearly twelve weeks of silence before five essays in eight days. On
> that calendar our made-up test went nearly blind. Hamilton's spacing cost it little.
>
> The question: when the first essay stands alone like Madison's, do we leave it out of the count? And how much
> longer must its silence be than the others for it to count as alone? Two ways to say it:
>
> 1. **At least three times longer than any later silence.**
>    - Madison's twelve weeks against his longest later gap of three days: left out.
>    - Brutus's eight weeks against his later two weeks: left out.
>    - Hamilton's two weeks against his next two weeks: kept.
> 2. **Some fixed number of times longer than the middle-sized later silence.**
>    - Madison: left out at any sensible number.
>    - Hamilton's first essay sits on a knife edge here. His two weeks are exactly five times his middle gap of
>      three days, so at five a single day in that essay's date decides it. Above five it is kept.
>    - The trouble is that no number avoids both of two problems:
>      - Below about twenty times, when Hamilton's and Madison's essays are counted together as one writer
>        (Publius), leaving out the first of two early essays leaves the second standing alone before a long
>        silence, the very shape we wanted to avoid.
>      - Above about fourteen times, it keeps Madison's lone first essay on House elections, a single essay
>        eleven weeks before the next.
>
> Two other ways do worse. A fixed number of weeks treats a slow writer's usual gap as a silence. Lumping close
> essays together turns Madison's five essays into one.
>
> Either of the two leaves the same number of runs to test:
> - by whole sections of the Constitution, ten runs of four or more essays, which is just the number our made-up
>   test needed;
> - by single clauses, six, and only one run of six or more: Hamilton on taxes.
>
> The first way has its own weak spot. Had Madison written one more essay on the size of the House four weeks
> after his burst, it would keep his lone first essay, because twelve weeks is less than three times four weeks.
>
> Three more things you should know:
> - During his twelve silent weeks Madison wrote eighteen other essays, so the silence is only on that subject.
> - Five essays in eight days have not yet been tested for whether they can show a writer moving at all.
> - Madison's counted five meet your "five looks in a row" only if that means five essays, not five steps
>   between six.

**Owner's recommendation (the owner's, not the head's):** way 1, Option E at k = 3.
- It gives the same supply as way 2.
- It does what the head's own reason in #82 §7 does (Hamilton's 15 days is no lone silence beside his 16).
- No setting of way 2 matches it on #81's table (§3.8).

**Head's lean (the head's, after this review; pending Will) [F4]:** E at k = 3 is now the head's lean, changed from A (the median rule) after this review [recheck R2]. Its
weaknesses are stated beside it:
- it keeps a lone first essay when a later gap is long (X1);
- it drops a first essay after a short silence in a dense run (X3, X4);
- it can leave a dominant share (X9, 0.83).

Either way, put the rule's wording to Will before anything is read, with the first real check (whether the
essays move inward and downward) still first.

## 8. What was not done

- No simulation. The counted calendars (the five-look burst; Hamilton's taxing run under each wording; the
  section runs at shares of 0.50-0.66) were not run through #82's machinery or #64's twin.
- No check of content: whether Federalist 10, Federalist 8 or Brutus I treat the clause in passing was not
  read and must not be before the rule is frozen.
- No edit to #43's SCOPE.md, #64's SCOPE-V2.md, #81's or #82's files, the theory carriers, the package or Lean.
- No reader call, web request or spending. No tracker write, no commit.
- Not tried: a wording that reads the order of essay numbers in a series instead of dates; other settings
  outside those listed (the safe ranges in §3.2 give the edges for #82's pair).
- `python -m pytest package/tests` was not run (no package file touched).

## Files (all in records/runs/20261028-look-counting-rule/, tracker #86)

- brief.md: the brief, verbatim.
- predictions.md: hand predictions written before the script.
- rule86.py: the script (imports count81.py and review-probe-supply82.py unchanged, with attribution in its
  docstring).
- rule86-output.txt: its full output: gates, #82 calendars, safe ranges, made-up calendars, per-run tables for
  every reading, set-aside events, shares, supply for every reading, summaries.
- AMENDMENT-DRAFT.md: the amendment to #64 SCOPE-V2 §2 and S0 and to #43 §1.1, NOT IN FORCE.
- RESULTS.md: this file.
- review.md and review-probe-*: starscream's review and probes (committed at b91693c; not the owner's).

STATUS: errata applied, records/runs/20261028-look-counting-rule/ (AMENDMENT-DRAFT.md, RESULTS.md, rule86.py, rule86-output.txt); not run: any simulation of the counted calendars (the five-look burst, shares 0.50-0.66, #64's twin on them)
