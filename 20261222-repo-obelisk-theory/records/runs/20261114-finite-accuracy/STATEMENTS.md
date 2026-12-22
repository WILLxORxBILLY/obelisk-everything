# Statements: the cost of the interface at finite accuracy

**tracker #226** (third part). Agent-written, 2026-11-14. The statements alone, with every
definition, for a reviewer to attack. Proofs are in `DERIVATION.md`; checks and computations in
`VERIFICATION/`. Candidate mathematics about the records' encoding. Nothing is adopted, no law is
chosen, nothing here says which boundary law holds, and nothing gives a meaning to any word of
Will's.

Tags. **Proved**: a written proof. **Proved (with a cited inequality)**: the proof uses a
published inequality that this run did not re-prove. **Computed**: floating-point computation at
the sizes named, no proof. **Audit**: an independent recomputation of the second part.

This is the version after the review and the reviewer's second look (`review.md`; 15 findings
and then 10, all applied). F3 (e) and the worst-case fits of F4 were added after the first
review and were seen only by the second look.

## 0. Setting and words

Everything of section 0 of `records/runs/20261114-interface-closure/STATEMENTS.md` is kept: the
board, depth, the outside O, the inside I and the surface row S (the inside is the records'
mirror image, to which the approved text gives no meaning); links and paired moves; a law (rates
not negative, the total kept); readings; closed observations. n is the number of bands and
N = n − 1.

**The two amounts.** m_O(t) and m_I(t): how much sits on the outside and on the inside at time t.

**R.** The largest total rate at which an amount leaves a cell. For a law the same all along the
surface in how it changes depth, moves along a layer do not matter and R is the largest total
rate at which an amount leaves a depth (for a level law of I9, a level).

**The horizon in moves.** For a horizon T, the number RT. An amount makes about RT moves at most
in time T.

**tail(k, x)** is the probability that a Poisson variable of mean x exceeds k. For k + 1 ≥ e·x it
is at most e^{−(k + 1 − e·x)}.

**Accuracy ε on a horizon T (per unit amount).** A scheme forecasts the two amounts with accuracy
ε on [0, T] when, for every pattern, each forecast is within ε times the total amount of the
pattern (the sum of the absolute amounts) at every time of [0, T]. By linearity this is the same
as: within ε for every unit amount placed on any one cell. This is a worst case over patterns and
over times.

**The kinds of scheme, kept apart.**

- A **forecast table** (an encoding) with r numbers: r readings of the pattern at time 0, and one
  fixed linear rule that turns those r numbers into the forecasts for all times of the horizon.
  The rule may be any table computed in advance. Nothing is required of the numbers at later
  times.
- A **state that runs by itself** (an autonomous state) with r numbers: r numbers z obtained from
  the pattern at time 0 by a fixed linear map, which then follow a fixed law of their own,
  dz/dt = Az; the forecasts are one fixed linear reading of z(t). Every such state gives a
  forecast table; the converse fails. It is **without oscillation** when every eigenvalue of A is
  real. It is a **Markov state** when it is itself a law of amounts on r places (the rates of A
  not negative, the total kept, amounts encoded as amounts).
- A **state good for all later times** (a reusable state): a state that runs by itself whose
  accuracy holds on every horizon (T = ∞). The exact closed observations of the second part are
  such states with ε = 0.

**The observability operator and the mean-square count.** For a law the same all along the
surface, with depth numbers D_m (−N ≤ m ≤ N): O_T sends D to the pair of functions
(m_O(t), m_I(t)) on [0, T]. On the depth numbers the norm is Euclidean; on the functions it is the
root-mean-square over [0, T]. σ_1 ≥ σ_2 ≥ … are its singular values. The number of them above ε
is the least number of numbers with which the two amounts can be forecast with mean-square error
ε, the mean taken over time, for patterns measured by the Euclidean size of their depth numbers.
This is a different demand from accuracy per unit amount: weaker for a single amount at a single
time, stronger for a pattern spread thinly over many depths, whose Euclidean size is much smaller
than its total amount.

## 1. The statements

**F1. Over a fixed horizon the cost does not grow with the number of bands (Proved).**

- (a) *Any law on any finite set of cells, any reading h with values between −1 and 1.* Put
  P = I + Q/R. The k + 1 numbers h, hP, …, hP^k of the pattern at time 0 give the reading at time t
  within tail(k, Rt) times the total amount, by the fixed rule Σ_j pois_j(Rt)·(hP^j e), where
  pois_j(x) = e^{−x}x^j/j!. The rule is a state that runs by itself, without oscillation, with
  k + 1 numbers. So the two amounts are forecast with accuracy ε on [0, T] by such a state of
  2k + 2 numbers as soon as k + 1 ≥ e·RT + ln(1/ε), whatever the number of cells.
- (b) *A law the same all along the surface whose moves change the depth by at most q* (q = 1:
  links; q = 2: links and paired moves, with or without moves straight across). Cut the chain on
  depths at depth L: every amount deeper than L is put on depth L of its side, moves that would
  go deeper than L go to L, and depth L keeps only its moves toward the surface row. This is the
  chain of a law of the same kind on a board with L + 1 bands, so it is a Markov state with
  2L + 1 numbers. From every pattern, each of its two amounts differs from the true one, at every
  time t, by at most tail(⌈L/q⌉ − 1, Rt) times the total amount. For the level laws of I9 the
  error bound holds with levels in place of depths and q = 1; the cut chain is then the level
  chain of a level law on a board with 2L bands.
- (c) *Singular values.* For q = 1: Σ_{i > 2L+3} σ_i(O_T)² ≤ 4 Σ_{j ≥ L} tail(j, RT)². Hence the
  number of singular values above ε is at most 2⌈e·RT + ln(2.2/ε)⌉ + 1, whatever n. For q = 2:
  Σ_{i > 2L+3} σ_i(O_T)² ≤ 4 Σ_{m > L} tail(⌈m/2⌉ − 1, RT)², and the number of singular values above
  ε is at most 4⌈e·RT + ln(3.1/ε)⌉ − 1.
- (d) *(Computed.)* At horizon 4 with rates of order 1, the numbers of singular values above 0.1,
  0.01 and 0.001 are the same for 33, 65, 129 and 257 bands: 5, 10, 12 (steady transport toward
  the surface row); 4, 7, 10 (no net transport); 4, 6, 9 (transport away); 5, 9, 12 (with paired
  moves: toward 1, two depths toward 1, away 1, the same R as the first law). At this horizon the
  paired moves do not raise the count, although the proved limit of (c) is about twice as large.

**F2. Amounts that arrive late: what a state without oscillation must carry (Proved, with a
cited inequality).**

- (a) *General.* Let g(t) be the outside's amount at time t from some pattern of amounts that are
  not negative, of total 1, under any law, and suppose g(t₁) − g(t₂) ≥ Δ for some 0 < t₁ < t₂. If
  a state that runs by itself without oscillation, with r numbers, forecasts g within ε on
  [0, t₁ + t₂], then

      2r − 1 ≥ (Δ − 2ε)·t₁ / ((1 + ε)(t₂ − t₁)).

  The inequality used (Borwein and Erdélyi, 1996): for f(t) = a₀ + Σ_{j=1}^{n} a_j e^{λ_j t} with
  real a_j, λ_j, and a < y < b: |f′(y)| ≤ (2n − 1)/min(y − a, b − y) · max_{[a,b]} |f|.
- (b) *Laws with steady transport toward the surface row.* A law of links the same all along the
  surface whose totals on the outside are a toward the surface row at every depth and b away
  (a > b > 0); the inside and the surface row arbitrary, the law irreducible. π₀ is the share of
  the surface row in the pattern at rest. Take a unit amount at depth m ≤ N, s > 0 with
  δ = s·√((a + b)/((a − b)m)) ≤ ½, t₁ = (1 − δ)m/(a − b), t₂ = (1 + δ)m/(a − b). Then
  g(t) ≥ 1 − 1/s² − (b/a)^{N−m} for every t ≤ t₁, and g(t) ≤ η₀ + (1 + δ)/s² for every t ≥ t₂ of
  the horizon, where η₀ is the largest amount found on the outside, at any time of the horizon,
  from a unit amount on the surface row. Always η₀ ≤ 1 − π₀.
- (c) *Hence.* Under (b), every state that runs by itself without oscillation and forecasts the
  outside's amount with accuracy ε on a horizon of two crossing times, 2m/(a − b), has
  2r − 1 ≥ (π₀ − (2 + δ)/s² − (b/a)^{N−m} − 2ε)(1 − δ)/(2δ(1 + ε)): at least a constant times √m
  numbers. Such states include every reversible Markov state, every smaller or coarser board of
  the same kind, and every projection of the chain on depths that is orthogonal for the inner
  product in which that chain is symmetric. The constant is small. *(Computed, in floating point
  on the true amounts, ε = 0.01, a unit amount six depths from the far end:)* the right-hand side
  of (a) gives r ≥ 0.97, 1.20, 1.51 at 65, 129, 257 bands on two crossing times (table A), and
  r ≥ 1.96 at 513 bands on 2.4 crossing times of that depth (`check_delay.py`).

**F3. Accuracy per unit amount: a forecast table costs at most a power of log n; so does a state
that runs by itself, if it may oscillate and the surface row keeps a fixed share at rest; and no
scheme has a bounded cost (Proved; (b) and (e) use Hoeffding's inequality; (d) Computed).** A law of links the same all along the surface: its
chain on the depths moves one depth at a time. The signed depth x runs from −N (the far end of
the inside) to N (the far end of the outside); K = 2N + 1. C_j is the reading "how much sits at
signed depth j or beyond, toward the far end of the outside" (j = −N..N; C_{−N} is the total
amount; C_{N+1} = 0).

- (a) *Order is kept.* At every time t ≥ 0 the outside's amount from a unit amount at x does not
  decrease as x increases, and the inside's does not increase. Hence, for every pattern,
  m_O(t) = Σ_j w_{t,j}·C_j and m_I(t) = Σ_j w′_{t,j}·(total − C_{j+1}), with weights that are not
  negative and add up to at most one.
- (b) *One forecast table for every horizon and every such law.* Suppose r readings, with fixed
  coefficients, give every C_j within ε for every unit amount. Then those r readings and the total
  amount, with the rule of (a), forecast both amounts with accuracy ε at every time t ≥ 0, for
  every law of this kind on the board. Such readings exist with
  r ≤ 2L²(L + 1)²·ln(2K²)/ε² + 1, where L = ⌈log₂K⌉. So the least number of numbers of a forecast
  table with accuracy ε is at most the smaller of 2N + 1 and that bound plus one, at every
  horizon, the infinite one included: it grows at most like the fifth power of log n. The bound
  is below 2N + 1 only for enormous boards (at ε = 5 per cent, beyond about 2^36 depths). At every
  size computed here it says nothing; it is a statement about the rate of growth.
- (c) *No scheme has a bounded cost.* Law as in F2 (b), with η₀ ≤ 1/20 (for instance
  π₀ ≥ 19/20). Let M ≤ N with M ≥ 144(a + b)/(a − b) and (b/a)^{N−M} ≤ 1/50;
  Δ = ⌈12·√((a + b)M/(a − b))⌉; and let p = ⌊M/Δ⌋ − 1 ≥ 2 (the number of crossings the argument
  tells apart; p is of the order of √M). Then every scheme with r numbers (a forecast table, and
  so every state) that forecasts the outside's amount with accuracy ε ≤ 1/50 on the horizon
  [0, M/(a − b)] satisfies, for every whole number k ≥ 1,

      2·C(r + k − 1, k) > p / (1 + (p − 1)·θ^{2k}),        θ = 0.161

  (C(·,·) is the binomial coefficient). Two consequences. With k = 1: r > p/4 as long as p ≤ 39;
  this is the one that gives a number at sizes one can compute, and it stops growing beyond
  p = 39. With k = ⌈ln p/(2 ln(1/θ))⌉: r ≥ (3/4)·log₂p − 2; this is the one that grows without
  limit, at least like log n. Both are small. For the law of the check (toward 1, away 0.1, the
  surface row 0.02 to each side) at 20,021 bands, p = 9: the first gives r ≥ 4, the second 0.38.
- (d) *Paired moves (Computed).* A paired move can carry a deeper amount past a shallower one, so
  (a) can fail. With the same totals at every depth it holds when the total of the paired move
  toward the surface row does not exceed the total of the single move toward it, and fails as
  soon as it does (at 1.05 against 1 already). The paired law of F4 (d), with the two equal, is
  exactly on that edge.
- (e) *A state that runs by itself, if it may oscillate.* For every horizon T and accuracy ε
  there is a state that runs by itself with at most 4r + 1 numbers, none of whose rates grows
  (each has real part ≤ 0), which forecasts both amounts with accuracy ε on [0, T], where

      r ≤ 32Γ²·ln(4K(8R₂T(Γ + 1)/ε + 2))/ε² + 1,
      Γ = (V + 1)(1 + ln(J/(V + 1))) if J > V + 1, and Γ = J if not,
      J = ⌈e·R₂T + ln(2/ε)⌉,   V = 1 + π₀^{−1/2},   R₂ = twice the largest total rate out of a depth.

  Its numbers are, for each side, r pairs that turn and shrink (damped oscillations), and the
  total amount. *If π₀ stays bounded below as bands are added* and the horizon is of crossing
  times (R₂T of the order of n), r grows like the cube of log n. Like (b), this says nothing at
  any size computed here: at 5 per cent, with R₂T = 6K and π₀ = 0.3, the bound falls below the
  number of depths K only beyond about 4·10^10 depths. Where π₀ shrinks as bands are added the
  bound is of no use: with no net transport π₀ = 1/(2N + 1) and the bound exceeds K at every
  size; with transport away π₀ is of the order of 2^{−N}. The state is not a Markov state and not
  a state without oscillation. It is proved for finite horizons only; the horizon enters through
  its logarithm.
- (f) *Level laws.* The proofs of F1 (b), (c), F2 and F3 (a), (b), (c), (e) use only the chain on
  the depths, which moves one depth at a time. The chain on the levels of a level law of I9 has
  the same form, with ⌊n/2⌋ levels on each side, so those statements hold for level laws with
  levels in place of depths. Nothing was computed for level laws.

**F4. What each kind of scheme costs at the sizes one can compute (Computed; `VERIFICATION/`:
`tables.txt`, `worst_case_tables.txt`, `worst_case_tables_128.txt`, `fitted_state.txt`,
`states_without_oscillation.txt`).** Laws the same all along the surface with the same totals at
every depth; accuracy per unit amount on a time grid. Every number is the least at which one
particular construction succeeds, so it is an upper bound on the least for its kind, not the
least.

- (a) *Steady transport toward the surface row (toward 2, away 1), horizon two crossing times.*
  Boards of 17, 33, 65, 129, 257 bands; the exact state has 33, 65, 129, 257, 513 numbers.

  | Scheme | 5 per cent | 1 per cent |
  |---|---|---|
  | Forecast table fitted for the worst case | 6, 7, 8, 10, – | 10, 13, 16, 21, – |
  | Forecast table, mean-square-best readings with the least-squares rule | 11, 15, 20, 28, 38 | 14, 18, 25, 33, 46 |
  | State that oscillates: the projected law, with its encoding and reading fitted for the worst case | 9, 12, 16, 22, – | 12, 17, 22, –, – |
  | State that oscillates: the projected law as it is | 11, 15, 20, 28, – | 14, 18, 25, 33, – |
  | State without oscillation that is not a law of amounts (weighted projection) | 21, 39, –, –, – | not run |
  | Markov state of the same kind: a calibrated coarser board | 23, 39, 71, 123, 215 | 31, 57, 111, 209, – |
  | The first family of coarser boards tried (totals divided by the merge factor) | 33, 63, 123, 245, 489 | 33, 65, 129, 257, 513 |

  ("–": not run.) The fitted forecast table grows by one or two numbers each time the board
  doubles at 5 per cent, and by three to five at 1 per cent. The states that oscillate grow like
  √N (about 2·√N fitted, 2.4·√N projected, at 5 per cent). The calibrated coarser board needs
  70, 60, 55, 48, 42 per cent of the exact number at 5 per cent, and 94, 88, 86, 81 per cent at
  1 per cent. The first family tried is a poor one (it has too much spread and is coarse next to
  the surface row); the calibrated family and the weighted projection are the reviewer's.
- (b) *No net transport (toward 1, away 1), horizon N².* The mean-square-best table needs 9, 11,
  14, 15 numbers at 5 per cent for N = 16, 32, 64, 128 (12, 14, 18, 19 at 1 per cent). The table
  fitted for the worst case needs 5 at N = 16 and 32 (7 and 8 at 1 per cent).
- (c) *Transport away from the surface row (toward 1, away 2), horizon N².* The mean-square-best
  table needs 6 numbers at 5 per cent and 7 or 8 at 1 per cent, for every N tried (16 to 128).
- (d) *Paired moves (toward 1, two depths toward 1, away 1), horizon two crossing times.* The
  mean-square-best table needs 9, 12, 17, 23, 33 numbers at 5 per cent for N = 16 to 256, against
  12, 16, 22, 31, 43 for single moves of the same speed (toward 3, away 1): the same growth, with
  about three quarters as many numbers. The table fitted for the worst case needs 5, 6, 7 at
  N = 16, 32, 64 (8, 10, 13 at 1 per cent).
- (e) *The mean-square count at these horizons* (table F). With steady transport toward the
  surface row at two crossing times, 5, 7, 9, 12, 16 singular values of the observability
  operator exceed 0.1 at N = 16 to 256 (11, 14, 18, 23, 30 exceed 0.01): a factor of 1.3 to 1.4
  each time N doubles, where √2 would be 1.41. With no net transport at horizon N² the count
  stays at 3 or 4 (7 or 8 above 0.01), and with transport away at 2. With paired moves 5, 7, 8,
  12, 15 against 6, 8, 11, 14, 20 for single moves of the same speed. At a fixed horizon the
  count does not grow (F1).
- (f) *A fixed horizon (the law of (a), horizon 4, about 12 moves).* The smaller board of F1 (b)
  needs 23 numbers at 5 per cent and 27 at 1 per cent (computed at 129 bands; F1 guarantees 39
  and 45 on every board). The mean-square-best table needs 8 and 10, and the table fitted for
  the worst case 5 and 8, the same at 17, 33 and 65 bands.
- (g) *Running on.* The projected state of (a), built on three crossing times and run without
  correction to twelve, keeps its accuracy at the sizes of (a) (table D: 4.3 to 4.9 per cent, and
  0.8 to 1.0 per cent). Several of these states have a rate with a small positive real part (up
  to 8·10⁻⁸ in table D, 2·10⁻⁴ for a fitted one): they are not good for all later times as they
  stand.
- (h) *The time grid.* The tables sample time at 4 points per 1/R. On grids 4 and 12 times finer
  the numbers of the mean-square-best table change by at most one (table G). The fitted forecast
  tables are judged at 16 points per 1/R; the fitted states at 4, the grid of the tables (the
  reviewer re-judged them at 16 and 64 and they hold).
- (i) *The same depth cut finer with the spread held fixed (the reviewer's, second look).* Table
  A keeps the rates and lengthens the time allowed in step with the board. Read as the same
  depth cut into finer bands at a fixed time allowed, that is all rates raised in proportion to
  n, so that the front becomes sharper as the bands get finer. If the spread is held fixed
  instead (the difference of the rates raised like n, their sum like n²), the front keeps its
  width, the lower bounds of F2 (c) and F3 (c) do not grow, and the computed counts grow more
  slowly: 6, 7, 7, 8 singular values above 0.1 at N = 16 to 128, and 12, 15, 18, 22 numbers for
  the mean-square-best table at 5 per cent (`reviews/adversary/second/attack_case2_scaling.py`).

**F5. Audit of the paired-move results of the second part (Audit; `PAIRED_AUDIT.md`).** With code
that shares nothing with the second part's, and with different shares of the totals among the
moves: for each of the eight laws of I9 (e) (n = 4 to 11) and for the level laws of I9 (b)
(n = 3 to 12), every hypothesis of the Lean theorem `interface_lower_bound` holds literally with
levels 0..D on each side, and a closed observation with exactly 2D + 3 numbers contains both
amounts. So for each of those laws the least is exactly 2D + 3. In the eight laws, the totals
that are zero are exactly those that a law the same all along the surface cannot have without a
move straight across. No error was found.

**F6. Prior art (`PRIOR_ART.md`).** Which statements of the second part are classical, which are
a known technique applied, and which were not found, with the sources read; and the same for the
tools of this part.

## 2. What is not claimed

- That the proved bounds are close to the truth. F2 shows growth of the order of √m with a
  constant far below the computed numbers of F4. The bounds of F3 (b) and (e) are above 2N + 1 at
  every size one could compute. F3 (c) gives a handful of numbers at tens of thousands of bands.
- That any number of F4 is the least for its kind. Each is what one construction achieves.
- Any lower bound for states that oscillate, or for Markov states in general, beyond F3 (c).
  F2 is about states without oscillation, which include the reversible Markov states; a Markov
  state that is not reversible can oscillate, and nothing is proved about those.
- That a state that runs by itself must cost more than a forecast table. In the computations the
  best state found needs about twice as many numbers; F3 gives both the same order of growth.
- F3 (e) as a useful bound where the surface row's share at rest shrinks as bands are added (no
  net transport, transport away).
- The lower bounds of F2 (c) and F3 (c) for the same depth cut finer with the spread held fixed
  (F4 (i)).
- A state good for all later times with few numbers. F3 (e) is for finite horizons.
- A proof that the mean-square count grows like √N at a horizon of crossing times (F4 (e) is
  computed), or that the cost stays bounded when there is no net transport (F4 (b) is computed at
  two or four sizes).
- F3 (c) for laws that return more than a twentieth of what reaches the surface row. F3 (a),
  (b), (e) for laws with paired moves in general.
- F4 for laws whose totals vary with depth, and for level laws.
- That any of these laws is the boundary's.

## 3. How to check

    cd records/runs/20261114-finite-accuracy/VERIFICATION
    /Users/will/Developer/obelisk/package/.venv/bin/python -B run_all.py                         (the four checkers; about 15 seconds)
    /Users/will/Developer/obelisk/package/.venv/bin/python -B compare_states.py                  (tables.txt; under two minutes)
    /Users/will/Developer/obelisk/package/.venv/bin/python -B states_without_oscillation.py full (a minute and a half)
    /Users/will/Developer/obelisk/package/.venv/bin/python -B fitted_state.py full               (about ten minutes)
    /Users/will/Developer/obelisk/package/.venv/bin/python -B worst_case_table.py                (about twenty-five minutes)
