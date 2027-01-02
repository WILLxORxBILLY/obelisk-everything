# Real turns decide the signs, and rule out the silent pair's route

Agent-written, 2027-01-01, revised on 2027-01-02 after several rounds of independent reviews (section "Review"; the eighth round added the sentence on the shared i-wire). DERIVATION step 37. Follows step 36 (`SQUARE.md`).

## The question

Step 36 found two one-turn routes to the double-cover sign with the actual square's receipts:

- the held pair R, an actual hit (Reports 57 and 58), after one own turn;
- Report 20's constructed silent second pair (r, h), after one own turn.

It left one thing open: which signed structure the actual receipts carry. That choice decides the kind of lift: quaternion units under Blueprint 16's declared charge, a nilpotent lift (no operation) in the ledger's K5 cases, or an involution with the phase i. Can the dynamics decide it?

## What a real turn is

In a real charge algebra there is no i. A real turn is a map that keeps products, fixes 1 and −1, and moves a word x that is other to the actor g to a real multiple of g x. This premise is supplied. .obl's signed turn keeps products too, but its multiple is i or −i, so it is not a real turn.

- **Any real turn needs an odd actor.** If g squares to +1, the map would send x (of square e = ±1) to c g x, whose square is −c² e. Keeping products and fixing e, it must equal e. So c² = −1 (`any_turn_needs_odd`, in any ring, with c commuting with every word). On the actual charts the form is nondegenerate (`square_checks.py` line 1), so the axis words separate every nonzero grade and only real scalars commute with every word (the ledger's K2; `realturn_checks.py` line 4 checks the separation). No real c has c² = −1. This holds for any form of turn.
- **The premise is needed.** A map that does not keep products can copy the turn on grades with an even actor: w ↦ g w is its own inverse when g² = 1 (`left_copy`). It is not a turn, because it moves silent words too.
- **One form that works.** Conjugation by 1 + g. If g² = +1, then (1 + g)(1 − g) = 0, so the turn is dead (`turn_dead`). If g² = −1, it is invertible, sends x to g x (`turn_alive`, `turn_acts`), and keeps squares (`square_kept`).

A signed structure q obeys q(x + a) = q(x) + q(a) + B(x, a). So a hit by an odd actor keeps the parity of what it acts on, and a hit by an even actor flips it (`hit_parity`; line 2, on every pair and every structure; this is the ledger's K1).

## The law of a pair's three charges

For a pair (a, b) with B(a, b) = 1, the law gives q(a + b) = q(a) + q(b) + 1. Turning a by b is live when b is odd, and it gives the pair (b, a + b). That pair's real lift is invertible when its two parities are equal. **Both hold exactly when all three charges a, b, a + b are odd** (`own_turn_real`).

## On the actual square

Of the 256 signed structures of J8, **64 make the square's actors 32 and 64 odd**, so that the square's own turns are real (`square_real_count`; line 3). Then:

- **R's route works wherever R's own turn is live.** R's own turn, by 35, is live in 32 of the 64 (`square_real_count`, `turning_count`). In each of them R's third charge 3 is odd too, so all three of R's charges are odd, and either own turn of R is live with an invertible lift. The receipts (103, 39) and (7, 71) have equal parities, so their lifts are invertible too (`forced_parities`). In the real algebra of each of the 32, the turns fix every silent word and keep products; R's lift after either turn squares to −2, the receipt's lift squares to +2 or −2, and they anticommute (line 4). Blueprint 16's declared charge is one of the 32 (`declared_alive`).
- **The silent pair's route never works.** In all 64, h = 96 = 32 + 64 is even, because the two actors are silent (`silent_pair_needs_i`). So (36, 96) never has all three charges odd. The own turn by 96 is dead. The own turn by 36 is live in 32 of the 64, and there the lift of (36, 68) squares to 0 (line 4). In all 64, (36, 68) has opposite parities, and it is the only pair of the silent pair's plane that has table 1111 with any pair of any receipt's plane; so no own turns on either side help (line 3). At rank six the same holds with (10, 48), because 48 = 32 + 16, and {10, 58} is the only 1111 pair of its plane with any receipt's plane (`silent_pair_needs_i6`; line 3). **That route needs the phase i.**
- **This is a fact about the silent pair's plane, not about constructed pairs.** Report 20's all-one choice (4, 64), from the same construction, has table 1111 with the start (7, 39) with no turn, and equal parities in 32 of the 64 (`all_one_choice`; line 3). R as given and Report 20's derived pair (4, 68) have table 1111 with each other with no turn (Report 20 section 3), and both have equal parities in all 64 (line 3).
- **What stays free.** R's own parity: 35 is odd in 32 of the 64 (`square_real_count`). The receipts' own parity: within the 32, the start 7 is odd in 16 and even in 16 (`receipts_free`).
- **The ledger's K5 cases.** Residents even is one of them. It makes 32 and 64 even, so the square's real turns are dead (`even_dead`). The other is residents odd, which is the declared charge. There K5's obstruction, no involutive parents, still holds; the lifts are quaternion units instead.

**So, with real turns, R's lifts and the receipts' lifts are invertible wherever R's own turn is live, and the double-cover bit follows for R. The silent pair's route to the receipts is never real, at either rank: it needs the phase i.** With the phase i, parities do not matter, and both routes work (step 36). With the shared i-wire (step 39), its J plays i, so the silent pair's lift becomes real there, where 36 is even: a sum of two real words that squares to 2.

## Status

| Claim | Status |
|---|---|
| Any real turn (keeps products, fixes ±1) needs an odd actor; the form 1 + g is dead when g² = 1 and live when g² = −1 | derived (Lean, any ring); the centre of the real algebra is the scalars (nondegenerate form; the ledger's K2) |
| A map that does not keep products can copy the turn with an even actor | derived (`left_copy`) |
| Hits by odd actors keep parity, by even actors flip it | derived (Lean; line 2, all pairs) |
| A live real own turn with an invertible lift needs all three of the pair's charges odd | derived (`own_turn_real`) |
| On J8: of 64 structures with the square's turns real, R's route works in the 32 where its own turn is live; the silent pair's route in none, at either rank; the all-one choice has equal parities in 32 | derived (Lean by `decide`; line 3; line 4 in the real algebra) |
| That a turn keeps products and fixes ±1, that the turns are real (no i), and that R's own turn is live | supplied: the alternative is the phase i, with step 36 |
| That the encounter happens, keeps its source, gives a measure | open (other lanes) |

This narrows step 36's open item. It settles what R's lifts and the receipts' lifts need, and it shows the silent pair's route needs i. Whether R and the receipts are even or odd stays open.

## Replay

```
python3 -I checks/realturn_checks.py         # 4 lines, all True (log: checks/realturn_checks.log), about 5 s
lean checks/RealTurns.lean                   # 17 theorems (log: checks/RealTurns.log)
```

No native program is added for this step. .obl's words carry the phase i, so they are not a real algebra. But `56-Square.obl` claims the parities natively under the declared charge: R's three charges square to −1, and 36 and 96 square to +1.

## Review

**Jan 2, third round** (two reviews of e751ea6e), all fixed here:

- "Only the actual hit R carries the sign" was too broad. The failure belongs to the silent pair's plane; Report 20's all-one choice (4, 64) works in 32 of the 64 structures. The claim is now about the silent pair's route to the square's receipts.
- "R's route works in all 32" held because the 32 were chosen to make R's turn live. Now: of the 64 structures with the square's turns real, R's route works in the 32 where its own turn is live. R's parity is listed as free, and R's live turn as supplied.
- ".obl's signed turn is such a map" was false: its multiple is ±i. The premise now names "fixes 1 and −1" too. The central scalars are credited to the nondegenerate form and the ledger's K2, not to `any_turn_needs_odd`.
- The count "32 of 32" for the silent pair mixed two sets; the counts are now given over the 64.
- Line 4 now checks that each turn fixes every silent word and keeps products, so left multiplication fails it. Line 3 now covers the 16 rank-six structures (of 64) with the square's turns real, and drops a test that could not fail. (Fourth round: line 3 now also runs the plane search at rank six and checks (4, 68) and (42, 16).)

**Jan 2, second round** (two reviews of 0c8d741f), all fixed:

- The first version said real turns force the signs "wherever the sign needs them". That holds for R's route. It fails for Report 20's pair, which is now a derived countermodel.
- The turn premise was stated as a form, conjugation by 1 + g. It is now a supplied property, and the result holds for any form.
- Residents even is one of the ledger's K5 cases, not the K5 obstruction itself.
- "Closes" became "narrows".
- R's parents being odd is the hypothesis, not a derived fact. What is derived is that 3 is odd and that the receipts have equal parities.
- Line 2 sampled; it now covers every pair and every structure. Line 4 added ±1 by hand; it now builds the real algebra of each structure.
