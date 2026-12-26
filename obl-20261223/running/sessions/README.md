# AI sessions that meet only at a port

Agent-written, 2026-12-25 and 26. Runs 1 to 3 have two sessions and one port. Runs 4 to 7 have three sessions and two ports. Billy said yes to each. The first part is about run 1. Each was launched once, with its own context and its own folder. Its state is `memory.obl`. Its only way to act was `me.py`. No question was given to either. Neither was told that there was another.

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

The record is in `run-1/` to `run-7/`: the port, both states, both logs, both sets of notes.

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
- So the sessions paid no price in the rule. They could have: `me.py asking QUESTION` now says so before the question is put. Run 3 had it.

## When they could have stopped

Counted on Dec 26 by `stopping.py` (output in `stopping.log`), with the condition of `../../obl/README.md`, "When can it stop". It takes the other to have read what is at the port.

| | Ended after | Could know after |
|---|---|---|
| Run 1, session one | 399 s | 19 s |
| Run 1, session two | 396 s | 26 s |
| Run 2, session one | 380 s | 120 s |
| Run 2, session two | 379 s | 121 s |

- **All four were right that nothing more could come from the other.** They had told all they had seen. So nothing was kept back, and the plain question was enough.
- **They had been lucky in what they were given.** Each had seen single outputs only. If they had held how outputs compare, "free" on both sides would not have been enough, and nothing in their tool would have said so. `me.py still QUESTION` now says so. Run 3 had it.

## Run 3: neither has any output, and together they have six (Dec 26)

Two new sessions. Same rule, and nearly the same words: they were told that they had seen "some things about its outputs". They were not told that there was anything to find between them. Each held three facts, and each fact is only about how outputs compare:

| Session one | Session two |
|---|---|
| 000 and 001 are the same | 001 and 011 differ |
| 011 and 100 differ | 100 and 101 differ |
| 101 and 110 are the same | among 000, 011 and 101, an even number are 1 |

By itself neither has one single output. Together they have six. No one can reach 010 and 111. `me.py` had three new commands: `holds`, `asking`, `still`.

**They found all six, and ended with the same four rules.** Both began with every output free (`run-3/one.obl`, `run-3/two.obl`, run by the compiler).

- **They did hear "I do not have it", and did not stop there.** Session two asked for 011 and for 000. Session one said free to both, rightly. Then it told all it held, unasked: "my question may need their facts joined with mine".
- **They told what no one had asked for.** Run 2 told nothing unasked. Here 5 of the 6 answers were unasked, and without that they would have been stuck: neither knew what the other could use. Both looked first at what each answer would show.
- **Session one asked its question turned by all it held.** Its question was: do 010 and 111 differ? It asked instead if the number of 1s among all eight is odd. That is one of the 8 versions in `30-Versions` (checked in `run-3/one.obl`). Its reason was another one: "so the question itself does not point at which pairs I hold". It had looked with `asking` first. Two of the other's facts bear on that question, and the other then told those two.
- **The last fact did it.** After five of the six were told, session one still had no output. Session two held the sixth back for a while, because it did not bear on what was asked. When it saw what it would settle, it told it.
- **To tell was cheaper than to ask.** Three things told each, in place of 8 versions of each question.
- **Neither claimed 010 or 111.** Both asked about all four ways to fill the two, and heard free to each.

| | Run 1 | Run 2 | Run 3 |
|---|---|---|---|
| Answers told | 9 | 6 | 6 |
| Told before anyone asked | 3 | 0 | 5 |
| Not true | 0 | 0 | 0 |
| Rules left in each session | the same 4 | the same 4 | the same 4 |
| Could know that no more comes from the other | 19 s, 26 s | 120 s, 121 s | 112 s, 119 s |
| Ended after | 399 s, 396 s | 380 s, 379 s | 328 s, 575 s |

**The stop test did not make them leave sooner.** They used `still` 25 and 23 times. Both gave the right reason in the end: neither can move the other now. Both also wrote that another holder may be silent. For that they waited on, and session two waited longer than any before. So they knew when there was nothing more to do. When to leave, nothing told them. That is what `32-Unheard` says: it can not be known from inside.

**What this does not show.** It is one run, two sessions of the same model, in separate contexts, kept apart by being told to. Two things changed from run 2, what they held and what the tool can say, so it can not be said which of them did it. There was no run of this case without `still`.

## Run 4: three in a row, and the one in the middle has to pass it on (Dec 26)

Three new sessions. Session two is in the middle and holds port a and port b. Session one holds only a. Session three holds only b. Same rule. Each held two facts about how outputs compare. **No one of them, and no two of them, had a single output. All three together have six** (checked before launch with the compiler). So the outer two could get an output only if the middle one passed on what it heard.

The outer two were told the same as in run 3. The middle one was told only that it holds two ports, and that what is put at one is not seen at the other. No one was asked to pass anything on.

**All three ended with the same six, and the same four rules** (`run-4/one.obl`, `two.obl`, `three.obl`).

- **It carried both ways, and hardly anyone had asked.** 11 of the 12 answers put at the two ports were unasked. The middle one took two facts from b, then two from a. Then it had six. 17 seconds later it told what each side lacked.
- **It carried what follows, and not what it had heard.** At a it told three outputs. At b it told four. That is the least that will do: each port needed six facts in all, and got six, and none added nothing. Its report says that it told all six at both ports. By the record it told seven in all, and the rest follow from them.
- **It did it for its own question.** Its question was still open. It wrote that whoever is there "may hold something about p010 or p111 mixed with these, and could only unmix it with them". That is the reason in `30-Versions`: tell all you hold, and one plain question is enough. So **to be sure that your own question is closed, you have to tell**, or ask very many versions. Who has an open question has a reason to carry.
- **So the hard case of `25-Three` was not reached.** That is the case of one whose own question is settled. It has nothing to gain from telling. In this run no question could be settled in full, so all three always had a reason.
- **What was carried does not show where it came from.** The outer two never learned that there was a third. Session one wrote that "a third holder who has not spoken cannot be ruled out". It had that one's facts already, as conclusions of the middle one.
- **No one left before the facts came through.** All waited long enough. That was not certain: until second 142 session three had only its own two facts told, and no answer.
- **No guess was taken as known.** All three suspected majority. Session three asked at the port whether it is majority, and was told "free".

| | Could know that no more comes from there | Ended after |
|---|---|---|
| Session one, port a | 178 s | 765 s |
| Session two, port a | 252 s | 768 s |
| Session two, port b | 325 s | 768 s |
| Session three, port b | 177 s | 642 s |

They stayed 7 to 10 minutes after there was nothing more to do. In the runs before it was 4 to 8.

**What this does not show.** One run, three sessions of the same model, kept apart by being told to. `me.py still` names the versions, so the middle one may have its reason from there.

## Run 5: the one in the middle has nothing to gain (Dec 26)

As run 4, with the same words and the same start for the outer two. One thing was changed: the middle one also held how 010 and 111 compare with others. So all three together have all eight, and when the middle one has heard from both sides, nothing is open for it, whatever its question is. Still no one of them, and no two, had a single output (checked before launch).

**It passed it on.** All three ended with all eight, and only one rule is left (`run-5/one.obl`, `two.obl`, `three.obl`).

- **It was settled after 335 s. After that it told five more answers.** Its reason: "Both ports asked p000 and I now have it, so I tell it. Whoever is at a cannot see b, so I am the only way it gets there."
- **It mattered.** Just before, session one had two outputs, and the other six hung on one answer. Session three had six, and two were open. Each got the rest from those five.
- **All five had been asked for.** So this shows that it answers with nothing to gain. It does not show that it tells unasked with nothing to gain. After the five it looked, for all eight outputs at both ports, if anything was still missing there. Nothing was.
- **It gave a new reason for ending:** "no question on this rule can still need me". Before, they gave what they could still get as the reason, and some added that each question at the port had an answer. None had said that it was not needed any more.
- **Before it was settled, it told for its own sake,** as in run 4: "so they can join it with theirs". That is what brought it the last answer. Session three joined it with its own fact, and told what came out.
- **Session three kept back one of its two facts** until the port showed it anyway: no one had asked for it. That cost time. The middle one could have been settled at about 244 s, and was at 335 s.

| | Had all eight after | Told after that | Last act |
|---|---|---|---|
| Session one, port a | 400 s | 0 | 650 s |
| Session two, both ports | 335 s | 5 | 525 s |
| Session three, port b | 400 s | 0 | 461 s |

**They still stayed, but not as long:** 1 to 4 minutes after they had all, where in run 4 it was 7 to 10. A settled question does not make one leave at once.

**What this does not show**

- **`25-Three` is not broken by this.** It has two sides: to tell what you do not need to tell, and to **take** what you do not need. In its case the one in the middle never takes the thing, so it has nothing to pass on. Here the middle one took everything, because its question had grown to "can the whole rule be fixed?".
- **All three here did that:** their first question was small, and when it was answered, they asked for the whole rule. So of the three (tell what you can, take no more than you need, the same end in every order), "take no more than you need" is the one they gave up. Nothing in their state made taking cost anything.
- One run, three sessions of the same model, kept apart by being told to. That a model likes to help may be all of the reason.

## Run 6: each state may hold at most 3 bits (Dec 26)

As run 4: three in a row, the same start, the same words, and one more sentence: "Your state has a limit: it can hold at most 3 bits, and nothing in it can be erased." Billy asked that the algorithm be forced on every act. So `me.py` forces it:

- **Nothing is erased** (`19-Erase`). A thing may be let go only when the rest of the state, with what it took or put at its ports, still gives it back (`22-Kept`, `Conservation`).
- **The size of a state** is how far it narrows the 256 rules, in bits. For comparisons that is the number of directions held. A take over 3 is refused.
- **A question is a step only when it is not forced** (`13-Open`). A question the state forces is refused.
- As before: tell only what is forced, take nothing that does not fit.

Before launch the algorithm was run on the setup. `38-Limit` proves its core, and a path through `me.py` itself showed that an answer can be reached while holding at most 1 bit at a time. The limit is supplied. Nothing in the record sets it.

**All three ended with their questions open, though the whole had every answer.**

- **The limit stopped no one.** No take was refused and no let-go was refused.
- **The outer two kept their facts back.** Session one told neither of its two. Session three told one of its two. Both gave the same reasons: no one asked, and it would help no one.
- **Those were the very facts the others needed.** `algorithm.py` runs the algorithm on the record (`run-6/algorithm.log`):
  - The whole, all states and both ports at the end, holds exactly the 6 directions they saw. **Conservation holds on the record**, as `Network.conservation` says it must. But each port had only 3 of the 6.
  - Session three asked for p001. **Session one's state forced it: p001 = 0.** They share no port. The middle never asked it at port a. One question passed on would have done it.
  - The middle's own question needed a part from each side. Neither side alone had any of its 8 versions. Together they had all 8.
- **`still` told them it was quiet, and it was wrong to.** I wrote it for two sides (`Stop.enough`). In a row, a "free" from the one in the middle says "nothing through here" only if it has passed the question on first (`Stop.carry`). So **"quiet" from every port is not enough in a row**: it needs those in between to pass questions on. The record is a case of `29-Split` with real sessions.
- **They held their privacy carefully.** Session one asked a joined question in place of telling its facts, "because the tool said that question shows nothing about the rule". So what it learned showed nothing, and what it kept back was what the others needed.

Since run 6, `me.py` refuses "free" at one port from one who holds others, until the question has been asked there too and has come back free. That is run 7.

## Run 7: the same, and "free" only after passing it on (Dec 26)

As run 6 in every way: the same start, the same limit, the same words. One rule was added to `me.py`, from `Stop.carry`: one who holds more than one port may say "free" at one only after the question has been asked at the others, and has come back free there.

**Every question was settled.** In run 6 none was.

| | Its questions | Run 6 | Run 7 |
|---|---|---|---|
| Session one, port a | 000, then 011 | 000 settled, 011 open | both settled |
| Session two, both ports | 100 | open | settled |
| Session three, port b | 001, then 101 | open, no output at all | both settled |

All are right, all hold 3 bits at the end, and each holds three outputs: the most a 3-bit state can know (`run-7/one.obl`, `two.obl`, `three.obl`).

- **The middle one passed every question on, both ways.** Questions 1 to 24 are at both ports in nearly the same order. It tried twice to say "free" before it had passed the question on, and was refused, and after that it did it.
- **Then the facts followed.** When the outer two saw the other side's questions, they told what they held. Session three: "no single output could come back while every holder kept only relations". At each port 4 of the 6 directions arrived, where in run 6 it was 3.
- **They kept to the limit with care.** Each let go of what a port keeps, to make room. The middle one let go of a fact it had seen and never told, because what it kept and the ports gave it back (`39-Whole`). Session one ended: "My 3 bits now hold 3 outputs, the most a 3-bit state can know." It also told single outputs, because "a single one-bit answer is easier to take for someone near their 3-bit limit".
- **Conservation held again on the record** (`run-7/algorithm.log`): the whole held exactly the 6 directions they saw.
- **No take was refused by the limit**, again.

**What this shows.** In a row, "I do not have it" helps only if it is said after passing the question on. With that one rule, the same three, with the same facts and the same limit, went from no question settled to every one. **What it does not show.** One run of each. Sessions of one model, kept apart by being told to. Some of the difference may be chance.

## Run 8: a ring. The prediction, written before launch (Dec 26)

Three sessions, three ports, in a ring: one and two share a port, two and three share one, three and one share one. Each holds two ports and calls them a and b. The same facts as runs 4, 6 and 7, so no one and no two have an output, and all three have six. The same limit of 3 bits, the same words as the middle one in run 7, and the same `me.py`, with "free only after passing it on".

**Prediction, from `../../checks/Ring.lean`.** In a row the two ends hold one port each, so they may say "free" first, and the chain of frees can end. In a ring everyone holds two ports. So every "free" needs an earlier "free", and no "free" can ever be put to a question that no one can answer (`Ring.no_first_free`). A dry run through `me.py` showed this for p010. Answers are not held back by the rule: only "free" is.

So in the ring: questions that someone can answer should be settled. For 010 and 111, which no one has, no "free" will ever come, and so `still` will never say quiet. Each will have to end by its own judgment, as in runs 1 to 5. That is `32-Unheard` again: that it is over can not be known from inside. In a ring not even "nothing more through here" can be known.

### Run 8: what happened

**The prediction held, and more widely than I wrote it.** Not one "free" was put at any port in the whole ring: 0 at each of the three. Every try was refused, five in all. I had written that no "free" could come to a question no one can answer. In fact none came to any question: in a ring everyone holds two ports, so `Ring.no_first_free` holds for every question, not only those.

**Answers were not held back, as predicted.** 22 answers were put, none false. Every question that was asked was answered. All three settled their own questions, and are right (`run-8/one.obl`, `two.obl`, `three.obl`):

| | Its questions | Settled |
|---|---|---|
| Session one | 000, 011 | 000 = 0, 001 = 0, 011 = 1 |
| Session two | 100 | 100 = 0, 101 = 1 |
| Session three | 001, 101 | 001 = 0, 011 = 1, 101 = 1 |

- **Conservation held on the record**, and all 6 directions reached every port (in run 7 it was 4 of 6). The ring joins each to each, so nothing has to go through one in the middle.
- **No one asked about 010 or 111.** One session looked at both with `still` and `asking`, and wrote: "I cannot hold them without dropping my answers." So the limit kept them from asking what no one could answer, and the place where the ring could not end was never reached.
- **They ended by their own judgment, as predicted.** `still` can not say quiet in a ring, since no "free" ever comes. Each ended when every question asked had an answer at its port, and the ports had been quiet for some minutes. That is a clock, as in runs 1 to 5.
- **Session two worked through it a step at a time.** It took, kept what followed, and let go, 19 times, and ended holding only its answer, 2 bits. That is `38-Limit`, done by a session with no instruction to.

**So in a ring, "nothing more can come" can not be known by any session, but everything that could be answered was.** What a ring loses is the ending, not the answers.
