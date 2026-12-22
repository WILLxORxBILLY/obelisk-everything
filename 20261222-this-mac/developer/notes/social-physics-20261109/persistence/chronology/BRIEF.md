# Chronology brief, persistence test (agent-written 2026-11-09)

Purpose: dated, sourced trigger chronologies for five US movements, 2016-01-01 to 2025-12-31, from which episodes are drawn by a fixed rule (read `../PREREGISTRATION.md`). Movements and file names: climate (`climate.csv`), labour (`labour.csv`), trans and LGBTQ rights (`lgbtq.csv`), anti-Asian hate (`anti_asian.csv`), women's rights other than abortion (`womens_rights.csv`).

**Blindness.** You must NOT open, list or search any data under `/Users/wrm/Developer/billy/notes/cone-model/*/ml_pipeline/` or `/Users/wrm/Developer/billy/notes/social-physics-20261109/persistence/` other than this folder and `../PREREGISTRATION.md`. Do not open the Crowd Counting Consortium files, Google Trends, or any protest-count series, and do not search the web for protest counts or search-interest charts. The events must not be chosen to fit the series.

**Format.** Exactly the format of the BLM chronology brief at `/Users/wrm/Developer/billy/notes/cone-model/dynamics-test/chronology/BRIEF.md` (read it) and of `/Users/wrm/Developer/billy/notes/cone-model/generalization/chronology/BRIEF.md` (read it; you may look at one of that folder's CSVs for format only). One CSV per movement with columns date, date_precision, type, event, actors, scope, status, sources, in_independent_chronologies.

**Types.**
- `trigger_attack_or_killing`: attacks and killings that targeted or concerned the movement's constituency (e.g. hate-crime shootings).
- `trigger_ruling_or_law`: court decisions, signed laws, executive orders, regulations, treaty actions.
- `trigger_enforcement_action`: official or employer actions against the constituency (bans being enforced, raids, mass firings, lockouts, union-busting actions, closures).
- `trigger_escalation`: escalations in the underlying condition that drew national coverage (for climate: major disasters attributed to climate and landmark scientific reports such as IPCC releases; for labour: contract expirations or strike deadlines set by the other side, major layoffs; for others: waves of attacks or legislation).
- `trigger_video_or_leak`: exposés, leaks, published allegations, videos (e.g. a major investigative report).
- `protest_wave`, `countermovement`, `other`: record them if you meet them, but they are not triggers.

**Status:** established (official text, court record, or two independent reliable outlets) / reported / alleged / disputed / refuted. **`in_independent_chronologies`:** for each row, yes/no for each independent chronology you checked for that movement (Wikipedia list or timeline pages for the movement, AP/Reuters timelines, Britannica, Pew, other standard timelines), in the form `Name=yes; Name=no`, so a script can count the yes entries.

**Rules.** Be complete for the major national triggers that drew national coverage, aiming for about 80 to 150 rows per large movement (climate, labour, LGBTQ) and whatever the record supports for the smaller two. Include events that cut every way. Never invent dates, URLs or numbers; never cite an outlet you did not open. Tools: web search and fetch; Perplexity at POST https://api.perplexity.ai/chat/completions with header "Authorization: Bearer $(cat ~/.keys/perplexity)" and model "sonar-pro" (never print the key; use it only inside curl to find sources, then open and cite them). Write only your own CSV and `<movement>-NOTES.md` files in this folder (notes: which chronologies you checked, what you could not verify, any judgment calls). Nothing committed, nothing installed, no datasets downloaded.
