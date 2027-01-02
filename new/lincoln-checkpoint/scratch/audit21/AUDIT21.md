# Audit 21 of TwoForward.lean

Dec 30, 2026 (UTC). Agent-written. All five files were rebuilt; no `sorry`; the same axioms as stated. Finite, Past and GoBack are the files on the walkthrough branch.

## Verdict
**It holds.** I could not break it. Two things must be said in the claim: *x and y are always at hand*, and *a mark may wait*. Several hands go too, and I proved that in general.

## The claims

| # | Claim | Result |
|---|---|---|
| 1 | The mind without a hand is told only the two meanings at the marks | **Holds.** `Mind2.next` gets its own state and two meanings. When a mark is past the end of the list the tick changes nothing, so the mind learns nothing from it (and all then stand still for ever, in both machines). The first tick is right: the hand and both marks begin on x |
| 2 | Nothing is told about "same place" | **Holds.** The copy stops because its own rule says "take", not because it is told that the marks meet |
| 3 | "Any mind with one forward mark and one hand" | **Wording.** In One.lean the mark goes on at every tick. A mind whose mark may wait is not covered there. My theorem covers it |
| 4 | "Can be replaced" | **Wording.** The file shows that each list of the old mind is a list of the new one. The other way round was missing. Both ways hold (`hands_are_marks`) |
| 5 | `no_hand_misses` is the fair case of one mark and no hand | **Holds**, and it says more: the mark may also go back. It speaks of a sequence of made things and not of a `Mind`; I put it in those terms (`one_mark_misses`) |
| 6 | Two is the least | **Holds only with x and y always at hand.** That is a gift: it does the work of two marks that never move. If nothing is at hand but what the marks stand on, three marks are not enough, whatever steers them (`three_marks_miss`), and four are (`four_marks_do`) |

## Several hands
**Yes.** A mind with marks J that only go forward and hands K can do without the hands if it gets one more copy of its marks for each hand: (k + 1) · f marks for f marks and k hands. For one mark that is k + 1. The mind stays finite and the lists are the same both ways. It does not matter what the things are, what is told of a thing, what a comparison makes, or what is always at hand. [Lean: `hands_are_marks`, `fine_new`]
*How:* the copies for a hand stand where that hand took last. When it takes again, they run the old mind on from there until it says "take" for that hand.
*Limits:* a hand takes from a mark, not from another hand. For one mark I have an argument on paper that taking from hands is fine too: a follower that nobody needs any more walks to the first mark and goes along with it. I have not shown that so many marks are needed for the same list. For leaving nothing out, two are always enough (x and y at hand).

## If the second mark may only read
**Then it fails.** Every act then uses only x, y and the thing at the first mark, and [[x, y], [x, [x, y]]] is never made. This is so for any number of reading marks and hands, any mind, also with endlessly many states, and whatever it is told. [Lean: `second_must_act`] That things may be made again does not help.
*What the second mark is for:* to be the other maker. An act between two made things needs both within reach at one moment. It reads only to find its place.
*Not settled:* whether a second mark that acts and moves, but is not read, would do.

## New wording
- Claim: "On a list of events, with x and y always at hand, a finite mind with two marks that only go forward (each tick, each goes on by one or waits) and no hand, told only the two meanings at its marks, leaves nothing out. Two is the least."
- Add: "If x and y are not at hand, four is the least: one mark stays on x and one on y."
- Hand: "Any hand can be replaced by one more copy of the marks. So one mark and k hands become k + 1 marks, with the same list."
- Second mark: "It must act. A second mark that only reads is no help."
- Chain, step 97, "Open: whether two forward marks without a hand are enough on a list of events": settled, yes.

## Proved here (`Audit21.lean`, core only, no `sorry`)
`hands_are_marks`, `fine_new`, `second_must_act`, `one_mark_misses`, `three_marks_miss`, `four_marks_do`. Axioms: propext, Classical.choice, Quot.sound.
Build in `build/`, in this order: Finite, Past, GoBack, One, TwoForward, Audit21. `check.py` was rerun: 4,000 of 4,000 the same.
