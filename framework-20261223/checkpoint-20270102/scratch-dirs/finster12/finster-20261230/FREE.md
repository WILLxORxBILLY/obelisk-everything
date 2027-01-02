# The radius comes from the action: two cells

Agent-written, 2026-12-26. Third pass. It takes the best open target of `FORCED.md`: two cells with the eigenvalues no longer fixed.

**Labels.** [Lean] = proved in `FreeRadius.lean`. [paper] = argued by hand. [script] = numerical check, not a proof.

## Result

**Proved, with one limit.** Take points x = 1 + σU on ℂ⁴. U is any Hermitian matrix with U² = 1 and trace 0. The radius σ ≥ 1 is free and can differ from point to point. Then, for every constant κ from 1/7 to 1/6:

1. **The bound.** action ≥ 16/5 + (144/5)κ. [Lean: `free_radius`]
2. **It is reached.** The ten signed words of five mutually other words, at σ² = 2, have exactly this action. [Lean: `words_data`, `words_reach`]
3. **The radius is forced.** For κ below 1/6, any set of points that reaches the bound has σ² = 2 at every point. [Lean: `radius_from_action`]
4. **So the words are forced.** At σ² = 2 the earlier uniqueness result applies: the only least-action sets are these ten words, with equal weights, up to a change of basis. [paper + Lean]

In `FORCED.md` the radius needed two demands: a causal record and least action. **Here least action alone is enough.** Nothing about causal classes is used, and the number 2 is not put in.

**The limit.** Each point here has two different eigenvalues, 1 + σ and 1 − σ, each double. Finster's full space also allows four different eigenvalues, a₁ ≠ a₂ and b₁ ≠ b₂. **That full case is not proved.** See below.

---

## The algorithm

| Step | Result |
|---|---|
| Admissible | All points 1 + σU, all σ ≥ 1, all weights |
| Record | The action, with the multiplier κ on the boundedness term |
| Question | Which radius does a least-action set have? |
| Collision | At κ = 1/6 the ten words at σ² = 1 and at σ² = 2 have the same action, 8. So the action cannot choose there |
| Separation | Below 1/6 the two values differ, and σ² = 2 is lower |
| Forced | σ² = 2, then the ten words |
| Supplied | Finster's action, the complex space of dimension 4, the fixed trace, and κ in the window |

## How the proof works

1. **Reduce to one κ.** The action is a straight line in κ. If the mean of σ² is at most 2, a short estimate gives the bound for all κ ≤ 1/6. If the mean is at least 2, the bound at κ = 1/2 is also easy. So the case κ = 1/7 gives the whole range.
2. **Remove the matrices.** For each pair, the action is at least a mixture of three simple expressions. The mixture weights depend only on the two radii.
3. **Average.** The mixture contains the angles only through three quantities. Each has a floor when you average over all pairs. The third floor, for the cubic term, is new here. It is an explicit sum of squares.
4. **Finish with polynomials.** What is left is four small matrices that must be positive, and five polynomial inequalities in two variables on a square. The computer found the polynomials. Lean checks them with exact whole numbers.

A quadratic comparison is not enough. The cubic term is necessary for this method [script].

## What Lean does not check

- The four eigenvalues of xy come in two pairs, given by two angles between U and V. This is the standard two-projection theorem. I used it on paper. A script compared both sides on 20,000 random pairs (largest difference 10⁻¹²).
- Point 4 above, the step from σ² = 2 to the words, is on paper, with its key step in Lean (`rigid`, in `Forced.lean`).

The file has no `sorry` and uses only the three standard axioms.

## One mistake caught on the way

My first exact certificate, at κ = 1/8, passed every check in Python. It was wrong. I had misread one constant in the cubic floor (1 where the true value is 6/7). I found it when I wrote that floor out for Lean. The final proof uses 123/148, which Lean proves. This is why the range starts at 1/7 and not at 1/8.

---

## Four different eigenvalues: still open

> **Update, later the same day.** The pair step for four eigenvalues is now solved, and the words are proved to satisfy Finster's Euler–Lagrange condition on the full space. See `FOUR.md`. The full minimum is still open.

You asked for free eigenvalues. This is the part I could not finish.

**What stops the proof.** With two double eigenvalues, a pair of points is described by two radii and two angles, and the angles drop out. With four different eigenvalues, a pair needs 15 numbers and nothing drops out. The mixture trick in step 2 fails there.

**What the numbers say** [script]:

- I tested the same kind of cubic comparison on four batches of 12 point types with four free eigenvalues, at κ = 1/10, 1/8 and 1/6. Each time the bound came out equal to the words' value.
- I then asked for one formula that covers all points at once, at κ = 1/7, with a target of 95% of the words' value. It passes 900,000 random pairs. A directed search over 46,400 starts still finds pairs where it fails by a small amount: 0.07, where the words' value is about 7.3. At 98% the largest failure found is 0.19.

So I found no sign that the statement is false, and I do not have a proof. I would call it a well-supported conjecture.

## The range of κ

- **Above 1/6** the statement is false: the ten words at σ² = 1 have less action (at κ = 0.18: 8.256 against 8.384). [script; exact values by hand]
- **Below 1/7** I expect it to hold down to about 0.03. On a grid of radii and angles, the same kind of comparison gives the exact value at κ = 0.06, 0.1 and 0.125 [script]. The short proof above does not reach that far.

## Forced and supplied now

| Item | `FORCED.md` | Now |
|---|---|---|
| Radius σ² = 2, two cells | Forced by the causal record plus least action | Forced by least action alone, 1/7 ≤ κ < 1/6 [Lean] |
| Splitting of the eigenvalues (a₁ = a₂, b₁ = b₂) | Supplied | **Still supplied** |
| κ | Supplied, window about 0.03 to 1/6 (conjecture) | Supplied, window 1/7 to 1/6 (proved) |
| Finster's action, dimension 4, trace | Supplied | **Still supplied** |

## Next

1. **Four different eigenvalues.** Adding a little weight on a point near the words with split eigenvalues costs action at first order [script]. So the danger is not close to the words. What is missing is a bound that covers all splittings at once.
2. **Widen the range of κ** below 1/7.

## Files

- `FreeRadius.lean`: the proof. 130 theorems, most of them small steps. Lean 4.15.0 with Mathlib.
- `numcheck.py`: independent check of the angle formula, a blind search with free radii, and the values above. The search never went below the bound. It usually ends at the σ² = 1 words, which are higher.
- The repository is unchanged.
