# Further recovery · 20 December 2026

[Search the expanded register](index.html) · [All 151 selections](Results.md) · [The 28-parent results](Return.md) · [The 273 blueprint statements](Blueprint.md) · [Initial search and prior art](Evidence.md)

I compared the initial register with other typeset documents, proofs in the frozen blueprint, subsequent cross-session volumes and working manuscripts. The 36 articles RX01–36 in the reading edition give my summaries and distinguish the kinds of evidence available. [Direct sources for these 36 entries](recovered.csv) are listed individually.

## What to read together

* **RX01–06** address quantum questions about what a joint observation can reveal and the cost of preserving a state for later use. RX02 constrains an orientation signal on two registers with identical marginal states. RX03 optimizes on fresh copies. RX04–05 change the problem to repeated use. The choice matters to the answer.
* **RX07–13** separate symmetry assumptions, the ability to pass a sign to an encounter and the condition for two complementary planes to arise. In RX09 two sets of 27 have only 18 labels in common. One process stops at 36 and the other reaches 63. RX10 explains exactly what return forces when a split quadratic space is already supplied.
* **RX14–21** concern the distinction between identifying a sign, producing an operator and reading the state of a system. [The combined proof note](Return.md) includes the sharp constants, counting arguments and the later third failure class. RX21 asks a different question about the number of input settings for an unknown transformation.
* **RX22–27** connect reversal to self-calibration, the amount of history needed to predict, and the degree required to detect order. In the shear example a signed read sees the swap at degree two. A globally nonnegative read first sees it at four.
* **RX28–32** distinguish saving an old state, predicting a receiver, and learning the installed law. The exact costs depend on whether feedback can use the current report and whether every run must share a command word.
* **RX33–36** separate the cardinality of a joint record from the cost of producing it. In RX34 two pairs of observations each have 48 joint outcomes but common-information costs of zero and four bits. In RX36 individually cheap constraints can together exhaust the entire core.

## New source collections

| Collection | Entries | Interpretation |
|---|---:|---|
| RX selections | 36 | 13 written arguments, eight mixed, eight with new checks, two recorded derivations, two with formal sources, two computer-assisted, one counterexample |
| [v7 blueprint](Blueprint.md) | 273 | All theorem, lemma, proposition and corollary environments across six chapters. Includes standard background. |
| Paper certificates | 52 | 15 main-theorem environments and 37 named certificates supplement the initial LaTeX extraction. Some restate results found elsewhere. |
| Clifford notes | 26 | Earlier proof statements on modes, curvature and contraction. X01 remains in force. |
| Eight conversation deductions | 431 | Result, dependency and correction notes in the [later reduction](../Reduction-01a28995/Deductions.tsv) |
| Five conversation deductions | 326 | Claim descriptions and original outcome labels in the [fourth synthesis](../grand-synthesis-1218-d/Turns.tsv) |
| Eight conversation comparisons | 129 | Selected research-bearing passages from the [exchange comparison](../Grand-Weave-01a28996/ledger.tsv) |
| Native study review | 92 | [Answer-by-answer coverage](../whole-3e80-obl/Map.md) showing what finite tests establish |
| Premise review | 31 | [Corrections to interpretation](../reground-29199/Read.md) by original answer |
| PDF passages | 872 | A bounded excerpt per matching page. Formula extraction can be inaccurate. Use the direct page link for the mathematical text. |

The second pass added **2,268 records**, bringing the subtotal to 8,946 entries, including 4,024 conversation excerpts. The [first document table](records.csv), [additional table](additional.csv) and [session table](session-statements.csv) partition that subtotal. The [historical recovery](Heritage.md) brings the [combined CSV](register.csv) to **10,225**. The [fourth table](heritage.csv) contains 1,279 earlier entries and review records. Its extraction requires the mounted Mini-Dump backup and the retained studies index. The merged reader only requires the retained CSVs. The first 151 entries of the combined CSV are the selections. Neither repeated representations nor source counts measure novelty.

The frozen [emergence chapter](file:///Users/will/Developer/obelisk-v7/blueprint/src/emergence.tex#L438) lacks a closing theorem marker before its section on operational sufficiency. I separated the local tomography and anticommutator statements at the existing section break in the index only. The parser keeps the original line numbers. A comparison with the opening markers in all six chapters checks for missing as well as misplaced statements.

## Scope of the additional checks

The [typeset survey](moretexts.py) found 197 distinct TeX files and 223 distinct PDFs after content deduplication in the specified additional roots. The [PDF pass](pdfindex.py) selected 103 files after exclusions for outside references, diagrams, duplicates of working material and other paths. It extracted useful text on 1,174 of 1,175 pages. The [page excerpts](pages.csv) come from 98 files. One of the remaining five was a template. Four had no keyword match and were checked separately for topic. These cover comparison and free fall, charge from comparison, the wave representation, and a curvature plot. See [PDF inventory](pdfs.csv) and [paths and file hashes](typeset.tsv). No assertion of full OCR or page-layout review is made.

The [source manifest](sources.csv) covers 1,119 existing cited paths. It records 1,010 file hashes and 109 historical line counts for live session streams. The lines field is a page count for indexed PDF sources and a presence marker of 1 for other companion PDFs. [Verification](verify.py) compares each register row with its source table, checks location bounds and compares indexed PDF hashes with the extraction pass. A passing path check cannot establish the truth of a statement.

[Incidence checks](parent-checks.txt) · [Population checks](population.txt) · [Loss checks](lost.txt) · [Earlier independent checks](independent.txt)

The independent checks cover the finite quantities stated in RX09 and RX14–20. They do not verify every intervening analytic implication or the attribution of priority. The three original independent checks remain in place. In particular the projection and entropy conclusions have different ranges. A prior tag, proof artifact or successful example by itself does not settle priority or publication readiness.

The original scanning limits still apply. The session excerpts were recovered algorithmically. The research trees contain outside articles and historical variants. The comparison included published background where explicitly discussed in [Evidence](Evidence.md) and the [priority comparison](Priority.md). The archive can change while it is being scanned. This is a research register for local use. Personal session paths and raw citations should be removed before sharing an individual paper.

To refresh the later local source collections from the retained tables, run `python3 -B extra.py`, then `python3 -B reader.py`, `python3 -B verify.py` and `node verify.cjs` here. `parent_check.py`, `population.py` and `lost_check.py` are independent standard-library checks. The latter two import the first one. No frozen build or fixture is required.
