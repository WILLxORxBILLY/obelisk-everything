# Links or places? What the core can see of the start

Lincoln session, round 58. Agent-written, Jan 2, 2027 (UTC). The question is Ellis's open fork in run 89 ([closure/four/README.md](../../framework-20261223/closure/four/README.md), last section): *is the start made of links or of places, and does anything in the core pick one?* Checked by a separate agent before publication ([audit](audit/AUDIT-fork.md)). **The audit broke my first answer** (the claw). The decisive pattern below, E6, is the audit's find; I rechecked it with my own program and Lean.

**Read first:** [Lean](Fork.lean) (core) · [program](fork.py) · [native file](native/Fork.obl) · [replay](#replay)

## The answer
**Nothing in the core picks the start.** Any pattern of "other" and "silent" among start things is a start. **But what is made tells the two apart.**
- **From a start of links only ways between two points are ever made.** A thing that means the ends a, b, joined with one that means b, c, means a, c [`ways_stay_ways`]. An act joins two that are other, and two pairs of ends are other just when they share one end. So by induction every made thing means two ends. (This is Ellis's "a thing means its two ends", run 85.)
- **The square net of places has the six-thing pattern E6 at every place** [`e6_at_every_place`; `fork.py`, item 3]: x with its neighbours y, z, w; y and z each with the place one step further out, y' and z'; all other nine pairs silent.
- **No start of links has E6, even if several links run between the same two points** (`fork.py`, item 1: a search over every way to give six links their ends). Any six links have at most twelve ends, so the search is complete.
- **By step 116 (Brown and Humphries), a start whose tree contains E6 makes every charged meaning that is not silent.** Without E6 it turns into a row with copies. So the difference cannot be hidden by choosing another start of the same kind. With six start things: **36 meanings from E6, against 21 from a row of six links** (the 21 ways between 7 points; `fork.py`, item 2). These are the numbers of positive roots of E6 and A6.
- **Silence shows as an act that is there** [`silence_shows`]. Comparing adds up, so when x is other to y and w, [[x, y], w] can be made just when y and w are silent. So the fifteen comparisons among six start things are read off acts that are there.

## What did not work: the claw
A claw is one start thing other to three that are silent to each other. A start of links with no two links on the same two ends never has one [`links_have_no_claw`] (old: Beineke 1970), and the square net has one at every place [`grid_has_a_claw`]. **But it does not decide the fork.**
- Three links between the same two points are silent to each other. So a start of links with repeated ends has claws (`fork.py`, item 1).
- Putting [y, x] in the start in place of y turns a claw start into a start that links do have, with the same 12 meanings (chain step 110: only the kind of the start is supplied).
The claw theorems stay in the Lean as true statements with their condition.

## What sort of line this is ([round 55](../caught-out/README.md))
- **"The start is of links"** can be found wrong: by E6 among six start things, read off acts. No finite past can show it right.
- **"The start is of places on the square net"** is shown by E6 anywhere. On Ellis's cut nets (runs 75 to 82), E6 is at the even places only; the odd ones have six neighbours and no claw (the audit).
- So the fork is supplied, and testable where acts reach. It is not of the sort that no thing can ever check.

## What this does not do
It does not say which start holds, and it does not touch Ellis's counts or the four directions. Run 89 already says that the core can see the difference ("the neighbours of a place are silent to each other"). What is added: the exact pattern (E6, not the claw), that no start of links has it, and that it shows in what is made (step 116).

## Replay
```sh
LEAN=/path/to/lean OBL=/path/to/obelisk-lang bash new/start-fork/replay.sh
```
A few seconds. Last run: [logs/run.log](logs/run.log). Lean: 7 listed results. Native: 4 judgments, each refused when turned over. Program: `fork.py`.
