# "Always": nothing left out in every single run

Date: Dec 30, 2026 (UTC). Draft, before audit 25. Nothing in the repository was changed.

**Given.** Asked whether "with probability 1" is enough or every single run must leave nothing out, Billy said "Every run" (framework session) and "Always, keep going" (Maldacena session), both Dec 30, as reported by them. A run is any endless path through what may happen, also one with chance 0.

## 1. A deadline [Lean: `deadline`, `deadline_enough`]
Let finitely many things be possible at each beat. Then **no run leaves anything out exactly when each ready comparison has a deadline: a number of beats, fixed by the record at that moment, within which it is done whatever happens.** (Kőnig's lemma.) This is so for every rule, with chance or without, alike or not, whatever it looks at.
So chance may decide *when*, up to the deadline. It never decides *whether*.

## 2. All alike [Lean: `never_full`]
If at each beat any m of the ready ones may be the ones that go, then a rule that never lets all of them go leaves something out in some run. So such a rule must be able to call a **full beat** (all that is ready goes).

**But full beats need not come in every run.** Three ways round "they must come again and again":
- *An alarm.* At each beat all but one go, any one may stay; if one has waited 3 beats, all go. No run leaves anything out. There are runs in which no full beat is ever called: the one passed over goes at the next beat.
- *Shuffled blocks, one act at a time.* Take all that is ready, shuffle it, do it one by one; then take what is ready by then, and so on. No run leaves anything out, and in general at no act does all that is ready go. (The new ones wait for the next block, so not all ready ones are alike.)
- *Draw the wait at once.* When a comparison gets ready, chance gives it a wait, any whole number. Every wait is finite, so no run leaves anything out, and no full beat is needed. Here endlessly many things are possible at one moment, so section 1 does not apply. The odds can be the very same as with a coin at each beat. So "every run" is about how chance is used, not about the odds.
Each of the three keeps or reads something beyond the two: how long one has waited, its block, its drawn wait.

## 3. Only the two [Lean: `none_may_wait`]
Say that whether a ready comparison may be passed over *now* depends on those two only, by what they mean, with no names. If any two others may ever be passed over, then all may, at every moment; and then some run never makes [x, y].
**So with "only those two" and "every run", nothing that is ready may ever be passed over: all of it goes at each beat, and nothing is left to chance.**
The same for a chance: if the chance to go now looks at the two only, it is one number c for all (step 146), and "every run" makes it 1.

## What this settles, and what it does not
- Settled, given those answers and that the rule is applied at moments: no chance in the basic rule, and rounds.
- Not settled: that there are moments (beats) at all. Said without moments, only this follows: everything is made. Then no order is said, and no question about things can tell.
- Weak spot: a wait drawn at once looks at the two only when it is drawn. It is excluded only because the drawn number must be kept, and it is not part of what the two mean (decision 4).
