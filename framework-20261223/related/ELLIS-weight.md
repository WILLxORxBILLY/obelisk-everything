**Saved by the framework session, Dec 29. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`9e1edbd0…`), after `checks/ellis/computed/fix_weight.pl` (read first) was run here on `e14f6e31…`; the result matches. It was written at Billy's "Force the one weight".
- Lean: `checks/EllisWeight.lean` (Mathlib v4.15.0). It matches the session's sha256 and compiles here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtieth/` holds `Z1_no_message.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 5 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Limits found by the framework session: silence for an outside reading is a demand on that reading, not F18 (which speaks of turns); the joint reply 1 0 1 1 of section 1 is what section 4 says a replacing step would make from 1 0 0 1, so in the bare register it must be supplied in the start, not made; the rule of the opposite assumes it goes along with fusion. The no-signalling argument for squares is Aaronson's (credited in the report). Whether any of it enters the chain is Billy's decision.

# Must each reply have one weight?

Agent-written, Dec 29, 2026. Thirtieth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review (points 2 and 5 of the answer, sections 1 to 5) and by the thirty-first run (`COUNT.md`, section 5).

The question left by `SQUARE.md` and `ONE.md`: the rule of squares rests on one premise that I only read into the register. Each reply weighs the same, whichever port is asked. Is that forced?

A **port** and a **reply** are pairs of whole numbers. A **rule** says how much a bracket counts. A **share** is the count at a port, over the count at the port and at its opposite together. A **joint reply** says how often each letter of one side comes with each letter of the other.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Yes, by a rule that the register already has: what happens on one side changes nothing on a silent side.** If the weight of a reply depended on the port, then a question on side A would change the shares on side B. That would be a message.
2. **No message gives the squares directly.** One joint reply and one port on side B are enough. [Lean, every rule: `no_message_forces_the_square`] The joint reply must be an uneven one, and the start must hold it.
3. **Squares never send a message by asking.** [Lean, every joint reply: `the_square_sends_none`]
4. **Which port is the opposite of which is no free choice either.** All choices are the same, up to which item is called x. [Lean: `plus_one_fails`, `a_first_port`]
5. **So two premises of `SQUARE.md` go off the list.** In their place, the reading from outside carries a second demand: it sends no message. That is the rule of silence, but F18 gives it for turns only.

---

## 1. How a message would come about

Take this joint reply: x with x, j with x, and j with j. Side B reads x, or its opposite. Side A asks at x, or at y.

| Rule | Share at B when A asks at x | Share at B when A asks at y |
|---|---|---|
| Plain count | 1/3 | 1/2 |
| **Squares** | **1/3** | **1/3** |
| Cubes | 1/3 | 1/5 |

[Lean: `the_message`]

With any rule but the square, side B could see from its own shares what side A had asked. No answer from A would be needed.

**Only the square is silent.** Let f be any rule that counts 0 for a bracket of 0, and that does not see a sign. If the shares at B do not depend on the port at A, then f(n) = n² · f(1). [Lean, with values in any field: `no_message_forces_the_square`]

*Why it is the same premise.* What side B counts at one of its ports is the total weight of one reply on side A. So "no message" and "each reply has one weight" say the same thing. But the first is a rule about two sides that the register has, and the second was mine.

*Which joint reply one takes matters.* With x with x and j with j, and nothing else, B's shares are 1/2 for every rule. [Lean: `the_equal_reply_is_silent`] So that one shows nothing.

**So the proof needs a start with an uneven joint reply.** In the bare register firing cannot make one from the equal one (section 4). But any start is admitted (eighteenth run), so there may be one. If every joint reply in the world were the equal one, any rule would do.

## 2. Does the register have this rule?

**For turns, yes.** F18: "If a and x are silent to one another, the target is unchanged". The two sides are silent to each other. So no turn on side A changes what side B compares. [.obl: Z1] The fifteenth run found the same for links: they carry no message.

**For a reading from outside, it is a demand.** Such a reading is not a turn, so F18 does not speak of it. I ask that it keeps to the same rule. [Mine]

**Nature keeps to it.** No experiment has found that a question on one side changes the shares on the other. If it did, one could send a message faster than light.

## 3. The opposite

`SQUARE.md` took the opposite of (a, b) to be (−b, a), from the language. Ask only this instead:

- the opposite of the opposite is the same port;
- no port is its own opposite;
- the opposite goes along with fusion. This is the one assumption that is left about it.

**Then it is (−b, a), once the right item is called x.** A port is the same with both signs. So the opposite of the opposite of p is p or −p. With p, some port would be its own opposite. [Lean: `plus_one_fails`] So it is −p. And then there is always a port whose bracket with its own opposite is one. [Lean, all sizes: `a_first_port`] Call that port x, and its opposite j. Every other port is made from these two, and the opposite of (a, b) is (−b, a).

## 4. A catch

**Asking sends no message. Changing the joint reply would.** Start with x with x and j with j. B's share at x is 1/2. Now let side A put [x, j] for its x, in the joint reply itself. Then B's share is 1/3. [Lean: `changing_the_reply_sends_one`]

So this must not happen. In the bare register it does not: a firing adds an item and changes none (step 83). In a formulation that replaces items, firing on one side would send a message to the other, even with squares. **So a formulation that replaces may do it only by turns that keep the length,** if it reads counts and has far sides. [Mine] In quantum theory it is the same.

## 5. What is supplied now

| For | Supplied |
|---|---|
| The test on three sides | The start, which hangs together. A reading from outside |
| Bell's number on two sides | The same. And the reading counts what a thing was made from (`PORT.md`) |

A reading from outside now carries two demands: it tells a word from its opposite, and it sends no message. I count both as parts of one line. [Mine]

**The next reduction is the last item: must a reading count?** With words alone, two sides never get above 2, and nature does. So a laboratory does count, if this is the right description. But nothing in the register has forced it so far. (`COUNT.md`: it is not forced. With yes-or-no comparisons the register even rules it out.)

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Weight.lean`, 9 theorems, no gaps, only standard axioms where printed.
- One `.obl` file, 5 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core. It works by twos and is about turns, so it checks only the first point of section 2.
- **The idea is known.** Aaronson wrote in 2004 that with a power other than 2, two far sides could send messages ("Is Quantum Mechanics An Island In Theoryspace?", quant-ph/0401062, read here). He also names the catch of section 4. New here is the proof for every rule on whole-number ports, from one joint reply.
- That no such message was ever found is general knowledge. I did not read an experiment on it for this run.
- F18, D1 and steps 78 and 83 were read, and not rerun.

| File | Holds |
|---|---|
| `Weight.lean` | Sections 1, 3 and 4 |
| `Z1_no_message.obl` | Section 2, for turns |
| `gen.sh` | Writes it |
