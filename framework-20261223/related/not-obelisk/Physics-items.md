# Physics adds nothing to the supplied list

Agent-written, Dec 26, 2026. The next run of the Obelisk algorithm, after step 62.

*Note on saving, Dec 26:* Billy said to push this result. It is step 64 of `CHAIN.md` (step 63 is another session's result on the bare frame, and the two fit). So "a new step 63" at the end means step 64. Steps 26, 28 and 41 and the supplied lists are updated. The checks are `checks/OnlyReading.lean`, `checks/ReadingScan.py` and `checks/obl/12_only_reading.obl`.

`FRAMEWORK.md` says that physics enters "through four supplied items, and nowhere else". Step 62 removed one of them, the complex scalar. I put the other three through the same test.

**What is forced: none of the four is a separate item.** Each one is something that is already on the list, or it follows from acting.

| Physics item | What it is |
|---|---|
| The complex scalar | a kept item (step 62) |
| The trace rule | no priority (decision 3), applied to readings |
| A generator with a time | an actor that is picked again and again: the criterion (step 11) |
| A sign reference for one cell | not needed: it follows from acting (step 26c) |

**A second law came out: the number of facts you can hold together is exactly the number of disclosures.**

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named. **[Mine]** = my reading.

---

## 1. The trace rule is no priority

A reading gives each word a number: how many times it answers +1, minus how many times it answers −1. So −w reads the opposite of w.

Step 26c says that a turn done twice sends w to −w. Suppose that a reading is not changed by any actor. Then w and −w read the same, and they read opposite. **So w reads 0. It is a fair coin.** [Lean: `unchanged_reading_is_zero`]

This holds for every word that some actor is other to. That is the trace rule, with no trace put in.

**Now keep some items.** Only the actors that leave them alone may still fire. Then:
- the words that no remaining actor touches are exactly the ones that the kept items span; [Scan: 2,785 cases, up to three disclosures; .obl: 92 judgments; Lean: `an_actor_exists`]
- every other word reads 0.

So what you know is what you keep, and everything else is a fair coin. If you keep r, then every word other to r reads 0. That is the uncertainty principle for these words.

## 2. The weights in between

Step 41 says that at other angles "nothing forces the weight". Here is the least that does.

**Counting already does most of it.** Take two pairs of ordinary words. There are 60 sharp answers and 105 full menus of four answers that exclude each other. Ask only that the shares in each menu add to 1, and that an answer has the same share in every menu. Then 15 numbers are left free: **one for each word.** [Scan] So a word reads the same in every menu. That did not have to be assumed.

**For pools of words**, such as 3r + 4w, there are two ways:
- Assume that a pool reads as the pool of its readings. Then only the kept word counts, and this is Born's rule. For 3r + 4w against a kept r, the answer +5 comes up 4 times in 5. [Lean: `pool_reads_only_the_kept_word`, `three_four_five`]
- From two disclosures on, that assumption is not needed. The menu condition above, asked of every pool with two values, gives Born's rule by a known theorem (Gleason, 1957). I cite it. I did not prove it here. *Corrected later on Dec 26:* if pooled records can be answers, whole-number counts and one pair are enough, and it is proved here (`CHAIN.md` step 78).

An earlier study in the collection called its own condition "an empirical assumption". What is left of it here is smaller: an answer has the same share whichever menu it is in. My reading is that this is step 31: the same comparisons, the same item.

## 3. The generator is a picked actor

A generator turns a word into motion. Every made item can do that, because it squares to −1. So nothing new is needed except **which** actor fires, and that is the criterion.

- **With no priority, nothing you can read moves.** The remaining actors leave every nonzero reading alone. To see motion, an actor must be picked that is other to something kept.
- **What drives a change is itself kept by that change.** With a kept J, the actor x + J belongs to the readable word x, and it leaves x alone. [Lean: `driver_is_kept`] In physics, that is conservation of energy.
- **Noether's theorem is F2.** The actor of x leaves y alone exactly when the actor of y leaves x alone. The reason is that otherness is reciprocal: D(a, b) = D(b, a). [Lean: `noether_is_reciprocity`]

## 4. No sign reference is needed

Step 28 leaves one bit open on one cell: do the words behave like the quaternions, or like the case with a preferred axis? It asks for a sign reference to decide.

Acting decides it. If the turn by t carries x to t·x and keeps the square of x, then t·t is the sign. [Lean: `acting_word_squares_to_the_sign`] So on a pair that fires, both start words square to −1, and so does their product. **That is the quaternion case.** In the other case, two of the three words could not act.

## 5. As many facts as disclosures

A fact is a readable word with a definite answer. Facts can be held together when their words are silent to each other.

**After k disclosures, exactly k independent facts can be held together.**
- *At least k.* Each disclosure gives one readable word, the difference between its trace and the meaning: "it happened". These are all silent to each other. [Lean: `disclosed_facts_are_compatible`]
- *At most k.* With k + 1 facts, the uncharged words would outnumber the charged ones. But charged words always lead (step 62). [Lean, the counting step: `no_more_facts_than_disclosures`; Scan: 0, 1, 2 and 3 disclosures]

So nobody can know more than what was disclosed. **Each disclosed trace buys one bit of fact, no more and no less.** [Mine]

---

## What is left on the supplied list

After this, the physics steps need only things that are already there: the start, whether traces are disclosed and how many, what is kept, the criterion that picks an actor, and the real weights.

## What is known and what is new

The parts are known in physics. The trace is the only reading that no turn changes. Gleason's theorem gives Born's rule. Baez ties Noether's theorem to "g commutes with h ⇔ h commutes with g" (arXiv:2006.14741). The most facts that k qubits can hold is k.

New here, as far as I found: that Obelisk's own steps give all four items without adding one, that the trace rule is decision 3, and that facts and disclosures are equal in number.

## Which premises are needed

| Remove | What happens |
|---|---|
| No priority (decision 3) | A reading may depend on who fired. The fair coin is no longer forced. |
| The double turn leaves the sign (step 26c) | Section 1 fails. In Spekkens' toy world a reading need not be 0. |
| One answer, one share in every menu | Sections 2 and 1 still give the forced points 0, ½ and 1. Nothing in between is forced. |
| One witness at the start | Section 5 fails. Two started pairs with no disclosure already allow two facts. [Scan] |

## Limits

- Disclosure and keeping are still supplied. Step 60 stands: the bare frame discloses nothing.
- The real weights are still supplied. The example 3r + 4w needs only whole numbers. *Later on Dec 26:* so does Born's rule (`CHAIN.md` step 78).
- "Energy" and "Noether" are readings of exact statements about words. Nothing here gives a clock rate, a unit or a law for which actor is picked.
- The menu count was run for two pairs of ordinary words, that is, two disclosures and one kept item.
- `obelisk-lang` ran in the same scratch build. These 92 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step 63: sections 1 to 5.
2. Steps 26, 28 and 41: point to it, and say that the sign reference is not needed.
3. The supplied lists: remove the physics line, and say why.
