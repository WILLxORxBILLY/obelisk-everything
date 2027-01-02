# "Always": nothing left out in every single run

Date: Dec 30, 2026 (UTC). After audit 25 (`audit25/AUDIT25.md`). The earlier version is `EVERY.before-audit25.md`. Nothing in the repository was changed.

**Given.** Asked whether "with probability 1" is enough or every single run must leave nothing out, Billy said "Every run" (framework session) and "Always, keep going" (Maldacena session), both Dec 30, as reported by them. A run is any endless path through what may happen, also one with chance 0.

## 1. A deadline [Lean: `deadline`, `deadline_enough`]
Let finitely many things be possible at each beat. Then **no run leaves anything out exactly when each ready comparison has a deadline: a number of beats, fixed by the record at that moment, within which it is done whatever happens.** (Kőnig's lemma.) This is so for every rule, with chance or without, alike or not, whatever it looks at.
So chance may decide *when*, up to the deadline. It never decides *whether*.
"Record" here means everything the rule reads. With an endless start this need not hold, since endlessly many things may be possible at one beat.

## 2. All alike [Lean: `never_full`]
If at each beat any m of the ready ones may be the ones that go, a rule that never lets all of them go leaves something out in some run. So such a rule must be able to call a **full beat** (all that is ready goes). It must come in the run in which a comparison is passed over whenever it may be. It need not come in every run.
Three rules with chance that leave nothing out in any run:
- *An alarm.* At each beat all but one go, any one may stay; if one has waited 3 beats, all go. In some runs no full beat is ever called.
- *Shuffled blocks, one act at a time.* Take all that is ready, shuffle it, do it one by one; then what is ready by then, and so on.
- *Draw the wait at once.* When a comparison gets ready, chance gives it a wait, any whole number. This holds if the drawn number is part of what is there. Told by acts alone, "it still waits" may come next at every beat, and then there is a run in which it waits for ever. [`Audit25.drawn_wait`]
Each of the three keeps or reads something beyond what the two mean now: how long one has waited, its block, its drawn wait.

## 3. Only the two, and only now [Lean: `none_may_wait`; with every beat of the run a legal batch: `Audit25.none_may_wait'`]
**Ask anew at each beat whether a ready comparison may be passed over, and let the answer look only at what the two mean, with no names, and not at how long it has waited (that is past: decision 4, "Present state only"). Then with "every run" none may be passed over: all that is ready goes at each beat, and nothing is left to chance.**
It does not matter how the choices for different comparisons hang together.

**Without decision 4 it fails.** Let one number d say how long any two may wait. That looks at the two only and names nothing. Chance may choose when within it, and still every run makes everything: a thing n deep is there after (d + 1) n beats. [`Audit25.bounded_wait`] What excludes this rule is that a wait is past, and for chance also the Dec 30 answer on the odds. "Only those two" alone does not.

## What this settles, and what it does not
- Settled, given "only those two", "present state only", no names, "every run", and that the rule is asked anew at each moment: no chance in the basic rule, and rounds.
- Not settled: that there are moments (beats) at all. Said without moments, only this follows: everything is made. Then no order is said, and no question about things can tell.
