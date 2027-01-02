# What can a thing be sure of? For an even share no weight on observers is needed, if the acts go in step

Lincoln session, round 54. Agent-written, Jan 1, 2027 (UTC). Billy: "keep going, rigorously, forcibly answer the next open question". Hard problem 3. The framework audit (section 15) lists as still supplied: who counts as a reader and how much each; what each reads; the clock; at which moments one looks; and two lines on rings. This round asks what of that follows once the one who reads is one of the things. The main claims were audited by a separate agent before this was published. It broke the first headline.

**Read first:** [plate](plates/sure.svg) · Lean: [Sure](Sure.lean), [SureOnce](SureOnce.lean), [AuditSure](AuditSure.lean), [Start](Start.lean); with Mathlib: [OnceRound](mathlib/OnceRound.lean) · [audit](audit/AUDIT-sure.md) · [native file](native/Sure.obl) · [replay](#replay)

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
**In step, the share needs no weight on those who read.** Every thing of depth n is sure of the same: all that is less deep. In a linked net the share in that goes to even (step 162). So it is within any bound of even for all things but finitely many, and not only on average over the things of one depth.

So one line that no record can break ("how much each reader counts") is traded for one that a record can: "in step".

*What that costs, and what it takes:*
- "In step" gives up "only those two" and "what they mean only".
- **The reader knows the laws.** Nothing in a thing shows that the acts went in step [native file]. This is a stronger premise than "it reads its own past", which takes no knowledge at all.
- **The start.** If it does not know which start items there are, it is sure of just the less deep things made of those that went into it [`AuditSure.sure_without_the_start`]. But a thing into which every start item went does not have to know that [`Start.all_went_in`]. For four in a row that is 83 in 100 of all things up to depth 4, 98.5 at 5, and 99.99 at 6 [program].
- That each thing read counts once.
- On one x and one y the share swings for ever.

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
| Who counts, and how much | **not needed in step** (each thing read counts once) | each thing of one depth once |
| What is read | follows from the rule on the order, if the reader knows the laws | its own past, picked out |
| The clock | "in step": can be found wrong | depth, as a weight |
| The moment | none | none |
| The rings | | that a gap is such a count; unrelated; how rings of four and six weigh |

Not a decision of Billy's.

## What the audit changed
I had "measure and geometry both come out, without a weight on readers", by way of "each two once". The theorems hold. The sentence does not: not every thing has a ring, "once" brings "each way once" back, and "once" was not even needed for what I wanted it for. I also had "a clock and a bend exclude each other". They do not. And I had not said that the reader has to know the laws and the start.

Not seen by the separate agent: `Start.lean`, `OnceRound.lean`, and the numbers in `shares.py`.

**Old:** that a thing tells its own makings and no other act (round 46, `Happen.what_a_thing_tells`); that in step one deep act tells of all less deep (`a_deep_act_tells`); threads without rings (322). **New, as far as we found:** "and no more" for any clock; that each deep reader then has an even share; each two once, in step: what a thing knows, that the numbers do not hang on the choice, and that the shares go to even.

## Replay
```sh
framework-20261223/tools/setup.sh        # once: Lean 4.15.0, Mathlib and obelisk-lang, in a folder outside the repo
OBL=/path/to/obelisk-lang LEAN=/path/to/lean [MATHPROJ=/path/to/mathlib] bash new/sure-of/replay.sh
```
Under a minute, and half a minute more with Mathlib. Last run, with Mathlib: [logs/run.log](logs/run.log). Lean: 21 listed results in four files, and 4 with Mathlib. Native: 6 judgments on the 93 records of up to three acts. Programs: `replay.py` (what is sure, against all records of up to five acts), `shares.py`, `rings.py`.
