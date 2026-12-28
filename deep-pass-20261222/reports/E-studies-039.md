# E-studies-039

## What this pack is

Working studies on outside math and quantum problems. It holds published-style source papers and three local finding drafts. No archive date. The quadrics draft cites a Dec 11, 2026 paper revision, so it is later than that.

Nothing in the pack mentions Obelisk, Billy, otherness or any Obelisk procedure (I searched and read it all). It adds no statement about the algorithm. It also does not say Obelisk was used to get any result. Do not credit these results to the algorithm from this pack.

Speaker labels: the drafts are marked `ai`. The source papers name human authors and are marked `unclear`.

"Proved" below means the text says so. I did not recheck proofs, except one calculation.

## The studies

**P12, code gate groups (source paper).**
- Question: which logical gate groups can stabilizer codes perform by simple physical gates, and how many qubits are needed?
- Result: minimum-size bounds, constructions, and forbidden groups (001, 002, 005, 007).
- Status: proved. One case is computed by SAT solving (003). Small examples are by exhaustive search (007, 008).
- Supplied: an imported earlier bound (004) and hand-built constructions (006).

**P13 source, entropy contraction (Gao and Wang).**
- Question: does hypercontractivity give entropy decay without extra assumptions?
- Result: yes, with explicit constants (009, 010, 012). Delayed decay is not enough (011).
- Status: proved. The authors credit ChatGPT for part of the proof strategy (013).
- Supplied: known interpolation and convexity tools.

**Kastoryano and Temme 2013 (reference paper).**
- Proves regularity for thermal generators (017).
- Leaves a conjecture open (014), backed only by a numerical search (015).

**P13 local, KMS counterexample.**
- Question: does KMS symmetry imply strong Lp-regularity?
- Result: no, by an explicit 2-by-2 example (018, 019). Status: refuted.
- Supplied: the specific state, generator and observable. The draft does not say how they were found.
- I recomputed it numerically with my own short code. Both sides match the draft (ratio 1.01775). The generator is KMS-symmetric and primitive.
- My inference, not stated in the draft: the 2013 paper's "reversible" is this same symmetry (016). So the example appears to disprove the second half of its conjecture (014). Worth a proper check.
- The Python and Lean files it cites are not beside it (020).

**P4, Pauli quadrics.**
- Question: which quadrics have contextuality fraction above one fifth (021)?
- Result claimed: full classification, a limit of one half with its rate, and answers to open problems (022, 023, 026, 027).
- Status: claimed proved and computed. Not fully closed: larger cases still have gaps between bounds (024). One of its upper bounds is weaker than a published heuristic one (025).
- Supplied: searched witnesses, including annealing (028).
- The cited Lean modules are not beside the draft (029).

**P5, fermionic magic bound.**
- Question: is a universal upper bound ever reached at finite size?
- Result: only at N = 2, with an explicit gap otherwise (030). Exact optima up to N = 10 (031).
- Status: claimed proved. Open: the asymptotic constant (033) and optimality for N of 12 or more (034).
- Supplied: two facts from the source paper (032).
- Unsubmitted draft (035).

**P10, Pauli tomography (source paper).**
- Question: when do the measured Pauli values pin down every pure state?
- Result: a simple test on the omitted observables (036). Exact for three qubits (037) and for commuting omissions (038).
- Status: proved. Not necessary from four qubits up (039). Open: whether the two notions of uniqueness always agree (040).
- Method: an exact identity (041).

## How it bears on the algorithm

The pack gives no direct bearing. The studies could later serve as test problems. That is my suggestion, not something the text says.

## What it changes or corrects

No Obelisk correction. Within the studies, the KMS example settles a question the Gao and Wang paper calls unknown (018).

## Contradictions

I found none that matter between statements. The quadrics draft says it resolves Open Problems 1 to 4, while its own tables leave bounds open for larger sizes (024).

## Not read or not settled

- I read all 7,277 lines of the pack.
- The pack's last file stops a few lines before the end of the source file. Those lines are one closing sentence and the bibliography command.
- The first half of the P12 main file is in another pack. Several P12 lemmas it relies on are not here.
- Lean files that sit near the P10 folder are not in this pack. I did not read them.
- I did not run any script from the material.
