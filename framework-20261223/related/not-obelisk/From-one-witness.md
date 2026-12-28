# What grows from one witness, and where the complex numbers come from

Agent-written, Dec 26, 2026. The Obelisk algorithm, run on step 59's open datum: what if traces are disclosed again and again? It follows `What-firing-makes.md`.

*Note on saving, Dec 26:* Billy said to push this result. It is step 62 of `CHAIN.md`, and steps 27, 28 and 59, the supplied lists and `NEXT.md` item 8a are updated. The checks are `checks/OneWitness.lean`, `checks/GrowScan.py` and `checks/obl/11_one_witness.obl`.

**What is forced:**
1. **Only the number of disclosures matters.** Which trace is disclosed, and how it is read, make no difference to the world.
2. **A world grown from one witness is quaternionic, at every size.** It never becomes real or complex by itself.
3. **What acts is never what is read.** Every word does one or the other, and never both.
4. **Keep one made item, and the complex numbers appear.** The kept item is the i. For everything silent to it, acting and reading then match one to one.
5. **With one disclosure and one kept item, step 27's light cone appears**, with exactly three directions. No complex scalar is put in.

So the "complex scalar" on the supplied list is not a separate item. It is a kept item, and "a record that breaks the symmetry" (step 46) is already on that list.

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named. **[Mine]** = my reading.

---

## 1. Only the number of disclosures matters

To disclose a trace t is to add a reader W that tells t from its twin, the old meaning m with the same comparisons (step 59).

Let r = t + m be the difference between the trace and its meaning. Then [Lean: `trace_minus_meaning`]:
- r is silent to every old item;
- r is not charged, so firing never makes it;
- r is other to the reader.

That fixes the count. For each old meaning there are now four. Three of the four are charged if the old one was, and one is if it was not. The reader's own charge, and whatever else it reads, drop out. [Lean: `disclosure_counts`]

| Disclosures | Meanings made | Not made (with "neither") |
|---:|---:|---:|
| 0 | 3 | 1 |
| 1 | 10 | 6 |
| 2 | 36 | 28 |
| 3 | 136 | 120 |
| k, with n = 2^k | 2n² + n | 2n² − n |

[Lean, every k: `count_formula`; Scan: all 6 choices for one disclosure, all 480 for two, samples for three and four]

Two such worlds with the same counts are the same up to renaming. That is a known theorem about charges of this kind (Arf). So step 59's open datum is **one number**: how many disclosures.

## 2. Always quaternionic

What is made always leads what is not made, by exactly 2n. The lead never changes sign. [Lean: `charged_always_lead`] In known mathematics, that sign decides the number system: the words of such a world are tables of quaternions.

A second pair **put in the start** does the opposite. It turns the count around, and the world becomes real. [Lean: `fresh_pair_counts`] So a disclosed pair and a started pair are not the same thing. The sign records whether the number of original witnesses is odd or even, and no disclosure changes it.

## 3. What acts is never what is read

- A word that acts squares to −1 (step 26c). It has no yes-or-no value.
- A word that squares to +1 has the values +1 and −1, so it can be read.
- No word does both. [Lean: `acting_is_not_reading`] Firing makes only words that act.

**Before any disclosure, nothing can be read except "neither".** After one disclosure there are five readable words, all other to each other. [Scan] The first is r, the difference between the trace and its meaning. **So the first thing that can be read is "did it happen?"** [Mine] That agrees with step 60: in the bare frame, no query can tell.

## 4. Keep one item: the complex numbers

Keep one made item J. Look only at what is silent to J, because those are the actors that leave J alone.

- **Exactly one of m and m + J acts. The other one can be read.** [Lean: `kept_item_pairs_acting_with_reading`, `kept_item_makes_readable`; .obl: "forced 1" for all 10 choices of J]
- J squares to −1 and is silent to all of them. So J is an i for that part of the world.
- Apart from J, **every** meaning of the remaining pairs is made. [Scan: 3 of 3, 15 of 15 and 63 of 63]

So k disclosures and one kept item give the full complex words of k pairs. Those are the words of k qubits. [Mine] Which item is kept makes no difference to the counts. [Scan]

One disclosure is the least that works. With none, J is silent only to itself.

## 5. The light cone

Take one disclosure, and keep any one made item J. Of the five readable words, exactly three stay silent to J. Call them X, Y and Z. Their product is J, up to sign. Then

> (t + xX + yY + zZ)(t − xX − yY − zZ) = t² − x² − y² − z².

[Scan: all 10 choices of J, all 2,401 whole-number points from −3 to 3]

This is step 27, which had to be given a complex scalar. Here the scalar is J. Without a kept item, all five words stay, and the same form has five directions.

---

## What it changes in the chain

- **The supplied list.** The complex scalar reduces to: one disclosure, one kept item, and the real weights of step 9.
- **Step 28.** Its condition, "every turn acts", holds inside the part silent to J. That is why i is forced there and not before.
- **The SU(3) route in `LINCOLN.md`.** I said that step 59's world never makes the full silent set it needs. With **two** disclosures and one kept item, it does: a, b and a + b + J are made. [Lean: `full_silent_set_apart_from_J`; Scan]

## What is known and what is new

The physics side is known. Baez writes that in quaternionic quantum theory there are "more generators than observables", and that only the complex case can identify the two (arXiv:2006.14741). His counts, 2n² + n and 2n² − n, are the ones in the table. He also shows that two quaternionic systems together make a real one (arXiv:1101.5690), which is section 2.

New here, as far as I found: that Obelisk's growth from one witness **forces** the quaternionic case, that nothing about a disclosure matters except its number, and that the i is a kept item.

## Which premises are needed

| Remove | What happens |
|---|---|
| One witness at the start | The sign can turn. Two started pairs give the real case. |
| The reader tells the trace from its twin | Nothing is disclosed. The difference r is then silent to everything. |
| Start words square to −1 | Sections 2 to 5 fail. Step 26c needs this. |
| A kept item | No i. Acting and reading stay apart. |

## Limits

- **Disclosure is not in the bare register.** Step 60 shows that the bare frame has one pair. Everything here from one disclosure on is about formulations that disclose.
- A kept item is a supplied record. I did not derive that anything is kept.
- The cone is a form, not a space-time. Nothing here gives motion, distance or a unit.
- "Readable" means that the word has two definite values. The rule that turns them into probabilities is still supplied.
- That every charged meaning is made is checked up to four disclosures. For more, it rests on the published classification (Cuypers, arXiv:2603.08373).

## Changes I would make

1. A new step after the one on what firing makes: sections 1 to 4.
2. Steps 27 and 28: the complex scalar is a kept item.
3. The supplied list: merge "a complex scalar" into "a record that breaks the symmetry".
4. Step 59 and `NEXT.md` item 8a: the open datum is one number.
