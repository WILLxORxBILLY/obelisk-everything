# Scout brief: a record where ordinary arrivals are often sent back (agent-written, 12 November 2026)

## The question being scouted
A general claim about boundaries is to be tested on real records. Things ARRIVE at a PLACE. Each
arrival is either TAKEN IN or SENT BACK. What is taken in changes the place, so that later it sends
back a different share of what arrives. The simplest version is a store s at each place with
ds/dt = k*(1 - r)*I - lam*s, where I is the arrival rate, r the share sent back, lam a forgetting
rate, and r = s ("hardening with forgetting"; this is Langmuir's 1918 adsorption law, where a
covered site reflects). The rivals that a real record must be able to tell apart:
  - softening: the share sent back FALLS as the store grows (then two resting states are possible);
  - watching: the share sent back follows recent ACTIVITY of any kind, not what was kept;
  - no dependence;
  - long memory: old kept work still matters (one forgetting rate does not fit all ages);
  - kind of arrival: the fate is decided by what arrives, not by the place.
The claim is meant to be general across systems. Nothing in it is about people. Records from
physics, chemistry, hydrology, ecology, microbiology and immunology count as much as human ones.

## Why a new record is needed
A pilot on an online encyclopedia's edit histories failed for a structural reason. How often an
edit was undone depended mostly on WHO made it (0.5% to 12%), and among the one kind of edit that
could be interpreted (established editors' small changes) only 3 of 833 were sent back. So:

## What the ideal record has (score every candidate against these eight)
1. IDENTICAL PROBES: arrivals of one known kind, ideally under an experimenter's control, so the
   place is the only thing that varies.
2. THE STORE VARIES FOR REASONS UNRELATED TO THE NEXT ARRIVAL: it is set by an experimenter, or the
   fate of earlier arrivals was as good as random (lottery, random reviewer, random assignment).
3. MID-RANGE: ordinary arrivals are sent back roughly 20% to 80% of the time.
4. NOT FIXED BY A RULE: no statute or hard capacity that makes kept work block later arrivals by
   definition. If there is one, say so plainly; such a record is a known-answer check, not a test.
5. BOTH SIDES MEASURED: what arrives, what is sent back and what is taken in are measured
   separately, so "arrives = sent back + taken in" can be checked.
6. TIME-RESOLVED with quiet spells, so forgetting can be seen.
7. MANY PLACES, or one place reset and re-run many times.
8. BOTH SIGNS OCCUR in that family of records, so the test can come out either way.

## What to deliver for each candidate record
- Mapping in plain words: what is a place, an arrival, taken in, sent back, the unit of work, the window.
- The sent-back share for ordinary arrivals, with the source.
- What others have ALREADY FOUND on "does the share sent back depend on what was taken in before":
  the sign, the size, whether forgetting was measured, whether watching/activity was ruled out,
  whether the fate was randomised. Quote numbers. Both signs if both exist.
- Size: how many places, arrivals, years. Access route, licence, cost, and how big a download or how
  many requests it would take. DO NOT DOWNLOAD ANY DATASET. Landing pages and documentation only.
- Score against the eight criteria, and the strongest objection to using it.
- For every factual claim, say how far you read: [FULL] whole paper, [PART] the pages carrying the
  result, [ABSTRACT], or [MEMORY] recollection not checked. Do not present [MEMORY] as fact.

## Tools and limits
- A paper-search API with a private key: run `python3 em/em.py papers <tag> <file-of-queries> 15`
  from the scratch root (one query per line; results print and are saved to raw/em_papers_<tag>.json).
  The key is read from a file by the script. NEVER print, copy or move the key. Up to 40 queries.
  It mainly indexes arXiv; for other literatures use your other search tools (paper search, web
  search, PubMed, OpenAlex and so on). Use every tool you have that helps.
- PRIVACY: every query and request to an outside service must be in generic scientific terms. No
  person's name, no project name, nothing about who is asking or why.
- No dataset downloads, no accounts, no spending, no installs. Reading papers, documentation and
  dataset landing pages is fine.
- Write only inside the scratch root given to you (your one notes file, plus query files under em/).
  Do not touch /Users/will/Developer/obelisk.
- Use they/them for any person. Plain English, short sentences, findings first.
