# What the start alone fixes about before and after, and what must be supplied

Date: Dec 30, 2026 (UTC). After audit 26 (`audit26/AUDIT26.md`). The earlier version is `TIME.before-audit26.md`. Nothing in the repository was changed.

## 1. Before and after [Lean: `Order.lean`]
**Question.** Everything that can be compared gets compared, in every run (Billy, Dec 30, as reported). In which order is not said. What is then fixed about before and after?

1. *Admissible.* All orders that leave nothing out, one act at a time, each thing after its two makers.
2. *Kept.* What was made of what (decision 2).
3. *Collision.* Two such orders from one start can do [x, y] and [y, x] either way round. The things are the same.
4. *Required?* Only what all of them agree on is fixed by the start (step 90).
5. *Least added distinction.* **Of two made things, a is before b in every order that leaves nothing out exactly when a went into the making of b.** [`before_iff`] More: **any order of finitely many made things that respects the making happens.** [`any_order_happens`] So no question about the order of finitely many things has a fixed answer but those that "went into" gives. (Start items are there from the beginning.)
6. *Repeat after composition.* "Went into" is inside the thing, so company changes nothing.

For endlessly many things one thing more is the same in all of them: each has only finitely many before it. [`few_before`]

**This is about all orders, not about the runs of one rule. One rule fixes more.** In rounds (all that is ready goes) a comes before b as soon as a is less deep, also if it did not go into b. [`one_rule_fixes_more`] From one x and one y no rule that names nothing does one act at a time at all (step 168). So:
- If only the two decide *when* (the question step 172 has put to Billy), the order is that of depth.
- If that is not said, only "went into the making of" is fixed.

## 2. What hangs together meets
Not new: `linked_is_near` (sixteenth Ellis run), `InRounds.near` (step 148). Two things that hang together are other, or something is other to both, so they go into one later thing: two acts after something other to both is there. In a row, ends d links apart take d acts (own search up to d = 5).

## 3. What must be supplied [Lean: `what_gets_made`]
- **What gets made needs the start, decision 2 (each act leaves one thing, and it stays), and "yes, all of it".** "Only those two", "no names" and "present state only" are not used. They bear on when, and on chance.
- **"All of it" contains decision 1.** It speaks of things done. With two others in the start it says that something is done. So step 63's list keeps two items: the start, and one about doing. The second is now "all" in place of "at least one".
- F2 as it stands ("At least one distinction exists") gives the two others. It need not be read as "performed".
- *The reading.* "Can be compared" is read as: there, and other. As the question was asked, "can" meant "is allowed" (Runs M and T). With that meaning a law that allows nothing would meet the answer, and decision 1 is still needed.

## What I had wrong
- "At most two acts on" (section 2). In a row of four it takes three.
- "'Something happens' does not need to be supplied." It does. It is inside "all of it".

## Checked a second way
All 90 orders of six made things: "always before" and "went into the making of" are the same pairs; for every other pair both orders happen. [`order.py`; `order.obl`, 4 judgments, a planted flip is refused]
