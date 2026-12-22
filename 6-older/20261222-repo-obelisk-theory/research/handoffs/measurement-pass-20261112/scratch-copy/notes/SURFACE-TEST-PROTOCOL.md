# First real-record test of the surface record's named test: protocol (agent-written, 2026-11-11)

Status: a protocol. Nothing fetched, nothing run on real material, nothing spent, repository
untouched. Written by a worker session, not the lead. It adopts nothing and proposes no change
to any record.

Authority and its limit: Will answered "Re-aim the pilot at the test the surface record names?"
with "Yes, re-aim it" (the label of the reply button). I read that as approval to redesign. I do
not read it as approval to fetch anything. Section 8 says exactly what a fetch would be.

## 1. The test, in the record's own words

From `theory/conjectures/C-040-the-surface-ledger.md` (agent-written by the lead session, not
adopted): "in a record where every arrival is either sent back or kept (edits reverted or kept,
proposed changes rejected or merged), does the chance that a new arrival is sent back depend on
the accepted work already at that spot, after controlling for recent activity, tools and
ownership? His sentence says the inside changes; it does not say which way the surface's answer
then moves. Under a hardening reading (C-045) the chance rises; under a softening one it falls.
The rival is that recent activity alone explains it."

So there are three outcomes that mean something (rises, falls, no dependence once recent
activity is allowed for) and a fourth that means nothing (too little data to tell).

## 2. What this test can and cannot say

It is one declared application. It can say which of the three outcomes one large, open record
shows. It cannot confirm the theory, says nothing about the cone's geometry, and gives no energy
unit and no measure of the interior's structure. The mapping in section 3 is mine, declared in
advance, and is not Will's.

Already published on the same question (re-read in full by a verifier in the first pass): edits
removing longer-standing words were far more likely to be undone (0.016 rising to 0.25; Halfaker
and others 2009). *Corrected after review:* that study did allow for ownership (each active editor whose words were removed raised the chance of a revert, separately) and for the amount added and removed. It did not separate kept from sent-back recent activity.

## 3. The mapping, declared before any data

| In the record's wording | In this application |
|---|---|
| The record | The revision history of articles in the English edition of an online encyclopedia |
| An arrival | One edit, by one editor at one time |
| That spot | The words the edit displaces (removes or replaces) |
| Accepted work already at that spot | How long those displaced words had stood, and how many later edits they had survived |
| Sent back | The edit is undone soon after: the words it removed are restored and the words it added are removed, by someone else |
| Kept | It is not undone within the window |
| Recent activity | How many edits the article received in the 30 days before the arrival |
| Tools | Whether the arrival or the undoing was made by an automated account or a tagged tool |
| Ownership | Whether the one who undid it wrote the displaced words, or is the article's largest contributor |

"That spot" is taken as locally as the record allows: the very words displaced. An edit that
only adds words and displaces nothing is outside this test.

## 4. The data

A public service returns, for one article: every word ever present, the edit that first added
it, who made that edit, each later edit that removed it and each that restored it; and the list
of edits with editor and time. Its stated accuracy for this edition is at least 95%, and its
licence is CC BY-SA 4.0. Nobody reads any text: the analysis uses word identifiers, edit
numbers, editor identifiers and dates.

Which accounts are automated, and which edits carry a tool's tag, come from the encyclopedia's
own public interface.

## 5. Two stages

On the bench I chose measures after trial runs on the same material, and the reviewer said that
weakened the evidence. So:

- **Stage 1, pilot, 40 articles.** Everything from it is exploratory. Its jobs: confirm the
  fields behave as documented; find how many arrivals displace words and how many are undone;
  settle the exact window and thresholds; find what share of undoing is automated; check the
  service's errors on a few edits whose fate is known from the edit list. The pilot's 40
  articles are never used in the test.
- **Stage 2, test, fresh articles.** The definitions and the rules below are frozen in writing,
  with the numbers the pilot settled, and reviewed, before any Stage 2 article is fetched.

Articles are chosen by a fixed arithmetic rule on page numbers, from pages that carry a
variety-of-English marker (so that the secondary measure in section 7 is available), with
between 200 and 1,500 edits. I do not pick any article.

## 6. The rule for Stage 2 (outline now; numbers fixed after the pilot, before Stage 2)

Compare arrivals that displace words in the oldest third of standing age with those that
displace words in the youngest third, within groups that share the same article, calendar year,
level of recent activity, size of displacement, and kind of arriving editor (unregistered, new,
established). Combine the groups into one ratio of odds. Uncertainty comes from resampling whole
articles, because the article, not the edit, is the unit of evidence.

- **Rises (hardening reading)** if the odds of being sent back are higher for old text and the
  95% range lies above 1, both in the full set and with every automated or tool-made undoing
  removed and every undoing by the displaced words' own author removed.
- **Falls (softening reading)** if the same holds below 1.
- **No dependence beyond recent activity** if the 95% range lies inside 0.8 to 1.25.
- **Uninformative** otherwise. Stated before the pilot: I would rather report this than stretch.

Reported alongside, not deciding: the middle third (is the effect graded); established editors
only (to set vandalism aside); the same comparison with recent activity left out (to show how
much the rival explains); and whether the dependence weakens when the displaced words' authors
have been inactive for a year.

## 7. Secondary, exploratory only

- A graded measure of how far an arrival departs from a stated rule: where an article declares a
  national variety of English, the share of an arrival's variety-marked words that break it,
  decided from a published word list. Question: is an arrival more likely to be sent back the
  larger that share? If it is, this is a repeatable, reader-free measure of departure from a
  stated rule. It tests a low-level style rule, not a system's top statement.
- The interior's store record (C-045) says a patch under steady arrivals forgets its history.
  Question: among spots with the same recent arrivals, does older accumulated work still matter?
  The pilot will show whether this is measurable at all.

## 8. What a fetch would be (needs Will's word)

Stage 1 only:

- From the encyclopedia's public interface: the lists of pages carrying each variety marker, the
  list of automated accounts, and for each of 40 articles its edit list with tool tags. About
  150 small requests.
- From the word-history service: two requests per article, 80 in all.
- One small archive: the published list of spelling variants (stop if over 10 MB).
- Limits: requests one at a time; stop at 300 requests or 500 MB, whichever comes first.
- Files go in this session's scratch folder, outside the repository. No account, no agreement,
  no cost.
- The encyclopedia asks automated clients to identify themselves with a contact address. I
  would send a generic client name and no personal detail unless Will says otherwise.
- The analysis quotes no article text and sends nothing to any outside service.

## 9. Known weak points

- Most undoing on this encyclopedia is of vandalism and is done with tools. If almost nothing is
  left once those are set aside, the test is uninformative.
- Old text sits in articles and sections that are watched differently. Grouping by article and
  by recent activity allows for part of that, not all.
- Words that have stood long are a selected set: they survived. An edit that displaces them may
  differ in kind from one that displaces fresh text.
- The service's word-matching is at least 95% accurate, not exact.
- Articles carrying a variety marker are better developed than the average article.
- The mapping from "accepted work at that spot" to "how long the displaced words had stood" is
  one choice among several. Another would be the amount of accepted text in the whole article.

---

# Revision after independent review (same day)

The review is `REVIEW-surface-test-protocol.md`. Its main finding is right and changes what this
is. I accept it.

## What the review found

1. **As I designed it, this was not a test of the theory.** The record says the surface's answer
   may move either way, so "rises" and "falls" are both allowed. Only "no dependence" would count
   against the conjecture, weakly, and my design was least able to produce it. Published work
   already shows a large rise, wholesale blanking produces one mechanically, and the
   encyclopedia's own norm is to restore the stable version. So "rises" was close to a foregone
   conclusion.
2. **My label was wrong by the record's own law.** The interior's store record gives a hardness
   that rises with what a patch takes in and decays at a steady rate. Under that law, text that
   has stood a long time with nothing arriving is soft, not hard. Calling a rise with standing
   age "hardening" would have been a label chosen after the fact.
3. **Facts about the record.** The service's 95% figure is about who first wrote a word, not
   about whether removals and restorations are tracked correctly, and markup counts as words.
   Tags marking tool-made reverts exist only from about 2020 (the reviewer's recollection, not
   confirmed). Listing the pages that carry a variety marker would take about 2,300 requests, so
   my frame broke my own ceiling. The encyclopedia's policy for automated clients asks for
   contact information and says clients without it may be blocked; a generic name does not
   comply.
4. **Size.** The reviewer estimates 5 to 15 qualifying undoings per article, so about 100
   articles (about 600 requests, 1 to 1.5 GB) to be able to reach a "no dependence" verdict.

## What makes it a test that can fail

The interior's store record (C-045, items 1 to 3) makes two predictions that this record could
contradict. Both follow from its law that hardness rises with work taken in and decays with
loss. These derivations are mine and the reviewer's; **the theorist who owns that record should
check them before anything is fetched.**

- **Kept, not bounced.** What hardens a spot is work it took in. So the chance that a new
  arrival is sent back should rise with the amount of recently kept work at that spot, and
  should not rise with recently sent-back work. The rival, that people are simply watching a
  busy spot, predicts that any recent activity raises it, kept or not.
- **Forgetting.** The effect of kept work should fade with time since that work, at a rate
  that is similar across articles, and work from long ago should add nothing once recent kept
  work is allowed for. A lasting effect of deep history would mean that law is wrong for this
  record; by the same record's item 3 it would need softening somewhere, or the loop of C-049.

A third, cleaner comparison from the review, which holds the arrival itself fixed: among the
words displaced by one and the same edit, are some kinds more likely to be restored than others?
Editor, time, tools and attention are then identical.

## Changes to the protocol

- State at the top that the first question (which way the answer moves) chooses between the
  record's branches for this one record and is not a test of the theory; the two predictions
  above are the part that can fail.
- Declare the store before data: recently kept work at the spot, weighted down with age at a
  rate fixed from the pilot and written down. Derive the predicted sign from it.
- Count kept and sent-back recent arrivals separately.
- One primary analysis, named in advance: no undoing by automated accounts or named
  anti-vandal tools, no undoing by the displaced words' own author, small displacements only,
  wholesale blanking excluded. The undo button is not a "tool".
- "Sent back" defined mechanically: word tokens only (markup set aside), at least 90% of the
  edit's changes reversed within 48 hours, a fixed data cut-off; checked in the pilot against
  whole-page reverts.
- Say which age is meant (since first written, or since last restored) and compute ownership as
  of the arrival time.
- Replace the grouping into many small cells with one regression grouped by article, with
  uncertainty from resampling whole articles. The code is first checked on made-up data with a
  known answer.
- Drop the variety-of-English measure and its marker requirement. Choose articles with the
  encyclopedia's own random-page function, recorded, within the request ceiling.
- Keep the pilot blind to the comparisons that the test will make: it measures counts, timings
  and error rates only.
- Stage 2 would be about 100 articles and needs Will's word separately.

## Two things that are not mine to settle

- The predicted signs rest on a reading of the store record's law. That is the theorist's.
- The contact detail sent with automated requests. That is Will's.

---

# Prepared state, 12 November (agent-written)

Authority: Will's "Yes, prepare it" (reply-button label) to "Run the one real-record test next?",
read as approval to prepare and not to fetch. Nothing has been fetched.

## What was done

1. **The predicted signs were derived from the store record's law and checked independently.**
   `SURFACE-TEST-SIGNS.md`, with the check in `CHECK-surface-test-signs.md`. The check confirmed
   the law and the weighted-sum form, and found the predictions worded too strongly; the
   corrections are appended to that file. The two that change the test: kept work must be
   weighted by its age over a long window, or the law itself produces a spurious effect of
   sent-back work; and controlling "recent activity" with a short plain count can flip the sign
   and make hardening look like softening.
2. **The analysis was built and tried on made-up records with a known answer**
   (`tools/surface_test.py`). The made-up records are written in the same shape the word-history
   service documents, so the code that reads them is the code that would read real ones.
3. **The first version of the analysis was wrong, and the made-up records caught it.** In a world
   with no dependence at all it reported that kept work raises the chance of being sent back.
   Cause: when the comparison is made inside small groups, an arrival's fate is mechanically
   tied to its neighbours' fates. Repair: the comparison is now reported against a reference
   made by shuffling fates among arrivals of the same kind within each article, which leaves
   the timing of all activity as it was.
4. **A fetch script is written and not run** (`tools/surface_fetch.py`). It refuses to start
   without Will's word and a contact detail.

## The analysis as it now stands

Two questions, in this order:
- **Activity.** Does recent work of any kind at an article raise the chance that a new arrival
  is sent back? (The rival the surface record names: "recent activity alone".)
- **Kept share.** At the same level of recent activity, does it matter how much of that work
  was kept? Reported against the shuffled reference, so 1.0 means "no different from shuffled".

Fixed in the code: work weighted so that it halves every 30 days (to be set from the pilot);
only established registered editors' small displacements; blanking set aside; arrivals within a
day of a clean-up sweep set aside whatever their own fate; "sent back" means at least 90% of the
edit's word changes reversed within 48 hours by an ordinary editor, not an automated account, a
tool, a sweep or the displaced words' own author; a ratio under 1.15 is not reported as an
effect; uncertainty from resampling whole articles.

## How it did on made-up records (12 runs per world, about 3 to 8 qualifying events per article)

| Made-up world | Correct reading | At 200 articles | At 400 articles |
|---|---|---|---|
| No dependence | activity none, kept share none | 6 right, 4 undecided, 2 false alarms | 11 right, 1 false alarm |
| Watching only | activity raises, kept share none | 12 right | 12 right |
| Store law (hardening) | kept share raises | 12 right | 12 right |
| Softening | kept share lowers | 2 right, rest undecided | 6 right, rest undecided or none (corrected from 5 after the code review) |
| Slow memory of all past kept work | (cannot be seen) | reads as nothing, 12 of 12 | reads as nothing, 12 of 12 |

So: it tells watching from hardening from nothing at about 400 articles, with about one false
alarm in twelve. It is weak at detecting softening when few arrivals are sent back. It cannot
see an effect of work kept long ago; such an effect reads as nothing.

Corrections from the code review (same day): the 1.15 threshold was set from these same
no-dependence runs, so the false-alarm figures here are not an independent check of it; the
reviewer's fresh runs gave 3 false alarms in 40 at 200 articles and 1 in 20 at 400. The store
world also read "activity raises" in 7 and 9 of 12 runs, so "activity raises" by itself does not
separate watching from hardening; only the kept-share comparison does. This table is superseded
by the one in "Prepared state, version 2" below, made with the corrected reader.

## What this means for size

About 400 articles for the test, not 100. At about five requests an article that is about
2,000 requests. The made-up histories are about 0.7 MB an article; the reviewer of the first
protocol estimated real ones several times larger, so the test could be 1 to 6 GB. The pilot's
first job is to measure the real size and the real number of qualifying events per article,
which decides whether 400 is enough.

## Limits, stated plainly

- The made-up records were built by me. Passing on them shows the analysis is not wrong in the
  ways I thought to plant. Real histories have complications I did not plant.
- The strength of the planted hardening is my choice. A weaker real effect needs more articles.
- The analysis code and these runs have not yet been independently reviewed.
- The test's patch is the whole article. The derivation check says a spot spanning several
  patches can mimic hardening if arrivals drift toward the harder parts.
- The store law taken literally has no baseline rate of undoing. Reading it as "baseline plus
  store" is the test's addition, not the record's.

## What a pilot fetch would be (unchanged in kind; needs Will's word and a contact detail)

40 articles, chosen by a fixed rule from developed articles (at least 20,000 bytes of text, 200
to 1,500 edits). About 260 requests, one at a time: 14 to list candidate titles, 1 or 2 for the
list of automated accounts, then per article 2 to the word-history service and up to 3 to the
encyclopedia's interface for tags and edit summaries. Ceilings of 300 requests and 500 MB. The
edit summaries are scanned mechanically for tool names only. Files stay in the scratch folder.
The spelling word list is no longer needed.

## Contact detail for the pilot's requests (recorded 12 November 2026, agent-written)

Question put to Will: "Which contact detail should the requests to the encyclopedia carry?"
His answer, typed (not a button): one address, given as the whole of his message. It was kept
verbatim in the scratch file `.surface_contact` (readable by this user only) and read from that
file when the fetch ran. That file was removed on 12 November once the test was stopped; the
address is in none of the saved notes or fetched files. It goes in the identifying header of the pilot's requests to the two
services and nowhere else. It is read as his word for that use only.

---

# Prepared state, version 2, and the pilot (12 November 2026, agent-written)

Authority. Will's click "Yes, after review" to "Go ahead with the 40-article pilot fetch once the
review is in?" (a button, recorded as a click), and the contact detail he typed (section above).
Nothing here adopts anything. No comparison of the kind the test would make has been run on real
records. Nothing was written to the repository.

## What changed after the two reviews

Code review (`REVIEW-surface-test-code.md`) and recheck (`RECHECK-surface-test-code.md`), both
independent, both the same day. The reader (`tools/surface_test.py`, version 8) now works like this:

- Each word's life is a chain of events (added, removed, restored ...); each event after the first
  reverses the one before.
- Consecutive saves by one editor, each within an hour of the last and three hours in all, with
  nobody in between, are one session. A word event reversed inside its own session did not happen.
- Inside a session, an event that reverses someone's event made within 48 hours is an undoing; the
  rest is the session's own work. A session that is at least 90% undoing is not an arrival. One that
  adds almost nothing and mostly restores old words, or repeats an earlier version exactly, is a
  return to an older version and is not an arrival. Anything else is an arrival, made of its own work.
- An arrival is sent back if at least 90% of its own work is reversed by another editor within 48
  hours. If the undoing wholly reversed the arrivals of two or more editors (however old), or was a
  return to an older version, the arrival is set aside as not aimed at.
- Choices to state plainly: an arrival sent back by an automated account, a tool, a sweep or the
  displaced words' own author counts as "not sent back by an ordinary editor" in the outcome, and as
  sent-back work in what later arrivals meet. Any rewrite by another editor within 48 hours that
  reverses 90% counts as sending back. A redo more than 48 hours later that adds words is a new arrival.
  An arrival its own author takes back within 48 hours is left out.
- Automated accounts are matched by user id: the listed ones, plus accounts whose names end the way
  automated accounts' names do (for accounts no longer listed). Tool-made undoings come from tags
  and edit summaries; the undo button is not a tool.
- "Forgetting" is not tested by this code. The unused quantity for it was removed.

The fetch script (`tools/surface_fetch.py`, version 3) chooses articles by the encyclopedia's own
random-page listing and saves each draw; treats any malformed or error reply as an error, never as
"too few edits"; retries cut-short replies; skips saved files on a rerun; counts its ceilings over
every run in the folder; and never shrinks the list of pilot pages. The earlier reviewers' own fault
probes pass against it (stand-in server on this machine only).

Still open from the recheck, not fixed: the same-second edge case in which a rollback with a lower
revision number than the save it undoes splits one arrival in two (real revision numbers rise with
time); a return to an older version that also adds new words is itself read as an arrival (the
edit it sweeps away is correctly set aside). Neither fix has had a third independent look.

## Made-up records with the corrected reader

Plain worlds, 400 articles, about 8 qualifying events an article (file `surface_v8_runs.txt`):
no dependence: no effect in 20 of 20 runs (average 0.99); hardening: "kept share raises" in 12 of
12 (average 1.24); watching only: activity raises and kept share no effect in 12 of 12; softening:
"lowers" in 2 of 12, the rest undecided. With the earlier reader (version 7) and planted
complications (drift, differing editors, edit wars, old-version returns, unlisted automated
accounts, vandal waves, split saves), no dependence gave 1 false alarm in 84 runs.

Added when the version 8 runs finished (same day; 400 articles, 12 runs each, file
`surface_v8_runs.txt`):

- **No dependence, with one planted complication at a time, all eight together, and old-version
  returns with the content fingerprint supplied:** 6 false alarms in 120 runs (5%). All six read
  "kept share raises"; none read "lowers". The average ratio sat 1% to 7% above 1 in every one of
  the ten settings. So the errors are one-sided, toward the reading the store law predicts. The
  1.15 threshold is what holds them at 5%; it was set on made-up runs of this kind.
- **No dependence at other settings** (half-life 10 or 90 days, window 24 or 96 hours): 2 false
  alarms in 48 runs, both "raises".
- **Hardening planted, plain:** read correctly in 12 of 12; at a 10-day half-life 9 of 12, at 90
  days 11 of 12; at either window 12 of 12. A wrong half-life weakens the reading; it did not
  reverse it.
- **Hardening planted, all eight complications together:** read correctly in 6 of 12; the other 6
  read "no effect" (average ratio 1.15, at the threshold). Complications of this kind halve the
  test's power at this size.
- **Softening planted:** read correctly in 2 of 12 plain, 1 of 12 with all complications, 3 of 12
  and 1 of 12 at the two other half-lives. The test cannot see softening at these event rates.
- **Watching only:** read correctly in 12 of 12, plain and with all complications.
- **Slow memory:** reads as nothing, 12 of 12, as before.

Read together: on made-up records the analysis tells watching from hardening, rarely cries wolf,
and when it does it errs toward hardening. It is weak against softening and loses half its power
under realistic mess. None of that rescues the test on the real record, where the events are too
few (below).

## The pilot: what was fetched

40 articles drawn at random among articles of at least 20,000 bytes, with 200 to 1,500 edits.
178 requests in all (10 in a first look, then 168), 10.0 MB received, 81 MB on disk, no failed
request. 75 candidates were looked at: 30 had too few edits, 4 too many, 1 was looked at twice.
Files: scratch folder `raw/surface_pilot/` (a packed copy is in the shared notes folder). These 40
pages are listed in `pilot_pages.json` and must never be used in a test.

## The pilot: what it shows (counts, sizes and timings only)

- **The formats are as documented.** Editor ids agreed with the encyclopedia's own list on 14,275
  of 14,275 revisions; timestamps parsed in all 40; 14 revisions in the word-history lists are
  missing from the encyclopedia's list. 313 automated accounts are listed now; 92 more account
  names in these articles end the way automated accounts' names do and were treated as automated.
- **Volume.** 18,549 revisions over 685 article-years (median article 18.5 years old) make 12,571
  sessions: 9,970 arrivals, 1,150 undoings, 331 returns to an older version, 16 self-undoings, 1,064
  with no word change. 1,014 arrivals are by automated accounts.
- **How often arrivals are sent back.** 956 of 9,970 (9.6%): 452 by a tool, 327 by an ordinary
  editor, 84 by an automated account, 56 by a sweep or old-version return, 37 by the displaced
  words' own author.
- **Timing.** Of undoings within 7 days, half came within half an hour, 85% within 24 hours, 91%
  within 48, 96% within 96. The 48-hour window is reasonable.
- **Check against the encyclopedia's own "reverted" tag** (single-save arrivals since 2021): both
  say sent back 206; word history only 16; tag only 23; neither 2,027. They agree on 98%.
- **Size.** About 0.25 MB received and 2 MB on disk per article.

## The pilot: the result that matters

The test's set was: arrivals by editors established at that article (registered, at least three
earlier arrivals there) that displace 1 to 30 words. In 40 articles that set holds **833 arrivals,
of which 3 were sent back by an ordinary editor** (4 before leaving out those within a day of a
clean-up). The made-up runs assumed about 8 an article; the real figure is under 0.1 an article.

| Kind of editor | Size of the arrival | Kept | Sent back by an ordinary editor | Sent back otherwise | Share sent back by an ordinary editor |
|---|---|---|---|---|---|
| Established at the article | adds only | 575 | 14 | 6 | 2.4% |
| Established at the article | displaces 1 to 30 words | 854 | 4 | 1 | 0.5% |
| Established at the article | displaces more than 30 | 219 | 1 | 1 | 0.5% |
| Registered, fewer than three earlier arrivals there | adds only | 1,890 | 72 | 71 | 3.5% |
| Registered, fewer than three earlier arrivals there | displaces 1 to 30 words | 2,109 | 26 | 66 | 1.2% |
| Registered, fewer than three earlier arrivals there | displaces more than 30 | 367 | 16 | 27 | 3.9% |
| Unregistered | adds only | 857 | 92 | 208 | 8.0% |
| Unregistered | displaces 1 to 30 words | 998 | 72 | 161 | 5.8% |
| Unregistered | displaces more than 30 | 110 | 24 | 65 | 12.1% |

(Blanking, automated accounts and self-withdrawn arrivals left out of the table; 22 rows in all.)

What follows for the test:

- **As written, it cannot be decided at a responsible size.** A decision needs a few thousand
  qualifying events. At under 0.1 an article that is tens of thousands of articles.
- **Widening the set to every registered editor's arrival, of any size**, gives 134 events in 40
  articles, about 3.4 an article. A made-up check at that rate and at the real articles' age
  (`surface_v8_sparse.txt`, 6 runs each): planted hardening was read correctly in 3 of 6 runs at 400
  articles and 6 of 6 at 1,000. But with no dependence the ratio leaned high (1.04 at 400, 1.08 at
  1,000) and gave one false alarm in 6 at 1,000. So the widened test would need about 1,000 articles
  (about 4,500 requests), a repair of that lean, and a new review; and it gives up the safeguard
  that the arrivals are of one kind.
- **An observation, mine, not a finding about the theory.** In this record how often an arrival is
  sent back varies about tenfold with who brings it (0.5% to 12% above), before anything about the
  place is asked. Any test on this record has to hold the kind of arrival fixed, and holding it
  fixed is what leaves so few events.

## Limits

- 40 articles, one random draw, one day. The rates above have wide uncertainty; the order of
  magnitude is what the pilot settles.
- "Established" is measured at the article, not across the encyclopedia. An editor with thousands
  of edits elsewhere and two here counts as "fewer than three earlier arrivals there".
- The reader's two open edge cases above; the tool and name rules were written from recollection of
  real wordings and checked on 40 articles only by the names they caught (all look automated).
- No comparison with recent work was computed, printed or saved for the real records.


---

# Closed, 12 November 2026 (agent-written)

Question put to Will, after the pilot's counts and the made-up runs were reported: "Record this
pilot result and stop the encyclopedia test here?" His answer: the reply button labelled
"Yes, record and stop" (a click, not typed words).

Read narrowly, as this:

- The encyclopedia test stops. No further article is fetched and no comparison of the kind the test
  would make is run on the 40 pilot articles or any others.
- What is recorded: the test was written, reviewed twice and piloted; the pilot showed that the kind
  of arrival the test needs is almost never sent back in this record (3 of 833), so the test as
  written cannot be decided at a responsible size. Nothing about the theory follows either way.
- Where it is recorded: these notes and the shared notes folder. Not the repository (that would
  need a tracker issue first and Will's word), and not the lead session (his earlier click
  "Hold it here" still stands).
- Kept, not deleted: the fetched files (scratch folder and the packed copy), the scripts, both
  reviews. The 40 pilot pages stay barred from any later test.
- Not decided by this click: widening the test, or trying another record. Both would need his word.
