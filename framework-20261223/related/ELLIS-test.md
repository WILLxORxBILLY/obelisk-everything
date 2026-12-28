**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`fe2b0eb1…`). Built here from the first version (`76552e15…`) by `checks/ellis/computed/fix_test.pl`, `checks/ellis/computed/fix_test_2.pl`, `checks/ellis/computed/fix_test_3.pl` (each read first; text substitutions only); the result matches.
- Lean: `checks/EllisBell.lean` (Mathlib), `checks/EllisSquare.lean` (core). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentieth/` holds `B1_bell.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: Bell experiments measure at directions between the words, so what the data contradict is the claim that every yes-or-no measurement is a word; signed words on stabilizer records are known not to exceed 2; the strict bound below the root of 8 has no physical content. Whether any of it enters the chain is Billy's decision.

# Is there a testable number?

Agent-written, Dec 28, 2026. Twentieth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: point 3 of the answer, section 3, and the credits.

The question left by `SHORT.md`: is there any number here that does not depend on the start, and that a measurement could contradict? I expected the answer to be no, because the register has no ruler.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Yes, there is one, and I was wrong.** It is Bell's number. It is made of yes and no only, so it needs no ruler and no clock.
2. **With signed words alone it is never above 2,** for any start, any record and any pool.
3. **Nature gives more than 2:** 2.42 ± 0.20 in one experiment, and 2.82759 ± 0.00051 in another. These experiments turn their instruments to directions between the words, so the words cannot even express what they measure. **What the data contradict is the claim that every yes-or-no measurement is a word.**
4. **With whole-number ports the number goes above 2.** The first port beyond the words gives 14/5 = 2.8. All ports together stay below √8 = 2.8284. Nature agrees with that, as far as anybody can tell.
5. **It is no new prediction.** Quantum theory has the same limit. And it says nothing about the universe at large, which was Ellis's question.

---

## 1. The number

Two sides, far from each other. One side reads a or a′, and the other reads b or b′. Each reading is +1 or −1. Take the averages of the four products:

> S = ⟨ab⟩ + ⟨ab′⟩ + ⟨a′b⟩ − ⟨a′b′⟩

It needs two bare pairs that are silent to each other, one for each side. Apart from that it does not depend on the start.

## 2. With words alone: at most 2

A record gives each word a reading: +1 or −1 if the word is kept, and 0 if it is not (step 64). Kept words are silent to each other, and their readings multiply.

Let a and a′ be other, and b and b′ too. Then each of the four products is other to two of the others. [.obl: B1] So at most two of them are kept at the same time, and S is at most 2. If a and a′ are silent, or b and b′, the limit is 2 as well.

- **For every record of every start: S lies between −2 and 2.** [Lean, every group of signed words: `words_give_two`]
- **Pooling records does not help.** [Lean, every pool: `pools_give_two`]

## 3. What nature gives

| Experiment | S |
|---|---|
| Hensen and others (2015), two electrons 1.3 km apart, without the known loopholes | 2.42 ± 0.20 |
| Poh and others (2015), pairs of photons, more exact | 2.82759 ± 0.00051 |

Both are above 2. The instruments stood at directions between the words, 22.5° apart for the usual choice. So the words cannot express these measurements, and if they had to, the data would contradict them. **If Obelisk is to describe nature, the words are not enough.** (That is for two sides. On three sides words alone do go past every fixed table, and photons do too: `JOINT.md`.) The bare register is even poorer: it counts by twos, and by twos the ports beyond the words cannot be seen (step 82).

## 4. The repair: ports

A port is a direction (u, v) with whole numbers. The words are only the four ports (1, 0), (0, 1), (1, 1) and (1, −1). Step 78 counts a pool against any port. I use the same rule for two pairs, on the record that keeps zz and xx. (`PORT.md`, section 4, gets it from step 78's count.)

- **The first ports beyond the words are (2, 1) and (2, −1). They give S = 3/5 + 3/5 + 4/5 + 4/5 = 14/5.** [Lean: `first_port`]
- **For all ports, S · S is less than 8.** [Lean, all of them: `ports_stay_below`]
- Finer ports come as near to √8 as one likes, but never reach it, only because √8 is not a fraction. That has no meaning for physics: no measurement can see the difference. The limit that matters is √8 itself, which Tsirelson found for quantum theory in 1980. [Mine]
- In quantum computing the same border is well known. The words and their turns are the easy part, and one turn beyond them gives everything. This is a likeness only.

By step 82, one line that joins a port of X to a port of Z is enough to reach every port. ~~So the least repair is one supplied line.~~ **Corrected the same day:** no line has to be supplied. Firing makes the first port at depth 2, and in the end every port. What must be supplied is that a reading counts how a thing was built (`PORT.md`).

## 5. A second number, which the words pass

Nine words on two pairs can be put in a square, so that three in a row or a column are silent to each other. Add the products of the three rows and the first two columns, and take off the last column.

| | |
|---|---|
| Any fixed table of signs | at most 4 [Lean: `tables_give_four`] |
| The signed words, for every record | 6 [Lean: `the_words`] |
| Nature: Kirchmair and others (2009), two ions | 5.46 ± 0.04 |

So nature shuts out fixed tables, and it fits the order sign (step 26). An ideal experiment would give 6. The authors put the rest down to imperfect operations.

## 6. What must be supplied before anything can be compared

1. **The sign bit** (step 26a). Without it there are no readings of +1 and −1.
2. **The reading rule** of step 64, which rests on decision 3.
3. **That a yes-or-no measurement in a laboratory is a word or a port.** This is a claim about nature. Nothing in the register makes it. [Mine]
4. For section 4: that a reading counts how a thing was built, and one reply on both pairs.

The bare register itself, with its two supplied things, gives no number. What is tested here is a formulation.

## 7. What this means

- **For Obelisk:** it can be wrong about something that was measured. One version is wrong: words alone, together with the claim that every yes-or-no measurement is a word. That is better than what my first report found, which was that nothing could count against it.
- **For Ellis's question:** nothing. No length, no duration and no rate has come out of these runs. The likenesses to his universe stay likenesses.
- **What could still count against the version with ports:** a measured S above √8. The same would count against quantum theory.

**The next reduction: where does the first port come from?** The words alone fail, and one line beyond them is enough. In the bare register that line cannot be seen. The question to force is: does anything in the register, once it keeps counts, give that line, or is it a third supplied thing? `PORT.md` takes it up: the register makes it.

## 8. How it was checked

- Lean 4.15.0. Two files, 10 theorems, no gaps, only standard axioms where printed. `Bell` uses Mathlib v4.15.0 and holds for every start. `Square` is core only.
- One `.obl` file, 5 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- That words of this kind give 2 for S and 6 for the square is well known in quantum theory, where such records are called stabilizer states. The proofs here are my own, in the words of the register.
- Steps 26, 64, 78 and 82 were read in `CHAIN.md`, and not rerun.
- I read the text of Hensen's and Kirchmair's papers on arXiv, and the abstract of Poh's. The pairs of photons in Poh's experiment do not close all loopholes. [general knowledge]

| File | Holds |
|---|---|
| `Bell.lean` | Sections 2 and 4 |
| `Square.lean` | Section 5 |
| `B1_bell.obl` | Section 2 |
| `gen.sh` | Writes it |

## Sources

- B. Hensen and others, "Loophole-free Bell inequality violation using electron spins separated by 1.3 kilometres", *Nature* 526, 682 (2015), arXiv:1508.05949.
- H. S. Poh and others, "Approaching Tsirelson's Bound in a Photon Pair Experiment", *Physical Review Letters* 115, 180408 (2015).
- G. Kirchmair and others, "State-independent experimental test of quantum contextuality", *Nature* 460, 494 (2009), arXiv:0904.1655.
