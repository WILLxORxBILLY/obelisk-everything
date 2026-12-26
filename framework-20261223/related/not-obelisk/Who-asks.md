# What is known cannot say what to ask

Agent-written, Dec 26, 2026. The run after step 74, one level deeper.

*Note on saving, Dec 26:* Billy said to push this result. It is step 76 of `CHAIN.md`, and steps 11, 46 and 74 and the supplied list point to it. The checks are `checks/WhoAsks.lean`, `checks/AskerScan.py` and `checks/obl/18_asker_counted_in.obl`.

Step 74 left one thing supplied for held facts: **which question is asked.** So I asked two things. Can what is known pick the next question? And what happens if the one who asks is counted in?

**What is forced:**
1. **What is known cannot pick a question.** To the held facts, every kind of question looks alike, even with all their answers.
2. **With no priority among questions, no fact lasts.** A given fact survives each question with a chance below one half.
3. **Count the asker in, and there is no chance and no loss.** The question is one act. The answer is held as a tie between the world and the asker.

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case or a random sample, on the sizes named. **[Mine]** = my reading.

---

## 1. What is known cannot pick a question

By step 74, a question sorts itself by which held facts are other to it. Call that its kind. With s independent facts there are 2^s − 1 kinds.

There are relabellings that keep every comparison and every charge, bring the held facts back to themselves as a set, and carry one kind of question to another. [Lean: `relabelling_keeps_everything`, `relabelling_moves_the_facts`] For 2, 3 and 4 witnesses I checked that ordinary firings do this, with all the answers kept, and that they carry **any** kind to **any** other. [Scan]

So a rule that looks only at what is known has nothing to choose by. Each kind of question is as good as any other. This is step 46 again, one level up: there, comparison could not pick an actor; here, knowledge cannot pick a question.

**You can know everything that can be known, and it will not tell you what to ask next.** [Mine]

## 2. No priority, no memory

Suppose that no kind of question has priority. Then each kind is equally likely, and a given fact survives one question with chance

> (2^(s−1) − 1) / (2^s − 1).

That is 1/3 for two facts, 7/15 for four, and always below one half. [Lean: `a_fact_survives_less_than_half`; Scan]

So a fact does not last by itself. **It lasts only if the questions that would remove it are not asked.** To remember is to prefer some questions over others. [Mine]

## 3. Count the asker in

Step 74 had chance (a yes or a no) and loss (the old answer is gone). Now let the asker be witnesses too, holding facts of their own.

- The world holds f, and the question is g.
- The asker holds β, and has a word α of its own, other to β, that will carry the answer.

The act f + g + α does the asking. [Lean: `asking_is_one_act`; Scan: 360 random cases; .obl: 48 judgments]

| Before | After |
|---|---|
| the world holds f | world and asker hold **g with α**: "the world's g agrees with my α" |
| the asker holds β | world and asker hold **f with β**: the old fact is still there, as a tie |

- **No chance.** It is one act, with one result.
- **No loss.** Fire it three more times, and everything is back. [Scan]
- **The answer is a tie (step 68).** The world alone has no answer to g now, and neither does the asker. What is held is that the two agree.

If someone then asks the asker for α, a yes or a no comes out, and g has the matching answer at once. [Scan] But that is a new question, with a new asker who was not counted in.

**So chance and loss are not in the world. They are what a question looks like when you leave out the one who asks.** [Mine]

## 4. The last asker

Counting one asker in only moves the question on: who asks the asker? Each one can be counted in, and then the same thing happens again.

Step 70 says how this ends. Hold every fact, and at most one witness is left. It is the only one that nobody can ask. **So if there is a last asker, it is the witness that is left over.** Step 74 found that this same witness changes no fact, and can change the question. [Mine: this joins three results; it is not a theorem]

---

## What it changes in the chain

- **The criterion (step 11).** For held facts, no rule that looks only at what is known can supply it. That is now shown, not just observed.
- **The order record (step 74).** The bit that decides yes or no is kept by the asker: it is the asker's own word α.
- **Step 46** has a second form, for knowledge instead of comparison.

## What is known and what is new

Section 3 is the standard picture of a measurement when the measuring device is counted in (von Neumann, 1932), and reading the answer as a relation is close to Everett's (1957). The relabellings in section 1 are standard too.

New here, as far as I found: that all of it comes from Obelisk's one act; that what is known cannot pick the next question, as a companion to step 46; the exact chance that a fact survives; and the link between the last asker and the witness that is left over.

## Which premises are needed

| Remove | What happens |
|---|---|
| The rule looks only at what is known | Anything else, such as a name or a clock, can pick a question. |
| No priority among questions | A fact can last as long as you like. |
| World and asker are silent to each other before | The asker's own facts could change in other ways. |
| The asker has facts of its own | The answer is still held as a tie, but the old fact is not kept as one. |

## Limits

- **Which question is asked stays supplied.** Section 1 says that it has to be, if only facts may be used.
- That any kind can be carried to any other is checked for 2, 3 and 4 witnesses. The Lean theorem gives the single steps for every size.
- Section 4 is a reading.
- `obelisk-lang` ran in the same scratch build. These 48 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step 76: sections 1 to 3, with section 4 marked as a reading.
2. Steps 11, 46 and 74, and the supplied list: point to it.
