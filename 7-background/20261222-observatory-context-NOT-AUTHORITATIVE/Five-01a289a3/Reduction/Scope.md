# Sources and verification

At 19:24:02 UTC on 18 December 2026 the six public transcripts contained 274 user entries, 270 distinct run identifiers and 2,308 messages including progress. The two final responses still in flight at the first capture were folded into this version. One dedicated Sol 6.2 medium reader per session worked in batches, followed by three integration readers at the same setting and an editorial pass. The two session readers also checked the concluding material added during integration.

| Session | Entries | Messages | Reduction | Previous full derivation |
|---|---:|---:|---|---|
| [Otherness](data/O.txt) |70|559|[O](read/O.md)|[O001–064](../Derivations/volumes/O.md)|
| [CLOCK](data/C.txt) |42|446|[C](read/C.md)|[C001–039](../Derivations/volumes/C.md)|
| [Joint records](data/J.txt) |66|472|[J](read/J.md)|[J001–066](../Derivations/volumes/J.md)|
| [ONE BIT](data/B.txt) |16|149|[B](read/B.md)|[B001–016](../Derivations/volumes/B.md)|
| [Prior art](data/P.txt) |41|276|[P](read/P.md)|[P001–041](../Derivations/volumes/P.md)|
| [COPY](data/X.txt) |39|406|[X](read/X.md)|[X001–039](../Derivations/volumes/X.md)|

The [manifest](data/manifest.json) records source IDs, prefix hashes and run status. [Extraction](capture.py) checks continuity with the previous edition. Counts refer to completed public message objects, including messages on interrupted runs. Context injections, attachments beyond their text, hidden steps, tool traffic and independent agent histories are outside this count. The [previous library](../Derivations/Book.html) preserves the long proofs, models and prior readings. Its historical intervals and unresolved questions have their own dates.

## What was executed

[Turn table](Turns.tsv) · [Program](atlas.py) · [Output](ledger.txt) · [Receipts](receipts/)

For each entry the observation is a declared topic mask and a correction flag for X038. A step advances one entry within its session, holding at its end. Group equal observations, then refine by the successor class until stable. The actual pinned native executable receives the finite transition problem. Its returned actions are applied back to the state IDs and compared with independent refinement. Each entry also gets a binary membership problem within its current class, with the distinguishing-depth refinement offered as a probe. Repeating with the expected digest checks reproducibility.

There were 105 present signatures, reaching 274 distinct continuations at depth eight. These are results about the declared labels and sequence boundaries. A change to the labeling changes the count. They do not certify mathematical novelty or prevent combining equivalent arguments across entries. The topical judgments are editorial.

The [network program](test.py) checks exact field ranks, schedules, complete graphs and every deletion of up to two meetings in the four-site example. The native executable checks all 22 deletion cases against direct enumeration. [Patch checks](patch.py) enumerate the counterexample and compute ranks modulo 1009 for all 28 choices $2\le p\le n\le8$. A matching modular lower bound and the analytic upper bound certify those real ranks. [Patch output](patch.txt) gives size, order, rank and nullity, then subset mask, two losses and common cut value.

[Repository screening](survey.tsv) covered 5,168 Lean files under v7, 913 under v6 and eight across the two local core trees. The [script](survey.py) excludes hidden directories, Guardrails and symlink files. It hashes files and searches declaration names, including copies and possible matches in comments. Selected proofs, manuscripts and countermodels were read directly. This was neither an exhaustive review of all repository contents nor a new Lean verification. No builds or writes to frozen sources were performed.
