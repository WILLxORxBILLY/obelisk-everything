# When the cone's surface summary is a state: the derivation

**tracker #226.** Agent-written, 2026-11-14 (worker session, branch
`claude/obelisk-breakthrough-ff14e7`). Every statement of `STATEMENTS.md` with its proof, written
to be checked by a reader who has not seen the rest of the run.

Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory. These are theorems about stated encodings: the records' lattice of places (record C-072),
laws in which neighbouring places exchange, laws in which places answer only the surface, and one
continuum identity. No law is chosen, nothing is adopted, and nothing here gives a meaning to any
word of his.

The exact checkers are in `VERIFICATION/`; each statement below names the check that covers it.
Eight small theorems are also proved in Lean, in one standalone file,
`VERIFICATION/SurfaceStateLemmas.lean` (not part of the repository's Lean build; `sh leanc.sh`
compiles it); the classification theorems themselves are not formalised.

After the proofs were written they were audited line by line by an independent reviewer
(`reviews/proof_review.md`), which found no step that makes a theorem's main statement false and
nine things to change; all nine are applied in this version (`review.md` lists them). Sections
1.1 (Theorem 1b), 1.6, 1.8, 4 and 5 were written after the blind review of the statements. What
changed after that audit was rechecked (`reviews/recheck_proofs.md`: no step found that makes a
theorem false; six findings on wording, applied here). Sections 5.3 and 6 were added after the
recheck and were given a closing check of their own (`review.md`, section 6).

## 0. What is asked, and the one known fact it rests on

**A picture first.** Think of the places outside the cone as a triangular board of squares. Each
square holds an amount. In the records' encoding the surface is read as a short list of numbers
off the board, one number per band (the readings of record C-072). *Before*: the records know some laws of change on the board under
which that short list can be forecast from itself, and some under which it cannot. *After*: for
each of the records' ways of reading the board, and within a stated class of laws, every law
under which the list forecasts itself is written down, and it is shown there are no others in
that class.

**Definitions** (as in `STATEMENTS.md`). n ≥ 2 bands 0..n−1, band 0 next to the top point. Places
(i, j), 0 ≤ j ≤ i ≤ n−1; i the down cell, j the across cell; surface places have i = j. Links join
places differing by one in one index. A *medium* gives a real rate r(x→x′) to each ordered pair
of linked places and a real removal rate κ(x) to each place; its law on patterns e is

    de(x)/dt = Σ_{x′~x} [ r(x′→x) e(x′) − r(x→x′) e(x) ] − κ(x) e(x),         written de/dt = Q e.

*Conserving*: κ = 0. *Admissible*: every r ≥ 0 and κ ≥ 0. The readings are linear maps Λ from
patterns to Rⁿ: dn_k = Σ_{j≤k} e(k, j), ac_k = Σ_{i≥k} e(i, k), Two points with split w,
T^w = w·dn + (1−w)·ac, and the flat Shadow S_k = Σ_{j≤k≤i} e(i, j). A reading Λ is *a state for
the medium* when d(Λe)/dt = M·Λe along every solution, for some matrix M.

**Lemma 0 (the criterion; known).** For linear Λ and Q the following are the same: (a) Λ is a
state for Q; (b) Q carries the kernel of Λ into itself; (c) for every c ∈ Rⁿ there is c̃ ∈ Rⁿ with
Qᵀ(Λᵀc) = Λᵀc̃. If the rate of change of Λe is any function of Λe alone, (b) holds.

*Proof.* (b)⇒(a): put M(Λe) = ΛQe; (b) makes this well defined on the range of Λ; extend
linearly. (a)⇒(b): if Λk = 0 then ΛQk = MΛk = 0. (a)⇔(c): transpose ΛQ = MΛ, with c̃ = Mᵀc. Last
sentence: if ΛQe = Ψ(Λe) then for Λk = 0, ΛQk = Ψ(0) = ΛQ0 = 0. ∎

This is lumpability of a chain (see `reviews/prior_art.md`); tracker #225 formalises it. It is
used below and not claimed.

**Fields.** For c ∈ Rⁿ write g_c = Λᵀc, a number at every place, so that c·Λe = Σ_x g_c(x) e(x).
From the law, for any field g,

    (Qᵀg)(x) = Σ_{x′~x} r(x→x′) ( g(x′) − g(x) ) − κ(x) g(x).                                (0.1)

By Lemma 0(c): **Λ is a state exactly when Qᵀ carries the fields g_c to fields g_c̃.** All of
section 1 is this condition worked out.

Δ⁺_k and Δ⁻_k denote the linear functionals c ↦ c_{k+1} − c_k and c ↦ c_{k−1} − c_k on Rⁿ
(defined when the index exists).

## 1. Neighbouring places exchange (one flat slice)

### 1.1 Two points (S1)

**A picture first.** A place is two cast points on the surface, one where its arm down lands and
one where its arm across lands. The Two-points reading counts, band by band, how many cast points
sit there (weighted by the split). *Before*: the records show that if both cast points wander by
one common rule, and a place whose two cast points coincide moves twice as readily, the count
forecasts itself. *After*: that is the only way, apart from one extra freedom: when the two cast
points are on neighbouring bands they may be drawn together, or held apart, at any rate, as long
as either one jumping onto the other is equally likely in the weighted sense below.

**Theorem 1.** Let n ≥ 2, 0 < w < 1. T^w is a state for a conserving medium if and only if there
are real numbers p_0..p_{n−2}, q_1..q_{n−1}, θ_0..θ_{n−2} (put p_{n−1} = q_0 = 0) with

- (a) at (k, k): r→(k+1, k) = p_k/w, r→(k, k−1) = q_k/(1−w);
- (b) at (i, j), i > j: r→(i+1, j) = p_i, r→(i, j−1) = q_j;
- (c) at (i, j), i ≥ j+2: r→(i−1, j) = q_i, r→(i, j+1) = p_j;
- (d) at (j+1, j): r→(j, j) = q_{j+1} + (1−w)θ_j, r→(j+1, j+1) = p_j + wθ_j.

Then dT^w_k/dt = p_{k−1}T^w_{k−1} + q_{k+1}T^w_{k+1} − (p_k + q_k)T^w_k. The closing media form a
linear space of dimension 3(n−1).

*Proof.* The field of T^w is g_c(i, j) = w c_i + (1−w) c_j, and g_c(k, k) = c_k, so c ↦ g_c is
one to one.

*Surface places.* From (k, k) the moves are to (k+1, k) and to (k, k−1), along which g_c changes
by wΔ⁺_k c and (1−w)Δ⁻_k c. By (0.1),

    (Qᵀg_c)(k, k) = p_k Δ⁺_k c + q_k Δ⁻_k c,   with p_k := w·r((k,k)→(k+1,k)), q_k := (1−w)·r((k,k)→(k,k−1)).

If T^w is a state, Qᵀg_c = g_c̃, and evaluating at (k, k) gives c̃_k = p_kΔ⁺_k c + q_kΔ⁻_k c =: (Lc)_k.
So c̃ = Lc is forced, and (a) is the definition of p and q.

*Places off the surface.* At (i, j) with i > j, along the four moves g_c changes by wΔ⁺_i c,
wΔ⁻_i c, (1−w)Δ⁺_j c, (1−w)Δ⁻_j c. The condition (Qᵀg_c)(i, j) = g_{Lc}(i, j) = w(Lc)_i + (1−w)(Lc)_j
reads

    w(r_{i+} − p_i)Δ⁺_i + w(r_{i−} − q_i)Δ⁻_i + (1−w)(r_{j+} − p_j)Δ⁺_j + (1−w)(r_{j−} − q_j)Δ⁻_j = 0     (1.1)

as a functional of c, where r_{i±}, r_{j±} are the four rates at (i, j). (If i = n−1 there is no
move i+, and p_{n−1} = 0; if j = 0 there is no move j−, and q_0 = 0; those terms are absent.)

If i ≥ j+2 the functionals in (1.1) that exist are linearly independent. Indeed in a vanishing
combination αΔ⁺_i + βΔ⁻_i + γΔ⁺_j + δΔ⁻_j the coordinate c_{i+1} occurs only in the first and
c_{j−1} only in the last, so α = δ = 0; then c_i occurs only in βΔ⁻_i (since j+1 < i), so β = 0,
and γ = 0. Hence r_{i+} = p_i, r_{i−} = q_i, r_{j+} = p_j, r_{j−} = q_j: (b) and (c).

If i = j+1 then Δ⁻_i = −Δ⁺_j, and Δ⁺_{j+1}, Δ⁺_j, Δ⁻_j (those that exist) are independent by the
same argument. (1.1) becomes r_{i+} = p_{j+1}, r_{j−} = q_j and
w(r_{i−} − q_{j+1}) = (1−w)(r_{j+} − p_j). Calling the common value w(1−w)θ_j gives (d), and the
rest of (b).

*Converse.* If (a) to (d) hold, the computations above read backwards give Qᵀg_c = g_{Lc} at every
place.

*The law.* d(c·T^w)/dt = Σ_x (Qᵀg_c)(x)e(x) = (Lc)·T^w for every c, so dT^w/dt = LᵀT^w, which is
the stated formula. *Dimension.* The map (p, q, θ) ↦ medium is linear and one to one (p and q are
read off the surface rates, θ_j off r((j+1, j)→(j, j))). ∎

*Checks:* `check_exchange.py` S1 (the solution space, computed exactly, equals the family for
w = 1/2, 1/3, 3/4 and n = 2..8; the law's matrix; two planted errors).

**Remarks.** (1) θ = 0, w = 1/2 is the records' fold (C-072 item 5): both cast points move by one
law, a surface place at double rate. Sufficiency of that case is C-072 item 6. (2) Admissibility
is p, q ≥ 0, q_{j+1} + (1−w)θ_j ≥ 0, p_j + wθ_j ≥ 0. (3) The theorem is unchanged if every rate is
allowed to depend on time and on the reading itself, provided the patterns considered fill a
neighbourhood within each set of equal reading (as positive patterns do): see 1.6.

**What is known and what is not** (`reviews/prior_art.md`). With w = 1/2 and θ = 0 the law is two
walkers that move independently by one law, looked at without labels; the doubled rate at a
surface place is only that two walkers stand there and either can step; and it is textbook that
the count of walkers per site then obeys the one-walker law. The contact freedom contains known
systems too: θ chosen so that the two never share a site is two-particle symmetric exclusion, and
θ > 0 with symmetric rates is the two-particle inclusion process, both known to have a closed
one-point law. What the prior-art pass did not find published is the converse, that these and
the family θ are all there is for two particles with rates that vary from cell to cell and sites
that may be shared, and the case of an uneven split. That converse is elementary (the proof
above), so "not found" is the most that is claimed.

**Theorem 1b (S1b: removal allowed).** Let n ≥ 6, 0 < w < 1. T^w is a state for a medium with
removal if and only if the rates are as in Theorem 1 and κ is the same at every place.

*Proof.* With removal, (0.1) has the extra term −κ(x)g_c(x). At a surface place this gives
c̃_k = (Lc)_k − κ_kc_k with κ_k := κ(k, k). At (i, j) with i > j the condition (1.1) gains the
terms −(κ(i, j) − κ_i)·w c_i − (κ(i, j) − κ_j)·(1−w) c_j. If i ≥ j+3, the functionals Δ⁺_i, Δ⁻_i,
Δ⁺_j, Δ⁻_j, c_i, c_j (those that exist) involve the six coordinates c_{j−1}, c_j, c_{j+1}, c_{i−1},
c_i, c_{i+1}, all different, and are independent; so the rates are as before and
κ(i, j) = κ_i = κ_j. Hence κ_i = κ_j whenever i − j ≥ 3. For n ≥ 6 this ties all of κ_0..κ_{n−1}
together (0 with 3, 4, 5, …; 1 with 4, 5, …; 2 with 5, …), to a common value κ₀, and κ(i, j) = κ₀
for i ≥ j+3. If i = j+2 or i = j+1, the functionals Δ⁺_i and Δ⁻_j drop out first, as in Theorem 1:
each contains a coordinate (c_{i+1}, c_{j−1}) that no other functional of the condition contains,
so their coefficients vanish. If i = j+2 the only relation among Δ⁻_i, Δ⁺_j, c_i, c_j is Δ⁻_i − Δ⁺_j + c_i − c_j = 0,
with coefficients (1, −1, 1, −1); the condition's coefficients on c_i and c_j are −w(κ(i, j) − κ₀)
and −(1−w)(κ(i, j) − κ₀), which have the same sign, so both vanish and the rates are as before.
If i = j+1 the only relation is Δ⁺_j − c_{j+1} + c_j = 0, and the same sign argument gives
κ(j+1, j) = κ₀ and (d). The converse is direct: a removal equal everywhere multiplies every
pattern by a common factor. ∎

For 2 ≤ n ≤ 5 the surface removals are not all tied and there are further solutions (the closing
spaces have dimensions 5, 9, 12, 14). So on a lattice of six bands or more, **Two points can be a
state only if nothing is taken at the surface that is not taken equally everywhere.**

*Check:* `check_exchange.py` S1b (n = 2..8).

### 1.2 The even split and half cells go together; the 45° condition (S2, S3)

**Corollary 1a (S2).** Let n ≥ 3 and take a conserving medium with positive numbers p^d, q^d,
p^a, q^a, α, β: off the surface r→(i+1, j) = p^d_i, r→(i−1, j) = q^d_i, r→(i, j+1) = p^a_j,
r→(i, j−1) = q^a_j; at (k, k), r→(k+1, k) = αp^d_k and r→(k, k−1) = βq^a_k. Then T^w is a state
if and only if p^d = p^a, q^d = q^a, α = 1/w, β = 1/(1−w). A pattern positive at every place is
in detailed balance if and only if α = β.

*Proof.* Suppose T^w is a state and take p, q, θ as in Theorem 1. By (b), using the place (i, 0)
for 1 ≤ i ≤ n−2 and the place (n−1, j) for 1 ≤ j ≤ n−2: p_i = p^d_i and q_j = q^a_j there. By
(a): p_k = wαp^d_k and q_k = (1−w)βq^a_k for all k. Since n ≥ 3 there is a k with 1 ≤ k ≤ n−2,
and positivity gives wα = 1 and (1−w)β = 1; then p = p^d and q = q^a at every index. By (c), from
(i, 0) with i ≥ 2 and (n−1, j) with j ≤ n−3: q^d_i = q_i = q^a_i for i ≥ 2 and p^a_j = p_j = p^d_j
for j ≤ n−3. By (d) at (j+1, j): q^d_{j+1} = q^a_{j+1} + (1−w)θ_j and p^a_j = p^d_j + wθ_j. For
j ≥ 1 the first already holds without θ, so θ_j = 0 and p^a_j = p^d_j; for j = 0 the second
already holds (n ≥ 3), so θ_0 = 0 and q^d_1 = q^a_1. The converse is Theorem 1 with θ = 0.

*Detailed balance.* Let μ^d, μ^a be positive with μ^d_{i+1}/μ^d_i = p^d_i/q^d_{i+1} and
μ^a_{j+1}/μ^a_j = p^a_j/q^a_{j+1}. Off the surface, balance on every link holds exactly for
π(i, j) = μ^d_iμ^a_j (up to a factor), and the places off the surface are connected by such
links. Balance on the link (k, k)—(k+1, k) gives π(k, k)αp^d_k = μ^d_{k+1}μ^a_kq^d_{k+1}, that is
π(k, k) = μ^d_kμ^a_k/α; on the link (k, k)—(k, k−1) it gives π(k, k) = μ^d_kμ^a_k/β. A surface
place with 1 ≤ k ≤ n−2 has both links, so α = β; conversely α = β makes both hold. ∎

So: with whole cells (α = β = 1) no split gives a state (1/α + 1/β would have to be 1); with half
cells (α = β = 2) the even split and only it; and a state together with detailed balance forces
half cells, the even split and one profile. For n = 2 this fails as stated: with whole cells and
every rate one the even split is a state, by a law of another form (p_0 = q_1 = 1/2, θ_0 = 1), which is the hand
computation recorded in C-072, corrections 2. That record leaves open "whether the added arrivals
with whole cells obey some other law of their own on three or more cells"; by Corollary 1a they
do not.

**Corollary 1b (S3).** For n ≥ 2 and s > 0, take down links at rate 1 and across links at rate s,
both directions, surface places at double rate. T^{1/2} is a state exactly when s = 1.

*Proof.* n ≥ 3: Corollary 1a with p^d = q^d = 1, p^a = q^a = s, α = β = 2. n = 2: Theorem 1 at
w = 1/2 needs p_0 = 1, q_1 = s (from (a)) and, at (1, 0), 1 = s + θ_0/2 and s = 1 + θ_0/2, so
s = 1. ∎

Record C-085 item 4 has: for a cone of slope k with depth weighted by c, a medium whose rate on a
link is one over the link's length squared (a definition, not derived) has across-to-down ratio
s = k²/c. So for that medium the even-split reading is a state exactly when the rates on the two
kinds of link agree, which is the third of the four conditions of the approved text's item 5,
that is k² = c, and with height and horizontal distance in one unit, 45°. This is a corollary of
Theorem 1, not a further independent condition; like the four it is in one slice and says nothing
about what the 45° means.

*Checks:* `check_exchange.py` S2, S3 (both directions, near misses, n = 2, one planted error).

### 1.3 The flat Shadow (S4)

**A picture first.** Under the flat Shadow a place is its stretch of surface, from one cast point
to the other, and the reading counts, band by band, how many stretches lie over it. *Before*: the
overnight run found that under the records' conserving exchange nothing hidden from the Shadow
stays hidden, and that a shifted rate profile helps for patterns that avoid the surface. *After*:
the Shadow reading forecasts itself exactly when the two ends of every stretch wander by one
common rule along the cut points between bands, and a stretch one band long is removed at the
very rate at which its two ends would meet (besides this, a removal equal at every place and one
contact number for each pair of neighbouring bands are allowed). Apart from the law in which
nothing moves, no law with non-negative rates that keeps the total can do it.

It is convenient to name a place by its cut points: (i, j) is the stretch from cut point a = j to
cut point b = i+1, with 0 ≤ a < b ≤ n; the surface places are b = a+1.

**Theorem 2.** Let n ≥ 2. S is a state for a medium with removal if and only if there are real
P_0..P_{n−1}, Q_1..Q_n, κ₀, θ_0..θ_{n−2} with, at (i, j): r→(i+1, j) = P_{i+1}, r→(i, j−1) = Q_j;
for i ≥ j+2, r→(i−1, j) = Q_{i+1}, r→(i, j+1) = P_j, κ = κ₀; for i = j+1, r→(j, j) = Q_{j+2} + θ_j,
r→(j+1, j+1) = P_j + θ_j, κ = κ₀ − θ_j; for i = j, κ(j, j) = κ₀ + P_j + Q_{j+1}. Then
dS_a/dt = P_a(S_{a−1} − S_a) + Q_{a+1}(S_{a+1} − S_a) − κ₀S_a with S_{−1} = S_n = 0. The closing
media form a linear space of dimension 3n (n ≥ 3; 5 for n = 2).

*Proof.* The field of S is h_c(a, b) = Σ_{k=a}^{b−1} c_k, and h_c(a, a+1) = c_a, so c ↦ h_c is one
to one. Write u⁺, u⁻ for the rates of the moves b→b+1 (needs b ≤ n−1) and b→b−1 (needs b−1 > a),
v⁺, v⁻ for a→a+1 (needs a+1 < b) and a→a−1 (needs a ≥ 1), all at the place (a, b). Along them h_c
changes by c_b, −c_{b−1}, −c_a, c_{a−1}. By (0.1),

    (Qᵀh_c)(a, b) = u⁺c_b − u⁻c_{b−1} − v⁺c_a + v⁻c_{a−1} − κ(a, b) Σ_{k=a}^{b−1} c_k.                     (1.2)

*Surface places.* At (a, a+1) only b→b+1 and a→a−1 exist, so
(Qᵀh_c)(a, a+1) = U_ac_{a+1} + W_ac_{a−1} − κ_ac_a, with U_a := u⁺(a, a+1) (U_{n−1} := 0),
W_a := v⁻(a, a+1) (W_0 := 0), κ_a := κ(a, a+1). If S is a state then c̃_a equals this; call it (Nc)_a.

*Other places.* For b − a ≥ 2 the condition is (1.2) = Σ_{k=a}^{b−1}(Nc)_k. The c_k are free
coordinates, so compare coefficients:

- c_{a−1} (if a ≥ 1): v⁻ = W_a;  c_b (if b ≤ n−1): u⁺ = U_{b−1};
- c_a: −v⁺ − κ = −κ_a + W_{a+1};  c_{b−1}: −u⁻ − κ = −κ_{b−1} + U_{b−2};
- c_k with a < k < b−1 (only when b − a ≥ 3): −κ = U_{k−1} − κ_k + W_{k+1}.

Put P_b := U_{b−1} (1 ≤ b ≤ n−1) and Q_a := W_a (1 ≤ a ≤ n−1). The last line says that
κ_k − P_k − Q_{k+1} (1 ≤ k ≤ n−2) equals κ(a, b) for every place having k strictly inside. A place
(k−1, k+3) has both k and k+1 inside, so these numbers are all equal; call the common value κ₀
(for n = 3 there is one such number; for n = 2 none, and κ₀ may be any real number). So
κ(a, b) = κ₀ whenever b − a ≥ 3, and κ_k = κ₀ + P_k + Q_{k+1} for 1 ≤ k ≤ n−2. Define
P_0 := κ_0 − Q_1 − κ₀ and Q_n := κ_{n−1} − P_{n−1} − κ₀; then κ_k = κ₀ + P_k + Q_{k+1} for all
0 ≤ k ≤ n−1. The lines for c_a and c_{b−1} now give, for b − a ≥ 3, v⁺ = P_a and u⁻ = Q_b, and for
b = a+2, with θ_a := κ₀ − κ(a, a+2), v⁺ = P_a + θ_a and u⁻ = Q_{a+2} + θ_a. Translating (a, b) =
(j, i+1) gives the statement. The converse is the same computation read backwards.

*The law.* dS/dt = NᵀS with N_{a,a+1} = P_{a+1}, N_{a,a−1} = Q_a, N_{aa} = −(κ₀ + P_a + Q_{a+1}),
which is the stated formula. *Dimension.* For n ≥ 3 the parameters are read off the medium (κ₀ is
the removal rate of any place with i ≥ j+2), so the space has dimension 2n + 1 + (n−1) = 3n. For
n = 2 the six parameters have one redundancy. ∎

**Corollary 2a (no conserving medium).** For every n ≥ 2 the only admissible conserving medium
for which S is a state has every rate zero.

*Proof.* Let n ≥ 3, κ = 0 everywhere. Then κ₀ = 0 (a place with i ≥ j+2 exists), θ_j = κ₀ −
κ(j+1, j) = 0, and κ(j, j) = 0 gives P_j + Q_{j+1} = 0 for 0 ≤ j ≤ n−1. Every one of these numbers
is a rate of the medium, hence ≥ 0: P_b = u⁺ for 1 ≤ b ≤ n−1, Q_a = v⁻ for 1 ≤ a ≤ n−1, P_0 is the
rate v⁺ at the place (0, 3), and Q_n the rate u⁻ at (n−3, n). So all vanish, and with them every
rate. For n = 2: with κ = 0, at the place (0, 2) the proof gives v⁺ = −W_1 and u⁻ = −U_0, with all
four ≥ 0. ∎

**Corollary 2b (what the removal is).** In the member with θ = 0, κ₀ = 0: the lower end a of a
stretch steps up at rate P_a and down at rate Q_a, the upper end b steps up at rate P_b and down at
rate Q_b, whatever the other end is doing, and a one-band stretch (a, a+1) is removed at rate
P_a + Q_{a+1}: the rate at which its lower end would step up onto its upper end plus the rate at
which its upper end would step down onto its lower end. In terms of bands, the down cell i uses
the profile shifted by one against the across cell j (P_{i+1} against P_j), which is the shift the
overnight run found (`01_DEC_HODGE_SHADOW_KERNEL.md`, S8g: pA(c) = pD(c−1)).

**What is known and what is not** (`reviews/prior_art.md`). The member with θ = 0, κ₀ = 0 is a
known system under another name. Let each band hold one of two conditions, covered or not, with
bands beyond both ends counted as not covered for good, and let band a take on the condition of
band a−1 at rate P_a and of band a+1 at rate Q_{a+1}. That is the voter model on a line, with
rates that vary from band to band. Started from one run of covered bands it stays one run; the
run's two ends move exactly as in Corollary 2b; it disappears when they meet; and the chance
that a band is covered obeys the linear law of Theorem 2. (The match was checked rate by rate by
the prior-art pass and again here: each of the four moves and the removal is one copying event.)
The moving ends are the annihilating walkers of the voter model's interfaces, and the same law
also follows from the reflection argument of Karlin and McGregor with Siegmund's duality. So the
"if" half of Theorem 2, for that member, is old. What was not found published is the "only if":
that these laws, with the corrections θ and κ₀, are all the laws for which the count of stretches
over each band forecasts itself; and Corollary 2a.

Read on the surface, then, the closing law of the flat Shadow is local: each band copies whether
its neighbour is lit by the place. Nothing in this says the surface does so.

*Checks:* `check_exchange.py` S4 (solution space = family, n = 2..8; the law; Corollary 2a by an
exact strictly positive certificate for n = 2..8; three planted errors and one on the certificate
routine).

### 1.4 A single reading, and the fold of the outside study (S5)

**A picture first.** The outside study folds the cone onto a hemisphere by collapsing every
vertical column to one point. On the board that is: add up each column and forget where in the
column the amount sat. (The board can be read either as the places outside, with down cell and
across cell, or as the cells inside the cone, with depth band i and radius band j ≤ i; the sum over
the column is ac in both readings, and the records' mirror, C-083, carries one to the other. The
approved text says that mirror "gives the inside no meaning"; the second reading is used here
only to say which sum on the board the outside study's fold is.) *Before*: nothing said when the
column sums forecast themselves. *After*: only when the across cell never moves toward the down
cell, at a pace that depends on the across cell alone. Read on the cells inside the cone: nothing
ever moves outward from the centre line, and the pace inward ignores the depth.

**Theorem 3.** Let n ≥ 2. ac is a state for a medium with removal if and only if
r((i, j)→(i, j+1)) = 0 wherever that move exists, and r((i, j)→(i, j−1)) =: q̂_j and κ(i, j) =: κ̂_j
depend on j only. The rates on links that change the down cell are free. Then
d ac_k/dt = q̂_{k+1}ac_{k+1} − (q̂_k + κ̂_k)ac_k (q̂_0 := 0). The mirror statement holds for dn: dn is
a state exactly when r((i, j)→(i−1, j)) = 0 everywhere and r((i, j)→(i+1, j)) =: p̂_i and
κ(i, j) =: κ̂_i depend on i only, and then d dn_k/dt = p̂_{k−1}dn_{k−1} − (p̂_k + κ̂_k)dn_k.

*Proof.* The field is g_c(i, j) = c_j, one to one in c. By (0.1),
(Qᵀg_c)(i, j) = r_{j+}Δ⁺_j c + r_{j−}Δ⁻_j c − κ(i, j)c_j: moves of the down cell do not change g_c.
At the surface place (j, j) the move j→j+1 does not exist, so c̃_j = q̂_jΔ⁻_j c − κ̂_jc_j with
q̂_j := r((j, j)→(j, j−1)), κ̂_j := κ(j, j). At (i, j) with i > j the condition is
r_{j+}Δ⁺_j + (r_{j−} − q̂_j)Δ⁻_j − (κ(i, j) − κ̂_j)c_j = 0; the functionals c_{j+1} − c_j, c_{j−1} − c_j
(if j ≥ 1) and c_j are independent, so r_{j+} = 0, r_{j−} = q̂_j, κ(i, j) = κ̂_j. The converse and the
law follow as before. ∎

The reason is plain: the cone stops the across cell from passing the down cell, so a surface
place cannot make the move that the same column makes elsewhere; the columns can agree only if
nobody makes it.

This is the known criterion (Dynkin; Kemeny and Snell) applied to the partition of the places by
across cell; nothing in it is new as mathematics. It is recorded because it is the answer for the
reading the outside study uses.

*Checks:* `check_exchange.py` S5 (solution space, dimension n² − 1 when conserving; with removal;
the law; the mirror statement; one planted error).

### 1.5 Round the axis (S6)

**A picture first.** Turn the slice round the centre line. A place far from the line is now a big
ring and a place near it a small one, so a law "the same in every direction" keeps more amount on
the outer rings. *Before*: the records found, on two bands in Lean and by computer arithmetic up
to eight, that round the axis hidden information can rise (a statement about hidden information,
under an agent's encoding of the rings). *After*, a different statement: on three bands or more,
apart from the law in which nothing moves, no exchange law with non-negative rates that keeps
such a count at rest lets the even-split reading forecast itself.

**Theorem 4.** Let n ≥ 3, t > 0, 0 < ρ_0 < ρ_1 < … < ρ_{n−1}, and π(i, j) = ρ_i for i > j,
π(k, k) = tρ_k. If an admissible conserving medium has T^{1/2} as a state and has π at rest, every
one of its rates is zero.

*Proof.* By Theorem 1 at w = 1/2 the medium is given by p, q, θ; admissibility gives p_k ≥ 0 and
q_k ≥ 0 (they are half of surface rates). Write R_k = Σ_{i>k} ρ_i.

*Rows.* Only moves of the down cell change a place's row. At rest the amount in rows 0..k is
constant, so the flow from row k to row k+1 equals the flow back:

    ρ_k p_k (k + 2t) = ρ_{k+1} [ (k+1) q_{k+1} + θ_k/2 ]                                            (1.3)

(row k holds k places off the surface, each sending at p_k, and the surface place, weight tρ_k,
sending at 2p_k; row k+1 holds k places sending back at q_{k+1} and the place (k+1, k) sending
back at q_{k+1} + θ_k/2).

*Columns.* Likewise for the across cell, between columns k and k+1:

    p_k R_k + ρ_{k+1} θ_k/2 = q_{k+1} ( 2tρ_{k+1} + R_{k+1} ).                                       (1.4)

Eliminating θ_k and using R_{k+1} + ρ_{k+1} = R_k:

    p_k B_k = q_{k+1} B′_k,   B_k = ρ_k(k + 2t) + R_k,   B′_k = ρ_{k+1}(k + 2t) + R_k.               (1.5)

Since ρ_{k+1} > ρ_k, B′_k > B_k > 0. Hence d_k := p_k − q_{k+1} ≥ 0 and
c_k := ρ_kp_k − ρ_{k+1}q_{k+1} = q_{k+1}R_k(ρ_k − ρ_{k+1})/B_k ≤ 0, each vanishing only if
q_{k+1} = 0, and then p_k = 0 too.

*The last row.* Take the place (n−1, j) with 0 ≤ j ≤ n−3. Its links and rates, by Theorem 1: with
(n−2, j), in at p_{n−2} and out at q_{n−1}; with (n−1, j+1), out at p_j and in at q_{j+1}; and if
j ≥ 1 with (n−1, j−1), out at q_j and in at p_{j−1}. None of these is a rate of type (a) or (d).
Rest at this place reads

    c_{n−2} = ρ_{n−1} ( d_j − d_{j−1} ),   with d_{−1} := 0.

For j = 0 the left side is ≤ 0 and the right side ≥ 0, so both vanish: q_{n−1} = p_{n−2} = 0 and
q_1 = p_0 = 0. Then for j = 1, …, n−3, d_j = d_{j−1} = 0, so q_{j+1} = p_j = 0. Every p and q is
zero. Finally (1.4) gives θ_k = 0. ∎

For n = 2 the statement is false, and without "ρ increasing" it is false: a count level in i is
kept at rest by the reversible fold, and the blind reviewer found n = 3 with ρ = (1, 1, 2),
t = 1/2 and n = 3 with ρ = (5, 3, 6), t = 6. With the flat count (ρ constant, t = 1/2) closing
media that keep it at rest exist with non-negative rates, and with real rates they form a space
of dimension n−1; this is computed (n = 3..6, `check_exchange.py`), not proved here. "Strictly
increasing" is what the proof uses; it is not the exact boundary. In the reviewer's samples at n = 4, 5, 6 the conclusion held whenever
no two neighbouring ρ were equal, in any order; that is sampled, not proved. The prior-art pass
found nothing on this statement, after a light search, and judges it narrow.

*Checks:* the sign step from (1.5) is proved in Lean (`VERIFICATION/SurfaceStateLemmas.lean`,
`ring_sign`). `check_exchange.py` S6 (four ring counts, n = 3..8, decided exactly; the contrast with
the flat count; n = 2; a non-monotone count; and, with real rates of either sign, no medium both
closes and is in detailed balance with the records' ring count).

### 1.6 Rates that depend on the reading (the reading may set its own pace)

Let the rates be functions of time and of the reading itself: de/dt = Q(Λe, t)e, with Q(s, t) a
medium for each value s. Fix t and s, and suppose the set of patterns with reading s on which the
law is considered contains a point e° and, near it, e° + k for every small k in the kernel of Λ
(for patterns that are positive at every place this holds). The rate of change of the reading at
e° + k is ΛQ(s, t)e° + ΛQ(s, t)k, and it is a function of s alone exactly when ΛQ(s, t)k = 0 for
all such k. So, for a set of patterns that contains such a neighbourhood for every value of the
reading that occurs, **Theorems 1 to 3 hold word for word with every parameter (p, q, θ, P, Q, κ₀,
q̂, κ̂) a function of the reading and of time**; "a state" then means that the reading's rate of
change is a function of the reading and of time, and the reading obeys a closed law that is no
longer linear, for instance dT_k/dt = p_{k−1}(T)T_{k−1} + q_{k+1}(T)T_{k+1} − (p_k(T) + q_k(T))T_k.
In that precise sense the folded amount can govern the exchange that moves it, and still forecast
itself. (On a smaller set of patterns, for instance products only, more laws can close; that case
is not treated.)

### 1.7 When the reading is not a state (S11, computed)

For 3 ≤ n ≤ 8, under the fold of Theorem 1 (θ = 0, w = 1/2) with positive rates (random rational
rates, and every rate one), the largest subspace of patterns carried into itself on which the
reading vanishes was computed exactly: for the flat Shadow, for ac alone and for (dn, ac) it is
{0}; for T^{1/2} it is the whole kernel. So in these cases it is all or nothing: a reading is
either a state, or the smallest state that contains it is the whole pattern. This is computed,
not proved for general n. (`check_exchange.py` S11.)

### 1.8 What the class of moves does (a boundary of section 1)

Everything in this section is about media whose moves are the records' links: one cast point
moves to a neighbouring band. The conclusions "no conserving law" (Corollary 2a) and "never
outward" (Theorem 3) are statements about that class. If a surface place is also allowed the
two moves in which both of its cast points step together, (k, k)→(k±1, k±1), then
(`check_wider_moves.py`, exact, n = 3..6): the closing spaces grow (Two points 5(n−1), flat
Shadow 3n−2, across n²+2n−3, against 3(n−1), n and n²−1); admissible conserving media with the
flat Shadow as a state exist; and the across reading is a state under a law in which the across
cell steps both ways by one rule and a surface place, when its across cell steps up, is pushed
along the diagonal. The last is the lattice form of a wall that turns things back along the
column instead of square to itself. These wider classes are not classified here.

## 2. Places answer only the surface (any count, any landing)

### 2.1 The lemma on diagonal maps

X is a finite set of places, k_x ∈ Rᵐ, Ke = Σ_x e(x)k_x. A *circuit* is a non-zero c with Kc = 0
of minimal support. Two places are *tied* when a circuit is non-zero at both; *components* are
the classes of the equivalence relation generated; a component is *rich* when it has at least two
places and is not the support of a circuit.

**Lemma A.** (1) The kernel of K is spanned by circuits. (2) A vector of the kernel supported
inside the support of a circuit c is a multiple of c. (3) For a kernel vector a and a component
C, the restriction of a to C is in the kernel; so the span of all k_x is the direct sum of the
spans of the k_x, x ∈ C, over the components C. (4) A diagonal map D = diag(d_x) carries the
kernel of K into itself if and only if d is constant on every component (on a component that is a
single place lying in no circuit there is no condition).

*Proof.* (1) By induction on the size of the support. Let a ≠ 0 be in the kernel. If its support
is minimal it is a circuit. If not, some non-zero kernel vector has support strictly inside
supp a; among those take one, b, of minimal support, which is a circuit. Choose x with b_x ≠ 0;
then a − (a_x/b_x)b is in the kernel with support inside supp a and missing x, so by induction it
is a sum of circuits, and so is a. (2) If Ka = 0
with supp a ⊆ supp c, choose x with c_x ≠ 0; a − (a_x/c_x)c is in the kernel with support strictly
inside supp c, hence zero. (3) By (1), a is a sum of circuits, each supported in one component;
the part of the sum supported in C is a|_C. If Σ_C v_C = 0 with v_C = K(a_C), a_C supported in C,
then a = Σ a_C is in the kernel, so each a_C is, and v_C = 0. (4) If Dker K ⊆ ker K and c is a
circuit, Dc is a kernel vector supported in supp c, so Dc = μc by (2): d is constant on supp c,
hence on components. Conversely if d = d_C on C, then for a kernel vector a, Da = Σ_C d_C a|_C is
in the kernel by (3). ∎

*Checks:* `check_answer_only.py` S7 lemma (400 random landings, exact). Part (2), and the step of
the forward half of (4) that gives constancy on the support of each circuit, are also proved in
Lean (`VERIFICATION/SurfaceStateLemmas.lean`: `multiple_of_circuit`, `diag_const_on_circuit`);
the step from circuits to components is not formalised.

### 2.2 Rigidity (S7)

**A picture first.** Each place hears only what the surface sends back and knows its own sending.
*Before*: the overnight run showed that if every place settles toward its answer in a straight
line, all at one pace, then what arrives and what is stored forecast themselves. *After*: that
form is forced. If the arrivals and stores are to forecast themselves, every place must answer by
a straight-line rule in its own sending, and all at one pace.

**Theorem 5.** Let I be an open interval, U = I^X, and let f_x(u, y, z, t) be continuously
differentiable in u ∈ I. Say the summary is *closed* if Σ_x k_x f_x(e(x), Ke, z, t) = Ψ(Ke, z, t)
for all e ∈ U, z, t. For y in the range write F_y = {e ∈ U : Ke = y} and J_x(y) for the set of
values of e(x) on F_y.

(i) If the summary is closed, then for every rich component C and every (y, z, t) there are
numbers τ_C and g_x with f_x(u, y, z, t) = g_x − τ_C u for all x ∈ C and u ∈ J_x(y).
(ii) If f_x has that form, with one τ_C per component, on every component of at least two places,
the summary is closed.
(iii) On a component that is the support of a single circuit, (i) can fail.

*Proof.* Fix (y, z, t) and drop them from the notation. F_y is a relatively open convex piece of
an affine space whose direction is the kernel of K.

(i) Let e ∈ F_y and Kc = 0. For small s, e + sc ∈ F_y, and Σ_x k_xf_x(e(x) + sc_x) does not
depend on s. Differentiating at s = 0: Σ_x k_x f_x′(e(x)) c_x = 0, that is D(e)c ∈ ker K with
D(e) = diag(f_x′(e(x))). By Lemma A(4), for each e ∈ F_y the numbers f_x′(e(x)), x ∈ C, have a
common value μ(e).

Now let C be rich and x′ ∈ C. Some circuit c¹ is non-zero at x′ (x′ is tied to another place of
C), and its support lies in C. By Lemma A(2) no circuit's support contains another's unless they
are equal, so if some circuit had support C it would be the only circuit in C up to a factor; "C is not the
support of a circuit" therefore means no circuit has support C, and supp c¹ is not all of C. Let
x ∈ C lie outside it. Along e + sc¹ the coordinate at x does not move, so
μ(e + sc¹) = f_x′(e(x)) is constant in s; but μ(e + sc¹) = f_{x′}′(e(x′) + sc¹_{x′}) too. So f_{x′}′ is
constant near e(x′). As e runs over F_y, e(x′) runs over the interval J_{x′}(y), on which f_{x′}′ is
therefore locally constant, hence constant (J_{x′}(y) is an interval, being a coordinate image of
the convex set F_y); and its value is μ(e), the same for every x′ ∈ C.
Calling it −τ_C gives (i).

(ii) By Lemma A(3) there are linear maps Π_C with Σ_{x∈C} e(x)k_x = Π_C(Ke). On a component of at
least two places, Σ_{x∈C} k_xf_x = Σ_{x∈C} g_xk_x − τ_CΠ_C(Ke). A single place x in no circuit has
k_x outside the span of the others, so e(x) is a linear function of Ke and f_x(e(x), Ke, z, t) is
a function of (Ke, z, t). A single place with k_x = 0 contributes nothing.

(iii) n = 2, Two points with the even split: places (0,0), (1,0), (1,1) with k = ε_0,
(ε_0 + ε_1)/2, ε_1, one circuit (1, −2, 1). Put f_{(1,0)}(u) = u², f_{(0,0)}(u, y) = −2(y_0 − u)²,
f_{(1,1)}(u, y) = −2(y_1 − u)². On F_y, e(1,0) = 2(y_0 − e(0,0)) = 2(y_1 − e(1,1)), so Σ_x k_xf_x = 0:
closed, and not of the straight-line form. (On a single circuit a place can work out the whole
pattern from its own sending and the summary.) ∎

**The records' lattice.** For Two points with any split, the place (i, j), i > j, is in the circuit
k_{(i,j)} − wk_{(i,i)} − (1−w)k_{(j,j)} = 0; for the flat Shadow, and for any landing in which each
place lands with positive weight on every band of its stretch and a surface place wholly on its
own band, (i, j) is in a circuit with the surface places j..i. So all places are tied. For n ≥ 3
there are several such circuits, so the one component is rich; for n = 2 it is a single circuit.

**So, for n ≥ 3 and either landing:** arrivals (with any surface variables z) forecast themselves
under de(x)/dt = f_x(e(x), arrivals, z, t) if and only if
f_x = g_x(arrivals, z, t) − τ(arrivals, z, t)·e(x) with one pace τ for all places. The records'
trunk (C-080) has this form with τ constant; Theorem 5 says the form is not a choice among
closing laws but the only one.

**What is known and what is not** (`reviews/prior_art.md`). The core is old. That a sum of
separate responses depends only on a total exactly when the responses are straight lines of one
slope is exact aggregation in economics (Gorman; Nataf). The condition on slopes used in step (i)
is the criterion of Li and Rabitz for exact lumping of non-linear kinetics. Lemma A(4) is the
known fact that the diagonal maps keeping a subspace are those constant on the components of its
matroid (Denham, Prop. 2.12, in the prior-art pass). What was not found written is the case
treated here, in which a place's response may also depend on the summary itself, with its
consequence that the straight-line form is forced on rich components and not on single circuits.
The blind reviewer checked (i) exactly for polynomial responses up to degree four on n = 3 and 4;
the general case rests on the proof above.

*Checks:* `check_answer_only.py` S7 (components for four landings, n = 2..6; the n = 2 example;
on n = 3, 4, 5: straight-line answers close, curving any single place's answer breaks closure, one
odd pace breaks closure; one planted error).

### 2.3 The smallest trace at unequal paces (S8)

**A picture first.** Let the places settle at different paces. *Before*: with several paces, one
list of arrivals per pace was known to be enough, and with all paces different nothing smaller
than everything had been found. *After*: one list per pace is exactly the least that will do, and
the count of what stays hidden for ever is a count of loops.

**Theorem 6.** Let de(x)/dt = τ_x(G_x(Ke, z, t) − e(x)), dz/dt = g(Ke, z, t), with constants
τ_x > 0 taking the distinct values τ^(1), …, τ^(m) on classes X_1, …, X_m, and suppose solutions
exist for t ≥ 0 and are unique, both for this law and for the law of (i) below. Put y^(g) = Σ_{x∈X_g} e(x)k_x and y = Ke = Σ_g y^(g).

(i) dy^(g)/dt = τ^(g)(Σ_{x∈X_g} G_x(y, z, t)k_x − y^(g)): the y^(g) with z obey a law of their own.
(ii) Two starts give the same (y(t), z(t)) for all t ≥ 0 if and only if they have the same z and
the same y^(g) for every g.
(iii) The y^(g) have Σ_g rank(K|X_g) independent coordinates; the patterns that never affect
(y, z) form a space of dimension Σ_g (|X_g| − rank(K|X_g)).

*Proof.* (i) Multiply the law by k_x and sum over X_g. (ii) "If" is (i) with uniqueness for the law of
(i). (That uniqueness also follows from uniqueness for the full law: a solution of (i) can be
lifted to a solution of the full law from any start with the right y^(g), by solving the linear
equations for e(x) with the forcing G_x(y, z, t); so two solutions of (i) with one start would give
two solutions of the full law with one start.) "Only
if": let the two solutions be (e, z) and (e′, z′) with y(t) = y′(t), z(t) = z′(t) for all t ≥ 0.
Then G_x(y, z, t) is the same along both, so δ = e − e′ satisfies dδ(x)/dt = −τ_xδ(x), and
0 = Kδ(t) = Σ_g e^{−τ^(g)t} K(δ(0)|X_g) for all t ≥ 0. Exponentials with distinct rates are
linearly independent, so K(δ(0)|X_g) = 0 for each g. (iii) The first count is the dimension of
the space in which (y^(g))_g lives; by (ii) a pattern δ is never felt exactly when
K(δ|X_g) = 0 for every g. ∎

**Consequences.** (a) *Smallest.* Take any summary of the full state whose value at one time
fixes its value at every later time, and which determines (y, z). Two states with the same
summary then have the same summary at all later times, so the same future of (y, z), hence by
(ii) the same y^(g): the summary determines every y^(g). (b) *One pace:* nothing but (y, z) is
needed (the overnight T5-1). *All paces different, every k_x ≠ 0:* the smallest state is the
whole pattern of sendings. This settles what `05_PREDICTIVE_SUFFICIENCY_DT.md` left as "checked,
not proved". (c) *The trace.* Solving (i),

    y^(g)(t) = e^{−τ^(g)t} y^(g)(0) + τ^(g) ∫₀ᵗ e^{−τ^(g)(t−s)} Γ_g(s) ds,   Γ_g(s) = Σ_{x∈X_g} G_x(y(s), z(s), s) k_x,

so apart from a start-up term that fades like e^{−τt}, each y^(g) is a fading record of what the
surface itself has shown. With m paces the surface needs m − 1 such records beside its present
reading, each fading at one of the paces.

**The graph formulas.** *Flat Shadow.* k_{(i,j)} is the image of the arrow j → i+1 on the cut
points under the map (arrow pattern) ↦ divergence ↦ running total, which is one to one on
divergences (`01_DEC_HODGE_SHADOW_KERNEL.md`, S1). The rank of the divergence on a set of arrows is
(cut points touched) − (connected parts), so |X_g| − rank is the number of independent loops of
the graph of X_g's arrows. *Two points, even split.* k_{(i,j)} = (ε_i + ε_j)/2 is half the unsigned
incidence vector of the edge {i, j} (a loop for a surface place); the rank of unsigned incidence
vectors of a connected graph on v vertices is v − 1 if the graph has no loop and no cycle of odd
length, and v otherwise. Summing over connected parts gives the formula of S8(iii). Both rank
facts are standard. **The Two-points formula is for the even split only.** The first version of
`STATEMENTS.md` did not say so, and the blind reviewer refuted it for other splits: n = 4,
w = 1/3, pace 1 on (1,0), (2,1), (3,2), (3,0) and pace 2 elsewhere has 2 dimensions hidden for
ever where the formula gives 3. For an uneven split a cycle of even length whose steps up and
down are unequal in number is not hidden. The count Σ_g(|X_g| − rank) holds for every split; a
graph formula for uneven splits (the reviewer and the prior-art pass both suggest counting parts
in which every cycle goes up as often as down) is not proved here and not claimed.

Theorem 6 is, as mathematics, the unobservable subspace of a system with a diagonal state matrix
(Kalman) and the embedding of a memory made of exponentials; `reviews/prior_art.md` rates all of
it textbook. What it adds to the records is the proof that one summary per pace is the least,
which they had as "checked, not proved".

So under the flat Shadow, **what stays hidden for ever is exactly the circulations that run
inside one pace class**; a circulation that passes through places of different paces is felt, at
first order in time, by exactly −K(τ∘δ) (the overnight T5-1d formula).

*Checks:* `check_answer_only.py` S8 ((iii) and both graph formulas against the exact computation
for n = 3..6 and 1, 2, 3, 5 and all-distinct paces; (i) and (ii) on the records' trunk by exact
rational Taylor coefficients in time to order t⁷; two planted errors).

### 2.4 What unequal paces cannot change (S9)

**A picture first.** *Before*: with unequal paces the hidden part of the sending was known to be
able to tip the cone lit or dark from the unstable middle state, and nothing was known about
where runs end in general. *After*: there is one height function on the whole state, the same
whatever the paces, that every run climbs and never descends. The resting states are its level
spots. Paces can change which resting states a run heads for; they cannot move a resting state or
add one; as long as they stay between two positive bounds they cannot change whether a resting
state that stands alone is stable; and no run can circle for ever.

**Theorem 7.** For the trunk of S9 (weights a_x > 0, areas, a table K ≥ 0 with positive feeds,
constants κ, λ, γ > 0, f_x ≥ 0, any positive paces τ_x(t)), on the set 0 ≤ e_x < γ, 0 ≤ σ_k < 1 let

    V = ½ Σ_k σ_kA_k²/feed_k + Σ_x a_xf_xe_x + Σ_x a_x (e_x + γ ln(1 − e_x/γ))
        − Σ_k (λ area_k/κ)²/(2 feed_k) · (σ_k/(1−σ_k) + σ_k + 2 ln(1−σ_k)).

Then along every solution dV/dt ≥ 0, with equality only at a resting state.

*Proof.* Since ∂A_k/∂e_x = a_xK_xk, ∂V/∂e_x = a_x(b_x − h(e_x/γ)) with h(u) = u/(1−u), the inverse
of φ(b) = b/(1+b). And de_x/dt = τ_xγ(φ(b_x) − e_x/γ). Because φ is increasing, φ(b_x) − u and
b_x − h(u) have the same sign, so (∂V/∂e_x)(de_x/dt) ≥ 0, with equality only if de_x/dt = 0.

The derivative of σ/(1−σ) + σ + 2ln(1−σ) is σ²/(1−σ)². So with A*_k := λ area_kσ_k/(κ(1−σ_k)) ≥ 0,
∂V/∂σ_k = (A_k − A*_k)(A_k + A*_k)/(2 feed_k), while dσ_k/dt = (κ(1−σ_k)/area_k)(A_k − A*_k). Their
product is (κ(1−σ_k)/area_k)(A_k + A*_k)(A_k − A*_k)²/(2 feed_k) ≥ 0, vanishing only if
dσ_k/dt = 0. V does not depend on time, so dV/dt is the sum of these products. ∎

**Consequences, and what is and is not proved.** (1) The set is kept by the law, with bounds that
do not involve the paces: b_x ≤ γΣ_kK_xk + f_x, so e_x stays below max(e_x(0), γφ(b_max)) < γ; and
σ_k is pushed down near 1. So a solution stays in a closed bounded part of the set, on which V is
continuous, and V(t) increases to a limit. (2) Suppose the paces stay between two positive bounds,
0 < τ_min ≤ τ_x(t) ≤ τ_max. Then dV/dt ≥ W(state), where W is the sum of the products above with
τ_x replaced by τ_min: continuous, ≥ 0, zero only at rest. The upper bound makes the state move at
bounded speed, so W(state(t)) is uniformly continuous in t; its integral is finite; so it tends
to zero (Barbalat's lemma), and by compactness the state approaches the set of resting states.
Without the bounds this can fail (paces that die away freeze the sendings). (3) The resting states
are the points where every slope of V vanishes, and V does not involve the paces. (4) Let a
resting state be isolated (no other resting state near it), with paces between two positive
bounds. If V has a strict maximum there (relative to the set), the state is stable and attracts
nearby starts, for every such choice of paces: V(rest) − V is a Lyapunov function. If V does not
have a maximum there, it is unstable for every such choice: a start arbitrarily near with a
greater V can never return, since V only rises, and by (2) it cannot stay in a small ball that
contains no other resting state. (An isolated resting state at which V has a maximum has a
strict one: a nearby point with the same value of V would be a maximum too, so V could not rise
from it, and it would be at rest.) So whether an isolated resting state is stable does not depend
on the paces.

Not proved: that a run tends to one resting state (if resting states are not isolated it need
only approach their set); and nothing is claimed about how the divide between basins moves with
the paces, beyond the overnight run's example that it does.

This answers, for the trunk and with the paces bounded, what `05_PREDICTIVE_SUFFICIENCY_DT.md`
lists as not established ("Global attraction of resting states"), in the form (2); and it agrees
with that run's finding that at the middle state the hidden part "alone decides lit or dark".

The same proof gives more than the trunk: any law de_x/dt = τ_x(Γ_x(b_x) − e_x) with Γ_x
increasing, in which what comes back is a gradient, a_xb_x = ∂W/∂e_x for some function W of the
state, and each surface variable moves in the direction in which a function W − H increases, has
such a quantity. The trunk's shared-out reply is a gradient because the table that lands the
sending is the table that shares out the reply.

**What is known** (`reviews/prior_art.md`). The part of V in the sendings is the energy function
of Hopfield (1984) and of Cohen and Grossberg (1983) for networks with increasing responses and
symmetric coupling, in the form in which the coupling sits inside the response; that any positive
pace leaves such a function unchanged is their point, not a new one. The part in the stores is a
term built so that its slope has the sign of the store's own rate. The prior-art pass did not
find the joint function published and judges it an instance of the known recipe. It is new to
the records.

*Checks:* the sign facts are proved in Lean (three theorems in
`VERIFICATION/SurfaceStateLemmas.lean`: `answer_sign`, `answer_sign_eq_zero`, `store_sign`); that dV/dt is the sum of the two kinds of
product is the hand computation above. `check_landscape.py` (6960 sign products at random states, none negative; 24 runs with
paces a hundredfold apart and changing in time, V never falls beyond 1e−9 relative and every run
ends at rest; slopes of V vanish at a lit resting state; three planted errors; the law
cross-checked against the filed `trunk_model.py`). Floats.

## 3. The fold of the outside study, round the axis (S10)

**A picture first.** The outside study carries a density in the solid cone onto a hemisphere by
collapsing each vertical column to a point, and moves the fold by hand. Ask instead: if the
density inside obeys a law of its own that keeps the total, with the cone's surface a wall, what
does the folded density do? *After*: it spreads by the plain spreading law, plus one extra current
toward the centre line whose strength at each point is the density sitting on the cone's surface
above that point. The folded density alone does not know that surface density, so it cannot
forecast itself; the net inflow of that surface current is all it is missing.

**Proposition 8.** Let d ≥ 1, Ω = {(x, D) : x ∈ R^d, |x| ≤ D ≤ 1}, ρ twice continuously
differentiable on Ω, σ(x) = ∫_{|x|}^1 ρ(x, D)dD, c(x) = ρ(x, |x|), ∂_r the derivative along x/|x|.
For 0 < |x| < 1,

    ∫_{|x|}^1 Δρ dD = Δ_xσ + div_x(c·x/|x|) + ∂_Dρ(x, 1) + (∂_rρ − ∂_Dρ)(x, |x|).                   (3.1)

If moreover ∂ρ/∂t = ½Δρ in Ω with zero normal derivative on |x| = D and on D = 1, then
∂σ/∂t = ½Δ_xσ + ½ div_x(c·x/|x|).

*Proof.* Write r = |x|, x̂ = x/r. Differentiating under the integral with its moving lower end,
∇_xσ = ∫_r^1 ∇_xρ dD − c x̂. Taking the divergence, and using div_x ∫_r^1 ∇_xρ dD = ∫_r^1 Δ_xρ dD −
x̂·∇_xρ(x, r): Δ_xσ = ∫_r^1 Δ_xρ dD − ∂_rρ(x, r) − div_x(c x̂). Also ∫_r^1 ∂_D²ρ dD = ∂_Dρ(x, 1) −
∂_Dρ(x, r). Adding gives (3.1). The outward normal of Ω on the slanted surface is (x̂, −1)/√2, so
zero normal derivative there is ∂_rρ = ∂_Dρ at D = r; on the flat face it is ∂_Dρ(x, 1) = 0. ∎

**What it says.** In flux form ∂σ/∂t = −div J with J = −½∇σ − ½c x̂: the wall of the cone pushes
what reaches it inward, and that push, seen from the fold, is a current carried by the surface
density c. So ∂σ/∂t is not a function of σ: on the cone (d = 2) take

    δ = 8D³ + 60D⁴ − 162D⁵ + 91D⁶ + r²(24D − 216D² + 396D³ − 195D⁴) + r⁴(60 − 138D + 69D²) + 3r⁶,   r = |x|.

It is a polynomial in x and D; its column sums vanish; its normal derivative vanishes on the
slanted surface and on the flat face; and on the slanted surface it equals 32r³(1−r)³. For any ρ
as in the proposition, ρ and ρ + δ have the same fold, and their folds' rates differ by
½ div(32r³(1−r)³ x/r) = 16r²(1−r)²(4 − 7r), which is not zero (`check_fold_identity.py`, exact).
Hence **for the cone, the fold of this spreading law with a reflecting surface is not a state by
itself**, and what it lacks is the surface term div(c·x/|x|) and nothing else. (In a flat slice,
d = 1, the surface term is ±c′(x), so densities whose c differ by a constant on each side give
the same rate; the lattice statement for the slice is Theorem 3.) This is the continuum form of
record C-072 item 1 ("the readings hear only the surface row") for the reading the study uses,
and it agrees with Theorem 3: along the records' links, the only exchange laws under which the
fold is a state are those in which nothing moves outward, so that nothing is ever turned back by
the wall.

The total is kept: ∫σ changes by ½∮(∂_rσ + c) over |x| = 1, and ∂_rσ = −c there.

This identity is not new: it is the exact first step of every derivation of the Fick–Jacobs
equation for spreading in a channel of varying width (sum over the cross-section, differentiate
under the integral, use the wall condition), before any closing assumption
(`reviews/prior_art.md`). The usual closing assumption there, that the density is level along
each column, is c = σ/(1 − |x|); it gives ∂σ/∂t = ½ div(∇σ + σ x/(|x|(1 − |x|))), a law of its own
for σ, exact only for densities level along columns, which the spreading law does not keep level.

*Checks:* `check_fold_identity.py` ((3.1) exactly on random polynomials for d = 1, 2, 3; the pair
ρ, ρ + δ above, exactly; a density not the same all round the axis, by finite differences; three
planted errors).

## 4. A matrix picture that the lattice itself supplies (S12; secondary)

The mission asks whether the structure induces a matrix that stays positive, without importing
quantum assumptions. The lattice supplies one, and it is classical.

**The table.** Unfold a pattern e to the symmetric n×n table E with E_kk = e(k, k) and
E_ij = E_ji = e(i, j)/2: the entry says how much sits on the places whose two cast points are on
bands i and j. Its row sums are the even-split reading. A pattern with no hidden information
(record C-081) is a table of rank one, u uᵀ. Amounts are ≥ 0, so every entry of E is ≥ 0; E need
not be positive semidefinite (all the amount on one place off the surface gives eigenvalues
±e/2). A mixture of rank-one tables u uᵀ with u ≥ 0 is positive semidefinite.

**Proposition 9.** Under the fold of Theorem 1 with w = 1/2, θ = 0:
(i) dE/dt = 𝓛E + E𝓛ᵀ, where 𝓛 = Lᵀ is the one-line law on patterns; so E(t) = e^{t𝓛}E(0)e^{t𝓛ᵀ}
(this identity is the records' fold, C-072 item 5).
(ii) Hence the numbers of positive, zero and negative eigenvalues of E never change (Sylvester's
law of inertia, since e^{t𝓛} is invertible). In particular rank one stays rank one, a positive
semidefinite table stays so, and a table with a negative direction keeps it for ever, although
every table tends to the same resting product.
(iii) The reading's law dT/dt = 𝓛T is the row-sum of (i), and needs only that the columns of 𝓛
sum to zero.
(iv) A contact term adds (θ_j/2)e(j+1, j)·d_jd_jᵀ to dE/dt, d_j the difference of the unit
vectors of bands j and j+1. So from a positive product u uᵀ, if every θ_j > 0 the table has n
positive eigenvalues for small t > 0, and if every θ_j < 0 it has one positive and n−1 negative.

*Proof.* (i) With θ = 0 and w = 1/2 the medium of Theorem 1 is the law of two walkers that move
independently by 𝓛, with the pair read without labels: a place off the surface has each of its
two cast points stepping at the one-line rates ((b), (c), (d) with θ = 0), and a surface place
steps at 2p_k and 2q_k because either of the two walkers standing there may step. For the labelled
pair, with P_ij the amount with the first walker on band i and the second on band j,
dP/dt = 𝓛P + P𝓛ᵀ; this law commutes with exchanging the two labels, and the amounts on places are
e(k, k) = P_kk and e(i, j) = P_ij + P_ji, so E = (P + Pᵀ)/2 obeys the same equation. (The same
identity is the records' `fold_netFlow`, C-072 item 5, and `check_table.py` confirms it exactly
for n = 2..6.) (ii) is Sylvester's law of inertia; the last clause ("tends to the same resting
product") needs every p_k and q_k positive. (iii) follows by summing rows. (iv) The move (j+1, j)→(j, j) at extra rate θ_j/2 and (j+1, j)→(j+1, j+1) at extra rate
θ_j/2 take θ_je(j+1, j) from the place (j+1, j), that is θ_je/2 from each of E_{j,j+1}, E_{j+1,j},
and add θ_je/2 to each of E_jj, E_{j+1,j+1}. Starting from E = u uᵀ with u > 0, E(t) = v vᵀ + tB + O(t²) with v = u + t𝓛u and
B = Σ_jθ_ju_ju_{j+1}d_jd_jᵀ. The d_j span the vectors of zero sum, so if every θ_j > 0 the form
xᵀBx is ≥ 0 and vanishes only on multiples of the vector of ones. Then (v·x)² + t xᵀBx vanishes
only if x is orthogonal to v and a multiple of the vector of ones, which is impossible since the
entries of v sum to a positive number; its least value on unit vectors is at least tμ with μ > 0
the same for all small t, which outweighs the O(t²) term: n positive eigenvalues. If every
θ_j < 0, the form is ≤ −tμ on the (n−1)-dimensional space orthogonal to v and positive at v: one
positive and n−1 negative eigenvalues. ∎

What this is and is not. The entries are amounts, not amplitudes; the positivity that the law
keeps is of the table of amounts under a congruence, which is the classical statement that a
mixture of independent pairs stays one; normalising by the total (not the trace) is what the law
keeps. No Hilbert space is used and nothing quantum is claimed. The three kinds of table (a
mixture of products; a product; not a mixture) are kept apart for ever by exchange without
contact, are entered from a product on the mixture side when the two cast points draw together,
and on the other side when they keep apart; the records' all-at-once step (C-081 item 5) leaves
the products on the non-mixture side, which is its determinant −9/100. That the persistence in
(iv) holds for all later times is computed (n = 3, 4, 6), not proved.

*Checks:* `check_table.py`.

## 5. Past the edge: the whole board (S13, S14, S15)

Sections 5.1 and 5.2 were added after the two reviews of this run had begun. They are covered by
`check_whole_board.py`, by the proofs below, by a Lean proof of the row-index half of the new
direction of Theorem 10 (`VERIFICATION/SurfaceStateLemmas.lean`, `whole_board_rows`; the column
half is the same with the indices exchanged), and by the recheck (`reviews/recheck_proofs.md`,
`reviews/recheck_wording.md`), whose findings are applied here. Section 5.3 was added after that
recheck.

The board of this section includes the mirror images of the places. The approved text says of
that mirror "This gives the inside no meaning" (item 4; record C-083), and nothing here gives it
one or says the inside holds anything. Like all of section 1, this is the records' encoding of
amounts that move between fixed places; Will has questioned the picture of cells that are filled
(W-090), and it is not his picture of the two fields. "The outside" and "the inside" below are
names for the two halves of the board, the cells with i > j and those with i < j, and no more.

### 5.1 Row sums and column sums (S13)

**A picture first.** Until now the slanted edge of the board was where the board stops. Now put
the other half back: the cells whose across cell is past their down cell are the mirror images
of the places, and the diagonal is the surface row, now with cells on both sides of it. *Before*:
record C-071 has that on a full rectangle, if each index moves by its own one-line rule, the two
readings follow laws of their own. *After*: that is the only way. So if the rate of a row move
at some band differs between the two sides of the surface row, or the rate of a column move,
the two readings stop being a state.

**Theorem 10.** Let n ≥ 3. On the board of cells (i, j), 0 ≤ i, j ≤ n−1, with moves that change
one index by one and a conserving medium, let row_k = Σ_j e(k, j) and col_k = Σ_i e(i, k). The
pair (row, col) is a state if and only if there are numbers a⁺_i, a⁻_i, b⁺_j, b⁻_j with
r((i, j)→(i±1, j)) = a^±_i and r((i, j)→(i, j±1)) = b^±_j at every cell. Then
d row_k/dt = a⁺_{k−1}row_{k−1} + a⁻_{k+1}row_{k+1} − (a⁺_k + a⁻_k)row_k, and likewise for col with b.
The parameters are read off the rates, so the closing media form a space of dimension 4(n−1).

*Proof.* The fields of the pair of readings are g(i, j) = F_i + G_j with F, G ∈ Rⁿ. By (0.1),
(Qᵀg)(i, j) = r_{i+}Δ⁺_iF + r_{i−}Δ⁻_iF + r_{j+}Δ⁺_jG + r_{j−}Δ⁻_jG, with the four rates taken at
(i, j). If the rates have the stated form this is F̃_i + G̃_j with F̃_i = a⁺_iΔ⁺_iF + a⁻_iΔ⁻_iF and
G̃_j = b⁺_jΔ⁺_jG + b⁻_jΔ⁻_jG, so the pair is a state by Lemma 0, with the stated law.

Conversely let the pair be a state, and take G = 0. For each F there are F̃, G̃ with
r_{i+}(i, j)Δ⁺_iF + r_{i−}(i, j)Δ⁻_iF = F̃_i + G̃_j at every cell. Fix two columns j, j′ and
subtract the equations at (i, j) and (i, j′):

    [r_{i+}(i, j) − r_{i+}(i, j′)] Δ⁺_iF + [r_{i−}(i, j) − r_{i−}(i, j′)] Δ⁻_iF = G̃_j − G̃_{j′}.

The right side does not depend on the row i. Call the left side φ_i(F); it is a linear functional
of F, and φ_i is the same functional for every i. Row 0 has no move to a lower row, so φ_0 is a
multiple of F_1 − F_0. Row 2 exists because n ≥ 3, and φ_2 involves only F_1, F_2 and (if n ≥ 4)
F_3. Since φ_0 = φ_2 and F_0 does not occur in φ_2, the multiple is zero: φ_0 = 0, hence every
φ_i = 0. For each i the functionals Δ⁺_i and Δ⁻_i that exist are independent (one involves
F_{i+1}, the other F_{i−1}), so both brackets vanish: the rates of the moves of the row index do
not depend on the column. The same argument with F = 0 gives the statement for the column
index. ∎

For n = 2 there are further closing laws (the closing space has dimension 6 against 4).

**What it says.** A law of this form uses one rule for the row index and one for the column index
over the whole board. The rate of a row move cannot depend on the column, so it cannot depend on
which side of the diagonal the cell lies; the same for a column move. So, for trade between
neighbouring cells: **if the rate of a row move at some band differs between the two sides, or
the rate of a column move, the row and column sums of the whole board are not a state.** The row
rule and the column rule may differ from each other, so a place and its mirror image need not
move alike: the law is blind to the side index by index, and in no wider sense. Theorem 10 is
about this one pair of readings. A reading that ignores one index (the row sums alone, say) is a
state, when the rates of the other index's moves depend on that index alone, whatever the moves
of the ignored index do. Sufficiency here is record C-071's statement for a
full rectangle; what is added is the converse.

### 5.2 The lumped count by two points (S14)

**Theorem 11 (S14: the lumped count of the whole board).** Let n ≥ 2 and T_k = (row_k + col_k)/2.
T is a state for a conserving medium on the whole board if and only if there are numbers
p_0..p_{n−2}, q_1..q_{n−1} with: at every cell with |i − j| ≥ 2, the row index moves up at p_i and
down at q_i and the column index up at p_j and down at q_j; at a surface cell (k, k) the two
moves that raise an index have rates summing to 2p_k and the two that lower one have rates
summing to 2q_k; at a cell (j+1, j) the moves to (j+2, j) and (j+1, j−1) have rates p_{j+1} and
q_j, and the moves to the two surface cells (j, j) and (j+1, j+1) have rates q_{j+1} + θ and
p_j + θ for one number θ; and the mirror statement at a cell (j, j+1). Then T obeys the one-line
law with rates p, q. The closing laws form a space of dimension 6(n−1).

*Proof.* The field is g_c(i, j) = (c_i + c_j)/2, as for Theorem 1 with w = 1/2, now at every cell
of the board. At a surface cell all four moves exist and
(Qᵀg_c)(k, k) = ½[(r_{i+} + r_{j+})Δ⁺_k c + (r_{i−} + r_{j−})Δ⁻_k c], which must equal c̃_k; so
c̃ = Lc with p_k and q_k half the sums named. At a cell off the surface the condition is (1.1)
with w = 1/2; the two cases |i − j| ≥ 2 and |i − j| = 1 are settled exactly as in the proof of
Theorem 1, on either side of the diagonal. The parameters are 2(n−1) for p and q, 2(n−1) for how
a surface cell shares its moves between the two sides, and 2(n−1) contact numbers. ∎

**What it says.** Away from the cells next to the diagonal the two halves must use the same p and
q. Two things are free: how a surface cell shares what leaves it between the two halves, and one
contact number for each cell next to the diagonal, which may differ between the two halves; so
the moves onto the surface row from two cells that face each other across it may have different
rates. Restricted to patterns that are zero on the inside, a law that sends everything from the
surface cells outward is Theorem 1 with w = 1/2. The lumped count does not tell the two halves
apart.

*Checks:* `check_whole_board.py` (S13: the solution space equals the family for n = 3..6; n = 2;
a different pace on one side breaks it. S14: the solution space equals the family for n = 2..6;
any share at the surface closes; a different pace on one side does not. Two planted errors.)

### 5.3 Counts that tell the two sides apart (S15)

Added after the recheck of this run (`review.md`, section 5); covered by `check_sides_apart.py`,
by the proof below and by the closing check recorded in `review.md`, section 6. The cautions at
the head of section 5 apply: the cells past the diagonal are the records' mirror images, which
have no meaning in the approved text, and amounts that move between cells are the records'
encoding, not Will's picture.

**A picture first.** Theorems 10 and 11 are about counts that cannot tell on which side of the
surface row a cell lies. Now keep a separate tally for each side. *Before*: this run had one
computed number for one such count. *After*: with a tally for each side, of the kinds examined
here, no amount gets from one side to the other. Either the surface row only sends and never
receives, or one side is sealed off from it. The one exception found is at corner cells that the
count reads one by one.

**Lemma B (nothing leaves a region the count cannot follow it out of).** Let X be any finite set
of cells with moves between them, a medium on it (rates r, removal κ), and a count Λ; write λ_x
for what a unit amount at the cell x adds to the count (the column of Λ at x). Let σ be a set of
cells. Call a cell of σ *deep* if every cell it can move to is in σ. Let W be the span of the λ_x
over the deep cells and W_σ the span of the λ_x over all cells of σ. If Λ is a state, then for
every cell x of σ with λ_x in W,

    Σ_{y not in σ} r(x→y) λ_y  lies in  W_σ.

In particular, if the vectors λ_y, for the cells y outside σ that x can move to, are linearly
independent of each other and of W_σ, every rate from x out of σ is zero.

*Proof.* By Lemma 0 there is a matrix M with ΛQ = MΛ. Apply both sides to a unit amount at a
cell x: the left side is v_x := Σ_y r(x→y)(λ_y − λ_x) − κ(x)λ_x, the right side is Mλ_x. If x is
deep, every vector in v_x is in W_σ; so M carries λ_x into W_σ for every deep x, and hence
carries W into W_σ. Now let x be a cell of σ with λ_x in W. Then v_x = Mλ_x is in W_σ. The terms
of v_x with y in σ, and the terms in λ_x, are in W_σ. So the rest, Σ_{y not in σ} r(x→y)λ_y, is
in W_σ. ∎

In words: if the count cannot tell a cell at the edge of a region from the cells deep inside it,
that cell must behave, as far as the count can see, as they do. What it sends out of the region
must not show up anywhere in the count that the region's own cells could not reach.

**The counts.** On the whole board call the cells with i > j the outside and those with i < j
the inside. A cell (i, j) off the surface row adds ½ at band i and ½ at band j of its own side's
count (the even-split count by two points, one for each side; 2n numbers). Three ways to count a
surface cell (k, k): **D**, half of it at band k of each side's count; **E**, by itself, as a
further number for each band; **F**, wholly at band k of the outside's count.

**Theorem 12 (S15).** Let n ≥ 5, and take a medium on the whole board, removal allowed.

- (i) If D or E is a state, every rate into a surface cell is zero.
- (ii) If F is a state, every rate between a surface cell and an inside cell is zero, in both
  directions.

In each case an amount that starts strictly on one side never reaches the other.

*Proof.* The fact used: for n ≥ 5 the vectors ε_i + ε_j with |i − j| ≥ 2 span Rⁿ. They are the
unsigned incidence vectors of the graph on the bands that joins i and j when |i − j| ≥ 2. That
graph is connected (band 0 is joined to 2, …, n−1, and band 1 to 3, …, n−1) and has the triangle
0, 2, 4; and for a connected graph with a cycle of odd length these vectors span (the fact used
in 2.3). For the same reason the vectors ε_i + ε_j over all i ≠ j span Rⁿ once n ≥ 3.

(i) Take σ to be the outside. Its deep cells are those with i ≥ j + 2. By the fact, W is the
whole space of the outside's count (the span of its n unit vectors), so W = W_σ and every cell
of σ has λ_x in W. A cell (j+1, j) can leave σ only to the surface cells (j, j) and (j+1, j+1).
In E these add to the count in
coordinates of their own. In D they add ½ at bands j and j+1 of the inside's count, besides their
part in the outside's. Either way the two vectors are independent of each other and of W_σ, and
Lemma B makes both rates zero. The inside is treated in the same way.

(ii) Take σ to be the outside together with the surface row. Its deep cells are the cells with
i > j; W is the whole space of the outside's count (n ≥ 3), and W = W_σ. A surface cell (k, k) leaves
σ only to (k−1, k) and (k, k+1), which add ½(ε_{k−1} + ε_k) and ½(ε_k + ε_{k+1}) to the inside's
count: independent of each other and of W_σ. So nothing goes from the surface row to the inside.
Then take σ to be the inside: its deep cells are those with j ≥ i + 2, W is the whole space of
the inside's count (n ≥ 5), and a cell (j−1, j) leaves σ only to (j−1, j−1) and (j, j), which add ε_{j−1}
and ε_j to the outside's count. So nothing goes from the inside to the surface row.

The last sentence of the theorem: a move changes one index by one, so to pass from i > j to i < j
an amount must stand on a surface cell on the way. In (i) it cannot arrive there; in (ii) it
cannot go between there and the inside. ∎

**What the closing laws are** (computed for n = 5 and 6, `check_sides_apart.py`; not proved for
general n). In D: one rate for each pair of neighbouring bands, used by both indices, in both
directions and on both sides, with no move onto the surface row; the two sides cannot differ. In
E: the same on each side, but each side with rates of its own, and a surface cell free to send
anywhere; the two sides can differ. In F: on the outside with the surface row, any law of
Theorem 1 at the even split; on the inside, its own rate for each pair of neighbouring bands,
with no move onto the surface row; the two sides can differ. Read as two cast points, the laws
with no move onto the surface row are those in which the two never come to share a band
(two-particle symmetric exclusion, which `reviews/prior_art.md` lists as known to have a count
that forecasts itself).

**Row sums and column sums of each side** (computed, n = 5 and 6; counts A, B, C of the
checker). With a surface cell read by itself (B) or counted half on each side (C), a rate into
the surface row can be non-zero only from four corner cells, (1, 0), (n−1, n−2) and their mirror
images. With a surface cell counted with the outside (A), between the surface row and the inside
only the two end cells of the surface row can send to the inside, and only the inside's two
corner cells can send to the surface row. Each of these cells is alone in its row or in its
column on its side, so the count reads it exactly; Lemma B is silent about a cell the count can
tell from the deep ones. With B or C the closing laws therefore include laws in which an amount
gets from side to side through a corner, in both directions; with A, from the inside to the
outside only (rates of either sign; whether with non-negative rates was not checked). For n = 4 the
statements of Theorem 12 hold by computation; the proof does not reach it (the vectors of the
fact used have rank 3).

**What it says, with Theorems 10 and 11.** For trade between neighbouring cells of the whole
board, and for the counts examined. If the count keeps a tally for each side (D, E, F and, by
computation, A, B, C), no amount gets from one side to the other, except through corner cells
that the count reads one by one; the two sides may then follow different laws, as in E and F.
If the count lumps the two sides (Theorems 10 and 11), amounts may cross all along the surface
row, and the law can then depend on the side only in the limited ways those theorems allow: not
at all in the rate of a row move or of a column move for the row and column sums; only in the
surface cell's share and in one contact number for each side for the lumped count by two points.
Other counts were not examined.

*Checks:* `check_sides_apart.py` (for the six counts and n = 3..6: the rates Lemma B forbids,
worked out from the count alone, are zero in every closing law; for n = 5, 6 the lemma alone
forbids every rate named in Theorem 12; the same rates are zero at n = 4, and at n = 5 with
removal allowed; the fact used, for n = 5..9, and its failure at n = 4; the corner cells; the
closing laws of D, E, F; two planted errors).

## 6. Trade and answer together (S16)

Added after the recheck of this run; covered by `check_trade_and_answer.py`, by the proof below
and by the closing check recorded in `review.md`, section 6.

**A picture first.** Section 1 let places trade with their neighbours and nothing else. Section 2
let them answer the surface and nothing else. *Before*: the two were separate, and one conclusion
of section 1 read as a wall: no trade with non-negative rates that keeps the total, other than
the one in which nothing moves, lets the Shadow forecast itself. *After*: let places do both, on
the records' lattice with three bands or more. Then the one question has one answer. Every place
must answer by a straight line, and each place's pace then counts exactly as a removal in the
trade. So the lists of section 1 with removal say which trades go with which paces. For the
Shadow the removal that section 1 demanded is supplied by settling: the trade may keep the
total, if (with no contact number) the places on the surface row settle faster than the rest, by
exactly the rate at which their two ends would meet.

**Theorem 13 (S16).** Let X, k_x, K, the interval I and U = I^X be as in section 2. For each
(y, z, t) let Q(y, z, t) be a medium on X (rates between cells that have moves between them, and
removal), and let f_x(u, y, z, t) be continuously differentiable in u ∈ I. Consider the law

    de/dt = Q(Ke, z, t) e + ( f_x(e(x), Ke, z, t) )_x ,

and say the summary is *closed* if K applied to the right side is a function Ψ(Ke, z, t) on U.
Throughout, (y, z, t) ranges over the values for which F_y is not empty; elsewhere Q and the f_x
are never used.

- (i) If the summary is closed then, for every (y, z, t) and every e in F_y, K is a state for the
  medium Q(y, z, t) with the number −f_x′(e(x)) added to the removal at each x. And on every rich
  component C there are numbers g_x and τ_x (x ∈ C) with f_x(u, y, z, t) = g_x − τ_x u for u in
  J_x(y).
- (ii) If every place lies in a rich component, the summary is closed if and only if every f_x
  has that form and K is a state for the medium Q(y, z, t) with τ_x added to the removal at x.
  Then dy/dt = M(y, z, t) y + Σ_x g_x(y, z, t) k_x, with M the law of that medium.

*Proof.* Fix (y, z, t) and drop them. (i) Let e ∈ F_y and Kc = 0. For small s the pattern e + sc
is in F_y, so K[Q(e + sc) + f(e + sc)] does not depend on s. Differentiating at s = 0:
K(Q + D(e))c = 0 with D(e) = diag(f_x′(e(x))). This holds for every c in the kernel of K, which is
the first claim (Lemma 0(b)). For e, e′ ∈ F_y subtract: K(D(e) − D(e′))c = 0 for all c in the
kernel, so the diagonal map D(e) − D(e′) carries the kernel into itself, and by Lemma A(4) the
numbers f_x′(e(x)) − f_x′(e′(x)), x ∈ C, have a common value for each component C. Let C be rich
and x′ ∈ C. As in the proof of Theorem 5 there are a circuit c¹ that is non-zero at x′ and a place
x ∈ C outside its support. Take e′ = e + sc¹: the coordinate at x does not move, so the common
value is zero, that is f_{x′}′(e(x′) + sc¹_{x′}) = f_{x′}′(e(x′)) for all small s. So f_{x′}′ is locally
constant on the interval J_{x′}(y), hence constant there; call the constant −τ_{x′}.

(ii) If every place lies in a rich component then by (i) every f_x is a straight line and
D(e) = −diag(τ) for every e, so the first claim of (i) is that K is a state for Q with τ added to
the removal. Conversely, if f_x = g_x − τ_x u and K(Q − diag τ) = MK, then
K[Qe + f(e)] = K(Q − diag τ)e + Σ_x g_x k_x = M·Ke + Σ_x g_x k_x. ∎

With no trade (Q = 0) this is Theorem 5 for such landings: K is a state for the removal τ alone
exactly when τ is constant on components (Lemma A(4)). With no answers (f = 0) it is section 1.
Unlike Theorem 5 it does not ask for one pace: a trade can make up for a difference of paces.

**Corollaries on the records' lattice** (n ≥ 3, where all places form one rich component for
either landing; trade along the records' links, with or without removal κ; the rates and the
numbers τ_x may depend on the reading, on what the surface holds and on time; the τ_x need not
be positive for the statements, and when they are they are paces).

- (a) *Flat Shadow.* The arrivals (with any surface variables) forecast themselves if and only
  if every place answers by a straight line g_x − τ_x e(x), the trade has the rates of Theorem 2,
  and κ(x) + τ_x follows the pattern of Theorem 2: one number κ₀ at places with i ≥ j + 2, κ₀ − θ_j
  at (j+1, j), and κ₀ + P_j + Q_{j+1} at the surface place (j, j). In particular the trade may
  keep the total (κ = 0). If also θ = 0, both ends of every stretch move by one law, every place
  off the surface row settles at one pace κ₀, and the surface place (j, j) settles at the pace
  κ₀ + P_j + Q_{j+1}; with θ ≠ 0 the place (j+1, j) settles at κ₀ − θ_j. The closed law is
  dS_a/dt = P_a(S_{a−1} − S_a) + Q_{a+1}(S_{a+1} − S_a) − κ₀S_a + Σ_x g_x k_x(a).
  Corollary 2a is not contradicted: it is about trade alone.
- (b) *Two points*, n ≥ 6. If and only if every place answers by a straight line, the trade has
  the rates of Theorem 1, and κ(x) + τ_x is the same at every place (Theorem 1b). With a trade
  that keeps the total: one pace for all places.
- (c) *A count that tells the two sides apart*, on the whole board, n ≥ 5, counts D, E, F of
  5.3. If the count (with any surface variables) is closed under a law of trade and answer, the
  rates named in Theorem 12 are zero: by (i), K is a state for the trade with some removal, and
  Theorem 12 holds for any removal. So the trade carries nothing through the surface row,
  whatever the answers. The two sides can still act on each other, but only through the answers:
  what a cell hears is a function of the whole count, both sides' tallies, and of what the
  surface holds.
- (d) *Two sides that answer*, no trade. Let no cell land on both sides' tallies (counts E and F
  land this way; D does not, and under D all the cells of the board are one tied group
  (computed, four to seven bands), so one pace is needed for both sides). A circuit then lies on one side, so every tied group of cells
  lies on one side, and Theorem 5 asks for one pace on each tied group, not one pace for both
  sides.
  With one pace τ_out for the cells that land on the outside's tally and one τ_in for those that
  land on the inside's (and, in E, any pace for a surface cell, which the count reads by itself),
  the count together with what the surface holds obeys a law of its own, by Theorem 6(i),
  whatever the paces and whatever the straight-line answers. So in this class the two halves may
  differ, in pace and in what they are answered, and the count, with what the surface holds, is
  still a state.
- (e) *Round the axis*, n ≥ 6. Let the trade keep the total, have non-negative rates, and keep
  at rest a count π as in Theorem 4 (growing strictly with distance from the centre line). If
  the even-split count by two points is closed under trade and answer, the trade is zero: by (b)
  its rates are those of Theorem 1, so T^{1/2} is a state for the trade alone, and Theorem 4
  makes every rate zero. So under these hypotheses the only law of trade and answer is one of
  answers alone, straight lines with one slope, which is the form of the records' trunk.
  Computed for n = 4 and 5 with two ring counts; for n = 3 it fails, a trade being left when the
  numbers τ_x are not all equal (adding one constant to every τ_x keeps the summary closed, so
  the paces can be taken positive).

Theorem 13 is, as mathematics, Lemma 0 and the Li and Rabitz condition taken together; nothing
in it is claimed as new beyond its use here. What it adds to this run is that the two classes of
law are one, and corollary (a).

*Checks:* `check_trade_and_answer.py` (n = 3..6, exact, with answers that are not linear in the
reading: the Shadow with a trade that keeps the total and faster surface places closes, and its
law is the one stated; with one pace it does not; Two points with the trade of Theorem 1 and one
pace closes, with a second pace at one place it does not (n = 6); an answer that curves at one
place does not close; corollary (e) for n = 4, 5, 6 and two ring counts, by an exact strictly
positive certificate, and its failure at n = 3; for corollary (d), which cells are tied under
the counts D, E, F taken as landings (n = 5); two planted errors).

## 7. The statements in one table

| | reading | laws under which it is a state | proved | check |
|---|---|---|---|---|
| S1 | Two points, any split | both cast points by one law; surface place at rates 1/w, 1/(1−w); a contact freedom | all n ≥ 2 | exact, n ≤ 8 |
| S1b | Two points, removal allowed | as S1, with a removal equal at every place and no other | n ≥ 6 | exact, n ≤ 8 |
| S2 | same, records' class | one profile, α = 1/w, β = 1/(1−w); with detailed balance: half cells and the even split | n ≥ 3 | exact |
| S3 | even split, length-only medium | exactly at 45° (k² = c) | all n ≥ 2 | exact |
| S4 | flat Shadow | both ends of the stretch by one law on the cut points, and removal of a one-band stretch at its closing rate, with a removal equal everywhere and a contact number allowed; no conserving law with non-negative rates except the one in which nothing moves | all n ≥ 2 | exact, n ≤ 8 |
| S5 | a single reading (the fold) | only laws in which that reading's cell never moves toward the other, and moves away at a rate (and is removed at a rate) that depends on that cell alone | all n ≥ 2 | exact, n ≤ 8 |
| S6 | even split, round the axis | with non-negative rates, none but the law in which nothing moves keeps at rest a count that strictly increases with distance from the centre line | all n ≥ 3 | exact, n ≤ 8 |
| S7 | arrivals, places answering only the surface | straight-line answer in the place's own sending, one pace | rich components (n ≥ 3) | exact |
| S8 | same, unequal paces | one summary per pace is the smallest state; loops count what stays hidden | general | exact |
| S9 | the trunk | a quantity that never falls, whatever the paces | general | floats |
| S10 | the fold, continuum, round the axis | the folded density obeys the spreading law plus a current carried by the surface density | all d ≥ 1 | exact |
| S11 | not a state | then nothing stays hidden | computed, n ≤ 8 | exact |
| S12 | the unfolded table | moves by a congruence; inertia kept; a contact term's sign decides the side entered from a product | all n; the last for small times | exact, floats |
| S13 | row and column sums of the whole board | each index by its own one-line rule: a row move's rate does not depend on the column, nor a column move's on the row | all n ≥ 3 | exact, n ≤ 6; Lean (the row half of the new direction) |
| S14 | the lumped Two-points count of the whole board | one profile for every move away from the diagonal, on both halves; any share at the surface cell; a contact number for each half | all n ≥ 2 | exact, n ≤ 6 |
| S15 | the count by two points with a separate tally for each half of the board (three ways to count the surface cells) | none in which an amount gets from one half to the other: nothing arrives on the surface row, or nothing goes between it and the inside | all n ≥ 5 (n = 4 computed) | exact, n ≤ 6 |
| S16 | arrivals, when places both trade and answer | straight-line answers, and a trade for which the reading is a state once each place's pace is counted as a removal | rich components (n ≥ 3) | exact, n ≤ 6 |
