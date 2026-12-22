# Derivation: the interface closure problem

**tracker #226** (continued). Agent-written, 2026-11-14. Assumptions and proofs for the statements
of `STATEMENTS.md` (same numbering; its section 0 defines the words). Candidate mathematics about
the records' encoding; nothing is adopted and nothing here says which boundary law holds. The
cells with i < j are the records' mirror images of the places; the approved text says that mirror
"gives the inside no meaning", and nothing here gives it one.

## 0. Conventions

A pattern e is a column of amounts, one for each cell; de/dt = Qe with Q[y][x] = r(x → y) for
y ≠ x and Q[x][x] = −Σ_y r(x → y). Every column of Q sums to zero (the total is kept), and for a
law the entries off the diagonal are not negative. A reading is a row vector h; its value is he
and its rate of change is (hQ)e. So "the next reading" of h is the row vector hQ, with

    (hQ)(x) = Σ_y h(y) Q[y][x] = Σ_{y≠x} r(x → y) (h(y) − h(x)).                          (0.1)

An observation is a matrix Λ whose rows are readings; U(Λ) is the span of its rows.

**Lemma 0 (first part of this item).** Λ is closed for Q, that is ΛQ = MΛ for some M, if and only
if U(Λ)Q ⊆ U(Λ), if and only if Q carries the kernel of Λ into itself.

χ_A is the reading "how much sits on the set A" (1 on A, 0 elsewhere). The reading 1 = χ_X of the
total satisfies 1·Q = 0.

## 1. I1: the least an observer must keep

Put K(Λ, Q) = Σ_k U(Λ)Q^k. Then K·Q ⊆ K, so K is closed by Lemma 0, and it contains U(Λ). If U′ is
closed and contains U(Λ), then U′ ⊇ U(Λ)Q^k for every k by induction, so U′ ⊇ K. ∎

This is the observable quotient of linear systems theory. Since (hQ^k)e is the k-th rate of
change of he along the law, K is "Λ and its successive rates of change"; it is finite because the
space is.

## 2. I2: where the obstruction comes from

**Lemma B** is proved in the first part (`records/runs/20261114-surface-state/MATHEMATICAL_DERIVATION.md`,
section 5.3). Its proof uses only ΛQ = MΛ applied to a unit amount on a cell; it does not use
r ≥ 0 and it holds for any set of moves.

**Lemma C.** *In the setting of Lemma B let x be a cell of σ with λ_x in W, and suppose a linear
function u of the readings vanishes on W_σ and u(λ_y) > 0 for every cell y outside σ that x can
move to. If the rates are not negative, every rate from x out of σ is zero.*

*Proof.* By Lemma B, Σ_y r(x → y) λ_y, over the moves that leave σ, is in W_σ. Apply u:
Σ_y r(x → y) u(λ_y) = 0. Every term is a product of a number that is not negative and a positive
one, so every r(x → y) is zero. ∎

**The board with links and paired moves ((c)).** Take a half, say the outside, as σ. With paired
moves a cell of depth 1 can leave it three ways (onto two surface cells and straight across) and
a cell of depth 2 one way (the paired move onto the surface row); cells of depth 3 or more cannot
leave, so they are the deep cells. A cell (i, j) of the outside adds ½(ε_i + ε_j) to the outside's
tally and nothing else. The vectors ε_i + ε_j with |i − j| ≥ 3 are the unsigned incidence vectors
of the graph on the bands that joins i and j when they differ by at least 3. For n ≥ 7 that graph
is connected (0 is joined to 3, …, n−1; 1 to 4; 2 to 5) and has the triangle 0, 3, 6, so these
vectors span Rⁿ (the fact used in the first part, 5.3). Hence W is the whole of the outside's
tally, W = W_σ, and every cell of the outside has λ_x in W. (For n = 6 the graph is bipartite and
the span has dimension 5; the lemma then covers only some cells.)

Let u add up the coordinates that no cell of σ touches. For D these are the inside's tally: a
surface cell adds ½ there and the inside cell (j, j+1) adds 1, so u > 0 on every exit. For E they
are the inside's tally and the surface cells' own numbers. So by Lemma C every rate out of the
outside is zero; the inside is the same. For F take first σ = the outside with the surface row:
its deep cells are those of depth 2 or more, which span the outside's tally for n ≥ 5; the exits
(from a surface cell to (k−1, k), (k, k+1), (k−1, k+1); from (j+1, j) to (j, j+1)) all add to the
inside's tally only, positively. Then σ = the inside, deep cells of depth −3 or less (n ≥ 7);
its exits add to the outside's tally, positively. ∎

**(d).** Lemma B alone gives, for a cell (j+1, j) under D, the relation
r₁·½ε_j + r₂·½ε_{j+1} + s·½(ε_j + ε_{j+1}) = 0 in the inside's tally, where r₁, r₂ are the rates onto
(j, j) and (j+1, j+1) and s the rate straight across: r₁ + s = 0 and r₂ + s = 0. With links alone
s is absent and the rates vanish outright, which is the first part's theorem. With paired moves
the three vectors are dependent and solutions with s ≠ 0 exist among the closing "laws" (computed,
n = 5, 6, 7), each with a negative rate. Under F, from the inside: r₁ε_j + r₂ε_{j+1} +
s·½(ε_j + ε_{j+1}) = 0, so r₁ = r₂ = −s/2. Under E the three vectors are independent.

**(e), the last case.** If every cell of A leaves for B at total rate φ and every cell of B for A
at total rate ψ, and nothing else leaves either, then (χ_A Q)(x) = −φ on A and ψ on B, so
χ_A Q = −φχ_A + ψχ_B, and likewise for χ_B. ∎

*Checks:* `check_obstruction.py`; the last case in `check_lower_bound.py`.

## 3. I3: the depth numbers

Let Λ have one row for each depth, χ_{layer m′}. For a cell x of depth m,
(χ_{layer m′}Q)(x) = Σ_{y in layer m′} Q[y][x], which for m′ ≠ m is the total rate from x into
layer m′, and for m′ = m is minus the total rate at which x leaves its layer. A reading is in
U(Λ) exactly when it is constant on each layer. So U(Λ)Q ⊆ U(Λ) if and only if, for all m′ ≠ m,
that total is the same for all cells of layer m (the case m′ = m then follows, because the
entries of column x of ΛQ sum to zero). With w(m → m′) the common value, ΛQ = WΛ where W is the
matrix of the chain on depths with rates w. ∎

This is the criterion of Kemeny and Snell for lumping the states of a Markov chain into groups,
applied to the layers.

**Counting, for links.** A cell of depth m < n−1 has at least one link that raises the depth and a
cell of depth m > −(n−1) at least one that lowers it. The condition is, for each layer and each
of the two directions, that the totals over the n − |m| cells agree: n − |m| − 1 equations in
variables no other equation uses. That is 2(n−1)² independent equations in the 4n(n−1) rates, so
2n² − 2 free numbers.

**The example on three bands.** Depth totals w(2→1) = 3, w(1→2) = 1, w(1→0) = 2, w(0→1) = ½,
w(0→−1) = 3/2, w(−1→0) = 1, w(−1→−2) = 2, w(−2→−1) = 1/3; the cell (1, 0) sends ½ and 3/2 to the
two surface cells it touches and the cell (2, 1) sends 5/4 and 3/4 (the single rates differ along
the layer; their sums agree). All 24 link rates are positive. The five depth numbers obey the
chain with those eight rates, and they are the smallest closed observation containing the sector
masses.

*Checks:* `check_depth.py`.

## 4. I4, I4b, I8: the lower bound

**Setting.** X finite, X = O ⊔ S ⊔ I, Q a law (keeps the total, rates not negative), irreducible.
Put f_k = χ_O Q^k and g_k = χ_I Q^k. By I1, a closed observation from which the masses of O and I
can be read contains every f_k and g_k.

**Levels.** For a cell x of O let d(x) be the least number of moves of positive rate, staying in
O, from x to an exit cell of O (d = 0 on exit cells). It is finite: the law is irreducible, so
from x some path of positive rates leaves O, and the last cell of O on it is an exit cell. O_d is
the set of cells with d(x) = d; O_0, …, O_{D_O} are not empty. A cell of level d ≥ 1 is not an
exit cell, so all its moves stay in O; they go to levels d − 1 or higher, and at least one goes
to level d − 1. Likewise I_e, e = 0..D_I.

**Lemma 1 (own sector).** *For k ≥ 1: f_k = 0 on O_d for every d ≥ k, and f_k < 0 on O_{k−1}.*

*Proof.* By (0.1) and the zero column sums, f_1(x) = Σ_{y in O} Q[y][x] = −Σ_{y not in O} r(x → y)
for x in O. This is 0 if x is not an exit cell and negative if it is. Suppose the claim for k,
and let x be in O_d with d ≥ k. Then f_{k+1}(x) = Σ_y f_k(y) Q[y][x]. The term y = x is zero
(d ≥ k). For y ≠ x the factor Q[y][x] is r(x → y) ≥ 0, and it is zero unless y is in O at level
d − 1 or higher. If d ≥ k + 1 all such y have level ≥ k and f_k(y) = 0: the sum is zero. If
d = k the only terms that are not zero have y at level k − 1, where f_k(y) < 0, and there is at
least one such y with r(x → y) > 0: the sum is negative. ∎

**Lemma 2 (other sector).** *If no move goes straight from O to I, then g_k = 0 on O_d for every
k ≤ d + 1.*

*Proof.* g_0 = χ_I is zero on O. Suppose the claim for k and let x be in O_d with k + 1 ≤ d + 1.
In g_{k+1}(x) = Σ_y g_k(y) Q[y][x] the term y = x vanishes (k ≤ d + 1). For y ≠ x with
r(x → y) > 0: if d ≥ 1, y is in O at level ≥ d − 1 ≥ k − 1, so g_k(y) = 0; if d = 0 then k = 0 and
g_0(y) = χ_I(y) = 0 because x has no move into I. ∎

**Lemma 3 (the resting pattern).** *There is a pattern π, positive on every cell, with Qπ = 0.
For every reading h and every k ≥ 1, (hQ^k)π = 0.*

The first sentence is the standard fact that an irreducible chain on a finite set has a
stationary distribution that is positive everywhere. The second is hQ^{k−1}(Qπ) = 0. ∎

**Proof of I4 (a).** Suppose Σ_{k=1}^{D_O+1} α_k f_k + Σ_{k=1}^{D_I+1} β_k g_k = 0 and not every
coefficient is zero. Let m be the largest index with α_m ≠ 0 or β_m ≠ 0. If α_m ≠ 0 (so
m ≤ D_O + 1), evaluate on a cell of O_{m−1}: f_k vanishes there for k < m (Lemma 1, level
m − 1 ≥ k), g_k vanishes there for k ≤ m (Lemma 2), and the coefficients of index above m are
zero. What is left is α_m f_m, and f_m < 0 there: α_m = 0, a contradiction. If β_m ≠ 0, evaluate
on a cell of I_{m−1} in the same way. So the D_O + D_I + 2 readings f_1, …, f_{D_O+1}, g_1, …,
g_{D_I+1} are independent. By Lemma 3 each of them gives 0 on π, while χ_O π = π(O) > 0. So χ_O is
not in their span, and the observation has at least D_O + D_I + 3 numbers. ∎

This is the argument that bounds the number of distinct eigenvalues of a graph from below by its
diameter plus one, applied to two sets at once.

**Lean.** `VERIFICATION/InterfaceClosureLemmas.lean` proves `own_sector` (Lemma 1), `other_sector`
(Lemma 2) and `interface_lower_bound` (I4 (a)) for any finite set of cells. The levels enter as
functions with the three properties stated above ("Levels"); the resting pattern π enters as a
hypothesis (Lemma 3's first sentence is not formalised).

**Proof of I4 (b).** Without Lemma 2, Lemma 1 still gives f_1, …, f_{D_O+1} independent (evaluate
on O_{m−1} for the largest index m), and χ_O is not in their span by Lemma 3: at least D_O + 2,
and likewise D_I + 2. *Attained:* two equal paths of a cells each, with the same rates along both,
joined at one end by an exchange at equal rates, and no middle set. Here D_O = D_I = a − 1. Every
f_k with k ≥ 1 takes opposite values on a cell and its partner on the other path (because
χ_O = ½·1 + ½(χ_O − χ_I) and 1·Q = 0), and there are only a independent readings of that kind. So
the least observation is spanned by χ_O and those: a + 1 = D_O + 2 numbers; it contains χ_I
(`check_lower_bound.py`). ∎

**Proof of I4 (c).** With links a cell can leave the outside only from depth 1, and a link changes
the depth by one, so the cell (n−1, 0) needs at least n − 2 moves to reach an exit cell:
D_O ≥ n − 2; likewise D_I. If the law is the same all along the surface in how it changes depth,
the depth numbers are closed (I3) and the sector masses are sums of them, so the least is at most
2n − 1. ∎

**Proof of I4b.** For a cell x off O let ℓ(x) be the least number of moves that takes an amount
from x into O, and L_j the set with ℓ = j, j = 1..L_O. As in Lemma 1, f_k = 0 on L_j for k < j,
and f_j > 0 on L_j (only the shortest routes contribute, with positive weight). Choose for each
k ≤ max(D_O + 1, L_O) a cell y_k: in O_{k−1} if k ≤ D_O + 1, else in L_k. Then f_k(y_k) ≠ 0 and
f_{k′}(y_k) = 0 for k′ < k, so f_1, …, f_{max(D_O+1, L_O)} are independent; χ_O is not in their
span (Lemma 3). The readings f_1, …, f_{L_O} restricted to the cells off O are independent by the
levels L_j alone. On the board, for a law of links alone with every link at a positive rate,
L_1 = S and L_j is the layer of depth −(j − 1) for j = 2..n, so L_O = n and f_2, …, f_n are
independent on the inside. (With paired moves an amount gets into O in fewer moves and L_O is
smaller; for the laws of I9 the outside's mass lies in the 2D + 3 level numbers.) ∎

**Proof of I8.** Let B be the family χ_O, f_1, …, f_{D_O+1}, g_1, …, g_{D_I+1}; it is independent
(proof of (a)) and lies in the least observation K.

*(b), and "only if" in (a).* If K has exactly D_O + D_I + 3 numbers, B is a basis of it. Then
f_{D_O+2} and g_{D_I+2}, which are in K, are combinations of B; pairing with π (Lemma 3) shows the
coefficient of χ_O is zero. For an irreducible law of links the same all along the surface, K is
the depth numbers (by (c)); χ_S is one of them and χ_S π > 0, so χ_S with the 2n − 2 readings
f_1..f_{n−1}, g_1..g_{n−1} is also a basis.

*"If" in (a).* Let V be the span of B and suppose f_{D_O+2} and g_{D_I+2} are in V. Then VQ ⊆ V,
since χ_O Q = f_1, f_k Q = f_{k+1} and g_k Q = g_{k+1}. It remains to see that χ_I is in V. Let V⊥
be the patterns that every reading of V misses; Q carries V⊥ into itself. The patterns at rest
are the multiples of π (the law is irreducible), and π is not in V⊥ because χ_O π > 0. So Q is
one-to-one on V⊥, hence onto: every v in V⊥ is Qv′ with v′ in V⊥, and χ_I v = (χ_I Q)v′ = g_1 v′ = 0.
So χ_I vanishes on V⊥, that is, χ_I is in V. Then V is closed and contains both masses, so K ⊆ V,
and K has at most, hence exactly, D_O + D_I + 3 numbers.

*(c).* Cells o0, o1 (one side; o1 touches only o0), s1, s2 (the middle), i0 (the other side).
Rates: o1 → o0 at 2, o0 → o1 at 3, o0 → s1 and o0 → s2 at 1, s1 → o0 at 3, s2 → o0 at 1, s1 ⇄ s2
at 1, s1 → i0 and s2 → i0 at 1, i0 → s1 at 1, i0 → s2 at 2. Here D_O = 1 and D_I = 0. The pattern
v = (1, −1, 1, −1, 0) (in the order o0, o1, s1, s2, i0) satisfies Qv = −5v, χ_O v = 0 and
χ_I v = 0, so the readings that vanish on v are a closed observation with 4 numbers containing
both masses; by (a) of I4 it is the least. A grouping of five cells into four groups merges one
pair of cells, and its readings are those that vanish on the difference of those two cells; v is
not such a difference, so the least observation is not a grouping. Only two of the ten groupings
keep the sectors apart (merging o0 with o1, or s1 with s2); none of the ten is closed
(computed). ∎

**What each hypothesis does.** *Rates not negative:* the sign in Lemma 1 (no cancelling between
routes). *Irreducible:* finite levels, and π. If S only receives (o → s ← i), the two masses are
closed by themselves, 2 numbers against the formula's 3. *No move straight across:* Lemma 2. Two
cells that exchange directly are closed with 2 numbers. *Moves reach only neighbours:* this is
what makes D_O and D_I large; I2 (e) is the case where they do not.

*Checks:* `check_lower_bound.py` (the board with links, n = 3..7, four kinds of law; 65 random
layered chains in exact fractions; the examples above; I4b; planted errors), `check_depth.py` (I8),
`check_minimal_state.py` (I4 (d), exhaustive).

## 5. I5 and I6: band-by-band information at the boundary

**Proof of I5.** Let e_k be the reading of the surface cell (k, k). A cell x of the outside of
depth m needs m links to reach the surface row, each lowering the row index or raising the column
index. So (e_k Q^{m′})(x) = 0 for m′ < m, and (e_k Q^m)(x) = W^{(m)}[x][k], the sum over such
descending paths from x to (k, k) of the product of the rates. From x = (j + m, j) the surface
cells reached are k = j, …, j + m, and the path that only lowers the row index reaches k = j with
positive weight. So the rows j = 0..n−m−1 and columns k = 0..n−m−1 of W^{(m)} form a triangular
matrix with a positive diagonal: rank n − m. Now suppose Σ_{m, k ≤ n−m−1} c_{k,m} e_k Q^m = 0.
Evaluate on the layer of depth n − 1: only m = n − 1 contributes, so c_{·, n−1} = 0. Then on depth
n − 2, and so on down to m = 0. So these n + (n−1) + … + 1 = n(n+1)/2 readings are independent.

If Q is unchanged by exchanging the two indices, the readings that give a cell and its mirror
image the same weight are carried into themselves by Q; they contain every e_k and there are
n(n+1)/2 of them. ∎

**Proof of I6.** For c in Rⁿ let τ_c be the outside's band tally weighted by c: τ_c(x) = ½(c_i + c_j)
on the outside, 0 elsewhere. By (0.1), τ_cQ vanishes on the inside (an inside cell has no link
into the outside), and on the surface cell (k, k) it is

    (Ec)_k = ½[a_k(c_k + c_{k+1}) + b_k(c_k + c_{k−1})],

a_k the rate to (k+1, k) and b_k the rate to (k, k−1). E kills the alternating vector, and since
a_0, …, a_{n−2} > 0 its rows 0..n−2 and columns 1..n−1 form a triangular matrix with diagonal
a_k/2: E has rank n − 1. One step later, on the inside cell (l, l+1),
(τ_cQ²)(l, l+1) = g⁻_l (Ec)_l + g⁺_l (Ec)_{l+1} = (GEc)_l, with g⁻_l, g⁺_l its rates onto (l, l) and
(l+1, l+1); G has rank n − 1 because every g⁻_l > 0. So GE has rank n − 1 or n − 2, and n − 1
unless the one vector G kills lies in the image of E, which is one polynomial equation in the
rates (for equal rates both the vector G kills and the vector normal to the image of E are
alternating, and their product is n ≠ 0). On an inside cell x of depth −m, (τ_cQ^{m′})(x) = 0 for
m′ ≤ m and (τ_cQ^{m+1})(x) = (P^{(m)}GEc)(x), where P^{(m)} holds the weights of the paths from
depth −m to depth −1 that raise the depth at every step. As in I5, P^{(m)} has rank n − m (the
path that only lowers the column index). So P^{(m)}GE has rank at least
(n − m) + (n − 2) − (n − 1) = n − m − 1, and n − m when GE has rank n − 1. Peeling the layers from
the deepest as in I5, the least closed observation restricted to the inside has rank at least
Σ_m (n − m − 1) = (n−1)(n−2)/2, and Σ_m (n − m) = n(n−1)/2 in the other case. The n readings τ_c
(independent for n ≥ 3) vanish on the inside, which gives the "plus n".

With a positive rate x_l straight across from (l, l+1), τ_cQ on that cell is x_l·½(c_l + c_{l+1}),
a map of rank n − 1 onto R^{n−1}, and the leading term on depth −m appears one step earlier as
P^{(m)} applied to it: rank n − m. ∎

*What the rank says.* Rank n(n−1)/2 on the inside means that no pattern on the inside cells alone
is missed by all the readings: two patterns that differ only on the inside are told apart. It
does not mean that each inside cell's amount is one of the readings, because a reading that is 1
on one inside cell and 0 on the others may be non-zero on the surface row or the outside. The
reviewer's example: three bands, the 18 links listed in `check_band_resolved.py` at rate 1 and the
other 6 unused; (H) holds and the law is irreducible; the least observation has 8 numbers and
rank 3 on the inside, and the amount on (0, 1) cannot be read.

*Outside (H).* If no inside cell moves toward the surface row, every τ_cQ^k vanishes on the
inside, so the least closed observation containing the outside's tally is zero there.

*Checks:* `check_band_resolved.py` (I5 n = 2..7; the path-weight matrices; I6 n = 3..7; E; the
degenerate case; I7, computed; planted errors).

## 6. I9: paired moves

**The level.** Outside cells are (i, j) with 0 ≤ j < i ≤ n−1; d = i − j ≥ 1; u = min(j, n−1−i);
D = ⌊(n−2)/2⌋; level = min(d − 1, D − u). Since j + (n−1−i) = n − 1 − d ≤ n − 2, 2u ≤ n − 2 and
u ≤ D: the level lies in 0..D.

**Proof of (a).** *Values.* The cell (k+1, 0), k ≤ D, has level min(k, D) = k.
*Level 0.* Then d = 1 or u = D; in the second case 2D ≤ n − 1 − d, so d ≤ 2.
*One level down.* Let the level be ≥ 1, so d ≥ 2 and u ≤ D − 1. If d − 1 ≤ D − u, the cell
(i−1, j) has depth d − 1 ≥ 1, its u′ is u or u + 1, and D − u′ ≥ d − 2: its level is d − 2. If
d − 1 > D − u, then d ≥ 3; the cell (i−1, j+1) (a paired move) has depth d − 2, u′ = u + 1, and
d − 3 ≥ D − u − 1: its level is D − u − 1.
*One level up.* Let the level be < D. If d − 1 < D − u: one of (i+1, j), (i, j−1) is on the board
(not both i = n−1 and j = 0, where the level is D); it has depth d + 1 and u′ ≤ u, so
D − u′ ≥ d: its level is d. If d − 1 ≥ D − u, then u ≥ 1; if u = j take (i, j−1), otherwise
(i+1, j): depth d + 1 and u′ = u − 1, level D − u + 1.
*The surface.* (k, k) touches (k+1, k) for k ≤ n−2 and (n−1, n−2) for k = n−1: depth 1, level 0. ∎

All of (a) is in the Lean file (`level_le`, `level_attained`, `level_zero_depth`, `level_down`,
`level_up`, `level_surface`, `level_surface_last`).

**Proof of (b).** Group the cells: N^O_k (outside cells of level k), N^I_k (their mirror images),
and S. Call two groups *joined* when they are neighbouring levels of one half, or S and a level 0.
Choose a positive number w(B → B′) for each ordered joined pair. For a cell x of B and a joined
B′, x has at least one move into B′ (by (a); for B = N_0, B′ = S because depth 1 has a link and
depth 2 a paired move onto the surface row); give those moves positive rates that add to
w(B → B′). Give moves inside a group any positive rates and every other move rate zero. Then
every cell of B sends the same total to every other group, so the grouping is closed by the
criterion of section 3, with 2D + 3 numbers, and the sector masses are sums of them. No rate goes
straight across. *Irreducible:* from any cell the levels can be descended to level 0 and then to
S; surface cells are joined to each other by the paired moves along the row. Conversely every
cell of level 0 touches a surface cell z, and z gives a positive rate to every one of its moves
into N_0; every cell of level k ≥ 1 touches a cell of level k − 1, which gives a positive rate to
every one of its moves into N_k. The totals of the two halves are chosen separately. ∎

**Proof of (c).** A cell can leave the outside only from depth 1 or 2, and a move changes the
depth by at most 2, so the cell (n−1, 0) needs at least ⌈(n−3)/2⌉ = D moves to reach an exit cell:
D_O ≥ D, likewise D_I, and I4 (a) applies. ∎

**Proof of (d), laws unchanged by exchanging the indices.** Let R exchange the indices and suppose
QR = RQ. Readings unchanged by R, and readings that change sign under R, are each carried into
themselves by Q, and χ_O = ½(χ_O + χ_I) + ½(χ_O − χ_I). So the least observation is the direct sum
of K(χ_O + χ_I) and K(χ_O − χ_I). The first is K(1 − χ_S), spanned by 1 − χ_S and the readings
χ_S Q^k; χ_S Q^k vanishes on cells more than k moves from S and is positive on those exactly k
away, so with R_S the largest such distance these are R_S independent readings, and 1 − χ_S is
not in their span (Lemma 3): at least R_S + 1. In the second, f_k − g_k on O_{k−1} is negative
(f_k < 0 by Lemma 1; g_k ≥ 0 there, since only first arrivals in I contribute) and zero on
deeper levels: at least D_O + 1. On the board R_S ≥ ⌈(n−1)/2⌉ = D + 1 and D_O ≥ D. ∎

**(e), laws the same all along the surface.** For such a law the two sector masses are sums of
depth numbers, so everything happens in the chain W on the depths. Take one half, with depths
1..N (N = n − 1), and let W_O be its part of the chain (amounts that leave the half are lost to
it). A pattern v on those depths with W_O v = λv, λ ≠ 0, and total zero is a mode of the whole
chain that both sector masses miss: adding the entries of W_O v = λv gives −(outflow of v) = λ·0,
so nothing flows out of the half. Every independent pattern of this kind lowers the least number
by one. With links alone there is none: the outflow is w(1 → 0)v_1, so v_1 = 0, and then the
equation at depth 1 gives v_2 = 0, and so on. With paired moves depths 1 and 2 both feed the
surface row and the two outflows can cancel. To reach 2D + 3 a half needs a space, of dimension
N − D − 1, of patterns with total zero that W_O carries into itself. Its members need not be
modes; each has zero outflow, by the same sum. (For N = 3: one pattern, and v = (1, −2, 1) with
the rates of the reviewer's example is one.) For a fixed space the conditions are linear in the
rates; the examples of `VERIFICATION/paired_depth_examples.py` were found that way, by hand at
n = 5 and by a numerical search made exact at n = 6 to 11, and are checked exactly on the board.

*Checks:* `check_minimal_state.py` ((a) by inspection for n = 3..60; (b), (c) for n = 3..12 with
exact laws, whatever nmax is given to `run_all.py`; (d) for n = 4, 6, 8, 10 and the exhaustive
search at n = 4, 5; (e) at n = 4..11; planted errors).

## 7. What follows from what

- **From keeping the total alone:** the reading 1 is at rest (1·Q = 0), so f_k + g_k + χ_S Q^k = 0
  for k ≥ 1; and Lemma 3's second sentence. Nothing about how many numbers are needed.
- **From the observation alone (which readings are kept):** I2. Whether exchange is allowed at
  all is decided by what the readings add cell by cell: if they add for an edge cell only what
  they add deep in its half, and keep the halves on separate coordinates, no law with rates that
  are not negative crosses. I5 to I7 are of the same kind: band-by-band readings at the boundary
  force nearly a whole half cell by cell, for every law in the stated classes.
- **From how far a move reaches (a property of the class of laws, not of one law):** I4. The
  least number is D_O + D_I + 3, set by how many moves the farthest amount needs to reach a cell
  that can leave its half: n − 2 with links, ⌊(n−2)/2⌋ with paired moves, 0 if every cell can
  leave directly.
- **From a separately assumed law:** that the least number is attained. For links it is attained
  by the laws that are the same all along the surface in how they change depth (and by others).
  For paired moves it is attained for every n by the laws of I9 (b), which are built for the
  purpose, and at n = 4..11 by laws the same all along the surface with particular rates; for
  such laws with rates drawn at random it is not. Nothing here says the boundary obeys any of them.

## 8. The four candidate mechanisms of the mission

- *A boundary flux.* The net flow into the outside is the reading f_1. Adding it is the first step
  of I1; closure needs f_1, …, f_{D_O+1} and g_1, …, g_{D_I+1}. A flux alone closes only when
  D_O = D_I = 0 (three bands with paired moves, where the three sector masses are closed by
  themselves).
- *A small set of boundary variables.* None bounded independently of n (I4). Band-by-band ones
  cost a whole half (I5, I6, I7).
- *A correlation.* The depth numbers are the distribution of the difference of the two indices of
  a cell, that is of how far apart its two cast points are; the band tallies are its two
  marginals. That joint reading is what closes (I3); the marginals do not. No circulation
  observable was examined.
- *A finite memory.* I8: the least number is reached exactly when the (D_O + 2)-th and (D_I + 2)-th
  rates of change of the two masses are combinations of the lower ones, and the state is then one
  mass with D_O + 1 of its successive rates of change and D_I + 1 of the other's.

## 9. Summary

| | Statement | Proof | Check |
|---|---|---|---|
| I1 | least closed observation | standard | `check_lower_bound.py` |
| I2 | the obstruction and its four supports | Lemma B (first part), Lemma C; n ≥ 7 | `check_obstruction.py` |
| I3 | depth numbers closed iff same along the surface | section 3 | `check_depth.py` |
| I4 | at least D_O + D_I + 3; 2n − 1 with links, attained | section 4; Lean | `check_lower_bound.py` |
| I4b | one side alone: n + 1, and every depth of the other side | section 4 | `check_lower_bound.py` |
| I5 | surface cell by cell: n(n+1)/2 | section 5 | `check_band_resolved.py` |
| I6 | one half's band tally: full rank on the other half (all but exceptional laws) | section 5 | `check_band_resolved.py` |
| I7 | both band tallies: the whole pattern | computed only | `check_band_resolved.py` |
| I8 | when the least is reached; the least state as a memory; a five-cell example | section 4 | `check_equality.py`, `check_depth.py` |
| I9 | paired moves: exactly 2⌊(n−2)/2⌋ + 3; laws the same along the surface at n = 4..11 | section 6; (a) Lean | `check_minimal_state.py` |
