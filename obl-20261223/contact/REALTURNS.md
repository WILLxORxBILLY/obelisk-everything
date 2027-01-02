# Real turns decide the signs, and tell the actual hit from the constructed pair

Agent-written, 2027-01-01, revised 2027-01-02 after two independent reviews (section "Review"). DERIVATION step 37. Follows step 36 (`SQUARE.md`).

## The question

Step 36 found two routes to the double-cover sign on the actual rank-eight square:

- the held pair R, an actual hit (Reports 57 and 58), after one own turn;
- Report 20's constructed silent second pair (r, h), after one own turn.

It left one thing open: which signed structure the actual receipts carry. That choice decides the kind of lift: quaternion units under Blueprint 16's declared charge, a nilpotent lift (no operation) in the ledger's K5 cases, or an involution with the phase i. Can the dynamics decide it?

## What a real turn is

In a real charge algebra there is no i. A turn is a map that keeps products, and moves a word x that is other to the actor g to a real multiple of g x. This premise is supplied. .obl's signed turn is such a map.

- **Any such turn needs an odd actor.** If g squares to +1, the map would send x (of square e = ±1) to c g x, whose square is −c² e. Keeping products, it must equal e. So c² = −1 (`any_turn_needs_odd`, in any ring). On the actual charts the form is nondegenerate, so only real scalars commute with every word, and no real c has c² = −1. This holds for any form of turn, not only one.
- **The premise is needed.** A map that does not keep products can copy the turn on grades with an even actor: w ↦ g w is its own inverse when g² = 1 (`left_copy`). It is not a turn, because it moves silent words too.
- **One form that works.** Conjugation by 1 + g. If g² = +1, then (1 + g)(1 − g) = 0, so the turn is dead (`turn_dead`). If g² = −1, it is invertible, sends x to g x (`turn_alive`, `turn_acts`), and keeps squares (`square_kept`).

A signed structure q obeys q(x + a) = q(x) + q(a) + B(x, a). So a hit by an odd actor keeps the parity of what it acts on, and a hit by an even actor flips it (`hit_parity`; line 2, on every pair and every structure; this is the ledger's K1).

## The law of a pair's three charges

For a pair (a, b) with B(a, b) = 1, the law gives q(a + b) = q(a) + q(b) + 1. Turning a by b is live when b is odd, and it gives the pair (b, a + b). That pair's real lift is invertible when its two parities are equal. **Both hold exactly when all three charges a, b, a + b are odd** (`own_turn_real`).

## On the actual square

Over all 256 signed structures of J8 (`RealTurns.lean` by `decide`; lines 3 and 4, in the real algebra built for each structure):

- **Exactly 32 make the square's actors 32 and 64, and R's turning charge 35, odd** (`turning_count`). Blueprint 16's declared charge is one of them (`declared_alive`).
- **R's route works in all 32.** R's third charge 3 is odd too, so all three of R's charges are odd, and either own turn of R is live with an invertible lift. The receipts (103, 39) and (7, 71) have equal parities, so their lifts are invertible too (`forced_parities`). In the real algebra of each structure, R's lift after either turn squares to −2, the receipt's lift squares to +2 or −2, and they anticommute (line 4).
- **Report 20's route fails in all of them.** When 32 and 64 are odd, h = 96 = 32 + 64 is even, because the two actors are silent (`retained_needs_i`). So (36, 96) never has all three charges odd. The own turn by 96 is dead, and wherever the own turn by 36 is live, the lift of (36, 68) squares to 0 (line 4: 32 of 32). At rank six the same holds with (10, 48), because 48 = 32 + 16 (`retained_needs_i6`; line 3). **That route needs the phase i.**
- **What stays free.** The receipts' own parity is not decided: the start 7 is odd in 16 of the 32 structures and even in 16 (`receipts_free`).
- **The ledger's K5 cases.** Residents even is one of them. It makes 32 and 64 even, so the square's real turns are dead (`even_dead`). The other is residents odd, which is the declared charge and one of the 32. There K5's obstruction, no involutive parents, still holds; the lifts are quaternion units instead.

**So, if the turns are real, R's lifts and the receipts' lifts are invertible in every allowed structure, and the double-cover bit follows for R. The constructed pair's route is not real: it needs the phase i.** Real dynamics tells the actual hit apart from the constructed pair. With the phase i, parities do not matter, and both routes work (step 36).

## Status

| Claim | Status |
|---|---|
| Any product-keeping real turn needs an odd actor; the form 1 + g is dead when g² = 1 and live when g² = −1 | derived (Lean, any ring) |
| A map that does not keep products can copy the turn with an even actor | derived (`left_copy`) |
| Hits by odd actors keep parity, by even actors flip it | derived (Lean; line 2, all pairs) |
| A live real own turn with an invertible lift needs all three of the pair's charges odd | derived (`own_turn_real`) |
| On J8: 32 of 256 structures allow the needed turns; in all of them R's route works; Report 20's route fails at both ranks; the receipts' parity is free (16 and 16) | derived (Lean by `decide`; lines 3 and 4 in the real algebra) |
| That a turn keeps products, and that the turns are real (no i) | supplied: the alternative is the phase i, with step 36 |
| That the encounter happens, keeps its source, gives a measure | open (other lanes) |

This narrows step 36's open item to 32 structures. It settles what R's lifts and the receipts' lifts need, and it shows the constructed pair's route needs i. Whether the receipts are even or odd stays open.

## Replay

```
python3 -I checks/realturn_checks.py         # 4 lines, all True (log: checks/realturn_checks.log), about 4 s
lean checks/RealTurns.lean                   # 15 theorems (log: checks/RealTurns.log)
```

No native program is added for this step. .obl's words carry the phase i, so they are not a real algebra. But `56-Square.obl` claims the parities natively under the declared charge: R's three charges square to −1, and 36 and 96 square to +1.

## Review (Jan 2)

Two independent reviews of the first version (0c8d741f) found these, and all are fixed here:

- The first version said real turns force the signs "wherever the sign needs them" and make "every lift" invertible. That holds for R's route. It fails for Report 20's pair, which is now a derived countermodel.
- The turn premise was stated as a form, conjugation by 1 + g. It is now a supplied property, that a turn keeps products, and the result holds for any form.
- Residents even is one of the ledger's K5 cases, not the K5 obstruction itself.
- "Closes" became "narrows": the receipts' own parity stays free.
- R's parents being odd is the hypothesis, not a derived fact. What is derived is that 3 is odd and that the receipts have equal parities.
- Line 2 sampled; it now covers every pair and every structure. Line 4 added ±1 by hand; it now builds the real algebra of each structure and computes the turns and lifts in it.
