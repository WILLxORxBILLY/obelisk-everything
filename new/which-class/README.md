# Can "experience counts by depth" be found wrong? Not by a record of acts

Lincoln session, round 52. Agent-written, Jan 1, 2027 (UTC). Asked by the framework session after [step 318](../../framework-20261223/CHAIN.md): is "count by depth" one more promise of the kind of "all of it", or can a record refute it? Hard problem 3, the measure. Audited by a separate agent before it was published.

**Read first:** [plate](plates/two-orders.svg) · Lean: [Clock](Clock.lean), [AuditClock](AuditClock.lean) · [audit](audit/AUDIT-clock.md) · [native file](native/Size.obl) · [replay](#replay)

## Answer
1. **No record of acts refutes it, and it is not of the kind of "all of it".** "All of it" is about what happens: the whole run would settle it, though no record does. "Counts by depth" is a weight on those who read. The whole run does not settle that either.
2. **But one who reads how it was made can find it unlikely, as unlikely as one likes.** A thing holds its own depth and size. Ask it: is one of your two makers a start item? One x and one y, each thing counted once [program]:

| Counted | Yes |
|---|---|
| by depth, up to 5 | one in 1,361 |
| by depth, up to 6 | one in 3 million |
| by depth, up to 7 | one in 42 million million |
| by size, up to 60 or 61 | 62 or 48 in 100 |

   That is how a weight is tested: never refuted, but made unlikely. It takes that the one who reads is any of them, by that weight, and that is supplied.
3. **The two open questions, which class and which order, do not become one.** I thought so, and the audit broke it. A rule on the order settles the count at the ends of its classes, and not between. So at which moments one looks is left.

Not a decision of Billy's.

## Any clock gives a rule that can be found wrong
A *clock* is a count that puts each thing after its makers (step 176). Depth is one. Size, how many start items went in, is another. The level of step 302 is a third [`AuditClock.shape_is_a_clock`]. The counts of step 322 put things after their makers as well, such as the number of acts that went into a thing. (The Lean here is for counts in whole numbers.) Say that the acts *go by* a clock if nothing later by it is made while something earlier is left. Then, for every clock and every finite start on any net:
- it can be found wrong [`by_testable`];
- there is a world that keeps it [`by_world`];
- with "it goes on" it gives all of it [`by_is_all`];
- for every n, some record holds just the things up to n by that clock [`class_is_order`].

By depth it is "in step" [`by_depth_is_in_step`]. By size it is "the smallest first". **The price is that of "in step" for each:** an act waits for acts of others, so "only those two" goes; and no clock hangs on meanings alone [`AuditClock.no_clock_from_meaning`], so "what they mean only" goes too.

**So say that what counts is all that is there, each thing once.** That is supplied, and it answers "which class". Then the order settles the count at the ends of the classes.

## A rule that can be found wrong is not enough for an even share
| At the ends of the classes | |
|---|---|
| By depth, "in step" | goes to even where the net is linked (step 162) |
| By size, "the smallest first" | swings for ever |

*By size, proved for every net* where each start item is other to some start item: the last size is at least half of all there is. So the share of things of even size moves by a quarter or more at each step, for ever [`AuditClock.by_size_swings`]. Where the meaning tells if the size is odd or even, the share of the meanings swings too: so for one x and one y [`bare_size_tells`; native file], and for start items that are independent (step 318). For other starts it can settle, and at an uneven value.

## Why the two questions stay two
- One run goes by more than one clock. Every run in step goes by depth, and also by when each thing came, and these have other classes [`AuditClock.one_run_two_clocks`].
- The shares differ too. Four start items in a row, in step, and in each round first all acts that make the first of them: at the ends of rounds its share goes to 1/10. Inside a round it is above 0.99 [the auditor's program].
- To be free of the moment one must ask for an even share at every moment. Then the order has to be finer than depth. That is step 302.

## What one thing has behind it
This is the other meaning of "the class" (step 318). It is never all things up to some depth or size: for [u, v] has [u, v] behind it, and not its twin [v, u], which is as deep and as large [`AuditClock.no_past_is_a_class`].

## Does one of Billy's hypotheses pick the clock?
Only with one more line. Names and shared turns change neither depth nor size. With one beat for all and nothing waiting it is depth (step 176), and the beat is supplied. "No names" shuts out one clock, "when each thing came", where the start has a renaming (step 314). The level of step 302 names nothing either.

## Still supplied for the measure
Who counts as a reader, and how much each; what it reads, all that is there or its own past; the clock; and at which moments one looks.

## What the audit changed
I had "which class and which order are one question" as the headline. The theorem under it holds, the headline does not. I also had "no record bears on it": but the one who reads how it was made has something to say. And "by size it swings" was only computed; the proof for every such net is the auditor's.

**Old:** clocks, depth as the least one, and that the shares hang on what one counts by (step 176, `checks/TwoCountsScan.py`, step 318); rules from a number that the makers give (steps 302, 314). **New, as far as we found:** that every clock gives such a rule, with a world and its classes; that going by size swings for ever, for every such net; that no thing's past is such a class; the test by one's own makers.

## Replay
```sh
framework-20261223/tools/setup.sh        # once: Lean 4.15.0 and obelisk-lang, in a folder outside the repo
OBL=/path/to/obelisk-lang LEAN=/path/to/lean bash new/which-class/replay.sh
```
Under half a minute. Last run: [logs/run.log](logs/run.log). Lean: 18 listed results in two files. Native: 8 judgments on the 92 things up to three deep. Numbers marked "the auditor's program": [clock48.py](audit/clock48.py).
