# Wait, pick one, or all: the logical end of the law question

Agent-written, Dec 28, 2026. Corrected after an audit (`audit15/AUDIT15.md`). Billy: "follow the math and logic and the theoretical primitives. take this all to its logical conclusion, forcibly".

**The question left.** When something picks what happens next, may it wait? The first version said that this question goes away. It does not: "none" is the wait, and whether "all" or "none" holds is free (`miss/MISSING.md`).

## Premises
1. **Decision 4:** "Selection reads the present state only". The present state is which meanings are present (`start/State.lean`, with the least view: meanings, not how many and not how made).
2. **Names do not matter** (F1; the weaker reading of decision 3).
3. **An act adds a thing and takes nothing away** (decision 2). A repeat adds nothing (`CHAIN.md` steps 85, 89).
4. A finite start.

## The three things that can happen next
**1. Wait. That is stopping.** [1] A wait changes nothing. So the next choice sees the same world and waits again. One wait is a wait for ever. There is no clock that could end it: that the next answer depends on the state alone is decision 4. [Lean: `wait_is_stop`] A silent turn is a wait too: it changes nothing (F18). [`final.obl`] (`produce` of a silent pair gives the empty profile. If that is kept as a thing, it is not a wait.) This holds if nothing else acts and nothing calls from outside.

**2. Pick one act at a time. That runs dry.** [1, 3, 4] After finitely many acts nothing new is ever made. It holds for every picker that reads the present state, with or without waiting, also if the choice among things of one meaning remembers everything. [Lean: `settles`] Why: the meanings come to rest, so the picker names the same two meanings for ever; what they make means neither of the two; so only finitely many pairs of things are left to use. From x and y: at most two new things. [Checked: all 21 pickers; 400 random starts, never more than 6]

**3. If names do not matter, one cannot be picked at all.** [1, 2] In a complete world, turn by the first of the two. The world is the same, and the picked pair (p, q) has become (p, q + p). The picker would have to give two answers. [Lean, any size: `no_nameless_pick`; `final.obl`] So a picker needs something more: a name, or counts, or history. D7 asks for "a fixed, specified tie-break".

**So in a complete world that hangs together, only two things are left: all other pairs act, or none does.** [`Bit.one_bit`]

**4. All. That never runs dry.** In every finite record with an other pair, some other pair has not been made yet. So every round makes something new, for ever. [Lean: `always_new`] From x and y: 2, 4, 12, 92 things. "All" means that none is left out. In which order they are done does not change what is made.

## The end of the line
| What happens next | What it needs | What it comes to |
|---|---|---|
| none (wait) | nothing | frozen for ever |
| one, picked by the present state | something that breaks the tie: a name, or counts, or history | nothing new after a while |
| all, none left out | an order that gives every pair its turn; no picker of the kind above does this | new things without end |

**Corrected.** The first version said that "all" needs nothing. That is wrong. Acts come one after another (F20), so "all" needs something that brings every pair to its turn, and 2 shows that the present state cannot do that. D6, line 27, says it: "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone."
Also, "never runs dry" counts things by how they were made. By the present state, "all" and "none" look the same at every moment from x, y. [Auditor's Lean: `alike_from_the_start`]
**All or none** cannot be decided from these premises. "All" reads only the pair, "none" also asks whether the sum is there. That is a reason to choose "all", not a proof.

## Stronger: a memory of finitely many lasting facts also runs dry
Let the picker read any finite list of yes/no facts that stay true once they are true: "something means w", "at least k things mean w", "this thing has been made". Then only finitely many new things are made. [Lean: `Rest.lean`, `finite_memory_runs_dry`; more generally, whenever what the picker reads comes to rest: `runs_dry`]
**So what goes on for ever needs something that does not come to rest.** Little is enough: a beat of three (x with y, y with x + y, x + y with x), and the newest thing of each meaning, makes something new at every act. [Checked: `beat.py`, 300 acts] Decision 4 leaves no such beat in the bare frame.
**Not resting is not enough by itself.** The same beat with the *oldest* thing of each meaning makes 3 new things in 300 acts. [Checked: `two.py`; auditor's Lean: `settles_with_fixed_items`]
**Nothing left out** asks for more than something new for ever: the beat never makes [y, x]. Two ways that leave nothing out: "the oldest pair not made yet" (`fair.py`), and a plain counter that names two places in the list by a fixed table and never looks at what was made (`two.py`: nothing two deep is missing after 400 turns). What is needed at least is not proved.

## What this corrects
In `start/START.md` "go" could come from D7's total selection. That gives "some act is always permitted". It does **not** give endless new things: with decision 4 a selection runs dry (2). D7 lets a selection read the whole record. One that reads how things were made can do each pair once and never runs dry (`OBL-TIEBREAK.md`, ONCE). Decision 4 as recorded puts that in a formulation.

**For a formulation (my reading):** something that acts one step at a time and goes on making new things must read more than the present state: what it has already made, or how many things there are and which is newest.

**Ways out of "runs dry"** [Checked: `end/escape.py`]
- **Seeing how many.** A picker that sees the number of things, and uses the newest of each meaning, makes something new at every act. Counting alone is not enough: "the rarest pair first" makes 1 new thing in 200 acts.
- **Seeing how things were made.** "The oldest pair not made yet" makes something new at every act. Decision 4 as recorded puts this in a formulation.
- **All, none left out.** F20's trace has one act after another. So this needs an order in which every pair gets its turn. In any such order the same things are made. `.obl`'s own order is not of this kind (`OBL-TIEBREAK.md`).

**So step 54 splits.** The law permits an endless chain of new things [`always_new`]. A selection that reads the present state only performs finitely many of them. From x and y it can finish everything one deep (2 new things), and not everything two deep (10).

**Limits.** Premise 1 uses the least view; a picker that sees how many is not covered by 2. In a world that is not complete, a nameless picker can exist. 3 is about complete worlds.

**Known before:** no rule that respects the comparison can choose one enabled actor (steps 46, 48); "Under REPEAT the frame repeats one act for ever and makes at most one new meaning" (`OBL-TIEBREAK.md`, for .obl's tie-break). Not found: 2 for every picker, and 1.
