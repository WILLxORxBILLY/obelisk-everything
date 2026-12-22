# Results: the first real check, re-scoped to the runs that exist (tracker #85)

```text
tracker: #85   owner: quintus-prime   reviewer: starscream (as the issue names; never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011, HEAD 675bdb3; the owner commits nothing
kind: DESK ONLY. No reader call, no language-model call, no web request, no Founding Reader call, no spending.
inputs: #81 corpus-metadata.json (sha256 0f6d08b5…, checked by the script) read through #81's count81.py
  (sha256 822161b1…, checked); the documents named in brief.md.
code and outputs: runs85.py -> runs85-output.txt, runs85.json (stand lists, readings, call counts);
  signtest85.py -> signtest85-output.txt and signtest85b.py -> signtest85b-output.txt (the verdict rule on
  declared score tables); predictions85.md, written before each script's first run and scored after
  (two misses in signtest85, none in signtest85b; one launch of signtest85b stopped before printing, see there).
  All run with /usr/bin/python3 -I from an empty scratch directory; runs85 and signtest85 take seconds,
  signtest85b about 18 s.
deliverable: PROTOCOL-DRAFT.md, marked NOT IN FORCE.
errata: starscream's review (review.md, PASS WITH CHANGES, F1-F10; probes beside it as review-probe-*) applied
  in place in this file and PROTOCOL-DRAFT.md, each change marked [F<n>]. No script rerun; errata85.py (new,
  reads runs85.json only; output errata85-output.txt) gives the one new number ([F9]).
status: draft complete. Nothing adopted; nothing in force; the drawing rule stays unselected (tracker #8).
```

## 1. In plain words

**What exists to read.** By the collection's own links from essays to clauses, 40 runs have two or more
dated essays by one writer on one clause (33 once runs with identical essays are merged). [F10] Eight have four
or more, as in #81; they are seven stands once Hamilton's necessary-and-proper and supremacy runs, which use the
same four essays, are merged. Only Hamilton and Madison reach four, and only two runs reach six: Hamilton on the power to tax (seven
dated essays) and Madison on the apportionment of the House (six, five of them once disputed). The opponents'
best runs have three essays (Brutus on taxes, on armies, on the reach of the federal courts; Cato on treaties;
the Federal Farmer on the House). This reproduces #81 exactly.

**The direction check can use all of them,** because it needs only one essay followed by the next. That gives
61 distinct steps from one essay to the next: 43 by the three Publius writers (33 of them Hamilton's) and 18 by
the opponents. It reads 70 essays.

**How looks are counted changes little for the direction check and a lot for the single-writer checks.**
- Counting every dated essay: 61 steps; 7 runs of four or more; 2 of six.
- Setting aside a lone early essay followed by a long silence (the rule applied here: the run has three or
  more essays, the first gap is over 14 days and at least three times the longest later gap): 58 steps; 6
  runs of four or more (Madison on House elections drops to three); 1 of six (Hamilton on taxes; Madison's
  apportionment run becomes a five-essay burst).
- Counting only bursts (any gap over 14 days breaks the run): 41 steps; 5 runs of four or more; none of six.

**Cost.** Reading every paragraph of the 70 essays once (at most 15 per essay), with 50 paragraphs read five
times to measure the reader's own wobble, is **about 1,045 calls of the Claude reader at most**, three quarters
of the ceiling the reader protocol proposed for its whole study; [F1] the reader protocol's own check of the
reader on fixed passages adds at most 64, so **at most about 1,109**. [F9] #58's read counts (the core essays
five times) applied to this draft's set would be 2,309; on #58's own narrower set (stands on taxes, the courts
and the House only) 1,118 as a hybrid of #58's rule and this draft's runs, or 890 under #58 exactly as written (five reads of its three named runs only) [recheck R1]. [F8] The 50 paragraphs read five times are needed: under #58's definition of an
essay's error they are the only measure of the reader's wobble, so the 845-call form with no repeats is not
valid unless the proposed change below is adopted. The single-writer checks cost far more: getting the six runs with four or more looks to the
point where we know whether a hundredth is reachable adds about 7,000 Claude calls and about 8,400 from the
second model; the one run with six looks alone adds about 2,100.

**What testing the sign test's rule on made-up score tables found** (§5) [F2]:
- **A clarification of #58's wording, written into the draft:** the "against" test counts moves against our
  rule out of all steps, not out of the steps that moved. #58 does not say which, and states its ceiling per
  step; read the other way, a group of writers who follow our rule but have mostly stopped would be called
  "against" (in up to half of tables, depending on how well the wobble is known).
- **A proposed change to #58, NOT written into the draft:** that an essay's error include how much its
  paragraphs differ from each other, not only how much the reader wobbles on re-reading. #58 defines it as the
  wobble only, so this changes a shared definition; it goes to the head and to Will as its own question
  (PROTOCOL-DRAFT §11). What it would fix: still writers whose essays mix general and particular paragraphs are
  called "against" two times in three under #58's definition (74% on the real essay sizes), 0% under the
  proposal. What it would cost: against a rule that is false, with essays moving one scale step at random, the
  check would say "against" 32% of the time instead of 88% (86% instead of 98% at two steps).

**[F1] An "against" result would not be about the writers alone.** A reader that shifts each essay a little,
for example by its length or vocabulary, makes still writers read as "against": 18.5%, 80% and 97% of
made-up tables for shifts of a half, one and two of the reader's height steps (review probe). The draft
therefore runs the reader protocol's check of the reader on fixed passages first, stops if it fails, and words
every verdict as "the essays, as this reader placed them, moved ...". That check cannot catch a per-essay shift,
so an "against" names the writers, the subject and the reader as causes it cannot tell apart.

**And one limit made concrete [F7]:** a series whose earlier essays are more general than its later ones
(the order across essays; the order of paragraphs within one essay cannot move an essay's place) is read as
"moving our way" in every table when height falls in 95% of steps, by construction, and in 13% of tables when it
falls in 80% (the rest undecided). So a pass validates nothing, as the memo says.

## 2. The run table

Clause grain (governing), every run with two or more dated essays, W1 writer, omitted anchors counted (#81's
primary reading). A = every dated essay a look; B = a lone early essay set aside (* marks a set-aside);
C = only bursts. "5-row" is W-032's "five looks in a row" under its two open readings, shown as
(five steps between six essays)/(five essays). Paragraphs are every paragraph of the run's essays, from the
metadata. Flags are the metadata's.

| writer | clause | section | looks: essays and date | gaps (days) | A | B | C | 5-row A | 5-row B | 5-row C | paragraphs (all) | flags |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Hamilton | const-p025 (taxing power) | Article I, Section 8 | F12 1787-11-27; F21 1787-12-12; F30 1787-12-28; F31 1788-01-01; F32 1788-01-02; F34+F35 1788-01-05; F36 1788-01-08 | 15, 16, 4, 1, 3, 3 | 7 | 7 | 5 | yes/yes | yes/yes | no/yes | 91 | - |
| Madison | const-p004 (apportionment, size of House) | Article I, Section 2 | F10 1787-11-22; F54 1788-02-12; F55 1788-02-13; F56 1788-02-16; F57 1788-02-19; F58 1788-02-20 | 82, 1, 3, 3, 1 | 6 | 5* | 5 | yes/yes | no/yes | no/yes | 89 | disputed |
| Hamilton | const-p036 (armies) | Article I, Section 8 | F8 1787-11-20; F23 1787-12-18; F24 1787-12-19; F25 1787-12-21; F26 1787-12-22 | 28, 1, 2, 1 | 5 | 4* | 4 | no/yes | no/no | no/no | 63 | - |
| Hamilton | const-p063 (treaties and appointments) | Article II, Section 2 | F67 1788-03-11; F69 1788-03-14; F75 1788-03-26; F76 1788-04-01; F77 1788-04-02 | 3, 12, 6, 1 | 5 | 5 | 5 | no/yes | no/yes | no/yes | 50 | - |
| Hamilton | const-p042 (necessary and proper) | Article I, Section 8 | F15 1787-12-01; F16 1787-12-04; F21 1787-12-12; F33 1788-01-02 | 3, 8, 21 | 4 | 4 | 3 | no/no | no/no | no/no | 45 | - |
| Hamilton | const-p054 (executive vesting and term) | Article II, Section 1 | F69 1788-03-14; F70 1788-03-15; F71 1788-03-18; F72 1788-03-19 | 1, 3, 1 | 4 | 4 | 4 | no/no | no/no | no/no | 57 | - |
| Hamilton | const-p082 (supremacy) | Article VI | F15 1787-12-01; F16 1787-12-04; F21 1787-12-12; F33 1788-01-02 | 3, 8, 21 | 4 | 4 | 3 | no/no | no/no | no/no | 45 | - |
| Madison | const-p002 (House elections) | Article I, Section 2 | F10 1787-11-22; F52 1788-02-08; F53 1788-02-09; F57 1788-02-19 | 78, 1, 10 | 4 | 3* | 3 | no/no | no/no | no/no | 64 | disputed |
| Brutus | const-p025 (taxing power) | Article I, Section 8 | B5 1787-12-13; B6 1787-12-27; B7 1788-01-03 | 14, 7 | 3 | 3 | 3 | no/no | no/no | no/no | 46 | pen-name |
| Brutus | const-p036 (armies) | Article I, Section 8 | B8 1788-01-10; B9 1788-01-17; B10 1788-01-24 | 7, 7 | 3 | 3 | 3 | no/no | no/no | no/no | 58 | pen-name |
| Brutus | const-p068 | Article III, Section 2 | B11 1788-01-31; B12 1788-02-07; B13 1788-02-21 | 7, 14 | 3 | 3 | 3 | no/no | no/no | no/no | 70 | pen-name,two-installments-one-date |
| Cato | const-p063 (treaties and appointments) | Article II, Section 2 | C4 1787-11-08; C6 1787-12-13; C7 1788-01-03 | 35, 21 | 3 | 3 | 1 | no/no | no/no | no/no | 20 | pen-name |
| Fed. Farmer | const-p002 (House elections) | Article I, Section 2 | FF7 1787-12-31; FF9 1788-01-04; FF10 1788-01-07 | 4, 3 | 3 | 3 | 3 | no/no | no/no | no/no | 55 | letter-date,pen-name |
| Fed. Farmer | const-p003 | Article I, Section 2 | FF7 1787-12-31; FF9 1788-01-04; FF12 1788-01-12 | 4, 8 | 3 | 3 | 3 | no/no | no/no | no/no | 59 | letter-date,pen-name |
| Fed. Farmer | const-p004 (apportionment, size of House) | Article I, Section 2 | FF7 1787-12-31; FF9 1788-01-04; FF10 1788-01-07 | 4, 3 | 3 | 3 | 3 | no/no | no/no | no/no | 55 | letter-date,pen-name |
| Hamilton | const-p013 | Article I, Section 3 | F65 1788-03-07; F66 1788-03-08; F84 1788-05-28 | 1, 81 | 3 | 3 | 2 | no/no | no/no | no/no | 48 | - |
| Hamilton | const-p014 | Article I, Section 4 | F59 1788-02-22; F60 1788-02-23; F61 1788-02-26 | 1, 3 | 3 | 3 | 3 | no/no | no/no | no/no | 28 | - |
| Hamilton | const-p027 | Article I, Section 8 | F7 1787-11-15; F11 1787-11-24; F12 1787-11-27 | 9, 3 | 3 | 3 | 3 | no/no | no/no | no/no | 36 | - |
| Hamilton | const-p065 | Article II, Section 3 | F16 1787-12-04; F21 1787-12-12; F69 1788-03-14 | 8, 93 | 3 | 3 | 2 | no/no | no/no | no/no | 33 | - |
| Brutus | const-p042 (necessary and proper) | Article I, Section 8 | B1 1787-10-18; B5 1787-12-13 | 56 | 2 | 2 | 1 | no/no | no/no | no/no | 42 | pen-name |
| Brutus | const-p082 (supremacy) | Article VI | B1 1787-10-18; B2 1787-11-01 | 14 | 2 | 2 | 2 | no/no | no/no | no/no | 46 | pen-name |
| Cato | const-p004 (apportionment, size of House) | Article I, Section 2 | C5 1787-11-22; C6 1787-12-13 | 21 | 2 | 2 | 1 | no/no | no/no | no/no | 12 | pen-name |
| Fed. Farmer | const-p014 | Article I, Section 4 | FF3 1787-10-10; FF12 1788-01-12 | 94 | 2 | 2 | 1 | no/no | no/no | no/no | 42 | letter-date,pen-name |
| Fed. Farmer | const-p025 (taxing power) | Article I, Section 8 | FF3 1787-10-10; FF17 1788-01-23 | 105 | 2 | 2 | 1 | no/no | no/no | no/no | 32 | letter-date,pen-name |
| Fed. Farmer | const-p036 (armies) | Article I, Section 8 | FF3 1787-10-10; FF18 1788-01-25 | 107 | 2 | 2 | 1 | no/no | no/no | no/no | 39 | letter-date,pen-name |
| Fed. Farmer | const-p039 | Article I, Section 8 | FF3 1787-10-10; FF18 1788-01-25 | 107 | 2 | 2 | 1 | no/no | no/no | no/no | 39 | letter-date,pen-name |
| Fed. Farmer | const-p040 | Article I, Section 8 | FF3 1787-10-10; FF18 1788-01-25 | 107 | 2 | 2 | 1 | no/no | no/no | no/no | 39 | letter-date,pen-name |
| Fed. Farmer | const-p068 | Article III, Section 2 | FF3 1787-10-10; FF15 1788-01-18 | 100 | 2 | 2 | 1 | no/no | no/no | no/no | 35 | letter-date,pen-name |
| Fed. Farmer | const-p069 | Article III, Section 2 | FF3 1787-10-10; FF15 1788-01-18 | 100 | 2 | 2 | 1 | no/no | no/no | no/no | 35 | letter-date,pen-name |
| Fed. Farmer | const-p070 | Article III, Section 2 | FF3 1787-10-10; FF15 1788-01-18 | 100 | 2 | 2 | 1 | no/no | no/no | no/no | 35 | letter-date,pen-name |
| Hamilton | const-p012 | Article I, Section 3 | F65 1788-03-07; F66 1788-03-08 | 1 | 2 | 2 | 2 | no/no | no/no | no/no | 24 | - |
| Hamilton | const-p023 | Article I, Section 7 | F69 1788-03-14; F73 1788-03-21 | 7 | 2 | 2 | 2 | no/no | no/no | no/no | 26 | - |
| Hamilton | const-p037 | Article I, Section 8 | F11 1787-11-24; F23 1787-12-18 | 24 | 2 | 2 | 1 | no/no | no/no | no/no | 26 | - |
| Hamilton | const-p052 | Article I, Section 10 | F7 1787-11-15; F32 1788-01-02 | 48 | 2 | 2 | 1 | no/no | no/no | no/no | 15 | - |
| Hamilton | const-p062 | Article II, Section 2 | F69 1788-03-14; F74 1788-03-25 | 11 | 2 | 2 | 2 | no/no | no/no | no/no | 15 | - |
| Hamilton | const-p066 | Article II, Section 4 | F65 1788-03-07; F69 1788-03-14 | 7 | 2 | 2 | 2 | no/no | no/no | no/no | 22 | - |
| Hamilton | const-p068 | Article III, Section 2 | F7 1787-11-15; F80 1788-05-28 | 195 | 2 | 2 | 1 | no/no | no/no | no/no | 32 | - |
| Jay | const-p063 (treaties and appointments) | Article II, Section 2 | F3 1787-11-03; F64 1788-03-05 | 123 | 2 | 2 | 1 | no/no | no/no | no/no | 33 | - |
| Madison | const-p007 | Article I, Section 3 | F62 1788-02-27; F63 1788-03-01 | 3 | 2 | 2 | 2 | no/no | no/no | no/no | 39 | disputed |
| Madison | const-p008 | Article I, Section 3 | F62 1788-02-27; F63 1788-03-01 | 3 | 2 | 2 | 2 | no/no | no/no | no/no | 39 | disputed |

**Section grain (the alternative; runs with four or more looks):**

| writer | clause | section | looks: essays and date | gaps (days) | A | B | C | 5-row A | 5-row B | 5-row C | paragraphs (all) | flags |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Hamilton | Article I, Section 8 | Article I, Section 8 | F7 1787-11-15; F8 1787-11-20; F11 1787-11-24; F12 1787-11-27; F15 1787-12-01; F16 1787-12-04; F21 1787-12-12; F23 1787-12-18; F24 1787-12-19; F25 1787-12-21; F26 1787-12-22; F30 1787-12-28; F31 1788-01-01; F32+F33 1788-01-02; F34+F35 1788-01-05; F36 1788-01-08; F29 1788-01-09 | 5, 4, 3, 4, 3, 8, 6, 1, 2, 1, 6, 4, 1, 3, 3, 1 | 17 | 17 | 17 | yes/yes | yes/yes | yes/yes | 227 | - |
| Madison | Article I, Section 2 | Article I, Section 2 | F10 1787-11-22; F52 1788-02-08; F53 1788-02-09; F54 1788-02-12; F55 1788-02-13; F56 1788-02-16; F57 1788-02-19; F58 1788-02-20 | 78, 1, 3, 1, 3, 3, 1 | 8 | 7* | 7 | yes/yes | yes/yes | yes/yes | 109 | disputed |
| Brutus | Article I, Section 8 | Article I, Section 8 | B1 1787-10-18; B5 1787-12-13; B6 1787-12-27; B7 1788-01-03; B8 1788-01-10; B9 1788-01-17; B10 1788-01-24 | 56, 14, 7, 7, 7, 7 | 7 | 6* | 6 | yes/yes | yes/yes | yes/yes | 132 | pen-name |
| Hamilton | Article II, Section 1 | Article II, Section 1 | F68 1788-03-12; F69 1788-03-14; F70 1788-03-15; F71 1788-03-18; F72 1788-03-19; F73 1788-03-21 | 2, 1, 3, 1, 2 | 6 | 6 | 6 | yes/yes | yes/yes | yes/yes | 83 | - |
| Hamilton | Article II, Section 2 | Article II, Section 2 | F67 1788-03-11; F69 1788-03-14; F74 1788-03-25; F75 1788-03-26; F76 1788-04-01; F77 1788-04-02 | 3, 11, 1, 6, 1 | 6 | 6 | 6 | yes/yes | yes/yes | yes/yes | 54 | - |
| Brutus | Article III, Section 2 | Article III, Section 2 | B11 1788-01-31; B12 1788-02-07; B13 1788-02-21; B14 1788-02-28 | 7, 14, 7 | 4 | 4 | 4 | no/no | no/no | no/no | 100 | pen-name,two-installments-one-date |
| Fed. Farmer | Article I, Section 2 | Article I, Section 2 | FF7 1787-12-31; FF9 1788-01-04; FF10 1788-01-07; FF12 1788-01-12 | 4, 3, 5 | 4 | 4 | 4 | no/no | no/no | no/no | 76 | letter-date,pen-name |
| Hamilton | Article I, Section 3 | Article I, Section 3 | F9 1787-11-21; F65 1788-03-07; F66 1788-03-08; F84 1788-05-28 | 107, 1, 81 | 4 | 4 | 2 | no/no | no/no | no/no | 65 | - |
| Hamilton | Article VI | Article VI | F15 1787-12-01; F16 1787-12-04; F21 1787-12-12; F33 1788-01-02 | 3, 8, 21 | 4 | 4 | 3 | no/no | no/no | no/no | 45 | - |
| Madison | Article I, Section 8 | Article I, Section 8 | F41 1788-01-19; F42 1788-01-22; F43 1788-01-23; F44 1788-01-25 | 3, 1, 2 | 4 | 4 | 4 | no/no | no/no | no/no | 105 | - |

**Sensitivity of the readings** (runs85-output.txt): among runs with three or more looks, B is unchanged for
a multiplier of 2 to 5 and a floor of 7 to 30 days, except that with no floor Hamilton's const-p027 run
(gaps 9, 3) would lose its first essay. C is sensitive to its 14 days: at 21 days Hamilton on taxes keeps all
seven looks and necessary-and-proper keeps four; at 7 days treaties drop to three.

**Who would be read for what.**
- **Direction check (all 33 merged stands, 70 essays, 61 steps under A).** Defenders: Hamilton (33 steps),
  Madison (9), Jay (1). Opponents: Brutus (8), the Federal Farmer (7), Cato (3).
- **Single-writer checks at four looks (reading B; 6 stands, 28 essays as looks):** Hamilton on taxes (7),
  Madison on apportionment (5), Hamilton on armies (4), Hamilton on treaties and appointments (5), Hamilton on
  necessary-and-proper with supremacy (4, one stand: the same four essays), Hamilton on executive vesting (4).
  Under A Madison on House elections (4) joins (7 stands); under C necessary-and-proper with supremacy drops to
  three (5 stands).
- **At six looks:** Hamilton on taxes only under B; with Madison's apportionment under A; none under C.
- **Three hundredths (W-032):** only Hamilton on taxes if "five looks in a row" means five steps between six
  essays (what #29 measured); also Madison on apportionment and Hamilton on treaties if it means five essays.
  Every other stand must meet a hundredth.
- **Lone cells (W-035):** every single-writer stand is Hamilton's or Madison's, and several share essays
  (Federalist 21 is in the taxing and necessary-and-proper runs; Federalist 69 in treaties and executive). Their
  loneness can be checked only against stands that are read, so it can reach at most "lone among the stands
  read" (PROTOCOL-DRAFT §8).

## 3. What the paragraphs were taken to be

No text was fetched, so the paragraphs that would actually be read are not known. Assumed:
- **Ceiling (governing for the counts):** every paragraph of each essay as the metadata counts them, at most 15
  per essay (BLUR-STUDY §2's cap per look, applied per essay so that an essay is read the same way in every
  stand). The draft's rule (reader protocol §3 condition 3: 60-350 words, not more than half quoted) can only
  lower this.
- **Beside it:** every paragraph uncapped (the absolute ceiling) and 6 per essay (#43/#64's planning figure).
- **One read set per essay**, its prompt showing every clause the essay is linked to; so an essay shared by
  several stands is paid for once.
- **Anchors** for the single-writer route: 8 (T1 const-p025, aoc-p19; T2 const-p036; T3 const-p042, aoc-p03,
  bor-p10; T5 const-p004, aoc-p08). The executive and treaty clauses have none.

## 4. Reader calls

Essay by essay, with their stands, in runs85-output.txt ("essay by essay"); the 70 documents are pinned in
PROTOCOL-DRAFT Appendix A. Claude reader (R1) unless marked R2 (the second, non-Claude model).

| route | at most 15 per essay | every paragraph | 6 per essay |
|---|---|---|---|
| paragraphs: core (in runs of four or more) / widening | 366 / 479 | 393 / 599 | 191 / 223 |
| reader check on fixed passages (anchors, up to 3 prompt versions, + 28 probes) [F1] | ≤ 64 | ≤ 64 | ≤ 64 |
| **direction check, cheapest valid form: every paragraph once, 50 read 5 times** | **1,045** | 1,192 | 614 |
| **direction check with the reader check** | **≤ 1,109** | ≤ 1,256 | ≤ 678 |
| every paragraph once, no repeats: valid only under the proposed change to #58 [F8] | 845 | 992 | 414 |
| #58's read counts (core 5 times, widening once) applied to this draft's set [F9] | 2,309 | 2,564 | 1,178 |
| a hybrid: #58's five-times rule applied to every run of four or more looks within #58's widening scope (T1, T4, T5: 10 stands, 32 essays, 24 steps) [F9; recheck R1] | 1,118 | | |
| #58 exactly as written: five reads of its three named runs only, the rest once (the reviewer's recount) [recheck R1] | 890 | | |
| date-guessing probe (#58 A.3), optional | 845 | 992 | 414 |
| second-reader replicate of the direction check (R2), optional | 1,045 | 1,192 | 614 |
| single-writer, four looks (6 stands, 317 / 336 / 167 paragraphs): rest of step 1 (4 more reads + anchors) | 1,308 | 1,384 | 708 |
| … steps 2-3, pairwise at 8 comparisons (2 × 8.8N) | 5,720 | 6,054 | 3,080 |
| … **R1 increment after the direction check, 8 comparisons** | **7,028** | 7,438 | 3,788 |
| … the same at 16 comparisons | 12,748 | 13,493 | 6,868 |
| … #50's Route 1 bought on its own (22.6N + C) | 7,662 | 8,110 | 4,122 |
| … steps 4-5, second model (R2): paraphrases, runs, second reader, its date probe | 8,370 | 8,864 | 4,470 |
| single-writer, six looks (Hamilton on taxes; 88 / 91 / 47 paragraphs): R1 increment, 8 comparisons | 2,082 | 2,146 | 1,196 |
| … R2 steps 4-5 | 2,416 | 2,494 | 1,350 |
| **both, R1: direction cheapest + date probe + single-writer four looks at 8 comparisons** | **8,918** | 9,622 | 4,816 |
| projection, outside #50's routes: placements at the bar, 32 comparisons, both axes, per reader (six stands) | 11,440 | 12,109 | 6,160 |

**The repeats the blur bar needs.** #50's study itself repeats: 5 reads per paragraph (step 1), two pairwise
runs plus a tenth swapped (steps 2-3). To actually place at the bar: the pairwise reader at about 32 comparisons
(the projection row). The present reader's own route, averaging coarse reads, needs at least (s/b)² reads per
look for a per-read spread s: 100 per look at a hundredth and 12 at three hundredths for s = 0.1 (25 and 3 for
s = 0.05), that is at least 2,900 (or 348) calls on the 29 looks of the four-look stands, and only if the
reader's reads straddle its steps; the spread between an essay's paragraphs is not reduced by re-reading at all.

**In the reader protocol's declared units** (calls per reader against caps of 1,400 for the Claude reader and
1,750 for the second model; about 1.54k input and 0.57k output tokens per single-passage call, from its 1.9M and
0.7M over about 1,235 calls; dollars at the prices it reports and has not verified, on the pay-per-use routes
only; the subscription route costs no money and draws on Will's usage limits). At the 15-per-essay ceiling:

| | calls | of the cap | tokens in / out | small model ($0.10/$0.50 per M, reported) | mid-size ($2/$10 per M, reported) |
|---|---|---|---|---|---|
| direction check, cheapest (R1) | 1,045 | 0.75 | 1.61M / 0.59M | $0.46 | $9.14 |
| … with the reader check (R1) [F1] | ≤ 1,109 | 0.79 | 1.71M / 0.63M | $0.49 | $9.70 |
| #58's read counts on this draft's set (R1) [F9] | 2,309 | 1.65 | 3.55M / 1.31M | $1.01 | $20.19 |
| date probe (R1) | 845 | 0.60 | 1.30M / 0.48M | $0.37 | $7.39 |
| single-writer, four looks, increment at 8 comparisons (R1) | 7,028 | 5.02 | 10.8M / 4.0M | $3.07 | $61.46 |
| single-writer, six looks, increment (R1) | 2,082 | 1.49 | 3.2M / 1.2M | $0.91 | $18.21 |
| both (R1) | 8,918 | 6.37 | 13.7M / 5.1M | $3.90 | $77.99 |
| single-writer four looks, steps 4-5 (R2) | 8,370 | 4.78 | 12.9M / 4.7M | (provider of D2's choosing) | |

Pairwise calls carry two passages, so their input is nearer twice the single-passage figure; the token and
dollar figures for the single-writer rows are therefore low. The prices are the reader protocol's "reported"
figures; ratchet checks them against the provider's list before any spend, as that protocol requires.

**Cheapest defensible order** (frozen in PROTOCOL-DRAFT §6): step 0 with no reader calls (fetch, blind, count,
reproduce the score-table verdicts, and [F10] write and test the code that classes each step, which does not
exist yet: `signtest85.verdict` takes steps already classed); 3 verification calls with a time projection;
[F1] the reader check on fixed passages, which stops everything if it fails; the 50-paragraph wobble sample
first, then every other paragraph once; the verdict. Any cap, time limit or long outage ends the check
INCOMPLETE with no verdict on what survived. [F5] Only an unqualified WITH (both measures fall; neither side's
own verdict is AGAINST; still WITH without Hamilton) lets the head put the single-writer route to Will, as its
own spend; a qualified WITH (height only, departure only, beside a side's AGAINST, or not WITH without
Hamilton) is reported to Will as qualified and the head does not propose the route on it; nothing opens it
without Will's word. AGAINST, NO COUNT, UNDECIDED or INCOMPLETE stop there. [F3] Under "essays spent", no
WITH opens anything on this collection. The date probe and the second reader are separate
optional approvals after the verdict.

## 5. Testing the sign test's rule on made-up score tables (desk)

The rule is #58's (thresholds unchanged). Fixed tables, 61 steps (signtest85-output.txt):

| table | verdict (all steps counted) | if "against" counted among moved steps only |
|---|---|---|
| everything still | NO COUNT | NO COUNT |
| rule holds, 53 still, 4 small rises and 4 small falls from wobble | UNDECIDED | **AGAINST** |
| random signs, all moved | AGAINST | AGAINST |
| height falls every step, departure never moves | WITH (inward bit fails) | WITH |
| departure falls, height rises every step | AGAINST | AGAINST |
| 6 of 8 moved steps with the rule | UNDECIDED | UNDECIDED |
| 7 of 8 | WITH | WITH |
| defenders' 43 all with, opponents' 18 all against | pooled UNDECIDED; opponents AGAINST | same |

Generated tables (20,000 each; 2,000 for the paragraph-mix rows):

| generator | AGAINST (all steps) | AGAINST (moved only) | WITH |
|---|---|---|---|
| rule holds, all landed, wobble known | 0.0% | 14.6% | 0.6% |
| rule holds, all landed, wobble underestimated (5% crossings each way) | 0.6% | 54.4% | 1.8% |
| … badly underestimated (10%) | 34.3% | 64.2% | 0.6% |
| rule holds, 30% of steps really moving | 0.0% | 0.0% | 98.2% |
| random signs, each measure moving 60% | 94.7% | 94.7% | 0.0% |
| random signs, 20% | 35.0% | 64.5% | 0.7% |
| principle-to-detail arc, height falls 80% | 0.1% | 0.1% | 13.1% |
| principle-to-detail arc, height falls 95% | 0.0% | 0.0% | 100% |
| rule holds, all still, paragraph mix sd 0.15, error from re-read wobble only | 68.4% | | 0.1% |
| the same, error from the essay's own paragraph spread | 0.0% | | 1.1% |

What the draft takes from this: "against" counts out of all steps (a clarification of #58's wording); [F2] an
essay's error stays #58's (the wobble only), and its own paragraph spread is a proposed change to #58, printed
beside and put to Will separately (PROTOCOL-DRAFT §11; review probe_ownse: false "against" on still writers 74%
to 0% on the real essay sizes, power against a false rule 88% to 32% at one-step moves); the wobble is taken at its upper 95% bound from 50 paragraphs read five times; the verdict is printed
per side and without Hamilton; two pass-or-fail bits say whether departure and height each fall, so a pass
resting on height alone is worded so. Predictions85.md missed two items: the defenders-against-opponents table
came out UNDECIDED pooled, not WITH (a pooled verdict can still hide a side: with 8 opponent steps instead of
18 it would read WITH, by hand arithmetic after the run), and random signs at 60% gave AGAINST in 94.7%, not
over 99%.

These are checks of a rule on tables we wrote. They say nothing about real essays or real readers.

## 6. What is blocked on Will

- **Spending.** Any reader call. The direction check alone needs about 1,109 Claude calls at most with the
  reader check [F1] (ceiling proposed: the counted number plus 15%, never above 1,300; 3 hours of running; $2 on the small pay-per-use
  model or $15 on the mid-size one; nothing extra on his subscription, which it would draw down).
- **Reader protocol decisions, by label for the head:** D1 (how the Claude reader is run: needed); D3 (limits:
  replaced for this check by the ceiling above, which needs his word); D4 (the whole Constitution as the
  reference: assumed, its default, and not yet answered by him; put to him in §7 [F4]); D5 (needs its alternative: one writer's stand on one subject followed across
  his dated essays); D7 (how a paragraph asking for change is measured: the option must be fixed before any
  read, because the departure signs depend on it). D2 only for the optional second reader and the
  single-writer route. D6 not needed.
- **Fixing the conversion first, or spending these essays** (PROTOCOL-DRAFT §2.4): if read before the
  conversion is fixed, they cannot count in any later motion test on this collection.
- **The look-counting rule** (queue item 34; wording is #86's) and **what "five looks in a row" counts** (#43
  question 6): [F3] if the essays are to count later (conversion fixed first), both must be settled before any
  read; if the essays are spent, neither is needed now. The second decides whether one or three stands may use
  three hundredths.
- **The proposed change to #58** (an essay's error to include its paragraphs' spread; PROTOCOL-DRAFT §11) [F2]:
  a separate question, not inside this protocol.
- **Queue item 31:** this draft assumes his answer leaves the test of many writers unscheduled on this
  collection.

## 7. A line for Will (plain words), with a pick drafted for the head

[F4] Rewritten after review: it now gives the owner's odds, the likely cause of "the other way", the
choice of not spending, the reference text assumed, and the time and money limits. [F1, F3, F5, F7] are carried
into it.

> Before anything else on real essays, there is one cheap question: when a writer comes back to the same part
> of the Constitution in a later essay, does the reader place the later essay closer to fitting the
> Constitution's text and more concrete, more often than the reverse? Our motion rule says that is the only
> way a writer's stand can move.
>
> In this collection, by the editors' links from essays to clauses, there are 40 runs of two or more dated
> essays by one writer on one clause, giving 61 steps from one essay to the next: 43 by Hamilton, Madison and
> Jay, 18 by Brutus, Cato and the Federal Farmer. Reading every paragraph of those 70 essays once, plus 50
> paragraphs five times to see how much the reader wobbles, plus a first check of the reader on passages whose
> answers we know, is at most about 1,100 calls of the Claude reader. We would cap it at 1,300 calls and 3 hours
> of running. On your subscription it costs no money but uses your Claude limits; on pay-per-use we would cap
> it at $2 with the smallest model or $15 with the mid-size one (about $0.50 or $10 expected, at prices we have
> not checked). Each paragraph is measured against the whole Constitution as signed in 1787, without amendments;
> say if you want a different reference.
>
> What to expect. Our own guess is that the essays come out "our way" only about one time in seven, and that
> even then it would most likely be only in becoming more concrete, which a writer who starts a series with
> general principles and moves on to details would show anyway; so a pass would prove nothing about the drawing.
> The likeliest result is "the other way", about one time in two, and that would most likely not be about the
> writers: the reader can produce it by placing each essay a little higher or lower for reasons of its own, and
> so can essays that mix general and particular paragraphs. So "the other way" would tell us that these essays,
> as this reader places them, cannot carry the test, not that the writers move against our rule.
>
> To run it we need from you: how the Claude reader is run; how a paragraph that asks for a change to the
> Constitution is measured; that one writer's run of essays on one clause counts as one moving thing; and one
> of two things. Either we fix now how the reader's numbers become distances on the cone, and how a writer's
> essays are counted when one early essay is followed by a long silence, and what "five looks in a row" counts;
> then the essays can be used again later. Or we accept that these essays are used up for this one question,
> and then even a pass leads nowhere further in this collection.
>
> Only if it passes cleanly, on both measures and on both sides, would we come back to you about the careful
> checks on single writers, which cost far more: about 7,000 more Claude calls and 8,400 from a second model,
> for six runs, all Hamilton's or Madison's.
>
> Should we run this one question, at up to 1,300 Claude calls, or read nothing from this collection for now?

**Drafted pick for the head [F3, F4]:** run the direction check alone only if Will is also willing to fix the
three things above first (the conversion, the look-counting rule, the reading of "five looks in a row"), at a
ceiling of 1,300 Claude calls, with no date probe, no second reader and no single-writer step until the verdict
is in. If he is not, read nothing from this collection for now: with the essays spent a pass opens nothing here,
and the likeliest result, "the other way", would be as much about the reader as about the writers. The owner's
guess (PROTOCOL-DRAFT §9, revised under #58's frozen definition [F2]): the other way 55%, undecided 25%, our way
15%, too few moves to count 5%.

**[recheck R2] The head's pick, replacing the draft above (the head's, pending Will).** Two questions go to Will together, not one:
- First, the change to the frozen rule for an essay's error (PROTOCOL-DRAFT §11): under the rule as frozen, a writer who stands still but whose essays mix general and particular paragraphs reads as moving "the other way" about three times in four, so the likeliest result of the check would rest partly on a known flaw; the change removes that false cause and costs power against a rule that moves a little (catching a one-step false rule falls from about nine in ten to one in three; two-step and larger moves are still mostly caught). The head's pick: adopt the change for the direction check before anything is read, because the check's purpose is to rule the route out only on real evidence, and a false "other way" would kill the route for a reader's reason; it also makes the check cheaper (the 845-call form becomes valid).
- Then the spending question: run the direction check alone, at a ceiling of 1,300 Claude calls, with the reader checked first, only if Will also fixes the conversion, the look-counting rule and the reading of "five looks in a row" before any essay is read; no date probe, no second reader, no single-writer step until the verdict is in. If he does not want to fix those now, read nothing from this collection yet.
The owner's guess above is kept on record; under the changed error rule the owner's earlier guess (against 35%, undecided 35%, no count 15%, with 15%) is the one that applies.

## 8. What was not done

- No Founding Reader call: no paragraph text, so the condition-3 paragraph counts and the keyword subsets are
  not known; counts use the metadata's paragraph totals with a cap (§3).
- No reader or language-model call of any kind; no verification of the D1 route; no latency measured; no price
  checked.
- The look-counting rule's wording was not taken from #86 (kept out, as briefed); the rule in §1 is this
  draft's stated working rule.
- The section-grain alternative was counted (12 extra essays, 168 paragraphs at the cap) but not costed route by
  route or built into the protocol.
- The single-writer route is costed and outlined, not designed to freeze: its predictions, its pairwise-reader
  protocol, its loneness rule's parameters (#56: f, "present", the azimuth conversion) and its twin are left to
  its own draft.
- The desk checks of the rule (§5) are on declared score tables, not a simulation of the reader; no rounding to
  the reader's steps was modelled in them.
- [F10] The code that classes each step (an essay's error under #58's definition and under the proposal, the
  wobble's upper bound, the step floor, the fallback for an essay with one paragraph) was not written;
  `signtest85.verdict` takes steps already classed. Step 0 must write, commit and test it.
- No measure of the reader's per-essay shift was designed beyond the length correlation printed beside an
  "against" [F1].
- No commit, no tracker write.

## Files

- `brief.md`: the brief, verbatim.
- `PROTOCOL-DRAFT.md`: the draft, NOT IN FORCE.
- `runs85.py`, `runs85-output.txt`, `runs85.json`: the run table, readings and call counts.
- `signtest85.py`, `signtest85-output.txt`, `signtest85b.py`, `signtest85b-output.txt`: the verdict rule on
  declared score tables.
- `predictions85.md`: written before each script's first run, scored after.
- `errata85.py`, `errata85-output.txt`: #58's read counts on #58's own widening scope [F9].
- `review.md`, `review-probe-*`: starscream's review and probes (not the owner's).

tracker #85

STATUS: errata applied, records/runs/20261028-first-real-check/ (PROTOCOL-DRAFT.md, RESULTS.md, errata85.py, errata85-output.txt; unchanged: runs85.py, signtest85.py, signtest85b.py, predictions85.md and their outputs). Not run: any reader, language-model or Founding Reader call.
