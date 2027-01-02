# F-outside-048: outside open problems, five session dossiers

## What this is
Five AI-written dossiers zipped under `4-outside-problems/`, dated Dec 19-22: fourth-moment work, a four-campaign session, Pauli quadrics, phantom codes and qLDPC codes. Ids below drop the prefix `F-outside-048-`. All claims are AI statements except 034, a quoted user instruction (unclear whether typed or pasted). Nothing was rerun.

## The algorithm, as this pack states it
It is not stated one way.
- Fourth-moment: a five-stage loop. Reduce by symmetry first; attack loose relaxations with counterexamples; certify exactly; encode in Lean; take hash receipts and minimality probes (001-006).
- Session dossier: probe menus, checked receipts, minimal probe sets and dual extraction (007).
- Pauli: the closest to a recovery method. Strip to an invariant core; find a fibre collision; add the observable that separates it, or prove none survives; certify (008-010). It cites CANON.md and SIDE_STUDY_PROTOCOL.md, not in this pack (011).
- qLDPC: a "strip-down" to basis-free objects (012). Phantom: a collision refutes recovery (013).

Moves shown in use: hand-building measure-zero cases that numerics miss (015); reading LP dual multipliers to find an analytic obstruction (035); turning a stalled proof into a counterexample (050).

## Items: problem, claim, status, correction, use of the algorithm
1. **Nine-mode Projection Harper.** Claimed closed through rank 24, sharp 8+8 case (019). Open: 1,307 splits (020). Use: symmetry reduction, integer certificates.
2. **Non-Gaussian stationary sheet** (Clifford). Claimed exact sheet at m=12 (021). Use: found where a majorization no-go stops.
3. **Shifted-odd fourth moment.** 256D case claimed proved (022); open from m=10 (023). Corrections: a 41/16 bound was false, now 13/5 (024); the 7-dimensional relaxation fails in 8 (025). Use: the failure forced new structure. Sources are not in the ZIP (017).
4. **Constant-one inequality.** A diagonal shortcut passed at m=6 and failed at m=8 (031, 032). The full inequality is not proved. Use: test one dimension up.
5. **Rényi conditioning (paper-09).** Forced entanglement below alpha=1/2, claimed (026). No correction seen. Use: not specific.
6. **Generalised bicycle codes.** All three readings claimed refuted (027, 028), with a joint-gcd repair (029). The "if and only if" wording looks stronger than the small cases shown. Use: split the conjecture into readings and collide each.
7. **Three-mode fermionic recovery** (3,4). Split case and 1D spans claimed closed (038). The Dec 19 ledger still listed them open (039). Use: probes, receipts, dual witnesses.
8. **Pauli quadrics**, four open problems of a named paper. Claimed resolved, e.g. no proper 5/17 sub-configuration (043). Next-plateau upper bounds are only conjectured optimal (044). Lean caught a backwards divisibility note (045). Three degrees were already in the literature (042). Use: the four-step collision loop (014).
9. **Phantom codes, subset Hadamard.** Claimed impossible for k of 3 or more (046). Corrections: depth 5 is not universal (047); locality 4 became 2 (048). Use: each obstruction forced the next repair; receipts internal only (049).
10. **qLDPC transversal non-Clifford.** A quarter-rate conjecture claimed falsified by a [[30,8]] code (051). The exact level-4 rate is open (054). Use: the stalled proof located it (050).
11. The session dossier also lists six refuted literature conjectures and a census of other suites. I wrote no claims for those.

## Contradictions and weak points
- **Numerics inside "unconditional" closures.** The three-mode work closes cases on Differential Evolution and LP minima (036, 037). The same dossier shows such a search missing real witnesses (016). The method file asks for no floating-point caveats (005). Read item 7 as numerically supported in those places, not proved.
- **qLDPC Lean state.** Theorem 15B was an unapplied patch, and later modules sat unmerged in /tmp (052). The same file says all 96 checks are clean (053).
- Several large Lean files did not compile and were quarantined (040). One brute-force proof had silently introduced sorryAx (041).
- A six-mode spectrum is written with seven entries (033). A count of 19 polynomials looks like it should be 18 (030).
- The qLDPC open-problems text keeps unfinished working ("Wait: check...").

## Latest
The Dec 21 dossiers are the main latest layer; some Pauli files are Dec 22. They supersede the Dec 19 ledger on item 7.

## Not read / not settled
I read all 3,314 pack lines. I did not check any proof, receipt or code. Most Lean, Python and chapter files the dossiers name are not in this pack.
