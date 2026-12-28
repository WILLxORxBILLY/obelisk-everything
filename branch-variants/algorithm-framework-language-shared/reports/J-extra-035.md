# Report on pack J-extra-035

## What this pack is

Passages that appear nowhere else, from the `20261222-repo-obelisk-research-20261220` folder. The files are:

- the tail of `obelisk-audit522/register.csv` (rows 9086 to 11553);
- coverage PDFs (Archive, Corrections, Integrated);
- final HTML and Lean files;
- the Foundations, Candidates, Library and Integrated PDFs.

All text is AI-written; every claim has speaker `ai`. Dates run from 2026-09-20 (archived items) to 2026-12-20. Most Codex rows are 2026-12-17 to 2026-12-20. Some Lean status rows are 2026-11-13.

All 5849 lines were read in order. Runs of near-identical rows were skimmed (last section).

## What it says the algorithm is

There is no single procedure. The pack is a research-program record. The working idea:

- **Questions and distinctions.** Questions S have invisible distinctions. A finite record answers exactly the questions constant on its fibres (001, 002, 003).
- **Recovery with many inputs.** A target is missing when a linear functional on many inputs kills every reading but not the target (004).
- **Four-corner parity** is named as the shared obstruction behind several results (005).
- **Construction cost.** A step multiplies two affine readings and adds the product. Claimed cost is the smallest space holding the target in that closure (006, 007).
- **Stated obstruction.** A space U with W meets U-squared equal to U (008). Proving it for polynomial-size W would give the superpolynomial result. That is not proved (009).
- **Directed otherness.** A later step keeps the direction of otherness, not only distinguishable or not (013).
- **Memory.** A machine meets its permission law after every finite history iff covering sets exist with initialisation, output and transition closure. Said to be proved in Lean (020, 021). Reachable states can be infinitely many and future-distinguishable, so a fixed-width record fails (022).
- **Open question** (019): can one finite law keep survival and extinction apart across every future while discarding information at polynomial cost.

Older Lean status rows (Nov 2026) describe cone, store, lattice and flow modules. Many are "not imported" by the root file (050). Trunk result T7 records a failing case: shared information rises from zero, so the arrow fails (051). The surface rule is an open conjecture (W-095), not a law (052). Undated session notes add a ports thread: a boundary as the zero set of a remainder form, and 2x2 classes by ports (045, 046). One note says nothing derives the cone from the boundary; it is typed in (044).

## What it adds, changes, corrects

The latest material is the Dec 17 to 20 Codex work.

- Exact AND-cost results for graph-controlled decisions: m plus n for bipartite graphs with matching number up to 17 (015). A later row says 71 gates are excluded, so the eighteen-edge case needs 72 (013). The universal case is open (011).
- A new Lean bound: crossings at least log2 of the set size (010).
- Corrections and failures:
  - the pairwise-collision bound has a countermodel (012);
  - the entropy route to P vs NP fails by a copying-pass counterexample (018);
  - a combined test is falsified by a circuit with 1,936 wrong answers (026);
  - the 31-AND S4 circuit fails the third moment (028), and the 32-AND bound stays open (027);
  - the nine-mode entropy certificates fail (031);
  - comparison structure alone does not set construction cost (025).
- The Corrections PDF puts the seven-state example "at the center" and says the P vs NP link does not decide P vs NP (035, 037). It also warns against counting 73 new entries as independent discoveries (page 6, no claim id).
- Register rows say the canon-object scheme is not the current foundation, and an experiment's axiom is not universal (054).
- A Library entry says the Sept 23 manuscript carries a correction that the cone is an imaginary reference (041). This is AI description of an older item.

The pack has no new top-level statement of what Obelisk "is". The latest dated text is the Dec 20 catalogue prose.

## Contradictions and tensions

- Lean rows treat the cone as a modeled object with fields and stores. Other text calls it theoretical (054) or imaginary (041).
- Some rows say "proved" and say open in the same place (011, 017).
- Session notes mark "Claim: proved" while saying only part is on main in v6. I did not settle which is current.

## Not read, skimmed, or unsettled

- Many register rows only say "Excerpt from an assistant response. Check corrections and proof scope in the originating thread." (060). Rows 9086 to 9902 were skimmed this way. The Codex threads they point to are not in this pack.
- Rows 10319 to 10640 (hash prefixes, "No rebuild") and 11335 to 11450 (source hashes, exit codes) were skimmed. They are lists of hashes and counts.
- Score tables (Novelty, Hardness, Scoop, Wait) in rows 10955 to 11003 and in the Corrections, Candidates and Library PDFs are publication ratings, not algorithm. They describe study files not in this collection. The ones that matter for the algorithm: P07 and P08 (future ideals and entropy), P12, P20, P28 to P32, ARC-001 to ARC-005, MS129, MS131, MS132.
- Missing: C-017 OPEN-ITEMS.md and C-021 REMAINING-SCOPE files (039). The Kant remaining-scope file is also missing.
- I checked no math and no Lean.
