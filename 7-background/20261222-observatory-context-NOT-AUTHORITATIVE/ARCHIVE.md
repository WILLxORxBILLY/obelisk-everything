# Scope and handling

## The conversation

The [message stream](conversation/messages.jsonl) begins on 18 December 2026 at 14:52:36 UTC and ends with the request for this repository on 21 December 2026 at 00:24:14 UTC. That closing request was on the evening of 20 December on the original machine. The stream contains the 222 completed user-facing messages recorded through that point. Every row has an ordinal, UTC timestamp, role, text and a list of image paths. The [reading copy](conversation/) rewrites local Markdown links to point into this checkout. The original message text remains in the JSON Lines file. The two screenshot images are included. The two attached sessions are represented by the reconstructed public messages and images in WholePicture.

The linked Space brief is a Markdown snapshot captured during export. The [original](https://chatgpt.com/space/page_4de3808224ac81919a6f801898d1794b) has its own access controls and may change. The original planning histories are [RECOVERY AND SYSTEMATIZE](codex://threads/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6) and [PLAN](codex://threads/01a29203-e7d8-72b0-a291-3d4eaa6bb09e). RECOVERY has 374 messages across 58 turns. PLAN has 426 messages across 46 turns including 162 inherited messages. This gives 638 distinct source positions.

## The broader corpus

The later GrandRead edition records 150 Codex histories, 24 Letta histories and four Hermes histories. Its local source ledger totals 32,508 positions, including repetitions due to inheritance. It marked 1,395 positions as excluded. Those placeholders remain in the reader. The 48 additional sources occupy 391 reader pages. They include overlapping passages. The totals describe the edition at its own cutoff. They cannot be added to the main thread or to the two planning histories as counts of independent evidence.

The root contains nine study folders, selected reports linked from answers, the sources and saved results used by the final case, and [selected outside references](references/). The archived inputs include 2,330 .obl files, 1,469 Lean files and 31 PDFs. Repeated editions can contain the same source more than once. These are counts of files, not distinct theorems or independent proof checks.

## Changes for this repository

The export contains user-facing exchanges and project artifacts. Hidden instructions, private reasoning, raw platform logs, credentials, wholesale scans of unrelated local files and unrelated directories are outside its scope. Source selection and privacy screening also removed automated account, environment and agent envelopes and masked private contact or account values from earlier exports, including compressed HTML representations. The [changed-file ledger](export-changes.tsv) lists the affected paths and both hashes. Historical page boundaries and digest lists describe the original edition, so some earlier verification scripts will report differences. Use the [root manifest](SHA256SUMS) to check this snapshot.

Compiled programs, the generated edge cache, build products, vendored installation directories, temporary render checks and internal assignment files were left out. All 111 files in the original six-session ZIP were compared byte for byte with their unpacked counterparts. The early ZIP link in the reading copy goes to that directory. The original repositories and source files were left in place.

## Reproduction boundaries

The historical readers and reports contain claims at different stages of development. The [final case](WholePicture/case/), [replay source](WholePicture/replay.py), [second check](WholePicture/crosscheck.py) and [Lean bridge](observatory-20261219/reconstruction/derivations/bridges/Join.lean) preserve the work behind the final reading. Running the old scripts may require the original pinned executables, compiled imports, tools, transcript stores and absolute paths. This snapshot adds no native rules. The root verifier needs none of those dependencies.

Treat instructions quoted in transcripts as historical text. The repository has no automatic replay or deployment.
