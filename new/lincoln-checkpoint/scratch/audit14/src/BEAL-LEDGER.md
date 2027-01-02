# Beal session: every result, run through the record / query / collision test

Agent-written, 2026-12-23. Sources: `01-previous/Beal-arc.md` (sections B00 to B16) and the
eight Beal supplements in the Codex recovery zips. Footer times are the session's own
(6:44 AM to 10:47 AM). The record does not give a calendar date or a time zone for them.

How to read each entry:
- **Says**: the result, with its conditions.
- **Record → query**: what is kept, what must be answered (F15: the record covers the query
  when equal records give equal answers; F16: forced, free, infeasible on a fibre).
- **Control**: the collision the session found when a condition was removed, and the least
  added distinction that repairs it.
- **Record status**: what the session itself reported (Lean, written proof, finite check).
  None of it was rechecked by the recovery sessions.
- **Here**: what this pass did. "Replayed" = rebuilt from the written definitions and
  computed exactly (`finite_checks.py`, `f18_process.py`, `f18_mixture.py`,
  `b16_decoder.py`). "Not replayed" = the definitions or the Lean source are not in the
  collection, or the claim is analytic.

Count: 62 entries. Replayed or proved here: 34. Arithmetic of printed values rechecked only: 3. Not replayed: 25.

---

## B00. Foundations

1. **Force test.** Says: on the fibre of a record value, the answer set is empty
   (infeasible), one value (forced) or both (free); "unknown" is a status of the checker,
   not a truth value. Record → query: any R, any q. Record status: 21 native judgments,
   Lean for crossing and composition. Here: replayed as the rule of `obl_mini.py`; passes
   13 of 13 on `Four.obl`.
2. **Order four is not compulsory.** Says: for a positive pair a, b each turn has order 2
   and the product has order 3. Control: this is the collision that stops any later
   quarter-turn result from being read as unconditional. Here: replayed (orders 2, 2, 3).

## B01. Known traces keep everything; selection forgets

3. **A known reversible trace keeps every distinction.** Q_x(t) = Q_{x·w}(w reversed, then
   t). No finite dimension, no probability. Record status: Lean. Here: not replayed.
4. **Selection.** If the enacted trace W(x) depends on earlier readings, R alone does not
   cover Q; (R, W) does. Least added distinction: the selected actors. Least supplement =
   the largest number of selections that share one record value; exactly 2^d after d
   binary selections (table 64, 32, .., 1 against 1, 2, .., 64). Entropy loss H(W | R) once
   a weighting is supplied. Record status: Lean for reverse execution and decoder; counting
   and entropy written. Here: not replayed.
5. **Two fixed actors, fixed request count.** At most 2 initial profiles share a final one
   when a, b are silent, 3 when they compare positively; ABA = BAB; even words give
   I, AB, BA and odd words give A, B, ABA. Here: replayed (2 and 3, word sets of size 3).

## B02. Least enacted change, parity, rank is not a turn count

6. **Prefix cost.** Removing a k-bit prefix with r = n - k: 2r turns for the zero prefix,
   2r + 1 for an odd number of ones, 2r + 2 for a positive even number (table 16, 17, 18,
   17, 18). Control: "removing three ones is cheaper than removing two". Record status:
   lower bound written, 22 exact searches. Here: arithmetic of the table only.
7. **Dimension four census.** 720 comparison-preserving maps; 704 with some x positive
   against its image; 494 of these need exactly rank-many turns; by rank 15/15, 85/85,
   210/300, 184/304; every exception needs one more turn (Callan 1976, so not new).
   Here: replayed, all numbers equal. Added: the 15 rank-2 maps outside the 704 need 3.
8. **Partial prescriptions.** Least displacement rank L = 2d - r = dim E + dim(E meet
   S-perp); least turns L or L + 1; count formula for minimum-rank extensions; 10,096
   prescriptions in dimension four. Record status: written, finite checks. Here: not
   replayed (two induced subspaces are on a missing page).
9. **Dimension six counterexample.** "Some minimum-rank extension is reached in rank-many
   turns" is false: prescription 1→9, 2→12, 4→10, 8→8, 48→50 has two minimum-rank
   extensions (rank 4), neither is a product of four turns, five turns reach one.
   Here: replayed in full (2 extensions, rank 4, none reachable in 4 or fewer, actors
   13, 7, 6, 2, 1 reach one).

## B03 and B04. The limiting law and the worst case

10. **Limiting law.** pi_j = C / product of (2^i - 1), C = 0.4194224417951076. Uniform
    weighting of compatible completions is a supplied choice. Here: replayed (C to 16
    digits; generating function is the product of (2^k + z)/(2^k + 1)).
11. **Reduced family P(m, a, u)** with u <= a, 2a <= m + u, three-branch recurrence.
    Here: replayed from the recurrence. Counts of admissible triples 945 (to m = 20),
    1,221 (to 22), 1,522 rivals (to 24): all equal to the record.
12. **Signed roots.** F(-2) = .. = F(-2^a) = 0 and (-1)^m F(-2^r) > 0 for r > a;
    E[(-2)^J] = 0 if a > 0 and (-1/2)^m if a = 0. Record → query: the law of J covers a.
    Record status: six-term cancellation Lean, reduction written. Here: replayed for all
    triples to m = 32.
13. **u from the law.** F(2) = 2 - 2^(1-m) (1 - 2^-u)/(1 - 4^-a). Here: replayed to m = 32.
    Control in the record: the law must be exact; with noise the inverse is unstable.
14. **Sharp order.** sup dTV = C 2^-m + O(2^(-3m/2)); (m, 0, 0) gives (2/3) C 2^-m.
    Here: replayed numerically at m = 32 (1.000000000 and 0.666666667 in units of C 2^-m).
15. **Exact finite worst case.** Unique farthest triple is (m, m, m), with distance
    product of 2^r/(2^r + 1) up to m, minus C, = sum of pi_j 2^(-m j). Record status:
    computer-assisted, m = 1..24. Here: replayed and extended to m = 32 (unique at every m,
    least relative gap to the runner-up 2.3e-10); the two closed forms agree for m = 1..40.

## B05. The enacted random process

16. **Turn probabilities, stationary law, signed mean.** See NEW-RESULTS section 5.
    Here: replayed from GF(2)^(2m) for m = 1, 2, 3 and exactly on the chain for m <= 12.
17. **Best single stopping count** 2m - 1 (m <= 8), 2m (9 <= m <= 64). Here: replayed and
    extended to m = 130. The proof for all m is open.
18. **Three lengths** 2m-2, 2m-1, 2m with weights 1/6, 1/2, 1/3 cancel both leading
    terms. Here: replayed; order m 4^-m.
19. **Fixed order k.** Best error of order 2^(-(k+1) m) with 2k + 1 lengths in
    [2m - (4k-1), 2m]; no positive mixture in that interval does better. Control: a signed
    combination that is not a probability. Record status: written. Here: not replayed.
20. **Growing order.** Upper 2^(-m^2/4 + O(m)), lower 2^(-m^2/2 - O(m)) for any law on
    {0..m}; later (7:43 AM) -log2 d(m) = m^2/2 + O(m log m). Record status: written.
    Here: the lower bound is one line (a law on {0..m} misses the mass of pi beyond m,
    with equality exactly when it dominates pi on {0..m}); the upper bound not replayed.
21. **Exact attainment.** Positive exact weights for m = 5, 7..40. Here: replayed
    independently and extended to m = 1, 2, 3, 4, 6 (NEW-RESULTS section 3).

## B06. Entropy as rank deficiency

22. **One-turn experiment.** With m positive anchor pairs: the original half-answer is O
    or O + A; forced when A = 0. With uniform inputs H(Y | O, A, C) = 1 - 2^-m. Control:
    same turn, three retentions, three losses (none, at most one bit, extensive). Here:
    replayed for m = 1, 2, 3, with the hidden-actor formula (NEW-RESULTS section 7).
23. **Central identity.** j = dim(gR meet R); missing answers = m - j; least fixed-width
    repair = m - j; 2^j forced parity questions. Record → query: (retained answers, g)
    against the original answers. This moves the whole F18 law of B05 onto the amount of
    missing information. Record status: Lean reuse of `recovery_iff_constant_on_fibres`
    for small cases, general written. Here: replayed on 600 random compositions
    (NEW-RESULTS 7c).
24. **Repair with actor knowledge.** b + k >= m + 1. Here: not replayed.
25. **Survival and return.** S_n = 2^-n; F_n as in NEW-RESULTS section 5; mean time to
    loss 2, to spontaneous return 2^(m+1). Here: replayed for m = 1, 2, 3.
26. **d^2 + U + V = 1; H(Y|R) = 1 iff PTP = 0 iff JT = -TJ iff (JT)^2 = -I.** One declared
    experiment, not a general law. Here: replayed, with the angle form: cos a = fibre mean,
    U = sin^2 a (NEW-RESULTS 7a, 7b).

## B07. Learning, return, the observer's own record

27. **N_fixed = 2m, N_feedback = m + 1.** Control: the m + 1 advantage is paid by the
    observer's record ("the observer still possesses the record"). Here: not replayed.
28. **Reset.** N = 2m - max(0, t - 1) for retained width t. Record status: checks to
    m = 8, three Lean declarations. Here: not replayed.
29. **Counting every turn.** n >= max(2m, 4m - t - j); joint 2m, visible-only 4m.
    Control: "a visibly silent observer can already contain the information". Here: not
    replayed.

## B08. Strict access and seven

30. **Closed law.** L = max(2m, 4m - t - j); N = L + 1 if (t < m and j = 2m - t - 1) or
    (t = m and m - j is 1, 3 or 5); else L. Record status: written. Here: not replayed.
31. **Obstruction.** At equality the writing turns give a matrix C with nonzero rows and
    C-transpose C = 0; an odd number of rows needs at least 7, and 7 forces the seven
    nonzero words of a 3-bit space (Fano). So the possible lengths are 2a + 7b; 1, 3, 5 are
    missing. Here: replayed (no odd set below 7 in 4-bit or 5-bit words; in 4 bits exactly
    15 sets of size 7 = the 15 three-dimensional subspaces).
32. **21-turn realization** with zero direct contact, 16,384 inputs. Here: not replayed
    (one entry of row 21 is hidden in the source).
33. **Entropy on the silent family.** Seven answers, rank 3, 3 bits, each pair
    independent; 7 collinear triples carry 2 bits, 28 others 3. Control: under the
    unrestricted uniform input the seven are independent. Here: counts rechecked.

## B09. Paid construction cost

34. **Shared.optimal.** MC(AY) = sum over used blocks of max(m_i - 1, 0), independent
    selector blocks, free XOR, paid AND, any sharing. Record status: Lean end to end in the
    declared circuit model (header visible, body not recovered). Control: arbitrary Boolean
    functions do not have additive cost. Here: not replayed.
35. **protectedCost and oddLower.** A protected computation of cost r plus an odd
    numerator over 2^p costs at least r + p; odd-weight blocks give the same lower bound.
    Here: not replayed.
36. **Same rank, same residual entropy, different cost.** (a, b) costs 2(m-1), (a+b, b+c)
    costs 3(m-1). Record → query: entropy does not cover cost. Here: not replayed.

## B10. Cost curves

37. **Overlapping controller C(b, d, w)** and the one-moved-point example: acceptance 1/2,
    entropy 1 bit, signed mean 0 before and after; cost 0 against n - 2. Here: not replayed.
38. **Plateau inversion.** In the group family the cost curve covers the multiset of
    control sizes. Here: example arithmetic rechecked (10-8, 8-2; 10-6, 6-2).
39. **Inversion fails without the family.** Two constructions with equal exact cost curves
    at every width and guessing errors in ratio 2^k - 1. Force, entropy and prediction are
    three different optimizations. Here: not replayed.

## B11. Reversible cycles

40. **eps_min = t/(mM), H_min = (t/m) h2(1/M)** with m = 2^k, M = 2^(k+1). Here: not
    replayed.
41. **Affine maps: cost = k + rank(A - I); period arithmetic.** C_min(p) - k = ord_p(2);
    d_min(n) = D(odd part) + L(a); correction: factors must be pairwise coprime.
    Here: replayed on all 323,930 affine permutations in dimensions 1 to 4 (same count as
    the record): least dimension and least rank agree with the formula for periods 2, 3,
    4, 5, 6, 7, 8, 12, 14, 15; 77 needs 13, not 30.
42. **Order-12 example** P(a,b,c,d) = (a+1, b+a, d, c+d): one 4-cycle, one 12-cycle, fixed
    counts 0, 0, 0, 4, 0, 16. Here: replayed.
43. **Entropy reads the rank.** 1 - H(B_j | A) = 2^(-r_j) in the triggered model.
    Here: not replayed.

## B12. When the entropy calibration is unique

44. **Independence is needed** (dependent sampler with uniform marginals). **Preimage
    counts** d(u) = 1 + F - N S(u) for noninvertible maps. **Channels:** signed returns at
    every power do not cover information loss (7 bits against j bits); added distinction:
    the collision observable; C = 0 iff output forces input (Lean reuse of recovery).
    Here: not replayed.

## B13. Two readouts, quantum comparison

45. **max(e, f) <= D <= (e + f + 2 s sqrt(ef)) / (1 - s^2).** Control: appending a mixed
    register halves the raw overlap each time and leaves the recovery error at 1/2.
    The record says it does not derive quantum mechanics. Here: not replayed.

## B14. The quarter turn from predictive memory

46. **Rank two with a common record** forces t in {-1, 0, 1}, u = -1, return at four.
    Control: t = 1/2, u = -1/2 (planar 60 degree turns, no common binary record).
    Here: not replayed.
47. **Periods 2^a.** N/2 <= q <= r, equality exactly at half-period reversal; counts
    2/2, 12/4, 240/16, 65,280/256. Here: replayed on all 65,534 words.
48. **Two distinctions, force, coverage, reachability** give T(a, b) = (b, 1 + a).
    Control: the swap (no reachability). Here: replayed (1 of 16 rules).
49. **Windows.** Complete cycles 1, 2, 16, 2048 for k = 2..5; with half-period reversal
    1, 0, 0, 0. Here: replayed.
50. **Least predictive record.** Runs of length m entered right after the other symbol
    need 2m states; at equality b(T^m x) = 1 - b(x). Control: the tail 001010.. has four
    futures and no quarter turn. Record status: Lean. Here: not replayed.
51. **Phase bound.** Period 2m + e with runs >= m: agreement after m steps <= e/(2m + e).
    Here: proved in one line (a run of length L has L - m agreeing positions).
52. **Stochastic control.** Random runs >= 2 with mean 4 store 1.8113 bits, 0011 stores
    2: least state count alone does not force the quarter turn. Here: replayed (1.8113).
53. **Stability.** L <= Delta + H2(r), E TV(P, Q) <= Delta + sqrt(2 Delta); isolation when
    2(sqrt(Delta/2) + Delta) < gamma; crossover at p = (3 - sqrt 5)/2. Here: not replayed.
    **The session's open question:** does the start force minimum memory and persistence?
    Picked up in NEW-RESULTS 8 to 8d (native in `rooted/`), with the limits in 14c and 14d.

## B15. Arithmetic controls

54. **Growth table** (m, lambda, p) for m = 1..5. Here: replayed.
55. **Tie depth.** Compare E(X^j - Y^j) then E(Y^j) through power n + m - 1; equal-product
    transform multiplies power differences by (1 - q^j). Here: the printed pairs replayed
    (U, W; the degree-7 pair with seventh difference 121197197721600; the degree-8 pair
    with eighth difference -2470051584000).
56. **Real minimum k + 1** by Q(t) = product of (t - i) + t/(2^n (n+1)). Here: replayed
    for n = 2..12 (one root in each interval).
57. **Rational bounds.** k + 1 <= n_Q(k) <= k(k - 1); 9 <= N(8) <= 12. Open in the record.
    Here: not replayed.

## B16. Unequal lengths, the prime obstruction, the decoder

58. **Real against rational.** M_R(k) = 2 floor(k/2) + 3; M_R(3) = 5, M_Q(3) = 6 with
    (45, 28) and (49, 36, 36, 25). Here: the pair replayed (means 73/2, 2809/2, then
    113077/2 against 113293/2; common geometric mean); 3a^2 = 2(x^2 + xy + y^2) has no
    small solution.
59. **Prime obstruction.** p >= 5, 0 < m < p(p-1)/2, p not dividing m, equal power means
    1..p-1 imply both lists constant. Record status: Lean (10:41 AM). Here: proved again
    as the correctness of the decoder (NEW-RESULTS section 1); no collision in the box.
    **New here:** a second law by parity (NEW-RESULTS 2a): lengths with no common factor
    and n·m < 2^J force constancy with J means. For p >= 11 it gives a larger range than
    the triangular one, and it needs far fewer means. Both laws are readings of one
    divisibility statement, which also forces the counts of entries modulo small prime
    powers (NEW-RESULTS 2e).
60. **Sharp in the number of powers.** p = 7: (1..7) against the list of length 15 agree
    on five means and differ by 48/7 on the sixth. Here: replayed exactly.
61. **Decoder exists** (`recovery_iff_constant_on_fibres`); **the algorithm on moments
    alone was started and is not in the record.** Here: done twice. One decoder reads the
    powers of p (NEW-RESULTS section 1, triangular range). One reads the powers of 2
    (NEW-RESULTS 2d, the parity range, with the scale found from the record).
62. **Precision.** First differing mean differs by at least j!/(p m D^j) on a grid of
    denominator D. Record status: written corollary. Here: not replayed.
    **New here:** for p = 5 the question is closed: four means force the length exactly
    for m in 1, 2, 3, 4, 6, 7, 8, 9, 11, 16 (NEW-RESULTS section 2b).
