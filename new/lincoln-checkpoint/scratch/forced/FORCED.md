# What the primitives force about repeats and about single acts

Agent-written, Dec 28, 2026. Not audited. Billy: "figure it out mathematically and forcibly using obelisk algorithm and grounded in .obl and primitives".

## A. Is [a, b], made a second time, a second thing?
Run in the language (`repeat.obl`, 12 judgments, all satisfied; 5 planted errors, all caught).

1. **Admissible.** The act is done once (p) and again (r). Both are put in the bank, as two names (F11).
2. **Kept.** What the primitives read of an item: how it compares with a and b, and every `other` and `change` of those.
3. **Collision.** p and r give the same answers. "Is this the repeat?" is **free**.
4. **Required later?** State (F22) is the smallest record that answers every comparison after every later act. `compile` finds it: **three classes, a, b, and p with r together.** With `produce` too, four, with "nothing" as the fourth.
5. **Least added distinction.** None is needed. A question that asks for the repeat itself splits them, and D7 asks such a question to justify itself.
6. **After composition.** [p, b] reads as a, and [p, a] reads as b (F13).

**Answer (corrected the same day).** By comparisons a repeat is two names, two events and one state. **But that alone proves too much:** by comparisons [[a,b],b] and a are one state too. [`copy/toomuch.obl`: five entries, three classes] So it does not say why a repeat is no new thing while [[a,b],b] is one.
**What draws the line is F13:** "The reference semantics must not simplify `[[a,b],b]` to `a`, since that changes the derivation and so the trace". So how a thing was made must be kept. With that kept, [[a,b],b] is told from a, and the repeat is still not told from [a,b]. [`toomuch.obl`] So the answer stands on two things: comparisons, and F13 drawing its line at derivations. `CHAIN.md` step 89 (framework session) says this; my first version did not.
**Premise.** What is observed is comparisons (F3, D7). F21's `view` belongs to a formulation. One that counts events or names can tell the two apart; that is an addition. **A rule that chooses by symmetry does see a copy,** though it reads only comparisons: in the start of `five.obl`, after the act (c, e) the forced act is (e, w); if (c, e) is done again and kept as a copy, the forced act is (c, e) once more; without a copy it stays (e, w). [`copy/sees.py`, all permutations] So which items there are must be fixed before such a rule can run. Part B uses items = derivations.
**Any size.** An item reads the sum of its makers (F7), so what is made from r reads as what is made from p. That copies change no judgment was known: `NoQueryTells.same_recovery`, `same_force`.
**This refines `once/ONCE.md`,** which says that the register alone does not force it. That holds for how names are counted (F11). For the state, it is enough once the view is comparisons and derivations; F21 puts the view in the formulation.

## B. How far can forced single acts go?
**Premises.** One act at a time. An act is forced only if it is the one positive pair that every symmetry of the comparisons fixes. This is one of the deep pass's readings of the Blueprint, with no priority (`SEQUENTIAL-TRACES.md`). It assumes that something must act. It had checked starts up to 6 items. Now proved for every start of any size. [Lean: `Forced.lean`]

- **If "x on y" and "y on x" are two acts, nothing is ever forced.** If one is fixed, so is the other. [`directed_never`]
- **If they are one act, at most two new items are forced, with at most one new meaning.** [`at_most_two`]
  1. The first act makes [u, v].
  2. A second new act can only be [u, v] with one of its own makers. It gives back the other maker: [[u, v], u] reads as v. [`next`, `comes_back`]
  3. After that, only the same act can be forced again, and by A it changes nothing. [`no_third`]

Checked apart from the proof: every start of 2 to 8 items (12,346 tables at 8). The most is two new items. A start where both happen: `five.obl` (3 judgments, 2 planted errors caught).

**So (my reading).** From comparisons alone, forced single acts end in F13's line "[[a,b],b] // same profile as a". Endless growth (`CHAIN.md` step 54) does not come from comparisons and symmetry. It needs something more. The law "every positive pair performs" gives it. So does one act at a time, each pair once, with a fixed tie-break (`OBL-TIEBREAK.md`, deep pass).

**Limits.** "Forced" in B means "fixed by every symmetry, and the only one". Other rules for choosing are formulations. B does not touch results that use "every positive pair".
