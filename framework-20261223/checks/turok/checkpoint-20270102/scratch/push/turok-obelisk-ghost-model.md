# The finite ghost model

Agent-written, 2026-12-26, for Billy. Third report, after `turok-obelisk-report.md` and `turok-obelisk-deeper-pass.md`.

**Updated the same day:** the main theorem is now proved in Lean, with a simpler proof than the first version of this report had.

**Labels:** **[Lean]** proved in `GhostModel.lean` or `GhostParity.lean`. **[checked]** computed by the scripts. **[source]** a paper says it. **[my reading]** no source says it.

## The answer

A ghost is a quantum state of negative length. The danger is a probability below zero. In a finite world I can now say exactly when that happens.

1. **Ghost parity is forced.** Bateman and Turok show that ghost parity is *enough* to keep probabilities at zero or above. In a finite world it is also *necessary*. No other way exists.
2. **Obelisk's three regions decide the one-cell case.** Exterior: safe. Boundary: safe. Interior: some probability goes below zero.
3. **Turok's field sits exactly on the boundary.** For a free field, a small push one way is safe and the other way is not. **Corrected later the same day:** with interactions, both ways are unsafe (see `turok-push-obelisk-run.md`). His shift symmetry blocks the bad push.
4. **Ghosts can run time backwards.** A small ghost sector can perform the exact mirror of a state, which ordinary quantum theory forbids. You only see the negative probability if you use entanglement.

These are results about a finite model. They do not solve Turok's problem, which has infinitely many states.

## 1. The model

- A finite space with an indefinite length G.
- A process A has probability tr(A†A), where † uses G. This is the rule in Bateman and Turok, arXiv:2607.00096, eq. 6.
- The allowed processes form an algebra: you can do one after another, add them (superpose), and reverse them.

`ghost_model.py` takes any list of allowed processes. It gives one of two answers, each with evidence:
- **POSITIVE**, with a ghost parity that it builds; or
- **NEGATIVE**, with a process whose probability is below zero.

## 2. The main theorem: ghost parity is necessary

**Theorem [Lean: `no_negative_probability_iff_ghost_parity`].** Let 𝒜 be a family of processes on a finite space. It contains "do nothing", and it is closed under sums, products, complex multiples and †. These two statements are the same:

- (a) No process in 𝒜 has negative probability.
- (b) There is one ghost parity κ such that every process is A = B + C. Here B commutes with κ, and C is null: tr(C†C) = 0 and tr(B†C) = 0.

Statement (b) is what Bateman and Turok call *weak ghost symmetry*. They use (b) ⇒ (a), and call it "a sufficient condition". The new part here is (a) ⇒ (b).

**How the proof goes.** It is shorter than my first paper proof, and it needs no structure theory of algebras.
1. *Null processes do nothing to a smallest piece.* Take a smallest nonzero part W of the space that every process maps into itself. If a null process moved something in W, then some multiple of it would be a nonzero yes/no question with trace zero. That is impossible.
2. *So W has an ordinary positive length* that the processes respect. [Lean: `exists_pos_form`]
3. *Split W off.* There are two cases.
   - G is not zero on W. Then G is a real multiple of the positive length there. Take κ = +1 or −1 on W. [Lean: `glue_nondeg`]
   - G is zero on W. Then W has a null partner of the same size. Let κ swap the two. [Lean: `glue_null`]
4. *Repeat on what is left.* It is smaller, so this ends. [Lean: `exists_good`]

The swap in step 3 is Bateman and Turok's Ω ↔ Υ. So their ghost parity is not a special trick. It is what the null case forces.

**Two tests of the statement [Lean].**
- If every process on one ghost cell is allowed, then "normal becomes ghost" has probability −1, and no ghost parity works. [`normal_to_ghost`, `unrestricted_cell_fails`]
- The null part C is really needed. No ghost parity commutes with the boundary element. [`no_ghost_parity_commutes_with_bdry`]

**Checks [checked].**
- I hid 248 positive algebras behind random changes of frame. The solver rebuilt a ghost parity in all 248. In 120 of them the null part C was really needed.
- For 200 random algebras with no such structure, it found a negative process every time.

**Is it new?** I do not know. There is an old subject on operator algebras with indefinite length; Kissin and coauthors wrote a survey in 2021. I searched and did not find this statement. An expert may recognise it.

## 3. One ghost cell: Obelisk's regions decide

On one cell, a self-adjoint label operator is T = zZ + i(xX + yY). Its square is a number:

T² = q = z² − x² − y².

This is Obelisk's cone form. For the process a + bT:

**Probability ∝ |a|² + q·|b|²** [Lean: `cell_law`]

| Region | q | Result |
|---|---|---|
| Exterior | > 0 | safe; T itself gives the ghost parity |
| Boundary | 0 | safe; T is the null part |
| Interior | < 0 | some process goes below zero |

- No process is negative exactly when q ≥ 0 [Lean: `safe_iff`].
- **One cell carries one question.** Take two label operators that are not parallel. Some mix of them is interior, so some process goes below zero [Lean: `two_axes_fail`].

**Shift against swap [checked].** Bateman and Turok say that the key is "a discrete hidden ghost parity, not shift symmetry". The model shows why. If a cell only respects the shift, it allows an interior label, and it fails. If it respects the swap Ω ↔ Υ, it is safe.

## 4. Many cells: the words

- A family of words is safe exactly when every word in it is silent to κ [Lean: `words_safe_iff`, for words of any length].
- The solver knows nothing of this rule. It agreed in all 1,020 one-cell and two-cell cases [checked].
- **Turn or push.** A word silent to κ can turn: cos² + sin² = 1. A word other to κ can only push: cosh² − sinh² = 1. Then the word's own share is −sinh², and the "nothing happened" share is above 1 [Lean: `push_total`; checked].
- **A world of words and quarter turns alone is safe.** For one to three cells, a quarter turn is allowed exactly when its word is silent to κ. The same holds for yes/no questions [checked]. So nothing in that world can reach the negative words. The danger needs a continuous push.

**Correction.** In the second report I proposed a toy in which a turn other to κ moves κ. That turn is not allowed: it does not keep the lengths. This model replaces that idea.

## 5. The time law

Put a ghost cell at two places with energy gap 1. Let r be the difference in label strength between them. Start in an even mix of the two places. The chance to find the opposite mix after time t is

**½ · (1 − cos t · c(rt))**

with c = cos for the exterior, c = 1 for the boundary, and c = cosh for the interior. It is one law with three regions. It matches direct matrix calculation to 5 parts in 10⁹ [checked].

See `ghost_regions.png`.

- **No interior strength is small enough to be safe.** At t = 2π the chance is ½(1 − cosh 2πr), which is below zero for every r > 0.
- For r = 0.01 it first goes negative at t = 6.22. For r = 1 it is t = 4.73.

**One escape.** If the interior label moves in the same way at every place, no question about place can see it. In 3,000 random chains nothing went negative [checked]. The theorem still says NEGATIVE, because it also allows superpositions of different histories. So the theorem needs that premise, and it can matter.

## 6. Turok's field

Take the free field (p²)² − b·p² + c. Its two mass values are the eigenvalues of a 2 × 2 matrix. That matrix is self-adjoint for an indefinite length. Its region is set by

q = b²/4 − c [Lean: `field_region`]

| Field | Region | Random wave packets that went negative |
|---|---|---|
| Turok's □² (b = c = 0) | **exactly the boundary** | 0 of 300 |
| □² with a term b | exterior | 0 of 300 |
| two real masses | exterior | 0 of 300 |
| complex masses, weak | interior | 162 of 300 in the time I ran |
| complex masses, strong | interior | 300 of 300 |

**What this forces.**
- The boundary is a knife edge. With b = 0, any c > 0 puts the field in the interior [Lean: `box_squared_is_boundary`].
- Shift symmetry forbids c. Then q = b²/4, which is never negative [Lean: `shift_symmetry_protects`]. So shift symmetry protects the *free* field, and ghost parity protects the *processes*. They do two different jobs.
- A term b with the wrong sign gives a negative mass squared. That is a separate instability, not a ghost problem.

**Why it matters now [my reading].** Buoninfante (arXiv:2611.10128) finds that interactions give the ghost a pair of complex poles. In the model that is the interior, the unsafe region. Holdom (arXiv:2609.04342) treats complex pairs and adds an extra selection rule to keep probabilities positive. The model says some extra rule is needed there. So a sharp question for Turok's theory is: **do the loops push the field off the boundary, and to which side?** The model cannot answer it.

## 7. Ghosts can run time backwards

Ordinary quantum theory cannot perform the exact time reversal of an unknown state. A ghost sector can. Take one visible cell and three label cells, with ghost parity X on the second label cell:

S = (1⊗X₁ + X⊗Z₁ + Z⊗Z₁Z₃ + Y⊗X₁Z₂)/√2

- S keeps all lengths exactly [Lean: `S_unitary`].
- What you see of the visible cell is a → aᵀ, the transpose [Lean: `ghosts_transpose`]. That is time reversal, up to a fixed turn.
- On its own, the visible cell never shows a negative probability. The chance is |⟨q*|p⟩|² [checked].
- Entangle it with a second cell that S never touches. The four Bell questions then give ½, ½, ½ and **−½** [Lean: `singlet_negative`; checked].

So a theory can look healthy in every test on single systems and still fail with entanglement. **A fair test of a ghost theory must include an entangled bystander.**

This also earns part of the premise in section 2 (sums of processes). With an entangled bystander, all superpositions of the outcomes of one step are available for free.

**The link to the mirror [my reading].** Turok's CPT mirror is this kind of map: it reverses time. It is a symmetry between two sheets, not a process on one. The model shows the price of turning it into a process: ghosts, and negative numbers for entangled questions.

## 8. What you must supply

If every length-keeping question is allowed, then a negative probability appears when nothing happens at all. Example: −1/3 [checked]. So a ghost theory must say which questions are allowed. Nothing inside it supplies that list. This is Obelisk's supplied criterion again, and here it cannot be avoided.

## 9. What it does not show

- The space is finite. Turok's has infinitely many states, and his open problem is in the loops. A finite theorem may not carry over.
- The theorem allows all superpositions of processes. Section 5 shows a case where a smaller list is harmless.
- The regions in section 6 are for the free field only.
- Nothing here is a physical prediction.

## 10. Files

| File | What it is |
|---|---|
| `ghost_model.py` | the solver |
| `run_checks.py` | runs every check, about 16 seconds here; output in `checks.log` |
| `GhostParity.lean` | **the main theorem**, 37 theorems, Lean 4.36.0 with Mathlib v4.36.0, no `sorry` |
| `GhostParityControl.lean` | the theorem applied to one cell, as a control |
| `GhostModel.lean` | the one-cell, word, field and reversal laws; 16 theorems, no imports, no `sorry` |
| `ghost_regions.png` | the time law |

**How the main theorem was checked.** Three ways, all on 2026-12-26:
- Lean 4.36.0 compiles it, with no `sorry`. It uses only Lean's three standard axioms.
- `leanchecker` replays the file through Lean's own kernel.
- `nanoda`, a separate checker written in Rust, accepts the main theorem, both tests and everything they rest on: 56,158 declarations, no errors.

A checker shows that the proof is right. It does not show that the statement is the right one for physics. That still needs a physicist to read section 1 and the definitions at the top of the matrix part of `GhostParity.lean`.

**To rerun the main theorem:** in a checkout of Mathlib tag `v4.36.0`, run `lake exe cache get`, then `lake env lean GhostParity.lean`.

**Next:** done in `turok-push-obelisk-run.md`.
