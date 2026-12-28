# F-outside-034: the "critical witness" proof notes, plus two other notes

## What this pack is
47 AI-written notes from `obelisk-v3/theory`, kept under v7 "earlier-files". 45 are in `acquisition`, 2 in `dynamics`. Most carry no date. Some cite reviews dated 2026-11-24, so those are no earlier than that. The mixtures note is dated 2026-11-22. Treat with a large grain of salt. The labels "proved-theorem", "conditional-result" and "candidate-model" are the notes' own. I ran no checker.

## The algorithm
The pack states nothing about the Obelisk algorithm: no steps, loop or stopping rule. No note says how an algorithm was used to find these results. "Obelisk" appears as code and Lean names, and in one quoted task title. The visible method is ordinary: exact reductions, computer certificates, counterexample searches, and naming what is still open.

## Items

**1. Prescribed witness.** Problem: is a certain test quantity F, built from two orthogonal "ports" and a spectrum, never positive? Claimed: yes when a weighted overlap is large (021), for three spectral levels (022, 023), for equispaced four levels and narrow bands (024, 025), and when the negative port sits on three levels of a certain form (026). Also for two negative-port levels (012), and near the balanced point (020, existential only). Status: the general four-level and unrestricted case is open (019, 023, 024). The eigenvalue floor this vector was aimed at has its own proof (031).

**2. Stronger "quartic" test at the critical spread (eta = 2*sqrt2).** If this quartic is never positive, F is never positive. It was open at first (018). Midpoint family: claimed settled (011). Zero-spare three-level branch: claimed closed (005), after failed controls forced subdivision (007). Positive-spare was then open (006, 008). The latest step claims the whole three-negative-level case (001), by 4,642,785 certificate controls (003), recorded only locally (004). Unrestricted support and smaller spreads stay open (002).

**3. Acquisition ratios.** Claimed: ratio at most eta^2+2 everywhere, asymptotic only (027, 028); exactly 1+eta^2 up to eta = 2*sqrt2 (030).

**4. Finite-model reduction.** A 62-to-60 certificate was first refused (032). A paired-witness method then certified it, per the note.

**5. Non-Gaussian mixtures.** Candidate model, not canon (038). Exact mixture code sits on top of ObeliskSystem (039). No advantage over standard baselines is shown (040).

## Corrections and rejected routes
- A defect majorant fails for variable masses (014).
- Dropping the complementary energy cannot work (015).
- Projecting on two residual directions is not enough (016).
- Checking only budget endpoints is not enough (017).
- A tail bound was sharpened (013).
- A proposed scalar replacement for the ratio ceiling is false (029).
- Port-only energy comparison fails (033); an older budget is demoted to heuristic (034).
- "The Gaussian filter throws parity away" was narrowed (035, 036).
- The best-phase claim holds for one objective only (037).

## Contradictions and staleness
Many notes still say the three-level problem is open (e.g. 009, 008). The zero-spare and budget-closure notes supersede them. They were not updated. I see this as ordering, not conflict.

## Missing or unsettled
- The closing theorem depends on `critical-core-square-gram.md` and `critical-budget-completion-schur.md`. They are not in this pack; they exist in the same repo folder.
- An audit's runner lacked a companion script, which was reconstructed (010).
- Work came from named AI threads (041). A Cursor closeout report is cited and not in this pack (042).
- I did not check the mathematics, the certificates or whether any of these problems appears in outside literature. Despite the folder name, the witness problem reads as internal to this project; the notes name no outside open problem.

## Reading
All 5,126 lines of the pack were read, in order. Speaker for every claim: ai.
