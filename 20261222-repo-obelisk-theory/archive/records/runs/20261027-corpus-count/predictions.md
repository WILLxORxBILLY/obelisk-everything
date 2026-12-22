# Predictions: how many writers have several dated essays on one subject (tracker #81)

```text
tracker: #81   owner: quintus-prime   reviewer: to be named by the head (not the owner)
source: The Founding Reader, source_version founding-source-1.4a74854da765 (as #44); fetch date of the count
  will be recorded in corpus-metadata.json
written: 2026-10-27, before any systematic call. Calls made so far: 0 Founding Reader calls (one ToolSearch
  call loaded the four tools; nothing was fetched). Inputs read: #43 SCOPE.md §1.2, #64 v2 RESULTS.md §1,
  #78 RESULTS.md §1, §6, §7, the reader protocol's PROTOCOL-v2.md §3 (topic table, spot checks) and #44's
  probe-sources-20261027-v36.json (shape of earlier tool output only).
status: predictions. Nothing is counted yet. Nothing here is adopted; the drawing rule stays unselected (#8).
```

## 0. What is estimated, and what follows from the definitions alone

**Estimand.** For each writer and each subject (two declared subject definitions, §1.2), the number of
*dated looks*: distinct published dates among that writer's documents on that subject, as the tool gives them.
From these, the supply the population test could draw on: how many (writer, subject) stands have at least four
looks, and at least six, and what share of the 136 documents they use.

**From the definitions alone, not predictions (they cannot miss):**
- Stands with six or more looks are a subset of those with four or more; five-or-more lies between.
- Merging same-date essays into one look can only lower a count of looks, never raise it.
- Under definition (b), the coarse (section) level only merges subjects: a writer's look count on a section is at
  least his count on any one provision unit inside it. So each fine stand with k looks implies a coarse stand
  with at least k looks, but the number of coarse stands can be smaller than the number of fine ones, since
  several fine stands may merge into one.
- Under one writer, the number of essay-disjoint stands with k looks is at most floor(E/k), with E his essays
  that appear in any such stand.

**Already known before the count (corroborated earlier, so not scored as predictions):** Federalist 81 is dated
1788-05-28 in this source (#44, f81-p021). Brutus V, VI, VII, XIV, XV, Federalist 33 and 36, and Federal
Farmer X carry the dates #43 §1.2 lists as corroborated. The reader protocol's spot check found the
addresses-provision route links Federal Farmer IX–X, not II, III, VII or VIII, to the size of the House.

## 1. Counting rules (frozen before the count)

### 1.1 Writer

- **W1 (primary): the tool's attribution per document, as a string.** One declared normalisation only: trim
  whitespace and case. "Publius" is three authors: each number is counted under the author the tool names for it.
- **Joint numbers** (Federalist 18–20 are traditionally Hamilton and Madison together): if the tool names two
  authors, the pair is its own writer string. It is not split and not given to either.
- **Disputed numbers** (traditionally 49–58, 62, 63): counted under the author the tool attributes, with a flag
  `disputed` whenever the tool's attribution note marks a dispute. A sensitivity count drops every flagged
  document.
- **W2 (reported beside W1): the pen name.** Publius as one writer, Brutus, Federal Farmer, Cato as given. Under
  W2, Madison's and Hamilton's essays on one subject merge.
- **No writer:** the four foundational documents (texts of bodies, not essays) are never a writer's look. They
  stay in the denominator of 136. A founding-era or standalone document is a writer's look under the name the tool
  attributes.

### 1.2 Subject

- **(a) Curated debate.** A document belongs to debate D if the tool associates it with D. The source of record is
  the document's first page ("associated debates"). The debate's own listing (get_founding_debate) is pulled too,
  and any disagreement between the two is reported, not resolved. If the two disagree, the document page governs.
- **(b) Provision tags.** If the first page lists provisions, they are used. If it gives only connection counts,
  (b) is pulled from the tool's `addresses-provision` connections, provision side first (one reference per
  constitutional article/section, following next_offset to null), with a document-side pull wherever a document's
  provision-connection count is not matched. Two levels, both declared:
  - **(b-unit), primary for (b):** the constitutional paragraph ids in the connection's passages (finest grain).
  - **(b-section), coarse:** the article/section the reference names.
  - A connection type other than `addresses-provision` never makes membership.
- If the tool exposes neither field, (b) is reported as not available and (a) alone is used.

### 1.3 Looks, gaps and usable stands

- **Look** = one distinct published date among a stand's documents. Same-date documents merge into one look. A
  document with several dates (a serial) contributes one look per date only if the tool dates each instalment;
  otherwise its one date.
- **Gap** = days between consecutive looks.
- **Usable at four (six)** = a stand with at least four (six) looks, counted in three ways:
  - all such stands;
  - stands that share no document (essay-disjoint), with a greedy lower bound and the floor(E/k) upper bound;
  - distinct writers.
- **Coverage** = documents in the union of such stands, divided by 136.

### 1.4 Thresholds for the pick (frozen now)

- **"Enough for four looks"** means at least **10 essay-disjoint stands** with four or more looks. Ten is #64 v2's
  smallest design that counted, and only in the default pool; pools rich in stands near the surface needed 40.
  So 10 to 39 is reported as "enough only if the real stands are not mostly near the surface", and 40 or more as
  enough under every pool #64 tried.
- **"Enough for six looks"** means at least **20 essay-disjoint stands** with six or more looks. Twenty is the
  smallest group #78 tested, and even there its frozen claim failed.
- The pick uses W1 and the primary level of each definition. W2, the disputed-dropped count and (b-section)
  are reported, but they cannot turn "not enough" into "enough".

### 1.5 Order and budget

The calls run in this order:
1. the catalogue;
2. the debate catalogue and each of the 15 debates;
3. each document's first page, in catalogue order;
4. the connections pulls.

**Cap: 400 tool calls.** Stop rule: if the cap is reached, or more than 7 of the 136 documents (5%) cannot be
fetched, the count stops where it is. The result is reported as partial, with every missing document named.
Order cannot select the evidence, since nothing is being decided per document.

## 2. Predictions

Ranges are 80% intervals unless marked. **Coin flip** means I give it 40–60%.

### P1. Tool shape

- **P1.1** The first page gives exactly one published date per document for the 85 Federalist numbers, the
  Brutus, Federal Farmer and Cato documents and the Pennsylvania Minority. *Coin flip:* whether any standalone
  serial (for example Luther Martin's Genuine Information) carries several dates.
- **P1.2** The first page lists associated debates and connection counts, but **not** provision ids (70%). So
  (b) needs the connections pulls.

### P2. Dates and the Federalist break

- **P2.1** All of Federalist 78–85 share the date 1788-05-28 (85%; 81 is already known).
- **P2.2** Hamilton's essays on the courts (78–83) therefore make **one** look under either definition, and they
  give no stand on the judiciary.

### P3. Definition (a): the curated debates

A debate pairs a few excerpted documents per side, so per writer it holds few.

| stands with ≥ k looks (W1) | predicted | interval |
|---|---|---|
| ≥2 | 15 | 8–25 |
| ≥3 | 5 | 2–10 |
| ≥4 | 1 | 0–3 (*coin flip* whether 0) |
| ≥5 | 0 | 0–1 |
| ≥6 | 0 | 0 (90%) |

- **P3.1** Under (a), fewer than 10 stands with four looks: "not enough for four looks" (90%).
- **P3.2** "Not enough for six" (≥95%).
- **P3.3** The best (a) stand, if any reaches four, is Brutus on the judiciary or Hamilton on taxing.

### P4. Definition (b-unit): provision connections at paragraph grain

The connections are curated and selective, as the spot check showed for the Federal Farmer.

| stands with ≥ k looks (W1) | predicted | interval |
|---|---|---|
| ≥2 | 50 | 25–90 |
| ≥4 | 9 | 4–18 |
| ≥5 | 6 | 2–12 |
| ≥6 | 3 | 1–8 |

- **P4.1** Essay-disjoint stands with four looks, ≥10: **coin flip, leaning no (40%)**.
- **P4.2** Essay-disjoint stands with six looks, ≥20: no (95%).
- **P4.3** Coverage of the 4+ stands: 20–45 documents, 15–33% of 136.

### P5. Definition (b-section): coarse

| stands with ≥ k looks (W1) | predicted | interval |
|---|---|---|
| ≥4 | 18 | 10–35 |
| ≥6 | 8 | 4–15 |

- **P5.1** Article I, Section 8 is the largest bucket, and one Hamilton stand on it spans most of Federalist
  23–36 (8+ looks).
- **P5.2** Fewer than 20 disjoint six-look stands (85%).

### P6. Named cases (W1, b-unit unless stated)

| case | predicted looks | predicted gaps (days) | condition |
|---|---|---|---|
| Hamilton on the taxing clause (Federalist 30–36) | 5 (30, 31, 32/33, 34/35, 36) | 4, 1, 3, 3 | the tool links all to the clause; coin flip on 32 |
| Hamilton on armies and militia (24–29) | 4–6 | 1–3 days, then one gap near two weeks before 29 | |
| Brutus on the judiciary (XI–XV) | 5 | 7, 14, 7, 21 | from #43, three dates still unrecorded |
| Brutus on armies (VIII–X) | 3 | 7, 7 | |
| Madison on the size of the House (52–58) | 6–7 | 1–4 each | **exists only through disputed numbers**: drops to 0 in the disputed-dropped sensitivity (90%, if the tool flags them) |
| Hamilton on the presidency (67–77) | b-section: 8–11; b-unit: split, likely no single unit ≥6 (*coin flip*) | 1–4 each | |
| Federal Farmer on the House | 2 (IX, X) | | from the spot check |
| Cato on the presidency (IV, V) | 2 | | |

**P6.1** The single best stand under W1 is Madison on the House (*coin flip* against Hamilton on the presidency at
section level). With disputed numbers dropped, it is Hamilton on the taxing clause or Brutus on the judiciary.

### P7. Gap patterns (stands with 4+ looks, b-unit)

- **P7.1** Median gap 3 days (*coin flip* between 2 and 5). Minimum 1 day.
- **P7.2** Maximum gap of 50 days or more if any 4+ stand crosses Federalist 77 → 78 (April 2 → May 28) or the
  Federal Farmer's two pamphlets (about October 13 → December 25). Otherwise 21 days (Brutus XIV → XV).
- **P7.3** Publius stands run at 1–4 days a step, Brutus at 7–21, and the Federal Farmer at 1–3 within a
  pamphlet. **No stand is evenly spaced:** in every 4+ stand the ratio of its largest gap to its smallest is 2 or
  more (80%).

### P8. Writers and independence

- **P8.1** Under W1 the 4+ stands (b-unit) come from at most four writers: Hamilton, Madison, Brutus and perhaps
  the Federal Farmer (85%). Hamilton supplies the most.
- **P8.2** Under W2, Publius stands merge across authors. The count of 4+ stands rises by 0–4, with Publius on
  elections or on the Senate the likeliest gains.

### P9. The pick this predicts

- **Four looks.** "Not enough" under (a), and *coin flip leaning not enough* under (b-unit). Even if 10 is
  reached, the stands come from three or four writers, so the stands' blur is unlikely to be independent from
  stand to stand. #64 v2 assumed that independence, and this count does not test it.
- **Six looks.** Not enough under any definition.

## 3. What a reviewer should check these against

- **Whole-scope identity:** the count covers all 136 documents of this source version, not the subset #44 touched.
- **An adversarial table the rules must not pass:** (b-section) Article I §8 as one subject turns Hamilton's
  23–36 into one long stand. It must not be reported as several usable stands, since the essay-disjoint count
  forbids that. It must also not carry the pick, since the pick uses (b-unit).
- **A Federal Farmer letter linked to many provisions** must not be counted as many independent looks. The
  essay-disjoint count and the distinct-writer count guard this.

tracker #81
