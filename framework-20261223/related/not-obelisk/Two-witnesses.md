# It takes two to make a fact

Agent-written, Dec 26, 2026. The next run of the Obelisk algorithm, after step 64.

*Note on saving, Dec 26:* Billy said to push this result. It is step 66 of `CHAIN.md`, and step 64 points to it. The checks are `checks/TwoWitnesses.lean`, `checks/TwoWitnessScan.py` and `checks/obl/13a` to `13c`.

Step 1 of the algorithm is to say what is admissible. So far the start held one witness: one other pair. Here I let the start hold more, and disclose nothing.

**What is forced:**
1. **A word acts when it touches an odd number of witnesses. It can be read when it touches an even number.** So no fact is ever about one witness alone.
2. **Between two witnesses there are nine readable words, and every one is about both.**
3. **Those nine are the Mermin–Peres square.** No table of fixed answers fits them.
4. **To know everything about two witnesses is to know how to translate one into the other.** There are 24 such translations.
5. **Facts that can be held together = disclosures + 2 for each pair of witnesses.** One witness alone, with nothing disclosed, holds none.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named. **[Mine]** = my reading.

---

## 1. Acting is odd, reading is even

Take any number of started pairs. They are silent to each other. A word picks one meaning from each, and "neither" means that the word does not touch that witness.

Count the witnesses that the word touches. "Odd" is exactly the charge of step 23. [Lean, any number of witnesses: `odd_touched_is_the_charge`; .obl]
- **Odd:** the word squares to −1. It can act, and it has no yes-or-no value.
- **Even:** the word squares to +1. It can be read as +1 or −1, and firing never makes it (step 61).

A word about one witness alone touches one, and one is odd. **So a fact about one witness alone is impossible.** [Lean: `no_fact_about_one_alone`]

## 2. Two witnesses: only relations

The readable words are the nine that join one meaning of the first witness with one meaning of the second. [Lean: `two_witnesses_read_relations`; .obl: "forced 1" for both witnesses]

Each reads: do this meaning here and that meaning there agree, or are they opposite? **Every fact between two witnesses is a comparison of the two.** Nothing about either one alone can be read. [Mine]

## 3. The nine words have no fixed answers

Three of the nine can be held together when they match the three meanings of one witness with the three of the other. There are six such matchings, and each has a rule of signs. The three even ones multiply to +1. The three odd ones multiply to −1.

No table of nine answers obeys all six rules. [Lean: `no_table_for_the_nine`; .obl: Force says "infeasible"] Drop any one rule, and 16 tables fit. [Scan; .obl: "free"]

This is the square from my first report on Pusey. There I had picked the words. **Here they are not picked. They are all the facts that there are.**

**Bell's test comes out too.** If each witness carried its own answers, the score could be at most 2. [Lean: `carried_answers_at_most_two`] The forced reading of step 64 gives 14/5, with only the whole numbers 3, 4 and 5. [Scan] My reading: there was never an answer for each witness to carry. Alone, each one has nothing that can be read.

## 4. Complete knowledge is a translation

Hold three answers that match u, v and c = u·v of one witness with three words of the other, each with its sign. These answers can be held together **exactly when the matching keeps every product**. [Lean: `complete_knowledge_is_translation`]

So the most you can know about two witnesses is a way to translate every word of one into a word of the other, with nothing lost. There are 24. [Lean: `twenty_four`] They are the 24 rotations that carry three directions to three directions. None is a mirror image. [Scan]

Once a translation is kept, each of the other six words reads 0, a fair coin. [Scan, all 24] It takes a firing on each side to show this. No single actor leaves the kept facts alone.

## 5. How many facts

For 1 to 4 witnesses and up to 2 disclosures, the most facts that can be held together is

> **disclosures + 2 × (pairs of witnesses)**. [Scan]

- Each disclosure gives one: "it happened" (step 64).
- Each pair of witnesses gives two, and those two fix the translation. [Lean: `each_pair_gives_two_facts`]
- A witness left without a partner gives none.

For every size, this is a known theorem about charges (Witt), which I cite and did not prove here. *Added Dec 26:* step 70 now proves it (`What-is-left.md`, section 2).

## 6. Two witnesses, each with its own i

By step 62, a kept item is an i. Let each witness keep one, i₁ and i₂. Then the word i₁·i₂ touches both, so it can be read: +1 or −1. No actor that leaves both alone can change it. [Scan]

**So "is your i the same way round as mine?" is a real question with a yes-or-no answer. Neither witness can find it out alone.** [Mine] Ordinary quantum theory assumes one i for everybody. Here that is one more fact between two witnesses.

---

## What is known and what is new

Each piece is known in physics. Two quaternionic systems make a real one (Baez, arXiv:1101.5690). The square is due to Mermin and Peres. The tie between such paired states and rotations is standard.

New here, as far as I found: that Obelisk's start forces all of this with nothing disclosed; that every fact between two bare witnesses is a relation; that the square is the whole set of those facts; and the count of facts.

## Which premises are needed

| Remove | What happens |
|---|---|
| Two witnesses in the start | With one, and nothing disclosed, no word but "neither" can be read. |
| Start words square to −1 (steps 26c and 64) | Words about one witness could be read. |
| Different witnesses are silent to each other | They are then not two started pairs, and the count changes. |

## Limits

- **A second witness is supplied.** Steps 56 and 60 stand: the process never adds a pair, and the bare frame has one. This is about what a start with more would force.
- The Bell score for sums of words uses step 64's premise: an answer has the same share in every menu.
- "Translation" and "relation" are readings of exact statements about words.
- `obelisk-lang` ran in the same scratch build. These 15 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step: sections 1 to 6.
2. Step 64: its count of facts is the case of one witness.
