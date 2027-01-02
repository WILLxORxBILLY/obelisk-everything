# Reader report: J-extra-006

## What this pack is

About 10,100 lines of passages from `3-studies`: AI-written PDFs, HTML pages, Lean comments and two tables. Dates run from 2026-12-11 to 2026-12-18; many files are undated. Almost everything is speaker `ai`. Billy's own words appear in three places: the Collected Edition conversation (claims 019, 021) and one quoted phrase in Foundations 2148 (claim 030).

Main parts: Majorana joint-record memory notes, 11 Dec (039-041); memory dossier, 18 Dec (034-038); logic notes (008-010); language design doc, 18 Dec (042-045); Collected Edition, 12-16 Dec (011-025); volume VI and Foundations editions, 12 Dec (001-006, 026-033); Lean comments (048-054); `Deductions.tsv` and `map.tsv` (046-047, 058-061).

## What the algorithm is, as this pack says it

There is no single run-this-loop procedure. The nearest statement is a recovery test and a small update rule.

- **Recovery test.** A record r lets you decode a target g exactly when equal records force equal answers (006, 007). The completeness note adds: a finite record answers a question exactly when the answer stays fixed whenever the record stays fixed (008). Its formula calculus uses 0, 1, the retained questions, XOR and one signed comparison that acts as AND (009).
- **Otherness and charge.** Otherness is first taken as plain inequality of names. Three charges give four readings, and the fourth is silence (001, 002). The exactly-three-names result needs an explicit extra assumption (003).
- **The one update rule.** At the origin: answer 0, adopt the question. Same name: answer 0, return to origin. Two different names: answer 1, move to the third name. In two-bit form this is XOR (004, 005).
- **Exchange sentence.** One ternary exchange law is said to give harmonic exchange and the rational line (013, 028). Volume VI calls it a proposal and says three distinct ports must be supplied.
- **Chain to the quadratic count.** Otherness, reversible records, alternating comparison, H squared equals minus 2, a second alternating comparison, then the quadratic count and the bracket identity (022). Billy asked which formulas "the obelisk algorithm" recovers (021). The atlas is the answer.
- **Language layer.** The 18 Dec doc defines Obelisk as a proposed language. The compiler returns a certificate, a counterexample or UNKNOWN (042).

## What it adds, changes or corrects (latest first)

- **18 Dec design doc (042-045).** Only a finite compiler checks one narrow contract. The typed language, runtime and Lean refinement are proposed. A single axiom for the whole corpus is a stated non-goal. Two cost corrections are listed: rank six for a two-AND function, and the S4 fold keeping seven mass columns.
- **18 Dec memory dossier (034-038).** For seven reports a nonlinear encoder saves more than every common-amplitude encoder. It rejects necessity of the shared amplitude rule at that horizon only. Autonomous renewal stays open, and the encoder need not match a recomputed state at later cuts (037). It also corrects an area-law idea: no pixel size, lattice or Newton constant follows (038).
- **16 Dec Collected Edition (014-018, 023-025).** The AI concedes bare otherness does not force the compositional requirement (025). Otherness cannot separate two candidate probability rules (018, 023). Born probability, hbar and a clock each need extra rules (014-016). CHSH is outside the single-system reconstruction (017).
- **Prior art (010).** The completeness equivalence is not new; only its Lean formalization is claimed.
- **Reground map (046, 047).** Keep statements, constructions and evidence apart. A claim that every lost answer persists is withdrawn.
- **Referee witnesses and break tests (049-052).** The older v4 core's "theorems" fail or are vacuous in several ways. Mismatch and Constraint are interchangeable (W4). The must-cross-the-boundary theorem is integer antisymmetry (W7). The 2x2 charge can vanish in the two-element group. The number-free core (053, 054) replaces numbers with a four-state cell and takes "the reading only rises" as a hypothesis.
- **Foundations 2036 and 2148 (031-033).** The 85-setting result is conditional (032). The 90-line lower bound is a written proof only (033). Biology predictions were not exact (031).

Latest-dated statements: the Dec 18 design doc and dossier. `Deductions.tsv` row 432 says the user rejected the preceding volume as still missing derivations, theorems and models (059), so the whole stack is described by that row as unfinished.

## Tables and files that matter but are not here

- `Deductions.tsv` has about 250 one-line summaries of turns. Rows 24, 30, 40, 75, 96, 97, 309, 371, 384, 410, 429, 432 bear most on the algorithm. The turns themselves, and sessions S06 to S08, are not in this pack.
- `map.tsv` rows 4, 7, 18, 27 and 30 are terminology and audit fixes. Their source answers are not here.
- Not here: the 36-prompt companion chat, the `forcing/` Lean tree, the obelisk-v6 repo, the frozen Swift kernel, the 17 papers' LaTeX.

## Contradictions

- The atlas says Obelisk "recovers" formulas, yet its scope notes (015-017) say probability, time and composition are extra assumptions.
- The v4 core file (048) claims a full three-pillar foundation. The referee file (049-050) shows parts are vacuous.
- The chat answer claims forcing; the same page then admits it cannot (025).

## Not read or not settled

All lines were read once. I skimmed: the Majorana and entropy derivations, the invariant-reduction and inevitability HTML (math markup), the `Deductions.tsv` rows, the neutral-records preview JavaScript, and most Lean comment fragments. I checked no proof. Undated files stay undated.
