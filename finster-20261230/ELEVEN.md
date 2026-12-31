# The ten words are the exact minimum over all points

Agent-written, 2026-12-30. This follows `TEN.md`. Labels: [Lean] = machine-checked proof. [exact] = checked in exact numbers a + b√2. [cells] = computer proof that covers every case. [obl] = decided by the Obelisk language. [paper] = my hand proof. [script] = numerical only. [source] = Finster's text.

Setting: two cells (ℂ⁴, spin dimension 2). A point is any operator that Finster allows: at most two positive and at most two negative eigenvalues. Nothing is assumed about its shape.

## Result

Write S for Finster's causal action and T for his size ∬|xy|². His numbers use trace 1.

> **Theorem.** Every universe on two cells with average trace 1 has S + T/8 ≥ 17/640. Equality holds only for the ten words, with equal weights, up to a change of basis.

> **In Finster's own form.** Fix the average trace and demand T ≤ 9/80. Then the least causal action is exactly **1/80**, and only the ten words reach it.

"Every universe" means every probability measure: any number of points, any weights, also continuous ones. In the units of the earlier reports (trace 4, κ = 1/8) the number is 6.8.

The floor in `TEN.md` for all points was 93%. It is now 100%. The theorem of `TEN.md` and the bounds of `NINE.md` are special cases of this one.

**Why this matters.** The numerical paper on this case says that "only very few examples of exact minimizers are known" and that for spin dimension 2 "there are hardly any analytic results". [source: arXiv:2201.06382, §1 and §4] That paper conjectures, for many points, that the minimizers are close to "discrete Dirac spheres". The ten words are one: the points ±e₁ … ±e₅ on the 4-sphere, with τ = √2. So at the bound 9/80 a discrete Dirac sphere is the exact answer, with ten points. I did one literature search and found no earlier exact minimizer for this case. That is not a proof that none exists.

## How the algorithm gave it

**1. Admissible.** All points. Divide x − 1 by its length. What is left has three free numbers: w (inverse size), ξ (how far the two pairs are apart) and δ (the offset: the pairs are not centred on 1).

**2. What survives.** Two identities do the work: tr X³ = 3δξ and tr X⁴ − ¼ = ξ² + δ² − δ⁴. [Lean: `trace_three`, `trace_four`]

**3. The collision.** Two descriptions of the same space did not agree. Mine was too large: it allowed offsets that no operator has. The missing condition is (w − 2δ)² + 2δ² ≤ 1. [Lean: `region`]

**4. Do they disagree on something required?** Yes. 620 of the conditions that I had put on K came from points that do not exist. I removed them.

**5. The least repair.** One more number for each point: the offset δ. K then uses w, ξ, δ and tr X³.

**6. Compose.** The bound holds for pairs. A positive kernel carries it to all sets, and then to all measures.

## The proof

1. **Exact.** A kernel K equals the action at the three word relations, with zero slope in all directions. K − V is positive and vanishes on the words. Six matrices, up to 100 × 100, in numbers a + b√2. [exact]
2. **Near the words** (within 0.01): slack ÷ distance² is positive in all six directions. 67,498 cells, with a bound for the rest of the power series. [cells]
3. **Everywhere else:** all 320,400 pairs of boxes, 279,442,789 cells. [cells]
4. **All measures.** A measure is a limit of its parts with bounded points, and the action is never negative. [paper]
5. **Only the average trace is fixed.** [Lean: `average_trace`]
6. **From S + T/8 to "least S with T ≤ 9/80".** [Lean: `constrained`]
7. **Only the ten words.** The slack is zero only at the three word relations. So every point is 1 ± √2·Γ, and two points are equal, opposite or anticommuting. ℂ⁴ holds at most five such Γ. With weights p the sum is 2 + 48·Σp², which is least for ten equal weights. [paper, from the strict inequality in 2 and 3]

## Holes that I found and closed

I reread the cell checker line by line before the final run. It had three gaps, all in the bounds for the sign correction:

- a wrong sign at box corners outside the real region;
- a curvature bound that forgot that one coefficient can change sign;
- a case where the split point τ lies above the lower end of the S range.

I fixed them first. The final run uses the corrected checker.

The checker also refused two earlier K of mine. Each was too large in one thin spot, by 0.00003 and by 0.0003. My random tests had missed both spots. One of them was about 2 in a million of the edge where it lies. So the sampled tests alone would have given a false "proof".

## The shortcut in the checker, written out

*Added on 2026-12-30, corrected later the same day. The first text of this section was wrong: it used the pair inequality for the two largest sizes. The pair inequality in `FOUR.md` is about the products r₁r₄ and r₂r₃. The checker always used the right form. So the two full runs and the theorem do not change. Only this written argument, `worst.py` and `Worst.lean` changed.*

In many boxes the checker tests only the smallest possible S, that is S = 4√D. This is allowed if the slack grows with S. The checker bounds the slope of the slack. But the slack uses the worst set of eigenvalue sizes, and that set changes with S. So one more thing is needed: the worst value must not jump.

Take sizes r₁ ≥ r₂ ≥ r₃ ≥ r₄ ≥ 0 with sum S. The products r₁r₄ and r₂r₃ both lie between T₂ and T₁, and they multiply to Z = T₁T₂. Write ρ = √T₁. The penalty is P₂e₂ + P₃e₃. The checker makes sure that P₂ > 0, and that P₂ > |P₃|S when P₃ < 0.

Let t be the larger of the two products and u the smaller one. Let S/2 + x be the sum of the pair with product t. **x can have either sign.** Then e₂ = t + u + S²/4 − x² and e₃ = (t + u)S/2 − x(t − u). The Lean names are in `eleven/Worst.lean`.

1. **P₃ ≤ 0.** We can take x ≥ 0. [Lean: `swap_neg`] At fixed x the penalty grows with t. [Lean: `grows_neg`] So raise t until the pair is equal or t = T₁.
2. **P₃ > 0.** If x > 0, lower x to 0, or until the pair is equal. [Lean: `falls_pos`] For x ≤ 0 the penalty grows with t. [Lean: `grows_pos`] So again we end at an equal pair or at t = T₁.
3. **Case a, an equal pair r, r with r ≤ ρ.** The best r is min(root, ρ), where root is the largest solution of 3r + Z/r³ = S. [Lean: `case_a_up`, `case_a_down`]
4. **Case b, t = T₁.** The best x is ζ/2 with ζ = −P₃(T₁ − T₂)/P₂, of either sign. [Lean: `free_x`] So the penalty keeps the term P₃²(T₁ − T₂)²/(4P₂) for both signs of P₃. If S < 4ρ − ζ, that x is not allowed, and the end value is case a with r = ρ. [Lean: `free_x_end`] If S ≥ 4ρ − ζ, then root ≥ ρ. [Lean: `root_beyond`]
5. **No jump.** The root moves continuously with S. At S = 4ρ − ζ, case b has the same value as case a with r = ρ. At S = 4√D all four sizes are equal, and case a gives exactly that value. [paper]

So the worst value is continuous, and between the joins its slope is the one that the checker bounds. If that slope is positive, the slack is least at S = 4√D. [paper; `eleven/worst.py` tests the form above and the form in `bulk.c` on 4 million random sets of sizes: no violation. The first text of this section fails in 112,194 of them.]

## The four questions

- **Forced:** radius √2, offset 0, ten points, equal weights, the value 1/80.
- **Supplied:** Finster's action, ℂ⁴ with spin dimension 2, the trace, and the size bound 9/80 (or κ = 1/8). The numbers in K come from a search, but the proof does not use that.
- **Minimum repair:** one number per point, the offset.
- **Next irreducible step:** the size bound. At other bounds other sets can win. The question is for which bounds the ten words stay the minimum.

**Be careful with the meaning.** Obelisk's ten words come from its own primitives. Finster's principle picks the same ten points, but only after someone chooses the size bound. Nothing here derives 9/80.

## Checks

- `python3 allpoints.py kernel_all.json` runs the whole proof (about 90 minutes on 4 cores). With `quick` it runs steps 1 and 2 in 15 seconds.
- `python3 allfloat.py kernel_all.json` is a separate test on real 4 × 4 matrices: 200,000 random pairs of every type, no violation. K equals the action at all 100 pairs of words to 10⁻¹³.
- `python3 direct.py 1` does not use K. With Finster's own formulas the ten words give S = 1/80 and T = 9/80 to 12 digits. Eight downhill searches from random universes stopped at 1.06 to 1.18 times the bound, never below it. They did not find the ten words by themselves. [script]
- A second build with strict arithmetic proved another sample: 5,340 of 5,340 pairs.
- Step 1 rejects a K in which one number is changed by 10⁻⁹.
- `python3 rounding.py kernel_all.json` measures the rounding error in `bulk.c` (1 minute). It compares the same cells in double and in 80-bit arithmetic: 18,493 cells, largest difference 6·10⁻¹³. The threshold is 10⁻⁸. The proof loop itself, in 80-bit arithmetic, closed 100 of 100 spread pairs of boxes. [script]
- The bounds inside the checker were tested against true values: 5,734 boxes for the general bound and 6,872 for the surface bound. No violation. [script]
- The checker has one shortcut: where the slack grows with S, it checks only the surface S = 4√D. The slope is bounded on the same boxes. [paper + cells]
- `7_constraint.obl`: S and T of the ten words from counting alone. 22 judgments, 20 `prove` and 2 `refute`. A false claim was rejected. [obl]
- `AllPoints.lean` (5 theorems), `Meas.lean` (2 theorems) and `Worst.lean` (13 theorems): exit 0, no `sorry`, standard axioms.

**Not machine-checked:**

- The split into pieces of U(4), the pair inequality of `FOUR.md` and the same-sign lemma of `NINE.md`, as before.
- The derivation of the curvature bounds in `bulk.c` and `local6.c`.
- In the shortcut above: how the Lean pieces fit together, and step 5.
- The rounding error. For the corner values in `bulk.c` the worst case is 6.5·10⁻¹⁰, and the threshold is 10⁻⁸. For the curvature part I only measured it. `local6.c` was not measured; its threshold is 10⁻⁵. (Corrected on 2026-12-30: the first version said 10⁻¹⁰ for all of it. That was too small.)
- Steps 4 and 7 above, and the step that joins the parts.

**Checked by a second Claude session** (2026-12-30), on another machine:

- The whole computer part again, from the same files: 320,400 of 320,400 pairs of boxes proved.
- The Lean files and the `.obl` file.
- By hand, four parts of `bulk.c`: the surface bound, the slopes, the multipliers and the sign correction. It found no error.

No person has checked this yet.
