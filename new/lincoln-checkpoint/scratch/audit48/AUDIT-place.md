# Audit of the claims on acts that write over their target

Agent-written by the auditor, Jan 1, 2027 (UTC). The 17 theorems of `Place.lean` are right (rebuilt, same file; no `sorry`). `sgn` and `Ends` describe signed words rightly, if all residents have one and the same square. The program's numbers are right; the main ones were recomputed with own code (`place48.py`). New proofs: `AuditPlace.lean` (8 results, no `sorry`).

| Claim | Verdict | New? |
|---|---|---|
| 1. Value: who hit an odd number of times | Right, by assumption for the residents | Standard |
| 2. Sign: number of hits, by fours | Right for two colours and **all squares minus**. "One thing more" is one yes or no | Follows from step 282 `two_colours` and 26c; the joint form is new |
| 3. No law on the two only keeps the minus out | **First sentence false.** It needs "the same under a shared turn", and it is about what the law allows | `goes_back`: as in `OnlyThoseTwo`. That two hits turn the word: 26c; nine-roles README, "Squares that are not +1" |
| 4. "All of it" brings a minus here too; the settings are alike | **Not alike.** One reading of "all of it", and only with squares minus | |
| 5. One table | Right | The table of round 48, in place |
| 6. Origin's gate | Hidden: right for words, and only if the two squares are the same. **The reason given is wrong** | **Not new:** `Audit47.a_lap`, step 282 section 4 |
| 7. Lap of four hidden, "whatever the residents"; six least | **False for residents that add up, and for squares that differ** | Six with squares plus: step 286 |
| 8. Three silent ones in turn | Right, squares minus | Follows from 2 |
| 9. The sign is a fact | Right for this bank, with a limit | Step 286 |

## Squares come first
Claims 3, 4, 8, half of 2, and the lap on roster E all need squares minus. Which squares Origin has is a choice, and where Origin needs signs it mostly takes plus:
- Report 75: "both selected H actors square to one", A² = W² = 1, X² = -1. Step 286 tried the nine-role gate with residents that square to +1.
- Report 62: the four parents square to one. Then 32 = 3 · 35 and 64 = 4 · 68 square to minus.
- So "on the chain's charged things" is right, and "on Origin's square" has to be said with the convention.

With squares plus there is no minus at all on roster E, and on U it takes the six hits of step 282.

**Squares may also differ.** Then Origin's own lap a, v, a, v leaves the *product* of the two squares (`lap_by_squares`). With one plus and one minus it shows (`a_lap_of_four_that_shows`). `the_gate_has_no_minus`, "whatever the squares", and `a_lap_of_four_is_hidden` have one q for all. For any squares the sign says how many hits were undone by residents whose square is minus, odd or even (`what_the_sign_counts`).

## Claim 2
- One has to know the start with its sign, the residents, who is in, and that nobody else acted. The value already gives odd or even. So the sign adds one yes or no: is the number of hits that were undone odd?
- 26c has this for one *known* actor. Step 282 has: same hits, any order, same sign. Together: bring the run to pairs side by side, and each pair gives a minus.

## Claim 3
- **A law on the two only that keeps the minus out:** let a hit the target just when a table of signs agrees. It looks at the target's value and at a, and at nothing else (`a_law_on_the_two`). It is not the same under a shared turn. So that premise has to stand in the first sentence.
- `goes_back` is about *may*. A run under such a law need not go back: the gate's own run is one. The law does not *forbid* the minus. It does not bring it.
- The old trap is here too. `may j a` takes the hit from j and the hit back from j + a as two cases. A law on whether the link between j and j + a is crossed says nothing of the way.

## Claim 4
- The premise `all` is: from each value that is reached, each hit that can be done is done. That is both ways over each link. Over each link just one way agrees with a table (`each_link_one_way`). So "each link once" need not bring a minus: the gap of round 48 again.
- **Another fair reading:** every resident hits again and again, for ever. That does *not* bring a minus. Three silent residents do it in laps, c a c a, b a b a (`three_for_ever`). By program all residents can, on all four of Origin's rosters, from 7, squares minus.
- "Alike" is not honest. Where makers stay, [x, y] and [y, x] are opposite for any squares. Here the hit and the hit back need squares minus; on E with squares plus "all of it" brings none. And a target that was written over is gone: what could have been compared with it can not be any more, unless the value comes back.

## Claim 6
- It is the gate of Report 59 where it has one candidate at each place: there the run is such a square. It is not the whole class of Report 58.
- **Holding the displaced value does not stop it from going back.** Report 58, with undo allowed and the same things held: it "cycles between (39,167) and (167,39) by 128 alone". What stops it is the added demand that a held reference tells the new value from the displaced one (Report 59, condition 3).
- In the class of Report 58 with an ordered reference, 236 of 629 lasting runs end in a loop with a changed sign (step 282).
- "Hidden from the sign too": `Audit47.a_lap` has it (x times the squares), and step 282 has it on this very lap: kept as words +1, kept as sums of parents -1. So it has to say "kept as words".

## Claim 7
- The theorem asks that every *count* is even again. The value can come back sooner if residents add up to one another. Three hits can do it, each by another resident, each once, and the minus is there (`three_hits_show`: k, i, j on i). Two different residents with one meaning can do it in two.
- On E and U the residents are independent at both ranks, so there six stands. In the nine-role gate they are not: its five grades "sum to zero" (Report 75).
- **Against step 282.** There E has no loop that changes the sign, from any start. Here E has one of six. Both are right: 282 sets the lap beside the same hits undone in pairs, this page sets it beside the start. Beside the hits undone the lap of six shows nothing (`six_is_hits_undone`). So on E it is only the count of claim 2. The page has to say so.

## Claim 9
- In this bank, n residents that stay and one target in their span, there is one set that adds up to nothing, and the target is in it. By step 286 that sign is real. In the nine-role bank it is not so: there "the target is not among them, so its sign is a name".
- By step 298 each hit stands once in the target's past and in no resident's, so each is read. But the start's own sign is in the product too: "the start drops out" needs independent start things, and here the target is a ninth one in the span of eight. So one reading says nothing of the past. It takes the start's sign, or an earlier reading.

## Replacement wording
- **2:** "With two colours and all squares minus, the sign adds one yes or no to the value: whether the number of hits that were undone is odd. To one who knows the start, its sign and who is in, that is the number of hits by fours. [From steps 26c and 282.]"
- **3:** "No law that goes by what the two mean, and is the same under every shared turn, *forbids* the minus: it lets the one that has just hit hit again. With squares minus the sign has then turned."
- **4:** "If from each value each hit that can be done is done, both ways over each link, a minus comes, with squares minus. If it is enough that each link is crossed once, or that every resident hits for ever, it need not. Unlike makers that stay, this hangs on the squares."
- **6:** "On Origin's square the gate keeps the minus out, if acts are kept as words and the two residents have the same square. Known: `Audit47.a_lap`, step 282. It does not go back because its reference must tell the new value from the displaced one."
- **7:** "For independent residents with one square: a lap of four is hidden, and the shortest that differs from the *start* takes six. On E it is no more than the count of hits; beside the same hits undone it shows nothing (step 282)."
- **9, add:** "One product says nothing of the past by itself: the sign of the start is in it."

## Files
`AuditPlace.lean` (imports `Place`; compiled files in `lib/`), `axioms-place.txt`, `place48.py`, `place48.txt`.
