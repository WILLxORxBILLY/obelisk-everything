tracker #226

# Last look: the mathematics of the last additions

**Role.** Independent reviewer, not the owner. I review commit `44e8de6a` on branch
`claude/obelisk-breakthrough-ff14e7`, and only what `git diff 986a23ff 44e8de6a` changed in the run
folder. This is candidate mathematics about stated encodings. Nothing is adopted, and this report
says nothing about what Will's theory is.

REVIEW: pass with changes (5 findings)

The mathematics added since the closing check holds as worded except in the places below. None
of the findings touches a theorem's conclusion. Findings 1 to 3 are gaps or overstatements in the
*sketched* argument of NEXT_DECISIVE_STEP.md. Findings 4 and 5 are precision fixes.

## Findings (most severe first)

**1. NEXT_DECISIVE_STEP.md, "The cheapest first test", sentence "At a resting state every rate is
zero, so every slope of such a quantity is zero."** This does not follow from the sign condition
the paragraph before derives for the places. That condition is only "slope × rate is never
negative", and a product that is never negative allows a non-zero slope wherever the rate is zero.
The step needs one more condition. Suppose the coordinate's rate is not flat to first order at
the resting state, meaning its row of the law's matrix of slopes is non-zero. Then a non-zero
slope s would make the product, which is about s·(that row)·d for a small displacement d, take
both signs nearby. So the slope is zero. The sketch also uses, without saying so, two further
conditions: the law is differentiable at the resting state, and the quantity's conditions hold
on a whole neighbourhood of that state. *Replacement:* "At a resting state every rate is zero. If
a coordinate's rate is not flat to first order there, a non-zero slope in that coordinate would
make the product take both signs nearby, so the slope is zero (this, the differentiability of the
law at the resting state and the conditions holding on a neighbourhood of it are assumed)." The
alternative is to define "has the sign of" strictly, with zero exactly when zero. In that case
the sentence "for the places this sign condition follows from the freedom of the paces" has to be
weakened, because the freedom of the paces gives only the product inequality.

**2. Same section, "It can strike out replies, which is support for (b) and no more", and the
conclusion of "What the first test gave".** The test strikes a reply only from having a quantity
*of S9's kind*, and S9's kind requires the sign condition in each of the surface's holdings by
definition. Questions (a) and (b) range over every pace-free quantity that never falls and stops
only at rest. Such a quantity need not have that sign condition in the holdings: the paces force
it only in the places' coordinates. So a reply struck out here can still have a quantity of the
kind that (a) and (b) ask about. *Replacement:* "It can strike out replies from having a quantity
of S9's kind. That is support for (b) restricted to such quantities, and no more. A quantity that
never falls but lacks the sign condition in the holdings is not reached by this test." In "What
the first test gave", "against the two other tables tried, the landing table is doing real work"
should then end with "for quantities of S9's kind".

**3. Same section, "that reply has no quantity of S9's kind near that state (none that is not flat
there in some coordinate)".** The parenthesis can be read as excluding any quantity that is
non-flat in at least one coordinate. That is stronger than the argument, which needs the
quantity to be non-flat in *every* coordinate. *Replacement:* "(none whose slope has a non-zero
first-order part in every coordinate there)".

**4. Same file, "What the first test gave", third bullet, "with a_x/c_x in place of a_x in the two
sums of V that run over the places' own amounts".** My derivation is below. It confirms the
sentence when the drive is added after the factor, that is b_x = c_x·Σ_k K_xk σ_k A_k/F_k + f_x.
Then ∂V/∂e_x = a_x Σ_k K_xk σ_k A_k/F_k + α_x f_x − α_x h(e_x/γ). With α_x = a_x/c_x this is
(a_x/c_x)(b_x − h(e_x/γ)), which has the sign of de_x/dt.

If instead the factor multiplies the drive too, so b_x = c_x(Σ_k … + f_x), only the cost sum
changes, and the drive sum keeps a_x.

The feeds can be any positive numbers F_k, as long as the same F_k are used in the reply and in
V's two band sums. The store step ∂V/∂σ_k = (A_k² − A*_k²)/(2F_k) holds for any F_k > 0. So the
probe's choice of the multiplied table's feeds is one admissible choice, not a requirement.

*Replacement:* add "(the drive f_x added after the factor; if the factor multiplies the drive as
well, only the cost sum changes; any positive feeds may be used, the same in the reply and in V)".

**5. STATEMENTS.md, S16, bullet "On the whole board, n ≥ 5 … the rates that S15 names for that count
are zero."** The argument is right: Theorem 13(i) makes K a state for Q(y, z, t) with a removal
added, S15 holds for any removal, and its rates are those of Q. But closure constrains Q(y, z, t)
only where y = K e for some e ∈ U. Where y is not of that form, Q is never evaluated and is
arbitrary, so "are zero" read for every (y, z, t) is false. *Replacement:* "… are zero at every
(y, z, t) with y = K e for some e ∈ U."

## What I confirmed

**Item 1 (S16, the two new bullets).**
- (i) Correct up to finding 5. My own exact computation at n = 5, with removal free, found no
  named rate alive in any closing medium of D, E or F. The closing dimensions with removal were
  7, 39 and 23.
- (ii) Correct as worded, both directions.
- "No circuit contains both a cell with i < j and a cell with i ≥ j", for E and F and every n:
  K is block-diagonal across the halves (and, for E, the surface cells), so every minimal kernel
  vector lies in one block.
- Components at n = 4, 5, 6, computed exactly from fundamental circuits:
  - D: all n² cells form one rich component.
  - E: the cells with i > j form one rich component, the cells with i < j another, and each cell
    (k, k) is in no circuit.
  - F: the cells with i ≥ j form one rich component and the cells with i < j another.
- "Exactly when":
  - *If*: when τ is constant on each component, each level set of τ is a union of components,
    so ker K splits along the level sets, each y^(g) is a linear function of K e, and S8(i) gives
    the law.
  - *Only if*: when τ is not constant on some component, ker K does not split along the level
    sets (components are the finest separators), so some y^(g) is not fixed by K e, and S8(ii)
    rules out a law of its own.
  - Computed: the summary closes with random paces constant on components, in 3 trials at each
    n. It fails whenever one cell's pace is changed inside a component, for every component at
    n = 4, 5, 6. It also fails with pace 2 on the outside cells with j = 0 under E at n = 5.

**Item 2.**
- Definition and sketch: right as a sketch, apart from findings 1 to 3.
  - Places: the sign condition follows from the freedom of the paces (send one pace to infinity).
  - Holdings: the condition is assumed, as the file says.
  - Two linear forms whose product is a positive-semidefinite quadratic form are proportional
    with a non-negative factor, or one of them is zero. Proportionality fails only when the
    slope's linear part is zero, which is "flat to second order", as stated.
  - A positive diagonal times a non-negative diagonal times a symmetric H has real eigenvalues:
    D·H has the non-zero eigenvalues of D^{1/2} H D^{1/2}, which is symmetric.
  - The sketch is called a sketch and is not called proved.
  - "Complex eigenvalues strike out the reply" and "real eigenvalues show nothing" are right,
    within findings 1 to 3.
- Probe run: printed 4.93e-03 and 2.58e-02 on three bands, 8.72e-03 and 1.56e-02 on four, and
  exactly 0 for the trunk and for the doubled row. That matches "0.005 and 0.026" and "0.009 and
  0.016". The sign check covers 3000 products (60 trials × (9 + 14 + 27)) with smallest relative
  value 0.0, and the control gives −1.00.
- The probe does what the section says. The places' rows of the matrix of slopes scale by the
  paces and the resting state does not depend on them, so diag(τ, 1)·J(1) is correct.
- The complex pairs are not a finite-difference artefact. I wrote an independent analytic
  Jacobian; it agrees with the probe's to 1e−9, and at the worst paces the imaginary parts are
  2.6e−3 to 1.7e−1 (`probe_robust_output.txt`).
- (iii) Right, with the conditions of finding 4.
- (iv) Question (b) ("up to a positive factor for each place", what is sent back a slope field)
  now matches what the probe found.

**Item 3 (MATHEMATICAL_DERIVATION.md).**
- Section 5.1's new sentence is right. The row sums alone are a state exactly when each row
  move's rate depends on the row only. This is Theorem 10's argument without G, and the sentence
  states the sufficient half.
- Section 5.3's paragraph is right. My own exact computation for count A at n = 5 found:
  - alive from the surface row to the inside: only (0,0)→(0,1) and (4,4)→(3,4);
  - alive from the inside to the surface row: only from (0,1) and (3,4);
  - no inside cell reachable from the strict outside through alive rates;
  - a strict-outside cell reachable from the inside.
  So "with A, from the inside to the outside only" holds.
- Section 6's picture, corollary (a) (the cases θ = 0 and θ ≠ 0, κ = 0), corollary (d)'s last
  sentence and the S15 row of the table are right.
- Corollary (e)'s parenthesis is right: K(Q − diag τ − cI) = (M − cI)K, and the answers stay
  straight lines.
- The 2.4 Checks line names three theorems that exist in the Lean file, and
  `answer_sign_eq_zero` is the vanishing case.

**Item 4 (Lean).**
- `git diff 986a23ff 44e8de6a` on `SurfaceStateLemmas.lean` shows only the header comment
  (2 insertions, 1 deletion).
- `sh leanc.sh` exited 0 and printed eight lines, each `depends on axioms: [propext,
  Classical.choice, Quot.sound]`, for the eight theorems listed in the README, with no warning.
- sha256 of the working file and of the file at `44e8de6a`:
  `a13d2358a8c4bc6e10e6a1c6b39f9433b8cd1d5710b1d0661208a1ef53a2f7f4`, as the README says. At
  `986a23ff` it was `b20fd889…9d01f2`.
- No `sorry`, `admit` or `axiom` in the file.

## What I ran

In `reviews/last_look_math/`:
- `board.py`: my own row reduction with Fractions, the counts D, E, F and A, components,
  closure without trade, and closing media with removal.
- `run1.py` → `run1_output.txt`: components and closure at n = 4, 5, 6.
- `run2.py` → `run2_output.txt`: S15's rates with removal at n = 5, and the crossing direction
  for count A.
- `probe_output.txt`: the owner's probe, run as instructed.
- `probe_robust.py` → `probe_robust_output.txt`: the analytic Jacobian.
- `leanc_output.txt`: the Lean compile.

## What I did not check

- Wording, ledger and record citations, for example whether C-072 item 1 supports the new
  sentence in section 0.
- The other changed files: BREAKTHROUGH_RESULT.md, FAILURE_BOUNDARIES.md, review.md and the
  VERIFICATION README text beyond the hash.
- The closing reviewers' own scripts.
- n > 6 for the components.
- A proof of the sketched eigenvalue argument beyond the points above.
- Whether any reply outside the four tables tried has complex eigenvalues.

STATUS: done
