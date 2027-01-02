# Can there be two separate worlds, and could anyone tell?

Date: Dec 31, 2026 (UTC). After audit 42 (`audit42/AUDIT42.md`). Nothing in the repository was changed.
**Why this was open.** Steps 97, 146, 204 and others speak of "all that hangs together". None asks whether everything does. Step 204: "Two parts that have nothing to do with each other may use two different ways. Nobody can tell."

## Answer
**There can be. By comparing, they never join, and nothing in either can tell that the other is there. Whoever could tell would be other to something in both, and then they are one world.** [`to_tell_is_to_join`, no axioms]
- **Blind.** A thing is silent to all of the other world. It answers what is there as it answers nothing, also if asked about any number of them together [`blind`, `the_whole_hides_them`, no axioms].
- **They never join.** Everything is made within one world. Two start items that are not linked at the start never get linked by what is made [`within_one_part`, `never_join`]. So their number never changes.
- **They must not share the turn.** With one act at a time by even chance one of two worlds stops for good, and which one depends on the other. With "all of it", in every run, neither does, and each goes as if alone.
- **"Silence makes nothing" keeps them apart.** If silent ones made something too, a thing of the one with a thing of the other would make a link [`if_silence_made`, no axioms]. Then all that is other to anything at all would be one world, whatever the start [`then_one`].

## By the algorithm
1. *Admissible.* A start in one part, or in more.
2. *Kept.* What each thing is to each other thing, and what is made.
3. *Collision.* None for those inside. With the other world there or not, each thing gives the same answers, and with "all of it" the same things are made.
4. *Required?* Nothing inside either tells one world from two. A record that holds both does (F15). How many there are is part of the start's net, and supplied.
5. *To add a distinction* that tells from inside, one has to add a thing that is other to something in both. Then there is one.

So "how many worlds are there?" is a question that nothing in any of them can answer. "One" is not forced. It is all that anyone inside could ever find.

## The turn
Two worlds, each from one x and one y. One act at a time, each ready comparison as likely as any other.
- By program: 2,000 runs of 20,000 acts. In 573 the smaller world never made anything. In 1,707 it made at most ten things. In 500 runs ten times as long it moved again in 10. [`pace.cpp`, my auditor's; rerun]
- *Why* [on paper]: give each ready comparison a clock of its own. Then each world goes on without looking at the other. The more it has made, the more is ready, and the shorter it waits: the waits add up to something finite (step 150; for one x and one y in every run: with N things at least about N to the power 3/2 are ready [on paper; `least_ready.py`, all states up to 120 things]). So each world runs out at a moment of its own. In one order of acts, the world whose moment comes first gets all acts from some point on.
- A second road, thing by thing with such clocks: 400 pairs of worlds. When the faster one runs out, the slower has made nothing in 95, and at most ten things in 331. [`pace2.cpp`]
The method is H. Rubin's, in B. Davis, "Reinforced random walk", Probab. Theory Related Fields 84 (1990), 203-229 [looked up Dec 31, excerpts; named by the framework session]. There the weight is a fixed function of the count; here it depends on the run too, and the same argument goes through.
Nobody inside can tell this either: what is there is what a lone world has early on. But alone, no step is the last (step 54). This answers "The start does not hang together. Not examined" in step 140.
One more reason that even chance, one act at a time, can not be the bare frame: Billy's "all of it", in "every run", shuts it out.

## What follows
- Given "only those two": "silence makes nothing", "things are made by two" and "separate worlds stay separate" are one demand seen from three sides. Without it the last does not give the first [`Audit42.apart_anyway`].
- The bare frame has one pair (step 60), so one world. The question is for larger starts.

By program: all 33,866 starts of two to six items with any net. The number of parts is never changed by what is made. If silent ones made too, 1,073 starts with two parts and 15 with three would each become one. [`worlds.py`; it counts things silent to all in the first number, not in the second.] `.obl`: `worlds.obl`, with the language's own `produce`.

## On step 204 and round 33
Step 204 does earn "two answers", in what hangs together. It is a trade. In place of D1's "exactly one bit" it puts in: four or more ways of being other are allowed, and none has a name. That asks for more, not less: stone, paper, scissors has two answers and does not meet it [`Audit42.ring_does_not`]. It buys "what a is to b, b is to a" with it. In what hangs together both leave the same worlds [`sum_fits_204`, with `OwnWays.own_ways`].
So round 33's line should read: "That it is two and not four is put in: by D1, or by step 204's 'four or more ways allowed, and none has a name'. The second also gives line 2."

## Limits
- "Tell" is by comparing. A trace that enters comparisons with the answer "silent" would show the other world. The chain enters none (O6.1 is open).
- A law that reads the whole record can leave one world alone because the other is larger (steps 93, 97). "Only those two" shuts that out.
- A thing that is silent to all is a part by itself, and nothing to everyone. Nobody can count such things.
- That a part does not show in another is in the chain (steps 56, 92, 204). New: the question, that to tell is to join, and what silence and the turn have to do with it.

## What I had wrong in the first version
- "Nothing tells one world from two": nothing inside does.
- I did not see the turn.
- "One demand": only with "only those two".
