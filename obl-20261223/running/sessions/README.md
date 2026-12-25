# Two AI sessions, one port

Agent-written, 2026-12-25. Billy said yes to launching two. Each was launched once, with its own context and its own folder. Its state is `memory.obl`. Its only way to act was `me.py`. No question was given to either. Neither was told that there was another.

There is one rule out there: three bits in, one bit out, eight outputs. It is majority of three. Session one had seen three outputs, session two had seen three others. **Two outputs nobody had seen.**

## What happened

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

- **They told more than they were asked.** Session two put all it had seen before anyone asked. Both wrote that telling costs them nothing. The Release theorem says what telling shows. Neither thought of that, and nothing in what they were given said it.
- **They stopped by a clock.** Each waited about five minutes, saw nothing new, and ended. Nothing in .obl says when to stop. That fits "there is no last step" (Billy, Dec 24): a stop has to come from outside. Here it came from `me wait`, which I made, and which counts seconds.
- **One run, and two sessions of the same model.** It shows that this can happen, not that it always does.
- **They were kept apart by being told to, not by a lock.** Their own logs show only their own acts through `me`. Whether they looked elsewhere was not checked.
- They were launched as separate contexts inside one session, not as two cloud sessions.

The record is in `run-1/`: the port, both states, both logs, both sets of notes.
