# Audit 47: joint primitive closure

Date: Jan 1, 2027 (UTC). Checked: `closure/w/CLAIMS.md`, `Closure.lean`, `real.py`; beside them the handoff, the two contact proofs, Origin 59, 62, 63 and `Terms.obl`. Nothing outside this folder was changed. I ran nothing from the repository.

## Verdict
**The answer "no" stands. The reason given for it does not.** "Two of the demands exclude each other" mixes two things: *who acted* (the handoff's "legal physical origin") and *who acted first*. Only the second excludes a shown sign.
**And there is a stronger fact that the claims miss: for two acts on one thing, native words have no minus to show.**

Rebuilt: `Closure.lean`, no `sorry`; `real.py`, same numbers. Mine: `Audit47.lean`, core, no `sorry`, axioms at most propext, Classical.choice, Quot.sound; `numbers/signs.py`.

## (2) first: two orders are mixed
| | Inside one making | Two acts on one x |
|---|---|---|
| The two | [u, v] and [v, u] | [[x, a], v] and [[x, v], a] |
| Native sign between them | always minus | **always plus, if both are allowed** [`two_orders_no_minus`] |
| Told by comparing? | never (`told_turn`) | yes, if x + a and x + v mean different things [`which_act_first_is_told`] |

- *Why plus.* If both orders are allowed, a and v are silent to each other. If a and v are other, not both orders are allowed [`not_both_allowed`].
- B's theorem is about the left column. A, C and `makers_stay` are about the right one. B says "the two orders" of both. So "nothing that happens depends on it" is false for the right column: what stands between is another thing, and a law on meanings can read it.

**Is `NotAsking` the right class?** For the left column yes. But:
- *Origin's gate is not in it,* if an act is written (target, actor). `meanings_do_not_ask` needs a law that treats the two alike. A law with roles asks [`a_role_asks`].
- *The own-step rule of round 46 is not in it either* [`own_step_asks`]: it wants [y, x] and is content without [x, y]. So B and E do not fit together as written. Repair: ask for both orders. That rule does not ask who was first [`both_step_does_not_ask`], and with "it goes on" it gives all of it in the bare frame, and never gets stuck [`both_step_enough`].

## (1) The two-sector model
Fair, with three things said: what is left over is a plain label (the same or not, nothing between); it is left alone; the route and the recombining are supplied.
- **What may be kept:** just what is the same after both orders [`what_may_be_kept`]. Who acted, on what, where it ended, both parents without order: all may be kept [`who_acted_may_be_kept`]. Which came first may not.
- **The left-over recombined too:** then the sign shows for certain, also where the left-over told the order [`recombined_too`]. Same word: route and left-over agree. Opposite word: they differ. After that it no longer tells the order. So it is "not both from one run", not "never both".
- **Undone:** x + a is the end plus the last actor. One who holds the route can take it back. Then the sign can show.

## (3) C, on the real matrices
- Numbers right. On rank eight witnesses 3 and 35 read the two kept values, 39 and 71, differently. On rank six they do not.
- **"The same bit … makes the two orders leave different displaced values" is wrong.** They differ because a and v differ. The bit only makes the witness *read* it. On rank six the kept values differ as well, 39 and 23, so the sign is hidden there too, with no gate bit.
- **The lap's sign.** Native words: +x after the lap on both ranks (`signs.py`, with words that square to +1). In general it is the squares of a and v; the order leaves nothing [`a_lap`]. The −1 belongs to the sum-lifts on the star (3, 35, 4, 68) only: I get −1 there.
- **And only with the same signs on reuse.** Negate both parents of one U, and the lap gives +1. Origin 62 says so (line 47): "The square supplies no such sign continuity." CLAIMS leaves it out.
- The second order is no legal next step of the handoff (Origin 62: "an algebraic control"). What could be set side by side is a lap and a stop.

## (4) D
Right for the sum-lifts: +1 on one pattern, −1 on one, none on 14. **Wrong as "never both" in general:** the native products x + y and z + w change places with a minus in just the 8 odd patterns, just where they can meet. So for native products it is always both.
In Lean `never_both` is only about four bits. That the lifts have one minus just for 1111 is from the contact proof and `Terms.obl`, not from this file.

## (5) E and F
- `four_worlds` and `both_orders_is_all` are right. The second is close to the definition of "all".
- F: half and half is right, by pairs. `any_run_of_signs` is shown for one tower, beside one first world. It gives no measure, and the word should go.

## (6) Already there
- *Chain:* an item never tells the order (104); the sign is in the record, without a choice for the same start items (100); everywhere or nowhere (106); who acts on whom turns the sign, and by full beats the net stays (26d, 138); twice the same turn leaves a sign (26c).
- *Origin 62 and 63:* progress, payment and reference do not give one another (the seven models); the star; the need for sign continuity; a second order is no legal step; a lap looks like a stop.
- *Known elsewhere* [from memory]: which-way records and the eraser (Wootters and Zurek; Scully and Drühl).
- *New, as far as I found:* `needs_no_reference` as an "if and only if"; that the handoff's own kept value is the which-way record; here: `two_orders_no_minus`, what may be kept, and that the own-step rule asks.

## (7) Minimal?
Only enough, and the second list is not even complete.
- *Makers kept:* to have the sign matter, a law has to ask: needed. "It goes on": needed for progress. The rule on what may not wait is a third line, needed for "all of it" only. So three, not two.
- *In place:* add the sum-lift itself (it is not a native act), its signs kept on reuse, and leave to route an act against not acting. That none can be left out is not shown.
"The least, so forced": no.

## (8) Words
"Reference" has two senses: a route that runs along (A, C), and a choice of signs for the start items (B). "Sign shows": by recombining (A), or in the record (B). "Origin": who, or who first. "Closure": Origin 62 uses it for the ten things made from four.

## (9) Premises
- `Words` allows words in which the minus is nothing [`no_words`]. "Other sign" says something only with `words` and `minus_is_something`. Say so at each theorem.
- `new` follows from `Adds` [`new_is_no_premise`].
- `makers_stay` is that different lists of acts give different things: true by decision 2.

## Replacement wording
- **Claimed answer:** "No. Nothing forces the next act. And nothing native shows a sign between two orders of acts on one thing: if both orders are allowed, the native words are equal. A minus is there inside a making, [u, v] or [v, u], where no comparison tells it; or between sum-lifts, which are supplied."
- **A:** "What is left over, if left alone, either tells which order it was, or the sign can show. Who acted may be kept in both cases. If the left-over is undone, or recombined with the route, the sign can show, and then it no longer tells."
- **B:** "This is about the order inside a making. Under a law that treats the two makers alike nothing depends on it. A law with a target and an actor, such as Origin's gate, is not of this kind."
- **C:** "The two orders leave different displaced values, since the actors differ. The gate's bit makes the witness read it. For the native acts there is no minus to hide. For the supplied sum-lifts the minus is hidden while that value is held. After a lap it can show against a stop, if a route is supplied and the lifts keep their signs on reuse."
- **D, end:** "Never both, for sum-lifts. For the native products it is always both."
- **E:** "…'it goes on' and a rule on what may not wait. The own-step rule asks who was first; 'both orders first' does not, and is enough too."
- **Last paragraph:** "Enough, not shown least. Makers kept: a rule that asks, 'it goes on', and a rule on what may not wait. In place: sum-lifts, their signs kept on reuse, a route, a recombining, a promise that it is done, and no record left of which order."
