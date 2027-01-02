# Does the law forget its start? An answer without an order

Agent-written, Dec 28, 2026. Corrected after an audit (`audit12/AUDIT12.md`). Part 3 is new since the audit: proved in Lean, not audited.

**The question.** Shares along a run depend on the order (`depth/DEPTH.md`). F13 gives ways to read an item that need no order: its meaning, and how it was made. So ask it for each.

**Premises.** The law "every positive pair performs", each ordered pair once (`PREMISE-LEDGER.md` line 71: "A session's choice"). Results are kept as new items (decision 2). An item is how it was made (F13), and two start items with one meaning are two items. Whether a repeated act makes a new item is open in the register (O14.1; F11 line 31 leans to yes). A finite start.

## 1. By how things were made: nothing is forgotten
The start is the items that nothing made. [By definition]

## 2. By meaning alone: the amounts are not fixed
- **Endlessly many.** If something is other to x, then x, [[x,y],y], [[[[x,y],y],y],y], ... are endlessly many different items with the meaning of x. [Lean, any size: `no_end`] F13's own example: "[[a,b],b] // same profile as a". An item silent to everything is never used or made, so its amount stays. [Lean: `silent_stays`]
- **Two starts can meet.** One ordered pair at a time: two starts that reach the same meanings, with no silent items, can come to exactly the same amounts of every meaning after finitely many acts. [Lean, any size, by the auditor: `Meet.lean`, `they_can_meet`] Smallest example: {x, y} after one act holds x, y and x + y, which is another start. {x, y} after two acts and {x, x, y} after one act both hold 2 x, 1 y, 1 (x + y).
- **But not if both orders of a pair act together** (x on y, and y on x, as one step). Then each amount stays odd or even for ever, as in the start. {x, y} and {x, x, y} never meet. [Lean, by the auditor: `parity_kept`, `never_meet`. Known for one pair in rounds: `checks/Together.lean`, `odd_stays`]
- What is present bounds the start, though it does not fix it.

## 3. By meaning with signs: nothing is forgotten
Give each made item a sign that turns round when actor and target swap: [u, v] and [v, u] have the same meaning and opposite signs. Any such choice of signs will do.
**At every moment, in any order, each act once, for every meaning w:**

    signed amount present + signed amount waiting = the start's amount of w

[Lean, any size: `chain/Remember.lean`, `signed_balance`] Reason: all the positive pairs come in opposite twos, so together they give nothing. So whenever no pair is half done, the signed amount present is the start's amount.
**Known before:** for the run in rounds, `CHAIN.md` step 73: "The signed total of every meaning never changes", and `related/Pusey-third.md` line 69: "It is still only the start." New here: single acts in any order, and what waits.
A sign needs a direction, actor against target. `CHAIN.md` step 28 lists a shared sign reference as supplied.

**What must be read for this.** The present items, each read by how it was made: a pair (u, v) is done exactly when [u, v] is present. [Lean: `done_iff_present`, `waiting_from_present`] The order of the acts is not needed. But meanings and amounts alone are not enough: two worlds with the same amounts can have different amounts waiting (`they_meet`), and signs are read from how items were made. So this is a fact about a run. A law that reads only meanings and amounts (one reading of decision 4) cannot use it.

Without signs there is the plain count: present + waiting = start + all the pairs that would make w. [Lean: `balance`] That is bookkeeping, true for any table.

| Read by | The start's amounts |
|---|---|
| how each thing was made | kept |
| meaning and sign | kept exactly, whenever no pair is half done |
| meaning alone, both orders together | only odd or even is kept |
| meaning alone, one order at a time | not fixed |
| meaning alone, in the finished world | only which meanings are reached (and the silent items) |

**Withdrawn.** "Each pair once does not fit with a selection that reads only the meanings present." It does fit: "make the meaning with the fewest items" reads only amounts and never needs a used pair. Also withdrawn: "nothing that selects can tell the two starts apart from then on". What is waiting still differs, and can show later.

**Limits.** The law is a premise (`CHAIN.md` step 79). "Not fixed" does not mean "could be anything".
