# Recheck of track3 (03_VORTEX_VACUUM_SUPERRADIANCE.md, track3_verify.py)

Independent recheck of what changed after review. I wrote none of it and edited nothing outside OUT/checks.

## Verdict: residual fixes needed (wording only; the mathematics of the revision holds)

## Script run
`PY track3_verify.py`, run from OUT/checks: exit 0, 588.5 s wall time (the machine was shared), `SUMMARY Track 3: 86/86 checks passed` (Part A 47/47, Part B 39/39). Apart from the runtime lines, the output matches the pasted block line for line (`recheck_track3_run.log`).

## What changed and how I checked it (`recheck_track3_independent.py`, `.out`)
- **Exponents in the records' outside part (V3b-rec, 12 values).** I recomputed them by a power series in cos(theta) (Gegenbauer form), which is neither shooting nor finite differences. All 12 match to 4.8e-7. The identities m0 ND = m1 DN = 1.69533019 and the second m0 NN root = m1 DD = 3.61178463 also hold. Confirmed.
- **Peak positions in the records' outside part with the wall r = 1, and the band count.** I used the method of particular solutions: a basis of j_nu(kR) P_nu(theta) from A, with the wall's zero value imposed by collocation (wall residual at most 1.6e-10). The eigenvalues k^2 agree with the finite-difference ones to within 0.005. The peaks differ from the h = 1/240 values by -0.0002 to +0.0023, and 7 of the 12 outside cases fall in [1/3, 1/2]: exactly the document's seven. The edge cases stay where they are: 0.3252 is out and 0.4928 is in. So 9 of 18 with the records' closures is confirmed (inside cases not rechecked), and 3 of 18 with the cap follows from the printed values.
- **What empties A (V3e).** The Rayleigh-quotient proof holds when read line by line: nu = 0 exactly when P is constant, m = 0 and every wall through A has zero slope. The series confirms every case. Correct.
- **Smoothness (V3a, V3a-sharp).** Read line by line: C^1 gives P_1 + o(r), and the e^(i m phi) projection of a polynomial of degree 1 is zero for |m| >= 2. So the field is O(r) for |m| = 1, which is sharp: x + i y = r e^(i phi) has |psi|/r = 1 and is not o(r). For |m| >= 2 it is o(r), and nothing faster is forced: r^1.1 e^(3 i phi) and r^1.1 e^(2 i phi) are C^1, with gradient sqrt(1.1^2 + m^2) r^0.1 -> 0 (2.0161, 1.6014, 1.2721 for m = 3, as printed). Correct.
- **Rotation and the trunk (Z5.1, Z5.2).** The four-part restatement is sound, and the old "ruled out" wording survives only in the history, where it is labelled. The defects are under findings 3 and 4.
- **Onset speeds for the reflector.** I solved D(omega, Omega) = 0 for real (omega, Omega) myself and confirmed that the top root grows just above and decays just below. Omega_c = 2.25313, 1.13806, 0.97631 and 0.69455 at eta = 0.5, 0.2, 0.1 and 0.05. The document gives 2.2531, 1.1381, 0.9763 and 0.6945. Confirmed. omega_c < m Omega_c at every value. The top root at rest (m = 1, eta = 0.2) is 0.28916 - 0.05514i, and at 1.25 Omega_c it is +0.02154i. Confirmed.
- The numbers in "In plain words": that section quotes none, so nothing there is unsupported. The numbers in the results sections all appear in the pasted output or follow from it, except the reviewer's figures, which are quoted as the reviewer's.
- Quotations of Will (W-099, and the W-095 sentence of 2026-11-11) match REPO/theory exactly.

## Dispositions of the major review findings
- A-F1 (the "opposite of a vacuum" sentence): fixed everywhere. The old wording appears only as a labelled quotation in "What failed", in V4b and in the review log. The replacement is right (V4-WALL-EXP, and the exponents above).
- A-F2 (the outside region was the full complement): fixed. The records' outside part is computed directly, the full-complement results are labelled, and the count is redone (confirmed above).
- A-F3 (the "exactly when" list): fixed and correct.
- A-F4 (the r^2 sentence): fixed and correct. The reviewer's "whatever abs(m)" is rightly not taken over, because x + i y is a counterexample.
- B-1 / P-1 (the Z5.1 argument): fixed. The rest is under findings 3 and 4.
- P-4 (a universal claim about binding): fixed. Everything is scoped to the one equation.
- P-8 (no lasting lit state, from one run): fixed in the text. A leftover remains in the script's check label (finding 7).
- B-6 was rightly not taken over as "eta <= 0.2", since Omega_c a = 1.138 > 1. But the lead does not carry the qualifier the reviewer asked for (finding 1).

## Planted errors (copies under OUT/checks, FIN first on sys.path)
| # | change | result |
|---|---|---|
| 1 | T3a mutant 3: cap zero-value quantity J^2/x^3 -> J^2/x^2 | caught: V4-CAP-INDEP (0.16); exit 1 |
| 2 | T3a mutant 4: exp(0.25 - gamma) -> exp(0.30 - gamma) | caught: V5-m0; exit 1 |
| 3 | T3a mutant 7: m = 0 zero-slope exponent 0 -> 0.3 (both regions' tables) | caught: V3-NU-SL, V3-EMPTY-IFF, V3-FD-EXP, V3-FD-EXP-REC, V4-NEG-N0; exit 1 |
| 4 | own: records' outside-part zero-value wall slope taken two cells off the wall instead of one | NOT caught (47/47). Peaks shift by at most 0.002 and the count stays 9 of 18. No check pins the records'-closure peak table against an independent method (finding 8) |
| 5 | T3b mutant 12: near-A m = 0 constant 2 pi -> 2.01 pi | caught: Z4-a; exit 1 |
| 6 | T3b mutant 13: angle derivative -> second derivative | caught: Z5-OP; exit 1 (but see finding 4) |

## Residual findings, most severe first

**1. Major: the plain words drop the mirror qualifier (B-6).** In the model's main case (eta = 0.2) the onset surface speed is 1.138, which is above the wave speed and outside the slow-turning reading. Only eta = 0.1 and 0.05 stay below it.
- Passage: `A partial mirror round it then lets a winding pattern grow once the rotation passes a definite rate.`
- Replacement: `A partial mirror round it that returns enough of the wave then lets a winding pattern grow once the rotation passes a definite rate. For the two less reflecting mirrors tried, that rate makes the body's surface move faster than the wave, outside the range where this slow-turning model is a fair reading; only the two most reflecting mirrors tried keep it slower.`

**2. Minor: Z3.4 and Z3.3 say more than the four values tried.**
- Passage: `and the surface moves slower than the wave only for eta <= 0.1.`
- Replacement: `and the surface moves slower than the wave at eta = 0.1 and 0.05 (and, in the reviewer's sweep, at eta = 0); it is faster at eta = 0.2, so the crossing lies between eta = 0.1 and 0.2 and was not located.`
- Passage (table, Z3.3): `onset at a definite rotation for a reflector that returns enough (checked at eta <= 0.5)`
- Replacement: `onset at a definite rotation for a reflector that returns enough (checked at eta = 0.05, 0.1, 0.2 and 0.5)`

**3. Minor: Z5-RING quotes a disagreeing reviewer number as support, and calls half the log-slope a "rate" of the ring total.** The top root at rest is -0.05514, confirmed here. The reviewer's -0.0202 differs by a factor of 2.7.
- Passage: `decays at rate -0.05592 with the body at rest (Im omega = -0.05514) and grows at +0.02149 at 1.25 Omega_c (Im omega = +0.02154). The reviewer's own leapfrog gives -0.0202 and +0.0215 for the ring-summed abs(u)^2.`
- Replacement: `decays with the body at rest and grows at 1.25 Omega_c; half the slope of its logarithm is -0.05592 and +0.02149 (Im omega = -0.05514 and +0.02154). The reviewer's own leapfrog gives +0.0215 above onset; its value at rest, -0.0202, does not match the top cavity root and is not used beyond its sign.`

**4. Minor: Z5-OP is worded as a test of the model, but it tests a helper (`dphi_spectral`) that only Z5-a uses.** The model code writes the factor (omega - m Omega) by hand, and other checks protect it (the reviewer's mutant 10).
- Passage: `*Z5-OP* is new and can fail: it checks that the body-frame operator built from the angle derivative gives the factor -i(omega - m Omega) used throughout.`
- Replacement: `*Z5-OP* is new and can fail: it checks that the spectral angle derivative used in Z5-a gives, in d/dt + Omega d/dphi, the factor -i(omega - m Omega) that the model code writes by hand; it does not test the model code itself, whose factor Z1-L-a, Z1-L-b and Z1-TD-* protect.`
- Script (check Z5-OP): change "used throughout" in its label to "written by hand in the model (the helper tested is used only by Z5-a)".

**5. Minor: the V4 picture mixes regions and has an exception.** "A sixth" is 0.158, from the full complement. The records' regions start at 0.225. In the full complement, with a zero-value surface and m = 0, the wall slope is also largest at A.
- Passage: `With no turning and zero slope on every wall through A it is strongest at A itself. Otherwise the peak sits anywhere from about a sixth to about seven tenths of the way down.`
- Replacement: `With no turning and zero slope on every wall through A it is strongest at A itself; so is the wall slope in the full complement with no turning and a zero-value surface. Otherwise the peak sits anywhere from about a fifth to about seven tenths of the way down on the records' regions, and from about a sixth in the full complement.`

**6. Minor: "five of the six" holds only with the records' closures.** With the cap closure, none of the six falls in the band.
- Passage: `On the records' regions the overlap is larger than the first version found: five of the six cases with a zero-value plane through A land in the band.`
- Replacement: `On the records' regions with the records' closures the overlap is larger than the first version found: five of the six cases with a zero-value plane through A land in the band (none of the six does with the cap closure).`

**7. Minor (script, check Z3-g): the old wording survives in the check label and so in the pasted output.** It reads "...; the rotation ends between omega_c and Omega_c; no lasting lit state". Change it to "no lasting lit state in this one run", and re-paste the output.

**8. Minor (script, the V4 records' closures): the peak table and the 9-of-18 count are checked only by grid convergence.** Mutant 4 shifts them by 0.002 and passes. My independent computation agrees to 0.0023 and gives the same band membership, so the numbers stand. Add a check that compares the records' outside-part peaks with a second method (for example the particular-solutions computation in `recheck_track3_independent.py`), with a tolerance of 0.005.

## Not checked
- The inside-region peaks with the flat base (0.386, 0.494 and the others).
- The V2 time evolutions.
- The Z1 and Z2 numbers, which did not change.
- The free-rotor run Z3-g.
- The first version's full-complement cap and box values.
