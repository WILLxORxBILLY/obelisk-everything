# What the start alone fixes about before and after, and what must be supplied

Date: Dec 30, 2026 (UTC). Draft, before audit 26. Nothing in the repository was changed.

## 1. Before and after [Lean: `Time.before_iff`, `either_first`]
**Question.** Billy has said: everything that can be compared gets compared, in every run. He has not said in which order. What is then fixed about before and after?

**The six steps.**
1. *Admissible.* All runs that leave nothing out, one act at a time, each thing after its two makers.
2. *Kept.* What was made of what (decision 2).
3. *Collision.* Two such runs from one start can do [x, y] and [y, x] in either order. The things are the same.
4. *Required?* Only what all runs agree on is fixed by the start (step 90: no choice that nobody supplied).
5. *Least added distinction.* **a is before b exactly when a went into the making of b.** Nothing more: if neither went into the other, some run has a first and some run has b first.
6. *Repeat after composition.* The order of a thing's parts is inside the thing. Company changes nothing.

So "before" is not one more thing to supply. And "at the same time" is not a fact about two things: it is a way of slicing.

**Depth is the least slicing.** Of all clocks that put a thing after its makers, depth gives each thing the smallest number, and it is the only one in which nothing waits. [`depth_is_least`, `none_waits`] So if a rule of moments is wanted ("all that is ready goes"), the moment is the depth. This is step 172's rounds. Without such a rule only "went into the making of" is left.

*Correction.* I wrote that "after 3 beats" just means "everything up to 3 levels deep". That holds for rounds. Without rounds a thing 2 deep may come before another thing 1 deep.

## 2. What hangs together meets [Lean: `two_steps`, `they_meet`]
If two things hang together (a chain of others leads from one to the other), then they are other, or one thing is other to both. So **any two of them go into one later thing**, at most two acts on. The past branches; the future always joins. Parts that are silent to each other never meet, and between them no before or after is fixed at all.

## 3. What must be supplied [Lean: `what_gets_made`, `something_iff`]
- **What gets made needs two things only: the start, and Billy's "yes, all of it".** Then what is ever there is exactly what can be made of the start. "Only those two", "no names", "present state only" and "a step has happened" are not used. They bear on when, and on chance.
- **"A step has happened" (decision 1) follows.** With "all of it", something is made exactly when two start items are other. And F2 already says that, read just as it stands: "Witnessed positivity: ∃a,b: D(a,b) = 1. At least one distinction exists". The reading of F2 as *performed* (reading W) is no longer needed.
- So step 63's two supplied items, the start and decision 1, become: the start, and "all of it". Each is needed: without two others in the start nothing is made; without "all of it" nothing need be.

*The reading.* "Everything that can be compared" is read as: any two that are there and other. The register defines D for every two items (F2: `D : U × U → {0,1}`), so any two can be compared. If "can" meant "is allowed by the law", a law that allows nothing would meet his answer too, and decision 1 would still be needed.

## Checked a second way
All 90 orders of six made things: "always before" and "went into the making of" are the same pairs; for every other pair both orders happen. [`order.py`; `order.obl`, 4 judgments, a planted flip is refused]
