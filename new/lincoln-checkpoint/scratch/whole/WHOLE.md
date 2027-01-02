# A blind selector leaves nothing out, if it never stops hearing one yes or no

Date: Dec 30, 2026 (UTC). After audit 19 (`audit19/AUDIT19.md`). Earlier versions: `WHOLE.before-audit19.md`, `WHICH.before-break.md`. Nothing in the repository was changed.

## The setting
One x and one y. Every two others may act ("only those two"). Each thing is there once. One finite mind, bound by a rule, steers one mark and one hand, and acts go one at a time. **The whole** is everything present, taken together; its meaning is the sum of the meanings.

## Result
**Told one yes or no, "is x other to the whole?", and nothing at all about the things in front of it, a mind with three states leaves nothing out.** Each thing is made once, and nothing else is made. [Lean, auditor: `Audit19.blind`]
- **It may be told as rarely as you like, if the telling never ends.** Exactly then: told only finitely often, every finite mind leaves something out. [`blind_and_rare`, `exactly_when`]
- y works in place of x. So does "is anything other to the whole?", which names nothing. [`no_name_needed`]
- With any number of pairs silent to each other, one comparison is still enough. [`many_pairs_one_comparison`]
- Nothing that says strictly less than a yes or no will do. [`nothing_less`] There is no least one: what the x answer and the y answer share is nothing. [`no_least`]
- News that a finite mind could foretell, such as a beat (yes, no, yes, no, ...), never helps, though it never rests. [`foretold_misses`, `beat_misses`]

**How.** The mind lets x and y both act on the thing at the mark; the law stops the one that may not. If the answer has changed since, that thing was never in the hand: take it, and start again from the front. If not, let the hand act with it, and go on.

**Checked a second time** with my own program: told at every 10th tick, or only at ticks 0, 1, 4, 9, 16, ..., it makes all 92 things up to three deep. Told 50 times and then never again, it makes 24.

## What it does not do
- **Acts one at a time.** Two new things of one meaning made at once cancel (`Cancel.two_at_once_cancel`). In rounds the whole never changes. But then nothing has to be steered.
- The answer does not show *every* new thing: y with [x, y] makes a new thing, and x with the whole stays the same (`can_miss_news`). It shows "new, and other to x". The acts by which the mind asks always make such a thing. The *full* meaning of the whole does change at every new thing (`whole_changes_iff_new`); that is two comparisons.

## Is "the whole" part of Obelisk?
- The register has the sum over a *given* set, and the comparison with it (F4, F8). No order is needed.
- It has no word for "everything present now" (D3: "no names, literals, constants or binders"). That the set is "everything present now" must be supplied by a view (F21).
- The whole is not a thing that is present; it can mean nothing at all (0). It is read, not performed.
- It is not free: a *state* that shows "x with the whole" must know every thing that is other to x, and how it was made (`xw_state_knows`). The mind does not read that; the record keeps it.

## "Which or how many?"
**Decision 4 picks no answer.** My "which, because it is the least" was too strong as well:
- Showing nothing is less than "which", and is a state too (`nothing_is_state`). "Which" is the least only if one asks to be told which meanings are present.
- For leaving nothing out, "which" is neither enough nor needed. The blind mind is never told it.
- Billy's words, "Present state only", do not forbid reading the whole. The recording session's gloss, "not derivations", may.
- Billy's answer of Dec 30 (reported by the Maldacena session, step 146) points the other way: "If chance picks what's compared next, should only the two things themselves affect the odds?" "Yes, only those two". That is about chance, so it does not settle this. But a selection that looks at the whole looks at more than those two.

## Open
- An exact list of all yes-or-no signals that are enough. There is a needed condition and a sufficient one, and they do not meet.
- Pairs that hang together: by program (150 random frames) and on paper, not in Lean.
