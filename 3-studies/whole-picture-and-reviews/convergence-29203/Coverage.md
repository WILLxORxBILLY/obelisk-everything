# Coverage and verification

**Snapshot at 2026-12-20 07:16:04.696 UTC, 01:16:04 Chicago.** The 15 pinned Obelisk conversations included six active and nine idle at selection. These matched the recent unarchived primary editor and CLI threads checked at selection. I included all 15 and the inherited part of one older parent. This is the meaning of “live” in this edition. It excludes agent-internal branches, other users and conversations that were neither pinned nor selected.

**4,329 recorded messages across 21 physical segments.** 551 user-role entries, including injected setup and annotations, plus 3,778 assistant messages, including progress. There are 5,720,930 characters of body text and 5,810,574 with segment, line and role markers. This measures the visible dialogue, including interrupted exchanges and corrections, from the start of each selected branch through the request. It does not count tool payloads, hidden reasoning, separate linked files or the contents of 18 image occurrences. The notebook interpretation also uses the image supplied in this conversation.

Seven GPT-6.2-Sol readers at medium effort worked in waves of at most three. This was a distributed read. The [assignment](instructions) required consecutive full text. I compared every marked text range against the actual tool outputs saved in the seven reader sessions. The [receipt](receipt.json) has zero missing ranges in each of the sixteen source streams. It verifies delivery of the text. It cannot certify perfect comprehension. I integrated the seven reports and inspected selected original passages, artifacts and proofs directly.

## Locate a passage

A reference such as 01a2915b, 0:1210 identifies the short session, segment zero and original physical line 1210. The reader can search for 0:1210 with that thread selected. The table records local message counts. Open the listed parent for the inherited prefix, with the exclusive ordinal shown. This avoids counting 675 copies of parent messages on the six fork edges. Five transitions between physical segments had overlapping ordinal ranges. Segment and source line preserve both sides. A resumed file can be compressed. The [manifest](manifest.json) gives the physical paths.

|Session|User|Assistant|Body characters|Parent before ordinal|Reader|
|---|---:|---:|---:|---|---|
|[PLAN · 01a29203](#thread-01a29203)|7|23|89,314|01a29078 < 6065|[history](history.md)|
|[RECOVERY AND SYSTEMATIZE · 01a29078](#thread-01a29078)|51|155|374,002|—|[history](history.md)|
|[P VS NP · 01a29159](#thread-01a29159)|13|49|161,480|01a29078 < 6065|[history](history.md)|
|[ENT ORTH (fork) · 01a29199](#thread-01a29199)|10|44|144,335|01a29078 < 6065|[history](history.md)|
|[BIRCH AND SWINNERTON-DYER · 01a2913b](#thread-01a2913b)|9|66|137,893|01a290db < 3292|[contact](contact.md)|
|[DISTINCTIONS · 01a290db](#thread-01a290db)|15|107|199,159|—|[contact](contact.md)|
|[FUSION BOUNDARY · 01a2915b](#thread-01a2915b)|5|43|52,891|01a290db < 3465|[contact](contact.md)|
|[CURVATURE LIGHT MEMORY · 01a2826c](#thread-01a2826c)|81|727|761,193|—|[curvature](curvature.md)|
|[rulio · 01a285a9](#thread-01a285a9)|50|309|1,157,248|01a28228 < 1606|[rulio](rulio.md)|
|[MONOIDAL · 01a28349](#thread-01a28349)|41|284|308,180|—|[quantum](quantum.md)|
|[BOUNDARIES · 01a266e7](#thread-01a266e7)|86|554|963,116|—|[boundary](boundary.md)|
|[MODES · 01a283f2](#thread-01a283f2)|44|399|334,740|—|[quantum](quantum.md)|
|[ASYMPTOTE · 01a2834e](#thread-01a2834e)|38|274|284,576|—|[quantum](quantum.md)|
|[PHASE · 01a26738](#thread-01a26738)|65|413|513,581|—|[phase](phase.md)|
|[REPAIR · 01a28369](#thread-01a28369)|26|287|192,818|—|[phase](phase.md)|
|[rulio prefix · 01a28228](#thread-01a28228)|10|44|46,404|—|[contact](contact.md)|

The [extractor](audit.py) reread source JSONL, including compressed segments, and checked the earlier parallel extraction as an exact prefix. It added three entries before this cutoff. [Line hashes](lines.tsv) · [Slice renderer](read.py) · [Delivery audit](receipt.py). The [later index](later.json) records 42 additional entries on other selected branches through 07:27 UTC exclusive. The source comparisons also use selected later work including the 07:30 PHASE proof. None of those additions extend the exhaustive dialogue cutoff. There is no scheduler.

## Repetition across projects

|Root|Source and document paths|Lean paths|
|---|---:|---:|
|open-probs|818|217|
|ArkenOS|52,200|17,848|
|obelisk-v6-wt|65,534|28,459|
|obelisk-v7|13,913|6,101|
|obelisk-v8|928|1|
|portfolio-board|6|0|
|obelisk-v7-wt|188,302|85,408|
|obelisk-v6|2,164|1,644|
|obelisk-frontier|2,696|758|

[Selection rules](roots.py) include nonblank source and document files up to 2,000,000 bytes with the ten listed extensions. They exclude symlinks and specified caches, vendor, vault, version-control and build directories. The scan reported no read errors. The trees were changing during the walk.

326,561 selected paths yielded 32,610 byte groups, of which 24,904 cross roots. The 140,436 Lean paths yielded 7,807 byte groups, of which 7,042 cross roots. One Recovery.lean group has 288 paths. The [group table](copies.tsv) records one representative per cross-root group. The [declaration index](decl.tsv) is a lexical search aid. Neither names nor path totals count independent proofs. The [external comparisons](Sources.md) are targeted reads. No claim of every external session or source file read in full.

## What was executed

[check.py](check.py) produced 30 finite requests to the original frozen Obelisk binary. Each was repeated with the returned digest as an expected value. All 30 receipts were identical across two complete runs. Python independently enumerated conflicts and all minimum supplements in each supplied menu. Three tests intentionally have no sufficient supplement. Exact rational elimination checks the later plane experiment. [Run log](check.log) · [Binary hash and case summaries](core/index.json) · [All requests and witnesses](#checks).

The signed-word checks start with the concurrent representative list and some of its columns. They recompute the panel bits. The 60 splitting pairs are inherited data. The triple and receiver calculations reconstruct their populations. These tests check finite implications. No Lean build, physical trial, deployment or remote publication was performed. Private text stays in this local directory. Source links depend on the original local files.
