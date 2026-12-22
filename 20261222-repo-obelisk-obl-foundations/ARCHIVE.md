# Archive and verification

[Reading guide](README.md) · [Editions](EDITIONS.md) · [Sessions](conversation/README.md) · [Coverage projections](coverage/README.md)

## What this snapshot preserves

- The [chronological index](conversation/timeline.tsv) records the main session and two forks found through the session parent records. Shared history appears once. A fork’s ordinal is its recorded boundary in the parent. Record numbers are local to the file. The implementation discussion also incorporated later exchanges by reading the main session. Its actual fork point is earlier than those references.
- The three threads contain the requests, quoted selections, corrections, four attached screenshots, progress updates and completed answers available at capture. The [cutoff ledger](SNAPSHOT.tsv) gives the last included message on each branch. The request to make this archive belongs to the archive fork. Later messages require a new snapshot.
- Formatting, annotation display and links were adapted for GitHub. Two citations in the main conversation refer to source material held only on the original computer. The historical reports retain their original local paths and assumptions. Use the root guide or the conversation pages for working repository links.
- The research directories preserve the reports, original readers, PDF sources, programs, checks, graph databases, findings from the three supporting research threads and their project deliverables. The [author register](sources/spec/ORDER.tsv) lists seven D items and 22 current F items. The two withdrawn items have their own archive path. The reference evaluator sources and selected dependencies are included beside the studies.
- This is a private research snapshot. Session identifiers, source paths and project provenance are present. External account histories, unrelated files, broad raw machine inventories, internal instructions, tool conversations, secrets, private reasoning and disposable render or build caches are excluded. The original per-study checksum lists remain unchanged. For thirteen broad indexes, [separate projections](coverage/README.md) retain structure or line digests. Their original hashes remain available for checking on the source machine.
- The original pinned binaries, full frozen repositories and local Lean caches remain external. The archive preserves the source pins and the results of the recorded runs. The presence of a script does not grant it access to the original host or make all of its inputs portable.

## Verify after cloning

Use Python 3.9 or newer with normal assertions enabled. The following checks read the snapshot and do not require the original computer.

~~~sh
python3 -B verify_archive.py
python3 -B verify_archive.py unified.read.flipmask
cd obl-unified
python3 -B verify_examples.py
python3 -B pilot.py
~~~

The [archive checker](verify_archive.py) verifies the new root checksum list, identifies the projected entries in historical lists, checks all six SQLite databases and resolves the conversation timeline. It checks the graph’s base digest, all 23 file versions and 29 register entries, distinct object count, dependency endpoints and review propagation. It can inspect any object ID. It does not reopen the original session logs or repeat Lean proofs.

The [original graph reader](obl-unified/inspect_graph.py) additionally binds message digests to the original local records. Those records were left on the host. Consult the [force instructions](obl-forced-29580/README.md) and [direction instructions](obl-direction-29580/README.md) for the exact original runtime requirements. Historical scripts can regenerate files or inspect local sources. Read their prerequisites before use and work in a separate copy.

## Read without executing anything

GitHub previews Markdown and PDFs. Download the PDF for interactive navigation if the preview omits internal links. Original HTML applications are preserved as source. For an offline reader, open the cloned [implementation edition](obl-implementation-edition/index.html) or [complete edition](obl-complete-edition/index.html) in a browser with its sibling assets in place. No hosted service is required for these readers.
