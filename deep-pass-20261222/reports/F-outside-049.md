# F-outside-049: four outside-problem dossiers

Claim ids below are short for F-outside-049-NNN.

## What the pack is

Zip contents from `4-outside-problems/`, archive date 2026-12-21. Everything is AI-written. There are no words from Billy. The four dossiers are quadratic easy coefficients, sporadic SICs, subset-transversal Hadamard, and qLDPC non-Clifford gates. "Proved" means the dossier says so. I did not rerun their Lean or Python.

## Problems, results, status, corrections

**1. Quadratic easy coefficients** (rotation-symmetric Boolean functions).
- Claimed: the conjecture holds for all n, then extends to every degree (009). Totals are 19,816 Lean lines and 182 theorems (021). A printed appendix formula is claimed wrong (010).
- Later corrections inside the dossier: semisimplicity refuted (011). The M+3 horizon refuted at M=8 (012). A witness extrapolated without checking failed and was replaced (013, 014).
- Open: P*(8) is 11 or 12 (015). P*(M)=M+3 is only a conjecture (016).

**2. Sporadic SICs.**
- Claimed: many group sectors closed, including an infinite family (026) and all odd root-of-unity phase cases (027). The main existence question is not settled (023).
- Falsified: the Galois-ring construction for d=9 (028).
- Open: parts of d=16 (029), d=9, and d=24.

**3. Subset-transversal Hadamard** (phantom codes, k>2).
- Claimed: no at block size 1, with escapes at block size 2 or more (034). Exact depth 5 or 7 (038).
- Falsified on the way: pairwise Hadamards do not generate the full group (037).
- Open: the minimum length at k=11 (046). Marked staged offline, not submitted (047).

**4. qLDPC transversal non-Clifford.**
- Claimed: weight, distance and rate bounds (048 to 050). The receipt reports all checks passed (052).
- No correction is recorded in the parts here.

## How the algorithm was used

This is the only material in the pack on the main question.

- **Quadratic dossier.** It names the Obelisk Algorithm as Split, Map, Force, Check, Repair (001, 002). Phases 12 and 13 also answer four "Canon questions": what are we fixing, what do we read, are targets separated, what certificate comes out (003 to 007). The test is whether the target is constant on each fibre of the reading. It is used to show collisions and repairs (006), and to turn a counting bound into non-recovery (008).
- **Sporadic SICs.** Obelisk is not named. The shape is the same. A coarse record merges two kinds of orbit, one probe cannot separate them, and two can (024, 025).
- **Hadamard.** A three-part loop is stated: exact formulation, attack by computation, then Lean (035). A failure's exact invariant becomes a theorem (036). "Obelisk collisions" appears only in an index table.
- **qLDPC.** No algorithm is mentioned.

My reading: in the quadratic work the heavy lifting is ordinary mathematics (matrix blocks, quotients, a gcd argument). The recovery theorem mostly certifies separations. The dossier does not show the algorithm producing those ideas by itself.

Nothing here changes the algorithm's definition. The latest form in this pack is the five words plus the four questions.

## Contradictions and weak spots

1. **L*(3).** The text says 5 (017). Table A says 6 (018). I computed it from the dossier's own Definition 4.1 with my own short script and got 6. I also got 2, 3, 6, 7, 8, 9, 10 for M=1 to 7. So the "5" is wrong, including where Open Problem 3 uses it.
2. **P* bound.** Stated for all M>=4 (019), but verified only through M=14 (020).
3. **Hadamard Theorem 4** claims CSS and non-CSS codes (041). The proof text doubts itself (039) and ends up arguing only the CSS case (040). Treat the non-CSS part as not shown.
4. **Hadamard Theorem 12** says length is divisible by 4 for all r>=3 (042). A later passage says the Reed-Muller weights are only divisible by 2 for r>=6 (043). My check agrees the general step fails: x1x2x3 + x4x5x6 in six variables has weight 14. Results leaning on it for large r (including Theorem 14's chain) need rechecking. The r=5 case is not affected.
5. **Sawtooth threshold** is given differently (044, 045). The index table gives a third form.
6. **SIC d=24** is called the first open rigid case (030), but the dossier's own list allows d=15 (031). I saw no stated reason excluding 15.
7. **SIC census** puts P1 x WH(4)^2 in the d=16 row. By the dossier's own dimension rule that group is d=32.
8. **qLDPC proofs** contain unfinished working, for example a question about what the Lean gate condition says (051). The prose proofs are not clean. The Lean file is not in this pack.

## Missing and not settled

- Lean files, Python verifiers and JSON indexes are cited but not in the pack. Some live only on the Mac (032).
- Outward-facing payloads were scrubbed of "internal terminology" and attributed to Antigravity (033). So a public version may not mention Obelisk.
- I did not check the cited papers, their arXiv numbers, or novelty. One qLDPC entry labels arXiv 2612.00424 as November 2026, which does not match the number.

## Reading

Every line of the pack was loaded and read in order. Three stretches got only light attention: the 25 near-identical lemma rows T-089 to T-113, the 95-row Lean index in the SIC dossier, and the Lean theorem tables of the quadratic compendium. The pack ends at the last Hadamard conjecture (CONJ-06), a depth bound of 7 for the whole group. It is open.
