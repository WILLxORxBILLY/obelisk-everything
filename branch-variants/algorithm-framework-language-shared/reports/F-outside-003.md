# F-outside-003: audits and drafts on outside open problems

Claim ids below are short: "001" means F-outside-003-001. Every claim is labelled `ai`.

## What this pack is

AI-written referee notes, problem statements, paper drafts and proof audits from the research repo, dated around 20 December 2026 (036). Paper drafts carry no date of their own. Some files are only lists of file paths and search hits.

## The algorithm

The pack does not define the Obelisk algorithm. It does not say how the algorithm was used on any item. "Obelisk" shows up as a project name, in paths and in Lean names. So "algorithm use" is **not stated** for everything below.

The closest thing to a procedure is the referee brief: write each claim as an exact statement first, then search the literature by invariant, generalization and constant (035). The pack does not call this Obelisk.

## Items with a verdict

The closure audit is the latest judgement. It keeps seven results in narrower form. Nothing had been submitted (001).

| Item and problem | Claimed result | Status and corrections |
|---|---|---|
| B03a: codes where every logical CNOT is a qubit permutation | Weight 8, near-linear distance (002) | Beats the older exponent. Weight-5 growth coefficient is sharp (049). Only answers the "can it be attained" half of the outside Problem 6.2 (003). |
| S1: rank resolvability of quantum channels | Conjecture 33 is false (004) | Passes as a written argument. The wider conjecture stays open (005). |
| 01: Wyner common information of noisy parity | Exact value and smallest alphabet (006) | Formula survives. Errors are in attribution and wording only (007). Methods have prior art. |
| S10: six fermionic modes | Global minimum purity 23/128 (023) | An earlier draft had left this open (047). The normal form is not new (009). |
| S2: optimal Renyi references | Every optimum is entangled in the partial-transpose sense | A wrong factor of 2 removed (010, 026). Constrained optimum open. |
| B03b, B03c: shortest such codes | Minimum length; unique 15-qubit code | Judged proved (011, 012). The length itself was already known. |

## Other items (field notes and drafts)

- BR06, six-site quantum walk: both written versions need a proof repair that only the Lean proof supplies (019).
- BR09, quantum memory: larger carrier gives lower entropy (046).
- BR12, Pauli shells: the two values separate (044).
- BR13, public readout: stabilizer-type ceiling, beaten by a three-qubit device (045).
- M01, binary constraint games: two dimensions always agree (037). The bound of 12 variables is only a conjecture (038).
- M02: a sign flip for one group; narrow novelty (024, 043).
- M06: hyperbolic lines, sharp bound, stated as Lean-checked (042).
- M12: a key determinant theorem was not found in Lean (022).
- M13: the character must be conjugated (048). M15: mostly prior art (025).
- M16: the local source used the wrong state pairing (027, 028).
- M03 even-Clifford paper: a certificate file is missing (040).
- HC4 circuit cost: between 9 and 15 gates in the paper; nine is open (030, 039).
- Holonomy paper: Q8 has a degree ceiling, A5 does not (041). Several parts are not kernel proofs (031).
- Front ranking: M10 and S4 failed; X01 is flagged (018).
- Many other programs (RX, D, V3, MS145-150) appear only as statements to be checked. They have no verdict here (for example 032-034).

## Corrections to the record itself

- A historical Lean file had two false lemmas, shown by counterexamples (013). The main lookup theorem was rescued separately (014).
- Two October 13 files were not recovered (015).
- Priority is not certified (017). The reviewers may share model errors (016).

## Contradictions

- HC4 upper bound: 14 gates in one statement file (029), 15 in the paper (030). I did not find a resolution.
- BR13 unrestricted optimum: one note says it is exactly 16/25 (020). Another says none is claimed (021). A third calls 16/25 a candidate.
- Of 283 saved certificates, one file says 233 fail (050) and the audit says 240 (008). These may be different tests. The pack does not settle it.

## Not read, or not settled

I read the whole pack. The long path lists and repeated search-hit lines near the end were read by eye, not analyzed. I checked no proofs and ran no code. All verdicts above are the authors' own. Linked local files and web sources are outside the pack.
