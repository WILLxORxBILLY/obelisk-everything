# Second reading and verification

This pass returned to the 23 source threads in the order of the screenshot, using the previously resolved sidebar identities. The two additional name candidates in [index.json](index.json) are excluded. [extract.py](extract.py) starts at the first local transcript record, joins continuation files, follows the five fork prefixes to their recorded ordinal cuts, and deduplicates repeated message IDs. The latest public message in this snapshot is 18 December 2026 at 18:12:25 UTC. [Ordered evidence](ordered.json) includes source paths, ordinal keys, original line numbers and timestamps. [Counts](counts) gives turn, message and character totals by session.

A dedicated GPT-6.2 Sol medium reader covered each session. Three interrupted jobs were restarted. S15 initially sampled later turns and then completed the missing full read on a follow-up. All 23 final reports indicate coverage of the full supplied text. The [reader](Reader.html) contains 1,008 user messages, 5,787 progress messages and 978 answer messages. Coverage means the recorded public text. It excludes encrypted reasoning, raw tool traces and the contents of external attachments or media unless transcribed. Reading claims are reader reports. A separate check verifies that every message belongs to a coded turn. Three additional Sol medium reviewers considered the combined results.

## What the native pass did

Every session reader assigned a question, a principal extra assumption and a short substantive change to every turn, including continuations. [Brief and coding key](brief) · [All turn annotations](ledger.tsv) · [Full coded results](ledger.json). The first pass's vocabulary screen is not used to infer mathematical equivalence.

[compile.py](compile.py) takes the question as record and the assumption as target. Before each turn it looks up the earlier distinct assumptions for that question and adds the incoming case. Obelisk finite checks for collisions and computes a minimum repair among four binary probes encoding local tag indices. Exact tag cost is zero for a singleton and otherwise the ceiling of log₂ of the number of possibilities, independently checked at every step. Earlier representatives and the native collision indices are in the JSON. The probes are constructed after seeing the tags. They measure description cost only. They are neither predictive tests nor empirical evidence for a physical law.

There are 1,065 appearances and 999 distinct source turn identifiers. The first coding of each source turn supplies the pooled count. Inherited appearances retain their own annotations. Of the 66 repeated turn IDs, 38 have differing question or assumption labels. That disagreement is a reason to preserve the witnesses. The 76 distinct pairs are an index into the work. The actual reductions use equations, proofs and countermodels. [Output](compile.log)

The separate mathematical runs use the original pinned standalone Obelisk launcher and [receipt wrapper](native.py). Each request is evaluated again against its expected digest. There are 45 batches of turn cases, 32 cut tests, one SAT check, one comparison-rank batch, one finite four-probe repair and one quantum batch. [Receipts](receipts/). The rank proof for the extension lemma uses exact Python binary elimination, distinct from the native test on the reconstructed form. [patch.py](patch.py) builds independent rows and [verify.py](verify.py) checks their span using the opposite pivot order. [Results](verification.log). [local.py](local.py) tests all 4,096 single-triangle tables with order reversal and independently asks native SAT about the repeated-outer-letter equations. Eight survive. The group counts and circuit interpretations are mathematical deductions with finite checks, not new Lean certificates.

Run python3 patch.py, python3 verify.py, python3 local.py, python3 cuts.py, python3 compile.py, python3 reader.py, python3 audit.py and node test.cjs from this study directory. The last command uses a minimal DOM simulation. The frozen repositories were read only. No builds were run. The prior [archive screen](../weave-01a28a52/Coverage.md) remains background evidence. This second pass concentrates its full readings on the 23 named sessions and directly checks relevant repository sources. It does not claim a second exhaustive manual reading of every unrelated archive thread or a replay of historical proof suites.

## Reading notes and individual ledgers

[S01 · PORTS](S01.md) · [turns](S01.tsv) · [source](S01.txt)

[S02 · PAULI](S02.md) · [turns](S02.tsv) · [source](S02.txt)

[S03 · REVERSIBILITY](S03.md) · [turns](S03.tsv) · [source](S03.txt)

[S04 · governor (2)](S04.md) · [turns](S04.tsv) · [source](S04.txt)

[S05 · HISTORY (2)](S05.md) · [turns](S05.tsv) · [source](S05.txt)

[S06 · Find irreducible proof axioms](S06.md) · [turns](S06.tsv) · [source](S06.txt)

[S07 · QUANTUM MECH](S07.md) · [turns](S07.tsv) · [source](S07.txt)

[S08 · Review Obelisk v6 repository](S08.md) · [turns](S08.tsv) · [source](S08.txt)

[S09 · Compare wave function formulations](S09.md) · [turns](S09.tsv) · [source](S09.txt)

[S10 · DISTINCTION](S10.md) · [turns](S10.tsv) · [source](S10.txt)

[S11 · Survey frontier geometry with Obelisk](S11.md) · [turns](S11.tsv) · [source](S11.txt)

[S12 · COPY](S12.md) · [turns](S12.tsv) · [source](S12.txt)

[S13 · PARTICIPATION](S13.md) · [turns](S13.tsv) · [source](S13.txt)

[S14 · Find the fewest types needed (2)](S14.md) · [turns](S14.tsv) · [source](S14.txt)

[S15 · Prove sharp joint-record memory law](S15.md) · [turns](S15.tsv) · [source](S15.txt)

[S16 · HISTORY](S16.md) · [turns](S16.tsv) · [source](S16.txt)

[S17 · Prove sharp joint-record memory law (2)](S17.md) · [turns](S17.tsv) · [source](S17.txt)

[S18 · Map consciousness ontology](S18.md) · [turns](S18.tsv) · [source](S18.txt)

[S19 · Compare wave function formulations (2)](S19.md) · [turns](S19.tsv) · [source](S19.txt)

[S20 · Identify foundational obelisk theorems](S20.md) · [turns](S20.tsv) · [source](S20.txt)

[S21 · Write A Theorem](S21.md) · [turns](S21.tsv) · [source](S21.txt)

[S22 · Compare Obelisk Proofs to Prior Art](S22.md) · [turns](S22.tsv) · [source](S22.txt)

[S23 · ONE BIT](S23.md) · [turns](S23.tsv) · [source](S23.txt)
