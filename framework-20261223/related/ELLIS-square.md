**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`d488c221…`), after `checks/ellis/computed/fix_square_2.pl` (read first) was run here on `f9179179…`; the result matches. Built here from the first version (`69d269d7…`) by `checks/ellis/computed/fix_square.pl` (each read first; text substitutions only); the result matches.
- Lean: `checks/EllisPower.lean` (Mathlib). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentysecond/` holds `Q1_adds_to_the_whole.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: The premise that does the work is that a port counts by its whole-number bracket; the bound 'power at least 1.998' assumes fair sampling; the Gleason remark is a likeness. Whether any of it enters the chain is Billy's decision.

# Why squares

Agent-written, Dec 28, 2026. Twenty-second run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: the premise is named, and section 3 names its assumption. Corrected on Dec 29 by the thirtieth run (`WEIGHT.md`): sections 4 and 5.

The question left by `PORT.md`: a pool of replies is counted against a port by the squares of the brackets (step 78). Is the square supplied, or is it the only rule that works?

A **port** (a, b) and a **reply** (c, d) are pairs of whole numbers. Their **bracket** is a·d − b·c. The **opposite** of the port (a, b) is (−b, a). A **rule** says how much a bracket counts.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The square is forced.** It is the only rule in which a reply weighs the same, whichever port is asked. [Lean, every rule: `only_the_square`]
2. **So the rule for chances in quantum theory is not a supplied thing here,** for one pair. What it rests on is smaller: a port has a size and counts by its whole-number bracket, each reply has one weight, and it is given which port is the opposite of which.
3. **By twos there is nothing to choose.** There the square is the comparison itself. [Lean: `by_twos`; .obl: Q1]
4. **Nature agrees.** Another power would change Bell's number. The most exact experiment needs a power of at least 1.998, if the photons that were caught are a fair sample.

---

## 1. Three conditions

Let f be any rule at all: f(n) is what a bracket of n counts.

- **Silent counts nothing.** A bracket of 0 means that port and reply are one (step 78). So f(0) = 0.
- **One port, one count.** (a, b) and (−a, −b) are the same port. So f does not see a sign.
- **One weight.** A reading has two answers (D1): the port, or its opposite. So each reply is shared between the two. How much the reply weighs is a fact about the reply. It does not depend on which port is asked, except for the size of that port:

> count at the port + count at its opposite = size of the port × weight of the reply

**Then f(n) = n² · f(1).** [Lean, for every rule with values in any field, such as the real numbers: `only_the_square`]

**The size is not an extra wish.** It is enough to ask for this: if one reply weighs r times as much as another at one port, then it does so at every port. [Lean: `only_the_square_by_ratios`] And if the total did not grow with the port at all, no rule would be left. [Lean: `no_rule_without_size`]

*How.* Ask with the replies (1, 0) and (1, 1) only. They already give f(a + b) + f(a − b) = 2 f(a) + 2 f(b). That is the law of the parallelogram, and only the square obeys it. [Lean: `from_parallelogram`]

And the square does meet the conditions, with size a² + b² and weight c² + d². [Lean: `the_square_does`]

## 2. What goes wrong with another rule

**No other power works.** [Lean, every whole power: `no_other_power`]

Take the plain count, f(n) = |n|, and the replies (1, 0) and (1, 1):

| Port asked | Weight of (1, 0) | Weight of (1, 1) |
|---|---|---|
| (1, 0) | 1 | 2 |
| (1, 1) | 2 | 2 |

[Lean: `plain_count_fails`]

At the first port the second reply weighs twice as much as the first. At the second port both weigh the same. So the question would change what is in the pool.

## 3. What nature says

Let a bracket count to the power k, and take the four directions of a usual Bell experiment. [Program]

| Power | Bell's number there |
|---|---|
| 1 | 1.657 |
| 1.998 | 2.8267 |
| **2** | **2.8284** |
| 3 | 3.469 |
| 4 | 3.771 |

The most exact experiment gave 2.82759 ± 0.00051 (`TEST.md`). If the photons that were caught are a fair sample, faults make the number smaller and not larger. Then the power is at least 1.998, taking two of the stated errors. That experiment had to assume a fair sample. The experiment that did not (Hensen, 2.42 ± 0.20) gives only a weak limit: at least 1.26 in the same way. A power of 3 would give 3.47 at the same directions, and nobody finds that. [Mine]

## 4. What this rests on

- **One weight for each reply.** This is the condition that does the work. I read it from two things: a reading has exactly two answers (D1), and no port is singled out (decision 3). [Mine] `WEIGHT.md` finds the better ground: otherwise a question on one side would send a message to a silent side.
- **The opposite of (a, b) is (−b, a).** Step 78 takes this from the language ("v6's interior duality"). For the start it says that x and j are each other's opposite: the two answers of one word. `WEIGHT.md` shows that every other choice is the same one, up to which item is called x.
- **A port counts by its whole-number bracket.** This is the premise that decision 3 and D1 do not give. It comes from `PORT.md`: the view counts what a thing was made from.
- **Whole-number ports of every size.** If one knew only the angle between a port and a reply, other rules would be possible for one pair. That is why Gleason's well-known theorem of 1957 needs at least three dimensions. Here the ports have sizes, because they count what a thing was made from (`PORT.md`), and that is enough. [Mine. The remark on Gleason is general knowledge, and a likeness only: Busch's version of 2003 works in two dimensions too, with more general questions.]

## 5. What is supplied now, for Bell's number

1. The start and that a step has happened.
2. That a reading counts what a thing was built from (`PORT.md`).
3. ~~That the count goes by squares.~~ In its place: ~~one weight for each reply, and which port is the opposite of which~~ that a question on one side changes nothing on a silent side (`WEIGHT.md`).
4. One joint reply on both pairs.
5. That a laboratory reading is such a reading.

**The next reduction is item 4: where does the joint reply come from?** The two sides are two pairs that are silent to each other. By the sixteenth run, what is not linked is never joined, at any depth. So firing on the two sides alone cannot make a joint reply. The question to force is: what is the least that must be in the start, so that two far sides share one reply? I expect one item that joins both pairs, or a chain of links between them. (`JOINT.md`: one item, on three sides.)

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Power.lean`, 8 theorems, no gaps, only standard axioms where printed.
- One `.obl` file, 3 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core. It works by twos, so it checks only the third point of the answer.
- The table of section 3 is arithmetic by a program. For powers other than 2, each port is brought to the whole by itself.
- D1 and step 78 were read, and not rerun. Step 78 proved that the square adds up. New here is that nothing else does.
- That squares follow from conditions like these is known in physics in several forms. Step 67 names Gleason (1957) and Busch (2003). I did not read them for this run.

| File | Holds |
|---|---|
| `Power.lean` | Sections 1 and 2 |
| `Q1_adds_to_the_whole.obl` | Point 3 of the answer |
| `gen.sh` | Writes it |
| `bellk.lean` | The program of section 3 |
