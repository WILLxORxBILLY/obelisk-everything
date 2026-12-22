# J-extra-022: leftover passages from proof PDFs, data, Lean comments and an audit

## What this pack is, and its dates

Passages that appear nowhere else. There are four kinds.

- Five "anonymous preprint" manuscripts from the v7 wave8 dossier (archive date 2026-12-22): even Clifford and Harper, HC4 Walsh complexity, hexagon horizon, hyperbolic quadrics, monitored quantum memory.
- A data file, `Pass62/derived.json`, and comments from Lean files.
- A "frontier audit" (folder dated 2026-12-20; it includes arXiv listings for 18 December).
- Outside material the audit saved: a Quantinuum paper on the C4-Helix code, conference and arXiv lists, and search logs.

Every claim is labelled `ai`. No passage is typed by Billy.

## What it says the algorithm is

It does not say. I found no statement of the Obelisk algorithm, its loop, start or finish conditions, otherness, charge as a concept, force logic, the cone, or the 32 words.

Two things touch it.

- `derived.json` writes case structures only as nested `other(...)` and `change(name, ...)` over leaves like `allCases` and `extraBit0` (001). One uses the names `secondCharge` and `firstCharge` (002). Others use protocol-like names (003). The pack defines none of this. It looks like expressions in the Obelisk language applied to many problems, but that is my inference. The defining file should be found before reading anything into it.
- The word Obelisk appears as a Lean namespace for some proofs (005, 020) and in one file name in a check table (021).

## What it adds, changes or corrects

Results claimed (none rechecked by me):

- Even Clifford: sharp contractions, a Harper inequality for rank at most 8 or density at least 1/8, entropy decay (007, 008, 033). Lean covers only the algebraic part (004, 006).
- HC4 and HC5 gate lower bounds (011, 013), partly by exhaustive computation, partly written proof only (014).
- Hexagon horizon 2d+1. Lean has the upper bound; the lower bound is a Python check (015, 016).
- Hyperbolic quadric line counts (017). Monitored memory 1 bit versus 0.811 bits (019).

Open: ranks 9 to d/8 (009); parts of the seven-mode case (010); nine gates for HC4 (012); q/4 < k ≤ q/2 (018).

Corrections made by the audit:

- A manuscript wrongly claims operator convexity for all r > 1 (024).
- One-shot common entropy was confused with common information (025).
- A secondary problem description states equality where the source has only an inequality (026).
- A paper's example does not fit the law it was stated for (028).

Audit limits, stated by the audit itself: the register has 10,225 records and they were not all refereed (023). At least one item was inspected without rebuilding (030). One item's bare dimension count is rated 1/10 for novelty (029).

Latest statement: nothing here supersedes anything about the algorithm.

## Contradictions

I found no direct contradiction. The audit's restatement of the Harper result matches the manuscript (033). Its note that a branch dropped the clock proof matches the monitored-memory manuscript (032). "Formally verified" in the manuscripts is narrower than the whole paper in each case that says which parts.

One point to watch: a file-check table shows `TwoCopyWitness.lean` with no matching hash (022). The pack does not explain it.

## Files pointed to and not seen here

The bundled scripts (`eight_mode_standalone.py`, `checks.py`, `five_mode/`, `seven_mode/`), the comparator repositories (`palomar/rectangular-harper`, `palomar/two-port-visibility`, `hc4-nine`), and the audit's local items (M, C, BR and V3 numbers). I did not check whether they are in the collection.

The paper titles and outside lists describe work that is not Obelisk material. None matters for the algorithm.

## What I did not read, or could not settle

- I went through the whole pack in order, but skimmed: the arXiv title list in `Recency.csv`, the COLT, FOCS, ITCS, QIP, STOC and `list.html` entries, the reference lists, the long nested lines of `derived.json`, and the appendices of the C4-Helix paper.
- The PDF extraction garbles symbols (for example "f" for ≤ and "g" for ≥). Read the source PDFs before quoting formulas.
- I ran none of the code and built no Lean.
