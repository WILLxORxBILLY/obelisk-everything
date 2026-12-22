tracker #226

# Recheck of the proofs and of the Lean file (after the second review)

**Role.** Independent rechecker (agent-written, 2026-11-14). I did not write this work. I rechecked
what changed between `b95632d1` and `48db34a6` in `records/runs/20261114-surface-state/`, and what
those changes touch, on commit `48db34a6` of branch `claude/obelisk-breakthrough-ff14e7` (working
tree clean). I did not use the owner's `probe_two_sides.py`, `check_whole_board.py`,
`check_fold_identity.py` or `check_table.py`; my own code is in `reviews/recheck_proofs/`.

Candidate mathematics about stated encodings. Nothing here adopts anything, chooses a law or a
landing, or gives a meaning to any word of Will's.

**REVIEW: pass with changes (6 findings)**

No step was found that makes a theorem false. Every exact claim I was asked to check holds in my
own computation. The findings are about prose that says more than the theorems (two of medium
severity), one picture missing a hypothesis, and four wording or reference points about Lean
coverage and records.

## Findings, most severe first

### 1. Medium: "the two sides must follow one rule" is false for S14 as worded; the contact numbers may differ between the sides

- **Where.** `MATHEMATICAL_DERIVATION.md` section 5, the "What it says" paragraph after Theorem 11
  ("p and q are used on both sides, so a difference between the inside and the outside is not
  allowed"; "as long as the two sides are alike"). The same claim appears in
  `BREAKTHROUGH_RESULT.md` section 5, bullet "A surface with two sides" (lines 227 to 228: "only
  if the law is the same on both sides"), in its item 7 (lines 85 to 86, "one rule holds on both
  sides"), and in `NEXT_DECISIVE_STEP.md` question (a) (lines 58 to 59: "S13 and S14 say no" to a
  law "in which the forward and back rates differ between the two sides at some band").
- **What is wrong.** Theorem 11 itself, and S14 in `STATEMENTS.md`, give the cell (j+1, j) and its
  mirror (j, j+1) separate contact numbers: at (j+1, j) the moves onto the surface have rates
  q_{j+1} + θ_j and p_j + θ_j, at (j, j+1) they have q_{j+1} + φ_j and p_j + φ_j, with θ_j and φ_j
  free and independent. The proof's own count ("2(n−1) contact numbers") and the table row ("a
  contact number on each side") say so. So the forward rate (j+1, j)→(j+1, j+1) and the forward
  rate (j, j+1)→(j+1, j+1), both moves that raise an index from band j, may differ between the two
  sides. My code confirms it: for n = 2..6, the member with θ_0 = 3 and φ_0 = −1/2 (all else
  random) is a state. What must agree on both sides is p and q on every move except the two moves
  onto the surface from the cells next to it.
- **Narrowest replacement** (derivation): "Away from the cells next to the surface the two sides
  must use the same p and q. What is free is how a surface cell shares what leaves it between the
  two sides, and one contact number for each cell next to the surface, which may differ between
  the two sides; sending everything to one side is Theorem 1 (the edge)." In
  `BREAKTHROUGH_RESULT.md` lines 227 to 228: "only if the law is the same on both sides, except at
  the surface cell and in one contact number on each side". In `NEXT_DECISIVE_STEP.md` (a): "S13
  says no for the pair of row and column sums; S14 says the lumped count allows a difference only
  in the moves onto the surface from the cells next to it."

### 2. Medium: the S13 "What it says" paragraph claims an exhaustive pair of cases that no theorem gives

- **Where.** `MATHEMATICAL_DERIVATION.md` section 5, "What it says" after Theorem 10: "A surface
  that is an edge (sections 1.1 to 1.5) and a surface that makes no difference (this section) are
  the two cases in which readings of this kind forecast themselves; a surface that is a crossing
  between two different sides is not one of them."
- **What is wrong.** Theorem 10 is about one reading (the pair of row and column sums). "Readings
  of this kind" is not defined, and Theorem 11, in the same section, gives a reading of the same
  kind (the lumped count) that is a state under laws in which the surface cell does make a
  difference (any share between the sides; side-dependent contact numbers, finding 1). So the
  "two cases" sentence is not a consequence of the theorems and is contradicted by the next one.
- **Narrowest replacement.** "For the pair of row and column sums, Theorem 10 shows that the
  surface must make no difference to the rates. For the lumped count, Theorem 11 shows it may make
  a limited one: a share at the surface cell and a contact number on each side. Neither theorem
  says anything about other readings."

### 3. Low to medium: the picture at the top of 2.4 drops the hypothesis that part (4) needs

- **Where.** `MATHEMATICAL_DERIVATION.md` section 2.4, "A picture first": "they cannot change
  whether a resting state that stands alone is stable".
- **What is wrong.** Part (4) proves this only with the paces between two positive bounds; its
  instability half uses (2), which fails without the bounds (as (2) itself says). Without a lower
  bound the claim is not proved and plausibly false: if the paces are integrable in time, a run
  started near an isolated resting state that is unstable only in the directions of the sendings
  moves by an amount of the order of its distance from it (Grönwall), so the state can become
  stable in Lyapunov's sense. The rest of the picture is within what is proved ("level spots" are
  the resting states by (3), also at the edge of the set; "no run can circle for ever" holds for
  any positive paces, since dV/dt = 0 only at rest).
- **Narrowest replacement.** "…they cannot change, as long as the paces stay between two positive
  bounds, whether a resting state that stands alone is stable…".

### 4. Low: the Lean coverage is described slightly more widely than the Lean statements

- **Where.** `MATHEMATICAL_DERIVATION.md` 2.1, "Checks" ("Parts (2) and the forward half of (4)
  are also proved in Lean"); the docstring of `VERIFICATION/SurfaceStateLemmas.lean`, lines 10 to
  12 (the same words); `MATHEMATICAL_DERIVATION.md` section 5 opening ("a Lean proof of the new
  direction of Theorem 10").
- **What is wrong.** `diag_const_on_circuit` proves that d is constant on the support of each
  circuit; the forward half of Lemma A(4) is constancy on each component, which needs the further
  (easy) step along chains of tied places, not formalised. `whole_board_rows` proves the half of
  the new direction of Theorem 10 for the row index; the column half is the same argument with
  indices exchanged and is not separately formalised (the Lean docstring and the table row "Lean
  (one direction)" say this correctly; the section 5 opening does not).
- **Narrowest replacement.** 2.1 and the docstring: "Part (2), and the step of the forward half
  of (4) that gives constancy on the support of each circuit". Section 5 opening: "a Lean proof of
  the row-index half of the new direction of Theorem 10 (the column half is the same with indices
  exchanged)".

### 5. Low: the recheck is cited as done, at a file that does not exist

- **Where.** `BREAKTHROUGH_RESULT.md` lines 165 to 166 ("were then rechecked once
  (`reviews/recheck.md`)"); `review.md` section 5, line 129 (`reviews/recheck.md`);
  `MATHEMATICAL_DERIVATION.md` section 5 opening ("and by the recheck recorded in `review.md`").
- **What is wrong.** At `48db34a6` there is no `reviews/recheck.md`, and `review.md` section 5 says
  the recheck's verdict is "added below once it is in". The result file states it in the past
  tense. This report is `reviews/recheck_proofs.md`.
- **Narrowest replacement.** Cite the recheck files by their actual names
  (`reviews/recheck_proofs.md`, and any others) once they are committed, and until then say "are
  to be rechecked".

### 6. Low: two wording points in the proofs

- **Where.** (a) `MATHEMATICAL_DERIVATION.md` 2.2, proof of Theorem 5(i): "if some circuit had
  support C it would be the only circuit in C". (b) Section 5, Theorem 10: the statement and proof
  do not mention the dimension 4(n−1) that S13 in `STATEMENTS.md` claims.
- **What is wrong.** (a) By Lemma A(2) it is the only circuit up to a non-zero factor. (b) The
  dimension is immediate (the a^±, b^± are read off the rates, so the map from parameters is one to
  one) but is not said; I confirmed it exactly for n = 3..6.
- **Narrowest replacement.** (a) "the only circuit in C up to a factor". (b) Add after the law:
  "The parameters are read off the rates, so the closing media form a space of dimension 4(n−1)."

## What I checked and found sound

**1. Section 5, Theorems 10 and 11 (S13, S14).** Proofs read line by line.

- Theorem 10, sufficiency: (Qᵀg)(i, j) splits as stated. Necessity: with G = 0 the functional
  φ_i(F) equals G̃_j − G̃_{j′}, a number not depending on i, for every F, so the φ_i are one
  functional; φ_0 is a multiple of F_1 − F_0 (row 0 has no move down), φ_2 does not involve F_0
  (this needs row 2, hence n ≥ 3), so φ_0 = 0; then each bracket vanishes because Δ⁺_i and Δ⁻_i
  involve F_{i+1} and F_{i−1} respectively. Edge rows (0 and n−1) are handled by "those that
  exist". Correct.
- Theorem 11: at a surface cell all four moves exist and the field changes by ½Δ^±_k c along both
  moves of each sign, so p_k and q_k are half the sums; off the surface the condition is (1.1) at
  w = 1/2 and its analysis on the mirror side is the same with the indices exchanged (the field is
  symmetric). Cells (j+1, j) and (j, j+1) give r→(j, j) − q_{j+1} = r→(j+1, j+1) − p_j separately.
  The count 6(n−1) is right.
- My own code (`board.py`, from the definitions under "The whole board"): unknowns are the rates on
  all directed links; the condition is Λ Q K = 0 with K a basis of ker Λ, solved exactly; the
  family is built from the statement; equality is family ⊆ solutions and equal dimension.

      n=2 S13 (row,col): solution dim=6 family rank=4 family inside=True EQUAL=False
      n=2 S14 T:         solution dim=6 family rank=6 family inside=True EQUAL=True
      n=3 S13: 8 = 8 EQUAL      S14: 12 = 12 EQUAL
      n=4 S13: 12 = 12 EQUAL    S14: 18 = 18 EQUAL
      n=5 S13: 16 = 16 EQUAL    S14: 24 = 24 EQUAL
      n=6 S13: 20 = 20 EQUAL    S14: 30 = 30 EQUAL

  So S13 holds for n = 3..6 with dimension 4(n−1) and fails at n = 2 with dimension 6, exactly as
  stated; S14 holds for n = 2..6 with dimension 6(n−1). The one-line law for T holds exactly with
  random parameters (n = 2..6). Adding 1 to any one rate at the cells (0,0), (1,0), (0,1),
  (n−1, n−2), (n−2, n−1), (n−1, n−1) breaks S13 in every case (0 of 8 or 16 kept), and at (0,0),
  (1,0), (0,1), (n−1, n−2), (n−2, n−1) breaks S14 in every case (0 of 6 or 14 kept). A member of
  S14 with different contact numbers on the two sides is a state (finding 1).
- The two "What it says" paragraphs: findings 1 and 2.

**2. Section 2.4, consequences (1) to (4) and "Not proved".** (1): the bounds on b_x and σ_k do not
involve the paces; e_x ≥ 0 and σ_k ≥ 0 are kept (the rates are ≥ 0 at those faces). (2):
dV/dt ≥ W with τ_min is right (only the products in the sendings carry τ, each ≥ 0); the upper
bound gives a Lipschitz path, so W(state(t)) is uniformly continuous; Barbalat and compactness
give approach to the zero set of W, which is the set of resting states. Valid for paces that vary
in time between the bounds. (3): at an edge resting state (e_x = 0 needs b_x = 0; σ_k = 0 needs
A_k = 0) every one-sided slope of V also vanishes, so (3) holds there too. (4): with a strict
maximum, V(rest) − V is positive definite on the set near the rest and non-increasing, and the
closed ball meets the set in a compact piece, so the usual argument gives stability with no use of
the pace bounds; attraction uses (2) inside a ball with no other resting state, which isolation
gives. Without a maximum, a start with larger V that stayed in such a ball would by (2) tend to the
rest and so to a smaller V, impossible. The parenthesis is correct: a nearby point y with
V(y) = V(rest) is itself a local maximum, so along the run from y, V is constant for a short time,
dV/dt = 0 ≥ W(y) ≥ 0 forces W(y) = 0, so y is at rest, against isolation; this works at points on
the edge of the set as well, since the run stays in the set. "Not proved" is accurate. The
picture: finding 3.

**3. Section 4.** Proposition 9(i): the medium with θ = 0, w = 1/2 is the labelled pair of
independent walkers lumped by exchanging labels (rates checked move by move, including the cells
(j+1, j) and the surface cells at 2p_k, 2q_k); the labelled law dP/dt = 𝓛P + P𝓛ᵀ commutes with
transposition, and E = (P + Pᵀ)/2. Correct. (iv): the contact moves add (θ_j/2)e(j+1, j)d_jd_jᵀ;
from u uᵀ, E(t) = v vᵀ + tB + O(t²) with B = Σθ_ju_ju_{j+1}d_jd_jᵀ; the bound "least value ≥ tμ" is
right (for t ≤ 1, (v·x)² + t xᵀBx ≥ t((v·x)² + xᵀBx), and the bracket is positive on unit vectors
uniformly for small t because Σv_k = Σu_k > 0); the negative case by Courant–Fischer on v^⊥.
Sound. Exact check (`table_and_small.py`): dE/dt = 𝓛E + E𝓛ᵀ, and with random θ the same plus the
contact term, for n = 2..6, all True.

**4. Section 3, the explicit δ** (`fold_pair.py`, exact polynomial arithmetic, radial Laplacian in
two dimensions): only even powers of r (so δ is a polynomial in x); column sums vanish; ∂_rδ − ∂_Dδ
vanishes at D = r; ∂_Dδ vanishes at D = 1; δ(x, |x|) = 32r³(1−r)³; the difference of the fold's
rates computed directly as ½∫_r^1 (Δ_x + ∂_D²)δ dD equals 16r²(1−r)²(4 − 7r) (coefficients 64r²
− 240r³ + 288r⁴ − 112r⁵), and Proposition 8's surface term gives the same; its value at r = 1/2 is
1/2. The inference follows: δ satisfies the linear boundary conditions, so ρ + δ is admissible
whenever ρ is (and is positive for ρ a large constant), the two have the same fold and different
fold rates at the same instant, so the fold's rate is not a function of the fold.

**5. Smaller edits.** Theorem 1b's added line: Δ⁺_i and Δ⁻_j each carry a coordinate (c_{i+1},
c_{j−1}) no other functional carries; the only relations are (1, −1, 1, −1) for i = j+2 and
(1, −1, 1) for i = j+1, and the opposite-sign requirement against the same-sign coefficients
−w(κ − κ₀), −(1−w)(κ − κ₀) forces κ = κ₀. Correct; my dimensions with removal are 5, 9, 12, 14 for
n = 2..5 and 16, 19 = 3(n−1)+1 for n = 6, 7, at w = 1/2 and 1/3, as stated. Lemma A(1): the minimal
b among vectors with support strictly inside supp a is a circuit, and the induction is on support
size; correct. Theorem 5(i): correct up to finding 6(a). Theorem 6: the added hypothesis
(uniqueness for the law of (i)) is what "if" uses, and the lifting argument is right (solve the
linear equations for e with the forcing; the lifted sums obey the same linear equation as y^(g),
so coincide; z then solves its equation), with the regularity of the forcing left implicit in
"solutions exist". The level count in 1.5: with ρ constant and t = 1/2 the closing media that keep
the count at rest have dimension n − 1 for n = 3..6 (2, 3, 4, 5), and the all-ones fold with half
cells is a non-negative member. The hypothesis in 1.6 and Remark (3) is exactly what the argument
uses. θ_0 = 1 at n = 2 (with p_0 = q_1 = 1/2), and that medium is a state.

**6. The Lean file.** Compiled with
`sh records/runs/20261114-surface-state/VERIFICATION/leanc.sh`. Output, verbatim:

    'SurfaceState.multiple_of_circuit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'SurfaceState.diag_const_on_circuit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'SurfaceState.answer_sign' depends on axioms: [propext, Classical.choice, Quot.sound]
    'SurfaceState.answer_sign_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
    'SurfaceState.store_sign' depends on axioms: [propext, Classical.choice, Quot.sound]
    'SurfaceState.ring_sign' depends on axioms: [propext, Classical.choice, Quot.sound]
    'SurfaceState.single_circuit_example' depends on axioms: [propext, Classical.choice, Quot.sound]
    'SurfaceState.whole_board_rows' depends on axioms: [propext, Classical.choice, Quot.sound]

No warning, no error, exit code 0 (about 49 s wall). sha256 of `SurfaceStateLemmas.lean`:
`c564c7ded49c8065e71b737ff4c0fa7b370a49d13edb6f987312a4c464fd72cb`, which matches
`VERIFICATION/README.md`; sha256 of `leanc.sh`:
`4803eb927fa58b49c65166d715fae5cac44d6b0069e37bbd3400049a6b2695db`. No `sorry`, `admit` or `axiom`
in the file.

Statement by statement:

- `multiple_of_circuit`: `IsCircuit` encodes "kernel vector with no non-zero kernel vector of
  strictly smaller support inside its support", which is the text's definition (it does not
  require c ≠ 0, but the theorem assumes c x ≠ 0). This is Lemma A(2). Matches.
- `diag_const_on_circuit`: the hypothesis is "the diagonal map keeps the kernel", the conclusion is
  constancy on the support of one circuit. Matches the step used, not quite the wording "forward
  half of (4)" (finding 4).
- `answer_sign`, `answer_sign_eq_zero`: with u = e_x/γ ∈ [0, 1) and b = b_x ≥ 0, the product of
  b − u/(1−u) and b/(1+b) − u is the e-product of Theorem 7 up to the positive factors a_x, τ_xγ.
  The Lean hypothesis u < 1 is weaker than the text's 0 ≤ u < 1. Matches.
- `store_sign`: (A² − B²)·c(A − B) ≥ 0 with A, B, c ≥ 0 is the σ-product up to 1/(2 feed_k), with
  B = A*_k and c = κ(1 − σ_k)/area_k. Matches; the equality case of the store product is not in Lean
  and is not claimed to be.
- `ring_sign`: B = ρm + R, B′ = ρ′m + R with m = k + 2t > 0, R = R_k > 0 (k ≤ n−2), ρ < ρ′,
  q ≥ 0; all available in the proof of Theorem 4 at that point. Its four conclusions are d_k ≥ 0,
  c_k ≤ 0 and the two vanishing cases. Matches.
- `single_circuit_example`: with y_0 = e00 + e10/2 and y_1 = e11 + e10/2 (that is y = Ke for the
  landing ε_0, (ε_0+ε_1)/2, ε_1), the two coordinates of Σ_x k_x f_x are identically 0. It is a
  ring identity, but that identity is exactly what the example claims; not vacuous.
- `whole_board_rows`: hypothesis H is Lemma 0(c) for the pair of readings, restricted to fields
  F_i (G = 0): the row moves' contribution equals Ft i + Gt j. This is exactly what the text's proof
  takes, and no more. Conclusion: row-move rates do not depend on the column, for n ≥ 3 (the proof
  uses row 0 or row 2, so n ≥ 3 is used). H is satisfiable (constant rates), so not vacuous. It
  proves the row-index half only (finding 4).

The documents' claim that the classification theorems themselves are not formalised is accurate.

## What I ran

- `sh …/VERIFICATION/leanc.sh` (output above; saved in `recheck_proofs/leanc_output.txt`), and
  `shasum -a 256` on the Lean file and `leanc.sh`.
- `recheck_proofs/board.py` (S13, S14; output `board_output.txt`), `recheck_proofs/fold_pair.py`
  (the δ of section 3; output `fold_pair_output.txt`), `recheck_proofs/table_and_small.py`
  (Proposition 9(i) and (iv); Theorem 1b dimensions n = 2..7; the level count of 1.5, n = 3..6;
  θ_0 at n = 2; output `table_and_small_output.txt`); helper `recheck_proofs/rr.py` (rational row
  reduction). All with `/Users/will/Developer/obelisk/package/.venv/bin/python -B`, exact
  arithmetic with `fractions.Fraction`.

## What I did not check

- n = 7 and beyond for S13 and S14 (the proofs cover all n; my code went to n = 6).
- Whether the Theorem 11 family's admissible (non-negative) members include ones in which the two
  sides differ (finding 1 is about real rates; with p_j > 0 and q_{j+1} > 0, small θ_j ≠ φ_j of
  either sign are admissible, but I did not run a sweep).
- The sections not changed after the second review, beyond the lines named in my brief; the
  owner's scripts, the `run_all.py` suite and the planted errors; the prior-art claims; the rest of
  `BREAKTHROUGH_RESULT.md`, `FAILURE_BOUNDARIES.md` and `NEXT_DECISIVE_STEP.md` beyond the lines
  quoted in findings 1 and 5.
- That the main checkout's prebuilt library matches the pinned Mathlib (I used `leanc.sh` as
  given). No `lake` command was run; the file is not part of the repository's Lean build.
- Finding 3's "plausibly false" without the pace bounds is an argument, not a constructed
  counterexample.

STATUS: done
