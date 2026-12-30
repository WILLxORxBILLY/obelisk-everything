# The missing step, solved. The whole space, proved to 93%

Agent-written, 2026-12-28. This follows `EIGHT.md`. Labels: [Lean] = machine-checked proof. [exact] = checked in fractions. [cells] = computer proof that covers every case, with a bound for the rounding error. [obl] = decided by the Obelisk language. [paper] = my hand proof. [script] = numerical only.

The setting is the same: two cells, κ = 1/8, any finite set of points. The ten words have action 6.8.

> **Corrected on 2026-12-28.** The first version of `forced.c` had a hole: it could skip a check on cells that lie across S = 4ρ. I fixed it and ran both proofs again. Both results stand. The numbers below are from the corrected run.

## Results

**1. The open step of `EIGHT.md` is done.** It was the case where each point has one cell at radius 1. There my inequalities stopped at 97.8%. Now:

> **Every finite set of such points has action above 6.8. So no such set does as well as the ten words.**

I looked for the real minimum of this case. The least value found is 7.2. [script] That is the value of the ten words shrunk to radius 1: (24 + 0 + 8·6)/10 = 7.2.

**2. All points, all four eigenvalues free:**

> **Action ≥ 6.324 = 93% of the ten words.** In `EIGHT.md` this was 87%.

The action does not go down when κ goes up. So 6.324 is also a floor for every κ above 1/8.

**It is still open whether the ten words are least among all points.** The gap is now 93% to 100%.

## How the algorithm gave it

**1. What is admissible.** The spectrum of xy: four numbers with product ≥ 0, real or in complex pairs. When both points have a cell at radius 1, one of the four is 0. Three are left.

**2. What survives.** My old inequalities saw two records of the spectrum: t (the sum) and q (the sum of squares).

**3. The collision.** The language found it: (−5, −1, 0) and (−4, −3, 1). Both have t = −6 and q = 26. Their sizes add to 6 and to 8, so their actions differ. [obl; Lean: `collision`]

**4. The least extra record.** It is e₃, the third invariant. On the bank of 176 spectra, t, q and e₃ recover the action. Drop any one of the three and it fails. [obl]

**5. Put it in.** With e₃ in the kernel K, the numbers pass 100% in this case. [script] But now K ≤ L must hold for every spectrum, and that has too many variables. Two reductions remove them:

- **Signs are free.** L sees only the sizes of the eigenvalues, not their signs. [obl, on a bank of 84] One exact identity writes K at any signs as a mix of K at "all plus" and K at "all minus", minus a remainder. [Lean: `poles_identity`] Under simple conditions on K the remainder cannot hurt, up to one correction term. So only the two ends need a check. [Lean: `cross_le`, `size_bound`, `signs`, `corr_le`]
- **The worst spectra are forced.** At the two ends, the worst case is always one of two kinds: two equal eigenvalues, or one pair with its product at the top of its range. This holds for every K that meets one simple condition, which the cells also check. [Lean: `forced`, `join`, `e2_grows`, `all_equal`]

**6. Repeat.** What is left has seven variables at most. The computer proves it on cells.

## A gap that I found and closed

The sign step pairs eigenvalues of the **same sign**. The pair inequality in `FOUR.md` pairs them by **size**. If xy has two positive and two negative eigenvalues, these can be different pairs. So one more lemma was needed. Write top = m₁m₁′ and bot = m₂m₂′ as before.

> **Lemma.** If xy has two positive and two negative eigenvalues, the product of the two positive ones lies between bot and top. The same holds for the two negative ones.

*Proof.* [paper; the marked steps are in Lean] Assume no eigenvalue of x or y is 0. The rest follows by continuity.

- Let R₊ and R₋ be the spans of the root vectors for the positive and the negative eigenvalues. Counting signs shows that the form ⟨v, yv⟩ has one plus and one minus on each. [Lean: `signature_rule`]
- Take the unitary position of y that makes the positive product ab largest.
- If a = b, then R₊ holds an eigenvector with ⟨v, yv⟩ = 0. Step A of `FOUR.md` gives ab = a² ≤ top.
- If the two negative ones are equal, Step A gives c² ≥ bot. All four multiply to top·bot, so ab ≤ top. [Lean: `partner_le`]
- Otherwise all four are simple, so the first change of log(ab) is 0 in every direction. This says that the projection P onto R₊ along R₋ commutes with y. Then P is Hermitian and also commutes with x. [Lean: `split`]
- So x and y split into the same 2 + 2 blocks, and each block has one plus and one minus. Then ab = aᵢbⱼa′ₖb′ₗ ≤ top.
- Changing y to −y gives the same for the negative pair. The two products multiply to top·bot, so both are also ≥ bot. ∎

Test: 7,035 climbs on real 4 × 4 matrices. The product reached 0.9999999 of top and never passed it. [script: `samesign.py`]

## What is in `.obl`

Six files, 93 judgments: 75 `prove`, 18 `refute`. The language accepts all of them. A false claim that I put in on purpose was rejected.

| File | What it decides |
|---|---|
| `1_ten_words` | The ten words are five pairwise-other profiles on two other pairs, each with a sign. The five answers always cancel, so no profile is other to all five: there is no sixth word. Any four of the five recover every profile. Three do not. |
| `2_signs` | Each word squares to plus. Two different words give opposite signs in the two orders. |
| `3_relations` | On all 100 pairs of words, comparison and sign together recover the action. Neither one does alone. |
| `3b_cost` | "The two words are the same" costs exactly one crossing. |
| `4_collision` | t and q collide. t, q and e₃ recover. Every sum and product here is built from `other` and `change` only. |
| `5_poles` | L sees sizes, not signs. The trace equals the sum of the sizes, up to sign, exactly when no two eigenvalues have opposite signs. |

**The limit of this.** `.obl` decides finite banks. It cannot state an inequality for all real numbers. So `.obl` finds the collision and the missing record. Lean and the cells prove the real inequality.

**How I ran it.** I copied the source of the language to my scratch folder and compiled my own copy there. It uses the stand-in for `obelisk-core` from `framework-20261223`, because the original crate is not in the collection. File 1 depends on that stand-in for `compare`.

## The four questions

- **Forced:** e₃ as the missing record. The two kinds of worst spectrum. The two ends for the signs.
- **Supplied:** Finster's action, κ, ℂ⁴ and the trace. The numbers in K come from a search, but the proof does not depend on how they were found.
- **Minimum repair:** one invariant, e₃.
- **Next irreducible step:** points made of two cells side by side, with any two radii. The ten words are in this family, at two equal radii. It is the tightest place now.

## What stops it at 93%

[script]

- With the exact pair inequality, I see no wall below 100% on any part that I tested. Two equal radii: 100.00%. One cell at radius 1: above 100%. Two cells side by side with any two radii: 100.00%, with a larger K.
- My sign step loses a little when the two radii are free: it gives 99.05%, or 99.55% with one degree more.
- On the whole space, a K of this size reaches about 97%. I certified 93% to keep the computer proof short.

So the distance to 100% now comes from the size of K and that small loss. No inequality seems to be missing. That is evidence, not a proof. The last step is hard for a different reason: at exactly 100% the ten words touch the bound, so cells with a margin cannot finish it.

## Checks

- `python3 forcedcheck.py kernel_H.json`: result 1. Fractions, then 330 blocks, 11,762 cells, about 3 seconds.
- `python3 forcedcheck.py kernel_93.json`: result 2. Fractions, then 1,290 blocks, 2,921,464 cells, about 5 minutes on 4 cores.
- Both need `gcc`, `forced.c` and `prep4.py` in the same folder.
- I changed the kernels on purpose in six ways. The fractions rejected four. The cells failed on the other two.
- `python3 forcedspec.py`: a test of the two reductions alone, without any kernel. 6.5 million random spectra and 1.2 million random sign cases, no violation.
- `python3 forcedfloat.py kernel_93.json` (or `kernel_H.json`): a separate test on real 4 × 4 matrices. 640,000 random pairs, no violation.
- `Forced2.lean`: 14 theorems, exit 0, no `sorry`, standard axioms.

**Not machine-checked:**

- The split into pieces of U(4), as in `EIGHT.md`.
- The pair inequality of `FOUR.md` and the lemma above, apart from the marked steps.
- The bound for the rounding error in `forced.c`. It is a paper estimate: 5·10⁻⁷ for all points and 1.1·10⁻⁵ for radius 1. The cells pass only above it.
- The step that joins the parts.

Nobody else has checked these. The repository is unchanged.
