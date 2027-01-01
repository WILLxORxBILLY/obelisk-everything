# What can a thing be sure of? In step, an even share for nearly all. But no thing can find out if the acts go in step

> **Corrected on the same day, after a second audit.** This page first said that one line that no record can break (the weight on those who read) is traded for one that a record can ("in step"). That is true of a whole record. But no thing holds one. From inside, "in step" can never be found wrong, nor even made unlikely, and the weight on those who read can at least be made unlikely. So from inside nothing is won by the trade. See [From inside](#from-inside).

Lincoln session, round 54. Agent-written, Jan 1, 2027 (UTC). Billy: "keep going, rigorously, forcibly answer the next open question". Hard problem 3. The framework audit (section 15) lists as still supplied: who counts as a reader and how much each; what each reads; the clock; at which moments one looks; and two lines on rings. This round asks what of that follows once the one who reads is one of the things. Audited twice by a separate agent. The first audit, before this was published, broke the first headline. The second, after, broke the next one.

**Read first:** [plate](plates/sure.svg) · Lean: [Sure](Sure.lean), [SureOnce](SureOnce.lean), [AuditSure](AuditSure.lean), [Start](Start.lean), [Inside](Inside.lean), [AuditInside](AuditInside.lean); with Mathlib: [OnceRound](mathlib/OnceRound.lean) · audits [1](audit/AUDIT-sure.md), [2](audit/AUDIT-inside.md) · [native file](native/Sure.obl) · [replay](#replay)

## The question, made exact
*z is sure of an act* if in every world that keeps the laws, whenever z is there, that act has been done by then. So it does not matter when one looks. That is so by this definition. It is not found.

## Answer
| The acts go | z is sure of | Lean |
|---|---|---|
| by no rule (one way, lawful, all of it is made) | the acts that went into it, and no other | `Sure.sure_of_its_past` |
| by a clock f (depth is "in step") | all that is earlier by f, and its own making, and no other | `Sure.sure_by_a_clock`, `in_step_sure` |
| in step, each two compared once | that all less deep have met; in which order, for its own past only | `SureOnce.once_class`, `once_met`, `once_sure` |

**So what a thing can read is settled by the rule on the order.** With no rule it is its own past. With a clock it is the whole class. These are the two readers that the audit keeps apart.

## What it gives for the measure
**If the acts go in step, and the one who reads knows it, the share needs no weight on those who read.** Every thing of depth n is then sure of the same: all that is less deep. In a linked net the share in that goes to even (step 162). So it is within any bound of even for all things but finitely many, and not only on average over the things of one depth.

That is an "if". The one who reads can not have learned it from what it holds: see [From inside](#from-inside).

*What that costs, and what it takes:*
- "In step" gives up "only those two" and "what they mean only".
- **The reader knows the laws.** Nothing in a thing shows that the acts went in step [`Inside.both_ways`; native file]. This is a stronger premise than "it reads its own past", which takes no knowledge at all.
- **The start.** If it does not know which start items there are, it is sure of just the less deep things made of those that went into it [`AuditSure.sure_without_the_start`]. So endlessly many things stay out at every depth, such as x with what was made last. But a thing into which every start item that there is went does not have to know that [`AuditInside.all_there_went_in`]. For four in a row that is 83 in 100 of all things up to depth 4, 98.5 at 5, and 99.99 at 6 [program].
- That each thing read counts once.
- On one x and one y the share swings for ever.

## From inside
A thing holds its own past and nothing else. Say that a rule on the world is *found wrong from inside* if some thing that can be made is there in no world that keeps the rule.

- **"In step" is never found wrong from inside** [`Inside.in_step_never`], nor is going by any other clock [`no_clock_found_wrong`]. Where all of it is made every thing is there, whatever the order [`all_hides_it`]. In words: "in step" is broken by something that was *not yet* made, and no thing holds that. Two things that meet tell no more, for what they make is a thing.
- **Nor is it found right** [`Inside.both_ways`].
- **Nor made unlikely.** In the end the same things are there, whatever the order [`AuditInside.same_things_either_way`]. The weight on those who read can be made unlikely by what one thing holds ([round 52](../which-class/README.md)). So from inside the trade goes the wrong way.
- **"Each two once" can be found wrong from inside,** by a thing with twins behind it, and by no other [`Inside.once_found_wrong`, `such_a_thing`, `AuditInside.once_just_twins`]. Of the rules on this page it is the only one.
- The line does not run between order and what is made. "Each act uses what was made last" is a rule on the order, and a thing finds it wrong, for it leaves things out [`AuditInside.newest_found_wrong`]. "It stops" is on what is made, and no thing finds that wrong [`stopping_is_hidden`].

This answers the question that this page first left open: can a thing tell from its own past that the acts did not go in step? No.

## For the geometry it does not help
- **Who counts all it is sure of alike sees no bend.** In step, it is sure of both twins of all that is less deep [`Sure.a_clock_shows_twins`], so each ring comes as often plus as minus (Ellis, run 82).
- **But its own past still has one.** The same thing is sure of both twins on each link of a ring, and has one of each behind it [`AuditSure.one_thing_two_readings`]. So the clock and a bend do not exclude each other. That one's own past is picked out for the bend is then one more line.
- **Not every thing has a ring.** At every depth there is one with none: x with what was made last [`AuditSure.not_every_thing_has_a_ring`; step 322]. So "most things have one" needs a weight on things again.
- The rings counted here are rings of three things. They are not the rings round a link of Ellis's net.

## Each two once
"All of it" can be read as: each two get compared, once. Then, in step:
- every choice of who goes first gives a world, and every world is such a choice [`SureOnce.once_by_choice`, `AuditSure.a_world_is_a_choice`];
- how many things there are of each meaning and depth does not hang on the choice [`SureOnce.same_numbers`, `AuditSure.sure_of_the_numbers`]. So z is sure of the numbers, though not of which twins were made;
- **the shares go to even as well,** in every net that hangs together and is not one pair with copies [`OnceRound.once_even_out`, `once_shares`]. Step 162 was for both orders and starts in whole numbers. Once is the same run from half the start, so its proof is carried over to starts that are not whole;
- **all readers agree on the sign of every ring** [`AuditSure.one_bend_for_all`]. With both orders each has its own.
- *What is lost:* a thing with one link turned is never there [`AuditSure.no_turn_stays`]. So "each way once" no longer comes from "each thing once" (step 334), and is supplied again. And who goes first is supplied.

## The list for hard problem 3, as it stands
| | For the share | For the bend |
|---|---|---|
| Who counts, and how much | not needed, if the reader knows that the acts go in step (each thing read counts once) | each thing of one depth once |
| What is read | follows from the rule on the order, if the reader knows it; it can not have learned it from what it holds | its own past, picked out |
| The clock | "in step": a whole record can find it wrong, no thing can | depth, as a weight |
| The moment | none | none |
| The rings | | that a gap is such a count; unrelated; how rings of four and six weigh |

Not a decision of Billy's.

## What the audit changed
I had "measure and geometry both come out, without a weight on readers", by way of "each two once". The theorems hold. The sentence does not: not every thing has a ring, "once" brings "each way once" back, and "once" was not even needed for what I wanted it for. I also had "a clock and a bend exclude each other". They do not. And I had not said that the reader has to know the laws and the start.

The second audit looked at `Start.lean`, `OnceRound.lean` and the numbers of `shares.py`, which had been published without it, and at `Inside.lean`. All theorems and numbers hold. `Start.all_went_in` says less than this page wanted (it is on every start item that there could be); `AuditInside.all_there_went_in` is the right one. That the numbers `O` of `OnceRound.lean` are the numbers of things in the worlds of "each two once" is by hand, as in step 162.

**Old:** that a thing tells its own makings and no other act (round 46, `Happen.what_a_thing_tells`); that in step one deep act tells of all less deep (`a_deep_act_tells`); threads without rings (322). **New, as far as we found:** "and no more" for any clock; that each deep reader then has an even share; each two once, in step: what a thing knows, that the numbers do not hang on the choice, and that the shares go to even.

## Replay
```sh
framework-20261223/tools/setup.sh        # once: Lean 4.15.0, Mathlib and obelisk-lang, in a folder outside the repo
OBL=/path/to/obelisk-lang LEAN=/path/to/lean [MATHPROJ=/path/to/mathlib] bash new/sure-of/replay.sh
```
Under a minute, and half a minute more with Mathlib. Last run, with Mathlib: [logs/run.log](logs/run.log). Lean: 33 listed results in six files, and 4 with Mathlib. Native: 6 judgments on the 93 records of up to three acts. Programs: `replay.py` (what is sure, against all records of up to five acts), `shares.py`, `rings.py`.
