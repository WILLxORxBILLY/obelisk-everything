# F-outside-021: outside problems

Claim ids are shortened to their last three digits (F-outside-021-NNN). All speakers are `ai`.

## What this pack is

Five excerpted files from the 2026-12-20 research repo copy:

- frontier `LEDGER.md` (rows dated 17 to 18 Dec);
- `lanes/hcfour/REPORT.md` (no date in the excerpt; the ledger places it on 18 Dec);
- `obelisk-target/THEORY.md` (8 Dec);
- `general-theory/DRAFT.md` and `NOVELTY.md` (10 Dec).

## The algorithm

The pack never states the Obelisk algorithm or says it was run. "How used" below is only the visible footprint:

- lanes, statuses, referee cycles and "closed route" entries (001);
- the HC4 headings "forced / supplied / exact minimum repair / next irreducible reduction" (025);
- "collision" and "one-bit repair" language in Last Tick (012);
- one use of an Obelisk recovery theorem (015);
- an HC4 Lean file built on Obelisk V6 code (026).

Reading these as traces of the algorithm is my inference.

## Items (problem: result; status; correction; how used)

**LEDGER and HC4**

| Problem | Result and status | Later correction | How used |
|---|---|---|---|
| LCS / Two-Family Trace | margin-feasibility half, written proof (002) | none shown | not stated |
| Six-row graph types | completeness and exclusions, written proof | none shown | not stated |
| LCS eight equations | dimensions 4 or 8 by graph type (013); sign bit decides (020) | referee error on the split row; no explicit fix | not stated |
| Even Clifford | nine-mode log-Sobolev, "proved" (009); Section 4 repair (003) | none shown | not stated |
| Odd Clifford | m=15 and beyond in special cases; shortcuts closed (010) | a bound refuted in audit | closed route |
| Boundary four-state | no table-only condition (004); Q8×C2 selected (005) | referee error on "proved" row (006) | closed route |
| P vs NP | restricted rank/width bounds only (007); shortcuts closed (008) | referee error on the Route C row | closed routes |
| C76 fusion | centres differ: 148 against 164 simples, written proof (059) | prose errors repaired (011) | not stated |
| Wyner parity | unique transition root, Lean | none | not stated |
| Last Tick | cycle proved for every d; collision part numerical (012) | none | collision, repair |
| Dyadic SO(14) | certificates; fourth moment (014) | rank-2 cap false, value 12 (016, 017); rank-4 cap still open (018) | closed route |
| Backreaction | marginals plus C recover Z (015) | unused recovery import removed from another file (019) | recovery theorem |
| HC4 | 9 to 14 AND gates (021, 022) | see contradiction 1 | footprint above |

**Cone observability (THEORY.md).** Problem: is every state visible to pooled readings on the cone? Rank grows by n-1 per step to full, checked to n=16, then 32 (028). Mechanism: sealed triangle plus unequal laws (029). General n is a conjecture (030). The flat-fold theorem is marked proved (033). The latest route rests on three spectral claims checked only to finite n (036).

**General theory (DRAFT, NOVELTY).**

- Starting point: two sharp binary observables (038). Mutual-duality forces anticommutation (039). The remainder D = ρ − hω gives the cone (040).
- 90 corollaries; the main theorem is tagged JOIN (047).
- C76 twist (042). Centres differing rests on a conjecture (043).
- C66 is conditional (044). C80 has sufficiency only (045).
- C68 is claimed new on search evidence (046, 052).
- Einstein step still open (048).
- Language lane: quotient a component by what its interface can observe (049). Memory costs (050, 051, 057, 058).
- Claimed novelty: one binary quadratic form yields everything (054). That is the draft's claim, not checked here.

## Corrections, latest first

- 18 Dec: the ledger separates the two C76 centres (059). This appears to overtake the 10 Dec statement that the difference needs a conjecture (043). The draft excerpt is not updated.
- 10 Dec: referee narrowed 22 claims and changed 14 tags (037). Some items are already published (053). The decidability dividing line was corrected (055). An abelian-blind product formula is computed, not in Lean (056).
- 8 Dec: rank script bug fixed (027). exactA formula retracted (034). Invariant split corrected (035). No cell wavefront (032).

## Contradictions

1. HC4: the report says each block costs exactly 4 (023). Its own table and the ledger call the lower bound numerical evidence, from a SAT search (024).
2. NOVELTY lists C76, C64, C67, C72, C75, C48 and C55 as new results. DRAFT tags C76, C64, C67 and C72 JOIN, and its NEW list omits all seven. NOVELTY covers 31 NEW/JOIN items; DRAFT counts 39.
3. THEORY records a clean wavefront (031), then says there is no literal cell wavefront (032).
4. THEORY analyses even/odd sectors, then says mirror even/odd is not the invariant split (035).
5. Some ledger rows read "proved" or "written proof" while also saying "referee error found" (006, 007, 013).

## Not read or not settled

- I read the whole pack. The pack is excerpted; I did not open the omitted source lines.
- I ran no code or Lean and checked no mathematics.
- Referenced files are not in this pack: the lane proofs and outputs, REFEREE.md, prior-art.md, LITERATURE.md, the THEORY sub-proofs (some under /tmp), and the Lean repo at `3c71982`.
