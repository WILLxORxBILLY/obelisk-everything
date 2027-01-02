# Step 176 attacked: when are two things compared?

Date: Dec 30, 2026 (UTC). Draft, before audit 27. Nothing in the repository was changed. Step 176 is the Maldacena session's, after Billy's "figure it out by following pure math and logic" (Dec 30, as reported).

## What stands
**As soon as both are there. Nothing that is ready waits, and chance has no part.** A wait would need a reason, and the premises leave none: not what the two mean (no names), not how they were made or how long they waited (present state only), not what else is there, nor a coin or a clock (only those two).

## Three notes [Lean: `Now176.lean`]
1. **"Looks at nothing but the two" is a little too strong.** Taken at its word at each moment, it does not look at whether the two have been compared either. Then they go again at every beat, for ever [`again_at_every_beat`]. That is not "each comparison is done once". *Repair:* ask it of ready comparisons only (both there, other, not compared yet). Then all that is ready goes now, whatever else is so [`ready_now`]. Which things are made is the same either way (step 89: a repeat is no new thing).
2. **"Rounds, beat by beat" needs one moment that all share. That is put in by the form of the run** (a list of records, one for each beat), not by the premises. The things do not hold it: rounds put [x, y] before [x, [y, x]], neither went into the other, and some run that leaves nothing out does them the other way round [`rounds_say_more`]. So by the second road's own test ("which came first is then not in the things; it would be one more thing to supply"), "less deep comes first" is one more thing too.
3. **The least clock is not the least order.** Depth is the least *clock* that puts a thing after its makers. But a clock compares any two things. The least *order* that does so is "went into the making of" itself: every other one holds it [`least_order`]. And depth is not the only clock that is read off the things and names nothing: size is one too, and the two put some things the other way round [`two_clocks`]. What singles out depth is that nothing waits on it.

## By the algorithm
1. *Admissible.* (A) One moment for all: at each, all that is ready goes. (B) No shared moment: each comparison goes as soon as its two are there.
2. *Kept.* What was made of what; that nothing waits.
3. *Collision.* (A) says [x, y] is before [x, [y, x]]. (B) says nothing about it. The things are the same.
4. *Required?* No question about the things asks for it (`Order.before_iff`).
5. *Least added distinction.* None: **(B). Each thing comes right after the later of its two makers, and between two things of which neither went into the other there is no before or after.**
6. *Repeat after composition.* Two parts that are silent to each other share no moment at all, and need none.

**Depth is then a count, not a time:** how many steps of making lie under a thing. What is said "after n rounds" (steps 58, 148, 162) stands when said of the things at most n deep.
**If a formulation wants one moment for all** (for example to ask how many there are of each kind *now*), it supplies it (F12, F21). With nothing waiting it can only be the depth (`Time.none_waits`, `Now.when_is_depth`).
