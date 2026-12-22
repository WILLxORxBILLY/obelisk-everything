# Report: F-outside-025

## What this pack is
Four files from the "outside problems" section of the research repo copy (2231 lines, read in full, in order):
- `obelisk-v6/audit-8d-2026-12-18/THEOREMS_LEDGER.md`, last part only (part 4/4). About 500 table rows listing Lean modules tagged "lean only or background landed". Dated 2026-12-18 (001, 002).
- `obelisk-v7/OPEN.md`, a long list of proved, argued and closed items. Dates run from 9 Dec to 19 Dec 2026.
- `obelisk-v7/STATUS.md`, "Status of the December 16 results". Dec 16 to 17.
- `obelisk-v7/THEORY.md`, one entry only (C105).

All of it is AI-written (speaker label `ai`). No Billy-typed text is in this pack.

## What the pack says about "the algorithm"
It does not describe the Obelisk algorithm, a loop, or a finish condition. There are no v1 to v8, Core, Frozen or `.obl` descriptions. It is a record of Lean theorems and outside-literature problems. So "how the algorithm was used" is mostly: the work is called "readings", "bridges" and "lanes" and is checked by a Lean gate, replay scripts and exact Python certificates (003, 004, 045, 046). I can say no more than that.

## Items (problem, claimed result, status, correction)
- **Information from hidden tables, fold, one-bit theorem, area law** (005, 007, 008, 009). Claimed proved in Lean (core or Mathlib). The one-bit theorem says below one bit the harmonic conjugation is the unique majority, and one bit is the exact minimax. Not later retracted in this pack.
- **Jacobson-type derivation of gravity from entropy** (010, 011, 012, 013, 014). Outside problem: get Einstein's equation from entanglement. In hand: area law, first law, null-null Einstein equation for eta/f squared at second order. Not done: the 2 pi temperature needs field-theory steps, and Newton's constant is only a declared choice. Continuum steps are cited, not proved.
- **Cone3D(n) observability (Track T)** (015, 016, 017, 018, 019, 020, 021). Proved in Lean for n up to 10, conditional on one gap (S2) for n of 11 and up. Later correction, 19 Dec: the "averaged-faces lemma" target was refuted at n=3, and a second counterexample was found at n=4 (numerical, 110 digits). Several proof routes are recorded as closed.
- **Joint Majorana memory constant** (022, 023, 042). Codex claims a constant near 1.078 and an upper bound below 1.91; STATUS.md gives a written bound of 1.5. An Antigravity (Gemini) thread claims the opposite for small sizes. Not reconciled.
- **Lattice points in a circular cone** (024). Argued, not in Lean. Whether it matches known results (Kratzel, Nowak, Popov) is not checked.
- **Spin boundary codes, arXiv:2612.06187** (025). The source paper was not read in full.
- **Fusion 3-categories** (026, 027, 028). Citation gap: extension theory is announced, not published. A count of three condensation defects was corrected on 10 Dec.
- **Entropy inequalities, seven and eight modes** (041, 043, 048). Called "proved in research" as computer-assisted written proofs. A referee found a squaring error in one companion inequality. Open for n of 9 and up.
- **Holonomy (Hall and Lonie)** (039). Correction: two fixed ports do not imply Petrov type D.
- **Odd-block criterion** (038). Correction: a five-mode integer matrix defeats it.
- **Circuit complexity** (034, 035, 044). Closed routes. A benchmark is attributed to Braulov et al. (arXiv:2612.22834).
- **THEORY C105** (049). Sign-circuit cut results with Lean bounds.

## Latest statements
The newest dated items are the 19 Dec counterexamples (017, 018, 019). The ledger is dated 18 Dec. STATUS.md is 16 to 17 Dec.

## Contradictions and cautions
- Several recorded counts (registry 14,481 theorems; SAT 13,378) differ between waves and are not reconciled here (045, 046).
- The 12 Nov chat-model result (031) predates Thanksgiving, so treat with a huge grain of salt. The Dec 9 and Dec 10 items are after it.
- Claim 042 (upper bound 1.5) and the 1.078 constant are an upper and a lower bound, not a conflict. The Gemini claim (023) is the real conflict.
- "Proved" labels here are the AI's own. Nothing was rechecked.

## Not read / not settled
Everything was read. The ledger rows are truncated in the source, so module contents are unknown. Line numbers in the claims are the nearest `[L..]` marker (or 1 where the pack has none), so they are approximate. The linked files (WALL.md, ledgers/dec17.md, certificates) are not in this pack.
