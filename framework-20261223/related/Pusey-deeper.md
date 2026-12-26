# Pusey and Obelisk, second pass

Agent-written, Dec 26, 2026. No repository file was changed.

*Note on saving, Dec 26:* the text below is the report as it was sent to Billy. Since then he approved the five changes it proposes at the end, and they are made in `CHAIN.md` and `FRAMEWORK.md` (commit `348e38ef`). So where it says that a file is wrong or not edited, it describes the files before that commit. Its Lean proofs are in `checks/SignBit.lean`, and its computer checks are in `checks/SignBitScan.py`. The first report is `PUSEY.md`.

**Short answer.** The gap between Obelisk's B and quantum words is exactly one bit: does order leave any trace? If the trace must look the same after every turn, there are only two possibilities. Either order leaves nothing, or the sign law holds everywhere. The first is Spekkens' toy theory. The second is the qubit words. Once that bit is on, two more things follow. From two cells on, the centre must contain an i with i² = −1. And B alone then decides which sets of words are classical. I proved these for every size in Lean, except the classical direction of the last one, which I tested by computer.

**A correction to my first report.** I said `FRAMEWORK.md` lists "that bare comparison forces the signed lift" as open. Section 2 does. But a later section says `arbitrary_lifts_anticommute` "closes" it, "given the frame". I missed that. The toy theory shows that the frame is doing the work: without it the answer is no.

---

## 1. The sign is one global bit

Let w(x, y) say whether swapping the words x and y leaves a trace. Assume:
- w adds up over products of words, as any central sign does;
- a word leaves no trace against itself;
- a word silent to everything leaves no trace;
- every turn keeps w the same.

**Then w = 0 everywhere, or w = B everywhere.** [Checked: Lean `sign_is_one_bit`, every size, finite or not. Also by scan: of 32,768 candidates on three cells, exactly these two survive.]

- Both cases exist, so the bit cannot be derived from B and the turns. The toy theory has w = 0. Qubit words have w = B.
- One trace of order between any two words forces the sign law for all words.
- This has the same form as step 45, "the firing freedom is one global bit". So there are now two such bits: does anything fire, and does order leave a trace.
- `DistinctionFrame` turns the bit on when it assumes that the swaps are linear maps on a two-dimensional space. Step 8 turns it on when it compares a reply with its own input.

Coecke, Edwards and Spekkens (2010) found the same split in another form. The two theories differ in one four-element group: Z₄ for qubits and Z₂ × Z₂ for the toy theory. They tie it to whether a local hidden-variable model exists.

## 2. From two cells on, i is forced

Assume the bit is on, there are at least two cells, and every charged word can be carried to every other by a symmetry that leaves the centre alone. The turns do this. Then the centre contains an i with i² = −1. [Checked: Lean `i_is_forced`, no axioms]

The reason is short:
1. The symmetry makes all charged squares agree, up to a central square.
2. Take two different silent words x and y. Then (xy)² = x²y². So every charged square is itself a central square.
3. Take two other words p and q. Then (pq)² = −p²q². So −1 is a central square.

With only ±1 in the centre this is impossible. [Checked: Lean `no_real_only`]

**What this changes in step 28.** `noPreferred_forces_q8` is correct, but it is about one cell. On two cells:
- all 16 choices of which words square to −1 pass the "no preferred axis" test, so that test selects nothing;
- none of the 16 is kept by all 15 turns. [Checked by computer]

So "no preferred axis" and "the complex scalar" are not equivalent beyond one cell, although `FRAMEWORK.md` says they are. The right condition is stronger: *every turn acts on the signed words*. That condition forces i.

**What this changes in the supplied list.** `CHAIN.md` lists "a complex scalar" as supplied for physics. For the words, i follows from the sign bit, two cells and name-independence. This gives an i. It does not give the full complex numbers or a continuous phase.

It also explains the core's real words. Real words carry only ±1, so some turns cannot act on them.

## 3. Which menus of words are classical

Once the bit is on, B decides. Take any menu of words. Set aside the words that are silent to the whole menu. Then:

**The menu has a fixed value table exactly when silence is transitive on the rest.**

This is Kirby and Love's criterion (2019, 2020), in Obelisk's words. They prove both directions.
- **If silence is not transitive, there is no table.** [Checked: Lean `menu_has_no_table`, from the sign law alone, every size]
- **Both directions** hold on all 32,767 two-cell menus and on 6,000 sampled three-cell menus. [Checked by computer]
- Only 1,571 of the 32,767 two-cell menus are classical. The largest has 7 of the 15 words.

So the smallest quantum pattern is four words: a is silent to b and to c, b and c are other, and a is other to some d. A menu can be tested from the comparison graph alone, with no matrices.

## 4. Real versus knowledge is partition versus cover

Obelisk already has the right theorem. The cover law (`concord-29159`) says that a history machine works exactly when there are sets C_m that:
- cover the worlds;
- share an allowed answer;
- are carried into each other by every move.

If memory must be fixed by the present world, the sets form a partition.

Read a "world" as a pure word-state and m as the hidden state λ. Then: [Mine]
- **State is real:** the sets are a partition. Each λ sits under one state.
- **State is knowledge:** the sets are a cover with overlaps.
- **PBR:** with independent cells, every overlapping cover breaks. I tested all sets of one-cell states. Only the six single-state sets survive two independent copies. [Checked by computer]

**How much overlap is possible for two cells?**

| | Pure states | States over one λ | λ needed |
|---|---|---|---|
| Toy theory (bit off) | 60 | 15 | 16 are enough |
| Signed words (bit on) | 60 | at most 5 | at least 12 |

The limit of 5 is from Karanjai, Wallman and Bartlett (2018). I reproduced it with my own search. I also applied their rule repeatedly, after every further measurement, and 5 still stands.

## 5. What the bit costs in memory

| Cells | Different futures (same for both) | Toy hidden points | Signed hidden states, at least |
|---|---|---|---|
| 2 | 60 | 16 | 12 |
| 3 | 1,080 | 64 | 72 |
| 4 | 36,720 | 256 | 816 |
| 5 | 2,423,520 | 1,024 | 17,952 |

- **Obelisk's count of futures cannot see the bit.** It is the same in both theories. Pusey (2011) proved that the counts of states are equal.
- **The hidden memory can.** In bits, the toy theory needs at most 2n. Signed words need at least about n²/2. From three cells on, signed words need more than the toy theory has.
- **So "the smallest memory is the number of futures" needs a condition.** It holds when memory is fixed by the record. A machine with hidden randomness can do far better in the toy theory. With signed words it cannot do better at leading order. The sign bit is what makes Obelisk's count close to necessary. [Mine, using the bound above]

---

## What I would change in the chain

1. Add one supplied item: **one bit, whether order leaves a trace.** Place it beside the firing bit of step 45.
2. In step 28, say "one cell". Add: from two cells on, if every turn acts, i is forced.
3. Move "a complex scalar" out of the supplied list for words. Keep it for continuous phases and for the light cone.
4. Add the menu rule after step 26.
5. Join the cover law to steps 10 and 20 as the "hidden memory" version of the test.

These are proposals. I have not edited the files.

## Limits

- Sections 1 to 3 are likely known in other language. Kirby and Love have the menu rule, and the group theory behind section 2 is standard. I make no claim of priority.
- Section 4's limits use only what is possible or impossible, not exact chances. Exact chances may need more hidden states. I did not find the true minimum for two cells. It lies between 12 and 60.
- In section 5, the last column for 3, 4 and 5 cells uses the published bound. I checked that bound only for two cells.
- Lean 4.15.0, no `sorry`. `sign_is_one_bit` uses the three standard axioms, and `menu_has_no_table` uses `propext` and `Quot.sound`.

## New references

- Kirby, Love, Phys. Rev. Lett. 123, 200501 (2019), arXiv:1904.02260; and arXiv:2002.05693 (2020)
- Coecke, Edwards, Spekkens (2010), arXiv:1003.5005 (abstract only)
- Karanjai, Wallman, Bartlett (2018), arXiv:1802.07744
- Pusey, Found. Phys. 42, 688 (2012), arXiv:1103.5037
