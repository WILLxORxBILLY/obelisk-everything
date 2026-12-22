# Results: how many writers have several dated essays on one subject (tracker #81)

```text
tracker: #81   owner: quintus-prime   reviewer: starscream (review.md, committed 17b703a: PASS WITH CHANGES, 7 findings)
question: S0 from #64. The supply of dated runs of essays (writer x subject) for the real-motion population test.
source: The Founding Reader MCP tool, source_version founding-source-1.4a74854da765; fetched 2026-10-27.
committed before any source call: 4cb016f (brief.md, predictions.md sha256 b10fe6bbd187...); worktree HEAD at fetch 4cb016f.
calls: 188 Founding Reader calls of a 400 cap, in the frozen order. 136 of 136 documents fetched; no stop rule fired (calls-log.md).
data: corpus-metadata.json sha256 0f6d08b5... (unchanged since the count commit d9e1f37); count81.py sha256 822161b1...;
      count-output.txt sha256 2a7001d1...; count-output-small.txt (every 2- and 3-look stand listed) sha256 5811e628...
errata: review findings F1-F7 applied with no new source call; each change is marked [F<n>]. count81.py was
      rerun on the committed json only: every table line is identical to the d9e1f37 output, and the only new
      lines are the [F1] literal-rule counts. Uncommitted when written.
reading: none. No passage was read or interpreted. Only the tool's metadata fields were used: dates, attribution,
      appears_in_debates, and the provision anchors of its addresses-provision links. Passage text was returned
      by the tool and passed through the context unread; none of it is stored.
status: count complete, review errata applied. Nothing is adopted. The drawing rule stays unselected (#8).
```

## 1. In plain words

**The count.** I counted, without reading anything, how many writers in the collection have several essays
on one subject, each with its own date. A run of essays by one writer on one subject is a "stand". Each
distinct date in it is a "look", so two essays printed on the same day make one look. Subjects were taken in
two ways, both declared in advance, both defined by the tool's own editors.

**(a) The tool's fifteen curated debates.** No writer has four dated essays in any one debate.
- The best runs have three: Hamilton on the presidency (Federalist 69, 70, 72) and Hamilton on armies
  (Federalist 24, 26, 29).
- Eleven runs have two or more.
- A curated debate holds only two to seven documents, so it cannot carry a long run.

**(b) The tool's links from each essay to the clauses it discusses.**
- **Four looks.** Eight stands reach four. They come from only two writers, Hamilton (six stands) and Madison
  (two), so all are Publius, all on the side defending the Constitution. Some share essays. [F1] Taken whole,
  only four can be used together without sharing an essay; seven can if a long run may be shortened to four of
  its looks to avoid a shared essay (a reading decided after the fetch, D6).
- **Six looks.** Two stands reach six: Hamilton on the taxing clause (7 looks, Federalist 12 to 36) and Madison
  on the apportionment of representatives (6 looks, Federalist 10 and 54 to 58). Madison's run rests on numbers
  the tool marks as once disputed. Dropping those leaves one six-look stand, and three usable at four taken whole
  (five if shortened).
- **The other side.** [F2] By the collection's clause links, no opponent of the Constitution has four dated
  essays on any one clause. The links are the editors' selection and are sparse for the opponents: every Brutus
  essay carries only one or two, and six of the eighteen Federal Farmer letters and two of the seven Cato letters
  carry none. So this is a fact about the links, not proof that no opponent wrote four. The best have three:
  - Brutus on the taxing clause (V, VI, VII), on armies (VIII, IX, X) and on the reach of federal courts
    (XI, XII, XIII);
  - Cato on treaties and appointments (IV, VI, VII);
  - the Federal Farmer on the House (VII, IX, X).
- **Brutus on the judiciary.** The run #43 called "the best shape the corpus offers" splits across clauses in
  the tool's links:
  - XI to XIII are tagged to the extent of federal jurisdiction;
  - XIV to appeals;
  - XV to the tenure of judges.

**A coarser reading, one subject per Article and section.** Ten stands reach four. [F1] Ten can be used together
if a long run may be shortened to avoid shared essays, eight if not. They come from four writers:
- Hamilton five;
- Madison two;
- Brutus two (Article I section 8, I and V to X; Article III section 2, XI to XIV);
- the Federal Farmer one (Article I section 2, VII, IX, X, XII). [F4] This one depends on dating the Farmer's
  letters by their own dates, while the Federalist's last numbers carry one book date (§5).

Five stands reach six, of which four can be used together.

**Dates.** Hamilton's last eight numbers (Federalist 78 to 85, the judiciary essays 78 to 83 among them) all
carry the one book date of May 28, 1788. They make a single look and give the judiciary no run at all.

**Spacing.** No run is evenly spaced.
- At clause level, in every run of four or more, the longest gap is at least three times the shortest. [F5] At
  section level that holds for all but two runs: Brutus III.2 (gaps 7, 14, 7, ratio 2) and the Federal Farmer's
  I.2 (gaps 4, 3, 5, ratio 1.7).
- The median gap is three days. The Federalist moves one to four days a step, and Brutus seven to fourteen.
- Long lead gaps appear wherever an early essay touches the same clause, for example Federalist 10 to 54,
  82 days.

**What this means for the planned test.**
- #64's design needs at least ten independent stands with four looks each. That is in its default pool; pools
  rich in stands near the surface needed forty.
- #78's six-look reading needs at least twenty stands with six looks.
- The clause-level supply is four stands at four looks taken whole (seven if shortened) and two at six, from two
  writers. The section-level supply is eight at four taken whole (ten if shortened) and four at six, from four
  writers, half of them Hamilton. [F1]

Under the thresholds frozen before the count, the supply is **not enough for four looks and not enough for
six**. Even the most favourable reading reaches the four-look floor only exactly, only at the coarse grain the
frozen rule set aside for the pick, and only if long runs may be shortened (eight if not). [F1] Its stands come mostly from one writer defending the clauses he
describes.

## 2. What was run, and what was declared after the fetch

**Run, as frozen (predictions.md §1).**
- **Writer.** Writer W1 is the tool's attribution string. Writer W2 is the pen name (Publius as one writer).
  Disputed numbers are counted under the attributed author and flagged; a separate reading drops them. Joint
  numbers 18 to 20 ("Madison, with Hamilton") are their own writer.
- **Looks and gaps.** A look is one distinct published date. A gap is the number of days between looks.
- **Subjects.** (a) is the curated debate, with the document page governing. (b-unit) is the paragraph of the
  Constitution anchored by an addresses-provision link. (b-section) is that paragraph's Article and section.
- **Usable stands.** [F1] Frozen: "stands that share no document (essay-disjoint), with a greedy lower bound and
  the floor(E/k) upper bound". Read literally, whole stands may not share a document. The count reports that
  literal number (exact, by exhaustive search) beside the trimmed number of D6.
- **Coverage** is documents in the union of all stands with at least k looks, divided by 136.

**Declared after the fetch** (the frozen text did not settle these; each is reported both ways where it
matters):

- **D1. Omitted anchors count.** Some links list anchored paragraphs under `omitted_unit_ids` (anchors not
  displayed). The tool matches section queries on them. For example, Federalist 69 is returned for Article II
  section 3 only through an omitted unit. So they are counted in the primary reading, and the shown-only
  reading is reported beside it. The reader protocol's §3 rule treats them the other way for its own purpose.
  [F1] Under the trimmed reading (D6) the two give the same usable counts: seven at four and two at six (clause
  level), ten at four and four at six (section level). Under the literal reading they do not agree at four
  looks: clause level 4 with omitted anchors, 6 shown-only; section level 8 and 9. At six they agree (2 and 4).
  The primary (omitted anchors in) is the smaller of the two in both cells, and neither reaches the floor.
- **D2. Twenty-three links tie an essay to the Constitution as a whole, with no paragraph** (for example
  Federalist 1, 39, 45 to 48, 51, Brutus I, II and Federal Farmer I). They name no provision, so they are
  outside (b).
- **D3. Section boundaries are the tool's own.** They come from the paragraph lists it returned for each
  section query (85 paragraphs mapped; no anchor was left unmapped).
- **D4. Documents that cannot give a look are excluded.** The four foundational texts are excluded from
  writers, as frozen. Rush 1773 is excluded because the tool gives a year only. The Boston petition (1788-02-27)
  and the Abolition Society memorial (1790-02-03) carry composed or signed dates only. Those dates are used, and
  neither forms a run.
- **D5. The provision-side pull was complete, so no document-side pulls were made.** The tool's whole-document
  listing has 174 links. 151 of them carry anchors, all found by the section pulls with identical anchor sets,
  and 23 are document-level.
- **D6. [F1] Trimming long stands (decided after the fetch, not frozen).** A stand with more than k looks may be
  shortened to k of its looks, choosing dates whose essays no other selected stand uses. Splitting one long
  stand into several is still not allowed (predictions.md §3). Every usable count is now given both ways:
  literal (whole stands) and trimmed. The trimmed counts were computed greedily; the reviewer's exhaustive
  search found the greedy equal to the exact optimum in every cell.
- **[F7] Excluded set checked.** count81.py now stops unless the excluded documents are exactly the declared
  ones (the four foundational texts and Rush 1773). It was tested on a copy with one malformed date, and it
  stopped. On the committed json it runs, and the tables are identical to the d9e1f37 output.

**Checks of the transcription** (calls-log.md):
- 114 of the 132 non-foundational documents were checked against machine-parsed tool fields, with zero date
  or attribution mismatches.
- All fifteen debate listings match the documents' own `appears_in_debates` fields exactly.

## 3. Tables (W1 unless marked; looks = distinct dates)

### 3.1 Stands by number of looks

| subject | 2 | 3 | 4 | 5 | 6+ | at least 4 | at least 6 |
|---|---|---|---|---|---|---|---|
| (a) curated debates | 9 | 2 | 0 | 0 | 0 | 0 | 0 |
| (a), W2 pen name | 10 | 3 | 0 | 0 | 0 | 0 | 0 |
| (a), disputed dropped | 7 | 2 | 0 | 0 | 0 | 0 | 0 |
| (b-unit) clause | 21 | 11 | 4 | 2 | 2 | 8 | 2 |
| (b-unit), W2 pen name | 21 | 15 | 3 | 1 | 5 | 9 | 5 |
| (b-unit), disputed dropped | 19 | 11 | 3 | 2 | 1 | 6 | 1 |
| (b-unit), shown anchors only | 20 | 9 | 5 | 1 | 2 | 8 | 2 |
| (b-section) Article/section | 10 | 7 | 5 | 0 | 5 | 10 | 5 |
| (b-section), W2 pen name | 9 | 7 | 3 | 0 | 7 | 10 | 7 |
| (b-section), disputed dropped | 9 | 7 | 5 | 0 | 4 | 9 | 4 |

Counting dated essays instead of distinct dates moves a few stands up one bin (for example (b-unit) 4: 5,
6+: 2). Hamilton's taxing stand has 8 essays on 7 dates. count-output.txt has both counts.

### 3.2 Writers by their best stand (how many writers have 2, 3, 4, 5, 6+)

| subject | best 2 | best 3 | best 4 | best 5 | best 6+ | which writers reach 4 |
|---|---|---|---|---|---|---|
| (a) | 3 (Brutus, Madison, Federal Farmer) | 1 (Hamilton) | 0 | 0 | 0 | none |
| (b-unit) | 1 (Jay) | 3 (Brutus, Cato, Federal Farmer) | 0 | 0 | 2 (Hamilton 7, Madison 6) | Hamilton, Madison |
| (b-section) | 0 | 2 (Jay, Cato) | 1 (Federal Farmer) | 0 | 3 (Hamilton 17, Madison 8, Brutus 7) | Hamilton, Madison, Brutus, Federal Farmer |

Joint numbers 18 to 20 form no stand. Martin, Mason, the Pennsylvania Minority and the founding-era writers
have one dated document each, so they cannot form a stand by construction.

### 3.3 What the population test could use

[F1] "Literal" = whole stands that share no document (the frozen wording, exact). "Trimmed" = long stands may be
shortened (D6; greedy, equal to the exact optimum per the review).

| subject | usable at 4: literal / trimmed | writers | documents covered (of 136) | usable at 6: literal / trimmed | writers | documents covered |
|---|---|---|---|---|---|---|
| (a) | 0 / 0 | 0 | 0 (0%) | 0 / 0 | 0 | 0 (0%) |
| (b-unit) | **4 / 7** | 2 | 32 (23.5%) | **2 / 2** | 2 | 14 (10.3%) |
| (b-unit), shown anchors only | 6 / 7 | 2 | 32 (23.5%) | 2 / 2 | 2 | 13 (9.6%) |
| (b-unit), disputed dropped | 3 / 5 | 1 | 24 (17.6%) | 1 / 1 | 1 | 8 (5.9%) |
| (b-unit), W2 | 5 / 8 | 1 | 39 (28.7%) | 3 / 5 | 1 | 32 (23.5%) |
| (b-section) | **8 / 10** | 4 | 61 (44.9%) | **4 / 4** | 3 | 45 (33.1%) |
| (b-section), shown anchors only | 9 / 10 | 4 | 61 (44.9%) | 4 / 4 | 3 | 40 (29.4%) |
| (b-section), disputed dropped | 7 / 9 | 4 | 53 (39.0%) | 3 / 3 | 2 | 37 (27.2%) |
| (b-section), W2 | 6 / 10 | 3 | 66 (48.5%) | 4 / 7 | 2 | 58 (42.6%) |

Writers and coverage count every stand with at least k looks, as frozen.

Why the two readings differ at clause grain, from the stands in §3.4:
- **Trimmed: exactly 7.** Hamilton's stands on the necessary-and-proper clause and on the supremacy clause are
  the same four essays (15, 16, 21, 33), so at most one can be used. Every other overlap can be trimmed away.
- **Literal: exactly 4.** Taken whole, the taxing stand shares Federalist 21 with those two, the treaties stand
  shares 69 with the executive stand, and Madison's two stands share 10 and 57. That leaves Hamilton three and
  Madison one.
- **(b-section) at 6 looks: exactly 4.** Hamilton's Article II section 1 and section 2 stands both need all six
  of their looks and share Federalist 69.

### 3.4 Every stand with four or more looks

**(b-unit), clause level, W1.** Dates are 1787 unless marked '88.

| looks | writer | clause (tool paragraph) | essays and dates | gaps (days) |
|---|---|---|---|---|
| 7 | Hamilton | taxing power (const-p025) | Fed 12 Nov 27; 21 Dec 12; 30 Dec 28; 31 Jan 1 '88; 32 Jan 2; 34 + 35 Jan 5; 36 Jan 8 | 15, 16, 4, 1, 3, 3 |
| 6 | Madison (disputed except 10) | apportionment, size of House (p004) | Fed 10 Nov 22; 54 Feb 12 '88; 55 Feb 13; 56 Feb 16; 57 Feb 19; 58 Feb 20 | 82, 1, 3, 3, 1 |
| 5 | Hamilton | armies (p036) | Fed 8 Nov 20; 23 Dec 18; 24 Dec 19; 25 Dec 21; 26 Dec 22 | 28, 1, 2, 1 |
| 5 | Hamilton | treaties and appointments (p063) | Fed 67 Mar 11 '88; 69 Mar 14; 75 Mar 26; 76 Apr 1; 77 Apr 2 | 3, 12, 6, 1 |
| 4 | Hamilton | necessary and proper (p042) | Fed 15 Dec 1; 16 Dec 4; 21 Dec 12; 33 Jan 2 '88 | 3, 8, 21 |
| 4 | Hamilton | supremacy (p082) | the same four essays | 3, 8, 21 |
| 4 | Hamilton | executive vesting and term (p054) | Fed 69 Mar 14 '88; 70 Mar 15; 71 Mar 18; 72 Mar 19 | 1, 3, 1 |
| 4 | Madison (disputed except 10) | House elections (p002) | Fed 10 Nov 22; 52 Feb 8 '88; 53 Feb 9; 57 Feb 19 | 78, 1, 10 |

Gaps over these eight stands: n = 31, median 3, minimum 1, maximum 82. Longest/shortest gap per stand: 3 to 82,
and at least 2 in 8 of 8. Over all stands with two or more looks: median 7, maximum 195.

**(b-section), Article/section level, W1.**

| looks | writer | section | essays | gaps |
|---|---|---|---|---|
| 17 | Hamilton | I.8 | Fed 7, 8, 11, 12, 15, 16, 21, 23 to 26, 29 to 36 (Nov 15, 1787 to Jan 9, 1788) | 5, 4, 3, 4, 3, 8, 6, 1, 2, 1, 6, 4, 1, 3, 3, 1 |
| 8 | Madison | I.2 | Fed 10, 52 to 58 | 78, 1, 3, 1, 3, 3, 1 |
| 7 | Brutus | I.8 | I, V, VI, VII, VIII, IX, X (Oct 18 to Jan 24) | 56, 14, 7, 7, 7, 7 |
| 6 | Hamilton | II.1 | Fed 68 to 73 | 2, 1, 3, 1, 2 |
| 6 | Hamilton | II.2 | Fed 67, 69, 74 to 77 | 3, 11, 1, 6, 1 |
| 4 | Brutus | III.2 | XI, XII, XIII, XIV (Jan 31 to Feb 28) | 7, 14, 7 |
| 4 | Hamilton | I.3 | Fed 9, 65, 66, 84 | 107, 1, 81 |
| 4 | Hamilton | VI | Fed 15, 16, 21, 33 | 3, 8, 21 |
| 4 | Madison | I.8 | Fed 41 to 44 | 3, 1, 2 |
| 4 | Federal Farmer | I.2 | VII, IX, X, XII (Dec 31 to Jan 12) | 4, 3, 5 |

Over these ten stands the median gap is 3, the range 1 to 107, and 9 of 10 have longest/shortest at least 2.
Federal Farmer I.2 has 1.7.

**(a) curated debates.** Nothing reaches four. Every stand with two or more looks (W1):
- **Three looks:**
  - Hamilton, presidency (69, 70, 72; gaps 1, 4);
  - Hamilton, armies (24, 26, 29; gaps 3, 18).
- **Two looks:**
  - Brutus, taxation (V, VI);
  - Hamilton, taxation (30, 31);
  - Madison: consolidation (39, 45), House (55, 57), size of republic (10, 14), slavery (42, 54);
  - Federal Farmer: consolidation (I, XVII; 107 days), House (II, VII; 83 days), treaties and appointments
    (XI, XIII).

### 3.5 The best cases named

| reading | best stand | dates |
|---|---|---|
| four or more, opponent of the Constitution, clause level | none; best three: Brutus on taxing (Dec 13, Dec 27, Jan 3), armies (Jan 10, 17, 24), federal jurisdiction (Jan 31, Feb 7, Feb 21) | weekly, one gap of 14 |
| four or more, opponent, section level | Brutus I.8 (7 looks), Brutus III.2 (4), Federal Farmer I.2 (4) | §3.4 |
| six or more, clause level | Hamilton taxing (7), Madison apportionment (6, disputed numbers) | §3.4 |
| most evenly spaced four-plus run | Federal Farmer I.2 (gaps 4, 3, 5) at section level; Hamilton executive (1, 3, 1) at clause level | |

## 4. Predictions: held or missed

Scored against predictions.md as committed (4cb016f). "Coin flip" items are scored but carry no weight.

| item | predicted | found | verdict |
|---|---|---|---|
| P1.1 one date per document; Martin serial dated per instalment (coin flip) | one date; coin flip | one date for all; Martin's instalments not dated separately | held; coin flip came out "no" |
| P1.2 first page has no provision ids (70%) | no ids | connection counts only | held |
| P2.1 Fed 78 to 85 share May 28, 1788 (85%) | yes | yes, all eight | held |
| P2.2 Hamilton's courts essays give no judiciary stand | one look | one look under every reading | held |
| P3 (a) at least 2 / 3 / 4 / 5 / 6 | 15 (8-25) / 5 (2-10) / 1 (0-3) / 0 (0-1) / 0 | 11 / 2 / 0 / 0 / 0 | all within the intervals; at least 3 at the low edge |
| P3.1, P3.2 (a) not enough for four (90%), for six (95%) | not enough | 0 and 0 | held |
| P3.3 best (a) stand, if four: Brutus judiciary or Hamilton taxing | conditional | none reaches four; best are Hamilton presidency and armies (3) | not applicable; best cases differ |
| P4 (b-unit) at least 2 / 4 / 5 / 6 | 50 (25-90) / 9 (4-18) / 6 (2-12) / 3 (1-8) | 40 / 8 / 4 / 2 | all within the intervals |
| P4.1 at least 10 disjoint at four (40%, leaning no) | no | 4 literal, 7 trimmed [F1] | held (lean) |
| P4.2 at least 20 disjoint at six (5%) | no | 2 | held |
| P4.3 coverage 20-45 documents, 15-33% | | 32, 23.5% | held |
| P5 (b-section) at least 4 / at least 6 | 18 (10-35) / 8 (4-15) | 10 / 5 | within, at the low edge |
| P5.1 one Hamilton I.8 stand over most of 23 to 36, 8+ looks | yes | 17 looks, Fed 7 to 36 | held |
| P5.2 fewer than 20 disjoint at six (85%) | yes | 4 (both readings) | held |
| P6 Hamilton taxing | 5 looks (30 to 36), gaps 4, 1, 3, 3 | 7 looks: the tool adds Fed 12 and 21; 30 to 36 give exactly 5 looks, gaps 4, 1, 3, 3; Fed 33 is tagged to necessary-and-proper and supremacy, not taxing | [F6] missed (count 5 vs 7; membership: 12 and 21 added, 33 absent) |
| P6 Hamilton armies | 4-6 looks, short gaps then about two weeks before 29 | 5 looks (8, 23 to 26); 29 is tagged to the militia clauses, not armies; the long gap leads (28 days, Fed 8) | count held, pattern missed |
| P6 Brutus judiciary | 5 looks, gaps 7, 14, 7, 21 | clause level: XI to XIII on one clause (3), XIV and XV elsewhere; section level: XI to XIV (4), XV in III.1 | missed |
| P6 Brutus armies | 3 looks, gaps 7, 7 | 3 looks, gaps 7, 7 | held |
| P6 Madison House | 6-7 looks, gaps 1-4, vanishes without disputed numbers (90%) | 6 looks; vanishes; but the first gap is 82 days (Fed 10) | count and vanishing held; gaps missed |
| P6 Hamilton presidency | section 8-11; clause level likely none at 6 (coin flip) | Article II splits into II.1 (6) and II.2 (6); clause best 5 | section missed; clause held |
| P6 Federal Farmer House | 2 (IX, X) | 3 at clause level (VII, IX, X), 4 at section level (VII, IX, X, XII) | missed |
| P6 Cato presidency | 2 (IV, V) | Cato V is not tagged to Article II; Cato's best is treaties and appointments, 3 (IV, VI, VII) | missed |
| P6.1 best W1 stand is Madison House (coin flip) | Madison | Hamilton taxing (7) ahead of Madison (6) | missed (coin flip) |
| P6.1 without disputed: Hamilton taxing or Brutus judiciary | either | Hamilton taxing | held |
| P7.1 median gap 3 (coin flip 2-5), minimum 1 | 3, 1 | 3, 1 | held |
| P7.2 maximum 21 unless a stand crosses Fed 77 to 78 or the two Farmer pamphlets | 21 | 82 (Fed 10 to 54); no stand crosses either break | missed: early lead essays, not the breaks, make the long gaps |
| P7.3 no 4+ stand evenly spaced, ratio at least 2 (80%) | all | 8 of 8 (clause), 9 of 10 (section) | held |
| P8.1 4+ stands from at most four writers, Hamilton most (85%) | yes | two writers, Hamilton 6 of 8 | held |
| P8.2 W2 adds 0 to 4, likeliest Publius on elections or Senate | +0 to 4 | +1; the gain is Publius on commerce (Fed 7, 11, 12, 42) | count held, identity missed |
| P9 the pick: not enough for four (a); lean not enough (b-unit); six not enough | | as predicted | held |

**Summary.**
- **Every count fell inside its interval.** Several fell at the low edge: (a) at least 3, (b-section) at least
  4 and at least 6.
- **The named cases missed most.** I predicted runs from memory of the series. The tool's clause tags cut those
  runs at different places. Brutus on the judiciary, the Federal Farmer on the House and Cato on the presidency
  all came out different. Hamilton's armies and taxing runs gained early essays and lost Federalist 29 and 33.
- **The largest single miss was the longest gap.** I expected it at a break in publication. It comes from
  Madison's and Hamilton's early essays (Federalist 10, 8, 12) touching a clause months before the main run.

## 5. What this establishes, and what it does not

**It establishes**, for this source version and these two declared subject definitions:
1. **The curated debates cannot supply four-look stands.** No writer has more than three dated essays in one
   debate.
2. **At clause grain the supply is small and comes from one side.**
   - Four four-look stands usable together taken whole, seven if long runs may be shortened [F1]. All are
     Publius (Hamilton, Madison). Two six-look stands.
   - [F2] By the collection's clause links, no opponent of the Constitution reaches four on any clause. The
     links are sparse for opponents (one or two per Brutus essay; none for six Federal Farmer and two Cato
     letters), so an essay the editors did not tag is not counted.
3. **At section grain the supply reaches the four-look floor only exactly and only under trimming** (ten usable
   if long runs may be shortened, eight if not [F1]; four writers, five of the ten Hamilton's). It falls well
   short at six (four).
4. **The Federalist's book-printed numbers 78 to 85 share one date**, so the judiciary gets no Federalist run.
5. **No real run is evenly spaced.** The usual step is one to four days (Federalist) or a week (Brutus), with
   lead gaps of one to three months. #64 and #78 both spaced looks evenly. #82 is measuring what uneven
   spacing costs.

**It does not establish:**
- **That these runs are on one subject in the reader's sense.** Membership is the tool's editorial grouping,
  not the reader protocol's §3 keyword rule, and not a judgement that the writer's stand is the same object
  across the run. #43 already showed that Brutus moves between clauses inside one run. A clause tag can cover
  an essay that mentions the clause in passing.
- **That two names are two writers.** One author may write under several names. Brutus, Cato and the Federal
  Farmer each carry an unsettled attribution, and the tool lists John Williams as a proposed candidate for both
  Brutus and Cato. Publius is three authors, counted apart here. The numbers once disputed between Hamilton and
  Madison (49 to 58, 62, 63) are credited to Madison by the tool and flagged here.
- **That the dates are when readers saw the argument.**
  - The dates are publication dates as the tool gives them.
  - For the Federal Farmer they are the letters' own dates inside two pamphlets.
  - For Federalist 78 to 85 the date is the book edition.
  - [F4] So the two series run on different clocks. One is split by the letters' own dates; the other is
    merged by one printing. The reviewer used outside knowledge, not the tool, placing the second pamphlet's
    printing at about May 1788. By the reviewer's figure, dating the Federal Farmer by pamphlet would cut the
    section-grain count to 9 usable at four (trimmed), from 3 writers. The Federal Farmer I.2 stand, the most
    evenly spaced run, would disappear. The clause grain would be unchanged. A population test would have to
    choose: publication (what readers saw) or composition (when the stand moved). Under a composition clock,
    Federalist 78 to 83 might stop being one look, so the difference cuts both ways.
  - Luther Martin's serial instalments are not dated separately.
- **Anything about series the collection omits.** Centinel, Agrippa, John DeWitt, An Old Whig, the convention
  records and the state-convention speeches are all left out. A larger corpus could change the supply. This
  count says nothing about it.
- **That the stands are independent.** The four-look supply comes from two writers at clause grain and four at
  section grain. #64 v2 assumed blur independent from stand to stand. One writer's stands share his style and,
  for a model reader, a reader-specific bias (#43 §2.4). This count does not test that, but the
  writer-diversity it measures is the reason to doubt it.
- **Where the stands sit.** Whether these stands sit near the surface was not examined. #43's Example B
  expected defenders' cells, which these mostly are, to sit near it. #64 v2 needed forty stands, not ten, for
  pools rich in such stands.

## 6. A line for Will (plain words), with a pick drafted for the head

[F1, F2, F3] Changed after review, with no markers inside the quote:
- [F1] the shared-essay sentence now gives four taken whole, seven if shortened, and eight or ten at section
  grain;
- [F2] the no-opponent sentence now says "by the editors' clause links" and that the links are thin;
- [F3] a new paragraph says why ten at section grain is not enough.

> We counted, without reading any essay, how many writers in the collection wrote several essays on the same
> part of the Constitution on different dates. We used two groupings made by the collection's own editors.
>
> By the collection's fifteen debates, nobody has more than three such essays in one debate.
>
> By the collection's links from each essay to the clauses it discusses, eight runs of four or more dated
> essays exist. All come from two writers, Hamilton and Madison, both writing in favour of the Constitution.
> Many of them share essays. Only four can be used side by side without any essay in common, or seven if we
> allow ourselves to shorten a long run to four of its essays. Only two runs reach six: Hamilton on the power to
> tax, and Madison on how seats in the House are shared out. Madison's run uses essays once claimed by both him
> and Hamilton. By the editors' clause links, no opponent of the Constitution has four dated essays on any one
> clause. Those links are the editors' choice and are thin for the opponents, so an essay they did not tag is
> missed. Brutus comes closest, with three each on taxes, armies, and the reach of the federal courts. And Hamilton's essays on the
> courts all carry one printing date, so they count as a single look.
>
> If a whole section of the Constitution counts as one subject, ten runs of four exist, from four writers. Half
> of them are Hamilton's. All ten can be used together only if long runs may be shortened; otherwise eight. Four
> runs of six can be used together.
>
> The test we designed for the movement of many writers at once needs at least ten such runs of four, and forty
> in the harder cases we tried, or twenty runs of six. The essays are also spaced unevenly, days apart and
> then months apart, where the test assumed even steps.
>
> Ten runs at the coarser grouping does not count as enough, for four reasons. We fixed before counting that
> the decision would rest on the finer, clause-by-clause grouping. Ten meets only the easiest case we tried,
> not the harder ones that needed forty. It drops to eight or nine under stricter readings: if long runs may
> not be shortened, if the essays once disputed are left out, or if the Federal Farmer's letters are dated by
> when they were printed. And half of the ten are one man's, Hamilton's.
>
> So this collection does not hold enough for the test as designed, with four essays or with six.

**Drafted pick for the head: neither.**
- **Do not schedule the population test on this corpus**, at four looks or at six. Clause-level supply (4 at
  four taken whole, 7 if shortened; 2 at six) is below both frozen floors [F1]. The section-level supply reaches
  the four-look floor only exactly and only under trimming (8 taken whole), and the frozen rule does not let it
  carry the pick.
- **The question for Will** (plain words): should we look for a larger collection that adds the other
  opponents' series, accept a much coarser idea of one subject, or set the test of many writers aside and keep
  only the single-writer checks?
- **A larger collection** means outside sources and possibly new tools, which requires asking first.
- **A coarser subject** makes the subject itself less likely to stay one thing across a run. That is the
  problem #43 already found inside Brutus's judiciary essays.

## 7. What was not run

- **No passage was read.** No placement or reading of any kind was made. Topic membership by the reader
  protocol's §3 keyword rule was not run.
- **No document-side connection pulls were made.** They were not needed: the provision-side pulls account for
  all 151 anchored links and the whole-document listing for all 174 (D5).
- **The Bill of Rights document's five links were not pulled.** The amendments are not provisions of the 1787
  text, which is definition (b)'s domain.
- **Exact optimisation.** [F1] Literal-rule counts are exact (exhaustive search in count81.py). Trimmed counts
  are greedy; the reviewer's exhaustive search found them exact in every cell.
- **No external check of dates against other editions was made.** Only the tool's own date fields were used.
- **Where any stand sits on the drawing was not examined**, including whether it sits near the surface.
- **No live refetch after the review.** The errata used the committed json only. No commit or tracker write by
  the owner.

## Files

- `brief.md`: the brief, verbatim.
- `predictions.md`: committed at 4cb016f before any source call.
- `calls-log.md`: every call, in order (188).
- `corpus-metadata.json`: the 136 documents' metadata, the 15 debates' document lists, the
  paragraph-to-section map, and all 174 addresses-provision links with their anchors. No passage text.
- `count81.py`: the count. It reads corpus-metadata.json only, runs with `python3 -I count81.py` (add
  `--small` to list 2- and 3-look stands) and makes no tool calls.
- `count-output.txt`, `count-output-small.txt`: its output (rerun after the errata; tables identical to
  d9e1f37, plus the [F1] lines).
- `review.md` and `review-probe-*`: starscream's review and probes (17b703a).

tracker #81

STATUS: errata applied; paths records/runs/20261027-corpus-count/ (RESULTS.md, count81.py, count-output.txt, count-output-small.txt); not run: passage reading, the reader protocol's §3 membership rule, Bill of Rights links, external date checks, surface position, live refetch.
