# Rigour, second round

Agent-written, Dec 26, 2026. Billy said to keep going rigorously. The first round ended with five things still not proved. I took each one.

*Note on saving, Dec 26:* Billy said to push this. Section 1 is step 78 in `CHAIN.md`. Steps 41 and 64 are corrected, and the labels are updated. The other session corrected step 67 itself, so no note was needed there.

**Result:** four are now proved for every size, and one of the four corrects older steps. The fifth is now a statement in our own terms.

---

## 1. The odds between the forced points need only counts

Older steps say this about answers that are neither sure nor even:
- Step 41: their odds are supplied.
- Step 64: one premise gives them, by Gleason's theorem (1957), which I only cited.
- Step 67: that takes real numbers and at least two pairs.

**What I found.** It takes neither. Whole-number counts and one pair are enough, and no theorem is cited.

A *pooled record* is a sum of records, with whole-number counts (step 9). Example: 5 + 3r + 4w. Suppose:
1. **Shares add up.** The shares in a menu add to the whole.
2. **Same record, same share.** A share belongs to the record, whichever menu it is in and however it was pooled.
3. **Pooled records can be answers.**

Then the share of a pooled record is fixed by the readings of its words, each times its count. That is Born's rule. [`born`, `BornFromPools.lean`]

**Example.** Hold the fact r. Then w, which is other to r, reads 0 (step 64). So the answer 5 + 3r + 4w gets exactly **8 of 10**, and 5 − 3r − 4w gets 2 of 10. [`three_four_five`]

**For one pair it is exact, both ways.** If shares are also never negative, the readings x, y, z of the three words satisfy x² + y² + z² ≤ (whole)². And every such point gives a rule that meets all the premises. So nothing less and nothing more is forced. [`one_pair_forward`, `one_pair_back`]

**Step 67's two counterexamples are still right, for word answers only.** Pooled answers refuse both:
- One pair, readings 1, 1, 1: the answer 2 − X − Y − Z would get a share of −1 of 4.
- Two pairs: one pooled record with whole-number counts would get −28 of 176.

**Each premise is needed.** Take one away and Born's rule goes:

| Taken away | What then passes |
|---|---|
| Pooled records can be answers | Step 67's table 1, 1, 1 |
| Same record, same share | "The answer listed first gets everything" |
| Shares add up | "Every answer gets 1" |

[`BornScan.py`]

**What is still supplied:** these three premises. Real numbers matter only for counts that are not whole-number ratios, and that is step 71's one bit.

**This is known physics.** Busch (2003, [quant-ph/9909073](https://arxiv.org/abs/quant-ph/9909073)) proved it for answers of this pooled kind, one qubit included. Caves, Fuchs, Manne and Renes (2004, [quant-ph/0306179](https://arxiv.org/abs/quant-ph/0306179)) did too, and also cover rational numbers. What is ours is the whole-number version, checked in Lean, and where it sits in the chain.

## 2. The number of facts, exactly

Count m = witnesses + disclosures. Every full set of independent facts has **m facts** when the number of witnesses is even, and **m − 1** when it is odd. [`number_of_facts_exact`, `NeverKnownAway.lean`] This was a hand count in steps 64, 66 and 70.

## 3. The gap, exactly

When one fact is let go (step 72), and facts that differ only by what the kept facts say count as one:
- Something new always fits the gap. [`gap_always_has_a_new_fact`]
- In a closed world, exactly one new fact fits. [with `closed_gap_has_one_new_fact`]
- In an open world, exactly four fit, all other to each other. [`open_gap_has_four`, `open_gap_has_no_fifth`]

The first point needed the plain algebra that step 76 used without proof: every independent fact has a word that picks it out alone. It is now proved too. [`double_silence`]

## 4. The shape of shared facts, exactly

Step 68, for any number of witnesses. In a full set of ties, each witness is one of three things:
- half of a couple that shares all three meanings;
- in a group of three or more that shares one meaning;
- alone. At most one witness is alone, and then everyone else is in a couple.

[`shape_of_full_ties`, `at_most_one_alone`, `alone_only_beside_couples`, `Ties.lean`] This was a proof by hand.

## 5. "Always quaternionic", in our own terms

This rested on a cited criterion. The first round already holds what is needed. Hold every fact, and see what is left:
- **Odd number of witnesses:** exactly three meanings, up to the facts held. Each acts, so each squares to −1, and they are other to each other. That is the multiplication table of the quaternions i, j, k. [`odd_world_leaves_one_witness`]
- **Even number:** nothing but ±1. [`even_world_leaves_nothing`]

So "the number system of a world" can simply mean what is left when every fact is held. That this matches the textbook name for the whole algebra is a standard theorem (Wedderburn), cited and not needed here.

---

## Limits

- The four proofs are in Lean 4.15.0, no `sorry`, standard axioms only. There is no `.obl` check this round.
- For two pairs and more, `born` holds for any set of answers that is closed under pooling and has complements. I checked by sampling, not by proof, that the two-pair record and its complement in section 1 are answers.
- The counts in sections 2 and 3 are for worlds built from witnesses and disclosures (steps 59 and 66).
- That the three premises are what Obelisk means by an answer is a reading. The mathematics only says what follows from them.

## Changes I would make

1. Add this as **step 78**: "The odds between the forced points need only counts."
2. Correct steps 41, 64 and 67, and the matching lines in `FRAMEWORK.md` and `Physics-items.md`: the premise needs neither real numbers nor two pairs. It needs pooled answers. Step 67 is the other session's step, so I would add a dated note there and leave its text.
3. Replace the hand-count and citation labels on steps 62, 64, 66, 68, 70, 72 and 76, and update `Rigour-pass.md`.
4. Save `BornFromPools.lean` and `BornScan.py`, and the longer `NeverKnownAway.lean` and `Ties.lean`.
