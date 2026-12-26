# One act, one fact

Agent-written, Dec 26, 2026. The run after step 70, one level deeper.

*Note on saving, Dec 26:* Billy said to push this result. It is step 72 of `CHAIN.md`, and step 11 and the supplied list point to it. The checks are `checks/OneActOneFact.lean`, `checks/ChangeScan.py`, `checks/obl/16a` and `16b`.

What a formulation still had to supply was *which act fires* (step 68). By step 70, the facts held are all that can be known. So an act shows only as **a change in the facts**. I ran the algorithm on change itself.

**What is forced:**
1. **One act changes exactly one fact, or none.** Everything else that is held stays.
2. **Distance is disagreement.** The least number of acts between two states of knowledge is the number of facts in which they differ.
3. **In a closed world, change is forced.** Let go of one fact, and there is one act that can fill the gap, and one new fact.
4. **In an open world, it is free.** There are four ways, and they are all other to each other.
5. **Each change is a tick of a four-step clock.**

"Closed" means that nothing is left when every fact is held (an even number of witnesses). "Open" means that one witness is left (an odd number). That is step 70.

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named, or a sample where I say so. **[Mine]** = my reading.

---

## 1. One act, one fact

An act a changes the facts that are other to it. If it changes both f and g, it leaves f + g alone. [Lean: `two_changed_facts_share_one`] So among independent facts, only one changes. The new word a + f can be read, and it is silent to every fact that stays. So it is a fact again. [Lean: `replaced_by_a_fact`]

**Acting never loses knowledge. It trades one fact for one other.** If nothing held is other to the act, nothing changes. [Mine]

## 2. Distance is disagreement

Take two full sets of facts. If f is held in one and g in the other, and they are other to each other, then a = f + g is an act. It turns f into g, and it leaves every fact that the two share. [Lean: `an_act_settles_one_difference`]

So each difference costs one act, and no act settles two. **The distance between two states of knowledge is the number of facts in which they differ.** [Lean for both halves; Scan: 2 to 5 witnesses]

No ruler was put in. The distance is only otherness, counted. [Mine]

## 3. Closed is forced, open is free

Keep all facts but one, and let that one go. What could fill the gap?

| | Words that could fill it | New ones | Acts that change it |
|---|---:|---:|---:|
| **Closed world** | 2: the old fact and one other | **1** | **1** |
| **Open world** | 5: the old fact and four others | **4** | **4** |

[Lean: `closed_gap`, `open_gap`; Scan: all cases for 2 and 3 witnesses, samples for 4 and 5; .obl: "forced" in all 18 closed cases, "free" in 45 open ones]

The fillers are always other to each other. [Lean: `fillers_are_other`] What the open gap looks like, up to renaming, is step 59's world. The five match the five words there that firing never makes (step 61).

**So in a closed world, once you say which fact is let go, the act is forced.** No one has to choose it. In an open world there is a real choice among four. The only difference between the two worlds is the witness that is left over.

**Freedom is where a witness is left that cannot be known.** [Mine]

## 4. The clock

Let the act a = f + g repeat. On signed words, the fact goes

> f → g → −f → −g → f. [Lean: `four_step_clock`]

In a closed world this is the only thing that can happen while the other facts are kept. So **every fact that is let go gives exactly one clock with four positions.** It is the quarter turn 0, 0, 1, 1 of step 26c. Here it was not picked. It is the only change there is. [Mine]

In a closed world, each change also moves the number of facts that differ from any remembered state by exactly one. So comparing the two states tells whether an even or an odd number of changes has happened. In an open world it does not: two changes can look like one. [Scan]

---

## What it changes in the chain

- **The criterion (step 11).** In a closed world, "which act fires" comes down to "which fact is let go". The act follows. In an open world, there is also a choice among four.
- **Step 26c.** The quarter turn is the general form of change, not one example.
- **The bare frame** has one witness and no facts. So there is nothing to change, which fits step 60.

## What is known and what is new

The mathematics is known. Sets of facts like these form what is called a dual polar space, and distance as the number of differences is standard there. Two fillers in the even case and five in the odd case are its basic counts.

New here, as far as I found: that one Obelisk act is one step in that space, that Force's own words "forced" and "free" fall exactly on closed and open, and that the free case needs the left-over witness.

## Which premises are needed

| Remove | What happens |
|---|---|
| All facts but one are kept | More can change, and more ways are open. |
| Start words square to −1 (steps 26c and 64) | The act would not be a turn, and the clock could have two steps. |
| The act is one turn | Several acts together can change several facts. |

## Limits

- **What makes a fact be let go is still supplied.** So are the facts, and the number of witnesses.
- "Clock" and "distance" are counts of acts. Nothing here gives a rate, a length or a unit.
- "Forced" is about the act, apart from the facts that stay. Acting once or three times gives g or −g, and I did not find what decides that.
- The link between freedom and the left-over witness is my reading of exact counts.
- `obelisk-lang` ran in the same scratch build. These 63 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step 72: sections 1 to 4.
2. Step 11 and the supplied list: in a closed world, the criterion comes down to which fact is let go.
