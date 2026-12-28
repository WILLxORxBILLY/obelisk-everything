**Grounded (Dec 27):** `related/ELLIS-grounded.md` restates this report in the register's own words and removes the premises it had brought in; where they differ, that page is right.

**Note (Dec 26, framework session):** this report uses the Pusey session's earlier words (witness, asker, held fact, "let go") and the earlier wording of steps 62–76 (even), 78 and 80. Those steps were reworded on Dec 26 in the register's own terms (charge planes, silent sets, turns), with the same proved algebra; see `related/PUSEY-grounding.md`. Whether to reword this report is Billy's call.

**Saved by the framework session, Dec 26. Notes before reading:**
- The report matches the sha256 the session gave (`310a7adc…`).
- Its Lean files are saved as `checks/EllisHalves.lean`, `checks/EllisGravity.lean` and `checks/EllisObservers.lean`. All three match the session's sha256 and compile with Lean 4.15.0 and Mathlib v4.15.0 (exit 0, no `sorry`, standard axioms only).
- Its five `.obl` files and their generator are in `checks/ellis/obl/third/`. All six match the session's sha256. `obelisk-lang run` decides all 160 judgments with exit 0, and a planted false judgment in T4 is rejected (exit 2). T1 to T3 use `compare` and ran on the stand-in core.
- The session's own limit stands: this is not a derivation of gravity. The frame, the law and its constant, many points, the two-witness start, a sign and an i are supplied. Whether any of it enters the chain is Billy's decision.

# Two witnesses and Einstein's equation

Agent-written, Dec 26, 2026. Third run on Ellis, by the Obelisk algorithm. No Python. Nothing in the repository was changed.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Source]** = in a cited paper. **[Mine]** = my reading.

---

## The answer

**The smallest world that can hold a fact has the algebra of one point of spacetime. In it, Einstein's equation for empty space says that the two witnesses' acts do not mix.**

Three parts of that are exact:

1. **Two is special at every size.** With two witnesses, the acts split into two halves that never affect each other. With one witness, or with three or more, there are no halves. [Lean]
2. **Einstein is silence.** Give curvature as a table of pairs of acts. Fuse each pair. The result is Ricci curvature. It is a multiple of the metric exactly when the two halves do not mix. [Lean]
3. **Ellis's own version of the equation is the comparison version.** He prefers the trace-free form, because vacuum energy then has no pull. That form says exactly what two observers can find by comparing, and nothing more. [Lean]

**This is not a derivation of gravity.** It holds at one point. The main things supplied are that the four directions here are the directions of space and time, and that curvature follows matter. Section 8 has the full list. The mathematics of part 2 is known. Section 7 says who has it.

---

## 1. Specify what is admissible

Step 66: it takes two witnesses to make a fact. So take two witnesses, and disclose nothing. There are 16 words:

| Words | Count | What they do | As four-by-four real matrices |
|---|---|---|---|
| Empty | 1 | nothing | the identity |
| Touch one witness | 6 | act | the turns of four-dimensional space |
| Touch both | 9 | can be read | the symmetric matrices with trace zero |

The right-hand column is exact, each way, with one sum for each matrix. [Lean: `acts_are_turns`, `reads_are_symmetric`, `table_unique`]

The nine are important. **Ellis's equation is an equation between nine numbers of exactly this kind.** Curvature supplies nine and matter supplies nine.

## 2. Why two

The six acts are two sets of three. Inside a set, all are other. Across the sets, all are silent. No act is other to both sets at once. [Lean: `two_witnesses_two_halves`; .obl: T1, T2]

Now add witnesses. **With three or more, any two acts are joined by a third act that is other to both.** So nothing can be fenced off. [Lean, every size: `one_act_between`, `no_halves`; .obl: T3, all 36 × 36 pairs for three witnesses]

It follows that with three or more witnesses, no witness and no group of witnesses is a level with its own law. [Lean, every size: `no_level_between`] My last report had this only for three witnesses, by going through the cases. It named the rest as open. **That gap is closed.**

*The proof in plain words.* Suppose no act is other to both x and y. Then the words silent to both x and y must all be silent to each other. A set like that fills at most half of the space. But only two conditions were imposed, so it is at least the whole less two. Both can be true only up to four dimensions, and that is two witnesses.

## 3. Einstein is silence

Curvature says what happens when you go around a small loop. It takes one act (the loop) and gives another act (the turn you come back with). So it is a table on pairs of acts.

Specify what survives observation: fuse the two acts in each entry, and add. The result is Ricci curvature, for any metric and any size. [Lean: `ricci_is_fusion`]

With two witnesses, fusion does this: [Lean: `fused_is_table`]
- Two acts of the **same** witness leave only one number, the trace.
- One act of **each** witness gives a readable word. All nine come through whole.

So:

> **Ricci is a multiple of the metric ⇔ the table has no entry that joins the two witnesses.** [Lean: `einstein_iff_silent`]

The left side is Einstein's equation for empty space, with any Λ.

**What collides.** Two curvatures with the same Ricci can still differ inside each witness, by five numbers each. This is the Weyl part: tides and gravitational waves. Fusion hides it. [Lean: `weyl_is_hidden`] The least repair is to keep each witness's own table.

**Real spacetime.** The same theorem holds with the light-cone metric. There the two witnesses are mirror images: swapping i for −i carries each one to minus the other. [Lean: `einstein_iff_silent31`, `turns_of_eta`, `mirror`] This needs an i, which two witnesses with nothing disclosed do not have among their real words. Step 62 says where an i comes from: a kept item.

## 4. What an observer is

Hold everything that can be held about two witnesses: three matched facts, any two of which force the third (step 66). They have four joint answers. One is the answer that holds. Three are not.

Send the one that holds to −1 and the other three to +1. The result is

> diag(−1, 1, 1, 1) = ½ (the empty word + the three held words). [Lean: `metric_is_held_facts`]

**That is the metric of the light cone: one time and three spaces.** One fact alone cannot give it. One fact splits the four directions two and two. [Lean: `one_fact_splits_two_two`; .obl: T4]

*My reading:* time is the answer that holds. The three directions of space are the three answers that do not. **The sign choice is mine.** The count, 1 and 3, is forced.

**Ellis's perfect fluid** has density ρ and pressure p. Seen at rest, it is the empty word plus the held translation, with strength (ρ + p)/4 and nothing else. [Lean: `fluid_is_translation`] So vacuum energy, where ρ + p = 0, is the empty word alone. It holds no fact between the witnesses.

## 5. What observers can compare

Obelisk starts from comparison, so ask what two observers can compare. Each finds an energy density. Take the difference.

- **All observers agree exactly when there is only vacuum energy.** [Lean: `all_agree_iff`]
- So no comparison ever sees vacuum energy. [Lean: `vacuum_energy_unseen`]
- Ten observers settle this. Nine never do. [Lean: `ten_agree`, `nine_fail`] Ten observers give nine independent differences: again nine.

Now state the law of gravity as a comparison: *any two observers differ in curvature by κ times what they differ in matter.*

> **That is the same statement as the trace-free Einstein equation.** [Lean: `comparison_is_trace_free`]

Ellis, van Elst, Murugan and Uzan (2011) chose that equation because it stops vacuum energy from pulling. **From Obelisk's start it is not a choice. It is what is left when only comparisons count.** [Mine, resting on the theorem]

## 6. Λ is the constant that comparison cannot fix

The trace is lost, so something is free. Add two standard facts: the Bianchi identity, and that matter is conserved. Then the free part is the same at every point. It is one number, Λ, and the full Einstein equation returns. [Lean: `lambda_is_one_number`, `einstein_with_lambda`; the two facts are cited, not proved]

This has the same shape as step 2: comparisons fix everything up to one constant, and the constant is supplied. T5 shows the pattern in bits. It is a toy, and it proves nothing about gravity.

My first report called Λ an analogy with the start. It is closer than that. **It is what a comparison cannot say.**

## 7. What is known and what is new

**Known:**
- The split of four-dimensional turns into two halves, and "Einstein ⇔ the halves do not mix": Singer and Thorpe (1969).
- The same for real spacetime, with mirror halves and the trace-free equation: Montesinos and González, arXiv:2501.11948, equations 31 to 35. They also get Λ as a constant.
- Λ as a constant of integration: Ellis and others (2011), and Weinberg (1989) before them.
- That turns do not split in other dimensions is standard. In bits, the one exception among groups of this kind is Dieudonné's (1955).
- Two quantum bits and Lorentz geometry: Samuel, Shivam and Sinha, arXiv:1801.00611. **Their dictionary differs from mine.** In theirs a fully tied pair looks like dark energy. In mine it is ordinary matter, and dark energy is no tie at all. They use other words for the four directions, so this is not a contradiction. It is a warning that the reading is not unique.

**I did not find in a short search** (absence there is weak evidence):
- the trace-free equation stated as "observers compare";
- the light-cone metric as complete knowledge of two witnesses, reflected.

Both proofs are short. An expert may call them obvious.

**New to the chain:** all of it. Your v6 files name Einstein's equation as a target that was not reached. This does not reach it either. It says exactly where the equation sits, and what is still missing.

## 8. What is supplied

1. **A frame.** Something must say that the four joint answers are the directions of space and time. This is the big one. Nothing here forces it.
2. **The law.** That curvature follows matter, and the number κ.
3. **Many points.** All of this is at one point. Going from point to point needs a frame at each, and a rule for carrying it.
4. **Two witnesses.** Two is the fewest that can hold a fact, and the only number that splits. But a start with more than one pair is supplied (steps 56 and 60).
5. **The sign in section 4, and an i.** Without the i, the six acts turn ordinary four-dimensional space, not spacetime.

**The next reduction is item 1.** The question to force: when one witness pair is compared with the next, is the frame between them forced by what they hold? v6 has a transport between cells (`PortTransport`, `SelfDualHolonomy`). I have not joined it to this.

## 9. Where it could go in the chain

This is Billy's decision.
- Section 2, beside step 66: two is the only number of witnesses with halves.
- Section 3, beside step 23: fusion is Ricci, and silence is Einstein.
- Section 4, beside steps 27 and 66: the light cone from complete knowledge.
- Sections 5 and 6, beside step 2: Λ is the constant.

## 10. How it was checked

- Lean 4.15.0 with Mathlib v4.15.0. Three files, 63 theorems, no gaps. The 14 main results were printed with their axioms: only the standard ones.
- Five `.obl` files, 160 judgments, all satisfied. Two false judgments were planted, and both were rejected.
- T1, T2 and T3 use `compare`, so they ran on the stand-in core. They need a rerun on the real one. T4 and T5 do not use it.
- Not rechecked: the chain steps cited here, taken on `CHAIN.md`'s word, and the v6 files.

| File | Holds |
|---|---|
| `Halves.lean` | Section 2, every size |
| `Gravity.lean` | Sections 1, 3 and 4 |
| `Observers.lean` | Sections 5 and 6 |
| `T1` to `T5` `.obl` | Sections 2, 4 and 6 |
| `gen.sh` | Writes the `.obl` files |

## Sources

- G. F. R. Ellis, H. van Elst, J. Murugan, J.-P. Uzan, "On the trace-free Einstein equations as a viable alternative to general relativity", *Class. Quantum Grav.* 28, 225007 (2011), arXiv:1008.1196. Read.
- M. Montesinos, D. González, "Trace-free Einstein gravity as two interacting constrained BF theories", arXiv:2501.11948 (2025). Read.
- J. Samuel, K. Shivam, S. Sinha, "Lorentzian geometry of qubit entanglement", arXiv:1801.00611 (2018). Read.
- I. M. Singer, J. A. Thorpe, "The curvature of 4-dimensional Einstein spaces", in *Global Analysis: Papers in Honor of K. Kodaira* (1969). Record checked, not read. The theorem is quoted from later papers, among them arXiv:2512.19050.
- J. Dieudonné, "Sur les générateurs des groupes classiques" (1955). Record checked, not read. The exception is quoted from arXiv:2110.02851 and arXiv:1903.09904.
- S. Weinberg, "The cosmological constant problem", *Rev. Mod. Phys.* 61, 1 (1989). Record checked. Ellis and others credit it.
