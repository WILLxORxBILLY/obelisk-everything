# Audit 16: HAND.md and Back.lean

Dec 29, 2026. All files built (Lean 4.15.0 core, no `sorry`, only propext / Classical.choice / Quot.sound). Scripts and `hand.obl` rerun. Own proofs: `Audit16.lean` (build after `Back`). Own programs: `my/global2.py`, `my/need.cpp`, `my/marks.py`. Framework branch read at `49241e7e` (Dec 29, 20:52 UTC).

## The three things that matter most

1. **The opening is out of date.** The note says the law question "ended with one yes-or-no missing", and its table says "yes" under "keep everything". On the branch, decision 3 now records Billy's Dec 29 answer "Yes, only those two" (P2, reported by the Maldacena session). Step 79: "Settled Dec 29". Step 97: "'every' rests on P2 for every frame, start and law". So under the recorded decisions nothing is missing with everything kept. The bit is open only without P2.
2. **"Whoever acts" needs "exactly one acts".** Result 1 says both acts are permitted at every moment. If both happen at once, the two come to mean the same, nothing is other, and it ends after the first moment (`KeepOrReplace.at_once_they_merge`; `Audit16.both_at_once_ends`). So a hand of two needs a "who" at every moment, and by result 6 no nameless law of meanings gives one. The yes-or-no has not gone. It moved from the law to the picker, and it is asked at every moment.
3. **Letting go goes against the recorded reading.** Step 83's result: in the bare register items are kept. Billy, Dec 28: "This is something that is not decided on but dictated by the math and logic." The note says it is an added assumption, which is honest, but it leaves this out, and that consumption was once brought in by an assistant and withdrawn (T93/T94, `3-studies/whole-picture-and-reviews/whole-session-01a267b6/SYNTHESIS.md` line 55).

## Result by result

**1. Changed wording.** The Lean is right. The meaning is thinner than "gone".
- `every` and `noCopy` say the same at every hand of two (`never_asked`) and differ again at x, y, x + y (`three_asks_again`). The question is never asked; it is not answered.
- Shorter reason, and stronger: an act in a hand of two IS the turn of the whole hand by the actor. So any nameless law gives at every moment the answer it gave at the start, yes or no (`moments_alike`). No premise that it acts; only turns by present things are used. It is a case of `FiringAdds.table_kept` ("firing every positive pair of a by replacement turns the whole world by T_a"), which should be credited.
- Permission is not performance.
- Other starts: any two others, in any frame. Two silent things: nothing happens. Three held: the yes-or-no is back.
- `hand.obl` gives no support: `hold_two` is typed in as the same four bits as `at_two`, so judgments 2 and 3 say "at_two gives at_two". Its own comment says the step comes from Lean.

**2. Changed wording.** `never_again`, `bigger` are right, for mixes and one act at a time. By meaning nothing is new after the first act, and the same act twice gives the hand before (`same_act_twice`; `FiringAdds.undoes`).

**3. Changed wording.** Right for mixes, also if one does not know which of the two is first (`unordered`).
- "No record kept" is misleading: n acts have 2^n histories, so the four numbers must grow. The numbers are the record.
- It holds only because the set-up ties two things together: the actor stays, and the thing is written actor first. If "which one stays" and "[p,q] or [q,p]" are separate, the mixes tell the first and never the second (`mixes_blind_to_order`, `order_is_lost`). Lost: one yes-or-no per act.
- "Three pairs of meanings": three without places, six with places.
- For the things themselves the claim is empty: a thing is its derivation.

**4. Holds.** The converse is true too: any two mixes with a·d = c·b + 1 are the hand after exactly one history (`one_is_enough`). Two.lean never links its `other` to the comparison of meanings; `other_is_other` does.

**5. Fails as worded, holds with four words more.** (1, 0) and (0, 1) have no common factor and are never made next (`start_mixes_not_made`). The Lean has 0 < a and 0 < b.

**Results 2, 3, 5 and counting.** All need the mixes. The present state, by decision 4 and step 97, is which meanings are present. No law or picker of the bare register can read a mix. They are facts about the trace.

**6. Changed wording.**
- Meanings half: right, but it is steps 46-48 and `Final.no_nameless_pick` again, not new.
- `no_who` uses the turn by p + q, which is not present. It does not matter: turns by p, then p + q, then q, each present in the world it turns, do the same (`no_who_present`).
- Size half: right as arithmetic, but step 95: "A size limit reads derivations, so decision 4 puts it outside the bare register". So "the bigger acts" needs a second added assumption, and the first act still needs a pick.
- Better: F19's crossing as written, (a, x) to (T_a(x), a), repeated, is "the newest acts" = "the bigger acts" (`cross_is_swing`, `cross_sizes`). So "up to the order of the two places" is not a detail. That order is the answer to "who". The act and the order were together in the repository on Dec 20: "On one replace the ordered pair by (x+y,x). Three positive applications restore the pair." (`obl-final-20261220/Report.md` line 137).
- "The smaller acts": proved (`smaller_acts`).

**7. Holds, with small changes.**
- `Reach`: nothing that starts from x and y and acts on held pairs is forbidden. It even lets silent pairs act and does not count makers and result together, which makes the lower bound stronger. "Held" must mean "at hand to act": a memory that keeps derivations would, by decision 2, hold the things.
- `Allowed` is the law "every other pair".
- `Reach` does not ask for allowed acts, so `in_reach` alone does not show that h + 2 is enough within the law. It is: `exactly_allowed`.
- "Exactly h + 2" is proved for one act at a time only. For many at once the Lean goes through 2k. My search finds the same numbers to 7 parts, and for h = 0, 1.
- Checked with one search over all hands of two (not per thing): sizes 2 to 7 allowed 2, 8, 16, 96, 224, 1536; not made with two: 0, 0, 0, 16, 64, 832. Same as `hands.py` to 6. Smallest: 5 parts, 16 of them. Trees of height 2 (51, 51, 54 parts): not with 3, yes with 4. Smallest that needs four: 10 parts (128 of them).
- The comment at the top of Finite.lean describes another game (leaves for free) in which h + 1 would do. Fix it.
- **Stronger, proved:** every allowed thing with fewer than 2^k parts can be made holding k (`log_enough`); and for every h there is an allowed thing with at most 6·4^h parts that needs exactly h + 2 (`exactly_allowed`). So what must be held for all things up to n parts grows like log n: at most 1 + log2(n), at least about half of log2(n). "Unbounded" is needed, but any growth, however slow, will do.

**8. Holds, for reach by place.** `Near`/`Run` is fair: x and y always at hand, both orders, repeats and silent acts allowed, any steering. Waits add no thing, so they drop out.
- It does not cover roles. "The newest of each meaning" can sit still while the list grows (`marks.py`: 3,659 made, reach 119 and growing).
- **The version for roles is true and proved** (`roles_miss`): with any number m of roles, refilled only from the new thing, from each other, or from x and y, by any rule, something allowed is never made, and one thing serves for all runs. The last-k window, "newest", "oldest", and fixed places are all cases.
- Reach is not reading. You suspected right. A counter reads nothing that was made. Two marks on the list need only one yes-or-no at a time, "are they at the same place?" (`marks.py`: 323,140 things, no repeats, nothing up to five parts missing). The order they follow leaves nothing out: proved (`a_run_makes_all`), so `no_bound` is not empty. What has to be without a bound is which places can be named.
- For step 97's gap this gives: roles filled only from what is at hand never suffice; one mark that goes along the kept list, and one that starts again from the front, suffice. Whether less suffices is open.

## Table
- "always something new": hold two: yes, if one acts at a time. Hold k: "yes" has no proof in the files, and is not so in the model of result 7: pick up x and y, act, let go, repeat (`can_go_round`). It is true, whoever acts, if nothing is picked up again and the start things differ (`always_new`).
- The column "hold two" uses two models: rows 1 and 3 never pick up again, row 2 may.
- "is a yes-or-no missing in the law": hold two: never asked. Hold k, from three on: yes without P2 (not "not checked"). Keep everything: no since P2.
- "nothing left out", keep everything: "possible" now has a proof (`a_run_makes_all`).

## What is not new
- Nathanson: checked, he writes "folk theorem" (arXiv 1406.2054, search excerpt).
- Pebbling: Paterson and Hewitt is right. Add Friedman (talk 1969), who, as Kfoury's "The Pebble Game and Logics of Programs" describes it, used full binary trees with different leaf terms so that no part repeats. That is the trick of `lf` (search excerpt only, not the full text). Add Ershov 1958 and Sethi and Ullman 1970: the least number of registers for an expression tree is the number used in `tree`.
- In the repository: `FiringAdds.lean` (`stays_positive`, `undoes`, `table_kept`); `KeepOrReplace.at_once_they_merge`; steps 46-48 and `no_nameless_pick`; `obl-final-20261220/Report.md` line 137; v6 core `ModularCover.generate_SL2Z` and `FareyRigidity.adj_add` (a sum keeps determinant 1); `NO-ADOPTED-LAW.md` section 5 (branch `claude/modest-ramanujan-xt1cwm`; the turn replacing its target on x, y, with its shares).
- I found no earlier bound on how many things must be held.
- "That closes a part of the gap": step 97's gap is about what the picker must read. Result 7 is about what must be at hand. It is a neighbour, not a part. Result 8 with `roles_miss` is closer.
- "one planted false one rejected": it is not in the files. I planted one (`my/planted.obl`): exit 2, rejected.
