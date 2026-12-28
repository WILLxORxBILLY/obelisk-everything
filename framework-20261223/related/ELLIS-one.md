**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`6d7d8e78…`), after `checks/ellis/computed/fix_one.pl` (read first) was run here on `bbac84fd…`; the result matches.
- Lean: `checks/EllisOne.lean` (Mathlib). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentyninth/` holds `Y1_one_i.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: Each link reading is an outside reading of J_k J_(k+1), so the agreement costs one per link; in the bare register nothing slips, since firing adds and replaces nothing (step 83); slipping belongs to a formulation that replaces. Whether any of it enters the chain is Billy's decision.

# Is the one i the one direction of time?

Agent-written, Dec 28, 2026. Twenty-ninth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: sections 4, 6 and 7. The answer in section 7 is that session's.

The question left by `REAL.md`: an experiment asks for one i that all laboratories share. The register has one thing that is the same for all and has a direction: its record grows. Is that where the one i comes from? Then it is not supplied.

An **i** is an item whose word squares to minus one, and that is silent to what it is used with. The three **letters** of a pair are its three meanings, made readable. Two i's **agree** when it is known whether their product is plus or minus.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **An i does carry an order.** Read the three letters of a pair one after the other, and the product is an i. Read them in the opposite order, and it is minus that i. [Lean: `three_readings_make_an_i`, `the_other_way_round`; .obl: Y1]
2. **But one direction for all does not give one i for all.** Two parts can have the same order everywhere and still have opposite i's. [Lean: `same_order_two_i`]
3. **What gives it is passing it on.** Each laboratory compares its i with its neighbour's, once. Then any two of them agree, however far apart. [Lean: `passed_on`, `the_ends_know`]
4. **So the fourth line goes off the list again,** if all laboratories belong to one net that hangs together. The start and a reading from outside are enough.
5. **It is not one item.** No item can be the i for everything. [Lean: `no_i_for_all`] It is many i's in agreement.
6. **Here Obelisk and quantum theory differ at last,** but only for laboratories that never had any link. Nobody can test that today.

---

## 1. What an i has to do with order

Take three letters that are readable and other to each other. Their product squares to minus one, so it is an i. The other way round it is the opposite i.

**So turning all orders round takes i to −i,** if the letters stay what they are. [Lean: `turning_time_round`] That is what quantum theory says of time. And it is step 26f in other words: "The order sign is the order of firing."

## 2. Why one direction is not enough

Take two parts of the world. Let everything in both be fired and read in the same order. Now turn round the answers of all three letters in the second part. Every product stays a product, and every order stays what it was. But the second i has become minus itself. [Lean, every group of words: `same_order_two_i`]

**So the two worlds have the same time, and not the same i.** This is the collision that the algorithm asks for. A direction of time says which reading comes first. It does not say which way round the three letters are named.

## 3. Passing it on

Two i's from two laboratories are silent to each other. Their product squares to plus one, so it can be read. Let each laboratory in a row read it with the next one.

- **The ends know.** The neighbours' answers multiply to the answer for the two ends. [Lean, every length: `passed_on`, `the_ends_know`; .obl: Y1, four in a row]
- **Every link is needed.** Leave one out, and nothing follows. [.obl: Y1]
- **It always fits.** Go round any loop, and the readings give the same fixed sign. So no two ways round can disagree. [Lean: `round_a_loop`]
- **Then the score comes out right.** One laboratory multiplies its answers by the sign that it knows, and all three letters are right at once. [Lean: `one_sign_for_all_letters`]

**It does not matter which i is "plus".** Only the agreement matters.

**What this says about the experiment.** The particles from the two sources bring no i. The instruments bring it. They were built and set in one world, and most of them in one room. So Obelisk may score more than 7.66 there, with no i from outside. Renou and others know this way out, and they have to assume that it is not used. [Mine]

## 4. Why it cannot be one item

If J is an item and not nothing, some item is other to it (F8). A laboratory that wants to read that item cannot do so with J: the product squares to minus one. [Lean: `no_i_for_all`; .obl: Y1]

So `REAL.md` gave the wrong choice, "one item, the same one for every laboratory". The choice is between these:

| | What is supplied | Step 92, "no i from outside" |
|---|---|---|
| **Many i's in agreement** | No new kind of thing. One net that hangs together, and one reading from outside for each link | Holds, so "never on just two sides" keeps its support |
| **An i from outside** | One more thing | Does not hold |

The algorithm takes the one that adds least: the first. [Mine]

## 5. Beside Ellis

Ellis has the same problem with the direction of time (arXiv:1302.7291, section 3.2.4).

| Ellis, on time | Here, on i |
|---|---|
| It needs "some coordinating mechanism ensuring it is the same everywhere in a connected spacetime domain" | **The same shape.** The mechanism is a reading at each link, and it needs a net that hangs together |
| "it can't reliably emerge in a consistent way from local physics" | **Against him, for i.** Neighbours are enough, and round every loop it fits |
| So it comes from the top: "from cosmological to local scales" | No top is needed. A common past is |

This is a likeness between two problems. It does not show that the i *is* his direction of time. By section 2 it is not.

## 6. What it costs

- **The start must hang together.** All laboratories must be in one linked net. What is not linked is never joined (sixteenth run).
- **Every i must be kept.** In the bare register it is: a firing adds an item and changes none (step 83). In a formulation where a turn replaces its target, something other to an i can turn it. Then the agreement is gone, and the answers for the letters come out wrong.
- **Nobody has ever seen an i slip.** Quantum theory cannot even say what that would be. This fits the bare register, and it speaks against a formulation in which an i can be turned. [Mine]

**Where the two theories differ.** Take two laboratories with no link in their whole past. Obelisk gives them at most 7.66, and quantum theory 8.49. [Mine, with the bound of Renou and others] All laboratories on Earth have a common past. So this is a difference in principle, and not yet a test.

## 7. The next reduction

**Can an i slip?** That was my next question, and the chain has the answer. In the bare register the item that is other to an i does fire on it (steps 51 and 52). But firing makes a new item and leaves the i as it was (step 83). So nothing slips. An i slips only in a formulation that replaces the target of a turn, and such a formulation is supplied.

**So the next question is about what Bell's number still needs:** that each reply has one weight (`SQUARE.md`). It is the last premise there that I only read into the register. Is it forced?

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `One.lean`, 9 theorems, no gaps, only standard axioms. They hold for every group of words with a minus that swaps freely.
- One `.obl` file, 6 judgments, all satisfied. Two planted false judgments were rejected. It ran on the stand-in core.
- `the_ends_know` and `one_sign_for_all_letters` use answers that multiply (step 64).
- That an i which is stored in the instruments lets real numbers pass the test is known. Renou and others say so. Steps 26f, 28, 51, 52, 62, 64 and 92 were read, and not rerun.

| File | Holds |
|---|---|
| `One.lean` | Sections 1 to 4 |
| `Y1_one_i.obl` | Sections 1, 3 and 4 |
| `gen.sh` | Writes it |
