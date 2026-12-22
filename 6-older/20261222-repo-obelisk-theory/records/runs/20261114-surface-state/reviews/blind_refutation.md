tracker #226

# Blind refutation pass on S1 to S11

Reviewer: starscream (independent; not the owner). Agent-written, 2026-11-14.
Commit reviewed: `96190e23` on `claude/obelisk-breakthrough-ff14e7`. I read only `STATEMENTS.md`,
`brief.md` and, for the lattice, `theory/conjectures/C-072-the-45-wall.md`. I did not open
`MATHEMATICAL_DERIVATION.md`, `VERIFICATION/` or any other owner file. All objects below were
built from the definitions in `STATEMENTS.md` with my own code in `reviews/blind/`. Nothing is
committed. Checked arithmetic does not adopt anything.

All commands are run from `records/runs/20261114-surface-state/reviews/blind/` with
`PY=/Users/will/Developer/obelisk/package/.venv/bin/python -B`. "Exact" means rational arithmetic
(`fractions.Fraction`, my own Gaussian elimination). S9 is in floating point and says so.

## Verdict table

| Statement | Verdict | What I ran | Reproduce |
|---|---|---|---|
| S1 | **holds as stated** | Exact closing space (all real rate assignments with `Lam A ker(Lam) = 0`) for n = 2..7 and w = 1/2, 1/3, 3/4, 1/7, 9/10: dimension 3(n−1) every time; the stated family has rank 3(n−1) and spans exactly the same space; the reading's law matrix M computed from a random member equals the stated tridiagonal law entry for entry. Two planted errors in my own family code (q_j for q_i in (c); w and 1−w swapped in (d)) are caught (the swap is invisible at w = 1/2, as it must be). | `$PY s1_s4_s5.py 7`; `$PY planted.py` |
| S2 | **holds as stated** (n = 3..6) | With the stated conditions the reading is a state (exact) for random positive profiles and splits. Each near miss fails: one p^a or q^a entry moved by 1/1000 (including the first and last indices, where the θ freedom of S1 lives), α or β moved by 1/1000, w moved by 1/1000, fully independent random parameters. Whole cells: no split on the grid 1/20..19/20 gives a state; half cells: only 1/2. Detailed balance decided exactly (spanning-tree π, then every link): holds whenever α = β, fails when β = α + 1/1000. At n = 2 detailed balance holds for every α, β (tree), which is why S2 needs n ≥ 3. I also derived the necessary direction by hand from S1's family. | `$PY s2_s3.py` |
| S3 | **holds as stated** (n = 2..6) | State exactly when s = 1; fails at s = 1/2, 2, 999/1000, 1001/1000, 7/3. n = 2 done separately by hand too: the reading's rate on the kernel vector (−1, 2, −1) is 2 − 2s. | `$PY s2_s3.py` |
| S4 | **holds as stated**; (b) only partly checkable | Exact closing space with removal: dimension 3n for n = 3..7, 5 for n = 2; the stated family spans exactly that space; the stated law matches. (a): the conserving part has dimension n; an exact certificate (a strictly positive vector orthogonal to it on the rate coordinates) shows no admissible non-zero member, n = 2..6; also by hand: κ = 0 forces κ₀ = θ = 0 and P_j + Q_{j+1} = 0 with every P, Q a rate, so all zero. (b): κ(k,k) = P_k + Q_{k+1} is true by the family; "the rate at which its two cast points would meet" is not defined in STATEMENTS.md and I could not check it (finding 4). | `$PY s1_s4_s5.py 7`; `$PY s4a_s6.py 6` |
| S5 | **holds as stated** (symbols q̂, κ̂ not defined, finding 5) | Exact closing space for ac and for dn, n = 2..7: equals the stated family; conserving dimension n² − 1; the ac law matches. | `$PY s1_s4_s5.py 7` |
| S6 | **holds as stated**; the hypothesis is sufficient, not necessary (finding 2) | Exact: S1's w = 1/2 family intersected with "π at rest", then an exact decision on the admissible cone (sign test when the space is a line; LP-proposed, exactly verified certificate otherwise). Ring count 2i+1, t = 1/2 and 480 random strictly increasing ρ with random t (n = 3..6, widths up to 10³, t up to 10⁴): only the zero medium every time. n = 2: a non-zero admissible medium exists for every ρ, t tried, as the statement says. Without the hypothesis: fails, e.g. n = 3, ρ = (1, 1, 2), t = 1/2 (rates (0,0)→(1,0) = 1/4, (1,0)→(0,0) = 1/8, (1,0)→(1,1) = 1/8, (1,1)→(1,0) = 1/4, (2,0)↔(2,1) = 1/8 both ways, all others 0; checked: π at rest, T^{1/2} closes, all rates ≥ 0); and non-monotone with no ties, n = 3, ρ = (5, 3, 6), t = 6 (12 non-zero rates, printed by the script). Constant ρ fails for every n. | `$PY s4a_s6.py 6`; `$PY s6_scan.py`; `$PY s6_scan2.py`; `$PY s6_scan3.py` |
| S7 | **holds as stated** (first bullet checked exactly only for polynomial f of degree ≤ 4 on one fibre, n ≤ 4) | Lemma: on 300 random integer K (up to 4 × 7, with zero columns), the diagonals that carry ker K into itself are exactly the functions constant on components (components computed literally from all circuits, and cross-checked against fundamental circuits). Single circuit: n = 2 Two points, circuit (1, −2, 1), f_x(u, y) = c_x φ((u − a_x(y))/c_x) with φ(s) = s³ − 2s² is closed (Σ k_x f_x = 0 exactly on 200 random states) and not affine. Rich: on one fibre of the n = 3 lattice (Two points w = 1/2 and 1/3, flat Shadow) and n = 4 (w = 1/2, Shadow), every closed polynomial summary of degree ≤ 4 (≤ 3 at n = 4) is affine with one common slope; the solution space is exactly the affine family (N + 1 dimensions). The same search at n = 2 finds non-affine solutions, as it should. Lattice: one component for n = 2..6, all three splits and the Shadow; a single circuit at n = 2; rich (corank ≥ 3) for n ≥ 3. | `$PY s7.py`; `$PY s7_closed.py` |
| S8 | (i), (ii), (iii)-count and Shadow formula **hold**; **Two points graph formula refuted for w ≠ 1/2** (finding 1) | Exact: the largest subspace of ker K carried into itself by diag(τ) (kernel of [K; K D; K D²; …]) against Σ_g (|X_g| − rank K|X_g|), the Shadow loop count and the Two points formula, 200 random pace assignments per reading, n = 2..6: count and Shadow formula never differ; Two points formula never differs at w = 1/2 but differs at w = 1/3. Smallest explicit counterexample below. (ii) and "smallest" checked by the argument (difference of two solutions obeys dδ/dt = −diag(τ)δ, so the hidden differences are exactly the invariant subspace), not by simulation. | `$PY s8.py`; `$PY s8_counter.py` |
| S9 | **holds as stated** (floating point) | I rederived dV/dt by hand: Σ_x a_x τ_x (b_x − e_x/(γ − e_x))(γ b_x/(1+b_x) − e_x) + Σ_k κ(1−σ_k)/(2 feed_k area_k) · (A_k − B_k)²(A_k + B_k), with B_k = λ area_k σ_k/(κ(1 − σ_k)); each term ≥ 0, zero only at rest. No sign or factor error in V. My hand gradient matches a complex-step derivative of V to 2e−13. 4000 random states (interior, within 1e−9 of every edge, tiny edges, zero coordinates, paces 1e−6..1e6, K with zero entries, f > 0 and f = 0): no negative term. 60 stiff integrations (Radau, rtol 1e−10) with unequal paces τ_x(t) = base_x(1.5 + sin ω_x t): V never fell beyond 1.4e−15 of its scale. 3000 random non-rest states: dV/dt never ≈ 0. The domain 0 ≤ e < γ, 0 ≤ σ < 1 is forward invariant (checked by hand at each edge). | `$PY s9.py`; `$PY s9_fd.py` |
| S10 | **holds as stated** for d = 1 and axisymmetric d = 2 | Exact Laurent-polynomial arithmetic: the identity on 300 random polynomials for d = 1 on both sides of 0 (x̂ = ±1) and 300 random polynomials in r² and D for d = 2 (Δ = ∂²_r + (1/r)∂_r + ∂²_D). Flipping the sign of any one of the three boundary terms makes it fail (planted). The outward normal of {|x| ≤ D} is ∝ (x̂, −1), so zero normal derivative on the slant is exactly ∂_rρ = ∂_Dρ there, which removes the last term; ∂_Dρ = 0 on D = 1 removes the other; the integration limits do not depend on t. | `$PY s10.py` |
| S11 | **holds as stated** (recomputed, n = 2..7) | Exact unobservable subspace (kernel of the stacked [Lam; Lam A; …; Lam A^{N−1}]) under S1's medium with θ = 0, w = 1/2, all rates one and random rational rates: {0} for S, ac, dn+ac (also dn); the whole kernel, n(n−1)/2, for T^{1/2}. | `$PY s11.py 7` |

## Findings, ranked by severity

**1. (Medium; a stated formula is false as worded.) S8(iii), the Two points graph formula holds only for
the even split.** S8 does not name a split, and S7 in the same section says "Two points (any split)",
so the formula reads as holding for every w. It does not. With w ≠ 1/2 the landing vectors
w·e_i + (1−w)·e_j of a cycle of the band graph are independent unless the cycle goes up as often as it
goes down (its determinant is b^u a^{L−u} − (−1)^L a^u b^{L−u} with a = w, b = 1 − w and u the number of
upward steps), so an even cycle with unequal ups and downs is not a hidden direction. Smallest
counterexample: n = 4, w = 1/3, pace 1 on the places (1,0), (2,1), (3,2), (3,0) and pace 2 on the other
six. The true dimension of the never-seen patterns is 2 (equal to Σ_g(|X_g| − rank K|X_g|), so that
part of (iii) stands); the stated formula gives 3. At w = 1/2 both give 3. With a single pace class the
formula is right for every w (every part contains a surface loop), so the failure needs two classes and
n ≥ 4. Correction: state the formula for w = 1/2, or count, for w ≠ 1/2, the loopless parts whose every
cycle has as many upward as downward steps (the "balanced" parts) in place of the bipartite ones. That
replacement is my reading of the determinant, checked only on the random cases of `s8.py`, not proved.

**2. (Low; true, but the hypothesis is far from what is needed.) S6.** As stated it holds in every case I
tried. The parenthesis "(For n = 2 this is false.)" is right. Strict increase is needed in the sense that
dropping it can break the conclusion (n = 3, ρ = (1, 1, 2), t = 1/2; n = 3, ρ = (5, 3, 6), t = 6;
constant ρ at every n), but it is not the boundary: at n = 4, 5, 6, in 360 random integer ρ, the
conclusion held exactly when no two neighbouring ρ_i are equal, whatever the order (e.g. decreasing
2(n−i)−1 also gives only the zero medium), and for n ≥ 4 the closing media keeping π at rest are already
{0} before admissibility is used. At n = 3 admissibility is what does the work. A reader would take
"strictly increasing" as the reason; the record should say it is a sufficient condition and what was
seen beyond it. Sampled, not proved.

**3. (Low; a step that needs a hypothesis it does not state.) S8(ii), second sentence.** "Every summary
that obeys a law of its own and determines (K e, z) determines every y^(g)" needs that two starting
states with the same summary have the same summary for all later times, i.e. uniqueness for the
summary's own law (or "obeys a law of its own" defined as the summary at time 0 fixing it at every later
time). The uniqueness assumed in S8 covers the full system and the closed system of (i), not an
arbitrary summary's law. Add the hypothesis or the definition.

**4. (Low; undefined term.) S4(b).** "the rate at which its two cast points would meet" is not defined in
STATEMENTS.md, so the half of (b) after "which is" cannot be checked from the statements. The rate
κ(k,k) = P_k + Q_{k+1} itself is right.

**5. (Low; notation.) S5.** q̂ and κ̂ are not defined (they are the common values in j, with q̂_0 = 0
understood); the mirror statement for dn gives no law. Both are easy to infer and my check confirms the
inferred reading, but a statement handed to a blind reviewer should define them.

Observations, not findings: S11's T^{1/2} line is automatic (under that medium T^{1/2} is a state, so its
whole kernel is carried into itself); the content of S11 is the {0} lines, and it is correctly labelled
"computed, not proved in general". In S2 the "if and only if" also holds at n = 2 in my runs; only the
detailed-balance clause needs n ≥ 3.

## What I did not check

- S7, first bullet, in general: only polynomial f of degree ≤ 4 (≤ 3 at n = 4), on one fibre, for the
  lattice landings at n = 3, 4; the general case rests on the lemma (checked) and my own hand argument
  (a connected component of corank ≥ 2 has, for each place, a kernel direction moving it while fixing
  another place).
- S8(ii) by simulation of a non-linear G; I relied on the argument above.
- S10 for d = 2 without axial symmetry and for d ≥ 3; and that a ρ meeting both boundary conditions
  exists with the stated smoothness (not claimed).
- S6 at n = 7, and S6 beyond random samples; the neighbour-tie pattern in finding 2 is sampled.
- S9 exactly: it is floating point; the exact content is my hand derivation.
- Anything in the owner's derivation or verification files (blind by design), and whether any statement
  is new, prior art or already in the records.

REVIEW: pass with changes (5 findings)
