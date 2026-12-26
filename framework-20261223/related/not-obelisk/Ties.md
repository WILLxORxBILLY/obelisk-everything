# One acts, two know, three make it public

Agent-written, Dec 26, 2026. The run after step 66, one level deeper.

*Note on saving, Dec 26:* Billy said to push this result. It is step 68 of `CHAIN.md`, and steps 59 and 62 and the supplied lists point to it. The checks are `checks/Ties.lean`, `checks/TieScan.py`, `checks/obl/14a` and `14b`.

After step 66, a formulation still had three separate things to supply: how many traces are disclosed, what is kept, and how many witnesses there are. I asked whether they are really separate.

**They are not. All of it is witnesses, and the facts held between them.**

| Witnesses | What is forced |
|---|---|
| **One** | It can act. It holds no fact (step 66). |
| **Two** | They can hold facts, and share everything. They cannot act together. |
| **Three or more** | They can act together. They can share exactly one thing each, and that thing is an i. |

**[Lean]** = proved for any number of witnesses. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named. **[Mine]** = my reading.

A **tie** is a fact about exactly two witnesses: "this meaning here agrees with that meaning there", or "is opposite to it".

---

## 1. Two share everything, three share one thing

Take two ties that meet at one witness. They can be held together exactly when they use the same meaning there. [Lean: `silent_is_same`; .obl]

Everything else follows from that:
- **If a witness is tied to two others, it uses one meaning for all its ties.** Call it a hub. [Lean: `hub_uses_one_meaning`]
- **So does everyone tied to a hub.** In a group of three or more, each witness uses exactly one meaning. [Lean: `group_of_three_shares_one_meaning`]
- **If two witnesses share more than one meaning, neither has a tie to anyone else.** [Lean: `sharing_more_excludes_others`]

For 3, 4 and 5 witnesses I listed every full set of ties. Each one splits the witnesses into groups, and only two kinds of group ever appear: couples that share all three meanings, and groups of three or more that share one. [Scan]

So something **private** can be complete, and something **public** is always a single thing. My reading: to be public, a fact must give up all but one of its meanings.

This also means that translations (step 66) do not chain. You cannot hold a full translation from A to B and another from B to C.

## 2. A kept item is what a hub has

Step 62 needed a kept item, and I could not derive that anything is kept. **Here it is forced.** A hub uses one meaning, m, for all its ties. The word "m at the hub" acts, and it leaves every one of those ties alone. That is a kept item in the sense of step 62. So it is an i for everything silent to it.

- **A witness tied to two others has an i, and the facts say which one.** [Lean: `hub_uses_one_meaning`, with step 62]
- **A couple that shares everything has no i.** None of their own meanings leaves all three ties alone. [Scan]

With n witnesses and a hub, the words silent to the hub's meaning are all the words of n pairs, each once to act and once to read. [Scan: n = 1, 2, 3] **So the ordinary complex words of n qubits are n witnesses, seen by one more.** The i belongs to the one who looks. [Mine]

## 3. A disclosure is a couple that holds one fact

Step 59 adds a trace t and a reader W. Step 62 shows that only the number of such disclosures matters.

Now take one witness and a couple that holds one fact. Set that fact aside, since it is settled. What is left has 10 words that act and 6 that do not. **That is step 59's world.** [Scan: all 27 facts that three witnesses can hold; Lean: `fact_can_be_divided_out`] Two such couples give 36 and 28, which is two disclosures. [Scan]

The parts match one for one [Lean: `couple_is_a_ledger`]:
- the reader W is the meaning that the couple shares;
- "it happened" is the couple's next relation;
- the trace t is the first witness's meaning joined to that relation.

The words cannot tell the two worlds apart. So a disclosure need not be a new kind of thing. **A record is two witnesses that agree on something.** [Mine]

## 4. Acting together takes three

- **Two witnesses alone can never act together.** A word about exactly two is always readable. [Lean: `two_cannot_act_together`; .obl]
- **With a third they can.** [Lean: `with_a_third_they_can`; .obl] When the third is a hub that lends its kept meaning, that is "i times the tie", which is how two particles interact in ordinary quantum theory.
- **One joint act is enough for everything.** Three separate witnesses make only their own 9 meanings. Admit any one joint act of the three, and firing makes all 36 that can act. [Scan: all 27 joint acts] For five witnesses, two joint acts that share a witness are enough: 528 of 528. [Scan]

So the trace of step 59 is a joint act of three: one witness and a couple. [Mine]

---

## What is left on the supplied list for a formulation

Before: the number of disclosures, a kept item, the number of witnesses, and the criterion. Now:
1. **how many witnesses** the start has;
2. **which facts are held** between them;
3. **which joint act fires**, which is the criterion;
4. the real weights.

The bare frame is unchanged: one witness, no facts (steps 60 and 63).

## What is known and what is new

Section 1 is a sharp form of what physics calls the monogamy of entanglement. A couple that shares everything is a Bell pair, and a group that shares one meaning is like a GHZ state.

A study in your collection saw one side of this: "Neither cell can tell whether the two memories agree." (`3-studies/whole-picture-and-reviews/consciousness/access/README.md`)

New here, as far as I found: that step 62's kept item is forced once a witness is tied to two others, that a disclosure is a couple with one fact, and the pattern one, two, three.

## Which premises are needed

| Remove | What happens |
|---|---|
| Several witnesses in the start | One witness holds no ties. |
| Facts are held together only when they are silent | The group law fails. |
| F5: is, isn't and both are all other to each other | A hub could use two meanings. |

## Limits

- **More witnesses, and the facts they hold, are supplied.** The process adds neither.
- Section 1 is about ties, which touch two witnesses. Facts that touch four or more exist, and I did not sort them.
- In section 3, "the same world" means the same words, comparisons and charge, up to renaming. It does not say that a trace *is* two witnesses.
- `obelisk-lang` ran in the same scratch build. These 6 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step: sections 1 to 4.
2. Steps 59 and 62, and the supplied list: a disclosure and a kept item are facts held between witnesses.
