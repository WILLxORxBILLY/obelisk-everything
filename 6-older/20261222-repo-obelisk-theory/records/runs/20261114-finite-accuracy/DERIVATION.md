# Derivation: the cost of the interface at finite accuracy

**tracker #226** (third part). Agent-written, 2026-11-14. Assumptions and proofs for the statements
of `STATEMENTS.md` (same numbering; its section 0 defines the words). Candidate mathematics about
the records' encoding; nothing is adopted and nothing here says which boundary law holds.

The one problem of this part is the cost at finite accuracy, and its answer is one theorem in
three parts: over a fixed horizon the cost is bounded whatever the number of bands (**F1**); the
bound is about the horizon measured in moves, because amounts that arrive late force a state
without oscillation to grow (**F2**); and when accuracy is asked per unit amount, a forecast
table, and even a state that runs by itself if it may oscillate, costs at most a power of log n,
while no scheme has a bounded cost (**F3**). Everything else is computation (F4) or audit
(F5, F6). The review (`reviews/adversary.md`, 15 findings) and the second look
(`reviews/adversary_second_look.md`, 10 findings) are applied throughout; F3 (e) and the
worst-case fits of F4 were added after the first and were seen by the second look only.

## 0. Conventions and two classical tools

As in the second part: a pattern e is a column, de/dt = Qe, Q[y][x] is the rate from x to y,
columns of Q sum to zero, a reading is a row h with value he. ‖e‖₁ is the sum of the absolute
amounts; e^{tQ} does not increase it.

**Tool 1 (uniformization; Jensen 1953).** Let R be at least the largest total rate out of a
cell and P = I + Q/R. Then P has no negative entry, its columns sum to one, and

    e^{tQ} = Σ_{j≥0} pois_j(Rt) P^j,        pois_j(x) = e^{−x} x^j / j!.

In words: an amount makes a Poisson number of steps, of mean Rt, of the chain P. (Proof:
Q = R(P − I) and I commutes with P.) For a reading h, max|hP| ≤ max|h|, because every entry of hP
is an average of entries of h.

**Tool 2 (the tail).** tail(k, x) = Σ_{j>k} pois_j(x). If k + 1 = e·x + u with u ≥ 0 then
tail(k, x) ≤ e^{−x}(ex/(k+1))^{k+1} = e^{−x}(1 + u/(ex))^{−(ex+u)} ≤ e^{−x}e^{−u} ≤ e^{−u}, by the
Chernoff bound for a Poisson variable and ln(1 + v) ≥ v/(1 + v).

## 1. F1: a fixed horizon

**Proof of (a).** By Tool 1, he(t) = Σ_j pois_j(Rt)·(hP^j e(0)). Dropping the terms with j > k
changes it by at most tail(k, Rt)·max|h|·‖e(0)‖₁. The readings hP^j, j ≤ k, span the same space as
hQ^j, j ≤ k. *As an autonomous state:* let ζ have k + 1 numbers, ζ_j(0) = hP^j e(0), with the law
dζ_j/dt = R(ζ_{j+1} − ζ_j) for j < k and dζ_k/dt = −Rζ_k. Its solution has
ζ_0(t) = Σ_{j≤k} pois_j(Rt) ζ_j(0), which is the truncated sum. The law has the single rate −R, so
it does not oscillate. With Tool 2, tail(k, RT) ≤ ε as soon as k + 1 ≥ e·RT + ln(1/ε). ∎

**Proof of (b).** Let W be the chain on the depths −N..N of the law, with rates w(m → m′),
0 < |m − m′| ≤ q, and κ(m) = max(−L, min(L, m)). The cut chain Ŵ on −L..L has, for |m| < L,
ŵ(m → m̂′) = Σ_{κ(m′) = m̂′} w(m → m′), and for the two end depths ŵ(±L → m̂′) = w(±L → m̂′) for
|m̂′| < L. Its total rates are at most those of W, so the same R serves both.

Run both chains with one Poisson clock of rate R (Tool 1): at each ring the true walker X moves
by P. Start the cut walker X̂ at κ(X₀) and let it copy X: when X moves inside −L..L, X̂ makes the
same move (the rates agree). Let σ be the first time X is deeper than L (σ = 0 if it starts
there). Before σ the two walkers are at the same depth, so they are on the same side. At σ the
walker X is on some side at depth at least L + 1 and X̂ is on the same side at depth L; from
then on let X̂ move by its own law at the rings of the same clock. Each walker stays on that side
until it reaches depth 0 or, where the law has moves straight across, crosses straight over; a
move changes the depth by at most q, so X̂ needs at least ⌈L/q⌉ more rings for either and X at
least ⌈(L+1)/q⌉. Hence, at time t, the two walkers can be on different sides
(or one on the surface row and the other not) only if the clock rang at least ⌈L/q⌉ times in
[0, t], which has probability tail(⌈L/q⌉ − 1, Rt). The amounts on a side are the probabilities of
being there, so for every unit amount each of the two amounts of the cut chain is within
tail(⌈L/q⌉ − 1, Rt) of the true one; by linearity the same holds for every pattern, times ‖e‖₁.

The cut chain moves amounts one or two depths at a time on the depths −L..L, with the two end
depths moving only toward the surface row. *For links* that is the chain of a law the same all
along the surface on a board with L + 1 bands (by I3 of the second part every such chain is
realised). *With paired moves* the same is true, for three reasons (the second and third were
supplied by the reviewer): a law the same all along the surface never has a total two depths away
from the surface row, on any board, because the end cells of a layer have no such move
(`PAIRED_AUDIT.md`, item 5), so the cut creates no total the small board cannot carry; every cell
of depth 2 or more has a paired move toward the surface row; and every cell of depth 1 has a move
straight across. So the totals of the cut chain (one depth away, one toward, two toward, and
straight across where the law has it) can be given to a law of the same kind on the board with
L + 1 bands, in equal shares among each cell's moves. *For the level laws of I9* the chain on
levels moves one level at a time and the error bound holds for it with q = 1; the cut chain is
then the level chain of a level law on a board with 2L bands (which has L levels on each side),
not L + 1. ∎

**Proof of (c).** For a unit amount at depth m > L, leaving the outside needs at least m moves, so
0 ≤ 1 − m_O(t) ≤ tail(m − 1, Rt) and 0 ≤ m_I(t) ≤ tail(m − 1, Rt); likewise on the inside. Replace
the columns of O_T at the depths m > L by the constant pair (1, 0), those at m < −L by (0, 1),
and keep the 2L + 1 others. The result has rank at most 2L + 3, and the sum of the squares of the
root-mean-square errors of the replaced columns is at most 2·2·Σ_{m>L} tail(m − 1, RT)². By the
theorem of Schmidt (Eckart and Young), Σ_{i>2L+3} σ_i² is at most that. With Tool 2,
4Σ_{j≥L} tail(j, RT)² ≤ 4e^{−2(L+1−eRT)}/(1 − e^{−2}) ≤ ε² when L + 1 ≥ e·RT + ln(2.2/ε); then
σ_{2L+4} ≤ ε, so at most 2L + 3 = 2(L + 1) + 1 singular values exceed ε.

*With paired moves (q = 2)* a unit amount at depth m needs at least ⌈m/2⌉ moves to leave its
side, so the same replacement gives Σ_{i>2L+3} σ_i² ≤ 4Σ_{m>L} tail(⌈m/2⌉ − 1, RT)². Take L = 2K₀:
each value j ≥ K₀ of ⌈m/2⌉ − 1 is taken by two depths m, so the sum is 8Σ_{j≥K₀} tail(j, RT)²
≤ 8e^{−2(K₀+1−eRT)}/(1 − e^{−2}) ≤ ε² when K₀ + 1 ≥ e·RT + ln(3.1/ε) (8/(1 − e^{−2}) = 9.25 ≤ 3.1²).
Then at most 2L + 3 = 4(K₀ + 1) − 1 singular values exceed ε. ∎

**What F1 says.** At a fixed horizon the observer needs a number of numbers that depends on how
many moves an amount can make within the horizon and on the accuracy, not on the number of bands.
It can even be a law of the same kind on a smaller board. The reason is plain: within the horizon
the far bands cannot be told apart from one another. The assumption that carries the whole
statement is that RT stays fixed while n grows.

*Checks:* `check_horizon.py` (the exact core of (b) in rational arithmetic, links and paired moves;
(a), (b), (c) in floating point on random chains; the ranks at 33 to 257 bands; planted errors).

## 2. F2: amounts that arrive late

**The cited inequality (Borwein and Erdélyi, J. reine angew. Math. 476 (1996) 127–142, Theorem
3.2).** For f(t) = a₀ + Σ_{j=1}^{n} a_j e^{λ_j t} with real a_j and λ_j, and a < y < b:
|f′(y)| ≤ (2n − 1)/min(y − a, b − y) · max_{[a,b]}|f|. The prior-art audit read the statement in
the author's copy (`prior_art/transport_check.md`). It is false for complex exponents: cos(ωt)
has two terms and an arbitrarily large derivative.

**Lemma (forecasts without oscillation).** Let ĝ(t) = c·e^{tA}z₀ with A a real r × r matrix whose
eigenvalues are all real. Then for a < y < b, |ĝ′(y)| ≤ (2r − 1)/min(y − a, b − y) · max_{[a,b]}|ĝ|.

*Proof.* ĝ is a sum Σ_i p_i(t)e^{λ_i t} with real λ_i and Σ_i (deg p_i + 1) ≤ r. If every p_i is
constant, ĝ is a sum of at most r real exponentials and the cited inequality applies with n = r
and a₀ = 0. In general, t^d e^{λt} is the limit as η → 0 of a combination of e^{(λ+jη)t}, j = 0..d
(a divided difference), uniformly on [a, b] together with its derivative; so ĝ is such a limit of
sums of at most r real exponentials, and the inequality passes to the limit. ∎

**Proof of (a).** The forecast ĝ of the state satisfies |ĝ − g| ≤ ε on [0, t₁ + t₂], and
0 ≤ g ≤ 1 (the amounts of the pattern are not negative and add up to 1), so max|ĝ| ≤ 1 + ε there, ĝ(t₁) ≥ g(t₁) − ε and ĝ(t₂) ≤ g(t₂) + ε. By the mean value
theorem there is y in (t₁, t₂) with |ĝ′(y)| ≥ (Δ − 2ε)/(t₂ − t₁). On [a, b] = [0, t₁ + t₂] the point
y is at distance at least t₁ from both ends, so by the Lemma |ĝ′(y)| ≤ (2r − 1)(1 + ε)/t₁. ∎

**Proof of (b).** Let X be the walker on depths started at depth m, and τ the first time it is on
the surface row. Until τ it moves on the depths 1..N, one depth toward the surface row at rate a
and one depth away at rate b (not from depth N).

*A free walk.* Let D and U be independent Poisson processes of rates a and b and
Y_u = m + U_u − D_u. Build X from the same two processes, ignoring a ring of U when X is at depth
N. Then X_u ≤ Y_u until τ, so τ ≤ τ_Y, the first time Y is at 0; and X = Y until Y first goes
above N. M_u = Y_u − m + (a − b)u is a martingale with E M_u² = (a + b)u.

*After the window.* P(τ > t₂) ≤ P(Y_{t₂} > 0) = P(M_{t₂} > δm) ≤ (a + b)t₂/(δm)² = (1 + δ)/s²
(Chebyshev). For t ≥ t₂ in the horizon, by the strong Markov property at τ,
g(t) = P(X_t on the outside) ≤ P(τ > t₂) + sup_u P₀(X_u on the outside) = P(τ > t₂) + η₀, where P₀
starts the walker on the surface row and u runs over the horizon. So g(t) ≤ (1 + δ)/s² + η₀.

*η₀ ≤ 1 − π₀.* The chain on depths has one-depth moves, so it is reversible with respect to its
pattern at rest π, and for a reversible chain the probability of being back at the starting state
never falls below its share at rest: P₀(X_u = 0) ≥ π₀. (In the inner product that makes the
chain symmetric, that probability is π₀ Σ_k e^{λ_k u} φ_k(0)², a sum of non-negative terms whose
first is π₀.) So P₀(X_u on the outside) ≤ 1 − π₀ at every time u.

*Before the window.* {τ ≤ t₁} is contained in {Y is at 0 at some time ≤ t₁} ∪ {Y goes above N
before it is at 0}, and the second event is contained in {Y reaches N before 0}. On the first
event M falls to −m + (a − b)u ≤ −δm at some u ≤ t₁, which by Doob's inequality has probability at
most (a + b)t₁/(δm)² ≤ 1/s². The last is the gambler's ruin probability
((a/b)^m − 1)/((a/b)^N − 1) ≤ (b/a)^{N−m}. (b > 0 because the law is irreducible: with b = 0 the
deeper bands could not be reached.) While the walker has not reached the
surface row it is on the outside, so for t ≤ t₁: g(t) ≥ P(τ > t) ≥ P(τ > t₁) ≥ 1 − 1/s² − (b/a)^{N−m}. ∎

**Proof of (c).** By (b) with η₀ ≤ 1 − π₀, g(t₁) − g(t₂) ≥ π₀ − (2 + δ)/s² − (b/a)^{N−m}. Put that
for Δ in (a), with t₁/(t₂ − t₁) = (1 − δ)/(2δ) and
t₁ + t₂ = 2m/(a − b). For a definite constant take s² = 10/π₀, and suppose (b/a)^{N−m} ≤ π₀/8,
ε ≤ π₀/8 and m ≥ 40(a + b)/(π₀(a − b)) (so that δ ≤ ½). Then Δ − 2ε ≥ 3π₀/8 and

    r ≥ ½ + (π₀^{3/2}/76)·√((a − b)m/(a + b)).

Which states are without oscillation: a reversible Markov chain has real rates; a chain with
one-level moves is reversible, so every smaller or coarser board with a law the same all along
the surface, and every level law, qualifies; and a projection of the chain on depths that is
orthogonal in the inner product making it symmetric is again symmetric. ∎

**What F2 says, and how little.** If the horizon is long enough for an amount at depth m to reach
the surface row, the amount on its side stays flat and then falls within a window that is short
compared with the time already elapsed (its width is of the order of √m moves after about m
moves). A state without oscillation with r numbers cannot fall that sharply that late unless r
is of the order of the ratio, √m. The constant proved is small; the statement that matters is
that the bound grows without limit, so F1 is not a statement about all horizons. For states that
oscillate the only bound proved is the logarithmic one of F3 (c), and F4 shows they do far better
than the smaller and coarser boards.

The fixed horizon of F1 and the two crossing times of F2 differ in one respect only: whether RT
stays fixed or grows with n. If bands are added while rates and horizon stay as they are, F1
applies. If the bands are made finer for the same transport, so that a crossing takes the same
time however many bands there are, the rates grow with n, the horizon reaches a fixed share of
the bands, and F2 applies with m proportional to n.

*Checks:* `check_delay.py` (the cited inequality on random and Chebyshev-like sums; the two
estimates of (b) against computed amounts; the fact about reversible chains; the right-hand side
of (a) on computed amounts for 33 to 513 bands; planted errors).

## 3. F3: accuracy per unit amount: tables, and states that may oscillate

Throughout, the law is a law of links the same all along the surface; X is the walker of its
chain on the signed depths −N..N, which moves one depth at a time. Accuracy is per unit amount.

**Proof of (a).** Take two walkers started at x ≤ x′. Let each move by the law, independently of
the other, until they first sit at the same depth, and together from then on. Each is a walker of
the chain. They move one depth at a time and, time being continuous, never both at the same
instant, so the lower cannot pass the upper without first sitting at the same depth. Hence
X_t ≤ X′_t at all times, and for every j: P_x(X_t ≥ j) ≤ P_{x′}(X_t ≥ j). With j = 1 this is the
statement for the outside; the inside is {X_t ≤ −1} and the inequality is reversed.

Write y_t(x) for the outside's amount at time t from a unit amount at x. It does not decrease in
x, so with w_{t,−N} = y_t(−N) and w_{t,j} = y_t(j) − y_t(j − 1) ≥ 0 for j > −N,
y_t(x) = Σ_{j ≤ x} w_{t,j} = Σ_j w_{t,j}·[x ≥ j], and Σ_j w_{t,j} = y_t(N) ≤ 1. For a pattern e this
gives m_O(t) = Σ_x e_x y_t(x) = Σ_j w_{t,j} C_j(e). For the inside, y′_t(x) does not increase in x;
with w′_{t,j} = y′_t(j) − y′_t(j + 1) ≥ 0 (y′_t(N + 1) = 0), y′_t(x) = Σ_{j ≥ x} w′_{t,j} and
[j ≥ x] = 1 − [x ≥ j + 1], so m_I(t) = Σ_j w′_{t,j}(total − C_{j+1}), Σ_j w′_{t,j} = y′_t(−N) ≤ 1. ∎

**Proof of (b).** *The rule.* Let the r readings be z and suppose |c_j·z(δ_x) − [x ≥ j]| ≤ ε for all
j and x, with c_{N+1} = 0. Forecast m_O(t) by Σ_j w_{t,j}(c_j·z) and m_I(t) by
Σ_j w′_{t,j}(total − c_{j+1}·z). For a unit amount at x the errors are Σ_j w_{t,j}(c_j·z − [x ≥ j])
and −Σ_j w′_{t,j}(c_{j+1}·z − [x ≥ j + 1]), each at most ε in absolute value because the weights are
not negative and add up to at most one. By linearity the errors for a pattern are at most
ε‖e‖₁. Nothing in the readings depends on the law or on t.

*The readings.* Number the K = 2N + 1 depths 0..K − 1 and take L with K ≤ 2^L. A dyadic interval
is a set {a·2^l, …, (a + 1)·2^l − 1} inside {0..2^L − 1}; every x lies in exactly L + 1 of them, one
for each l. The set {j, …, 2^L − 1} is the disjoint union of at most L dyadic intervals, its
split S_j (for j = 0, of one). So [x ≥ j] is the number of intervals of S_j that contain x.

Give every dyadic interval I, for each i = 1..r, an independent sign σ_i(I) = ±1 with equal
chances. Let the i-th reading of a unit amount at x be z_i(x) = Σ_{I ∋ x} σ_i(I), and
(c_j)_i = (1/r)Σ_{I ∈ S_j} σ_i(I). Then c_j·z(x) = (1/r)Σ_i Z_i with
Z_i = Σ_{I ∋ x}Σ_{I′ ∈ S_j} σ_i(I)σ_i(I′). The Z_i are independent, each has mean [x ≥ j] (the terms
with I ≠ I′ have mean zero) and |Z_i| ≤ (L + 1)L. By Hoeffding's inequality
P(|c_j·z(x) − [x ≥ j]| ≥ ε) ≤ 2·exp(−rε²/(2L²(L + 1)²)). There are at most K² pairs (j, x); if
r > 2L²(L + 1)²·ln(2K²)/ε² the chance that some pair fails is below one, so some choice of signs
works for all pairs at once. ∎

**Two lemmas for (c).** Both are classical. The first is Lemma 2.2 of Alon, *Perturbed identity
matrices have high rank: proof and applications*, Combin. Probab. Comput. 18 (2009) 3–15, who
calls it well known; the second is the usual bound on the rank of an entrywise power. The proofs
are short and are given.

*Lemma A.* Let S be a real symmetric n × n table with ones on the diagonal and all other entries
at most θ in absolute value. Then rank S ≥ n/(1 + (n − 1)θ²).
*Proof.* Let λ₁, …, λ_ρ be the non-zero eigenvalues, ρ = rank S. Then n = tr S = Σλ_i and
Σλ_i² = tr S² = Σ_{a,b} S_{ab}² ≤ n + n(n − 1)θ². By Cauchy and Schwarz n² ≤ ρ·Σλ_i². ∎

*Lemma B.* If A has rank r, the table of the k-th powers of its entries has rank at most
C(r + k − 1, k).
*Proof.* A_{ab} = Σ_{i ≤ r} u_i(a)v_i(b), so A_{ab}^k is a sum, over the C(r + k − 1, k) monomials of
degree k in r variables, of (a function of a) times (a function of b). ∎

**Proof of (c).** Put v = a − b, s = 6, x_j = jΔ for j = 1..p + 1 (p = ⌊M/Δ⌋ − 1, so p + 1 = ⌊M/Δ⌋),
and t_k = (x_k + Δ/2)/v for k = 1..p. All x_j ≤ M ≤ N and all t_k < M/v. With
δ_j = s·√((a + b)/(v·x_j)): δ_j x_j = s·√((a + b)x_j/v) ≤ s·√((a + b)M/v) ≤ Δ/2, and δ_j ≤ ½ because
x_j ≥ Δ ≥ 144(a + b)/v (which is where M ≥ 144(a + b)/v is used). So for j > k,
t_k ≤ (x_j − Δ/2)/v ≤ (1 − δ_j)x_j/v, and for j ≤ k, t_k ≥ (x_j + Δ/2)/v ≥ (1 + δ_j)x_j/v. Write
G_{kj} for the outside's amount at time t_k from a unit amount at depth x_j. By F2 (b):

    G_{kj} ≥ 1 − η₁ for j > k,     0 ≤ G_{kj} ≤ η₂ for j ≤ k,
    η₁ = 1/36 + (b/a)^{N−M} ≤ 0.0478,     η₂ = η₀ + 1.5/36 ≤ 0.0917.

Let B_{kj} = G_{k,j+1} − G_{kj} for j, k = 1..p: a table of size p. On the diagonal
B_{kk} ≥ 1 − η₁ − η₂; off it both terms lie in [1 − η₁, 1] (j > k) or both in [0, η₂] (j < k), so
|B_{kj}| ≤ max(η₁, η₂).

Now let a scheme with r numbers forecast the outside's amount with accuracy ε on [0, M/v]. Its
forecasts G̃_{kj} are within ε of G_{kj}, and G̃ = (rule at t_k)·(the r numbers of the unit amount
at x_j) has rank at most r. So B̃_{kj} = G̃_{k,j+1} − G̃_{kj} has rank at most r, diagonal at least
β = 1 − η₁ − η₂ − 2ε ≥ 0.8205 and other entries at most max(η₁, η₂) + 2ε ≤ 0.1317 in absolute
value. Divide each row by its diagonal entry: B′ has ones on the diagonal, other entries at most
0.1317/0.8205 = 0.1605 < θ = 0.161, and rank at most r. For k ≥ 1 let H be the table of the k-th
powers of the entries of B′ and S = (H + Hᵀ)/2. S is symmetric with ones on the diagonal and
other entries below θ^k; by Lemma B its rank is at most 2·C(r + k − 1, k); by Lemma A it is more
than p/(1 + (p − 1)θ^{2k}). That is the inequality of the statement.

*The branch k = 1:* 2r > p/(1 + (p − 1)θ²), and θ² ≤ 0.026, so r > p/(2 + 0.052(p − 1)) ≥ p/4 for
p ≤ 39. This is the branch that gives a number at sizes one can compute (p = 9, r ≥ 4 at 20,021
bands); beyond p = 39 it stops growing.
*The branch k = ⌈ln p/(2 ln(1/θ))⌉:* then θ^{2k} ≤ 1/p, the right-hand side exceeds p/2, and
C(r + k − 1, k) ≤ 2^{r+k−1} gives r + k − 1 > log₂p − 2. Since θ ≤ ¼, k ≤ (log₂p)/4 + 1, so
r ≥ (3/4)log₂p − 2. This is the branch that grows without limit; at p = 9 it gives 0.38. ∎

Alon's theorem in the paper cited (for a table with diagonal at least ½ and other entries at
most θ, 1/(2√n) ≤ θ < ¼: rank at least c·log n/(θ² log(1/θ))) gives the same growth with a better
dependence on θ and an unnamed constant.

**On (d).** Computed only. The reviewer found the edge (`reviews/adversary/attack_order_edge.py`,
and Massey's criterion for a chain to keep order, checked exactly in `attack_misc.py`): with the
same totals at every depth, order is kept when the total of the paired move toward the surface
row does not exceed the total of the single move toward it, and is lost as soon as it does.

**Proof of (e).** Let R₂ be twice the largest total rate out of a depth and P = I + W/R₂, where W
is the chain on the depths. P is the step of a walker that moves one depth at a time and stays
where it is with chance at least ½. Let h be the reading "how much is on the outside" and
y_j = hP^j, so that by Tool 1 the outside's amount at time t from a unit amount at x is
Σ_j pois_j(R₂t)·y_j(x).

*Step 1: the y_j vary little.* For every x, Σ_j |y_{j+1}(x) − y_j(x)| ≤ V = 1 + π₀^{−1/2}. The
walker's step is reversible with respect to the pattern at rest π, so in the inner product
⟨f, g⟩ = Σ_x π_x f(x)g(x) it has an orthonormal basis of eigenvectors φ_k, with eigenvalues λ_k
in [0, 1] (because R₂ is twice the largest rate). For a walker started on the surface row,
u_j := y_j(0) = Σ_k λ_k^j φ_k(0)⟨φ_k, h⟩, hence
Σ_j |u_{j+1} − u_j| ≤ Σ_k |φ_k(0)|·|⟨φ_k, h⟩|·Σ_j λ_k^j(1 − λ_k) ≤ (Σ_k φ_k(0)²)^{1/2}(Σ_k ⟨φ_k, h⟩²)^{1/2}
= π₀^{−1/2}·π(O)^{1/2}. For a walker started at x on the outside, let τ be its first step on the
surface row and f_i the chance that τ = i. Then y_j(x) = P(τ > j) + Σ_{i ≤ j} f_i u_{j−i}: the first
term falls from 1 and so has variation at most 1; the second is a mixture of shifted copies of u
and has variation at most that of u. For x on the inside only the second term is present. The
same holds for the inside's reading.

*Step 2: a mixture of damped oscillations.* Put J = ⌈e·R₂T + ln(2/ε)⌉, d_j(x) = y_j(x) − π(O) for
j < J, and D_x(θ) = Σ_{j<J} d_j(x)e^{−ijθ}. Dropping the terms with j ≥ J changes the amount by at
most tail(J − 1, R₂t) ≤ ε/2 on [0, T]. For what is kept, d_j(x) = (1/2π)∫ D_x(θ)e^{ijθ}dθ and
Σ_j pois_j(R₂t)e^{ijθ} = e^{λ(θ)t} with λ(θ) = R₂(e^{iθ} − 1), so

    g̃_x(t) := π(O) + Σ_{j<J} pois_j(R₂t)·d_j(x) = π(O) + (1/2π)∫_{−π}^{π} D_x(θ)·e^{λ(θ)t} dθ.

Each e^{λ(θ)t} is a damped oscillation: its size is e^{−R₂t(1 − cos θ)} ≤ 1. The weight is bounded
in two ways: |D_x(θ)| ≤ J because |d_j| ≤ 1; and, summing by parts with
S_j = Σ_{l ≤ j} e^{−ilθ} (here i is the imaginary unit), |S_j| ≤ 1/|sin(θ/2)|,
D_x = Σ_{j<J−1}(d_j − d_{j+1})S_j + d_{J−1}S_{J−1}, so |D_x(θ)| ≤ (V + 1)/|sin(θ/2)| ≤ π(V + 1)/|θ|.
Let B(θ) = min(J, π(V + 1)/|θ|). Then |D_x| ≤ B, and Γ := (1/2π)∫B is (V + 1)(1 + ln(J/(V + 1)))
when J > V + 1 and J when J ≤ V + 1 (then B = J on the whole interval; the first formula is wrong
there, as the reviewer's second look found).

*Step 3: sampling.* Draw angles θ_1, …, θ_r independently with density B/(2πΓ). For a unit
amount at x let the k-th number be a_k(x) = Γ·D_x(θ_k)/B(θ_k), so |a_k(x)| ≤ Γ; let it follow
da_k/dt = λ(θ_k)a_k; and forecast the outside's amount by π(O)·(total) + (1/r)Σ_k Re a_k(t). At
each t the r terms are independent, lie in [−Γ, Γ] and have mean g̃_x(t) − π(O), so by Hoeffding's
inequality the forecast is within ε/4 of g̃_x(t) except with chance 2·exp(−rε²/(32Γ²)). The
forecast changes at a rate of at most 2R₂Γ and g̃ at most 2R₂, so if they are within ε/4 at the
points of a grid of times with spacing ε/(8R₂(Γ + 1)) they are within ε/2 on all of [0, T]. The
grid has at most 8R₂T(Γ + 1)/ε + 2 points, and there are 2K pairs (starting depth, side). If
r > 32Γ²·ln(4K(8R₂T(Γ + 1)/ε + 2))/ε², the chance that some pair fails at some grid point is
below one, so some choice of angles works for all. With step 2 the error is at most ε.

The state has, for each side, r complex numbers (2r real ones), and the total: 4r + 1 numbers.
Its law is linear and its own: each pair turns and shrinks at its rate λ(θ_k), whose real part is
−R₂(1 − cos θ_k) ≤ 0; the total stays. The numbers of a pattern are the sums of those of its
unit amounts, and the forecast is one fixed reading. ∎

**On (f).** The proofs of F1 (b), (c), F2 and F3 (a), (b), (c), (e) use only the chain on the
depths, and only that it moves one depth at a time (F2 (b), (c) and F3 (c) also that its totals
on the outside are the same at every depth). The chain on the levels of a level law of I9 is of
that form.

**What F3 says.** Because amounts keep their order, everything the two amounts will ever do is a
mixture of the cumulative amounts, and a table of cumulative amounts can be stored approximately
in very few numbers. So if nothing is asked but forecasts, the cost per unit amount grows at most
like a power of log n, at any horizon. The same is true of a state that runs by itself, on a
finite horizon, provided it is allowed to oscillate and the surface row keeps a share at rest
that does not shrink as bands are added (V = 1 + π₀^{−1/2} enters the bound squared; with no net
transport π₀ = 1/(2N + 1) and the bound is worse than the exact state at every size): the
amounts are mixtures of damped oscillations, and a sample of those is a small state. Both
constructions are statements about growth only: each is worse than the exact state at every size
one could compute. Nor is the cost bounded: with steady transport toward a surface row that
keeps what it receives, the forecasts at the times between crossings tell the starting depths
apart, and no fixed number of numbers can do that for ever more depths. Together with F2, for
those laws and on boards large enough: a state without oscillation costs more than one that may
oscillate (√n against a power of log n). That says nothing about laws of amounts in general: a
Markov state that is not reversible can oscillate (three places in a ring have complex rates),
and nothing is proved about those.

*Checks:* `check_encoding.py` (order kept and the mixture, on random chains; the dyadic split,
exactly; random-sign readings on 16 positions, the forecasts they give and the count of the
union bound; Lemmas A and B on examples, Lemma A where it is attained; the two consequences of
(c) for every table size up to 2000; the table of (c) on a computed law with 20,021 bands; the
edge where order fails with paired moves; the mixture of damped oscillations, its bounds on
chains that settle fast and on chains that settle slowly, the value of Γ on short horizons, and
a sampled state; planted errors).

## 4. F4: the computations

All of it is floating point and none of it is a proof. Every number is the least at which one
construction succeeds: an upper bound on the least for its kind. What each construction is:

- *Forecast table, mean-square-best* (`compare_states.py`). The trajectories of the two amounts
  from a unit amount at each depth are sampled on a time grid; the first r right singular vectors
  of the resulting table (the finite-horizon observability operator) are the r readings, and the
  rule is the least-squares one. The number reported is the least r for which the worst error
  over depths and times is at most ε.
- *Forecast table fitted for the worst case* (`worst_case_table.py`). Starting from those
  readings, the rule (for fixed readings) and the readings (for a fixed rule) are refitted in
  turn so as to make the largest error least; each fit is a linear programme. It needs about
  half as many numbers as the mean-square-best table at 17 bands and about a third at 129.
- *Projected state* (`compare_states.py`). The readings obey dη/dt = ηQ. Restricting that law to
  the span of the first r mean-square directions (an orthogonal projection in the Euclidean
  coordinates of the depth numbers) gives a state that runs by itself with r numbers. Its rates
  come out complex: it oscillates. It is not a law of amounts.
- *Fitted state* (`fitted_state.py`). The projected law is kept; how a pattern is turned into the
  r numbers, and the one fixed reading that gives the forecasts, are fitted for the worst case in
  the same way. It remains a state: nothing is chosen afresh at later times.
- *Weighted projection* (`states_without_oscillation.py`; the reviewer's). The same directions,
  projected orthogonally for the inner product in which the chain is symmetric. Its rates are
  real: a state without oscillation that is not a law of amounts.
- *Calibrated coarser board* (`states_without_oscillation.py`; the reviewer's). A law of links
  the same all along the surface on fewer bands: the first K depths of each side keep the true
  totals; beyond them g depths are merged into one level, with totals chosen so that both the
  drift and the spread per unit time match; a deep amount is split between the two neighbouring
  levels. A Markov state of the same kind.
- *The first family of coarser boards* (`compare_states.py`). g depths merged everywhere, the
  totals divided by g. It has g times too much spread and is coarse next to the surface row, and
  needs nearly all the numbers of the exact state. The first version of this page took that for
  a fact about coarser boards; the reviewer showed it is a fact about this family (finding 1).
- *Smaller board.* The cut chain of F1 (b).
- *Table F* lists, for the same laws and horizons, how many singular values of the observability
  operator exceed 0.1 and 0.01: the mean-square count of section 0 of the statements.

Two classical facts bear on these numbers without proving anything about them (`PRIOR_ART.md`).
The time to pass through k stages of a Markov chain cannot be sharper than that of k equal
stages (Aldous and Shepp): for a front that arrives after m moves with a spread of the order of
√m this points to a number of stages proportional to m for a Markov state, about m/3 for the
law of the tables, which is consistent with the calibrated coarser board and does not say that
no Markov state can do better. And distributions that are not laws of amounts can be far sharper
than Markov ones of the same size (concentrated matrix-exponential distributions).

## 5. Summary

| | Statement | Status | Check |
|---|---|---|---|
| F1 | fixed horizon: at most about 2(e·RT + ln(1/ε)) numbers, whatever n; a smaller board suffices | proved | `check_horizon.py` |
| F2 | amounts that arrive late: a state without oscillation needs of the order of √m numbers | proved, with the inequality of Borwein and Erdélyi | `check_delay.py` |
| F3 | accuracy per unit amount: a forecast table, and a state that may oscillate, cost at most a power of log n at any finite horizon; no scheme has a bounded cost at a crossing horizon when the surface row keeps what it receives | proved; (b) and (e) with Hoeffding's inequality | `check_encoding.py` |
| F4 | the numbers at the sizes one can compute | computed | `compare_states.py`, `worst_case_table.py`, `fitted_state.py`, `states_without_oscillation.py` and their tables |
| F5 | the paired-move results of the second part | audit | `audit_paired.py` |
| F6 | prior art | audit | `PRIOR_ART.md` |
