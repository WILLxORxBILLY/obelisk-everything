# What firing can ever make

Agent-written, Dec 26, 2026. Billy asked for new results, forced with the Obelisk algorithm. Step 6 of the algorithm is "Repeat after composition." So I took the firing rule of steps 51 to 53 and let it repeat for ever.

*Note on saving, Dec 26:* Billy said to push this result. It is step 61 of `CHAIN.md`, and steps 23, 28 and 58 are updated. The checks are `checks/WhatFiringMakes.lean`, `checks/MadeScan.py` and `checks/obl/10a` to `10d`. *Corrected by step 62* (`From-one-witness.md`): section 4 speaks about two pairs. On three pairs, with one made item kept, both an i and a full silent set do appear.

**The result: firing obeys a conservation law, and the law shuts some doors for good.**
1. The firing rule is a known operation of physics, the **bracket**.
2. **Every word that firing makes squares to −1.** It is never lost, at any depth.
3. So **"neither" is never made, and some real meanings are never made.** In step 59's world, 10 of the 15 are made and 5 never are.
4. **An i that commutes with everything is never made by firing.** On two pairs, the words contain one exactly when the start lets all 15 meanings be made.
5. On one pair, **the lead reverses every round, for ever.** The present counts tell whether the number of rounds is even or odd.

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named. **[Mine]** = my reading.

---

## 1. The rule is the bracket

The rule: if a and x are other, add a + x. If they are silent, add nothing.

Now use signed words. The bracket of two words is a·x − x·a.
- If they are other, it is twice the word a·x.
- If they are silent, it is nothing. [Lean: `firing_is_the_bracket`]

So "a positive pair fires" and "the bracket is not zero" are the same statement. The bracket of (x, a) is minus the bracket of (a, x). That is step 26d: with no priority, the two cancel.

**What it gives.** The words that are made are a basis of the algebra that the start generates:

| Start | Meanings made | Algebra |
|---|---:|---|
| One pair (step 56) | 3 of 3 | rotations in three directions, so(3) = su(2) |
| The pair, its trace and its reader (step 59) | 10 of 15 | so(5) = sp(2) |
| Five mutually other items | 15 of 15 | so(6) = su(4) |

A turn is then a quarter rotation: it holds a still and carries x to a·x, then to −x (step 26c).

## 2. The conservation law

Step 26c says what a word needs in order to act as a turn: it must square to the sign, −1.

**If the start words square to −1, then every word ever made squares to −1.** [Lean: `every_made_word_squares_to_the_sign`; any start, any depth]

So firing makes only items that can themselves act.

The same law on meanings uses the charge q of step 23. For a sum of independent start items, count the items, and add the number of other pairs among them. The meaning is charged when that total is odd.

**If every start item is charged, every meaning ever made is charged.** [Lean: `every_made_meaning_is_charged`; Scan: 4,597 connected starts of up to six items; .obl: "forced 1"] The reason is one line: 1 + 1 + 1 = 1.

Step 23 says that charge is conserved for the actors that are charged. Here nothing else ever acts. So **charge conservation does not depend on who may fire. The rule keeps it.** The charge is also not new: it is the half of step 26f, read on an item with itself. [Lean: `half_gives_charge`]

## 3. What is never made

- **"Neither"**, from any start without it. [Lean: `neither_is_never_made`]
- **The sum of two silent items that are charged.** Fusion can write it down. Firing never makes it. [Lean: `silent_pair_fuses_uncharged`; .obl: "forced 0"]
- **In step 59's world** (u, v, their trace t, its reader W): u+v+t, u+W, v+W, u+v+W and u+v+t+W. These five are all other to each other. [Scan]

The first of the five has a plain meaning. Before the trace is read, t and u + v are the same. So u + v + t is the difference between a trace and its meaning. **That difference is real, and it never becomes an item.** [Mine]

## 4. Where i comes from

My step 28 says: from two cells on, i is forced *once every turn acts*. This run shows when that happens.

- A word made by firing is never silent to everything. So an i that commutes with everything is never made, from any start. [Lean: `made_by_firing_is_not_central`]
- On two pairs I checked all 15,338 connected starts of up to seven items. These three are the same condition [Scan]:
  - the words of the start contain such an i;
  - all 15 meanings are made;
  - three words a, b and a + b, all silent to each other, are made.
- It takes at least five start items. One pair never does it. Step 59's world does not do it.

So in both worlds that the chain has reached, **i is not forced. It would have to come from a larger start.** The words that are made do not need it, since each is its own square root of −1.

**This also bears on the SU(3) route** saved today in `LINCOLN.md`. That route keeps "a full silent set": three silent words a, b and a + b. It says that the route needs a second pair (step 59) and one such set kept. In step 59's world, firing never makes such a set. At most two mutually silent words are ever made, so there is no third to keep. The set needs the same larger start as i does, or a rule that adds items by fusion.

## 5. The two-beat

Step 58 gives the counts on one pair from one x and one y: (1, 1, 0), (1, 1, 2), (5, 5, 2), (21, 21, 50), and so on. It checked for eight rounds that the lead flips.

**It flips every round, for ever.** x + y leads after every odd round and trails after every even one. [Lean: `lead_reverses_every_round`, `two_beat`] The ratio settles on two values, about 0.4198 and 2.3821, and their product tends to 1. [computed]

So the present counts carry one bit of time: is the number of rounds even or odd? No history is needed. This holds for the minimal start. From an equal start the counts tie for ever, and there is no beat (step 58).

---

## What is known and what is new

The mathematics is known. Cuypers (arXiv:2603.08373, March 2026) uses this bracket and this charge for quantum words, and classifies every algebra that can arise. The names in the table are his Example 5.5. `LINCOLN.md` already noted that one cell gives SU(2).

New here, as far as I found: that Obelisk's own firing rule is this bracket; the conservation law and what it forbids in the chain's worlds; the exact condition for i; and the two-beat for every round.

## Which premises are needed

| Remove | What happens |
|---|---|
| Only other pairs fire (step 51) | The law fails. A silent pair would make an uncharged item. |
| Start words square to −1 | The law fails. Step 26c needs this for any word that acts. |
| Independent start items | The law on words stays. The charge on meanings can fail, and then i appears. |
| No priority | Not needed. |
| The sign | The law on meanings stays. It uses labels only. |

## Limits

- The three-way condition for i is checked for two pairs, not proved for every size.
- The algebra needs real weights, which the chain lists as supplied (step 9).
- "Made" means made by firing. A formulation that adds items by fusion can break the law.
- `obelisk-lang` ran in the same scratch build as before. These 15 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step (the next free number): sections 1 to 3.
2. Step 28: say when "every turn acts" holds, and that it does not hold in the chain's two worlds.
3. Step 23: the firing rule keeps charge by itself.
4. Step 58: the flip is proved for every round.
