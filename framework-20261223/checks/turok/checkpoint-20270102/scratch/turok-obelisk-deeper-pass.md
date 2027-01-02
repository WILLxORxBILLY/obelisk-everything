# Turok and Obelisk: the deeper pass

Agent-written, 2026-12-26, for Billy. This follows `turok-obelisk-report.md` and corrects it.

**Labels.**
- **[Lean]**: I proved it in Lean 4.36.0. The file is `TurokBridge.lean`. It uses Obelisk's own `Distinctions.lean`, unchanged.
- **[checked]**: I computed it with a script.
- **[source]**: a paper or an Obelisk file says it.
- **[my reading]**: no source says it.

## The answer

The strongest link is now ghost parity, not the big bang mirror. In 2026 Turok gave up one standard rule of quantum theory: that every state has positive length. Obelisk makes the same rule an explicit choice (axiom P3, positivity). When you drop it, Obelisk's comparison B gives the exact plus and minus signs in Turok's new probability rule. Obelisk's crossing rule, 2x − y, is also exactly how his "ghost parities" combine.

This is still algebra, not a prediction. The matches hold for finite systems. Turok's theory has infinitely many states.

## 1. Corrections to my first report

1. **"Obelisk's B cannot see negative norm." Wrong.** B alone does not name a ghost. But once one ghost parity is chosen, B gives the sign of every word. See section 2.
2. **"In their theory, the form of the interaction picks the ghost parity." Wrong.** The interaction allows a whole family. See section 3.
3. **"Obelisk's two exchanges have no such difference between them." Wrong.** `FourStates.lean` proves that only one of the two respects fusion. The other moves *neither*. See section 4.
4. **The firing gap is out of date.** I used `CHAIN.md`. Newer branches go further. See section 5.
5. **One citation.** Turok and Boyle's first entropy paper (arXiv:2201.07279) is published: *Phys. Lett. B* 849, 138443 (2024), as cited in arXiv:2511.11548.

## 2. B is the sign in Turok's probability rule

**Turok's side [source].** Bateman and Turok (arXiv:2607.00096, June 2026) study a theory with four derivatives. It must contain ghosts, which are states of negative length. They replace the usual probability rule with

Prob(A) = tr(A†A),

where † uses the indefinite length. The danger is that this can be negative.

**The match.** Write any operator A as a sum of Obelisk's signed words, with amount A_w on word w. Let the ghost parity κ be one of the words. Then

**Prob(A) = 2ⁿ · Σ_w (−1)^{B(w, κ)} · |A_w|²**

Here n is the number of cells. In plain words:
- a word *silent* to the ghost parity adds to the probability;
- a word *other* to the ghost parity takes away from it.

**Why it is true.** κ w κ⁻¹ = (−1)^{B(w,κ)} w. That is Obelisk step 26, "otherness is anticommutation". Different words are orthogonal under the trace, so the cross terms vanish.

**Basis.**
- One cell, real amounts, κ = X, κ = Z and κ = *neither* [Lean: `krein_born_X`, `krein_born_Z`, `born_I`, `signs_are_comparison`].
- One, two and three cells, complex amounts, all 84 choices of κ [checked].

**What follows.**
- If κ is *neither*, every sign is plus. That is ordinary quantum theory. So ordinary quantum theory is the case where the ghost parity is silent to everything.
- Holdom's rival proposal (*Phys. Lett. B* 884, 141180, arXiv:2608.06605) allows only observables that commute with ghost parity. In Obelisk's terms: only words silent to κ. Then every minus sign is gone.
- Bateman and Turok allow more. They let in some charged pieces, and prove that these add exactly zero.

**The same pattern in the two-sheet work.** Boyle and Deng (arXiv:2511.11548, 2025) study fields built from 16 forms, which are 16 words in the gamma matrices. The form Tr(Ψ̄Ψ) gives 8 plus signs and 8 minus signs. Each sign is that word's comparison with γ⁰ [checked]. They remove the problem by placing the wrong-sign half on the mirror sheet.

## 3. The ghost parities are Obelisk's states, and they combine by 2x − y

Take Turok's two fields, Ω and Υ. Their table of lengths is Obelisk's X. Its determinant is −1, so it lies in Obelisk's *exterior* field.

**All the choices.** Every real ghost parity has the form Ω → bΥ, Υ → cΩ, with bc = 1 and c > 0 [Lean: `ghost_parity_family`]. All of them leave Turok's action unchanged. So the action does not pick one.

**Each choice is a state.** A ghost parity turns the indefinite form into a positive one. That positive form is a point in Obelisk's *interior*. Label the choices by a number s. Then the distance from the centre ω is Obelisk's β = 2s [checked]. Allowing complex numbers gives one valid choice for every point I tried of an open disc, 2,000 in all [checked].

**They combine by the crossing.** Do κ_x, then κ_y, then κ_x again. The result is κ_{2x−y} [Lean: `ghost_parity_crossing`]. That is Obelisk step 5, "the only active, undoable rule is 2x − y". Obelisk has it mod 4. Here it holds for all real numbers.

Mathematicians know this structure. Jadczyk (arXiv:2611.34260, November 2026) studies the space of all such choices with the product J J′ J. That is the shape of the crossing law.

**One choice is special.** Ask also that the choice is unchanged by the swap Ω ↔ Υ. Then exactly one is left: the swap itself, which sits at the centre ω [Lean: `ghost_parity_unique`]. This matches Obelisk's C3: the only state that both dualities keep is ω.

| Obelisk region | In the ghost problem |
|---|---|
| Interior | the positive forms, one for each choice of ghost parity |
| Boundary | states of zero length |
| Exterior | the indefinite form itself |

The table is my reading of the checked facts above.

## 4. The mirror universe, made exact and then limited

**What the two exchanges force.** Take the general equation for the size of the universe, with radiation, dust, curvature, domain walls and vacuum energy. Ask that both of Obelisk's exchanges leave it unchanged. This holds exactly when there is no dust, there are no walls, and size is measured from the moment when radiation equals vacuum energy [Lean: `both_exchanges_iff`]. That is exactly the Boyle–Turok model. One number stays free: the curvature.

**The equation in Obelisk's own forms [Lean].** Let c be the scaled curvature, c = 3κ/(2√(rλ)). Then

rate² ∝ unit² − 2(1 + c) · (is/is-not question)²

- c = 0: the flat universe.
- c = 1: the right side is the square of the *both/neither* question. This is Einstein's static universe, at the point *both*.
- c = −1: the right side is the square of the unit.

**The two exchanges are not equals.**

| Test | Mirror (a → −a) | Bang–future swap (a → 1/a) |
|---|---|---|
| Keeps the equation | yes | yes |
| Keeps the action | yes | no, it is rescaled by 1/a⁴ |
| Fits the 2026 free-boundary rule | yes, at the bang | no, the condition fails at the far future |

The first two rows are [checked]. For the third, Tzanavaris, Boyle and Turok (arXiv:2606.18128, June 2026) let the action vary freely at the bang. In this model their condition becomes a·a′ → 0. It holds at the bang. At the far future a·a′ grows without limit [checked].

This paper matters. The mirror condition is no longer put in by hand. It follows from one postulate: the first boundary is free. The same rule excludes chaotic beginnings.

**Obelisk has the same kind of split.** Its exchange of *is* and *is not* respects fusion. The other exchange does not, because it moves *neither* [source: `FourStates.lean`]. If you label the bang as *neither* and the far future as *both*, then on both sides it is the mirror that survives the extra structure. I chose that labelling to fit, so treat it as a hint, not a result.

**The spinor mirror is now a theorem.** Reflecting twice multiplies a spinor by −n², for every direction n [Lean: `mirror_twice`]. So at the bang, no nonzero spinor equals its own mirror image [Lean: `no_self_mirror_at_bang`].

## 5. What fires: Obelisk has moved, and it moved toward Turok's method

**The newest Obelisk position [source].** It is in the branches `claude/modest-ramanujan-xt1cwm` and `claude/charming-lamport-jwhw0a`, up to December 26. You made four decisions:
1. at least one comparison was actually performed;
2. a performed comparison leaves a new item;
3. there is no priority in the bare frame;
4. selection reads the present state only.

Given these, those branches derive two things. Every positive comparison is performed. And there is no last step. They report Lean proofs, which I did not rerun. So the gap is not closed by B alone. It is closed by four adopted premises.

**The parallel in Turok [my reading].** Three of his moves have the same form: *do not choose; include everything allowed; then see what is forced.*
- Path integral: include all real spacetimes. Which complex saddles count is then forced.
- Free boundary: do not restrict the variation at the bang. The mirror condition is then forced.
- Probability rule: do not pick a ghost parity in the rule. It is used only in the proof.

In both programmes, "no preference" is itself a premise, and it does the work. In both, people who add a preference get a different answer. In Obelisk a priority can stop the process. In cosmology a different contour or boundary condition changes the result.

**A real difference.** Obelisk's newest notes say that the process "never forgets its start": running does not create the weights. Turok's programme tries to derive the start itself. Obelisk has no counterpart to the free-boundary postulate. Its nearest open item is whether the bare frame starts with every meaning or with only two items.

## 6. Turok's latest formal work

| Paper | What it shows | What is still open |
|---|---|---|
| Fixed points, arXiv:2509.09346 (Sept 2025) | The 1 : 4 : 3 field count makes the gravitational source finite in every correlation | Free fields only; gravity is not quantised; no Higgs |
| Two sheets, arXiv:2511.11548 (Nov 2025, Boyle and Deng) | Wrong-sign fields can live on a mirror sheet | Interactions between the sheets are avoided by a condition |
| Free boundary, arXiv:2606.18128 (June 2026) | The mirror condition follows from the action | Fluids with 0 ≤ P < ρ; full nonlinear case is a conjecture |
| Ghost parity, arXiv:2607.00096 (June 2026) | All tree-level probabilities are positive in one ghost theory | Loops, because of collinear divergences |
| Loops, arXiv:2608.12210 (Aug 2026) | The special form of that theory survives to all orders; its running coupling is given to six loops | This does not prove positive probabilities at loops |
| Radiation to the bang, arXiv:2609.11750 (Sept 2026) | Dark matter is not overproduced if f₂ is small enough | The value of f₂; gravity is treated as an effective theory |

**The direction.** The parts are being joined into one theory. Quadratic gravity is the frame. The four-derivative scalar is its conformally flat limit. The mirror is its natural boundary condition. Its weak point is the ghost.

**The ghost debate is live.**
- Cline and Hell (arXiv:2603.05683) say the scalars break unitarity and add a force that is ruled out. I did not find a reply to them in the 2026 Turok papers I searched.
- Holdom (arXiv:2608.09017) says exact ghost parity is not respected at finite order in the standard expansion. He builds a different expansion.
- Buoninfante (arXiv:2611.10128) finds a hidden partner state. He says his results "do not yet rule out observable negative probabilities".
- Matsui (*Phys. Lett. B* 884, 141269) shows that the ghost rules differ in principle in an experiment, but far beyond any planned one.

## 7. What Obelisk could add, and what blocks it

**One question worth asking.** Bateman and Turok need the negative words to cancel or vanish at every order. In Obelisk's terms: *which processes keep the weight on words silent to κ at least as large as the weight on words other to κ?* For Clifford moves, B answers this exactly. A turn by a keeps every sign when a is silent to κ. When a is other to κ, it moves κ to T_a(κ).

That gives a finite test model: cells, words, a chosen κ, and a list of allowed moves. You can compute exactly when a probability goes negative. It would be a toy for the ghost problem, not a solution to it.

**What blocks more than that.**
- Obelisk has no space, no energy and no infinite set of states. The hard part of Turok's proof is exactly there.
- The words are finite. The loop divergences are not.
- Nothing here is new physics. The formula in section 2 is short and may already be known. I did not find it stated, but I did not search widely for it.

## 8. What I proved, and what I did not

- `TurokBridge.lean` has 15 theorems. It compiles with no errors and no `sorry`. They use only Lean's three standard axioms.
- The formula in section 2 for any number of cells has a two-line proof on paper. Lean covers one cell. The script covers one to three.
- I read the 2025–26 Turok papers in the main text. I did not check their loop calculations.
- I read parts of the newest Obelisk branches, not all of them. I did not rerun their proofs.
- I changed nothing in the repository. I only fetched the newer branches to read them.
