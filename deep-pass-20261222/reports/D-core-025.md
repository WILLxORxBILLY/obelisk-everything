# D-core-025

## What this pack is
- Referee notes on `obelisk-v7-ship`, dated 17 December.
- v6 documents from a Drive working copy and two handoff zips, 10 and 11 December.
- A Wave 8 editorial dossier on nine preprints, 21 December.
- All of it reads as AI-written (speaker label "ai" on every claim).

## What it says the algorithm is
I found no statement of an Obelisk algorithm as a loop or procedure in this pack.

What it does give:
- **v6 description.** A metric-free model of the boundary between two fields, built as a SymTFT sandwich boundary, aimed at a fusion 2-category and then a 3-category (001, 004, 005).
- **Invariants.** Plus, minus and order only. A point, apex A, the boundary r = 1 − h, two fields, two setpoints per cell, and a swap (002, 003).
- **Recovery rule.** A target can be recovered from a reading exactly when it is constant on the reading's fibres (045).
- **What runs.** A native program, `obelisk-core/obelisk`, decides recoverability, finds minimal probe sets and returns decoders. The 17 December referee matched it on 10,829 questions with no disagreement (017, 018). The theorem cannot tell whether the question was set up to match the write-up, and says nothing about decoder cost (020).
- The other running things here are Lean checks and exact Python certificates.

## What is proved, as the pack states it
- The recovery theorem and fourteen modules using it passed the referee's compiles (019).
- v6 counts 5,431 theorems on 11 December, 27 of them resting on cited facts (056). I did not check these.
- The seven-mode entropy result had no error found. It is a written, computer-assisted proof, not checked by a proof assistant (027).
- A three-state memory boundary for two damped reflections (044).
- v6 keeps the invariants and the "sandwich" mathematics apart. No theorem identifies their objects without a declared choice (010).

## Corrections and withdrawals
- Unrestricted factor-2 entropy proof withdrawn. It is still standing, with no erratum, in `entropy.md` (028, 029). The unrestricted statement is open (030).
- A false lemma in `shifted.tex` (026). A false construction in `BOUNDS.md`, with a repair (033).
- The HC4 four-gate split bound holds for one split only (031).
- `holonomy-cut.tex` not ready: two claims false (032).
- Transducer: headline Lean theorem vacuous, result not new (034). "Restricted Inflow Theorem" near tautology (036).
- Several headline results are written proofs, not Lean (035, 037, 039).
- Prose outruns registered statements in places (023, 024).
- Theorem 2.27 demoted to a conjecture (040).
- ScaleGauge narrowed: one ray on one meridian, not a derivation of a circular cone. The 11 December README said more (007, 008).
- The cell-swap vacuum statement was refuted (053). The BM-009 design is not optimal (052).
- Closed routes: a fusion rule does not force memory (047); geometry does not force memory (048); no held-out empirical win over matched rivals (049, 050). The same file says hand-inserted cone terms do not test emergent geometry, and such tests are still open (046, 051).

## Latest statements and open choices
- Latest dated material: the 21 December dossier. It is editorial and adds no algorithm content that I found.
- Pairings: open on 10 December (015); 11 December says both readings hold, with loop counting as the map (016). The two readings still differ on whether a non-invertible label is needed.
- Contact at the boundary, law of time, and continuation past A are left to the owner (014).
- Several words in use came from agents, not the owner (012, 055).

## Contradictions
- The dossier calls all nine preprints' mathematics sound (041). The 17 December notes list errors and gaps. Some may have been repaired in between; I did not check.
- The dossier calls the 64^k against 128^k family Lean-verified (025). The 17 December check says only the lower bound is registered (024). These may be different statements; not settled.
- The dossier's two ledgers reuse the same D numbers for different items (059, 060).
- The Drive working copy of `OPEN.md` marks as done things the 11 December zip lists as not yet proved. It looks later, but carries no date of its own.

## Missing
v8, most of the v7 source and `obelisk-core-frozen` are said to be on the Mac mini (057).

## What I did not read or settle
I read the whole pack. The pack itself has gaps: repeated paragraphs were removed and many files are excerpts. I did not open the underlying files, run code or rebuild proofs.
