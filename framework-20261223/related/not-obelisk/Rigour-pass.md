# Rigour pass on steps 61 to 76

Agent-written, Dec 26, 2026. Billy asked for rigour. So this adds no new idea. I went through my own steps 61 to 76 and looked for every claim that rested on a scan, a cited theorem or a hand count. I tried to prove each one for every size, or break it.

*Note on saving, Dec 26:* Billy said to push this pass. The four files are in `checks/`, the labels of steps 62 to 76 are updated in `CHAIN.md` and `STATUS.tsv`, and the two corrections are made.

**Result:** seven claims are now proved for every size. None of those seven broke. Two sentences of mine did not hold up, and I correct them. Five things are still not proved, and I list them.

---

## 1. Now proved for every size

| Step | Claim | Rested on | Now |
|---|---|---|---|
| 62 | Firing makes every charged meaning, for any number of disclosures, whatever is disclosed and however it is read | a scan up to four disclosures, and a published classification | `every_charged_is_made`, by induction |
| 62 | Only the number of disclosures matters: the worlds are the same up to renaming | equal counts, and a cited theorem (Arf) | `only_the_number_matters`; the renaming is written down |
| 68 | A couple that holds one fact is a disclosure, as far as words can tell | three witnesses, scanned | `couple_with_one_fact_is_a_disclosure`, in any world |
| 70 | An odd world always keeps an acting word that no held fact touches | a count partly by hand | `odd_world_keeps_a_witness` |
| 70 | With every fact held, an odd world leaves exactly one witness, and an even world leaves nothing | the same | `odd_world_leaves_one_witness`, `even_world_leaves_nothing` |
| 72 | In a closed world, at most one new fact can fill the gap | a count of words by hand | `closed_gap_has_one_new_fact` |
| 74, 76 | The left-over witness reaches every question of one kind. Relabellings carry any kind of question to any other | samples, and 2, 3 and 4 witnesses | `same_kind_is_one_act_apart`, `any_kind_to_any_other`, `relabelling_toggles_the_kind` |

All in Lean 4.15.0, no `sorry`, only the standard axioms. The files are `EveryChargedIsMade.lean`, `NeverKnownAway.lean`, `SameWorld.lean` and `AnyQuestion.lean`.

**The key idea for step 70.** Add up +1 for each word that can be read and −1 for each word that acts. Holding a fact f cancels every word that is other to f, because x and x + f have opposite charge. So the sum over the words left is the sum over the whole world. In an odd world it is negative. So something that acts is always left.

Two short proofs by hand:
- **Step 68, full sets of ties, any number of witnesses.** Two witnesses with no tie could always hold one, so at most one is left alone. A lone witness could always join a group of three or more, by the meaning that the group shares. With the sharing law, every full set is couples that share all, and groups of three or more that share one.
- **Step 72, open world: at most four new facts.** Let g₁, g₂, … be new fillers, and f the old fact. Each g₁ + gₖ acts, and leaves f and the kept facts alone. So it belongs to the one witness that is left, which has three meanings. Two of them cannot be the same meaning, because then gᵢ + gⱼ or gᵢ + gⱼ + f would follow from the kept facts, but both of these act. So there are at most three more besides g₁.

## 2. Corrected

1. **Step 74's report says that step 69 "shows that who keeps a trace is that same record".** The other session has since corrected step 69: the register fixes the keeper by definition (F19), and swapping it everywhere is a mirror. So that support is gone, and the sentence goes.
2. **Step 74 calls the answer "a record of the kind of step 26f".** What is proved is narrower. The answer is the sign that the order of two words leaves (step 26a), here the order of the question and the old fact. Step 26f is about which *actor* fired first, and these two words do not act. That they are the same kind of record is my reading, and it should say so.

## 3. Tested against false claims

I flipped one judgment in each of my 21 `.obl` files. `obelisk-lang` refused all 21. So those checks can fail.

I also reran everything of mine as it stands in the repository: 13 Lean files, 13 scans and 21 `.obl` files. All pass.

## 4. Still not proved here

*Later on Dec 26:* the second round, `Rigour-second-round.md`, settles all five, and also the two short proofs by hand in section 1.

- **Born's rule at other angles** (step 64): it rests on Gleason's theorem, which is cited, and on the premises that step 67 makes exact.
- **"Always quaternionic"** (step 62): the sign of the count is proved. That this sign decides the number system is a known criterion, cited.
- **The exact number of facts in a full set** (steps 64, 66 and 70): it follows from the sum above by a short count, done by hand.
- **That the gap always has a new filler, and that an open gap has all four** (step 72): this needs the size of the space. It is scanned for 2 to 5 witnesses.
- **Words with a fact that picks it out alone** (step 76): that every held fact has a word other to it and silent to the rest is ordinary linear algebra, used but not written in Lean.

Everything marked as my reading in the reports stays a reading.

## Changes I would make

1. Save the four Lean files and add them to `run_all.sh` and `STATUS.tsv`.
2. Steps 62, 68, 70, 72, 74 and 76: replace the scan and citation labels with the new proofs.
3. Step 74, its report, and the line at 26f: the two corrections above.
