# Audit of Sure.lean, SureOnce.lean and sure/CLAIMS.md (Jan 1, 2027 UTC)

Both files rebuild to the same bytes, and the three programs run as said. All thirteen theorems are right. Own check: `AuditSure.lean` (7 results, no `sorry`, standard axioms), `sure48.py`, `sure48.txt`.

**In one line: the theorems hold, but the lines on the list do not fall together.** Claim 4 is wrong as said. "Every deep enough thing has both" in claim 6 is false. "Once" is not needed for both, and it brings "each way once" back to the list.

## Is "reads what it can be sure of" smuggled in?
It is one premise in place of two, and it is the stronger one. It holds five things:
1. The reader is one of the things.
2. It knows the laws, also a rule on what strangers do. Nothing in z shows that rule.
3. **It knows the whole start.** This is not said, and it does the work. In `Sure` the net N is fixed. Let z know "in step, all of it, from some start", and not which start items there are. Then it is sure of just the less deep things made of start items that went into IT (`sure_without_the_start`). So with four in a row, a thing that only x1 and x2 went into is sure of one pair, and there the shares swing for ever (0.52 to 1.24 and 0.685 to 1.631 times even, in turn). There is such a thing at every depth. And no thing can tell that there is no further start item.
4. It reads ALL that it is sure of, each act once.
5. The moment: "at every moment from when z is there" is in the definition. So the moment is not found to drop out. It is taken out.

"It reads its own past" needs none of 2 and 3: a thing is how it was made. So with no rule on the order the new premise gives back the old one. With a rule, what is read hangs on z's depth alone. That is the class of audit 14a again, with n = the depth of the reader.

## Claim by claim
**1. Too strong.** Fair: "one premise in place of two, and the order of the acts stays supplied".

**2. Right, and old:** `Happen.what_a_thing_tells`, round 46. New: "by then", and that it stays so with one way and "all of it". (That a process knows just what is in its past is also known from computing, Chandy and Misra 1986. From memory, not looked up.)

**3. Right.** One half is old: `Happen.a_deep_act_tells`. New: "and no more", and any clock.

**4. Wrong as said.** The clock and a bend do not exclude each other. In step, with both orders, one and the same thing is sure of both twins on each link of a ring, and has one twin of each in its own past (`one_thing_two_readings`; 16 of the 80 things of depth 3 have such a ring). What shuts out the bend is "it counts all it is sure of alike". If z reads its own past only, though it could be sure of more, there is no clash: steps 326 and 330 are about just that world.
And z knows what went into it. So it is also sure which of these acts are its own past. Claim 6 uses just this for "once". Used here too, both are there already: an even share of what it is sure of, and a bend in its own past. So "once" is not needed.

**5. Right, if z knows the start,** and the net is as in step 162 (finite start, hangs together, silence breaks somewhere). It holds for all things but finitely many, so there is no weight on readers. Its own making is one act among very many. On one x and one y the share swings. But a weight is left on what is read: each thing once.

**6. Half right.**
- *The numbers.* `same_numbers` speaks of two choices, not of worlds or moments. The missing steps are now proved: every such world is a choice (`a_world_is_a_choice`), and in any two of them, from when a thing of that depth is there, the less deep things match one to one, meaning and depth kept (`sure_of_the_numbers`). So z is sure of the numbers, and so of the share, if it knows the start. It is not sure which things they are. That is another "sure" than in the Lean: of a number, not of an act. By `Sure` itself it is sure of its own past only (`once_sure`).
- *"Every deep enough thing has both" is false.* In every such world and at every depth there is a thing with no ring at all behind it: x with what was made last (`not_every_thing_has_a_ring`). Step 322 had that (`no_ring`). "Each thing tried" were 20 to 100 by lot. "Nearly all, each thing of one depth counted once" needs the weight on readers again.
- *The bend is overclaimed.* `a_ring` and `rings.py` are about rings of three things. Ellis needs rings of four and of six round a link of his net, many, as many pieces for each link, and unrelated (run 83: each in one nearer thing). None of that is shown here.

**7. Does not hold.** What it says is "in one world there are even shares for all deep things, and rings with a sign behind most". That is not geometry. Ellis's least squares come from a mean over ways.
- **With "once" the step from "each thing once" to "each way once" is lost** (step 334, run 83). Its proof asks that the thing with one link turned is there too (`closed` in `EachWay.each_way_once`). In a world of "once" it never is (`no_turn_stays`). All things that hold a link hold the same twin (`one_bend_for_all`). So there is no mean over ways inside such a world, only over choices of who goes first, and a weight on choices is supplied. So "each way once" comes back.
- There is a good side, and it is new: in such a world all readers agree on the sign of every ring. With both orders each has its own.
- *Missing from the list:* z knows the laws and the whole start; each thing read counts once; that own past is picked out for the bend; who goes first; each way once; that the rings are unrelated, and how rings of four and six weigh.

**8. Right, and two prices more:** each way once (see 7); and the native reference for the sign, which the audit takes from [x, y] and [y, x] both held.

**9. Right.** Ready tools: step 162's file already has real-number versions, `any_lot`, `any_beat`, `to_one`.

## Wording
- **1:** "Say that the reader is a thing that knows the laws and the whole start, and reads all that follows from its being there. That is one premise in place of 'what it reads' and 'when it looks', and a stronger one. The order of the acts is still supplied."
- **4:** "In step a thing is sure of both twins of all that is less deep. Count all that alike and there is no bend. Its own past still has one."
- **5 and 6:** "In step, and knowing the start, every thing but finitely many is sure of a nearly even share, in linked nets. No weight on readers is needed for that. The bend is in its own past, for most things, not for all."
- **7:** "For the share the weight on readers falls away. For the geometry it does not."
