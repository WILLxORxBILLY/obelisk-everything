# "Which or how many?": what broke, and what it showed

Date: Dec 30, 2026 (UTC). Status: draft, before audit. Nothing in the repository was changed.

## What I had said (WHICH.before-break.md)
"Decision 4 forces *which*. *How many* is excluded. With decision 4 a finite mind with one mark always leaves something out, and that cannot be mended inside plain Obelisk."

## What broke
1. **"How many is excluded" does not follow.** The argument was: counts do not carry over, so they are no state (F22), so a selection may not read them. The last step is wrong. F22 asks that the *state* carries over. What a selection reads of it may be less than a state. F21 keeps the two apart: the view is one thing, the state is another.
2. **"Cannot be mended" is false.** See below.

## What stands
- Counts are no state by themselves (`Which.count_no_state`). Any reading that is a state and shows even "odd or even" knows every thing that was made, and how (`Which.odd_knows_all`). So a selection can read "how many" only if the state is the whole record.
- *Which* meanings are present is a state (`Which.which_is_state`), and it is the least view. Told only that, a finite mind with one mark leaves something out (`News.capped_misses`).

## What the break showed
**One comparison is enough: is x other to the whole?** "The whole" is everything present, taken together; its meaning is the sum of the meanings.
- The meaning of the whole changes exactly when something new is made. [Lean: `Whole.whole_changes_iff_new`]
- A mind with three states, one mark and one hand, told the meanings at hand and that one comparison, makes every allowed thing, each once, with plain moves. [Lean: `Whole.compare_with_the_whole`; separate program: all 92 things up to three deep within 2,000 ticks; told nothing, 16]
- `.obl`, 20 real cases: the comparison before and after an act says whether something new was made; which meanings are present does not. [`whole.obl`]
- Why: comparing adds up, so x with the whole is the odd-or-even of how many things are other to x. [Lean: `Whole.whole_is_parity`]

So a selection that is told meanings only can leave nothing out, if it may compare one thing with the whole.

## The answer now
- If nothing more is required: *which*, because it is the least. That is the algorithm's fifth step, and no more than that.
- If "leave nothing out" is required: add one comparison, x with the whole. I know of nothing less that does it; that nothing less can is not proved.
- Whether a selection may see the whole is a choice of view, and F21 puts the view in the formulation. Decision 4 does not forbid it: it is a meaning, and it is of the present.

## Limits
- **One act at a time.** Two new things of one meaning, made at once, cancel: [x, y] and [y, x] together leave the whole as it was. [Lean: `Cancel.two_at_once_cancel`] The machine asks its question about one act only, so this does not hurt it. (Raised by the framework session.)
- **In rounds the whole never changes.** If every two others that are present act at once, [u, v] and [v, u] are always made together, they mean the same, and they cancel. [script `round.py`: 2, 8, 80 and 4,992 new things in four rounds, and the whole is the same each time] So on a start without an end, where acts go by a beat (step 154 of the chain), the whole tells nothing if the beat is shared by all. But then nothing has to be steered either: a round leaves nothing out by itself (auditor of round 17: `all_at_once`). (Raised by the framework session.)
- The whole can come back to an earlier value later on. That does not matter: the mind compares it just before and just after one act, not with a value from long ago.
- One x and one y; each thing is there once (decision 2, step 85). If every repeat is added again, the whole changes at every act and tells nothing.
- The *record* knows whether a thing is already there. The mind does not read it; it only sees the whole change or not.
