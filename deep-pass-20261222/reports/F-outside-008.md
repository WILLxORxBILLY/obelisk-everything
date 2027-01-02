# Report F-outside-008: outside open problems and papers

## What this pack is

Fourteen files from the Dec 20, 2026 "final" research decision edition, the foundations recheck (book.md) and the integrated register. All are AI-written (speaker ai). There is no Billy-typed text in this pack. Archive dates are "n/a"; folder names say 20 Dec 2026. Older chapter text is quoted inside Candidates.md (marked "date unknown").

The pack ranks 50 results on outside open problems (coding theory, quantum information, Boolean complexity and so on) and gives release plans. It is not a statement of the Obelisk algorithm. It uses Obelisk ideas as a private toolkit and keeps the vocabulary out of the papers (F-outside-008-014, -015).

## Items: problem, claimed result, status, correction, use of the method

- **B03a** (Mao-Sun-Zhang Problem 6.2, permutation CNOTs, near-linear distance). Claims attainability: yes. Construction length O(kF_k D log 2D), weight five (004, 003). Status "Ready", rank 1. Corrections: the Lean theorem is only conditional on two external inputs and does not give the arbitrary exponent (005). The bare exponent was already in a Dec 19 study (006). A 1,337-site example defeats pivot deletion at distance three, length left open (007, 042, 043). The tripod proof is written, tested on small graphs only (044, 045, 046).
- **S1** (Atif-Pradhan-Winter Conjecture 33). Claimed counterexample at d = k = 2: rank rate zero, capacity one (008). Ready.
- **01** noisy parity Wyner information: all-n law, scoped away from the regularized cost (009, 053). Ready.
- **S2** NPT references: needs audit closure and a proof fix (010).
- **11** (reversible memory for sharp tests): the largest claimed change in long-term value (002). Exact recurrence over nested algebras, dimension-weighted sum (011, 039). Needs audit closure; general channels break sharpness (012). Written derivation, no formal check, no priority claim (030, 039).
- **16 / X01** even Clifford heat bounds: the nine-mode entropy certificate fails 240 of 283 lists (016). A bad certificate does not disprove the inequality. Even endpoints survive. Status "Broken Extension".
- **04** Fisher ratios: finite part archived; uniform reduction missing (017).
- **S4, S14**: collisions with prior work (018, 058, 059). **16c/16t**: only upper bounds; 14 versus 15 AND gates conflict (019, 057).
- **JET, 05, 06, 10, 14, D10, D11, D71, WRITE, SCAN**: Wave 3, mostly "Needs Audit Closure". Only the table row summaries were read for most of these.
- **Return.md**: first return commutes with tensor products iff window closed and idempotent (classical); quantum: window reduces U and U scalar (035, 036). Written deductions.
- **book.md**: P versus NP restated as a layer test; existence left open; new Lean proofs check only a finite algorithm (048, 050, 051, 052).

## What the pack says Obelisk is, and how the method was used

No procedure called "the Obelisk algorithm" appears. The pack gives an ordered chain of seven stages (021 to 028):

1. Comparison: a binary comparison matrix, with quotient by its kernel. Needs a stated XOR extension rule (022).
2. Transformation: identity or transvection both stay possible (023).
3. Admission and choice: obligation to act needs explicit premises (024).
4. Memory: minimal predictor is the image of the future-response table. F22 is kept; F23 and F24 stay withdrawn (025). The Foundations note adds an optional-trace countermodel: execution is not derivable from static premises (037).
5. Execution: reversible cost counts orthogonal predecessors (026).
6. Release: finite table costs only (027).
7. Physical access; no unique geometry or ontology is selected (028).

The only stated step-by-step procedure is D11: start with singleton intervals, merge neighbors with nonzero cross pairing until none can merge; the cuts and block forms are the exact predictive record (020). The Wave 3 plan names the finite predictive quotient, command recurrence, sharp-algebra extension and release optimization as one architectural paper (029).

The report warns the earliest premises ("positivity exists", "the dualities emerge") must not be replaced by a later reconstruction (021). Nothing here runs as one program. The Lean files are scoped pieces (034, 038, 040).

## Latest statements

- The final report governs over earlier verdicts. "Ready" means a written argument or finite certificate, not full Lean checking (034).
- The foundations recheck (book.md) corrects the rankings: they judged publication prospects and missed part of the math (047). The foundations bounds and the P versus NP test now go together (048).
- Candidates.md is the historical register: Q08 (a folded-degree threshold) is a refutation and Q11 replaces it, C66 and C90 stay conditional (055, 056), C65 sufficiency was added (054).

## Contradictions

- HC4 AND-gate upper bound: 15 in the manuscript abstract, 14 in the library note and report (057, 019).
- B03a: "Ready" in the table, but the Lean input is conditional and the converse is open (005, 003).
- Report says no external referee yet, yet ranks items as Ready (030).

## Not read or not settled

All 3,512 lines were read. Many cards in Report.md (for example B05, S3, S8, S5, S6) are only headers with links, so those results could not be checked here. Table rows carry no per-row line numbers, so some claim line numbers point to the nearest preceding marker. Files not in this pack: Memory.md, Quantum.md, Lifts.md, Matrix.csv, Selections.csv, the Lean sources. I did not check any proof.
