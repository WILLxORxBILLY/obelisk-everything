# Statements under test

**tracker #226.** Agent-written, 2026-11-14. The statements alone, with every definition they
need and no proofs, so that a reviewer can try to break them without reading the owner's
arguments or code. Candidate mathematics about stated encodings; nothing is adopted.

*Version note.* The blind review (`reviews/blind_refutation.md`) was made on this file at commit
`96190e23`. Five things were changed after it, each marked "(after review)" below: the Two-points
graph formula of S8(iii) is now stated for the even split only (it was false as worded for other
splits: finding 1); S8(ii) says what "a law of its own" means for an arbitrary summary (finding
3); S4(b) no longer uses an undefined phrase (finding 4); S5 defines its symbols and gives the
mirror law (finding 5); S6 says its hypothesis is sufficient, not the boundary (finding 2). Two
statements were added after the blind review and were not part of it: S1b and S12. After the
second review (`reviews/proof_review.md`, `reviews/premise_review.md`, on commit `b95632d1`): the
range of S11 reads n ≤ 8, as the suite runs it; and S13 and S14 were added, covered by neither
review. S13 and S14 were then rechecked as worded here, by two reviewers with their own code
(`reviews/recheck_proofs.md`, `reviews/recheck_wording.md`, on commit `48db34a6`): both hold as
stated. S15 and S16 were added after that recheck and were given a closing check
(`reviews/closing_proofs.md`, `reviews/closing_wording.md`, on commit `986a23ff`): both hold as
worded there. After it S16 was made complete enough to test from this sheet alone (what a medium
on a general X is; "e ∈ U"; in what sense the answers are straight lines; "any split w") and its
last two bullets were added from the derivation's corollaries (c) and (d). Those bullets had one
last look (`reviews/last_look_math.md`: right as worded, with one precision added, the values of
(y, z, t) at which the statement speaks).

## Definitions

**Lattice.** Fix n ≥ 2. The *bands* are k = 0, …, n−1 (band 0 is next to the top point A, band
n−1 is at the rim). The *places* are the pairs x = (i, j) of integers with 0 ≤ j ≤ i ≤ n−1; i is
the place's *down cell*, j its *across cell*. There are n(n+1)/2 places. A *surface place* is one
with i = j. Two places are *linked* when they differ by exactly 1 in exactly one of the two
indices (and both are places). From (i, j) the possible moves are therefore: to (i+1, j) if
i ≤ n−2; to (i−1, j) if i−1 ≥ j; to (i, j+1) if j+1 ≤ i; to (i, j−1) if j ≥ 1.

**Pattern.** A real number e(x) for every place.

**Medium.** A real number r(x→x′) for every ordered pair of linked places, and a real number
κ(x) for every place (a removal rate). The law of the medium is

    d e(x)/dt = Σ_{x′ linked to x} [ r(x′→x) e(x′) − r(x→x′) e(x) ] − κ(x) e(x).

The medium is *conserving* if κ = 0 everywhere, and *admissible* if every r and every κ is ≥ 0.

**Readings.** For a pattern e and a band k:

- down reading dn_k = Σ_{j ≤ k} e(k, j); across reading ac_k = Σ_{i ≥ k} e(i, k);
- Two points with split w (0 < w < 1): T^w_k = w·dn_k + (1−w)·ac_k (the even split is w = 1/2);
- flat Shadow: S_k = Σ over places (i, j) with j ≤ k ≤ i of e(i, j).

**A reading is a state for a medium** when there is a square matrix M such that, along every
solution of the medium's law, d/dt (reading) = M·(reading). (For a linear law and a linear
reading this is the same as: the reading's rate of change is a function of the reading alone.)

## Class 1: neighbouring places exchange (one flat slice)

**S1 (Two points).** For every n ≥ 2 and every 0 < w < 1: T^w is a state for a conserving medium
if and only if there are real numbers p_0, …, p_{n−2}, q_1, …, q_{n−1}, θ_0, …, θ_{n−2} with

- (a) at each surface place (k, k): r→(k+1, k) = p_k / w and r→(k, k−1) = q_k / (1−w);
- (b) at each place with i > j: r→(i+1, j) = p_i and r→(i, j−1) = q_j;
- (c) at each place with i ≥ j+2: r→(i−1, j) = q_i and r→(i, j+1) = p_j;
- (d) at each place (j+1, j): r→(j, j) = q_{j+1} + (1−w)·θ_j and r→(j+1, j+1) = p_j + w·θ_j

(each line only for the moves that exist). The reading then obeys
d T^w_k/dt = p_{k−1} T^w_{k−1} + q_{k+1} T^w_{k+1} − (p_k + q_k) T^w_k, terms with an index
outside 0..n−1 dropped and p_{n−1} = q_0 = 0. The closing media form a linear space of dimension
3(n−1).

**S1b (Two points when removal is allowed; added after the blind review).** For every n ≥ 6 and
0 < w < 1: T^w is a state for a medium with removal if and only if the rates are as in S1 and
κ(x) is the same number at every place. (For 2 ≤ n ≤ 5 there are further solutions; the closing
spaces have dimensions 5, 9, 12, 14, against 3(n−1)+1 = 4, 7, 10, 13.)

**S2 (even split and half cells go together).** Let n ≥ 3. Take a conserving medium of this
form: positive numbers p^d_k, p^a_k (k = 0..n−2), q^d_k, q^a_k (k = 1..n−1) and α, β > 0; off the
surface (i > j) the rates are r→(i+1, j) = p^d_i, r→(i−1, j) = q^d_i, r→(i, j+1) = p^a_j,
r→(i, j−1) = q^a_j; at a surface place r→(k+1, k) = α·p^d_k and r→(k, k−1) = β·q^a_k. Then:

- T^w is a state if and only if p^d = p^a, q^d = q^a, α = 1/w and β = 1/(1−w).
- So with α = β = 1 ("whole cells") no split w gives a state; with α = β = 2 ("half cells") the
  even split does and no other.
- Some pattern positive at every place is in detailed balance (π(x) r(x→x′) = π(x′) r(x′→x) on
  every link) if and only if α = β. So a state together with detailed balance forces α = β = 2,
  w = 1/2 and one profile on both kinds of link.

**S3 (the 45° condition).** For n ≥ 2 and s > 0 take the conserving medium in which every link
that changes the down cell has rate 1 in both directions, every link that changes the across cell
has rate s in both directions, and a surface place sends at twice those rates (half cells). The
even-split reading T^{1/2} is a state if and only if s = 1.

**S4 (flat Shadow).** For every n ≥ 2: S is a state for a medium (removal allowed) if and only
if there are real numbers P_0, …, P_{n−1}, Q_1, …, Q_n, κ₀, θ_0, …, θ_{n−2} with, at each place
(i, j):

- r→(i+1, j) = P_{i+1} and r→(i, j−1) = Q_j;
- if i ≥ j+2: r→(i−1, j) = Q_{i+1}, r→(i, j+1) = P_j, κ(i, j) = κ₀;
- if i = j+1: r→(j, j) = Q_{j+2} + θ_j, r→(j+1, j+1) = P_j + θ_j, κ(j+1, j) = κ₀ − θ_j;
- if i = j: κ(j, j) = κ₀ + P_j + Q_{j+1}.

The reading then obeys d S_a/dt = P_a (S_{a−1} − S_a) + Q_{a+1} (S_{a+1} − S_a) − κ₀ S_a with
S_{−1} = S_n = 0. The closing media form a linear space of dimension 3n for n ≥ 3 (5 for n = 2).
Consequences:

- (a) the only admissible conserving medium for which S is a state is the one with every rate
  zero;
- (b) (after review) in the member with θ = 0 and κ₀ = 0: name a place (i, j) by the cut points
  a = j and b = i+1 at the two ends of its stretch of bands j..i (cut point c lies between bands
  c−1 and c). Then at every place the lower end a steps up at rate P_a and down at rate Q_a, and
  the upper end b steps up at rate P_b and down at rate Q_b, wherever the other end is. A surface
  place (k, k) has a = k and b = k+1, and it is removed at rate P_k + Q_{k+1}: the rate at which
  its lower end would step up onto its upper end plus the rate at which its upper end would step
  down onto its lower end.

**S5 (a single reading).** For every n ≥ 2: ac is a state for a medium (removal allowed) if and
only if r((i, j)→(i, j+1)) = 0 at every place where that move exists, and r((i, j)→(i, j−1)) and
κ(i, j) depend on j only; the rates on links that change the down cell are unrestricted. Writing
(after review) q̂_j for the common value of r((i, j)→(i, j−1)) (q̂_0 = 0) and κ̂_j for the common
value of κ(i, j): d ac_k/dt = q̂_{k+1} ac_{k+1} − (q̂_k + κ̂_k) ac_k. The conserving closing media
form a linear space of dimension n² − 1. The mirror statement holds for dn: dn is a state if and
only if r((i, j)→(i−1, j)) = 0 wherever that move exists and r((i, j)→(i+1, j)) =: p̂_i and
κ(i, j) =: κ̂_i depend on i only; then d dn_k/dt = p̂_{k−1} dn_{k−1} − (p̂_k + κ̂_k) dn_k
(p̂_{n−1} = 0).

**S6 (round the axis).** Let n ≥ 3, t > 0, and ρ_0 < ρ_1 < … < ρ_{n−1} positive numbers. Let
π(i, j) = ρ_i for i > j and π(k, k) = t·ρ_k (the records' ring count is ρ_i = 2i+1, t = 1/2). If
an admissible conserving medium has T^{1/2} as a state and keeps π at rest (the law's right side
vanishes at π), then every rate of the medium is zero. (For n = 2 this is false.) (After review:)
"strictly increasing" is a sufficient hypothesis, not the exact boundary. Without it the
conclusion can fail (ρ level; n = 3 with ρ = (1, 1, 2), t = 1/2; n = 3 with ρ = (5, 3, 6), t = 6).
In the reviewer's samples at n = 4, 5, 6 it held whenever no two neighbouring ρ are equal; that
is sampled, not proved, and not claimed.

**S11 (when the reading is not a state, nothing stays hidden; computed, not proved in general).**
For 3 ≤ n ≤ 8, under the medium of S1 with θ = 0, w = 1/2 and positive rates (random rational
rates, and all rates one): the largest subspace of patterns that is carried into itself by the
law and on which the reading vanishes is {0} for the flat Shadow, for ac alone, and for dn and ac
together; for T^{1/2} it is the whole kernel of the reading, of dimension n(n−1)/2.

## Class 2: places answer only the surface (any count, any landing)

**Definitions.** X a finite set of places; k_x ∈ R^m a landing vector for each place;
K e = Σ_x e(x) k_x. A *circuit* is a non-zero vector c with K c = 0 whose support is minimal
(no non-zero vector d with K d = 0 has support strictly inside the support of c). Two places are
*tied* if some circuit is non-zero at both; the *components* are the classes of the equivalence
relation this generates (a place in no circuit is a component by itself). A component is *rich*
if it has at least two places and is not the support of a single circuit. I is an open interval
of real numbers, U = I^X.

**S7 (rigidity).** Let f_x(u, y, z, t) be real functions, continuously differentiable in u ∈ I
(z ranges over any set, t over any set). Say the summary is *closed* if there is a function Ψ
with Σ_x k_x f_x(e(x), K e, z, t) = Ψ(K e, z, t) for all e ∈ U and all z, t (that is: under
d e(x)/dt = f_x(e(x), K e, z, t), the rate of change of K e depends on e only through K e).

- If the summary is closed, then for every rich component C and every (y, z, t) there are numbers
  τ_C(y, z, t) and g_x(y, z, t) with f_x(u, y, z, t) = g_x(y, z, t) − τ_C(y, z, t)·u for every
  x ∈ C and every u that e(x) can take on {e ∈ U : K e = y}.
- Conversely, if on every component with at least two places f_x has that form (one τ per
  component), the summary is closed.
- On a component that is a single circuit the affine form is not necessary (there are closed
  summaries with f_x not affine in u).
- On the records' lattice, for Two points (any split) and for the flat Shadow, with n ≥ 3, all
  places form one rich component; with n = 2 they form a single circuit.

**S8 (the smallest trace at unequal paces).** Let d e(x)/dt = τ_x (G_x(K e, z, t) − e(x)),
d z/dt = g(K e, z, t), with constants τ_x > 0 taking the distinct values τ^(1), …, τ^(m) on
classes X_1, …, X_m, and suppose solutions exist for all t ≥ 0 and are unique (also for the
closed system below). Write y^(g) = Σ_{x ∈ X_g} e(x) k_x.

- (i) (y^(1), …, y^(m), z) obeys a law of its own:
  d y^(g)/dt = τ^(g) (Σ_{x ∈ X_g} G_x(y, z, t) k_x − y^(g)), with y = Σ_g y^(g).
- (ii) Two starting states give the same (K e(t), z(t)) for all t ≥ 0 if and only if they have
  the same z and the same y^(g) for every g. So (after review) every summary of the full state
  whose value at one time fixes its value at every later time, and which determines (K e, z),
  determines every y^(g).
- (iii) The number of independent coordinates of (y^(g))_g is Σ_g rank(K restricted to X_g). The
  patterns that never affect (K e, z) form a space of dimension Σ_g (|X_g| − rank(K|X_g)). For
  the flat Shadow this number is Σ_g (number of independent loops of the graph whose vertices are
  the cut points 0..n and whose edges are the arrows j → i+1 of the places (i, j) in X_g). For
  Two points with the even split (after review: for other splits this formula is false; the
  count Σ_g (|X_g| − rank) still holds) it is Σ_g (|X_g| − v_g + b_g), where v_g is the number of bands touched by X_g and
  b_g the number of connected parts of X_g's graph on the bands (an edge {i, j} per place, a loop
  for a surface place) that contain no loop and no cycle of odd length.

**S9 (a quantity that never falls, whatever the paces).** The records' trunk: places x with
weights a_x > 0, bands k with areas area_k > 0, a table K_{xk} ≥ 0 with feed_k = Σ_x a_x K_{xk}
> 0, constants κ, λ, γ > 0 and f_x ≥ 0, A_k = Σ_x a_x K_{xk} e_x, b_x = Σ_k K_{xk} σ_k A_k / feed_k
+ f_x, and the law d e_x/dt = τ_x(t) (γ b_x/(1+b_x) − e_x),
d σ_k/dt = κ (1 − σ_k) A_k / area_k − λ σ_k, with any positive paces τ_x(t). On
0 ≤ e_x < γ, 0 ≤ σ_k < 1 put

    V = ½ Σ_k σ_k A_k² / feed_k + Σ_x a_x f_x e_x + Σ_x a_x (e_x + γ ln(1 − e_x/γ))
        − Σ_k (λ area_k / κ)² / (2 feed_k) · (σ_k/(1−σ_k) + σ_k + 2 ln(1 − σ_k)).

Then dV/dt ≥ 0 along every solution, with equality only at a resting state of the law. V and the
set of resting states do not depend on the paces.

## The fold of the outside study (continuum, round the axis)

**S10.** Let d ≥ 1, Ω = {(x, D) : x ∈ R^d, |x| ≤ D ≤ 1} (d = 2 is the solid cone, D the depth
below the top point), and let ρ(x, D, t) be twice continuously differentiable on Ω for each t,
with ∂ρ/∂t = ½ Δρ inside, and zero normal derivative on the slanted surface |x| = D and on the
flat face D = 1. Let σ(x, t) = ∫ from D = |x| to 1 of ρ(x, D, t) dD (the fold: each vertical
column summed) and c(x, t) = ρ(x, |x|, t) (the density on the slanted surface). Then for
0 < |x| < 1:

    ∂σ/∂t = ½ Δ_x σ + ½ div_x ( c · x/|x| ).

Without the two boundary conditions the same computation gives, for any twice continuously
differentiable ρ, the identity
∫_{|x|}^1 Δρ dD = Δ_x σ + div_x(c·x/|x|) + ∂_Dρ(x, 1) + (∂_r ρ − ∂_D ρ)(x, |x|), where ∂_r is the
derivative along x/|x|.

## The whole board (added after both reviews)

**Definitions.** The cells are the pairs (i, j) with 0 ≤ i, j ≤ n−1 (the places are the cells
with i ≥ j; the other cells are their mirror images). Two cells are linked when they differ by 1
in exactly one index. A conserving medium on the board gives a real rate to every ordered pair of
linked cells, with the law as before. row_k = Σ_j e(k, j) and col_k = Σ_i e(i, k).

**S13.** For every n ≥ 3: the pair (row, col) is a state for a conserving medium on the board if
and only if there are numbers a⁺_i, a⁻_i, b⁺_j, b⁻_j with r((i, j)→(i±1, j)) = a^±_i and
r((i, j)→(i, j±1)) = b^±_j at every cell. The closing media form a space of dimension 4(n−1).
(For n = 2 there are others: dimension 6.)

**S14.** For every n ≥ 2: T_k = (row_k + col_k)/2 is a state for a conserving medium on the board
if and only if there are numbers p_0..p_{n−2}, q_1..q_{n−1} with: at every cell with |i − j| ≥ 2,
r→(i+1, j) = p_i, r→(i−1, j) = q_i, r→(i, j+1) = p_j, r→(i, j−1) = q_j; at a cell (k, k),
r→(k+1, k) + r→(k, k+1) = 2p_k and r→(k−1, k) + r→(k, k−1) = 2q_k; at a cell (j+1, j),
r→(j+2, j) = p_{j+1}, r→(j+1, j−1) = q_j, and r→(j, j) − q_{j+1} = r→(j+1, j+1) − p_j; at a cell
(j, j+1), r→(j, j+2) = p_{j+1}, r→(j−1, j+1) = q_j, and r→(j, j) − q_{j+1} = r→(j+1, j+1) − p_j.
Then T obeys the one-line law with rates p, q. The closing media form a space of dimension
6(n−1).

**S15 (a count with a tally for each half; added after the recheck).** On the board above call
the cells with i > j *the outside* and those with i < j *the inside* (names for the two halves,
no more). For a band k put out_k = Σ over outside cells of ½([i = k] + [j = k])·e(i, j) and in_k
the same sum over inside cells. Three counts:

- D: the 2n numbers out_k + ½e(k, k) and in_k + ½e(k, k);
- E: the 3n numbers out_k, in_k and e(k, k);
- F: the 2n numbers out_k + e(k, k) and in_k.

For every n ≥ 5 and every medium on the board (removal allowed):

- if D is a state, or E is a state, then r(x→y) = 0 for every move onto a cell y = (k, k);
- if F is a state, then r(x→y) = 0 for every move from a cell (k, k) to a cell with i < j and for
  every move from a cell with i < j to a cell (k, k).

It rests on this lemma, for any finite set of cells with moves, any medium with removal and any
linear count Λ with columns λ_x: let σ be a set of cells, call a cell of σ deep if every cell it
can move to is in σ, let W be the span of the λ_x over deep cells and W_σ the span over all cells
of σ; if Λ is a state then for every x in σ with λ_x in W, Σ_{y not in σ} r(x→y)λ_y lies in W_σ.

Computed and not proved (conserving media, exact): the same conclusions at n = 4; for n = 5, 6
the closing media are, for D, one rate for each pair of neighbouring bands, used by both indices,
both ways, on both halves, with no move onto a cell (k, k) (dimension n−1); for E, the same with
rates of its own for each half and every rate out of a cell (k, k) free (dimension 6(n−1)); for
F, on the cells with i ≥ j any medium of S1 at w = 1/2, on the inside its own rate for each pair
of neighbouring bands with no move onto a cell (k, k), and nothing between (dimension 4(n−1)).

## Both classes together (added after the recheck)

**S16 (places that both trade and answer).** With the definitions of class 2 (X, k_x, K, I, U,
circuits, components, rich). A *medium on X* here is a real rate r(x→x′) for each ordered pair of
different places that have a move between them (on the lattice and on the board, the linked
places; for a general X, any pairs) and a real removal κ(x) for each place, with the law written
as at the top of this sheet; that is, a matrix Q whose entry in row x′ and column x ≠ x′ is
r(x→x′) and whose column x sums to −κ(x). Let Q(y, z, t) be such a medium for each (y, z, t), and
f_x as in S7. Consider d e/dt = Q(K e, z, t)·e + (f_x(e(x), K e, z, t))_x, and call the summary
closed if K applied to the right side is a function of (K e, z, t) on U. Throughout this
statement "(y, z, t)" ranges over the values with y = K e for some e ∈ U; at other values Q and
the f_x are never used, and nothing is said about them.

- If the summary is closed, then on every rich component C and for every (y, z, t) there are
  numbers g_x and τ_x (x ∈ C), which may depend on (y, z, t), with f_x(u, y, z, t) = g_x − τ_x·u
  for every u that e(x) can take on {e ∈ U : K e = y}; and for every e ∈ U with K e = y, K is a
  state for the medium Q(y, z, t) with −∂f_x/∂u(e(x)) added to the removal at each x.
- If every place lies in a rich component: the summary is closed if and only if every f_x has
  that form (a straight line in the place's own amount, on that range, with coefficients that
  may depend on (K e, z, t)) and, for every (y, z, t), K is a state for the medium Q(y, z, t)
  with τ_x added to the removal at x.
- On the records' lattice with n ≥ 3 and trade along its links: the flat Shadow summary is
  closed if and only if the answers are straight lines in that sense, the trade's rates are as
  in S4, and κ(x) + τ_x equals κ₀ at places with i ≥ j+2, κ₀ − θ_j at (j+1, j) and
  κ₀ + P_j + Q_{j+1} at (j, j). In particular with κ = 0 everywhere (a trade that keeps the
  total) and θ = 0: τ = κ₀ off the surface row and τ(j, j) = κ₀ + P_j + Q_{j+1}. For n ≥ 6 and
  any split w the Two-points summary T^w is closed if and only if the answers are straight lines
  in that sense, the trade's rates are as in S1 and κ(x) + τ_x is the same at every place.
- Round the axis, n ≥ 6: if the trade is an admissible conserving medium that keeps at rest a
  count π as in S6, and the even-split Two-points summary is closed under trade and answer, then
  every rate of the trade is zero. (Computed: the same for n = 4, 5 with ρ_i = 2i+1, t = 1/2 and
  with ρ_i = (i+1)², t = 1/3; false for n = 3, also with every τ_x positive.)
- On the whole board, n ≥ 5, with K the count D, E or F of S15: if the summary is closed under a
  law of trade and answer, the rates that S15 names for that count are zero at every (y, z, t)
  with y = K e for some e ∈ U.
- No trade, K the count D, E or F of S15 taken as a landing, and
  d e(x)/dt = τ_x·(G_x(K e, z, t) − e(x)), d z/dt = g(K e, z, t), with positive constants τ_x and
  solutions existing and unique as in S8. For E and F no circuit contains both a cell with i < j
  and a cell with i ≥ j (every n). Computed (n = 5 in the suite; n = 4 to 7 by the reviewers of
  the last look, `reviews/last_look_wording.md`): under E the cells with i > j form one rich
  component, the cells with i < j another, and each cell (k, k) lies in no circuit; under F the
  cells with i ≥ j form one rich component and the cells with i < j another; under D all the
  cells of the board form one rich component. K e together with z obeys a law of its own exactly
  when τ_x is constant on each component: so under E and F the two halves may have different
  paces, and under D one pace is needed for the whole board.

## A matrix picture (added after the blind review; secondary)

**S12.** Unfold a pattern e to the symmetric n × n table E with E_kk = e(k, k) and
E_ij = E_ji = e(i, j)/2 for i > j. Its row sums are T^{1/2}. Under the medium of S1 with w = 1/2
and θ = 0, with L the one-line law on patterns (L_{k+1,k} = p_k, L_{k−1,k} = q_k,
L_kk = −(p_k + q_k)): dE/dt = L E + E Lᵀ, so E(t) = exp(tL) E(0) exp(tL)ᵀ, and the numbers of
positive, zero and negative eigenvalues of E never change. A contact term adds
(θ_j/2)·e(j+1, j)·d_j d_jᵀ to dE/dt, where d_j is the unit vector of band j minus that of band
j+1. From E(0) = u uᵀ with every u_k > 0: if every θ_j > 0, E(t) has n positive eigenvalues for
small t > 0; if every θ_j < 0, it has one positive and n−1 negative.
