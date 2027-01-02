# Scout 2, family D: human records where ordinary, competent arrivals are often sent back (agent-written, 12 November 2026)

Query file: em/q_scout2d.txt (15 queries, tag scout2d; results in raw/em_papers_scout2d.json). Other tools: web search, page fetches of two full papers (text pulled out with a small local parser, scratch tools/). Nothing downloaded beyond those two paper PDFs. No dataset touched.

Read-depth tags: [FULL] whole paper, [PART] the pages carrying the result, [ABSTRACT], [MEMORY] recollection not checked.

## Findings first

1. **Both signs already exist in code review, on the exact question.** On GitHub, pull requests that touch files with many commits in the prior 3 months are MORE likely to be merged. In the Linux kernel, patches to subsystems with more prior commits are LESS likely to be accepted. Neither study rules out "watching" (activity of any kind), and neither has random fates.
   - Gousios, Pinzger, van Deursen, ICSE 2014: 166,884 pull requests, 291 projects; 84.73% merged. The merge-decision random forest is "dominated by" `commits_on_files_touched` (commits on the touched files in the 3 months before the request). Three features suffice: that one, project size and files changed (AUC 0.94). The authors read it as the request "touches an actively developed part of the system". A random forest gives no sign. [PART: sections 6 to 8, Table 2, Figure 3, Table 3]
   - Zhang, Yu, Gousios, Rastogi, IEEE TSE 2023 (arXiv 2105.13970): 3,347,937 closed pull requests, 11,230 projects, mixed-effects logistic regression. Odds ratio for `commits_on_files_touched` is 1.09 per standard deviation overall (positive, 0.59% of explained variance). It is 1.30 for requests before mid-2016 and 0.99 after mid-2018. The authors say hotness matters early in a project and not once it is mature. [PART, through a fetch summary of the HTML; Table VI numbers as relayed]
   - Jiang, Adams, German, MSR 2013, "Will my patch make it? And how fast?": Linux kernel mailing lists against Linus Torvalds' git tree, 2005 to 2012. About 33% of patches accepted; yearly range 27.0% to 33.9%. Fifth most important attribute: `commit_sub`, the number of earlier commits to the changed subsystem. "The more popular a subsystem is in the Git commits, the lower the probability that a new patch will make it." The authors guess at two causes: hard to keep up with a fast-moving subsystem, or duplicate competing work. Experience (earlier accepted commits) raises acceptance. Time within the release quarter "does not play a role". Patch-to-commit linking recall is about 75%, so some accepted patches are wrongly counted as sent back. [PART: RQ1, RQ2, Table I and II, method]
   - A related mechanism, also in Gousios 2014 (Table 3, 350 hand-read unmerged requests): 27% of unmerged requests were closed because of concurrent changes (obsolete 4%, conflict 5%, superseded 18%). That is kept work elsewhere making a new arrival useless, which is hardening by displacement. [PART]
2. **Sent-back shares for ordinary arrivals.**
   - GitHub pull requests: 10% to 16% not merged overall (84.73% merged; possibly up to 90%). That is too low for criterion 3. [PART]
   - Gerrit changes (Eclipse, LibreOffice, OpenStack; Fan et al. 2018, 166,215 changes): 12% to 18% abandoned. Islam et al. 2019 (146,612 changes) gives about 12%. [ABSTRACT / search summary]
   - Linux kernel patches: about 67% not accepted. This is mid-to-high and the only mid-range code-review figure found. No split by established contributors was found. Experienced authors are known to fare better, without a number. [PART]
   - Established contributors only: **not found in any source.** Self-integrated pull requests are 43.6% of the Zhang et al. set, and the odds ratio for a core member is 1.29. [PART] Being sent back at the level of a single revision (a negative review vote on a Gerrit patch set, then reworked) is plausibly mid-range even for core developers. I have not checked that [MEMORY]. It is the likeliest way to reach criterion 3 in code review.
3. **As-good-as-random fates (patents) mostly show that accepted work BLOCKS or does nothing; science funding shows it INVITES.**
   - Galasso & Schankerman, QJE 2015: Federal Circuit judges are randomly assigned, and judge leniency instruments for invalidation. Invalidating (removing) an accepted patent raises later citations to it by about 50% on average. The effect is concentrated in computers, electronics and medical instruments, and only for patents owned by large firms, with the extra follow-on work coming from small firms. Sign: kept work blocks. [ABSTRACT]
   - Sampat & Williams, AER 2019: examiner leniency as an instrument for whether a gene patent is granted. "No quantitatively important effect" on follow-on innovation. Sign: about zero. [ABSTRACT]
   - Williams, JPE 2013 (Celera gene IP, not random): about 20% to 30% less follow-on work. [MEMORY]
   - Azoulay, Graff Zivin, Li, Sampat, REStud 2019 (quirks of NIH funding rules): more NIH funding in an area brings more private patents. Sign: invites. [MEMORY]
   - Borjas & Doran, QJE 2012 (influx of Soviet mathematicians after 1992): US mathematicians in overlapping fields published less. Sign: blocks (crowding). [MEMORY]
   - **A legal rule fixes part of the answer.** Novelty (in the US, 35 U.S.C. 102) makes an earlier publication or patent prior art. A later claim to the same invention is rejected by definition. So "kept work makes the office send back later identical arrivals" is a known answer, not a test. The follow-on studies measure later citations or building-on, which is a different outcome from being sent back.
4. **Admission under strain is a full house.**
   - French multicentre study (10 ICUs; Robert et al., Crit Care Med 2012): of 1,332 eligible patients, 193 (about 14.5%) were refused only because the unit was full. [ABSTRACT, via summary]
   - A single US centre accepted only 53% of emergency-department requests for a medical ICU bed. [search summary]
   - Allon, Deo, Lin, Operations Research 2013 (California): time on ambulance diversion falls with spare inpatient capacity and with the size of the emergency department. It rises with the number of neighbouring hospitals, which is strategic and a watching-like effect. [ABSTRACT]
   - Both are hard capacity (criterion 4 fails). At most they are known-answer checks.

## 1. Code review

**Mapping.** Place = a file, directory or subsystem (or a whole repository). Arrival = a proposed change (pull request, Gerrit change or patch set, mailed patch). Taken in = merged. Sent back = abandoned, closed unmerged, dropped, or (at revision level) a negative review vote. Store = merged changes touching the place in a trailing window. Unit = one change. Window = days to months.

**Sent-back shares.** Given in finding 2.

**What is already found on dependence on prior kept work.** Given in finding 1. In short, GitHub shows a positive, small and fading odds ratio (1.09 overall; 1.30 early, 0.99 mature). The kernel shows a negative effect of prior subsystem churn, a top-5 attribute in decision trees, with no effect size. Neither study:
- separates kept from total activity ("watching"; GitHub's hotness counts commits, which are already kept, but unmerged attempts are not used as a rival);
- measures forgetting (each uses one fixed window: 3 months on GitHub, all prior on the kernel);
- randomises anything.

**Freezes as a rule-made hardening (known-answer check).**
- Kernel: patches are merged into the mainline only in a roughly two-week window after each release. Outside it they wait for the next window (Jiang et al. 2013, background) [PART].
- OpenStack has a feature freeze at the third milestone of each cycle, enforced by core reviewers' blocking votes [MEMORY].
- Caution: Jiang et al. found the release quarter plays no role in eventual acceptance. A freeze mostly delays work rather than sending it back. So a freeze check must use "accepted within N days" or "feature change blocked", not eventual acceptance.

**Data and access (none downloaded).**
- **Gerrit instances** (OpenDev/OpenStack, Qt, Android, LibreOffice, Eclipse, Chromium): public REST APIs, readable without an account [MEMORY]. Published research datasets:
  - Hamasaki et al. 2013 (MSR data showcase) [MEMORY];
  - Yang et al. 2016, "Mining the modern code review repositories: a dataset of people, process and product" (MSR) [MEMORY];
  - replication packages of Fan et al. 2018 (166,215 changes), Islam et al. 2019 (146,612), Thongtanunam et al. 2018 (230,090 patches; Android, LibreOffice, OpenStack, Qt) [ABSTRACT].
  - The code is mostly Apache-2.0. The licence of review metadata is unstated.
- **Linux kernel:**
  - lore.kernel.org public-inbox archives, cloneable as git [MEMORY];
  - patchwork.kernel.org, which records patch states (new, accepted, rejected, superseded, changes requested) through a REST API [MEMORY];
  - the kernel git tree (GPL-2.0);
  - roughly 137,000 patches posted in 2013 alone (Jiang et al.) [PART].
- **GitHub:**
  - GHTorrent (used by both pull-request studies) is no longer maintained [MEMORY];
  - GH Archive (public event stream, also in a public BigQuery dataset) [MEMORY];
  - the Zhang et al. 3.3M-request dataset has a public replication package [MEMORY].

**Score (Gerrit at revision level, the best variant).**

| Criterion | Score |
|---|---|
| 1. Identical probes | No: changes differ; partly helped by author fixed effects. |
| 2. Store unrelated to the arrival | No: reviewers self-select, nothing random. |
| 3. Mid-range | Change level no (12% to 18%). Revision level probably yes [MEMORY]. Kernel overall yes (67%). |
| 4. Not fixed by a rule | Partly. Merge conflicts mechanically send back changes when kept work touched the same lines, which is hardening by tooling and must be separated. Freezes are calendar rules. |
| 5. Both sides measured | Yes in Gerrit (every change ends merged or abandoned, every vote logged). Kernel: about 75% linking recall. |
| 6. Time-resolved with quiet spells | Yes; files go quiet for months. |
| 7. Many places | Yes: tens of thousands of files and directories. |
| 8. Both signs occur | Yes: GitHub positive, kernel negative. |

**Strongest objection.** Kind of arrival and watching are tangled with the store. Busy files attract core developers and urgent fixes, and nothing about who reviews is random.

## 2. Question-and-answer site (suggested edits, closures)

**Mapping.**
- Suggested edits: place = a post (or a tag); arrival = an edit suggested by a user below the trust threshold (2,000 reputation on the largest site; edits by the post owner or trusted users apply at once) [search summaries of a CSCW 2015 paper]; taken in = approved; sent back = rejected (a reviewer must give a reason).
- Closures: place = a tag; arrival = a question; sent back = closed.

**Shares.**
- Suggested-edit rejection share: **not found in a source.** I recall historical figures of roughly 20% to 40% rejected on the largest site [MEMORY, unverified].
- Rollbacks of all body edits: about 4% (1.1M rollbacks against 26.6M accepted edits, September 2019 dump; my arithmetic from Mondal, Uddin, Roy 2022, search summary).
- A small controlled experiment (EditEx, same paper): 26.1% of the control group's free-form suggested edits were rejected, 16% for the tool group. [ABSTRACT/summary]
- Closures: about 3% of 3.4M questions in the first four years (Correa & Sureka 2013: about 0.1M closed); the share closed rises over time with the number of new users. [ABSTRACT]

**Reviewer assignment.** Reviewers pick items from a queue. Each is given a short exclusive hold on an item; several approve or reject votes decide it [search summary of a moderator post]. It is self-selected, not close to random.

**Access.**
- The public query service (data.stackexchange.com) has `SuggestedEdits` (Id, PostId, CreationDate, ApprovalDate, RejectionDate, OwnerUserId, Comment, Text, Title, Tags, RevisionGUID) and `SuggestedEditVotes` (SuggestedEditId, UserId, VoteTypeId, CreationDate, TargetUserId, TargetRepChange), plus `ReviewTasks` and `ReviewTaskResults` [MEMORY for the columns].
- These tables are NOT in the XML data dump (a 2013 meta question asks why) [search summary]. The dump holds Posts, PostHistory (close = type 10, reopen = 11), Votes, Comments, Users, Badges, Tags, PostLinks [MEMORY].
- Licence CC BY-SA. Dumps were still published through 2025-12-31 (archive.org and academic torrents listings) [search summary]. Since 2024, the official download has been tied to a user account [MEMORY].
- The query service caps results at about 50,000 rows per query [MEMORY].

**Score.**

| Criterion | Score |
|---|---|
| 1. Identical probes | Weak |
| 2. Store unrelated to the arrival | No |
| 3. Mid-range | Plausible for suggested edits, unverified |
| 4. Not fixed by a rule | Edits: yes. Closures: duplicate closure is a rule (an existing answer blocks a repeat by definition), a known-answer check. |
| 5. Both sides measured | Yes |
| 6. Time-resolved | Yes |
| 7. Many places | Yes (millions of posts) |
| 8. Both signs occur | Unknown |

**Strongest objection.** Arrivals come only from low-reputation users, so the "ordinary established arrival" is absent by design. Also, each post gets few suggested edits, so the store per place is tiny.

## 3. Encyclopedia draft review and deletion; open peer review (short)

**Draft review.**
- Articles for Creation drafts (accepted, declined, rejected). Mainly newcomers' drafts; experienced editors mostly bypass it. No decline share found in the sources fetched: the Meta research page has none, and Schneider, Gelley, Halfaker 2014 was not read [ABSTRACT only]. I recall a majority being declined at least once [MEMORY].
- Deletion discussions: about 400,000 discussions in a published corpus (Mayfield & Black 2019) [MEMORY].
- Same who-arrives problem as the pilot.

**Open peer review.**
- OpenReview (ICLR and others): submission, reviews, decision and keywords are public through an API.
- Acceptance about 30%, so mid-range [MEMORY].
- Prior findings: Zhang et al. 2022, 5,313 borderline ICLR submissions; author metadata is weakly linked to decision [ABSTRACT]. Nothing found on whether the area's past acceptances change later acceptance.
- Novelty is a review criterion. That is a soft rule pushing toward hardening (an idea already accepted makes a repeat less novel).
- Place = topic or keyword cluster, which is fuzzy.

## 4. As-good-as-random fates (patents, courts, funding)

**Mapping (patent office as a record).** Place = art unit or technology class. Arrival = an application. Taken in = granted. Sent back = abandoned or finally rejected. Examiners are assigned within an art unit in a way usually treated as as-good-as-random. Their leniency moves which earlier applications became grants, so the store in a class varies for reasons unrelated to the next arrival (criterion 2).

**Shares.** Carley, Hegde, Marco 2015 (2.15M applications, 1996 to 2013): 55.8% "progenitor allowance" without continuations; approval fell from about 70% (1996 filings) to about 40% (2005 filings) [search summary]. That is mid-range. Applicants are mostly repeat, established filers.

**Found effects.** Given in finding 3. Overall:
- removing an accepted patent invites more building-on (+50%, randomly drawn judges) in complex fields;
- granting versus not granting a gene patent changes little (examiner leniency);
- science funding crowds in;
- immigrant influx crowds out.

**Rule.** Novelty and obviousness law makes earlier grants and publications into grounds for rejection, so blocking of later similar applications is partly fixed by statute. The examiner literature measures follow-on work, not later rejections.

**Access.**
- USPTO Patent Examination Research Dataset (PatEx) and the bulk data and PEDS successor pages: public domain, free, several GB [MEMORY].
- Examiner IDs and art units are included.
- The Federal Circuit data used by Galasso & Schankerman is in their replication files [MEMORY].

**Strongest objection.**
- Arrivals are strategic and selected: applicants draft around prior art.
- Assignment within art units is not fully random. Examiners specialise by sub-technology, an objection made in the literature [MEMORY].
- The novelty statute pre-decides the sign for close arrivals.

## 5. Admission under strain (short)

- ICU refusal because the unit is full: about 14.5% in a 10-unit French study [ABSTRACT]. In a Brazilian survey, 84% of intensivists had refused admission because of capacity [summary]. Occupancy averaged 83%, with 35% of records at 100%, across 35 Catalan ICUs [summary].
- Ambulance diversion: driven by inpatient spare capacity and emergency-department size, and rises with the number of nearby hospitals [ABSTRACT].
- **This is a full house: hard capacity.** Kept patients block later arrivals by definition while they occupy beds. Forgetting is discharge (length of stay), which is measured. Useful only as a known-answer check for the hardening-with-forgetting form, r = s with lam = 1/length of stay. Patient-level data needs access agreements.

## Top three candidates scored against the eight criteria

Scores: Y = meets, P = partly, N = fails.

| Record | 1 probes | 2 random store | 3 mid-range | 4 no rule | 5 both sides | 6 time, quiet | 7 many places | 8 both signs |
|---|---|---|---|---|---|---|---|---|
| A. Gerrit code review at revision and change level (OpenStack/OpenDev, Qt, Android, LibreOffice, Eclipse) | P (author fixed effects) | N | P (revision level likely; change level 12% to 18%) | P (merge conflicts, freezes) | Y | Y | Y | Y (GitHub +, kernel -) |
| B. Linux kernel mailing lists + Patchwork + git | P | N | Y (about 67% not accepted) | P (merge window) | P (75% link recall; Patchwork states help) | Y | Y (subsystems, files) | Y (kernel itself already negative) |
| C. USPTO applications with examiner leniency (PatEx) | P | Y/P (examiner leniency) | Y (about 45% to 60% granted) | N/P (novelty statute) | Y | Y | Y (art units, classes) | P (follow-on literature: blocks, zero, invites) |

**Strongest objection to each.**
- **A.** No randomness anywhere. Busy files draw core developers, urgent fixes and more reviewers, so "watching" and "kind of arrival" are not separated by design, only by controls.
- **B.** Linking error is not random. Reworked patches that land under a new subject look "sent back", and they are most common in busy subsystems. This could manufacture the known negative churn effect.
- **C.** The novelty statute decides the sign for close arrivals. Applicants write around what was granted, so arrivals are not identical probes.

## Smallest decisive analysis on the best one (A, Gerrit)

**Data.** Take one existing published Gerrit replication dataset (for example the OpenStack part of Fan et al. 2018, or the Thongtanunam et al. 2018 set) rather than querying the live API.

**Arrivals.** Keep only changes by established authors: at least 50 earlier merged changes in that repository, and not a core reviewer of it. This holds "who arrives" roughly fixed. Exclude merge-conflict abandonments (rebase-failure messages) and changes opened during a declared feature freeze. Treat the freeze period separately as the known-answer check: feature changes should be sent back more there.

**Outcome.** Sent back = the first patch set receives a negative human code-review vote (mid-range share), with "change abandoned" as a second outcome.

**Store and the watching rival, per change.**
- Store s = number of merged changes touching the same files in trailing windows of 7, 30, 90 and 365 days. The separate windows let one forgetting rate be tested against long memory.
- Rival "watching" = number of all proposed changes, including abandoned ones, and review comments on the same files in the same windows.

**Model.** Logistic model with author fixed effects and repository-by-month fixed effects. Read off:
- the sign of the kept-store terms with activity held fixed: hardening if positive on the sent-back share, softening if negative;
- whether activity absorbs them (watching);
- whether the window weights fall off as one exponential (one lam) or with a heavy tail (long memory).

Compare with the published opposite signs, GitHub (+) and kernel (-). This needs no new data collection beyond one replication package and a few hundred lines of code. It cannot establish cause, because nothing is randomised; record C is the only one with random fates.

## Not checked

- Sent-back shares for established contributors in any code-review record. Not found; the revision-level negative-vote share is [MEMORY].
- Exact column lists of the query-service tables and the current dump table list for the question-and-answer site [MEMORY].
- The site-wide suggested-edit rejection share [MEMORY, 20% to 40%].
- Articles for Creation decline share; Schneider et al. 2014 not read.
- Galasso & Schankerman and Sampat & Williams beyond the abstracts. Williams 2013, Azoulay et al. 2019, Borjas & Doran 2012 and Hill & Stein (scooping in protein structures) not checked at all [MEMORY].
- The licence of Gerrit review metadata; whether OpenDev's API needs no account (believed open).
- Zhang et al. 2023 Table VII (prior studies' hotness signs) was not reached.
- Any study using random reviewer assignment in code review (none found).
- Patchwork state reliability for the kernel.
- OpenReview acceptance share and licence.
- ICU and diversion full texts.
