# What is included and what has been checked

## Scope of this edition

The six sessions were captured from their first available public entries through 18 December 2026, 19:28:57 UTC. The [source manifest](data/manifest.json) identifies their original IDs, source prefixes, hashes and task statuses. [Capture code](capture.py) checks continuation with the previous edition. [Independent replay](verify.py) traverses 116,125 event-log lines and checks that the public message objects in the snapshot agree with the retained source prefixes. The six dedicated session readers and three subsequent integration readers used Sol 6.2 medium. Their full-transcript reads are reported by those readers. The mechanical comparisons check retained text and order.

| Source | User entries | Public messages | Distinct run IDs | Expanded chapter |
|---|---:|---:|---:|---|
| [Joint records](data/J.txt) |66|472|65|[J](chapters/J.md)|
| [Otherness](data/O.txt) |70|559|65|[O](chapters/O.md)|
| [CLOCK](data/C.txt) |42|446|43|[C](chapters/C.md)|
| [ONE BIT](data/B.txt) |16|149|18|[B](chapters/B.md)|
| [Prior art](data/P.txt) |41|276|40|[P](chapters/P.md)|
| [COPY](data/X.txt) |39|406|39|[X](chapters/X.md)|

There are 274 user entries, 1,774 progress messages and 260 answer-classified messages. User entries can share a run or be followed by a resumed answer. Entries J007, J010, J014, O001–O007, O011, C003, C025, P034 and X022 have no separate answer-classified message in their group. Their text and any progress are preserved. C002 has two answer-classified messages. Original user steering, selections and requests are historical material. Hidden reasoning, all tool traffic, images beyond their text placeholders, injected context and delegated session histories are not included as conversation turns. The [passage check](audit.py) reconstructs the text of all answer objects from the heading intervals, disregarding exterior whitespace. [Passage offsets](Passages.tsv) use Unicode code points.

## Which proof applies?

The main chapters and six restored volumes give the present synthesis. The preceding volumes preserve earlier intermediate questions and estimates. An earlier open question can have a subsequent solution. A historical positive claim can also have a later counterexample. In particular consult O049–O060 for the correction to the sparse-edit extremum, X024 and X038 for withdrawn generalizations, C040–C042 for phase access and the equality of the enlarged menus, and the [quantum update](../Reduction/join/Quantum.md) for the stronger unrestricted upper bound. Original manuscripts and transcripts preserve their own wording. The typeset historical Otherness volume includes [notation repairs](repair.py) to damaged delimiters and mathematical commands.

The [artifact ledger](Artifacts.tsv) lists 1,896 local paths from transcript links. It records five line suffixes, three same-name vector alternatives to missing raster files and three possible relocations under scratch or exploration directories. They are labeled alternatives. The earlier collected Otherness ZIP and the referenced v7 record-optimum README were unavailable at their linked paths. The [model index](Models.tsv) lists 149 HTML pages and 16 GLB files. The reader's expanded model directory also includes 140 PNGs, 25 SVGs and 11 PDFs. Some are reports or different views of the same model.

The proof library indexes 1,938 content identifiers, 745 with direct transcript references. The remaining items are companions from the same study directories. A companion can provide a control, an earlier version or an unrelated lemma from that folder. Folder adjacency does not establish that a theorem was used. There are 1,300 Lean sources, 622 Markdown files, seven TeX files and nine PDF identifiers. The [declaration index](Declarations.tsv) is a textual extraction, including definitions and repeated names. Its 16,939 theorem declarations are not a count of independent discoveries. [Manuscript headings](Sections.tsv) and [analytical sections](Derivations.tsv) are separate indexes. No new Lean builds were run. Written deductions, archived machine proofs and current finite checks have different verification status.

## What was run

* [Native turn computation](atlas.py) uses the declared topic memberships and X038 correction flag. Advance one entry in the same session, holding at its end. The 105 present signatures refine to 274 continuation classes by eight advances. This checks the behavior of the annotations. It does not prove that 274 distinct mathematical theories are present. [Per-entry probes and receipts](Turns.tsv)
* [Support check](support.py) verifies the two signs of the 384-origin trade and all attained subset moments through order eight, enumerates the exact three- and five-role cut ranks, checks the parity laws under every permitted union at the critical depths and tests single-edge substitutions in cliques through nine roles. The 1,024-row native test was split along one already visible edge into two 512-row fibres to stay within the executable's array limit. [Computed values](support.log)
* [Common realization](joint.py) checks the original-coordinate bijection and all four native quotients, the reversible demand recurrence through seventeen steps and exact binomial decision scores. [Computed values](joint.log)
* [Replay log](verify.log) checks ten current native requests against their recorded results and the retained proof file hashes. [Reader tests](reader.log), [equation checks](math.log) and [model checks](lab.log) check local links, chapter formulas and arithmetic. The two calculations have 34,425 and 375 tested parameter settings respectively. Browser routing was tested with a simulated document. The formula count excludes unedited historical transcripts and underlying manuscripts, which retain a raw view for unsupported notation. The historical viewers were not individually executed.

The book uses the adjacent local math and Markdown libraries. Keep it with the surrounding study directories. It includes private session material and absolute paths. No files were published externally.
