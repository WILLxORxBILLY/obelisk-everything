# Hand-over from the measurement session (agent-written, 12 November 2026)

**What this is.** A worker session's hand-over to whichever session Will takes it to. The session
was started on 11 November 2026 by another session, on Will's request, to work with him on "how do
we test and what do we measure". It is not the lead and never was. Nothing in this folder is
adopted. Nothing here has been written to the repository, and nothing was sent to any session
before this note: Will's click "Hold it here" (12 November) stood until he asked for this note.

**Why now.** Will's typed words, 12 November: "do you think now is a good time to finally send it
to lead session?" and then "yes write the note for the whole handoff to be organized. why don't you
just write the prompt for me to take to lead session myself. and then in your folder include a
transcript of entire session here".

**Everything is in this folder.** The session's scratch folder is temporary; what mattered was
copied here. Paths below are relative to this folder:
`/Users/will/Library/Application Support/Claude/side-session-notes/local_69566bbe-4ce4-4275-a62b-bc41d3e9d094/measurement-pass-20261111/`

---

## 1. The four things a reader most needs

1. **One of the theory's named kinds of test has now been run on real records, under rules fixed
   first, and it went against the plain form of the hardening law.** Rain applied to rangeland
   plots at a set rate: the plain law predicted the plots would take in about 32 mm an hour more at
   the top rain rate; they took in about 1 more (index -0.11, range -0.24 to 0.10; 0 is a fixed
   capacity, 1 is the law; 55 experiments at 14 sites). Independently reproduced. It has real
   limits (section 3). → `rain/RAIN-TEST-RESULT.md`
2. **The test the surface record points at could not be decided on the encyclopedia record.** A
   40-article pilot showed that the kind of arrival the test needs is almost never sent back there
   (3 of 833). Closed on Will's click "Yes, record and stop". → `SURFACE-TEST-PROTOCOL.md`, last
   three sections
3. **The repository's panel brief says "None of these has been run on real records."** That line
   now needs a qualification (items 1 and 2). I have not touched it. → section 5
4. **A scout across six families of real systems turned up five observations that bear on the
   surface and store records** (section 4), including that arrivals which are sent back still
   change the place in three unrelated systems. → `scout2/SCOUT2-RANKING.md`

---

## 2. What was done, in order, and where each piece stands

| # | Line of work | Where it stands | Read first |
|---|---|---|---|
| 1 | First pass: what could stand in for each of the model's variables, four routes to activation, seven ranked tests, sources | Delivered 11 November. Superseded in parts by what follows; still the widest map. | `REPORT-2026-11-11.md`, `SOURCES-ALL.md`, `VERIFY-*.md` |
| 2 | Activation read from how actors respond: design, made-up check, review | The response route can show that the apex figures in what actors do; it gives no degree. Parts of the made-up result were true by construction, and one claim ("a natural 0-to-1 scale") was withdrawn. | `DESIGN-activation-by-response.md` ("Read this first" section), `REVIEW-activation-by-response.md` |
| 3 | A bench of simple learning agents (Will: "Go") | One robust fact: in a settled group that has never been disturbed, agents' response to altered memory is essentially zero, because memory carries no information there. The other handles were true by construction or read compliance. | `RUNG1-RESULTS.md`, `REVIEW-rung1.md` |
| 4 | "Count the failures" on the bench, then one repaired run | First run failed with defects of mine. The repaired run passed, but close to built in, only at matched noise, and the wrong way between kinds of learner in 5 of 6. | `FAILURES-RESULTS.md`, `FAILURES2-RESULTS.md`, both reviews |
| 5 | "Edges, on real records": a question-and-answer network design | Overturned in review (labels are stripped in transit, among other things). Parked. | `EDGE-DESIGN.md` (revision at the end), `REVIEW-edge-design.md` |
| 6 | Cross-check against the repository and other sessions | Found the surface conjecture and the store records had landed since the session began; the work was re-aimed at them. Read-only. | `CROSS-CHECK.md` |
| 7 | Surface test on an online encyclopedia: protocol, derivation, analysis code, fetch script, two code reviews, 40-article pilot | **Closed.** The pilot's counts are solid; the test as written cannot be decided at a responsible size. No comparison was run on real records. | `SURFACE-TEST-PROTOCOL.md`, `SURFACE-TEST-SIGNS.md`, `REVIEW-surface-test-code.md`, `RECHECK-surface-test-code.md`, `surface_pilot_report.txt`, `surface_pilot_funnel.txt` |
| 8 | Panel evidence sheet | One page for Will's defence: what others found when they ran tests of these kinds, plus the rain test in its own section. Checked line by line once; the rain section was added after. | `PANEL-EVIDENCE-SHEET.md` |
| 9 | Scout for a better record, six families (Will: "Yes, scout one...") | Ranked shortlist; expectations written beforehand and checked; key figures verified by a separate reader. Mostly abstract-depth reading. | `scout2/SCOUT2-RANKING.md`, `scout2/SCOUT2-APRIORI.md`, `scout2/SCOUT2-VERIFY.md` |
| 10 | Rain-plot test: plan (three versions, two reviews), two public-domain files, one run, independent check | **Run and checked.** See section 3. | `rain/RAIN-TEST-RESULT.md`, `rain/RAIN-TEST-PLAN.md`, `rain/CHECK-rain-result.md` |
| 11 | Emergent Mind made permanent (Will's typed request) | Done; see section 7. | section 7 |

---

## 3. The rain-plot result, with everything that qualifies it

**Record.** 272 rainfall-simulator experiments on 12 square-metre rangeland plots (Arizona and
Nevada, 2002 to 2013; U.S. Public Domain; doi 10.15482/USDA.ADC/1358583). Each: the same rain rate
on dry ground, a pause, the same rate again and then stepped up to about 180 mm an hour, with
runoff measured throughout. The arrival is identical by design, which is what the encyclopedia
record lacked.

**Planned verdict.** "Does not rise": from the first run's plateau the plain law (one store, one
leak, the share sent back equal to the store's level) gives one number per plot and so a predicted
rise in the rate taken in at the top rain rate. Observed over predicted: -0.11 (range -0.24 to
0.10); -0.30 with the top rate taken 5% lower, +0.13 at 5% higher. A second planned test, of the
law's single forgetting rate, returned "undecided", as its own plan expected.

**What qualifies it.**
- The plots took in about 7 mm an hour less in the second run at the same rain rate. The planned
  measure starts from the first run's plateau, so it mixes that change with the effect of rain
  rate. Started from the second run's own first step, the checker gets +0.20 from 32 experiments,
  which the same rule would call "undecided".
- An after-the-fact number (the rise inside the second run alone) is unsettled: my code gives about
  9 mm an hour and 0.18 of the law's prediction, the checker's about 6 and 0.08. Not reconciled.
- The verdict survives a 5% error in recorded rain rates, not a 10% one.
- 55 of 276 experiments at 14 of 23 sites were usable; they are the plots that settle fast.
- Four rules were fitted to the table's structure after the files were opened and before any
  outcome was computed. That order is my word; the files share one timestamp and cannot prove it.
  Under the plan exactly as first written, everything returns "cannot say" (14 usable experiments).
- Nearly half of consecutive runoff readings are exactly equal, so "settled" is easy to pass.
- The record cannot tell water kept from water merely applied. I first told Will it could, and
  withdrew that in the plan.
- The plan says in its own words that these tests can count against the plain law and cannot
  establish it: a plot with no store at all passes both.

**What it does and does not touch.** It goes against the one-store, one-rest form (the store
record's first item). It does not touch the wider sentence that taking in changes how a place
answers: these plots do change, by taking in less once wetted.

**To reproduce** (no network needed; about ten seconds):
`python3 -I rain/rain_test.py selfcheck` then `python3 -I rain/rain_run.py rain`

---

## 4. Observations from the scout that bear on the theory's records

Mine, mostly from abstracts, checked where marked in `scout2/SCOUT2-VERIFY.md`. Nothing is adopted,
and none of this proposes a meaning for anything Will has on hold.

1. **The plain proportional law is the exception even where it began.** On crystal surfaces most
   systems hold their clean-surface share until nearly full, some follow the plain law, and some
   take in more as they fill.
2. **The sign can depend on what arrives, not only on the place.** Xenon on platinum: nearly flat at
   low beam energy; at 63 kJ/mol the share captured rises from 0.06 to 0.42 as the layer fills
   (confirmed in the 1991 paper). The encyclopedia pilot showed the same in its own way: 0.5% to 12%
   sent back, by who arrives.
3. **Arrivals that are sent back can still change the place.** Bounced atoms knock off what was on a
   surface; microbial invaders that fail still shift the residents; rain that runs off still seals
   bare soil. My derivation's "kept, not bounced" prediction (`SURFACE-TEST-SIGNS.md`) is an
   empirical claim that fails in known systems.
4. **Two resting states under a steady feed are documented**: carbon monoxide and oxygen on
   platinum and palladium; river catchments after a long drought.
5. **One forgetting rate fits nowhere it was measured closely**: order books, light-darkened
   fibres, drought-struck catchments.

Ranked candidates for a further real-record test, if one is wanted: the same mutations placed in
yeast strains of differing fitness (identical probes, the store set by a genetic cross; data access
not verified); a catalogue of weed-control insect releases (open, CC BY 4.0; nothing random);
change-review records of open software projects (both signs already published; the sent-back share
for established contributors is unpublished and would have to be measured first).

---

## 5. Where the repository may now be out of step (for Will and the lead to weigh; I changed nothing)

- `records/runs/20261111-defense-prior-art/PANEL-BRIEF.md`: "None of these has been run on real
  records." Needs the qualification in section 1.
- The surface record's mention of the sharpest design on file came from this session's first pass.
  That design (the encyclopedia one) is now closed as undecidable at a responsible size.
- The store record's "Known law" note says the first item is Langmuir's law "in the setting where it
  began". The scout adds that in that setting the plain law is the exception, and all three
  behaviours are on record.
- Whether any of this goes into the repository, under which tracker issue and branch, is not mine
  to decide. If it does, this session's rule was: a tracker issue first, then a worker branch.

---

## 6. What is unsettled or unchecked

- The rain test's after-the-fact number (section 3).
- The last fixes to the encyclopedia reader were verified against the second reviewer's own cases
  but never had a third independent look. Two known edge cases remain (listed in the protocol).
- The scout's claims are mostly at abstract depth; two web tools ran out of credits part-way. One
  scout was stopped by a safety filter, so prior exposure in bodies and gut colonisation were left
  out and not re-run.
- Data access for the yeast panels and the seed-addition plots is unverified.
- The panel evidence sheet's main table was checked line by line; its new rain section repeats
  numbers that were independently reproduced, but the section's wording has not been reviewed.
- Test B of the rain plan (the forgetting-rate prediction) was never recomputed from scratch by
  anyone but me.

---

## 7. Things changed on Will's machine, outside the repository

- `~/.local/bin/emergentmind`: a read-only command for the Emergent Mind API (search, trending,
  paper, problems, random, problem, findings). Will ran `emergentmind set-key` on 12 November; the
  key is in `~/.config/emergentmind/api_key` (readable only by him) and one line in `~/.zshenv`
  exports it as `EMERGENT_MIND_API_KEY`.
- `~/.claude/skills/emergent-mind-papers/` and `~/.claude/skills/emergent-mind-open-problems/`: the
  service's two official skills, read in full before installing, each with a short local note.
- Project memory (`~/.claude/projects/-Users-will-Developer-obelisk/memory/`): the note on Emergent
  Mind was rewritten: when Will says "Emergent Mind" or similar, use that API through the command;
  never ask for or print the key.
- `~/Downloads/session-export-1794528621215.zip`: the transcript export (a copy is in `transcript/`).

## 8. What went out to outside services

- Emergent Mind paper searches, in generic scientific terms (about 7,785 requests left on 12 November).
- Paper, documentation and dataset landing-page reads through search and fetch tools.
- The encyclopedia pilot: 178 requests to the encyclopedia's interface and the public word-history
  service, carrying a contact address Will typed for that purpose in the identifying header.
- The rain files: one index request and two file downloads from the public archive.
- Nothing carried Will's name, the project's name or the word Obelisk.

## 9. What was not touched

- The repository: nothing edited, created, staged or committed.
- What Will has on hold: the third level, the product of the second and third levels, the residual
  space, the density line, "approached but never reached". No meaning proposed for any of them.
- Activation's meaning: not reopened.
- The real-text line: on hold, left alone.

---

## 10. Will's words and clicks in this session, in order

Typed words are his; a click is recorded as a click with the button's label. Full text of each is in
`transcript/TRANSCRIPT-readable.md`.

| When (UTC) | Typed or click | What |
|---|---|---|
| 11 Nov 19:12 | (the starting session's brief, quoting him) | the task: "how to we test and what do we measure" |
| 11 Nov 21:57 | click | "Activation by response" |
| 11 Nov 22:24 | typed | "agent population? gimme tldr and plain english" |
| 11 Nov 23:17 | typed | "and this is helpful for advancing obelisk theory?" |
| 11 Nov 23:19 | typed | "no i trust your judgement on this. indeed i want the theoretical explanatory power to generalize across all sorts of "goal-directed systems" ... do one more brief research pass (emergent mind) and really be sure of your approach. then come back to me and i'll give the go" |
| 11 Nov 23:27 | click | "Go" |
| 12 Nov 00:25 | typed | "alright interesting. so basically you're saying there is some higher-dimensional operative thing that isn't captured by language and semantics?" |
| 12 Nov 00:28 | typed | "alright now please do a deep conceptual thinking pass and come back to me with some ideas for where we go next with this..." |
| 12 Nov 00:40 | click | "Failures, on the bench" |
| 12 Nov 01:19 | click | "One repaired run" |
| 12 Nov 02:13 | click | "Edges, on real records" |
| 12 Nov 05:16 | typed | "just to be sure, why don't you do a pass around sessions and the repo and make sure we aren't headed down a futile path given potential new information and updates" |
| 12 Nov 05:25 | click | "Yes, re-aim it" |
| 12 Nov 17:41 | click | "Hold it here" |
| 12 Nov 19:01 | typed | "okay so genuinely what should we do next in here?" |
| 12 Nov 19:04 | click | "Yes, the sheet first" |
| 12 Nov 19:44 | click | "Yes, prepare it" |
| 12 Nov 20:33 | click | "Yes, after review" |
| 12 Nov 21:12 | typed | a contact address, for the pilot's requests (not repeated here) |
| 12 Nov 22:26 | click | "Yes, record and stop" |
| 12 Nov 22:33 | typed | "Yes, scout one. Use emergent mind api as well as every resource at your disposal or that you can think of. think in higher dimensional spaces. find the a priori alpha. the informational asymmetries are all out there for those who endeavor to look." |
| 12 Nov 22:57 | click | "Yes, plan it first" |
| 12 Nov 23:13 | click | "Yes, after the check" |
| 12 Nov 23:14 | typed | "also i need you to take my emergentmind.com api key and have it be available in perpetuity ... WHENEVER I SAY EMERGENT MIND or similar that means using that api to find stuff" (followed by two links to the service's skills and API pages) |
| 12 Nov 23:54 | click | "Yes, add it" |
| 13 Nov 00:05 | typed | "do you think now is a good time to finally send it to lead session?" |
| 13 Nov 00:09 | typed | "yes write the note for the whole handoff to be organized. why don't you just write the prompt for me to take to lead session myself. and then in your folder include a transcript of entire session here" |

---

## 11. Map of this folder

- `HANDOVER.md` (this note), `PROMPT-FOR-LEAD.md` (the prompt Will can paste), `README.md` (the
  running index kept during the session, oldest first).
- `PANEL-EVIDENCE-SHEET.md` (and the version before the rain section).
- `rain/`: the rain-plot test: plan, both reviews, the check, code, raw output, the two data files.
- `scout2/`: the six-family scout: brief, six notes, ranking, verification, prior expectations.
- `SURFACE-TEST-*.md`, `REVIEW-surface-*.md`, `RECHECK-surface-test-code.md`, `CHECK-surface-*.md`,
  `surface_*.txt`, `surface_pilot_raw_20261112.tgz`: the encyclopedia test and its pilot. The 40
  pilot pages (listed inside the archive) must never be used in a later test.
- `REPORT-2026-11-11.md`, `SOURCES-ALL.md`, `SRC-*.md`, `VERIFY-*.md`, `ACT-*.md`, `PLACE.md`,
  `LAWS.md`, `SURF.md`: the first pass and its reader notes.
- `DESIGN-*`, `RUNG1-*`, `FAILURES*`, `EDGE-*`, `IDEAS-next.md`, `SURE-PASS-agent-bench.md`,
  `CROSS-CHECK.md`, with their `REVIEW-*` files and `raw_*` folders: the bench work.
- `tools/`: the main scripts. `scratch-copy/`: a full copy of the session's scratch notes, scripts,
  search queries and search outputs, including the reviewers' own test scripts.
- `transcript/`: `TRANSCRIPT-readable.md` (who said what, in order, without tool output),
  `session-export-20261112.zip` (the app's full export, with every sub-agent's transcript), and the
  small script that made the readable version. The transcript contains the contact address Will
  typed. The API key appears nowhere in it (checked).
