# What a turn done twice leaves

Agent-written, Dec 26, 2026. Third pass of the Pusey session, saved as it was sent to Billy.

*Note on saving, Dec 26:* Billy approved the three changes proposed at the end, and they are made in `CHAIN.md` and `FRAMEWORK.md` (steps 26a, 26c and 26d). So the correction in section 5 describes step 26a as it was before. The Lean proofs are in `checks/TwiceTurn.lean`, and the script is `checks/TwiceTurnScan.py`. The earlier reports are `PUSEY.md` and `Pusey-deeper.md`. *Corrected later on Dec 26:* section 4 says that "a priority or a direction" can show the sign. A priority alone cannot. The closing question is also answered for the bare frame: see `Forced-twice.md`.

**Short answer.** The second pass found one supplied bit: does order leave a trace? This pass finds what that bit means in Obelisk's own terms. **It is the question whether a turn done twice is the same as nothing.** On labels it always is. On signed words it leaves exactly the order sign. From that, four things follow:
- With the bit on, the present state can show that a turn fired. No extra mark is needed.
- One repeated turn then reads the quarter turn 0, 0, 1, 1.
- The crossing law, with turns named by labels only, is no longer exact.
- In the bare frame, with no priority, the sign cancels. So the bit cannot show there. It needs a formulation that says who acts on whom.

**[Checked]** means Lean or an exhaustive script. **[Mine]** means my reading.

---

## 1. Twice leaves the sign

Let a turn act on words so that:
- it keeps products;
- it leaves its own actor alone;
- it sends a word x that is other to the actor t to t·x;
- it leaves the central square x·x alone.

Let ω be the trace that order leaves: x·t = ω(t·x).

**Then the turn done twice sends x to ω·x. Done four times, it leaves nothing.** [Checked: Lean `twice_leaves_the_sign`, `four_times_nothing`, every size, no axioms]

- Bit off (ω = 1, the toy theory): twice is nothing, as in F18.
- Bit on (ω = −1): twice flips the word. `signed_turn_classified` is the one-cell case.

F18's law T_a² = I is a law about labels. It says nothing about words. The register says its Pauli reading holds "modulo Pauli phases". This is the phase.

## 2. "Did it fire?"

`HOW-A-WITNESS-HAPPENS.md`, on the deep-pass branch, says: "the state shows that a turn could fire, never that it did", because the turn undoes itself. That is right for labels. The First Mark study agrees: a reversible memory that ignores silent comparisons and obeys the exact crossing law can never remember a return. So a kept, irreversible mark was needed.

With the bit on, the words escape this. For a known actor, a known start and a shared sign reference:

| | Firings told apart |
|---|---|
| Labels | mod 2 |
| Signed words | mod 4 |

[Checked]

They escape because one premise of the First Mark theorem fails: the exact crossing law with label names. If that law held exactly on words, the double turn would leave no sign. [Checked: Lean `exact_names_leave_no_sign`] For one cell, none of the 8 ways to orient the actors makes it exact. [Checked]

Two forms of F19 therefore come apart on words:
- **The braid law** σ₁σ₂σ₁ = σ₂σ₁σ₂ stays exact.
- **The naming law** T_a T_x = T_{T_a x} T_a needs signed names. The turn by a and the turn by −a are inverses, and a label cannot say which one is meant.

## 3. The quarter turn from one turn

The `charming-lamport` session proved that on labels the quarter turn 0, 0, 1, 1 needs three independent, connected actors and a fourth participant. "One or two turns never can."

On signed words, **one actor repeating its turn is enough**. Any reading that the sign flips obeys s(i+2) = not s(i). [Checked: Lean `one_turn_reads_the_quarter_turn`, every size, no axioms] The run is Z, Y, −Z, −Y.

Both results stand. The first is about readings of labels. The second reads the sign. [Mine] The bit replaces two actors and the fourth participant, at the price of a sign reference.

This is also the difference that Coecke, Edwards and Spekkens (2010) found between qubits and the toy theory: a group of order four, Z₄ against Z₂ × Z₂.

## 4. Who acts on whom, and "no priority"

If a and x are other, "a acts on x" and "x acts on a" give the same label, a ⊕ x. On signed words they give **opposite** words. [Checked: Lean `roles_differ_by_the_sign`, and all pairs on two cells]

Now take your decisions together: every positive comparison fires, and there is no priority. Then each pair fires both ways round. The two new words are opposite, and they cancel. I ran this for three rounds from two starts, with every item kept:
- the labels grow: from 2 items to 144, and from 5 to 4,613;
- the net signed count never changes. It is still only the start. [Checked]

So in the bare frame the bit is invisible twice over. Decision 2 compares items through their profiles, which are labels. Decision 3 makes the signs cancel. **The sign can only show in a formulation that supplies a priority or a direction.** [Mine] That fits step 28, which already lists a shared sign reference as supplied.

`CHAIN.md` leaves open the order in which positive pairs fire. If a round adds one new item for each pair present at its start, the order inside a round does not matter, for labels or for words. If a turn rewrites its target, order does matter. The deep-pass page uses the adding form, and marks that as its own reading.

## 5. A correction to 26a: one bit per connected piece

Step 26a assumes that every turn is admitted. For a smaller menu of actors, the bit is shared only along a chain of actors that are other to each other. [Checked: Lean `one_bit_per_piece`, every size]

On all 31,232 spanning two-cell menus, the number of possible order-traces is exactly 2 to the number of connected pieces. [Checked] So two cells could differ, one with a sign and one without, until some admitted turn crosses between them. One crossing turn makes them agree.

---

## What this leaves for you to decide

**Is a turn done twice the same as doing nothing?**

| | Same as nothing | Not the same |
|---|---|---|
| Naming law of F19 | exact on words | needs signed names |
| "Did it fire?" | needs a kept, irreversible mark | the state can show it, mod 4 |
| Quarter turn | three actors and a fourth participant | one repeated turn |
| World | Spekkens' classical toy theory | qubit words |
| Fixed answer table | always exists | none for two cells |
| i | not needed | forced from two cells on |

My reading is that your decisions 1 to 4 already put the bare frame in the left column. The right column would then belong to formulations. That is your call, not a theorem.

## Changes I would make

1. Step 26a: add "one bit for each connected piece of the admitted actors".
2. New 26c: a turn done twice leaves the order sign. One repeated turn reads 0, 0, 1, 1.
3. New 26d: who acts on whom flips the sign. With no priority, the signs cancel.

## Limits

- Section 2 shows one reversible way to remember a return. I did not show that it is the only one.
- In section 4, the cancelling uses equal weight for both roles, and the runs are finite. The reason is general: each pair adds a word and its opposite.
- The mathematics is close to known results on exchange in physics (Ivanov 2000, arXiv:cond-mat/0005069). I make no claim of priority.
- Lean 4.15.0, no `sorry`. The two connected-piece theorems use `propext`; the others use no axioms.
