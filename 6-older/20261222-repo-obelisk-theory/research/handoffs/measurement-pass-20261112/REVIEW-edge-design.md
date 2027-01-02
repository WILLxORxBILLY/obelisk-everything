# Review of EDGE-DESIGN.md (agent-written independent review, 2026-11-11)

Reviewer did not write the design or the scout notes. Nothing downloaded; repository not touched.
Tags: [PAGE url, 2026-11-11] = opened today (through fetch/scrape tools; wording as returned);
[MEMORY] = recalled, not checked; ARGUED = my reasoning.

## Verdict

1. As written, the study would very likely produce a sharp-looking "edge" that the record's own mechanics manufacture, so a positive result would mean little.
2. The worst problem is a fact the design misses. A moved question's copy on the sending site is deleted after 30 days, and rejected moves are deleted too. The dump therefore shows moves almost only from the receiving side, and only the moves that were accepted.
3. In the chosen pair, moves from the usage site to the learners site could be made only by moderators from Jan 2013 to 22 Sep 2015, about 400 to 500 a year. Moves the other way were about 4 a year. So question 2 cannot be answered on this pair, and question 4 passes by construction.
4. Label positions, the shuffled control and the width all need rebuilding before any download. That means shared-tag rules, nulls matched to the base rate, and a recovery test on synthetic decisions.
5. On its link to the theory, this measures the boundary between two scopes. It does not measure distance beyond one reference's surface. The spelling-rule record is the closer test, and I would run it first.

## Facts checked

- **History event types.** [PAGE https://meta.stackexchange.com/questions/2677/database-schema-documentation-for-the-public-data-dump-and-sede, 2026-11-11]
  - 10 = Post Closed, 11 = Reopened, 12 = Deleted, 14 = Locked, 17 = Post Migrated (old, "now replaced by 35/36"), 35 = Post migrated away, 36 = Post migrated here, 37 and 38 = merge source and destination.
  - For type 10, `Comment` holds the close-reason id. The old ids are 1 exact duplicate, 2 off-topic, 3 subjective, 4 not a real question, 7 too localized and 10 general reference. The current ids are 101 to 105.
  - For types 10 to 15, 19, 20 and 35, `Text` holds "a JSON encoded string with all users who have voted". So the people who decided a close or a move-away are identified.
  - For type 17, `Text` holds "from <url>" or "to <url>". For 35 and 36, the page does not say where the other site is named. The scout's secondary source puts it in `Comment`. Unverified.
  - The off-topic sub-reason and the move-target field (`BelongsOnBaseHostAddress`) sit in `PendingFlags`. That table is not italic on the page, which marks it as SEDE-only, so it is not in the dump.
- **Deleted posts.** Same page: "You find in `Posts` all non-deleted posts". `DeletionDate` is "Column not present on data dump". The page also says "the history of deleted posts is scrubbed" in SEDE. That the dump scrubs it too is likely but unverified.
- **Network-wide identifier.** Same page: `Users.AccountId`, which is "NULL if the user has hidden this community in their profile". Posts carry only the site-local `OwnerUserId`, and only while the user is not deleted.
- **Who can move a question, and to where.** [PAGE https://meta.stackexchange.com/questions/10249/what-is-migration-and-how-does-it-work, 2026-11-11]
  - Only questions under 60 days old can be moved.
  - Users with close-vote rights (3,000 reputation, 500 on beta sites) can vote to move a question only to "up to five sites" in a configured list. A majority of the close votes must name the same site; on the general programming site, all of them must.
  - "beta sites, recently-graduated sites ... don't have any selectable sites". Moderators "may migrate to any site".
  - A move is blocked if none of the question's tags exist on the destination, unless a moderator does it. Tags that do not exist on the destination are removed when the question moves.
- **Stubs and rejection.** Same page.
  - The question on the sending site "is left as a stub ... for 30 days, after which it is automatically deleted", and its answers there are deleted at once.
  - A move counts as rejected if the receiving site closes the question (for any reason other than duplicate) or deletes it before the stub is deleted. The move is then reversed: the original stays closed as off-topic on the sending site, and the copy on the receiving site is locked and deleted 30 days later.
  - Moderators can clear a question's move history.
  - Askers with no account on the receiving site appear there as plain grey text, so their questions carry no user id.
- **What this does to "the system's own act".** ARGUED. The possible destinations are chosen by platform staff configuration, and before a path exists only a handful of moderators can make the move. So a move is partly an operator's configuration act and partly a few individuals' habits. It is not a community-wide sorting decision. The design's §3 claim that a move is "decided by the system and not by a reader" holds only in a narrow sense.
- **The learners' site dates.** [PAGE https://api.stackexchange.com/2.3/sites, 2026-11-11, timestamps converted by me]
  - Closed beta 2013-01-23, open beta 2013-01-30, graduated 2015-09-08.
  - The event the design relies on is real and dated.
  - Other launch dates from the same page: statistics 2010-11-04; data science beta 2014-06-09, graduated 2017-07-10; artificial intelligence beta 2016-08-22, graduated 2021-12-16; Unix 2011-01-12; software engineering 2010-12-16.
- **Moves were not possible "from day one" for ordinary users.**
  - [PAGE https://english.meta.stackexchange.com/questions/7128/should-we-have-a-migration-path-to-ell, 2026-11-11] The question was asked 2015-09-10, before which a path "was not possible since ELL was still in beta". It is marked status-completed: "As of 22 September 2015, we do have this capability".
  - Moderator moves in a rolling 90 days "have gone up steadily from about 90 to about 130", with about one in six rejected at one point and 7 to 13% later.
  - Whether moderators could move questions into the learners' site during its closed beta (23 to 30 Jan 2013) is unchecked.
- **The reverse direction.** [PAGE https://ell.meta.stackexchange.com/questions/2638/should-we-have-an-official-ell-elu-migration-path, 2026-11-11] "In the last 90 days, we have had _one_ migration to EL&U." The author argues that only moderators should move questions between the two sites. Whether a reverse path was ever made is unchecked.
- **Bodies and decisions per year.** ARGUED from the above.
  - Usage site to learners: roughly 400 to 500 moves a year in 2015, made by a few moderators until Sep 2015, by close-voters after.
  - Learners to usage site: roughly 4 a year.
  - Rejected moves vanish, and every move older than 30 days at dump time has lost its sending-side record.

## Measures

**(i) Position by label.**
- *What it measures.* It is the topic's past market share between the two sites, a property of vocabulary and traffic. It is not a distance from either scope. It moves when relative traffic moves: the learners' site grew while the usage site shrank. It needs at least base-rate normalisation, as log-odds relative to the two sites' question totals in the same window.
- *A construction artefact the design does not admit.* Moved questions exist only as copies on the receiving site, and those copies have lost every tag the receiver lacks. Their label position is therefore pushed toward the receiver by the move itself, which manufactures sharpness. Fix: compute positions only over tags that existed on both sites at the time, and use the same rule for kept questions.
- *A second artefact.* Moved questions are also often retagged after arrival. Use the initial-tags event (type 3) if it records the tags at arrival, which is unverified, never the current tags.
- *Circularity, beyond what is stated.* The past "kept" set was itself shaped by past moves and by deletions. Positions therefore encode past sorting and past deletion, and "the edge" becomes the consistency of a sorting habit over time.
- *Other gaps.* Tag synonyms and merges differ per site and change over time. Editors on the sending site may retag before voting to move.

**(ii) Position by asker.**
- A moved question whose asker had no account on the receiving site shows no user id there. Asker position is therefore present mainly for askers who already live on the neighbour, so question 5 is built to come out positive.
- `AccountId` is also missing for users who hid the community, and for deleted users.
- The sending-side record of the asker is gone with the stub.
- Fix: place askers only from activity dated before the question; treat a missing id as a category of its own and report it; test question 5 only on questions whose asker had accounts on both sites before asking.

**(iii) Share sent to the neighbour.**
- *Whose behaviour.* Before Sep 2015, a few moderators' habits. After, those of 3,000-reputation close-voters (a majority must name the same target), filtered by the receiver's rejection, and by the 60-day age limit and the five-target list.
- *Numerator.* Accepted moves seen from the receiving side.
- *Denominator.* Questions still alive on the sending site. Closed-and-deleted ones are gone, and they are the main "outside the scope" class. The share is thus inflated where the sending site deletes a lot, and its denominator changes with the deletion rules.
- *Estimability.* A curve over 10 to 20 position bins is estimable for one direction, at a few hundred moves a year. It is not estimable for the reverse direction in this pair. The design must state per-year, per-direction counts after the first file is opened, and stop at a number fixed in advance (suggested: at least 200 accepted moves per direction per window).

**(iv) Width.**
- It is not identifiable separately from how labels are used. A perfectly sharp content rule looks wide when tags are coarse or shared, because averaging over tags blurs position. So the measured width is roughly the decision's sharpness combined with the noise in the label position.
- Agreement between two noisy proxies does not separate them.
- Comparing widths across pairs mixes in each pair's tag granularity. Comparing a pair's width over time mixes in the growth of its vocabulary and the shrinking noise of positions estimated from more past years.
- *Required.* A recovery test: simulate move decisions with a known width, using the real tag-to-question structure and the real counts, and show what measured width each true width gives. This is exactly the bench lesson.

**(v) Shuffled control.**
- It is the wrong null: shuffling labels destroys all association, so any topical signal beats it.
- Better nulls:
  - (a) A smooth null at the base rate: move probability rises in proportion to position, as in a logistic with slope 1 in log-odds units. The test then asks whether the slope is steeper than market share alone predicts.
  - (b) A decider-swap null: permute decisions among deciders within a month.
  - (c) A placebo pair with overlapping vocabulary and no move path, or one with almost no moves, run through the same pipeline.
  - (d) A time placebo: positions computed from a later window should not predict better than ones from an earlier window.
  - (e) The synthetic recovery test in (iv).

## The six questions

**1. Is there an edge?**
- Yes, it can fail, but the tag filtering in (i) favours a false pass.
- Uninterpretable: a steep curve with no recovery test, or one that beats only the shuffled null.
- Rival explanations not listed:
  - The habits of one or two moderators, which can be checked from the voter JSON.
  - The destination tag filter.
  - Popularity: answered or high-scoring questions are discouraged from moving.
  - Duplicates and cross-posts, which block moves.

**2. Is it one edge?**
- Not estimable on this pair, at about 4 reverse moves a year.
- Asymmetric configuration (a path one way only) produces "two edges" by rule, not by hold.

**3. Does it sharpen?** Things that change over a site's life and would mimic sharpening:
- Positions estimated from more past data get less noisy, so the measured width shrinks mechanically. Fix the estimation window size.
- Tag vocabulary consolidates: synonyms are merged and vague tags removed.
- The deciders changed on 22 Sep 2015, from moderators to voters.
- The learners' site graduated on 8 Sep 2015.
- Older moves have had longer exposure to deletion, so survival depends on age.
- The close-reason rework of 2013 to 2014 and later custom-reason changes ([MEMORY]).
- Automatic-deletion rule changes ([MEMORY]).
- The 2023 moderator strike.
- The post-2022 traffic decline: fewer, odder questions.
- "Narrow more where more arrivals landed" is confounded with estimation noise. More arrivals means tighter estimates.

**4. Does it answer a real change?**
- The event is real: closed beta 23 Jan 2013. But before it no destination existed, so "share sent" was zero by construction and any rise passes.
- Ordinary users could not vote such moves until 22 Sep 2015, so the series has a second, larger step caused by a rule change about who sorts, not by a change of reference.
- Uninterpretable as designed.
- A better test of the same idea: hold the deciders fixed (moderator moves only, 2013 to 2015) and ask whether what the usage site keeps shifts in label position after Jan 2013. That has its own problem, since deleted questions are missing in both periods.
- The 2015 step is useful in its own right. It is a dated change in the sorters with the scope unchanged, which is the cleanest test of the "firmness versus noise" confound. Pre-register it as that.

**5. Do actors at the edge carry the other side with them?**
- Built to come out positive by the missing-id mechanism in (ii).
- Also confounded: deciders may look at the asker's profile, and a move is blocked if the asker is question-banned on the destination.

**6. Do width and speed agree?**
- Speed is capped by the 60-day limit and governed by how fast the close queue and the moderators work. Before 2015 it measured moderators' availability.
- Without a decider-throughput control it is uninterpretable.
- An agreement could come from both measures tracking traffic.

## Two stages and rules

- *One development pair is not enough, and this one is the least typical.* It has moderator-only moves for 2.7 years, an almost empty reverse direction, and a beta destination. Develop on two pairs of different type, for example this one plus one mature pair with paths both ways, or freeze everything except the field mapping.
- *The test pairs are not comparable as listed.*
  - Data science was in beta until Jul 2017 and artificial intelligence until Dec 2021. Moves to those sites were moderator-only through those years (rule above).
  - The general programming site requires unanimous votes. Its target list changed over the years ([MEMORY]: the software-engineering site was at some point dropped from it; unverified).
  - The system-administration, power-user and Unix trio is mature but large. Its paths are unchecked.
- *Fix in writing before any test pair is opened:*
  - Pair eligibility: a path existing in both directions for at least 2 years, and at least 200 accepted moves per direction per window.
  - The shared-tag rule, normalisation and estimation-window size.
  - The handling of missing ids, and exclusion of moves older than the window.
  - Analysis periods split at every path, graduation or decider change, each dated before opening.
  - One primary statistic per question, the nulls, the recovery-test tolerance and the decider analysis.
- *Suggested rules:*
  - **Edge, per pair and window.** Pass if the fitted slope in normalised position exceeds the 97.5th percentile of the smooth base-rate null and of the decider-swap null. The recovery test must also show the width recovered within about 30% at the observed counts.
  - **Sharpening.** Pass if log width falls over years with a 95% interval excluding zero, at a fixed estimation window, in at least 3 of 4 eligible pairs, and not only across a decider-change date.
  - **One edge.** Pass if the midpoints seen from the two sides lie within each other's 95% intervals.
  - **Candidate withdrawn** if fewer than half the eligible pairs pass the edge rule, or if the recovery test shows the width is not recoverable at real counts.
  - "Not estimable" is a declared outcome, not a pass.

## Right record?

| | Q&A site edge | Encyclopedia national-spelling rule |
|---|---|---|
| No reader | Yes (labels, events) | Yes, with a word list; pitfalls: quotations, proper names, Oxford -ize, technical spellings |
| Completeness | Poor where it matters: sending-side stubs, rejections, closed-and-deleted questions all gone | Good: every revision's text of live pages, including text later reverted; deleted pages lost (minor here) |
| Closeness to "a system's own top rule" | A scope text that nothing reads; moves are an operator-configured path used by a few people | A stated rule with a per-article declared reference (the variety tag), and conformity decidable per word |
| What "distance" would be | Topical share between two sites | The share of non-conforming spellings in an article or an edit: a graded distance beyond one stated reference |
| System's own acts | Moves (few deciders) | Corrective edits, reverts and tag changes (bots and scripts dominate: identify and separate them) |
| Effort | About 690 MB, one download, easy parsing | A few hundred articles via the API or token-provenance service: tens of thousands of requests in series; or 2 to 3 month files of the history dump for editors and reverts first |

- I would run the spelling rule first, on a small pre-registered sample.
- Its test is direct: does the chance and speed of correction rise with how far an article's text has drifted from its declared variety, and does that dose-response differ between strong-tie and arbitrary-variety articles?
- It uses one reference per system, decides conformity mechanically, and has a complete record.
- Its main hazards are bots, single prolific editors and tag lag. All three are identifiable.
- The Q&A edge should wait until its counts per direction and its recovery test have been shown to be adequate.

## Link to the theory

- Bluntly: it is a different thing.
- "Distance beyond the surface" is how far one item lies outside what one reference allows. The edge here is a decision boundary between two scopes, placed in a space of topical market share, and seen only through items that both left the first scope and were accepted by the second.
- Items outside the first scope with no neighbouring home are closed and deleted, so they are absent. Those are the items whose distance the theory cares about.
- The platform's own guidance says a move is not a judgment of distance: "if it's not a bad fit here, it should stay here" [PAGE meta 10249].
- At best the edge is evidence that a sorting boundary between two neighbouring references has a width and a location. Using its width as the unit of a single system's distance needs an argument the design does not give.
- The design should say this in §2 rather than offer the edge as a candidate observable of that coordinate.

## Non-human leg

- The plan has the right shape: full reading, a fixed table and a withdrawal rule. It has three weaknesses:
  - The factor-of-three rule is loose. The width-to-dispersal-over-root-selection constant itself ranges about 1 to 2.5 depending on the selection model ([MEMORY], per the scout). Fix the constant and the model per case before reading the numbers.
  - With about one independent case, agreement within three would show very little, and a failure would be ambiguous between two sites.
  - The tissue leg already has a negative from model studies: roughness-read tension and mechanical tension disagree. Read that first, not last.
- Read first:
  - The 1989 butterfly transplant paper (Evolution 43:421), together with the 1986 dispersal paper, to settle whether the dispersal was measured at the same zone.
  - Then the 2018 Physical Review Letters vertex-model paper on interface tension and roughness.
  - Then the 2009 wing-disc laser-ablation paper.
  - Then the 131-zone meta-analysis, which can test only the dispersal half.
- Also state that withdrawing the biological precedent does not by itself sink the Q&A study, and that a pass would not validate it either. The study must stand on its own nulls.

## Must fix before any download

1. Restate what the record contains:
   - Moves are seen almost only from the receiving side, after 30-day stub deletion.
   - Rejected moves are gone.
   - Destinations are configured, and moves are moderator-only before a path exists.
   - Moves are allowed only for questions under 60 days old.
2. Get the counts first, per year and per direction, if they can be had without an account, for example from the community's meta posts. For the chosen pair, accept that the reverse direction (about 4 a year) cannot be used.
3. Drop question 4 as worded, since it passes by construction. Replace it with the fixed-decider test, and pre-register the 22 Sep 2015 decider change as a test of the firmness-versus-noise confound.
4. Shared-tag rule, base-rate normalisation, fixed estimation-window size, and initial tags only. Verify whether initial tags on a moved copy are the origin's or the filtered ones.
5. Replace the shuffled control with the smooth base-rate null, the decider-swap null and a placebo pair. Add the synthetic recovery test for width.
6. Analyse deciders from the voter JSON: report the share of moves made by the top 1, 3 and 5 people, and rerun without them.
7. Treat missing asker ids explicitly. Restrict question 5 to askers with accounts on both sites dated before the question.
8. Rechoose the development pair, or add a second one. Write the eligibility, period-split and pass/fail rules before opening test pairs.
9. Rewrite §2 so that it does not claim the edge is an observable of a single system's distance beyond its surface.
10. Weigh running the spelling-rule study first, and put that choice to the person who decides.

## Not checked

- Where the other site is named in move events 35 and 36: `Comment`, as secondary sources say, or `Text`. Whether the dump, like SEDE, scrubs history rows of deleted posts.
- Whether a moved copy's initial-tags event records the origin's tags or the filtered ones.
- Whether moderators could move questions into the learners' site during its closed beta. Whether a reverse path to the usage site was ever made. Actual move counts after 2016.
- The usage site's own launch date (the sites listing I read did not return it); the move paths of the test pairs; the general programming site's target-list history.
- Automatic-deletion rules on public sites; the close-reason change dates.
- Any paper's full text in the non-human leg.
