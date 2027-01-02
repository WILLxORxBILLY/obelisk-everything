# Going for the full minimum

Agent-written, 2026-12-26. Fifth pass. Two cells, Finster's full space, all four eigenvalues free.

**The full minimum is still not proved.** This pass found why the earlier method could not finish, repaired it, and got close by computer. Everything here is a numerical result unless it says otherwise.

**Labels.** [script] = numerical, not a proof. [paper] = proof written here, not machine-checked.

## Results

1. **My last method was too weak.** `FOUR.md` said the known facts were enough on every list I tried. Harder lists broke that. [script]
2. **The repair is small.** It needs one more ingredient of degree 3 and one more limit on pairs. After it, 160 hostile lists of 5 to 7 point types all give the words' value again, within 0.0022, at three values of κ. [script]
3. **One formula for the whole space now gives 97.7% of the words' value.** The best simple formula before the repair gave about 88 to 97%, and could not have reached 100%. [script]
4. **One of these formulas is written out in full.** `kernel90.json` holds it and `kernelcheck.py` tests it. It gives 89.7%. The best floor with a proof is still 38% at this κ. [script]
5. **No set better than the words turned up.** About 250 direct searches ended at the words or higher. [script]

## 1. How the method works

Look for a function K(x, y) with two properties:
- **K ≤ L** for every pair of points.
- **K − V is a positive kernel**: its double average over any set of points is at least 0.

Then every set of points has action at least V. If V is the words' value, the words are the minimum. So the full claim comes down to finding one such K.

I build K from simple functions of the eigenvalues of xy, with coefficients that depend on x and y.

## 2. What was wrong

For degree 3 there are three independent functions of the eigenvalues of xy: h₃, s₂₁ and e₃. I had used only two combinations of them, because then the pair test needs just tr(xy) and tr(xyxy).

I found the problem by letting the search choose the worst point types. With 8 such types, and with completely free coefficients, that version stops at 7.26. The words have 7.31 (κ = 1/7). So no choice of formula could have closed the gap.

The worst points have one eigenvalue equal to zero, for example (2.65, 2.05, −0.70, 0).

## 3. The repair

**One more ingredient.** Use all three functions h₃, s₂₁, e₃.

**One more limit on pairs.** [paper] For k = 1, 2, 3, let xₖ and yₖ be the lists of all products of k different eigenvalues of x and of y. Then eₖ(xy) lies between the oppositely sorted and the equally sorted sum of products of xₖ and yₖ. Reason: eₖ(xy) = tr(Λᵏx·Λᵏy), both factors are Hermitian, and this is von Neumann's trace inequality.
For k = 3 this matters most. If x and y each have a zero eigenvalue and two positive ones, then e₃(xy) ≥ 0. So xy cannot have three negative eigenvalues. My earlier test allowed that.

**Effect on the worst single types**, as margin above the words at κ = 1/8:

| Point type | Before | After |
|---|---|---|
| (2.65, 2.05, −0.70, 0) | −0.04 | +0.31 |
| (2.79, 2.09, −0.88, 0) | −0.18 | +0.40 |

**A better κ.** I moved from κ = 1/7 to κ = 1/8, where there is more room. The words have action 6.8 there. `FOUR.md` already proves that they satisfy Finster's Euler–Lagrange condition at that κ.

## 4. One formula for all points

A list of point types is only a test. The proof needs coefficients that are functions on the whole space. I used polynomials in three numbers that describe a point: its trace, the sum of the sizes of its eigenvalues, and one product term. Every run was then attacked with new random points over the whole space.

| Coefficients | Value | Share of the words | Status |
|---|---|---|---|
| constants | 3.09 | 45% | early run, lighter sampling |
| degree 1 (4 functions) | 6.23 | 91.6% | four clean rounds of new points |
| 6 functions | 6.64 | 97.7% | four clean rounds of new points |
| degree 2 (10 functions) | about 6.70 | about 98.6% | one clean round only |
| **degree 1, written out in full** | **6.1025** | **89.7%** | **passes the separate check** |
In the first four rows one part of K is not written as a formula. It is defined as the largest value that the pair test allows. In the last row everything is explicit. A larger explicit version, at about 95%, still fails the separate check at rare far-away points, so I left it out.

The value rises with each added function. I have not seen it reach 100% on the whole space. On finite lists it does.

## 5. Direct search for a better set

I also minimised the action directly, with free matrices and free weights.

- κ = 1/7: 176 starts. Every reported result was at the words (7.3143) or above. Most fell into the σ² = 1 set, at 7.5429.
- κ = 1/8: 70 starts. The least value was 6.8006, which is the words. Most others ended at 7.2 or 9.0.

The words are easy to miss. Only starts near them, or with their eigenvalues fixed, found them. So this search is weak evidence by itself: another set with a narrow valley could be missed too.

## 6. What is left for a proof

1. **Close the last 2%.** The value must be exactly the words' value, not close to it. That needs functions that fit exactly at the words.
2. **Turn it into a proof.** K ≤ L must hold for all pairs. That is an inequality in nine variables: three for x, three for y, three for the eigenvalues of xy. Sampling does not prove it. It needs exact arithmetic or guaranteed bounds, and I have not started that.

I think step 1 is likely to work. Step 2 is the hard one.

## Checks

- `kernelcheck.py` uses only real matrices and the written formula. It shares no code with the search, except that the search also uses its random points. Run: `python3 kernelcheck.py kernel90.json`. It takes about one minute.
- On four runs, about 5 million random real pairs plus directed searches, the least slack of L − K was +0.0044 (relative). The positivity test passed each time.
- The check earned its place. It found far-away points that my own search had missed, and it rejected an earlier 94% version of the formula.
- `FOUR.md` now has a correction in its Section 5. Its Sections 1 to 4 are not affected.
- No Lean in this pass. The repository is unchanged.
