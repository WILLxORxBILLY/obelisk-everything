# Which way do interactions push Turok's field? An Obelisk algorithm run

Agent-written, 2026-12-26, for Billy. It follows the protocol and the template in `algorithm-20261223/` (branch `claude/obelisk-algorithm-walkthrough`).

**Labels:** **[Lean]** proved in Lean. **[computed]** a script here computes it. **[source]** a paper says it. **[my reading]** no source says it.

## The answer

1. **Interactions alone do not push it.** In Turok's exact theory the field stays on the boundary, at every order of the loop expansion.
2. **Any mass split pushes it to the bad side.** If the two massless parts get different masses, by any amount, the field goes to the interior. Some process then has negative probability.
3. **The safe side is empty.** Without interactions, a split one way is safe. With interactions, neither way is safe. **This corrects my last report**, which said a small push one way is safe. That is true only for a free field.
4. **The loop numbers cannot tell you which case you are in.** One more fact decides it: is the mass split zero?
5. **Not settled:** what happens at low energy, where the coupling becomes strong. The loop expansion stops there.

## 0. Grounding

- **Order, exact words:** "Yes, and answer the question forcibly using obelisk algorithm".
- **Words used:** `case`, `read`, `other`, `change`, `covers`, `force`, `prove`, `refute`. Nothing new was added.
- **Adjacent language:** all physics words (field, ghost, loop, mass, width).
- **Layer tested:** observation sufficiency, then transition (turning the interaction on).

The field f has the energy law −½(□f + λ(∂f)²)². λ is the coupling. A mass split b changes □² to □(□+b). It leaves one massless normal part and one ghost of mass √b.

## 1. Formulation

| Field | Content |
|---|---|
| X, cases | interaction on: `square` (b = 0), `plain_up`, `gravity_up` (b > 0), `plain_down`, `gravity_down` (b < 0). Interaction off: `square`, `up`, `down` |
| S, record | `loops`: the running of λ and of the field, to all orders |
| T, required answer | which side: `boundary`, `exterior` (safe) or `interior` (some probability below zero) |
| 𝒜, allowed | flat space, loop expansion, no other fields |
| C, repair measure | frozen supplement: the fewest extra answers added to the record |

"Plain" adds b(∂f)². "Gravity" adds b·e^{2λf}(∂f)², the form that respects gravity's symmetry. That form is the Einstein term for a stretched flat space.

**Why the record is the same in all five cases.** b has units of mass squared, and the running of λ in this scheme does not depend on masses. This is a standard fact, not a new one.

## 2. How each answer was computed

| Case | Side | Why |
|---|---|---|
| `square` | boundary | No mass can appear: λ has no units, and the two symmetries below forbid the term. The loops only multiply □² by slowly changing factors [source: arXiv:2608.12210, checked there to three loops] |
| `plain_up` | interior | The ghost can turn into two normal quanta. Rate / mass = **λ²/32π** [computed] |
| `gravity_up` | interior | The direct rate is **exactly zero**. One loop makes it nonzero: about **7 × 10⁻¹⁰ λ⁶** [computed] |
| `plain_down`, `gravity_down` | interior | One part has negative mass squared. Long waves grow, even without interactions |

**Why decay means the bad side.** A normal particle that can decay gets a complex energy on a hidden sheet. That is harmless. A ghost gets a complex *pair* on the main sheet. I counted them: 2 for the ghost at every coupling tried, 0 for a normal level [computed]. Buoninfante finds the same for fields of this kind [source: arXiv:2611.10128].

**Why a complex pair means negative probability.** This is now a theorem. If a system has one complex energy, then some process built from its energy operator alone has negative probability, and no ghost parity exists. [Lean: `complex_energy_forces_negative_probability`, `complex_energy_has_no_ghost_parity`]

**No coupling is too small.** For one ghost level that meets one normal level of the same energy, every nonzero coupling is enough [Lean: `any_coupling_is_enough`]. For a ghost among K normal levels, the needed coupling falls like 1/K: 0.079 at K = 4, 0.0013 at K = 256 [computed]. A field has infinitely many levels, so it falls to zero.

**The gravity case surprised me.** I expected the symmetry to save it. At the direct level it does: every term in the interaction contains the ghost at least twice, so one ghost cannot turn into normal quanta alone. One ghost loop breaks this. The size is set by

K = π/√3 + 2π²/9 − 4 = 0.007045.

Check: expanded at low energy, K starts with (p²/m²)²/180. The 1/180 is the known curvature number for a loop in curved space. It came out without being put in. If the loop is cut off in the flat way instead, K becomes 1.007, which is also not zero. So the conclusion does not depend on that choice.

## 3. The run (`Push.obl`, 17 judgments, all hold)

| Judgment | Result |
|---|---|
| `covers([loops], interior)` | **Collision (`square`, `plain_up`)**: same loop numbers, different side |
| `force(loops, 1, interior)` | **Both** |
| `force(loops, 1, exterior)` | **Isn't**: no interacting case is safe by a split |
| `covers([loops, split], interior)` | Determined |
| `force(split, 1, interior)` | **Is** |
| `force(split, 0, boundary)` | **Is** |
| `force(shift, 1, boundary)` and `force(ward, 1, boundary)` | **Both**, each one alone |
| `force(change(shift, ward), 1, boundary)` | **Is**: the two together |

**Repeat after composition.** With interaction off, `up` is in the exterior. Turn it on, and the same split is in the interior. So the free answer does not carry over. This is where my last report went wrong.

I wrote the small evaluator (`run_obl.py`) from the record's dictionary. I did not run the record's own engine. Controls: I changed one verdict at a time, and 8 of 8 changes were caught.

## 4. Report

**1. What is forced.**
- With an interaction, exterior is not possible. The field is on the boundary or in the interior.
- The boundary holds exactly when the mass split is zero.
- If the field has an exact ghost parity, it cannot be in the interior [Lean, finite systems].

**2. What is supplied.** Remove any one of these and the boundary is no longer forced:

| Premise | Case that breaks it |
|---|---|
| Shift symmetry (f → f + constant) | `gravity_up` |
| Gravity's symmetry (the Ward identity) | `plain_up` |
| No outside mass scale in the loops | a real cutoff can make a split |
| The loop expansion is valid | low energy, see below |

Neither symmetry is enough alone. Turok's perfect-square theory has both.

**3. Minimum repair: one answer.** "Is the split zero?" Zero extra answers are not enough, because two sides sit behind one record. One is enough. On the interacting cases that answer is the question itself, as the record's repair theorem requires. The count does not say who supplies it.

**4. Next irreducible reduction.** Does the strongly coupled field at low energy make its own mass split? The coupling grows as energy falls, and the simplest formula, 1/λ² = 5 ln(Q²/Λ²)/(16π²), reaches infinite coupling at the energy Λ. There the answer is **Unknown**. It is not "Both": the check ran out.

## 5. What this means for Turok's programme [my reading]

- His theory survives this test, but on a knife edge. Two exact symmetries hold it there.
- At high energy the edge gets easier. The split matters less, as b/energy². The rate λ²/32π also falls, because λ falls.
- At low energy it gets harder. Real gravity has an Einstein term, and in this setup that term is a mass split. Then the decaying-ghost problem returns. With Turok's sign, real gravity gives b < 0 (settled in `turok-einstein-term.md`). Both signs go to the interior.
- So the sharp question is: **how does ghost parity survive the Einstein term?** One of these must hold: the exact ghost parity is lost, the complex pair is not a real state, or the allowed processes are restricted.

## 6. Outcome and scope

**Reduce.** The question "which side?" is reduced to one fact, "is the split zero?"

- **Proved [Lean]:** the link from a complex energy to negative probability, for finite systems. The step to a field with infinitely many levels is not proved.
- **Computed:** the decay rates, to the first order at which each is nonzero.
- **Rests on papers:** the loop results for the `square` case. I did not redo the three-loop work.
- **Not claimed:** anything at strong coupling, or anything about the spin-2 ghost of full gravity.
- I did not find the K result in the papers I read. I did not do a full literature search for it.

## Files

| File | What it is |
|---|---|
| `Push.obl`, `run_obl.py`, `obl.log` | the run, my evaluator, its output |
| `decay.py`, `decay.log` | both decay rates and the 1/180 check |
| `push_checks.py`, `push_checks.log` | the complex pairs, the 1/K law, a process with probability −2 |
| `PushLink.lean` | 5 theorems, Lean 4.36.0, no `sorry`; needs `GhostParity.lean` |
