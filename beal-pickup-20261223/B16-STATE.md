# B16: which lengths do the means force? (state as of 2026-12-29)

Agent-written. One sheet for sections 1, 2 and 16 to 25 of `NEW-RESULTS.md`. Each line says how
it stands: **Lean** (checked by the Lean kernel), **proof** (written proof here, with exhaustive
finite checks where named), **exhaustive** (complete computer check within a stated box),
**search** (found or not found by a solver; a find is always checked exactly), **reading** (my
interpretation of a known theorem, hypotheses not checked).

## The question

A list A of p rationals (p prime) and a list B of m rationals (p does not divide m) have the
same first p - 1 power means. When does that force m? A "collision" is a pair where it does not.
The record is the p - 1 means; the query is the length (the Obelisk recovery question: does the
record cover the query).

## General results (any prime p)

| result | status | where |
|---|---|---|
| No collision when m < p(p-1)/2 | proof | section 1 |
| No collision when p·m < 2^(p-1) (lengths coprime); a protected class 2^(p-1) - p·t, which is class 1 by Fermat | proof | 2a |
| Equal means 1..J hold exactly when (X-1)^(J+1) divides p·f_B - m·f_A | proof | 2e |
| Symmetric pairs: means 1..p-1 equal force mean p equal; parity barrier 2^p; protected class 2^p - p·t, class 2 by Fermat | proof | 16c |
| Class-forcing lemma: if m = l^k with k(l-1) <= p-1, every entry of B lies in one class mod l | proof | 22a |
| Joining partners of one short list gives a partner of the summed length | Lean | 18a |
| Collisions should exist at every large length for every p (Hilbert-Kamke) | reading | 16b, 25a |

## p = 5 (complete, from the earlier work)

Forced exactly at 1, 2, 3, 4, 6, 7, 8, 9, 11, 16 (section 2b).
- Collision side: **Lean** (`lean/B16FiveFinal.lean`, section 30).
- Forced side: below 10, 11 and 16 by written proofs (16: section 32); 16 also by two independent
  computer proofs.

## p = 7

- **Forced (proved):**
  - every length below 21 (section 1);
  - 22, 25, 29, 36, 43, 50, 57 (2a);
  - 32 and 64 (section 21; written reduction plus an exhaustive residue check, which is **Lean**,
    `lean/Forced32and64.lean`, section 27);
  - 27 (section 22; class-forcing lemma, then a complete written proof, section 29; the 3-adic
    central test over all 105 splits agrees).
- **Collision (proved):** every other length that 7 does not divide, except the 8 open ones.
  - Per class, every length from the threshold has a collision: class 1 from 71, class 2 from
    37, class 3 from 31, class 4 from 39, class 5 from 54 (from 40 by section 42), class 6 from 41.
    **Lean** (`lean/B16SevenFinal.lean`).
  - The base collisions are each Lean-checked: `Collision7`, `Collision37`, `Collision23`, and
    the lists in `B16SevenAll` / `B16SevenFinal`.
- **Collision, explicit (section 42; kernel-checked, `lean/B16SevenHunt.lean`):** 40 and 47.
  - 40: A = [0, 0, 14, 21, 42, 42, 56] with a partner of 40 entries. Class 5 now has collisions from 40 on (was 54).
  - 47: A = [0, 0, 14, 14, 14, 35, 56] with a partner of 47 entries (section 40 had shown existence via Wooley's theorem).
- **Open (6):** 23, 24, 26, 30, 33, 34.
  - Symmetric short list A (any B): impossible at 26 and 33 (section 45: the cube-root law leaves only one class mod 3,
    which forces B into it too, and a descent by 3 ends at the trivial pair). Open at 23, 24, 30, 34 (at 23, 24, 30 only
    pairs with both lists symmetric are closed, 16c). At 34 the symmetric local models at 2 and 3 find no obstruction.
  - Hunt at 24: no partner through K = 10. Hunt at 23: no partner through K = 12 (section 49).
  - One-class law at 3 (section 46, written proof + Lean): for every open length, a lowest-form partner never has
    its short list in one class mod 3.
  - No local obstruction (section 41): for each, one explicit short list has non-singular solutions
    over the positive reals and every Q_p (`b16_open_local.py`, re-checked in
    `b16_open_local_recheck.out`). Forcing one of them needs a global argument.
  - search: no collision in the joint windows up to K = 7 (A inside 7·{0..7}, B inside [-16, 65];
    also K = 8 for 24, 26, 33), by HiGHS. The B window is a little narrower than the moment bound
    for lopsided short lists: with at least 4 distinct values in that grid, B can range over about
    [-44, 93]. So even within K = 7 this covers much less than every short list.
  - search, complete windows (section 31): no collision for any short list with entries up to 49
    (K = 7) at any of the 8, by HiGHS. HiGHS uses floating point; its "none" agreed with the exact solver in every test.
  - section 39: no 7-adic argument can force any open length (proved). The open lengths are all
    below 42, so Wooley's theorem does not reach them.
  - search check: HiGHS's "no partner" agrees with the exact solver in all 144 decided test cases.
- **Least added distinction:** for symmetric collisions the eighth mean (16c, proof); for the
  other collisions found, the seventh.

## p = 11

- **Forced (proved):** every length below 55; the parity lengths (2a); 128, 256, 512 (section 21,
  automated 2-adic test); 243 (section 22, 3-adic test).
- **Symmetric collisions impossible** below 207, and in class 2 up to 2,037 (16c).
- **No collision known.** One would make the forced set finite (join with copies of the short list).
  search: symmetric joint search and symmetric sampling at 207 to about 1,100, no hit so far.
- 1,024 = 2^10: undecided (12 of 22 parity splits survive at K = 6).

## Prime powers (section 22d)

l^k with k(l-1) <= p-1 has been forced in every case decided: l = 2 at p = 5 and 7; l = 3 at p = 5, 7
and 11; l = 2 at p = 11 up to 2^9. The one undecided case is 2^10 at p = 11. Just past the bound, the
length is not forced where it is known (32 and 27 at p = 5; 128 and 81 at p = 7).

## In the Obelisk form

- Record: the p - 1 means. Query: the length. Collision: a fibre of the record with two lengths.
- The forced set is where the record covers the query.
- The least added distinction is the next mean (one more for most collisions, two for symmetric
  ones).
- The binary barrier (2^J) is the record's binary alphabet outgrowing the range it must fix
  (section 17). The class-forcing lemma is the same squeeze at every prime.
