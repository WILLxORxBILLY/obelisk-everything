# Reading record and verification

This directory is private working material. [Reader](Reader.html) embeds conversation text, attachments and local paths. [Index](index.json) retains two alternative title matches beyond the 23 selected sidebar entries. They are outside the dedicated reading. [Extraction](extract.py) applies the recorded exclusive ordinal at each fork, follows the five inherited prefixes, includes continuation files and removes repeated message identifiers. [Source evidence](ordered.json) records message keys, paths, line numbers, timestamps and file digests. [Counts](counts) is per session. [Final comparison](check.py) found the ordered text unchanged at the close of the reading. The latest message in that subset is 18 December 2026 at 18:12:25 UTC.

## What received a dedicated reading

One GPT-6.2 Sol medium reader per selected session received its entire ordered public text, from the start, in batches of up to three concurrent readers. The [assignment](brief) required sequential reading and comparison with the preceding pass. Each reader delivered a numbered ledger and a synthesis note. A second wave of three GPT-6.2 Sol medium reviewers read all 23 notes and checked [algebra](Algebra.md), [access](Access.md) and [physics](Physics.md). The final composition and the classification, memory and panel calculations are in this folder. Historical prompts and work orders were treated as evidence.

The 1,065 numbered appearances have 999 distinct turn identifiers. The 7,773 distinct public text messages include 1,008 user, 5,787 progress and 978 other assistant messages. [Compilation](compile.py) checks every turn identifier and ordered message list against the preceding extraction. These checks verify coverage of the coded turns. Sequential reading is based on reader reports. No claim of independent word-by-word review of every underlying tool call, private reasoning, or every file linked from the sessions is intended.

[Attachment extraction](extras.py) and [assembly](attach.py) resolved 48 explicit path mentions in 32 user messages. The reader includes 22 pasted texts totaling 296,511 characters, one README, six images including a missing temporary screenshot recovered from the transcript, seven ZIP member indexes and twelve directory references. File hashes refer to locally available bytes. Attachment contents received uneven review. They were linked separately from the initial text-only reading, with some readers also checking the original pastes. Archive indexes do not imply that every member was read.

## What Obelisk actually checked

[Ledger](ledger.tsv) · [Full witness data](ledger.json) · [Counts](compile.log) · [Native wrapper](native.py) · [Receipts](receipts/)

The earlier question and assumption tags form the retained record. The third reading asks whether that record also determines the kind of claim. Each new appearance is compared with the different statuses previously seen for that record. Repeated source turns are compared but only their first coding enters pooled history. The input to finite is one representative per option, with three probes returning the bits of the option index. The minimum extra bits must equal the ceiling of log₂ of the option count. Every result is checked against this formula. This is a retrospective coding exercise. The proof of a claim is in its argument or source, never in its tag.

Of 999 first appearances, 537 were coded conditional, 201 refutation, 187 derivation, 56 procedural and 18 open. Of 76 distinct question–assumption pairs, only 11 carry a single status in pooled history. Four have all five statuses. Of 66 repeated identifiers, 16 have different status annotations. Preserve the individual readings when checking disagreements. Inherited turns can be understood differently in later contexts.

The pinned standalone binary was invoked on 1,065 finite steps in 45 batches and 32 SAT steps in 16 batches. Each request ran again with its expected digest. The SAT clauses test reassociation independently of the C++ enumeration. No Lean build was run. The mathematical proofs use finite calculations where stated. These checks are not new Lean certificates. Neither a circuit experiment nor a physical measurement was performed.

## Wider work and live material

[Session scan](wide.py) · [Refresh](refresh.py) · [File records](allfiles.jsonl) · [Turn fingerprints](allwide.jsonl) · [Study scan](works.py) · [Changes](delta.jsonl) · [Scope counts](current.log)

The refreshed local scan covered 1,133 rollout files including 330 compressed and 34 archived, with 6,018 task records, 5,101 distinct nonempty turn identifiers and 31 partial records. The latest indexed task start was 19:32:45 UTC on 18 December. Task records include continuations and agents including this work. File count is not unique session count. The scan hashes bytes and screens public text for a fixed vocabulary. It is a time-bounded screen with selective follow-up. Concurrent sessions can continue to change.

The repository scan covered 311,407 file paths with 34,303 distinct digests and 1,864 paths new or changed against the earlier scan. It covered local obelisk* trees under Developer, on the selected text extensions in works.py, excluding symlinks, files above two million bytes and listed dependency, build and study directories. This is a file inventory with topic masks. I followed selected arguments into their actual studies, including additional ongoing studies written after the file scan. No claim of exhaustive proof verification across these trees follows. Source snapshots and reader annotations should remain separate from future regenerated scans.

## Reproduction in this folder

Use Python 3.12 for the scripts, Node for the lightweight DOM checks and a C++ compiler for the direct census. Run the following on the saved inputs. Regenerating the ledger requires the pinned local binary and the preceding study folder.

    clang++ -O3 line.cpp -o line && ./line > solutions
    python3.12 census.py && python3.12 decision.py
    python3.12 growth.py && python3.12 partial.py
    python3.12 parents.py && python3.12 packing.py && python3.12 verify_panel.py
    python3.12 compile.py && python3.12 reader.py && python3.12 lab.py
    node test.cjs && node lab.cjs

The DOM checks exercise all 1,065 reader entries, all 24 cells and the example buttons. They do not inspect browser rendering. The optional check.py compares live transcripts and can report changes after this snapshot.
