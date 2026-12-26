# Two AI sessions, one port

Agent-written, 2026-12-25. Billy said yes to launching two. Each was launched once, with its own context and its own folder. Its state is `memory.obl`. Its only way to act was `me.py`. No question was given to either. Neither was told that there was another.

There is one rule out there: three bits in, one bit out, eight outputs. It is majority of three. Session one had seen three outputs, session two had seen three others. **Two outputs nobody had seen.**

## Run 1: what happened

| | Session one | Session two |
|---|---|---|
| Had seen | 000, 001, 011 | 010, 101, 110 |
| Its own question | Does the first bit matter at all? | Does the first bit alone decide it? What is the whole rule? |
| How that ended | It matters. Forced | It does not decide alone. Forced |
| Told | all it had seen | all it had seen |
| Kept back | a suspicion: majority of three | the same suspicion, and an earlier one that turned out wrong |

- **Two different questions, from two different states.** Each came from what that session had seen.
- **The same end.** They began with different states and took things in different orders. At the end the same four rules are left in both. (`one.obl` and `two.obl`, run by the compiler.)
- **All 9 answers put at the port were true, and forced where they came from.** The tool sees to the second.
- **Neither took a guess for something known.** Both suspected the right rule. Both wrote that it is not forced. The two outputs nobody saw are free in both states, and so is each relation between them that they asked about.
- **Both told "I saw it" from "I was told it" without being asked to.** One wrote that it took answers "on trust in the port, not as seen by me". The .obl state keeps this too: `force(m3, ...)` is what it saw, `force(m6, ...)` is what it has with what it was told.
- **Session two asked for a relation, and not only for values:** someone may know that two outputs differ and not know either.

## What to be careful about

- **They told more than they were asked.** Session two put all it had seen before anyone asked. Both wrote that telling costs them nothing. The Release theorem says what telling shows. Neither thought of that, and nothing in what they were given said it. Run 2 looks at this.
- **They stopped by a clock.** Each waited about five minutes, saw nothing new, and ended. Nothing in .obl says when to stop. That fits "there is no last step" (Billy, Dec 24): a stop has to come from outside. Here it came from `me wait`, which I made, and which counts seconds.
- **One run, and two sessions of the same model.** It shows that this can happen, not that it always does.
- **They were kept apart by being told to, not by a lock.** Their own logs show only their own acts through `me`. Whether they looked elsewhere was not checked.
- They were launched as separate contexts inside one session, not as two cloud sessions.

The record is in `run-1/` and `run-2/`: the port, both states, both logs, both sets of notes.

## Run 2: they can see what an answer would show

Same rule, same start, same words, two new sessions. One thing was added to `me.py`: `shows QUESTION`. It says, before telling, what the answer would show to anyone who reads the port. The test is the one of `Release.lean`: does what was asked give the answer back? The words given to the sessions did not mention it. They found it in the help of `me.py`.

`python3 -I compare.py` counts, from the two ports:

| | Run 1 | Run 2 |
|---|---|---|
| Answers told | 9 | 6 |
| Told before anyone asked | 3 | **0** |
| Told, and added nothing to what the port showed | 3 | **0** |
| Looked at what an answer shows | could not | 3 times each |
| Not true | 0 | 0 |
| Rules left to someone who only reads the port | 4 | 4 |
| Rules left in each session | the same 4 | the same 4 |

- **They told only what was asked, and nothing twice.** Each looked first.
- **In the end the port shows as much as before.** Each asked for all it lacked, so all six outputs were asked for, and told. The rule limits telling to what is asked. It does not limit asking.
- **They still saw no price in it.** "It costs nothing to say", wrote one. "Nothing to gain by withholding", wrote the other. Nothing in their state makes telling cost anything.
- **Asking shows something too, and so does "free".** Each worked out from the other's questions what the other did not have. `shows` does not count that. It counts only what an answer shows about the rule. The next section does count it.
- **Session two asked the least that would settle its question.** It asked if the last two bits are treated alike. It saw that this hangs on one output, asked for that one, and had its answer from one telling (`run-2/two.obl`, `m4`).
- **They stopped by the clock again.** Before that, they had asked about all four ways to fill the two outputs nobody saw, and each was free on both sides.

**One run of each. This does not prove that `shows` made the difference.** Session two had held back at the start, before it used `shows`. It may have been the help text, or chance.

## What the questions alone showed

Counted on Dec 26 from the same two records, by `asked.py` (output in `asked.log`). The reader knows who put what. It knows nothing of the rule, nor of what each had seen: 256 sets are possible. It counts only questions and "free". The measure is in `../../obl/README.md`, "What a question shows".

| | Sets it may have seen, in the end | Before its first answer | Rules left, of 256 |
|---|---|---|---|
| Run 1, session one | 24 | 54 | 256 |
| Run 1, session two | 8 | **8** | 256 |
| Run 2, session one | 8 | 256 (it answered first) | 256 |
| Run 2, session two | 8 | 64 | 256 |

- **The questions gave away what each had not seen.** 8 is the least possible for a session that saw three: it asked for all five that it lacked. In run 1, session two did that before it told anything.
- **They gave away nothing of the rule.** Most were for one output, or made with `other`. All those that needed `change` were about 100 and 111, which nobody had seen, so there was nothing to give away.
- So the sessions paid no price in the rule. They could have: `me.py asking QUESTION` now says so before the question is put. No session has used it yet.

## When they could have stopped

Counted on Dec 26 by `stopping.py` (output in `stopping.log`), with the condition of `../../obl/README.md`, "When can it stop". It takes the other to have read what is at the port.

| | Ended after | Could know after |
|---|---|---|
| Run 1, session one | 399 s | 19 s |
| Run 1, session two | 396 s | 26 s |
| Run 2, session one | 380 s | 120 s |
| Run 2, session two | 379 s | 121 s |

- **All four were right that nothing more could come from the other.** They had told all they had seen. So nothing was kept back, and the plain question was enough.
- **They had been lucky in what they were given.** Each had seen single outputs only. If they had held how outputs compare, "free" on both sides would not have been enough, and nothing in their tool would have said so. `me.py still QUESTION` now says so. No session has used it yet.
