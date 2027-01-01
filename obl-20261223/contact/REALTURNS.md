# Real turns decide the signs

Agent-written, 2027-01-01. DERIVATION step 37. Follows step 36 (`SQUARE.md`).

## The question

Step 36 found that, on the actual rank-eight square, two actual contacts carry the double-cover sign one own turn after the held pair R. It left one thing open: which signed structure the actual receipts carry. That choice decides the kind of lift:

- quaternion units under Blueprint 16's declared charge;
- a dead (nilpotent) lift under residents even, the algorithm lane's ledger K5;
- an involution with the phase i.

Can the square's own dynamics decide it?

## The answer: yes, if its turns are real

In a real charge algebra there is no i. The turn by a charge g is conjugation by 1 + g (scaled).

- **If g squares to +1, the turn is dead.** (1 + g)(1 − g) = 1 − g g = 0, so 1 + g is a zero divisor and can be no operation (`turn_dead`).
- **If g squares to −1, the turn is alive.** (1 + g)(1 − g) = (1 − g)(1 + g) = 2, so it is invertible. It sends a word x that is other to g to g x, the grade x + g, as the unsigned `turn` does (`turn_acts`). It keeps the square of what it acts on (`square_kept`).

(`RealTurns.lean`, in any ring; `realturn_checks.py` line 1, in the real 2 × 2 matrices.)

So **a real invertible turn by an actor needs that actor to be odd.** A signed structure q obeys q(x + a) = q(x) + q(a) + B(x, a). So a hit by an odd actor keeps the parity of what it acts on, and a hit by an even actor flips it (`hit_parity`; line 2; this is the ledger's K1).

## On the actual square

The turns that step 36 uses for R are the square's steps, by the residents 32 and 64, and R's own turn: by 35 (for (39, 103)) or by 3 (for (71, 7)). Over all 256 signed structures of the actual chart J8 (`RealTurns.lean` by `decide`; line 3):

- **Exactly 32 make all three turning charges odd** (`turning_count`). Blueprint 16's declared charge is one of them (`declared_alive`).
- **In each of the 32, the parities are forced where they matter** (`forced_parities`):
  - R's other turning charge 3 is odd too, so either own turn of R is a real invertible turn;
  - the re-parented R, (35, 32) or (3, 32), has both parents odd;
  - (103, 39) and (7, 71) have equal parities, and every receipt of the square keeps one parity.

  So both lifts are invertible. R's lift squares to −2, the other's to +2 or −2, and they anticommute, because the table is 1111. Their group holds the central −1: the double-cover bit (line 4).
- **Residents even makes 32 and 64 even** (`even_dead`), so the square's own real turns would be dead. The ledger's K5 obstruction is exactly the case where the square cannot move by real turns.

**So, if the square's turns and R's own turn are real invertible turns, the signed structure is forced wherever the sign needs it, and the double-cover bit on the actual square follows.** Nothing about the signs is supplied beyond "the turns are real and invertible". If the phase i is allowed instead, the turns (1 + i g) by even g are invertible too, the parity question disappears, and step 36 already covers that case with i.

## Status

| Claim | Status |
|---|---|
| A real turn by g is dead when g g = 1 and alive, invertible and square-keeping when g g = −1 | derived (Lean, any ring) |
| Hits by odd actors keep parity, by even actors flip it | derived (Lean; line 2) |
| On J8: exactly 32 of 256 structures make 32, 64, 35 odd; in all of them the lifts are invertible and anticommute; residents even kills the square's turns | derived (Lean by `decide`; lines 3 and 4) |
| That the square's turns and R's own turn are real invertible turns (no i) | supplied: the alternative is the phase i, with step 36 |
| That the encounter happens, keeps its source, gives a measure | open (other lanes) |

This closes step 36's open item "which signed structure the actual receipts carry". Either the dynamics is real, and then its own invertibility forces the needed parities; or the phase i is present, and then parities do not matter.

## Replay

```
python3 -I checks/realturn_checks.py         # 4 lines, all True (log: checks/realturn_checks.log)
lean checks/RealTurns.lean                   # 9 theorems (log: checks/RealTurns.log)
```

No native program is added for this step. .obl's words carry the phase i, so they are not a real algebra; the real case is the ring statement above, and the actual parities are decided over all 256 structures.
