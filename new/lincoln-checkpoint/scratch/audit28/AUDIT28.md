# Audit 28 of FIRST.md, First.lean, given.obl

Dec 30, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `given.obl` has 7 judgments, all pass, a flip is refused.

## Verdict
- **What holds:** if each thing took finitely many steps to make, then two given things are other (`an_end_settles`, `so_two_are_given`, `two_given_others`). That is solid.
- **What fails:** "no making brings about the difference; silence obeys every rule on any past". `Rules` leaves out a rule of the chain: only two *others* make something. With it, silence fits only a past in which nothing was made. And the ladder's own making tells its whole table, with nothing given.
- **More than was asked:** there is a world in which *nothing* is given and every rule and answer is obeyed. So only finiteness makes anything given. The comparison does not, nor "Yes, all of it", nor decision 2.
- **"The start and decision 1 are one supply" fails.** There are still two: a fact and a rule.

## The points

**(1) Silence.**
- As an argument about the register it is small and right: F2's third line does not follow from the first two and "adds up". F2 says so itself: "These are the assumptions of the comparison model" (line 10).
- But step 3 of the note says that "all silent" and "some other" agree on *what was made of what*. They do not. In the chain a thing is made of two others only (`From`, `Reach`; a silent pair makes nothing). So a making is a witness of a difference: `silence_needs_nothing_made`.
- In the ladder, any table that obeys all the rules is the one put in (`ladder_tells`). So "there too the difference is put in from outside" is false.
- `Settle` is a demand nobody made. Without it, and with finite making only, the claim survives: that is `so_two_are_given`.
- `given.obl` has cases with things made of two silent items ([p, p]; [p, q] with no link). The process has none.
- The register answers the question outright. D3, line 19: "The `input` leaves are _probes_ drawn from a supplied comparison relation."

**(2) One item or two?** Two, and neither holds the other.
- "All of it" holds in silence, with nothing made (`rule_without_fact`). So it does not hold the fact.
- Two others may be there with nothing made (`fact_without_rule`). So the fact does not hold the rule.
- Decision 1 follows from the two together (round 26). It is not the start, nor a part of it.
- The start holds more than decision 1 gives: how many items, which links, copies, silent items (step 180: "all of that net counts"). Only its *least* form is one difference, and to take the least is the algorithm's choice.
- So of steps 63 and "What is supplied", item one stays (the start). Item three ("whether anything fires: one global bit") is now set by "all of it" in place of decision 1. The count is the same as after round 26.

**(3) `only_one_thing`.**
- Decision 2 says: same makers, same thing. The premise says far more: alike *all the way back* is one. `no_beginning` obeys the first and has endlessly many things.
- Decision 3 says that a rule names nothing. It does not say that things nothing tells apart are one. Step 32: "Two remain two". The note's own `swap` shows x and y to be such a pair.
- *Copies:* the line contradicts accepted steps. CHAIN.md 295: "A copy needs no added name ... start items are already told apart by place (`Item.start i`; step 58 needs two x's in a start to differ)." A copy is one item more, not a name.

**(4) Can a past with no beginning obey everything? Yes** (`no_beginning`). Each thing was made of two others. Each two others make a thing, and only one ("all of it", decision 2). Comparison adds up. A clock in whole numbers puts each thing after its makers, so nothing goes round and nothing waits for more than its two. Its rule, "all others go", reads meanings and names nothing. *How:* close the ladder under making, and let the two makers of a rung make just that rung. It breaks one thing only: going back never stops. So finiteness alone decides.
 Where it is written: D3, line 11: "Every program is a finite binary tree"; F11, line 3: "a finite construction"; F20: "a finite sequence". **F13 does not say finite.** The note cites it for that.

**(5) `swap`.** Right for making and otherness. The order of writing goes along: [x, y] goes to [y, x]. The sign too: x·y goes to y·x, its opposite, and that keeps all products as long as x and y have squares of one sign. So nothing marks an *end*. What the swap turns round is which order is called plus (step 26d). [the sign: on paper]

**(6) Already there.**
- Step 180: "the start is all that comes from outside"; decision 1 "gives two others, and with them the world of one x and one y"; "the least that decision 1 asks is one link". So `they_start_it_all` is its corollary.
- `Time.something_iff` and `Audit26.start_has_two` (round 26): if two things ever there are other, two start items are. `two_given_others` adds only that they went into the thing.
- Step 56: a pair can not be added.
- **New:** the question asked of any past at all, `an_end_settles`, `so_two_are_given`, and that a beginning comes from finiteness alone.

**(7) Fewer than two given.** Your loop A = [s, B], B = [A, s] obeys the rules. So does one given thing with no loop: each thing made of s and the one before it, back without end (`one_given`). And none given, three things each made of the two others (`three_in_a_loop`). Finiteness excludes all three. "Two" needs it as much as "something" does.

## New wording
- **Answer:** "Something must be given if every thing took finitely many steps to make, as D3, F11 and F20 have it. Then two of the given things are other to each other, and that is enough. Without that there is a world in which nothing is given and every rule is obeyed."
- **Step 3:** "*Collision.* The rules of comparison alone allow a table in which nothing is other to anything (`silence_fits`). There nothing is ever made, for only two others make something. So F2's third line can not follow from the first two."
- **Step 4:** "Decision 1 needs a difference. A making needs one already. So in a past that comes to an end, the first one is given."
- **Nothing given:** "... from the empty record nothing is ever made. (If one also takes things made alike all the way back for one, nothing given leaves one thing only. No decision says that.)"
- **What is supplied:** "Two things, a fact and a rule: **something is other to something** (F2's third line; the start, in its least form), and **all that can be compared gets compared**. Decision 1 follows from the two. What more is in a start (which net, copies) is supplied besides."
- **Copies:** "A copy in a start is one item more. The least start has none."
- **Limits, first point:** "A past without beginning is not absurd. There is one that obeys every rule and answer, with nothing given (`no_beginning`). There the making itself tells who is other to whom. Only 'finite' rules it out."

## Proved here (`Audit28.lean`, core only, no `sorry`)
`silence_needs_nothing_made`, `ladder_tells`, `no_beginning`, `one_given`, `three_in_a_loop`, `rule_without_fact`, `fact_without_rule`. Axioms: at most propext, Classical.choice, Quot.sound.
