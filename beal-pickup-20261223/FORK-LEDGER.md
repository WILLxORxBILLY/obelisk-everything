# Fork session (T04): every result, run through the record / query / collision test

Agent-written, 2026-12-24. Source: `01-previous/Fork-Blueprint-arc.md` (sections F00 to F12)
inside the Codex recovery master zip, and the Fork supplements (`02-current`, `05-sprint30-
completion`, `06-sprint30b`, `09-sprint30e`). Footers: 12:19 AM to 8:17 AM, then a 9:57 AM
request with no visible answer. The record gives no calendar date or time zone.

Same reading guide as `LEDGER.md`. "Replayed" = rebuilt from the written definitions and
computed exactly (`fork_replay.py`, `fork_replay2.py`, `fork_bridges.py`). Fork's own status
words are kept.

Count: 44 entries (with lettered sub-entries). Replayed exactly here: 27. The 9:57 request:
picked up (entry 39). Not replayed: 16, either because the setting is missing from every
recovered source (for example 12, 13, 21, 26, 28, 32, 35) or because the entry is a statement
of architecture or a definition rather than a computable result (for example 2, 4, 15, 22).

---

## F00. Force is part of the architecture, not an optional derived feature

1. **Four outcomes.** Infeasible (empty fibre), Forced false, Forced true, Undetermined;
   `unknown` is a checker status. covers(R, q) iff every attained r forces one answer.
   Record → query: the definition of F15/F16. Here: used throughout (`obl_mini.py`).
2. **Roles.** other and change construct; force and covers describe sufficiency; resource
   accounting is separate. Here: a statement of architecture, not replayed.

## F01. 12:19 AM: one incidence structure, two kinds of invisibility

3. **y.(M^T x) = (M y).x** over GF(2); ker M^T = realities with the same observations,
   ker M = constructions with the same conclusion, im M = recoverable distinctions.
   Here: replayed (200 random matrices).
4. **Memory without a history operand.** s ~ t iff every context gives the same output;
   closed under composition. Here: definition (F21/F22), not replayed.
5. **Transfer.** Under occupied binary transfer A gives B exactly K(A) minus K(B);
   6,561 ordered four-question profiles, 2,384 mutually productive pairs. Here: replayed
   (6,561 and 2,384; formula 9^4 - 2·7^4 + 5^4).
6. **Network theorem.** One binary question on a fixed contact graph; each node forced 0,
   forced 1 or free; a forced node gives its answer to an adjacent free node. All orders end
   in the same profile iff no connected region of initially free nodes touches both a forced
   0 and a forced 1 (setting from the S13 supplement). Here: replayed exactly by exploring
   every order: configurations 3, 18, 216, 5,184, 248,832 and unique results 3, 18, 204,
   4,224, 158,832 for 1 to 5 nodes (totals 254,253 and 163,281); the boundary condition
   agrees with the exploration in every case.
7. **Signed incidence** H(y, x) = (-1)^(y.M^T x): rank r gives 2^r classes and entropy r
   bits under a supplied distribution. Here: the ring case replayed (item 8).
8. **Ring.** D = 2^(-n/2) H: D*D = DD* = I + G, DG = GD = D, D^2 = T(I + G), not invertible
   because the global complement G is invisible. Here: replayed exactly for n = 2 to 6
   (T is the cyclic shift in one direction; the other direction fails for n >= 3).
9. **Signed loop.** For the signed involutions on one pair, U V U V = (-1)^beta(u,v) I;
   ten +I and six -I. Here: replayed (with i·X·Z as the Hermitian involution).
10. **Holonomy.** beta(T_a u, v) = beta(u, v) + beta(a, u) beta(a, v), and
    beta(T_a u, T_a v) = beta(u, v). Here: replayed for every a, u, v in dimensions 2, 4, 6.
10b. **Crossing.** For a positive pair a, x with c = a + x: T_a(x) = T_x(a) = c, the turns do
    not commute, and T_a T_x = T_c T_a = T_x T_c (fills the clipped relation, S13 G01206).
    Here: replayed for every positive pair in dimensions 2, 4, 6.

## F02. 12:35 to 1:00 AM: force XOR from a shared interior

11. **Fusion forces XOR.** Readings f(a, h), g(b, h) with h essential to both; a
    nonconstant distinction made from the two readings that does not change with h is
    f + g + c (written statement in the S13 supplement; reported Lean). Here: replayed
    exhaustively for one private bit each and one or two shared bits (192 cases, every one
    XOR or its complement), and the example f = 1+a+bc, g = bc+d gives a+d; with OR in
    place of AND the result is constant.
12. **Substitution.** A replacement preserves all continuing ability iff L(R) = L(A) in the
    additive model; L's definition missing. Not replayed.
13. **Closure growth.** At most 2 + 2n + 10·binom(n, 2) results with two essential
    coordinates; with three, 2k+1 inputs generate at least 2^k. Not replayed.

## F03 to F04. 1:00 AM onward: ports, permission, generated contacts

14. **Port recovery.** A binary alternating comparison invariant under renaming is silent or
    shared-incidence parity; one positive encounter fixes it; then T_u(v) = v + beta(u, v) u.
    This is the F18 turn, derived. Not replayed here.
15. **permission_mismatch** is a diagnostic (loss of definedness), not a primitive;
    Reuse(W, T) iff Covers((W(x), a), Option.map(W, T(x, a))). Statement, not replayed.
16. **Generated contacts** close to directed reachability; a compiler alias discrepancy was
    found and detected. Not replayed.

## F05. Cancellation is not absence; memory from invisible variations

17. **Signed commutation.** U V = (-1)^beta V U. Here: covered by item 9.
18. **Mixed difference** separates joint from XOR; for abc every pairwise test is zero at
    000 and the triple effect is 1. Here: replayed.
19. **Rectangle tests.** 19,683 partial 3x3 tables; 192 pass every available rectangle and
    still have no global fit (a six-edge odd cycle). Here: replayed exactly (192).
20. **Invisible variations.** K_f = variations invisible everywhere; translates agree iff
    x + y in K_f; minimal memory V / K_f; the turn T_a descends iff a in K_f or K_f-perp.
    Here: replayed on 400 random functions on GF(2)^4 (proof: T_a(x + k) = T_a(x) + k +
    beta(a, k) a). **Census** (supplement 0130): of all 65,536 functions on GF(2)^4, 28,520
    have no nontrivial answer-preserving turn, 23,520 exactly one, 13,496 several. Here:
    replayed exactly, with "nontrivial" = not the identity on V / K_f (my reading; counting
    every turn with a not 0 gives 27,648 / 23,040 / 14,848 instead). Open in the record:
    why a uniquely determined turn must occur. **Answered for which move** in NEW-RESULTS 9b:
    determined and certain for 39,450 of 65,536 functions over all words of turns; whether any
    move occurs rests on one premise shared with Beal (taken up in NEW-RESULTS 10, 11 and 11b).

## F06. Finite completion, active representation, missing entropy

21. **Finite completion** of the ring: the lost distinction kept in one added binary sector
    (179-page report). Not replayed.
22. **The table** comparison / other / produce / turn: an expressible distinction can stay
    silent. Statement; consistent with the F18 definitions.

## F07. Cone disk, entropies, balanced rim

23. **Bloch entropy** H2((1+r)/2): 1, .811, 0. Here: replayed.
24. **Balanced rim.** Any feasible balanced weight is a mixture of reversible pairings;
    unique pairing iff deterministic wiring; max marginal entropy with H(Y|X) = 0.
    Here: replayed as Bridge 3 (erasure = spread over the pairing).
25. **Thresholds** with alpha = 2 arcsin(1/8): 1 to 25 impossible, 26 to 50 unique, 51 and
    up multiple. Here: replayed (n alpha >= 2 pi w gives 26 and 51).
26. **Backreaction** K(K(A,B), K(B,C)) = -64 det(A,B,C) B. Not replayed.
27. **Force switch.** A polynomial-time general force judgment implies polynomial-time SAT.
    Statement (a reduction); consistent with the entropy-chain note.

## F08. Three-level construction

28. k = 4/sqrt 3 (symmetric) vs 4 (paired); every cell 0 < d <= r <= 1 in at most three
    levels (Lean upper bound). Not replayed.

## F09. 6:48 AM: what survives the second XOR

29. **Visible mark.** W = [[1-p, p], [p, 1-p]], I - W^2 = (1 - m^2)/2 [[1,-1],[-1,1]].
    Here: replayed.
30. **Compression defect.** D = P T^2 P - (P T P)^2 = L*L. Here: replayed (section 7a).
31. **The triangle.** 1 = d^2 + V + U. Here: replayed (section 7b), with the angle form (7b).
32. **Same mean, different entropy** (7/8; .875 vs .903075308). Not replayed: no source
    gives the two functions. Worked example from the supplement replayed: two fair bits,
    Y = A + B; keeping A gives U = 1, V = 0, one bit; keeping A + B gives U = 0, V = 1.
32b. **One crossing** forces r^2 - d^2 = (3/64) r^4, so the conditional entropy is at most
    0.0928819774 bits. Here: replayed (from the bound of item 34).
32c. **Symmetric frame** d^2 - X^2 - Z^2 = 3(ab + bc + ca). Here: replayed exactly.
32d. **Rational unit vectors** have an odd denominator and exactly one odd numerator, so a
    zero sum needs an even number (the 52-point argument). Here: replayed (508 points).
32e. **Antipodal pair** H(Y|X) = H2(h/2): 0, .5436, .8113, .9544, 1. Here: replayed.

## F10. 6:48 to 7:29 AM: entropy boundaries and the operator quarter turn

33. **H(Y|R) = 1 iff PTP = 0 iff JT = -TJ iff (JT)^2 = -I.** Here: replayed (section 7a),
    and joined to Beal's 0011 (Bridge 2, section 8d).
34. **Bound** H(Y|R) <= g(sqrt(1 - U)), g(a) = H2((1 - a)/2). Here: the same bound appears
    in 7b (derived independently there).
35. **256 functions of three fair inputs:** balanced 70 and affine 16 replayed. The "18"
    is not defined in any recovered source; "balanced and uncorrelated with each input"
    gives 8, so the record means some other condition. Not replayed.

## F11. 7:29 to 8:17 AM: full hidden cube and the selector law

36. **Full hidden cube.** One record realizes all 2^k target words; characters orthogonal
    in the witness fibre; 2^k - 1 additional signed dimensions. Exact outer statement clipped.
37. **Selector law.** E(s, w) = k - min(k, w, floor((s + w)/m)). Here: the record's
    example (k = m = 8, w = 4: 8, 7, 6, 5, 4, 4) reproduced from the formula.
38. **Rigidity at s = w(m-1).** E = k - w, and every optimum exposes a fixed subset of
    decisions. Here: shown equal to Beal B09's equality case (Bridge 1, 283,566 records).

## F12. 9:57 AM: the request

39. "Read three ongoing threads (language blueprint, Atlas, Beal), find bridges to P vs NP
    or adjacent breakthroughs using the Obelisk algorithm and native target. TAKE IT." No
    answer visible. **Picked up here:** `fork_bridges.py` and NEW-RESULTS section 9.
