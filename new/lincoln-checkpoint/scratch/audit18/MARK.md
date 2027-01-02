# To leave nothing out, something must go back to the beginning, or be done again

Date: Dec 29, 2026. Corrected after audit 17 (`audit17/AUDIT17.md`). The draft before the audit is `MARK.before-audit17.md`. Nothing in the repository was changed.

## The question
The law is settled: every two others may act (P2, "only those two", Dec 29). What is the least that does *all* of it, from one x and one y, if only a fixed number of things can be pointed at at once?

## Words
- **List:** what was made, in order. It can hold **things** (a thing made again is not added; decision 2, steps 85 and 90) or **events** (every act is added again; F20's trace).
- **Mark:** a place in the list. **Hand:** holds one thing. **Mind:** what steers.

## Results
| The list holds | What there is | Leaves nothing out? | Lean |
|---|---|---|---|
| either | any fixed number of hands or roles, no mark | **no** | `Past.roles_miss` |
| things | any fixed number of marks that only go forward, any fixed number of hands | **no** | `GoBack.list_once_misses` |
| things | one mark that may go back to the front, one hand, one question: "is the thing at the mark the thing in my hand?" | **yes**, each thing once | `GoBack.hand_and_back` |
| things | two marks, one of which goes back, no hand, one question: "same place?" | **yes**, each thing once | `Past.two_marks`, `GoBack.marks_once` |
| events | one mark that only goes forward, one hand, x and y always at hand, a finite mind told only the meaning at the mark | **yes**, with endless repeats | `One.one_mark` |
| either | one mark, no hand (a thing just made cannot be used at once) | **no** | `One.no_hand_misses` |

Every "no" holds whatever steers it.

**1. On a list of things, something must go back to the beginning,** again and again. No number of marks and hands replaces that. One mark that goes back, one hand and one yes-or-no are enough. The mind needs two states and reads no meaning.

**2. On a list of events, nothing has to go back,** but then things are made again and again. The machine writes its own building plans into the list, with throw-away things, and reads them when they come round. The same rules on a list of things fail with any mind (`One.things_view_misses`).

So: go back, or do it again.

## What this means for Obelisk [my reading]
- By steps 85 and 90 the start fixes things, not events. Read that way, result 1 is the one that counts.
- "Go back" is about the steering, not the law. The law allows all of it at every moment. If every two others that are present act at once, no mark, hand or mind is needed (auditor: `all_at_once`). A round like that is not in the register either (step 90).
- Marks, hands and minds are not in the present state (decision 4). All of this is a formulation. "The same thing?" is supplied too: comparisons cannot tell two things of one meaning apart. In result 2, names for x and y are supplied (decision 3).

## What was wrong in the draft
- The "yes" for one forward mark did not say that the list must hold events. On a list of things it is a "no".
- It did not say that x and y are at hand for free. Without that, two hands and a forward mark fail (auditor: `two_hands_no_free_start`).
- "One mark and one hand are the least" was too strong: two marks without a hand also work.
- It cited `Past.no_bound` for "the mark falls ever further behind". That theorem does not say it. The claim is true (auditor: `mark_falls_behind`).
- "913 things" were 913 entries, 6 different things.

## Checks
Lean 4.15.0 core, no `sorry`, standard axioms. Build order: Finite, Past, GoBack, One (`send/`). The auditor's program in C, written from the Lean text, makes all 92 allowed things of depth 0 to 3 from the true start; the last comes at tick 12,261,003. I reran it with the same counts (2, 2, 8, 80).

## What is not new
A finite mind with a waiting line can compute anything (Post 1943; Minsky 1961; Cocke and Minsky 1964), and trees can be read level by level off a queue (Feller and Ercegovac 1981; Preiss and Hamacher 1985). The auditor checked titles and years, not the papers. So result 2 is an adaptation. For result 1's "no" neither of us knows a source; neither searched deeply.

## Open
- Whether meanings alone are enough in place of "the same thing?" (row 3).
- Whether two forward marks without a hand are enough on a list of events.
