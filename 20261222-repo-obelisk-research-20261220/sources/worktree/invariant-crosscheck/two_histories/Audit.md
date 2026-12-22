## Evidence and scope

The full public dialogue was processed from the beginning of both local session files. The reader includes 128 recorded turns, 1,101 entries and 126,852 whitespace-delimited words, with 271 distinct editorial connections across threads. The synthesis is an editorial reading, and the dialogue is preserved verbatim as text. Opening a turn shows all its messages in order. Search works across the full text, including original markup. The selectors filter which turns qualify and leave the entire turn readable. The default order is by turn start time, so overlapping turns can be read independently.

| Session | Turns | Entries | Words | User | Answers | Progress | Cutoff in UTC |
|---|---|---|---|---|---|---|---|
| B | 65 | 543 | 69847 | 63 | 63 | 416 | 2026-12-18T18:06:41.276Z |
| P | 63 | 558 | 57005 | 63 | 59 | 431 | 2026-12-18T17:45:41.244Z |

B is BACKREACTION. P is this parent session. The cutoff for P is the request that commissioned this book. Later work on this answer falls outside the record. B was a live conversation during preparation and its 65th answer is included in full. Its cutoff is the last complete line read for this edition. Run boundaries can represent a resumed turn without another user message. There are five stopped runs, B50, B59, P52, P53 and P55. They have no manufactured answers. B51, B60 and P56 continue earlier work.

Counts include the B01 pasted referee decision, three questions and two updates sent through user-facing controls in P. Roles, dates and source line numbers accompany the messages. Original citations, URLs, selection wrappers and spacing remain in the raw text. Repeated event copies, injected workspace instructions, environment metadata, private reasoning, internal tool traffic and separate agent sessions are outside the public dialogue. The linked reports are sources, not transcribed dialogue. There is no claim of manually reading every word or rechecking every historical theorem.

### Provenance

The first joint edition supplied the first 110 turn notes, with the scope of B55 and the interruption at P55 made explicit here. This revision rereads both parent records from byte zero, adds later turns and connects them in both directions. The new chapters, synthesis proofs and interactive records example are specific to this edition. Crosslinks express comparisons, not proof dependencies.

[Turn ledger](turns.tsv) · [Entry hashes](messages.tsv) · [Source snapshots](sources.json) · [Historical file links](sources.tsv) · [First joint edition](../grand_synthesis/README.md)

The link ledger checks local file presence for recognized historical answer links. It does not certify their contents, and a missing historical link is not repaired by the transcript. The stored SHA-256 digests refer to UTF-8 message text or pinned byte spans as indicated. The ledger uses turn IDs alongside local line ranges. Only the public text is embedded in this book, which is private and works offline. The evidence links point to local files.

### Verification for this edition

The new files contain 31 theorem declarations, including the rational instantiation and auxiliary lemmas. Lean 4.36.0 ran with one job and warnings as errors. The [axiom register](kernel.tsv) records 67 checks including imported results, helper definitions and repeated checks. The whitelist is propext, Classical.choice and Quot.sound. No admitted results were used. The checks rely on prebuilt study and Obelisk imports, including [Samples](../last_difference/Samples.lean), [Shared](../last_difference/Shared.lean) and [Anchor](../../exchange-visibility/mutual-reference/Anchor.lean). The B64 source is a namespace-only adaptation to avoid a collision with the main library’s Overlap.back. The existing proof is credited to [the original module](../../exchange-visibility/coherence/Overlap.lean).

[Error thresholds](Protection.lean) · [Complete boundary classification](Residue.lean) · [Shift identity](Winding.lean) · [Actual producer](Service.lean) · [Unnamed collections](Unnamed.lean) · [Rational instance](Probe.lean) · [Probe log](probe.log) · [Transfer calculations](Transfer.lean) · [Transfer log](transfer.log)

The new joint results are direct mathematical compositions, checked in Lean. [Exact rational checks](examples.py) cover 54 active lines, 14,310 collision links at the boundary, 7,155 pair separations above it, 88 rings and 40 distinct transported actions. These checks illustrate the proofs independently. They are not a new native engine replay. The historical native experiments, machine audits and proof counts remain attributed to their own turns. [Results](examples.json)

[Graph enumeration](graph-check.json) covers every connected labeled simple graph of orders two through five. The abstract boundary argument assumes the stated cut criterion. The complete graph corollary is a written deduction with additional checks through order 40. The all-graph incidence proof and the Euler trail construction are written mathematics. The small cases have separate Lean and arithmetic checks. The interactive SVG projections and search were exercised in a JavaScript DOM stub. There was no browser screenshot test.

### Reproduction

From this folder, with the existing local Lean caches and original sessions still present, run the following. The transcript program checks the exact pinned prefixes. Adding refresh explicitly selects a later snapshot and may require new editorial entries. No Lake build is used.

    python3 -B transcripts.py
    ./verify.sh LoopStudy Protection Residue Winding Service Unnamed Transfer Probe
    python3 -B examples.py
    python3 -B transfer_graphs.py
    python3 -B compile_book.py
    node check_reader.cjs
