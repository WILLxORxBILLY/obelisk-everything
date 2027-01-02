# How much must be held, and how far back must an act reach?

Date: Dec 29, 2026. Corrected after audit 16 (`audit16/AUDIT16.md`). The draft before the audit is `HAND.before-audit16.md`. Nothing in the repository was changed.

## The question
The law is settled. The framework branch records, as reported by the Maldacena session, that Billy answered on Dec 29 "Yes, only those two": whether two things are compared depends on those two only (decision 3, steps 79 and 97). So every two others *may* act. The open part is what it takes to *do* it all. Everything below is about that. "Allowed" means: made of others at every step, from one x and one y.

## Main result: nothing left out needs a past without a bound
**1. No fixed number of held things is enough.** For every k there is an allowed thing that is never made while holding at most k things. Nothing about the steering helps: any memory, any order, dropping and making again, picking up x and y again, many acts at once. [Lean: `Past.no_hand`, `Past.no_hand_at_once`]
With two held, the smallest thing missed is `[[x,y],[x,[y,x]]]`, five parts. [two brute-force searches by different methods, sizes 1 to 6: 16 of 96 at size five and 64 of 224 at size six need three]

**2. Keeping everything does not help if acts reach only so far.**
- If acts use only start things and the last k things made, something allowed is never made. So a run that leaves nothing out has, for every k, an act that reaches further back than k. [Lean: `Past.must_reach_back`, `Past.no_bound`; a special case of the next line]
- The same for any fixed number of roles ("the newest of each meaning", "the oldest", "the last but one"), refilled from the new thing, from each other or from x and y, by any rule. [Lean, auditor: `Past.roles_miss`]
- One missed thing serves for all such runs.

**3. The price is small.** Every allowed thing with fewer than 2^k parts can be made while holding k. For every h there is an allowed thing with at most 6 · 4^h parts that needs exactly h + 2, one act at a time. So what must be held grows like the logarithm of the size: without a bound, but slowly. [Lean, auditor: `Past.log_enough`, `Past.exactly_allowed`; mine: `Finite.exactly`]

**4. It can be done.** There is a run, one thing after another, that makes every allowed thing. [Lean, auditor: `Past.a_run_makes_all`] Two marks on the kept list are enough to steer it: one goes along the list, one starts again from the front, and the only thing asked is "are they at the same place?". [Lean: `Past.two_marks`, not audited]

**5. This is about reach, not about reading.** The two marks read nothing about what was made. What must be without a bound is which places can be named. Whether less than two marks is enough is open.

## Side result: a hand of two (an added assumption)
Here one thing acts and the other gives way to the result. **In the bare register things are kept** (step 83; Billy, Dec 28: "not decided on but dictated by the math and logic"). F13 and F18 name consumption only as something a formulation may supply, and an assistant once brought it in and withdrew it (`whole-session-01a267b6/SYNTHESIS.md`, line 55). So this is a side road.
- *One acts at a time:* every act makes a new mix, whoever acts. By meaning, the same act twice gives back the hand before. *Both at once:* the two come to mean the same and it stops (`both_at_once_ends`; already `KeepOrReplace.at_once_they_merge`).
- The question "all or none" is never asked, because x + y is never beside x and y. It does not go away: "who acts?" is now asked at every moment, and no nameless law of meanings can answer it (steps 46 to 48; `no_who`, `no_who_present`).
- The two mixes (how many x's, how many y's) tell who acted at every moment, if the actor stays and is written first. If [p, q] or [q, p] is a separate choice, that is lost (`mixes_blind_to_order`). The growing numbers are the record.
- For the two mixes (a, b) and (c, d), a·d − c·b = 1 always, and any two mixes with that 1 have exactly one history (`always_one`, `one_is_enough`).
- Every mix with at least one x, at least one y and no common factor is made next by exactly one history (`each_once`).
- By size the two are equal only at the start (`tie_only_at_start`). Mixes and sizes are not in the present state (decision 4), so no bare law or picker can read them.

## What was wrong in the draft
- "One yes-or-no is missing when everything is kept": out of date since "only those two".
- "The missing yes-or-no is gone in a hand of two": it moves to "who acts".
- "Whoever acts" needs "exactly one acts".
- Result 5 missed (1, 0) and (0, 1), which have no common factor and are never made next.
- `hand.obl` is no support: I typed the same bits in twice. Not used any more.
- After the audit I found that the Lean statements of results 1 and 2 were too weak: "allowed" let in a third start thing, which met them trivially. The proofs used a proper thing. `past/Past.lean` says "made of x and y only" and replaces them.
- "Hold k: always something new" is possible, not certain: a hand can go round (`can_go_round`).

## What is not new
- Results 1 and 3: pebbling and register counts for trees (Ershov 1958; Paterson and Hewitt 1970; Sethi and Ullman 1970; Cook). The auditor found no earlier bound of this kind in the repository.
- The hand of two: the Stern-Brocot tree; two matrices that freely generate the 2x2 whole-number matrices with determinant 1 (Nathanson: a folk theorem). The act itself is in `obl-final-20261220/Report.md`, line 137, and `FiringAdds.table_kept` and `KeepOrReplace` have parts of it.
- New here, as far as I and the auditor checked: that this is the cost of doing all that Obelisk's law allows, and result 2 with roles.

## Files
**The main result needs only `past/`: `Finite.lean`, then `Past.lean`.** The rest is the side road and the history.
`hand/`: `Two.lean`, `Finite.lean`, `Tie.lean`, `Back.lean`, `look.py`, `hands.py`, `back.py`. `audit16/`: `Audit16.lean`, `my/`. Lean 4.15.0 core, no `sorry`, standard axioms. Build order: Bit, Start, State, Missing, Two, Finite, Tie, Back, Audit16. All rebuilt here after the audit.
