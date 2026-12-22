tracker #226

# Line-by-line proof review of MATHEMATICAL_DERIVATION.md

Reviewer: alpha-trion acting as independent proof auditor (not the owner). Agent-written,
2026-11-14. Commit reviewed: `b95632d163eed37e6e225b9ffed96b1f49019f72` on
`claude/obelisk-breakthrough-ff14e7`. Read: `MATHEMATICAL_DERIVATION.md`, `STATEMENTS.md`,
`VERIFICATION/README.md`, `reviews/blind_refutation.md` (to avoid repeating it). Nothing is
committed; no other file edited. Candidate mathematics about stated encodings; nothing here adopts
anything or says anything about what Will's theory is.

My own computations are in `reviews/proof/` (exact rational row reduction written from scratch,
not the owner's `exact.py`/`lattice.py`):
`/Users/will/Developer/obelisk/package/.venv/bin/python -B solver.py` (S1b dimensions),
`checks2.py` (closing dimensions, the n = 2 whole-cell case), `checks3.py` (Proposition 9 at
n = 3, the flat-count remark of Theorem 4), `checks4.py` (section 1.8 counts). All run from
`reviews/proof/`.

## Verdicts by item

**1. Lemma 0 and (0.1): sound.** From the law, Q_{x′x} = r(x→x′) for x′ ≠ x and
Q_{xx} = −Σ r(x→·) − κ(x), so (Qᵀg)(x) = Σ r(x→x′)g(x′) + Q_{xx}g(x), which is (0.1). In (c)⇒(a)
pick c̃ for a basis of Rⁿ and extend linearly; the proof's "transpose" covers it.

**2. Theorem 1: sound.** Field g_c(i,j) = w c_i + (1−w)c_j, equal to c_k on the surface, so c̃ is
forced. Every move at every place is assigned by exactly one of (a)–(d) (surface: two moves;
i = j+1: i+, j− by (b), i−, j+ by (d); i ≥ j+2: four by (b), (c)). Independence: i ≥ j+2, c_{i+1}
and c_{j−1} are private to Δ⁺_i and Δ⁻_j, then c_i is private to Δ⁻_i because j+1 < i; this also
covers i = j+2 where c_{i−1} = c_{j+1} is shared. Edges i = n−1 (no Δ⁺_i, p_{n−1} = 0) and j = 0
(no Δ⁻_j, q_0 = 0) only delete terms. i = j+1: Δ⁻_i = −Δ⁺_j and {Δ⁺_{j+1}, Δ⁺_j, Δ⁻_j} are
independent; the one merged coefficient gives θ_j. n = 2 (one off-surface place (1,0), θ_0 free)
and n = 3 checked by hand. Converse, law (Lᵀ written out entrywise matches), dimension 3(n−1),
injectivity of (p, q, θ): all correct. My solver: 3, 6, 9, 12, 15 for n = 2..6 at w = 1/3.

**3. Theorem 1b: sound** (one omission, trivial). Extra term −w(κ(i,j)−κ_i)c_i − (1−w)(κ(i,j)−κ_j)c_j
is right. i ≥ j+3: the six functionals split into two blocks spanning {c_{i−1},c_i,c_{i+1}} and
{c_{j−1},c_j,c_{j+1}}, disjoint, so independent (also with edge terms missing). The graph "i ~ j iff
|i−j| ≥ 3" on {0..n−1} is connected exactly for n ≥ 6 (n = 5 leaves band 2 isolated; n = 6:
0–3, 0–4, 0–5, 1–4, 2–5). Sign arguments: i = j+2, relation Δ⁻_i − Δ⁺_j + c_i − c_j = 0 checked;
coefficients on c_i, c_j are −wX, −(1−w)X with X = κ(i,j)−κ₀, must be (λ, −λ), so X = 0, λ = 0.
i = j+1, relation Δ⁺_j − c_{j+1} + c_j = 0 checked; same argument. Both use κ_i = κ_j = κ₀, hence
n ≥ 6, as stated. Omission: the proof does not say that Δ⁺_i and Δ⁻_j drop out first (they hold
the private coordinates c_{j+3}, c_{j−1}); true and one line. **Dimensions recomputed exactly:**
5, 9, 12, 14 for n = 2..5, then 16, 19 for n = 6, 7 (= 3(n−1)+1), identical for w = 1/2, 1/3, 2/7.

**4. Corollaries 1a, 1b: sound; one wrong number in a remark.** Every place used exists for
n ≥ 3: (i,0) for 1 ≤ i ≤ n−2, (n−1,j) for 1 ≤ j ≤ n−2, (i,0) with i ≥ 2, (n−1,j) with j ≤ n−3
(j = 0 needs n ≥ 3). n = 3 done by hand: (1,0)→(2,0) and (2,1)→(2,0) with (a) give wα = 1 and (1−w)β = 1;
(2,0)→(1,0) gives q^d_2 = q^a_2; (2,0)→(2,1) gives p^a_0 = p^d_0; (d) at (1,0) gives θ_0 = 0 and
q^d_1 = q^a_1; (d) at (2,1) gives θ_1 = 0 and p^a_1 = p^d_1. Detailed balance argument correct
(off-surface places connected, product form, both surface links for 1 ≤ k ≤ n−2). Corollary 1b,
n = 2 by hand: 1 = s + θ_0/2 and s = 1 + θ_0/2 force s = 1. **Wrong number:** the remark after
Corollary 1a says the n = 2 whole-cell, all-rates-one case closes "by a law of another form
(θ_0 = 1/2)". With w = 1/2, p_0 = q_1 = 1/2 and (d) 1 = q_1 + θ_0/2 give θ_0 = 1 (and then
p_0 + θ_0/2 = 1 checks). Confirmed exactly by `checks2.py` (ΛQk = 0 on the kernel vector). The
substance (n = 2 is an exception) is right; incidentally the blind review's observation that S2's
"if and only if" also holds at n = 2 is not right in general, this case is a counterexample, which
is why S2 rightly says n ≥ 3.

**5. Theorem 2 and Corollaries 2a, 2b: sound.** (1.2) rederived from the cut-point moves. The
coefficient table rederived: RHS coefficient of c_m is U_{m−1}[a+1 ≤ m ≤ b] + W_{m+1}[a−1 ≤ m ≤ b−2]
− κ_m[a ≤ m ≤ b−1], which gives the five lines including the b − a = 2 case. The numbers
κ_k − P_k − Q_{k+1}, 1 ≤ k ≤ n−2, are equal because the place (k−1, k+3) (exists for
1 ≤ k ≤ n−3) contains k and k+1 inside; n = 3 one number; n = 2 none. P_0 and Q_n as defined make
κ_k = κ₀ + P_k + Q_{k+1} for all k, and the c_a / c_{b−1} lines then give v⁺ = P_a, u⁻ = Q_b
including a = 0 and b = n, so P_0 and Q_n really are rates once n ≥ 3. Dimension 3n (n ≥ 3)
and 5 (n = 2; kernel of the 6-parameter map is P_1 = Q_1 = 0, P_0 = Q_2 = −θ_0, κ₀ = θ_0)
checked by hand and by my solver (5, 9, 12, 15, 18). **Corollary 2a:** for n ≥ 3, P_b (b ≥ 1) is
u⁺ at the surface place (b−1, b), Q_a (a ≤ n−1) is v⁻ at (a, a+1), P_0 is v⁺ at (0,3) = place
(2,0), Q_n is u⁻ at (n−3, n) = place (n−1, n−3); both exist for n ≥ 3 (the same place when n = 3).
Correct. n = 2 correct. Corollary 2b correct.

**6. Theorems 3 and 4: sound.** Theorem 3 and its mirror: surface move j+ (resp. i−) does not
exist, independence of {c_{j+1}−c_j, c_{j−1}−c_j, c_j} gives the result; count of free down-cell
rates n(n−1) plus n−1 gives n² − 1 (my solver: 3, 8, 15, 24, 35). **Theorem 4:** (1.3) recounted:
row k has k off-surface places at p_k and the surface place (weight tρ_k) at 2p_k; row k+1 has
k places (k+1, j ≤ k−1) at q_{k+1} and (k+1, k) at q_{k+1} + θ_k/2. (1.4) recounted: column k
sends from (i ≥ k+2, k) at p_k and from (k+1, k) at p_k + θ_k/2; column k+1 sends back from the
surface place at 2q_{k+1} (weight tρ_{k+1}) and from (i > k+1, k+1) at q_{k+1}. Elimination to
(1.5) redone; ρ_kB′_k − ρ_{k+1}B_k = R_k(ρ_k − ρ_{k+1}) verified; signs and "vanishes only if
q_{k+1} = 0" correct (R_k > 0 for k ≤ n−2). Last row, place (n−1, j), 0 ≤ j ≤ n−3: links
(n−2,j) out q_{n−1} by (c), in p_{n−2} by (b) at the off-surface place (n−2, j); (n−1, j+1) out p_j
by (c), in q_{j+1} by (b) (when j = n−3 the sender (n−1, n−2) is of the i = j+1 kind but this move
is its j− move, type (b), not (d)); (n−1, j−1) out q_j by (b), in p_{j−1} by (c). None of type (a)
or (d): confirmed. Rest equation and the induction j = 0, 1, …, n−3 cover p_0..p_{n−2},
q_1..q_{n−1}; (1.4) then kills θ. n = 3 (only j = 0) by hand: correct.

**7. Section 1.6: sound with a gap in the stated hypothesis.** The argument needs, for every
reading value s that occurs, that the set of patterns considered contains some e° with reading s
together with e° + k for all small k in ker Λ. Then linearity of Q(s,t) extends ΛQ(s,t)k = 0 to all
of ker Λ, and Theorems 1, 1b, 2, 3 apply to each Q(s,t). Positive patterns (an open set) satisfy
this. It fails for a restricted set of patterns, for instance one confined to the products of
C-081 or any invariant set of lower dimension, where more laws can close; the text's "for
patterns that are positive at every place this holds" is right but the remark in Theorem 1
("unchanged if every rate is allowed to depend on … the reading itself") should carry the
hypothesis. Also, "state" there no longer means a constant matrix M but "rate of change a function
of the reading"; the text says the closed law is non-linear, which is the same thing, but S-level
wording should say it.

**8. Lemma A and Theorem 5: sound, with two imprecisions.** (1): the first sentence ("each of
minimal support among kernel vectors non-zero at its free column") is not the right reason; the
fundamental vector of a free column is a circuit because any kernel vector supported in
(pivots ∪ {f}) is a multiple of it. The second sentence's induction (subtract a multiple of a
smaller-support kernel vector to delete one coordinate) proves the claim on its own, so (1)
stands. (2), (3), (4): correct; in (3) a kernel vector restricted to C is the sum of the circuits
in its expansion that lie in C. Note that a place with k_x = 0 is itself a one-place circuit (a
loop): the parenthesis in (4) and the singleton cases of Theorem 5(ii) handle it correctly.
**Theorem 5(i):** D(e) ker K ⊆ ker K by differentiating along kernel directions, Lemma A(4) gives
one μ(e) per component. Richness is used to find, for x′ ∈ C, a circuit through x′ whose support is
not all of C; this silently uses that circuits are incomparable (if one circuit had support C, no
other circuit could exist in C, so "not the support of a single circuit" and "no circuit has
support C" coincide). Worth one sentence. "f′_{x′} locally constant on J_{x′}(y)" follows because
s ↦ e(x′) + s c¹_{x′} covers a neighbourhood (c¹_{x′} ≠ 0); J_{x′}(y) is an interval because it is
the coordinate image of the convex set F_y (and open, since x′ lies in a circuit); locally
constant on an interval gives constant; then μ is independent of e. Correct. (ii) correct (Π_C is
the projection of the direct sum of Lemma A(3); coloops are linear in Ke). (iii) verified by
hand: on F_y, e(1,0) = 2(y_0 − e(0,0)) = 2(y_1 − e(1,1)), and Σ k_x f_x = ε_0(−e10²/2 + e10²/2)
+ ε_1(e10²/2 − e10²/2) = 0. The lattice paragraph: correct; for n ≥ 3 two circuits with
different supports exist, so by incomparability no circuit has full support, so the component is
rich.

**9. Theorem 6: sound with a gap.** (i) correct. (ii) "only if": correct and needs no uniqueness.
(ii) "if" needs uniqueness for the closed system of (i); the derivation assumes it only for the full
system (STATEMENTS.md assumes both). It is closable: any solution (Y, Z) of the closed system lifts
to a full solution from any e(0) with the right y^(g)(0) (solve the linear equation for e with the
forcing G(ΣY, Z, t); the difference y^(g)_e − Y^(g) obeys dD/dt = −τ^(g)D, D(0) = 0), so two reduced
solutions with the same data would give two full solutions with the same data. Add this or the
hypothesis. (iii) correct. **Consequence (a)** still reads "obeys a law of its own" without the
definition that the blind review's finding 3 added to STATEMENTS.md (the summary at one time fixes
its value at all later times); the step "same summary, hence the same future of (y, z)" needs
exactly that. The fix was applied to STATEMENTS.md and not carried into the derivation. (b), (c)
correct. Graph formulas: the divergence-rank and unsigned-incidence-rank facts are standard and
correctly applied; even split only, as now stated.

**10. Theorem 7: the inequality is sound; the Consequences paragraph is a correct sketch of a
weaker claim than the surrounding prose makes.** Recomputed: ∂V/∂e_x = a_x(b_x − f_x) + a_xf_x
− a_x h(e_x/γ) = a_x(b_x − h(e_x/γ)); d/dσ[σ/(1−σ) + σ + 2ln(1−σ)] = (1/(1−σ) − 1)²
= σ²/(1−σ)²; ∂V/∂σ_k = (A_k² − A*_k²)/(2feed_k); dσ_k/dt = (κ(1−σ_k)/area_k)(A_k − A*_k). Both
products have the stated signs (A_k ≥ 0 because e ≥ 0, K ≥ 0; b_x ≥ 0; φ increasing), and zero
only at rest (A + A* = 0 forces σ = 0 and A = 0). Consequences, what is proved: the region is
forward invariant with bounds independent of the paces (b_x ≤ γΣ_kK_xk + f_x, so
e_x ≤ max(e_x(0), γφ(b_max)) < γ; σ is pushed down near 1); V is continuous on that compact set and
increases to a limit. "Approaches the set of resting states" is right if 0 < τ_min ≤ τ_x(t) ≤ τ_max:
the lower bound gives dV/dt ≥ W(state) with W continuous, ≥ 0, zero only at rest; the upper bound
gives a bounded speed, hence W(x(t)) uniformly continuous in t, and Barbalat's lemma with
∫W < ∞ gives W → 0; compactness gives distance to the rest set → 0. The sketch does not say where
the upper bound is used. **Not proved:** convergence to one resting state (the rest set may not be
discrete); the section 2.4 picture's "Paces decide which resting state a run reaches; they cannot
… make one unstable"; and "the paces move the divide between the two basins and nothing else".
For isolated resting states a strict local maximum of V is stable for every pace and a non-maximum
is unstable for every pace, which is close to the picture's claim, but this is not in the text.
Without the pace bounds the approach can fail (τ_x(t) = e^{−t} freezes the sendings). The
"same proof gives more" paragraph is a sketch, not checked.

**11. Proposition 8: sound; one inference in the remark is wrong in d = 1.** Leibniz with lower
limit r(x) = |x| (smooth for x ≠ 0): ∇σ = ∫∇_xρ − c x̂; divergence of ∫_{r(x)}^1 ∇_xρ dD is
∫Δ_xρ − x̂·∇_xρ(x, r); ∫∂_D²ρ = ∂_Dρ(x,1) − ∂_Dρ(x,r); sum gives (3.1). Outward normal of
{|x| − D ≤ 0} on the slant is (x̂, −1)/√2: correct. Total mass: at |x| = 1 the column has length
0, so ∇σ = −c x̂ and the boundary flux cancels; the origin is not discussed but is harmless (d ≥ 2:
∇σ and c bounded, small-sphere flux → 0; d = 1: σ′ jumps by −2c(0) at 0 and that cancels the
−2c(0) from c·sgn x; I checked the bookkeeping). **Wrong inference:** "Two densities with the
same fold and different c have different ∂σ/∂t". div(c x̂) = r^{1−d}∂_r(r^{d−1}c); in d = 1 it is
sgn(x)c′(x), so c changed by a constant on each side of 0 leaves ∂σ/∂t unchanged. In d ≥ 2 the
kernel is c ∝ r^{1−d}, excluded by continuity of c at 0. "Never a state" is very likely true, but
the text should exhibit two admissible densities (meeting both boundary conditions) with the same
σ and different ∂σ/∂t.

**12. Proposition 9: (ii)–(iv) sound; (i) has no proof in the text.** (i) is "proved" by citing
`check_table.py` (finite n) and C-072's `fold_netFlow`; that is not a proof for general n in this
document. It is true and closable in three lines: with θ = 0, w = 1/2 the medium is the unordered
pair of two independent walkers with one-walker generator 𝓛 (I matched every rate: (b), (c), (d)
with θ = 0, and surface rate 2p_k = p_k/w); the ordered pair's law is dP/dt = 𝓛P + P𝓛ᵀ, which
commutes with transposition, and E = (P + Pᵀ)/2 with e(k,k) = P_kk, e(i,j) = P_ij + P_ji.
(ii): Sylvester correct; "every table tends to the same resting product" needs p, q > 0
(irreducibility), unstated. (iii) correct (row sums: E1; 𝓛ᵀ1 = 0 iff columns of 𝓛 sum to zero;
row sums equal T^{1/2}, checked). (iv): the contact bookkeeping is right; E(t) = vvᵀ + tB + O(t²),
v = u + t𝓛u, B = Σθ_ju_ju_{j+1}d_jd_jᵀ with ker B = span 1. The terse argument is complete once
written out: for θ > 0, the form (v·x)² + t xᵀBx vanishes only if x ⊥ v and x ∈ span 1, impossible
since 1·v ≠ 0, and its least eigenvalue is ≥ tμ with μ > 0 uniform near t = 0, which beats O(t²);
for θ < 0, the form is ≤ −tμ|x|² on the (n−1)-dimensional v^⊥ and > 0 at v, giving exactly one
positive and n−1 negative. My own computation at n = 3 (random positive p, q, u; five draws each
sign; t from 1e−4 to 10): (3, 0) positive/negative counts for θ > 0, (1, 2) for θ < 0, at every t,
consistent with the claim and with the "computed, not proved" persistence.

**13. Section 1.8 and the table: 1.8 sound as a computed statement; four table rows overstate.**
I recounted 1.8 with my own solver (diagonal surface moves added): Two points 10, 15, 20, 25 =
5(n−1) (w = 1/2 and 1/3), flat Shadow 7, 10, 13, 16 = 3n−2, across 12, 21, 32, 45 = n²+2n−3, for
n = 3..6 (conserving). The admissibility claim there I did not recheck. Table rows:
- S4 "never a conserving law": proved is "no admissible conserving law except the zero one";
  signed conserving closing media exist (dimension n, P_j = −Q_{j+1}). Same overstatement in the
  1.3 picture ("No law that keeps the total can do it").
- S5 omits half the condition (the inward rate and removal depend on the across cell only).
- S6 "none that keeps a ring count at rest": needs "strictly increasing" and "admissible"; the
  reviewer's counterexamples show the bare row is false.
- S12 "proved: general": (i) is not proved in the text (item 12).
- Also S11 range differs between files (STATEMENTS.md 3 ≤ n ≤ 7; derivation and table n ≤ 8).

## Findings, ranked by severity

1. **(Medium) Proposition 9(i) has no general proof in the derivation.** It cites a finite-n check
   and a record. Close it with the two-independent-walkers argument in item 12.
2. **(Medium) Theorem 7's consequences and the section 2.4 picture claim more than is proved.**
   Proved: dV/dt ≥ 0, invariance with pace-free bounds, and (with paces between two positive
   bounds, the upper bound used for uniform continuity) approach to the set of resting states. Not
   proved: reaching a single resting state, "cannot make one unstable", "move the divide … and
   nothing else". Either prove the isolated-rest-point stability statement or cut the words.
3. **(Low–medium) Four rows of the section 5 table overstate** (S4, S5, S6, S12; item 13).
4. **(Low) Theorem 6(ii) "if" uses uniqueness of the closed system, not assumed in the
   derivation**; Consequence (a) lacks the definition added to STATEMENTS.md after the blind review.
   Both closable (item 9).
5. **(Low) Wrong number:** the n = 2 whole-cell case closes with θ_0 = 1, not 1/2 (item 4).
6. **(Low) Proposition 8 remark:** "same fold, different c ⇒ different ∂σ/∂t" is false in d = 1;
   "never a state" needs an explicit pair (item 11).
7. **(Low) Section 1.6 / Theorem 1 remark (3):** the hypothesis "the considered set is relatively
   open in each fibre" should be stated where the claim is made (item 7).
8. **(Low) Imprecisions:** Lemma A(1) first sentence; Theorem 5(i) uses incomparability of circuits
   silently; Theorem 1b skips the one line removing Δ⁺_i, Δ⁻_j at i = j+1, j+2; Proposition 9(ii)
   limit needs irreducible rates.
9. **(Low) Unproved remark in 1.5:** "with the flat count admissible closing media at rest form a
   family of dimension n−1" has no proof and leaves t unspecified. My computation gives signed
   dimension n−1 for n = 3, 4, 5 and t = 1/2, 1; the admissible part I did not check.

No step was found that makes any theorem's main statement false. All dimension claims I
recomputed (S1, S1b including 5, 9, 12, 14, S4, S5, section 1.8) agree.

## What I did not check

- C-072, C-081, C-083, C-085 and the overnight records cited (I did not read them); in particular
  the 45° reading via C-085 item 4 and the determinant −9/100 of section 4.
- The admissibility claims of section 1.8 and of the flat-count remark of 1.5.
- The "same proof gives more" generalisation after Theorem 7.
- The prior-art attributions.
- I did not rerun the owner's `VERIFICATION/` scripts; my counts come from my own solver.
- Nothing here is in Lean; no Lean was built.

REVIEW: pass with changes (9 findings)
