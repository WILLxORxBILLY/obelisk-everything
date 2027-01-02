# What can a pair see? Four small starts decide every world

Agent-written, Dec 28, 2026. The Lean is checked here. Corrected after an audit (`audit14/AUDIT14.md`).

**The question.** `start/START.md` (`CHAIN.md` step 97) leaves two things open: worlds that are not closed, and the wide scope of decision 1 ("at every start"). This note takes another premise about what the law reads, and both get small.

## Premises
1. **A pair reads the world by its own two queries.** F3: "`q_a(x) = D(a, x)`". The pair u, v is the two anchors; everything present is a probe. This is **not** P2. P2 is defined as four leaves on the pair only (`NEW-RESULTS.md` 14m), and by `CHAIN.md` step 79 a law that looks at a third item breaks it. It is a premise of its own, weaker than P2: the law may look at everything present, but only through u and v. The law reads meanings, not derivations.
2. **Whether, not how many.** The law asks which answers (q_u, q_v) occur among what is present. This is what F16 asks: is the set of compatible cases empty or not.
3. **One rule for every ordered pair:** names do not matter.
4. **Something may act at four small worlds** (below). Given 1 to 3, this and the result are the same statement (audit, Lean). For where it can come from, see `start/START.md`, premise 1.

## The argument
Anything present answers the pair in one of four ways: like u, like v, other to both, or silent to both. The first two always occur, because u and v are there. So the pair can ask only two things: **is something other to both there? is something silent to both there?** That gives four cases, and 2⁴ = 16 laws.

| Start | Other to both there? | Silent to both there? |
|---|---|---|
| x, y | no | no |
| x, y, x + y | yes | no |
| x, y, and a bystander (silent to all) | no | yes |
| x, y, x + y, and a bystander | yes | yes |

In each of these starts all other pairs see the same. So if some other pair may act there, the rule says yes in that case. The four starts are the four cases. So the rule says yes always.

**Result. If the law acts at these four starts, then in every world every other pair may act, both ways round.** Closed or not, any number of pairs, also endless. [Lean: `four_starts`] A bystander always exists as a meaning (u + u). [`bystander`]
- Of the 16 laws, 8 act at x, y; 4 also at x, y, x + y; 1 at all four. None of the four starts can be left out, because each is a different case. [Checked: `own.py`; Lean: `allBut_own`]
- "Act unless something other to both is there" (on one pair, `noCopy`) does nothing at x, y, x + y. [Lean: `frozen_at_three`]
- 26,488 other pairs in random worlds, open and closed: all four cases occur, none is withheld. [Checked]
- The four cases in the language, with `force` and "infeasible": `own.obl`, 8 judgments, 2 planted errors caught.

## What this does to the open point
"Something may act" is needed at four worlds, not at every one. **Two questions are left:** does something still happen once x, y and x + y are there? And can something silent to a pair stop it? The first version said that one question was left. That is wrong: "act unless something silent to both is there" acts at x, y and at x, y, x + y, and does nothing at x, y with a bystander. [Audit, Lean: `yes_at_three_is_not_enough`] If a selection is admitted and is total on all records (D7, line 39), both answers follow.

## Limits
- **Premise 1 does the work for open worlds.** A law that reads the whole present state, and not only by the pair's own queries, can stay open for ever: "if some sum is already there, act only on those pairs; otherwise on all". From four in a row it reaches 7 of 10 meanings and stops growing. It is nameless and acts at every start. [Checked: `own.py`]
- Premise 2: a law that sees how many is not covered.
- Which pair goes first stays open (A2, F20).
