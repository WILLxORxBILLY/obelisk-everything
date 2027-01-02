# Looking at one thing at a time never does everything

Date: Dec 29, 2026. Status: draft, before audit. Nothing in the repository was changed.

## The question
On a list of things (each thing once), one mark that goes back, one hand and the question "is the thing at the mark the thing in my hand?" leave nothing out (`GoBack.hand_and_back`). Decision 4 lets a selection read meanings, not derivations. Are meanings enough in place of that question?

## Results
The setting: from one x and one y; every two others may act; each thing is on the list once; any fixed number of hands.

**1. No.** A finite mind that is told *all* the meanings at hand (at the mark, and in all its hands), with a mark it may send anywhere by any rule of the mark's own place, always leaves something out. [Lean: `Apart.meanings_miss`]

**2. The reason is not that meanings say too little.** Let any fixed number of marks each be steered by its own finite mind. Each mind sees its own place and the *whole* thing there, not only its meaning. It may send its mark anywhere, by any rule, and may rest as long as you like. Let the hands and the acts be steered by anything at all. Something is still left out. [Lean: `Apart.apart_misses`]

**Why.** A place never changes its thing. So the route of such a mark is fixed from the start. Either it comes back to a state and place it had before, and then goes round for ever among finitely many places; or it never does, and then it leaves every place behind for good. [Lean: `Apart.alone`] In both cases most things are lost to it. [Lean: `Apart.left_behind_misses`]

**3. So what is needed is to look at two at once.** Each of these is enough:
| What is compared | Leaves nothing out | Lean |
|---|---|---|
| two marks: "same place?" | yes | `Past.two_marks` |
| the mark and the hand: "same thing?" | yes | `GoBack.hand_and_back` |
| the mark and the end of the list: "does the list end here?" | yes, with four states and two fixed rules that read a place number | `Apart.told_the_end` |

In each, one yes-or-no relates two places or things that both go on without a bound.

## What it means for Obelisk [my reading]
- Decision 4, taken as "the selection is told meanings only" and with a finite memory, does not leave nothing out on a list of things. To do that, a selection has to tell apart two things of one meaning, by place or by sameness.
- This is about steering. The law allows all of it, and reads two at once already ("only those two").
- Marks, hands and minds are a formulation (decision 4).

## Limits
- "Finite mind" is needed: with an unlimited memory one mark is enough (framework session, `OneMark.one_mark`).
- "Each thing once" is needed: on a list of events a mind that reads meanings only is enough (`One.one_mark`).
- "Not told where the list ends" is needed: row 3 of the table. There the two rules may be any rules of a place number; whether plain moves (on by one, back to the front) are enough with the end told is open.

## Checks
Lean 4.15.0 core, no `sorry`, standard axioms. Build order: Finite, Past, GoBack, Apart. Section 1 is the auditor's earlier proof with one change.
