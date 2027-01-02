# Do pasts fill space? It turns on decision 3's two readings

Lincoln session, round 59. Agent-written, Jan 2, 2027 (UTC). The question is the one Pusey left open after step 430: *in a start of places in three directions, how do the start things in a past that agrees grow with its size?* A full ball would go as the size cubed (nature's number); all that can be made gives 2.2 (Pusey, 430), a start of links 2.0 (426). Checked twice by a separate agent before publication. **Both passes broke my first answers** ([audit 1](audit/AUDIT-pasts.md), [audit 2](audit/AUDIT-pasts2.md)). The rule that fills with no names, "company" below, is the audit's find; I rechecked it with my own program.

**Read first:** [program](pasts.py) · [Lean](PastBounds.lean) (Mathlib) · [native file](native/Company.obl) · [logs](logs/) · [replay](#replay)

## The model
One line for each place of an L × L × L net with no edge, each place other to its 6 next places, meanings over GF(2). **A world that agrees** (steps 406, 410): each round every line meets at most one partner, meetings are mutual, and only two that are other may meet. If u meets v, u goes on as [u, v] and v as [v, u]; both mean t_u + t_v. So no thing ever has two next things. Measured for each line: the start things in its past (count), their root-mean-square distance from the past's own middle (size), D = log(count ratio) / log(size ratio) from round to round, and the part of a ball of that size that the past fills.

## The answer
1. **Whatever the rule, a past holds at most 2ⁿ start things after n rounds** [`PastBounds.count_le_pow`].
2. **The settled reading of decision 3 (P2, "only those two") leaves one rule, and it gives thin pasts.** By step 79, a law that names nothing and looks at the pair only says "never" or "when they are other" (`only_two_laws`). With partners by lot:
   - the count nearly doubles each round (1.95 to 1.97) and the size grows 1.35 to 1.40 times;
   - D is 1.84, 1.95, 1.82, 2.10 from the middle (16³ here); on 64³ the audit finds 1.85, 2.02, 2.13, 2.19, 2.22, which looks to settle near 2.25;
   - **the part of its ball that a past fills keeps falling:** 43, 29, 21, 14, 10 in 100 at rounds 3 to 7.
   This is Pusey's 2.2 for all that can be made, and no coincidence: it is the same joining, of two that have nearly nothing in common.
3. **The weaker reading ("no names, no positions") allows a rule that fills.** Each line meets the one that is other to the most of the same lines. That rule reads only the table of comparisons, so no turn of the start changes it and it names nothing. But it looks at the company.
   - **The part of its ball that a past fills stops falling and grows:** 44, 39, 37, 37, 38, 40, 41, 42 in 100 at rounds 4 to 11 (16³); on 20³, 45, 40, 38, 38, 39, 42, 45, 47, 50 at rounds 4 to 12. By lot on 20³ the same part falls: 44, 29, 21, 15, 11, 8.
   - D passes 3 (3.0 to 3.4 here; 3.86 on 32³ in the audit), since the ball gets denser as it grows.
   - Native: `Company.obl` (4 judgments) shows the rule is settled by the table of comparisons, and not by the pair alone.
4. **So whether pasts fill space turns on the two readings of decision 3, in the rules tried.** The settled reading gives pasts that fill ever less of their ball. The weaker reading allows a law that fills. *Not a decision of Billy's*, but worth his eye: nature's space is filled, and Billy's settled answer "Yes, only those two" gives, as far as these runs reach, pasts that are not.

## Controls
- **Meetings kept to next start things ("next")** fill: a past then stays in a box that grows by one step a round, so it holds at most (2n+1)³ start things [`reach_next`, `count_le_box`]. That rule names nothing (the audit: "next" between start things is "other"), but it reads how a line began, so it gives up decision 4's "what they mean only". The ball is built in.
- **Counting shared places of meanings ("overlap", and "half": meet only if half of the smaller meaning is shared)** fills, even pair by pair. But a turn of the start changes how many places two meanings share, so these rules read which meanings are places (step 414). Neither reading of decision 3 allows them.

## What this does not do
- It does not say that space fills, or which law holds. The sizes are small: up to 24³ here, 64³ in the audit (in C, by lot). D passes 3 in every filling rule: the part filled is the better measure, and it is still rising at the end of the runs.
- "By lot" is itself put in: it is the coin of round 57 and of the symmetry law, not a law of the register.
- The worlds keep one beat for all lines. Under step 410's own rule, one meeting at a time, lines do not keep step (the audit). Line by line, D is about the same before the net closes.
- The rules tried are few. Another rule, read off the table and looking at the pair only, is excluded by step 79. Other rules that look at the company were not tried.

## Replay
```sh
LEAN=/path/to/lean MATHLIB_LEAN_PATH=... OBL=/path/to/obelisk-lang bash new/agreeing-pasts/replay.sh
```
About four minutes on four cores; `FULL=1` adds the 20³ runs. Last run: [logs/run.log](logs/run.log). Lean: 3 results. Native: 4 judgments, each refused when turned over.
