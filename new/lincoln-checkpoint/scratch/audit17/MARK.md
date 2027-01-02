# One mark is enough, if things may be made again

Date: Dec 29, 2026. Status: draft, before audit. Nothing in the repository was changed.
The question was: to make everything the law allows, are fewer than two marks enough?

## Words
- **List:** everything made, in the order it was made. A thing made again is in the list again (step 85: a repeat is a new event, not a new item).
- **Mark:** a place in the list. **Hand:** holds one thing.
- **Mind:** has a finite number of states. Here it is told one thing only: the *meaning* of the thing at the mark. The law, not the mind, decides whether two things act.
- **Allowed:** made of two others at every step, from one x and one y (P2, "only those two", Dec 29).

## Results
| What there is | Leaves nothing out? | Where |
|---|---|---|
| any fixed number of hands or roles, no mark | no | `Past.roles_miss` |
| one mark, no hand | no: `[[x,y],[x,[x,y]]]` is never made | `One.no_hand_misses` |
| **one mark that only goes forward, one hand, finite mind** | **yes** | `One.one_mark` |
| one mark that only goes forward, any number of hands, **nothing made twice** | **no** | `One.once_each_misses` |
| two marks (one starts again from the front), nothing made twice | yes | `Past.two_marks`, `One.kept_once` |

The three "no" rows hold whatever steers it. So:
1. **One mark and one hand are the least,** and they are enough.
2. **The price is repeats.** With one mark that never goes back, things must be made again. To make each thing once, something must go back.

## How the machine works
The list is a waiting line. The machine keeps a counter in it, written with throw-away things, and copies it on each pass. Each counter value is read as a building plan (a tree); each pass does the lowest row of the tree. When the plan is done, the counter goes up by one. Every plan comes up, and every allowed thing has a plan.

It is very slow: a thing of depth d has a plan of 2^(d+1) − 1 digits, and all shorter plans come first.

## Limits
- A mark is not in the present state (decision 4), so this is a formulation, not the bare register. The hand and the mind's state are added too.
- "One mark going forward" is not "no reach": the mark falls further and further behind the end of the list. `Past.no_bound` says it must.
- That a finite mind with a waiting line can compute anything is known (Post; queue machines). New here, as far as I know: that it works when the only marks it can write are Obelisk's own things, told apart by meaning alone; and the rows "nothing made twice".

## Checks
Lean 4.15.0 core, no `sorry`, standard axioms; build order Finite, Past, One. `one.py` is a separate program for the same machine: after 900 ticks its list is the same as Lean's (913 things). In 60,000 ticks it made all 10 allowed things of depth 1 and 2 with up to 4 parts, and the law never had to stop an act.
