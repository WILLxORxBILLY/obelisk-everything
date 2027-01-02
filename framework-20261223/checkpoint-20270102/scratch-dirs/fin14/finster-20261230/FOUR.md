# Four free eigenvalues: what is now proved

Agent-written, 2026-12-26. Fourth pass. It attacks the part that `FREE.md` left open.

**Labels.** [paper] = proof written out below, not machine-checked. [Lean] = checked in `EulerLagrange.lean`. [script] = numerical check, not a proof.

**Setting.** A point is a Hermitian 4×4 matrix x with trace 4 and eigenvalues a₁ ≥ a₂ ≥ 0 and −b₁ ≤ −b₂ ≤ 0. All four are free. This is Finster's full space for two cells, with H = ℂ⁴. For two points x, y let r₁ ≥ r₂ ≥ r₃ ≥ r₄ be the sizes of the eigenvalues of xy. The action is L = Σr² − (¼ − κ)(Σr)². V = 16/5 + (144/5)κ is the action of the ten words.

## Results

1. **The pair inequality.** For all x, y: a₂b₂a₂′b₂′ ≤ r₁r₄ ≤ a₁b₁a₁′b₁′, and the same for r₂r₃. [paper]
2. **The ten words solve Finster's Euler–Lagrange condition on the full space,** for every κ from 1/8 to 3/8. No point with any four eigenvalues sees less action from the words than the words themselves do. [paper; last step Lean]
3. **So no small change helps.** Mix any other set of points into the words with a small weight. For 1/8 < κ < 3/8 the action goes up. [paper]
4. **Where a better set could still hide.** At κ = 1/7, any set of points with less action than the words must have a mean of tr x² between 10.0 and 27.0. The words have 12. [paper]

**Still open: that the words are the least of all.** Result 2 is a necessary condition for that, not a sufficient one. For example, between κ = 1/6 and 3/8 the words pass this test, but the words with σ² = 1 have less action.

`FREE.md` said that with four eigenvalues "nothing drops out" of the pair problem. That was too pessimistic. Result 1 shows what drops out.

---

## 1. The pair inequality

Write top = a₁b₁a₁′b₁′, bot = a₂b₂a₂′b₂′, N = xy. Assume first that no eigenvalue is 0. The general case follows by continuity. Note r₁r₂r₃r₄ = top·bot. The form ⟨v, yv⟩ is called the y-form. N is symmetric for it.

**Step A. Eigenvectors with y-form 0.** If Nv = λv and ⟨v, yv⟩ = 0, then bot ≤ |λ|² ≤ top.
Reason: on the eigenvalues of x, (x − a₁)(x + b₁) ≤ 0, so x² ≤ (a₁ − b₁)x + a₁b₁. The same holds for y. So |λv|² = |xyv|² ≤ (a₁ − b₁)⟨yv, xyv⟩ + a₁b₁|yv|². The first term is a multiple of ⟨yv, v⟩ = 0. Then |yv|² ≤ (a₁′ − b₁′)⟨v, yv⟩ + a₁′b₁′|v|² = a₁′b₁′|v|². The lower bound is the same with (x − a₂)(x + b₂) ≥ 0.
This covers every non-real eigenvalue, every real one with a Jordan block, and every real one whose eigenspace has mixed sign.

**Step B. Go to the maximum.** Fix the eigenvalues of x and y. Turn y by a unitary matrix so that r₁r₄ is as large as possible.
- If r₁ = r₂, then r₁r₄ ≤ √(top·bot) ≤ top. Done.
- If some eigenvalue of size r₄ is of the kind in Step A, then r₃r₄ ≥ r₄² ≥ bot, so r₁r₄ ≤ r₁r₂ ≤ top. Done.
- Otherwise λ₁ is real and simple, and the eigenvalues of size r₄ are real, with eigenspaces on which the y-form has one sign. Let P₁ be the spectral projection of λ₁. At a maximum there is a weight ϱ on the r₄ eigenspaces (ϱ ≥ 0, trace 1, commuting with N) so that the first change of log r₁ + tr(ϱ log|N|) is 0 in every direction. That says exactly that T = P₁ + ϱ commutes with y. Since T† = yTy⁻¹, T is Hermitian, and then it also commutes with x.

So the eigenspaces of T are orthogonal and split both x and y into blocks.

**Step C. The blocks.** Changing x to −x or y to −y swaps the roles of the a's and b's and changes nothing else.

*Case 1: ϱ sits on one eigenvector.* Then the split is 2 + 2. One block holds r₁, r₄ and the other holds r₂, r₃.
- In the first block, x has {aᵢ, −bⱼ} and y has {a′ₖ, −b′ₗ}: r₁r₄ = aᵢbⱼa′ₖb′ₗ ≤ top.
- x has {a₁, a₂} and y has {a₁′, a₂′}: a₂a₂′ ≤ r₄ ≤ r₂ ≤ b₁b₁′, so r₁r₄ = a₁a₂a₁′a₂′ ≤ top.
- x has {a₁, a₂} and y has {a′, −b′}; the other block then has {−b₁, −b₂} and {a″, −b″}: a₂·min(a′, b′) ≤ r₄ ≤ r₃ ≤ b₁·min(a″, b″). So r₁r₄ = a₁·max(a′, b′)·a₂·min(a′, b′) ≤ a₁b₁·max(a′, b′)·min(a″, b″) ≤ top.

The other choices are these with x and y swapped, or with signs changed.

*Case 2: otherwise.* Then the eigenvector of λ₁ splits off alone. After sign changes, r₁ = aᵢa′ⱼ. On the other three dimensions x and y each have one positive and two negative eigenvalues. Look at x − ζy⁻¹ there, for ζ from 0 to b₁b₁′. At ζ = 0 it has one positive eigenvalue. At ζ = b₁b₁′ it is ≥ 0 on the two-dimensional negative space of y. So its determinant is 0 for some ζ in between, and that ζ is an eigenvalue of xy. Hence r₄ ≤ b₁b₁′ and r₁r₄ ≤ top.

**Step D. The rest.** Apply this to x⁻¹ and y⁻¹. It gives r₁r₄ ≥ bot. Then r₂r₃ = top·bot/(r₁r₄) lies between the same bounds. ∎

I looked for this inequality in the literature with one short search and found no match. I do not claim that it is new.

## 2. What it gives for the action

Put M̂ = a₁b₁a₁′b₁′ + a₂b₂a₂′b₂′. Since r₁r₄ and r₂r₃ lie between bot and top and multiply to top·bot, their sum is at most M̂. So

**½(Σr)² − Σr² = 2(r₁r₄ + r₂r₃) − ½(r₁ + r₄ − r₂ − r₃)² ≤ 2M̂.**

Let t = tr(xy), q = tr(xyxy), α = (1 + 4κ)/6. For 0 ≤ κ ≤ ¼ this gives four lower bounds for L:

| Name | Bound |
|---|---|
| E0 | α(t² + q) − 2(1 − α)M̂ |
| E1 | 3αq − 2(1 − 3α)M̂ |
| E2 | 16κ·√(det x · det y) |
| E3 | κt² |

E0 and E1 are linear in κ. At κ = −¼ they are the inequality above. At κ = 5/4 (E0) and κ = ¼ (E1) they follow from Σr² ≥ q and (Σr)² ≥ t². E2 and E3 follow from L ≥ κ(Σr)².

## 3. The words solve the Euler–Lagrange condition

Let ℓ(x) be the average of L(x, w) over the ten words w = 1 ± √2Γₐ. Finster's condition is: ℓ is smallest on the words themselves. There ℓ = V. **Claim: ℓ(x) ≥ V for every x, for 1/8 ≤ κ ≤ 3/8.** Both sides are linear in κ, so the two ends are enough.

**κ = 3/8.** Here L = Σr² + ⅛(Σr)² ≥ q + ⅛t². Write p = tr x² and x = 1 + v + z, with v in the span of the five Γₐ and z in the span of their products. Summing over the words gives Σ(q + ⅛t²) = 140 + 14|z|² ≥ 140 = 10V. ∎

**κ = 1/8.** Here 10V = 68. Write v = νΓ with ν ≥ 0 and Γ a unit combination of the Γₐ. Put s = (t − 4)/(8√2ν), which lies between −½ and ½ for every word. Weight E1 by ½ + s and one other bound by ½ − s. With τ = tr(z²Γ) and m = √det x, the sums over the words are:

| Pair | Sum over the ten words |
|---|---|
| E1, E2 | 45 − 3ν² + 5.25\|z\|² − 2.5M̂ + 10m + 12√2ν + (3/√2)τ |
| E1, E0 | 80 + 4ν² + 7\|z\|² − 10M̂ + √2τ |
| E1, E3 | 55 + ν² + 8√2ν + 5.25\|z\|² − 2.5M̂ + (3/√2)τ |
| E3 alone | 20 + 8ν² |

Since a₁ − b₁ + a₂ − b₂ = 4, M̂ ≤ (p − 8)/2 = 2ν² − 2 + ½|z|². Also |τ| ≤ |z|². Then:
- **ν² ≤ 2:** the second line is at least 100 − 16ν² ≥ 68. (At ν = 0 use equal weights.)
- **ν² ≥ 6:** the last line is at least 68.
- **Between:** put d = ν − √2. In a suitable basis z is given by two 3-vectors of lengths A, B and a number h, with |z|² = 2A² + 2B² + 4h² and τ = 2A² − 2B². If (8 + 3√2)A² + (8 − 3√2)B² + 16h² ≥ 4d², the third line is at least 68. If not, z is small, det x stays large, and the first line is at least 68. [Lean: `el_cases`]

So ℓ ≥ V at κ = 1/8. ∎

**Equality.** For 1/8 < κ < 3/8, ℓ(x) = V only at the ten words. Equality inside the range needs equality at both ends. The upper end forces z = 0. The lower end then forces ν² = 2. For x = 1 + √2Γ the value is smallest only when Γ is one of ±Γₐ.

**Result 3 follows.** For the words ρ₀ and any other set ρ, the action of (1 − ε)ρ₀ + ερ is V + 2ε(1 − ε)(average of ℓ − V over ρ) − ε²(V − action of ρ). The middle term is positive unless ρ sits on the words. On the words, equal weights are best.

## 4. Where a better set could hide

Average E0 and E3 over any set of points, with p̄ the mean of tr x². Then:
- action ≥ (α/5)(8 + p̄/2)² − 2(1 − α)((p̄ − 8)/2)²
- action ≥ κ[(8 + p̄/2)²/10 + (8 − p̄/2)²/6]

At κ = 1/7 one of these is at least V when p̄ ≤ 10.07 or p̄ ≥ 26.98. For every p̄, one of them is at least 0.40·V. So 40% of the words' value is a proved floor for all sets of points.

## 5. What the numbers say about the full claim

> **Correction, later the same day.** The six lists below were too easy. On harder lists the same method stops at about 99% of the words' value, so it could not have given the full proof. The cause and the repair are in `FIVE.md`. Sections 1 to 4 do not depend on this section.

I searched for a full proof certificate using only facts that are proved above, or that are standard: the pair inequality, the range of tr(xy) and similar trace bounds, and r₁ ≤ |x||y|. [script]

- On four hand-picked lists and two random lists of ten point types, all with four free eigenvalues, the bound came out **equal to the words' value** at κ = 1/7.
- So for each finite list of point types that I tried, the known facts are enough, up to solver accuracy.
- What is missing is one formula that works for all types at once. My attempts with low-degree polynomials failed. At 90% of the words' value the formula still broke the pointwise test by about 0.14.

I still expect the full claim to be true for κ between 1/8 and 1/6. It is not proved.

## Checks

- `EulerLagrange.lean`: the case analysis at the end of Section 3. Exit 0, no `sorry`, standard axioms. It takes the formula for det x and the lower bounds as given.
- `fourcheck.py`: tests the pair inequality, the four bounds, every sum in Section 3, the cases, and ℓ ≥ V, on random points and with a directed search. About one minute.
- The proofs in Sections 1 to 4 are mine and have not been checked by anyone else. Section 1 is the part to check first, because the rest depends on it.
- The repository is unchanged.

## Next

1. A formula for the certificate that covers all point types. That would finish the two-cell case.
2. Put the pair inequality into Lean.
3. Lower the end of the range from 1/8. Numerically the Euler–Lagrange condition holds down to about 0.03.
