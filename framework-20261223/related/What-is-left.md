# Know everything you can, and at most one witness is left

Agent-written, Dec 26, 2026. The run after step 68, one level deeper.

*Note on saving, Dec 26:* Billy said to push this result. It is step 70 of `CHAIN.md`, and steps 60 and 66 point to it. The checks are `checks/WhatIsLeft.lean`, `checks/LeftScan.py`, `checks/obl/15a` and `15b`.

Step 68 left the facts about four or more witnesses unsorted. I asked the question that ends the algorithm: **hold every fact that can be held together. What is left?**

**What is forced:**
1. **At most one witness is left.** This holds for any world, of any size, and whichever facts you hold.
2. **An odd number of witnesses always leaves one. An even number leaves nothing.**
3. **In a world grown from one witness, that one can never be known away.**
4. **A witness can be made of witnesses.** From its three meanings, you cannot tell whether it is one or many.

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named. **[Mine]** = my reading.

---

## 1. Why at most one

Suppose that no more facts can be added. Then every word that is left acts. If one of them could be read, it would be one more fact.

Take two different words that are left. If they were silent to each other, their sum could be read (step 61), and that would be one more fact. So they are other to each other. [Lean: `all_left_are_other`]

Now take a third. It is other to both, so it can only be their sum. [Lean: `at_most_one_witness_is_left`]

**So what is left is nothing, or three meanings that all act and are all other to each other. That is one other pair, one witness.** [Lean: `if_anything_a_whole_witness`]

I checked this on every full set of facts for 1 to 4 witnesses, and on every 25th of the 25,245 sets for five. [Scan; .obl: all 51 full sets for two and three witnesses]

## 2. Odd leaves one, even leaves none

Count each word as +1 if it can be read and −1 if it acts. Add these up over the whole world.
- One witness gives 1 − 3 = −2. Each further witness multiplies the sum by −2, and each disclosure multiplies it by 2.
- Holding a fact halves the sum, and never changes its sign. [Lean: `others_cancel`, `silent_come_in_like_pairs`]
- At the end the sum is +1 when nothing is left, and −2 when one witness is left.

So the sign decides it, and the sign is the parity of the number of witnesses. [Lean: `odd_leaves_one_even_leaves_none`]

**This also gives the number of facts, for every size.** Each full set has the same number: disclosures + 2 for each pair of witnesses. [Lean: `number_of_facts`, with the count above] Step 66 took that from a theorem that I only cited. That is no longer needed.

## 3. The witness that cannot be known away

A world grown from one witness (step 62) is odd, and no disclosure changes that. So after any number of disclosures, with every fact held, exactly one witness is left. [Lean, as above; Scan: up to three disclosures]

It is always there, it always acts, and nothing about it alone can be read. **The one who started the world never becomes a fact in it.** [Mine]

**This looks like the reason for step 60.** There, the bare register has exactly one pair. Here, one pair is exactly what is left of any odd world once everything that can be settled is settled. [Mine]

## 4. A witness made of witnesses

What is left has the same three meanings, comparisons and charge as a single started pair. So it *is* a witness, whatever it is made of. Every step of the chain about one witness holds for it too.

Two examples:
- **Three witnesses that share u.** What is left is one witness. Its meaning u can be reached through any one of the three. The other two meanings need all three. [Scan]
- **Five witnesses, where every fact needs four of them.** There are 2,592 such sets. [Scan] What is left is one witness that nobody holds: no word about one or two of the five leaves the facts alone. Each of its meanings needs at least three. **It takes three to touch it.**

Now translate that hidden witness into a sixth (step 66). You get complete knowledge of six witnesses, with nothing left, in which **no two and no three share anything. Every fact needs at least four.** [Scan] With four witnesses this is impossible: all 270 full sets contain a fact about two. [Scan]

So the number of witnesses is not absolute. Five can be one. [Mine] What cannot change is odd or even.

---

## What it changes in the chain

- **The start.** Steps 56 and 60 say that there is one pair. This adds that "one" does not depend on scale: a single pair, and any odd group with its facts settled, are the same thing to the chain.
- **What is supplied.** After step 68, a formulation still had to say how many witnesses there are. For what is left over, only odd or even matters.

## What is known and what is new

The physics side is known. An odd number of half-spins always keeps a pair of states that no time-symmetric fact can split. That is Kramers' theorem (1930). The five-witness example is the five-qubit code, and the six-witness one is the hexacode state. `MALDACENA.md` already uses the five.

New here, as far as I found: the short proof from Obelisk's own charge, for any world and any facts; that a full set of facts always leaves nothing or one other pair, which is Obelisk's own starting point; and the link to step 60.

## Which premises are needed

| Remove | What happens |
|---|---|
| The start words square to −1 (steps 26c and 64) | Some words left over could be read. |
| Nothing is silent to everything | A lone word could be left, with no partner. Then it is an i for everything (step 61), not a witness. |
| No more facts can be added | More can be left. |

## Limits

- More witnesses, disclosures and held facts are still supplied. This says what they lead to.
- "The same thing to the chain" means the same words, comparisons and charge, up to renaming. The made-up witness needs joint acts of three or more to act.
- The link to step 60 is my reading. Both give one pair, but by different arguments.
- `obelisk-lang` ran in the same scratch build. These 51 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step 70: sections 1 to 4.
2. Step 66: its count of facts is now proved for every size.
3. Step 60: point to the same number from the other side.
