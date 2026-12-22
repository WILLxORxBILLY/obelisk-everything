# Review: corpus count S0 (tracker #81)

```text
tracker:   #81
owner:     quintus-prime
reviewer:  starscream (independent; not the owner)
reviewed:  records/runs/20261027-corpus-count/ at d9e1f37 (last commit touching the folder; working tree
           identical to it for these files); predictions.md as committed at 4cb016f
verdict:   PASS WITH CHANGES (7 findings: 0 high, 3 medium, 4 low)
probes:    /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev81/
           extract.py, cmpdocs.py, cmpconn.py (provenance against raw tool responses),
           disjoint_exact.py (exact and literal-rule disjoint counts), ff_pamphlet.py (Federal Farmer dated by
           pamphlet), adv/ (malformed-date input), out.txt, out-small.txt (rerun)
```

## Verdict

The count is sound and every number in the tables reproduces. The data match the tool's own responses
(checked in full, not sampled). The predictions were committed 13 seconds before the first source call. The
drafted pick ("neither; do not schedule the population test on this corpus") follows from the frozen
"enough" rule. It also survives every alternative reading I tried, and each of those readings lowers the
supply. So no finding moves the headline.

The changes are about wording and declaration. Three things need fixing:

- The rule that lets stands become "usable together" by being trimmed is not the frozen text, which says
  stands "share no document". RESULTS presents trimming as part of the frozen rule. Under the literal rule
  the supply is smaller: 4 at clause grain, not 7, and 8 at section grain, not 10.
- "No opponent of the Constitution wrote four dated essays on any one clause" goes into Will's line as a fact
  about history. It is a fact about the tool's sparse, curated links.
- Will's line says "ten runs of four exist" right after "the test needs at least ten", then concludes "not
  enough", and never says why.

## What I reproduced

1. **Order.** `git log` shows predictions.md and brief.md committed at 4cb016f (2026-10-27 22:47:40 -05:00 =
   03:47:40Z). The owner's session transcript (subagent `agent-ac9fa159a99ec8bc3`) has its first Founding
   Reader call at 03:47:53Z, after that commit, and nothing fetched before it except the ToolSearch load. The
   predictions.md sha256 at 4cb016f equals the working copy (b10fe6bb...). predictions.md says it had seen
   #44's earlier tool output (shape and a few dates). That is declared, and those items are excluded from
   scoring.
2. **Call count.** The transcript holds 188 unique Founding Reader calls: 137 get_founding_source, 16
   get_founding_debate and 35 get_founding_connections. That matches calls-log.md.
3. **Rerun.** `python3 -I count81.py` and `--small` on the committed corpus-metadata.json give the same output
   as count-output.txt and count-output-small.txt. The only difference is the header line that points to the
   sha256 values. The sha256 values of the json, script and outputs match those in the RESULTS header. I
   checked every cell of RESULTS §3.1, §3.2 and §3.3, and every row of §3.4, against the rerun. All agree.
4. **Provenance, in full (stronger than the owner's 114-essay check).** I could not refetch: ToolSearch is not
   available to this agent (see "Not checked"). Instead I parsed every raw tool response in the owner's
   transcript, including the harness-persisted large outputs, and compared it with corpus-metadata.json:
   - **136 of 136 documents.** Attribution, published date, appears_in_debates, connection_count and the
     disputed flag all match. The disputed flag matches the tool's attribution_note on 12 numbers (49 to 58,
     62, 63). Every response carries source_version founding-source-1.4a74854da765. The only date
     differences are the two declared under D4: the Boston petition and the 1790 memorial, which have
     composed or signed dates only.
   - **174 of 174 addresses-provision links.** The relationship ids, the "from" documents, the shown anchors,
     the omitted anchors and the whole-document flag all match.
   - **D5 holds.** The 151 anchored links are exactly the union of the section pulls, and none of the section
     pulls had an unread next_offset.
   - **The section map.** All 85 paragraph entries agree with the tool's per-section unit lists.
   - **The 15 debates.** The document lists match, apart from foundational texts and one historical-outcome
     entry (the 1790 memorial in the slavery debate), which are correctly not stored as sides.
5. **Spot-checks named in the brief**, all within item 4:
   - Federalist 78, 81 and 85 are all dated 1788-05-28.
   - Federalist 10 is 1787-11-22, Madison, not disputed.
   - Federalist 54 is 1788-02-12, Madison, disputed.
   - Brutus XI is dated 1788-01-31 and Brutus XV 1788-03-20.
   - The Federal Farmer letters carry their letter dates, e.g. VII 1787-12-31 and XII 1788-01-12, with the
     pamphlet named in the label.
   - Cato IV is dated 1787-11-08.
   - Luther Martin: published 1787-12-28, with the serial range not dated per instalment.
6. **Exact disjoint counts.** I ran an exhaustive search over all trimmed choices (`disjoint_exact.py`). The
   owner's greedy count equals the exact optimum in every cell:
   - clause grain: 7 at four looks and 2 at six; 5 and 1 with disputed numbers dropped;
   - section grain: 10 at four and 4 at six; 9 and 3 with disputed numbers dropped.

   The "exact by inspection" claims in §3.3 hold.
7. **D1 (hidden anchors in or out).** Under the owner's trimming reading the usable counts are the same either
   way: 7 and 2 at clause grain, 10 and 4 at section grain. Confirmed. Under the literal whole-stand reading
   they differ (Finding 1).

## Findings

### Medium

**1. "Usable together" uses trimmed stands. That is a choice made after the fetch, but it is presented as
frozen, and the literal frozen rule gives smaller numbers.**

- **Where.** RESULTS §2, "Run, as frozen": "Stands are made essay-disjoint by trimming each to k looks". Also
  §1 ("seven can be used together"; "ten stands reach four and all ten can be used together"), §3.3, §5.3,
  and the D1 sentence "The two readings give the same usable counts".
- **Evidence.** predictions.md §1.3 says only "stands that share no document (essay-disjoint), with a greedy
  lower bound and the floor(E/k) upper bound". It says nothing about trimming. count81.py `disjoint()` trims
  each stand to k dates so that it avoids essays already used. Exact maxima under the literal reading, where
  whole stands share no document (`disjoint_exact.py`):

  | grain | k | literal rule (whole stands) | trimmed |
  |---|---|---|---|
  | clause (primary) | 4 | 4 | 7 |
  | clause, shown anchors only | 4 | 6 | 7 |
  | clause, disputed numbers dropped | 4 | 3 | 5 |
  | section | 4 | 8 | 10 |
  | section, shown anchors only | 4 | 9 | 10 |
  | section, disputed numbers dropped | 4 | 7 | 9 |

  At six looks the two readings agree in every cell. Trimming is a defensible reading: a seven-look stand can
  serve as a four-look stand. Splitting one long stand into several is correctly not allowed, as
  predictions.md §3 requires. But trimming is the reading that puts the section grain at the floor
  "exactly", and the D1 robustness sentence holds only under trimming.
- **Change.**
  - Declare trimming as D6, decided after the fetch.
  - Report the whole-stand numbers beside the trimmed ones in §3.3 and in the D1 sentence.
  - In §1 and §5.3 say "ten if a long run may be shortened to avoid shared essays, eight if not".

  The pick is unchanged, because both readings fall below the floor at clause grain.

**2. "No opponent wrote four dated essays on any one clause" is a property of the tool's links, but it is
stated to Will as history.**

- **Where.**
  - RESULTS §6, Will's line: "No opponent of the Constitution wrote four dated essays on any one clause."
  - §1, "The other side".
  - §5.2: "No opponent of the Constitution reaches four on any clause".
- **Evidence.** The tool's own connections note says: "Connections are The Founding Reader's curated
  editorial links ... Absence of a connection is not evidence that no historical link exists." The links are
  sparse for opponents:
  - Brutus XI to XVI carry one or two clause links each. XI, XII and XIII are linked to p068, XIV to p069 and
    XV to p066 and p067.
  - Six of the 18 Federal Farmer letters and two of the 7 Cato letters have no clause link at all.

  RESULTS itself notes (§1, "Brutus on the judiciary") that Brutus XI to XV run on the courts, and at section
  grain Brutus XI to XIV reach four. The claim is that the editors did not tag four opponent essays to the
  same paragraph. It is not that no opponent wrote four.
- **Change.** In §1, §5.2 and Will's line, write "by the collection's clause links, no opponent ... has four",
  and add one plain clause saying the links are the editors' selection and can miss an essay. RESULTS §5
  already makes this point in general; it has to be attached to this sentence, which is the one Will will
  remember.

**3. Will's line puts "ten exist" beside "needs at least ten" and concludes "not enough" without saying why.**

- **Where.** RESULTS §6, the third and fourth paragraphs of the quoted line, and its last sentence.
- **Evidence.** A plain reader sees "If a whole section of the Constitution counts as one subject, ten runs of
  four exist" and then "The test ... needs at least ten such runs of four". The conclusion "So this collection
  does not hold enough ... with four essays or with six" then reads as a contradiction. The reasons are in §1
  and §6's pick, but not in the line itself:
  - The rule fixed before counting uses the clause grain for the decision.
  - Ten meets only the easiest case tried; forty were needed in the harder ones.
  - Ten falls to eight if a run may not be shortened to avoid shared essays (Finding 1), and to nine if the
    Federal Farmer is dated by pamphlet (Finding 4).
  - Half of the ten are one writer's.

  The three options put to Will are plain and contain no shorthand. "The single-writer checks" is vague but
  acceptable.
- **Change.** Add one or two plain sentences to the line saying why ten at section grain is not counted as
  enough. Use the reasons above, without labels.

### Low

**4. The Federal Farmer and the Federalist are dated on different clocks, and that matters at section
grain.**

- **Where.** §1 (section-grain stands; "most evenly spaced"), §3.4 (Federal Farmer I.2), §3.5, §5 ("the
  letters' own dates inside two pamphlets").
- **Evidence.** The tool's "published" field for the Federal Farmer gives each letter's own date, and its
  label names the pamphlet ("Pamphlet 2, Letters VI-XVIII"). Federalist 78 to 85 get the one book date. So
  one series is merged by its printing and the other is split by its letter dates. This is the tool's datum,
  and the frozen rule takes dates "as the tool gives them", so it is not a rule breach.

  My own outside knowledge, not checked against the tool: standard editions place the second pamphlet's
  appearance at about May 1788. Treated the way the Federalist book is, the Federal Farmer would have one
  look per pamphlet. Probe `ff_pamphlet.py` shows that section grain then has 9 usable stands at four, from 3
  writers. The clause grain is unchanged at 7 and 2. The "most evenly spaced four-plus run" (Federal Farmer
  I.2) would disappear.
- **Change.** In §5 (and in §1 where the Federal Farmer stand is cited), state the asymmetry and its effect on
  the section-grain 10. Name which clock the population test would want: publication (what readers saw) or
  composition (when the stand moved). Under a composition clock, the Federalist 78 to 83 courts essays might
  stop being one look, so the asymmetry cuts both ways.

**5. One spacing sentence in §1 is wrong.**

- **Where.** §1, "Spacing": "At section level that holds for all but one run, the Federal Farmer's (gaps 4,
  3, 5)."
- **Evidence.** "That" refers to "the longest gap is at least three times the shortest". Brutus III.2 has gaps
  7, 14, 7, so its ratio is 2.0 (count-output.txt: the ratios for (b-section) W1 include 2.0). §3.4 states it
  correctly ("9 of 10 have longest/shortest at least 2").
- **Change.** Say "all but two (Brutus III.2 at 2, the Federal Farmer at 1.7)", or use the ≥2 threshold from
  §3.4.

**6. One prediction is scored generously.**

- **Where.** RESULTS §4, row "P6 Hamilton taxing", scored "partly held".
- **Evidence.** The prediction was "5 looks (30, 31, 32/33, 34/35, 36)". Found: 7 looks, with Federalist 12 and
  21 added and 33 not in the stand at all. Getting the right gaps on a sub-run that was chosen after the
  fact is not a held count.
- **Change.** Score it "missed (count 5 vs 7; membership: 12 and 21 added, 33 absent)". The summary line
  "the named cases missed most" already points this way, so nothing else moves.

**7. The script silently drops a document whose date is malformed.**

- **Where.** count81.py `parse()`: `if d is None or len(d) < 10: return None`.
- **Evidence.** In an adversarial copy (`adv/`), I set Brutus XII's date to "1788-2-7". The script runs
  without complaint and moves Brutus XII into the "excluded" list. Only someone reading that list would
  notice; the tables just shrink. The committed data are clean: I checked them in full against the raw
  responses.
- **Change.** Assert that the excluded set equals the declared D4 set (the four foundational texts plus Rush
  1773), or reject any date that is not ISO and not a declared year-only date.

## Not findings

- **The pick follows from the frozen "enough" rule (§1.4).** That rule decides on W1 and the primary level,
  which is (a) and (b-unit). Those give 0 and 7 at four looks, and 0 and 2 at six. W2, disputed-dropped and
  b-section cannot turn "not enough" into "enough". Every alternative I tried (literal disjointness, shown
  anchors only, pamphlet dating) lowers the supply.
- **The post-fetch choices D1 to D5 are declared, and none moves the headline.** D1, hidden anchors in, is
  arguably against the frozen wording ("paragraph ids in the connection's passages"). Shown-only is reported
  and gives the same or larger values under the literal rule.
- **Coverage** is the union of all stands with at least k looks, not of the usable set. The frozen text ("the
  union of such stands") allows this.
- **Nothing is stated as adopted.** The drawing rule is said to stay unselected. I found no labels in Will's
  line. §1 uses tracker numbers (#43, #64, #78), but §1 is not the question put to Will.
- **There is no application leakage.** Independence of blur between stands is flagged as #64's assumption,
  not tested here, and is not promoted.
- **The exclusions are taken from the tool's own catalogue** ("not_included": convention records,
  state-convention speeches, Centinel, Agrippa, John DeWitt, An Old Whig). §5 reports them correctly.
- **The joint Federalist numbers and the single-document writers** (Martin, Mason, the Pennsylvania Minority)
  are handled as frozen.

## What I did not check

- **A live refetch from the tool.** ToolSearch is not available to this agent, so the Founding Reader tools
  could not be loaded. My provenance check (item 4) compares the json with the raw responses in the owner's
  own session transcript. It shows the transcription is faithful. It cannot catch a fault in the tool's
  responses themselves, or a change in the tool since the fetch. The head can run a 10-document refetch if
  that matters.
- **Dates against other editions.** This includes the Federal Farmer pamphlet date in Finding 4, which comes
  from my own knowledge.
- **Whether the tool's clause tags put an essay on the subject in the reader's sense.** No passage was read,
  by the owner or by me. The reader protocol's §3 rule was not run.
- **Where any stand sits relative to the surface.**
- **`python -m pytest package/tests`.** Not run, because the reviewed commit touches only this run folder.
- **Lean.** Not applicable.

tracker #81

## Recheck

```text
rechecked: 49a56fc (the latest commit touching this folder; working tree identical), against this review
           (17b703a) and the probe outputs
verdict:   CLOSED (all 7 findings addressed; nothing remains)
probes:    the same scratchpad folder; added disjoint_exact_w2.py (exact trimmed and literal counts under the pen-name
           reading) and adv2/ (the malformed-date input run against the new count81.py)
```

**Rerun.** `python3 -I count81.py` and `--small` on the unchanged corpus-metadata.json give the same output as
the committed count-output.txt and count-output-small.txt, byte for byte. Between d9e1f37 and 49a56fc the json
does not change. The only lines added to the output are the `[F1]` literal-rule lines. Every table line from
before is unchanged.

**F1 (trimming), closed.**
- **D6 is declared** as a decision made after the fetch, and §2 now quotes the frozen wording.
- **The literal-rule numbers match my probe in every cell I had computed.**
  - Clause grain: 4 (primary), 6 (shown anchors only), 3 (disputed numbers dropped).
  - Section grain: 8, 9 and 7.
  - At six looks the two readings agree.
- **Two numbers I had not probed before.** The script gives 5 and 3 (clause grain) and 6 and 4 (section grain)
  for the pen-name reading. I reproduced those with `disjoint_exact_w2.py`. The same probe shows the greedy
  trimmed counts for the pen-name reading (8, 5, 10, 7) equal the exact optimum. So D6's sentence, "the
  reviewer's exhaustive search found the greedy equal to the exact optimum in every cell", now holds for
  every cell in §3.3.
- **`literal_disjoint()` is a correct exhaustive search.**
- **The D1 sentence is reworded correctly.** The hidden-anchor readings agree under trimming. Under the
  literal rule they give 4 against 6 and 8 against 9, and the primary reading is the smaller.
- **The §3.3 explanation of literal 4 at clause grain is right**: three of Hamilton's stands and one of
  Madison's.
- **§1, §5.2–5.3, the line for Will and the pick** all now carry "four taken whole, seven if shortened; eight
  or ten".

**F2 (no opponent reaching four), closed.** The claim is now tied to "the collection's clause links" in §1,
§5.2 and Will's line, with the sparseness stated in plain words. The counts given (one or two links per Brutus
essay; none for six Federal Farmer and two Cato letters) match the json.

**F3 (why ten is not enough), closed.** Will's line has a new paragraph giving the four reasons in plain words
and without labels:
- the decision was fixed beforehand on the clause grouping;
- ten meets only the easiest case;
- the count drops to eight or nine under stricter readings;
- half the runs are Hamilton's.

The "nine" covers both stricter readings that give nine: disputed numbers dropped (trimmed 9) and pamphlet
dating (my figure, 9).

**F4 (two dating clocks), closed.** §5 states the asymmetry and labels the pamphlet date and the figure of 9
from 3 writers as the reviewer's, from outside knowledge and not from the tool. §1 flags that the Federal
Farmer stand depends on letter dates. The publication-versus-composition choice is put to the population test
in both directions.

A remark, not a finding: inside Will's line, "if the Federal Farmer's letters are dated by when they were
printed" is conditional and does not assert a date. So leaving it unlabelled there is acceptable.

**F5 (spacing), closed.** The sentence now reads "all but two runs: Brutus III.2 (... ratio 2) and the Federal
Farmer's I.2 (... ratio 1.7)", which matches the output.

**F6 (Hamilton taxing), closed.** The row is rescored "missed (count 5 vs 7; membership: 12 and 21 added, 33
absent)".

**F7 (malformed dates), closed.** count81.py now stops unless the excluded set equals the declared one (the
four foundational texts and Rush 1773). I reran my adversarial copy, with Brutus XII's date set to "1788-2-7",
against the new script. It stops with exit code 1 and the message `STOP [F7]: excluded set [...'brutus-12'...]
differs from declared [...]`. On the committed json it runs through. A well-formed but wrong date still cannot
be caught by the script, as expected. That case is covered by the full provenance check in item 4 above.

**Nothing new.** The headline, the pick ("neither") and the three options for Will are unchanged. The added
text adopts nothing. The Files list correctly names the `review-probe-*` copies now in the folder.

tracker #81
