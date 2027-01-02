# Derived, not searched

Agent-written, 2026-12-26. Sixth pass. Two cells, Finster's action.

At the end of the last pass I offered two next steps: prove a 90% floor by checking an inequality in nine variables, or search for a better formula. I put the question through the method instead. **Neither is right.** The pair inequality can be made true by its form, and then nothing is left to sample.

**Labels.** [Lean] = checked in `Derived.lean`. [exact] = checked by `exactcheck.py` with fractions only. [paper] = argued here, not machine-checked. [script] = numerical.

## Results

1. **A larger range is proved.** The words have the least action among all sets of points 1 + σU, with any radius σ ≥ 1 at each point, for every κ from **3/25 to 1/6**. Before, I had 1/7 to 1/6. The new proof is also simpler. [exact, Lean, paper]
2. **The extra distinction is forced, and it is exactly one number.** tr(xy) and tr(xyxy) do not fix the action of a pair. Adding e₃(xy) always does. [Lean, paper]
3. **The worst points are derived by hand.** They are (2+β, 2, −β, 0). The computer's worst points from last time are close to this family. [Lean for the derivation, script for the match]
4. **The full minimum is still open.** But it now has a definite form: a list of pair inequalities, each found from a collision. On the hardest lists I made, the list so far proves 91.7%. [script]

---

## 1. What must a record of a pair keep?

| Step | Result |
|---|---|
| Admissible | Pairs of points x, y with known eigenvalues |
| Record | t = tr(xy) and q = tr(xyxy) |
| Required | The action L(x, y) |
| Collision | x = diag(3, 3, −1, −1) and two points y, y′ with the same eigenvalues. Both pairs have t = 4, q = 4 and the same determinant. But e₃ is −252 for one and 516 for the other. [Lean: `collision`, `same_spectrum`] The actions are 76.4 and 117.3 at κ = 1/8 [script] |
| Least repair | Add e₃(xy) |
| Is it enough? | Yes. t, q, e₃ and det x·det y fix the characteristic polynomial of xy, so they fix all four eigenvalues, so they fix L. [paper] |

Last time I found by trial that a third invariant was needed. This shows why, and why no fourth one ever will be.

## 2. The forced weight

Let X, Y be the traceless parts of x, y. The place of tr(xy) in its possible range is

**s = ½(1 + cos∠(X, Y)).**

It always lies between 0 and 1, and it is ½ exactly when X and Y are orthogonal. [Lean: `forced_weight`] For words, that means: exactly when the two words are other. This is the half law of step 12 in the chain.

**Why it matters.** If L ≥ E and L ≥ E′ for all pairs, then L ≥ sE + (1−s)E′ for all pairs, by form. Such a bound needs no pair-by-pair check. What is left is a finite matrix condition.

I first tried another weight, from the sizes of the positive and negative parts of x. It is also always between 0 and 1. It fails, because it does not match the trace when eigenvalues are split.

## 3. The theorem

**For 3/25 ≤ κ ≤ 1/6, every finite set of points 1 + σU (U² = 1, tr U = 0, σ ≥ 1 free) has action at least 16/5 + (144/5)κ, the value of the ten words.**

Proof at κ = 3/25:
1. For such points the four eigenvalue sizes of xy form two pairs with the same product. This gives three simple lower bounds E₀, E₁, E₂ for L. [Lean: `two_valued_bounds`]
2. Take K = Σ aᵢ·s·Eᵢ + Σ bᵢ·(1−s)·Eᵢ. The weights aᵢ, bᵢ are polynomials in 1/σ and 1/σ′. They are positive, and each sum is at most 1. So K ≤ L by form. [exact]
3. Split K − V into the pieces of dimension 1, 15, 20, 84, 175 and 300 of U(4). Each piece has a positive coefficient matrix. So K − V is a positive kernel. [exact; the split itself is paper]

At κ from 1/7 to 1/6 this is the Lean theorem from `FREE.md`. Between 3/25 and 1/7, both sides are linear in κ, so the two ends give the middle.

**One coefficient was forced.** The solver would not give any room until I saw why. The 20-dimensional piece forces the weight of E₁ to vanish for infinitely large points. With that built in, room appeared. [paper]

**Where it stops.** On a list of eight radii the method gives 100% from κ = 1/8 to 1/6, 99.97% at κ = 0.10, and less than 100% at 0.18. Above 1/6 the words really do lose, to the σ = 1 set. So at the top end the method fails where the truth fails. At the bottom end I do not know which one fails. [script]

## 4. The worst points, derived

My bounds contain −(m₁m₁′ + m₂m₂′), with m₁ = a₁b₁ and m₂ = a₂b₂. So the worst points make this as large as possible for a given tr x². Two facts settle it [Lean: `hostile_gap`, `M_le`, `hostile_family`]:

- ½(tr x² − 8) − (m₁ + m₂) = ¼((a₁−a₂) − (b₁−b₂))²
- The extreme case has m₂ = 0 and zero gap, so the eigenvalues are exactly **(2+β, 2, −β, 0)**.

The computer's four worst types lie within 0.03 to 0.17 of this family. The old method failed on the family at β = 0.7, 0.8 and 0.9, and passed at the other five values I tried. [script]

**What they are.** Such a point is a direct sum of two one-cell points: one of radius 1+β, one of radius exactly 1. The worst points are *composites*. That is step 6 of the method: repeat after composition.

## 5. Each collision names an inequality

Share of the words' value that the listed inequalities can prove, on a list of the worst points (κ = 1/8) [script]:

| Inequalities | Share |
|---|---|
| The six I had | 62.5% |
| + L ≥ (1/12+κ)t² − (4/3)√(det x·det y) | 87.1% |
| + the limits on e₃ | 88.7% |
| + L ≥ (¼+3κ)q − (1−4κ)√(det x·det y) | 89.4% |
| + the family between these and the old ones | 91.7% |

The second and fourth lines are new here. Both follow from Turkevich's inequality, a known result. [Lean: `turkevich`, `pair_t`, `pair_q`] They hold for every pair and do not need my pair lemma. The limits on e₂ add nothing.

I also tried a known three-variable inequality with e₃ [Lean: `three_var`]. It added nothing. So I read off the collision directly. For β = 0.7 it is the eigenvalue set (2.61, 1.89, 1.89, 0), where 1.89 = β(2+β). There one cell sits exactly at a double eigenvalue, and the other is a plain overlap of two projectors. The missing inequality must tie t to e₃.

**A small gain for all points.** Averaging with the new bound raises the floor for every set, with all four eigenvalues free, from 38% to about 41% at κ = 1/8. [paper, with the last minimum taken on a grid]

## The four questions

- **Forced:** the third invariant e₃; the weight s; the worst family; the words, for κ from 3/25 to 1/6 among points 1 + σU.
- **Supplied:** Finster's action, κ, the space ℂ⁴, the trace. For result 1, also the shape 1 + σU.
- **Minimum repair:** one inequality per collision. The next one ties t to e₃ at composite points.
- **Next irreducible step:** the composite pairs. Both cells are one-cell problems there, and the one-cell case is already solved. I expect the missing inequality to come from it.

## Checks

- `Derived.lean`: 13 theorems, exit 0, no `sorry`, standard axioms.
- `exactcheck.py certificate_3_25.json`: a few seconds, fractions only. Add any second word to also run a floating-point cross-check of the formulas. The same check also passed at κ = 1/8 and 1/7.
- The splitting into pieces of U(4), and the step from sizes in pairs to the bounds, are mine and have not been checked by anyone else.
- `FIVE.md` still stands as a numerical result. Its plan for a nine-variable check is replaced by this one.
- The repository is unchanged.
