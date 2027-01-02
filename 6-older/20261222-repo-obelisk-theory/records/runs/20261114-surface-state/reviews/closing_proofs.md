tracker #226

# Closing check: the proofs of S15 and S16

**Role.** An independent reviewer (alpha-trion, Opus), not the owner of this work. Commit reviewed:
`986a23ff` on `claude/obelisk-breakthrough-ff14e7`; changes since `48db34a6` in
`records/runs/20261114-surface-state/`. I wrote my own exact code from `STATEMENTS.md` (scratch in
`reviews/closing_proofs/`). I read the owner's `check_sides_apart.py` only for how it encodes counts
A, B and C, which `STATEMENTS.md` does not define. I ran the owner's two new checkers only at the
end, and only to report what they print. This is candidate mathematics about stated encodings. It
adopts nothing and says nothing about what Will's theory is.

REVIEW: pass with changes (5 findings)

No step I checked makes a theorem false. Lemma B, Theorem 12 and Theorem 13 hold as stated, with
their proofs, and corollaries (a) to (e) hold. Every computed claim I tested reproduced exactly with
my own code. All five findings are about wording, and all are low.

## Findings (all low; most severe first)

1. **Derivation 6, corollary (a), sentence "In particular the trade may keep the total (κ = 0): then
   both ends … settles at the pace κ₀ + P_j + Q_{j+1}".** As written, κ = 0 is said to give "both
   ends of every stretch move by one law" and "every place off the surface row settles at one pace
   κ₀". Both need θ = 0 as well. The parenthesis "(with no contact term)" can be read either as a
   condition or as a consequence. With κ = 0 and θ ≠ 0 the place (j+1, j) settles at κ₀ − θ_j, and
   the summary still closes: I checked an exact instance at n = 3 to 6 with random θ, and the stated
   closed law also holds with θ ≠ 0 (`trade_output.txt`, `extra_output.txt`). `STATEMENTS.md` S16
   already states the condition ("with κ = 0 everywhere … and θ = 0"). *Replacement:* "In particular
   the trade may keep the total (κ = 0). If also θ = 0, both ends of every stretch move by one law,
   every place off the surface row settles at one pace κ₀, and the surface place (j, j) settles at
   κ₀ + P_j + Q_{j+1}; with θ ≠ 0 the place (j+1, j) settles at κ₀ − θ_j."

2. **Derivation 6, corollary (e), last sentence, "(their signs were not examined)".** The sign
   question has a one-line answer. Adding one constant c to every τ_x keeps the summary closed,
   because K(Q − diag τ − cI) = (M − cI)K. So the n = 3 failure also holds with every pace positive.
   I checked an exact instance: ρ_i = 2i+1, t = 1/2, an admissible trade with 9 positive rates that
   keeps π at rest, paces (3, 2, 1, 3, 2, 3), non-linear answers, closed (`extra_output.txt`).
   *Replacement:* "(adding one constant to every τ_x keeps the summary closed, so the paces can be
   taken positive)".

3. **Derivation 5.3, "Row sums and column sums of each side", two places.** (a) "and only the
   inside's two corner cells can arrive" should say where they arrive. What is computed (by the
   owner's checker and by mine) is that the inside's two corner cells are the only inside cells that
   can send onto the surface row. (b) "With B or C the closing laws therefore include laws in which
   an amount gets from side to side through a corner" leaves out A. With A, a random exact member of
   the closing space carries an amount from the inside to the outside (through (0, 1) → (0, 0) or
   (1, 1), then on to the outside), and never the other way: (1, 0) → (0, 0) is forced to zero (n = 4,
   5, with and without removal; `abc_counts_output.txt`, `abc_A_detail_output.txt`). The paragraph
   "What it says" ("except through corner cells") is consistent with this. *Replacement:* "… and only
   the inside's two corner cells can send to it. … With B or C the closing laws include laws in which
   an amount gets from side to side through a corner, in both directions; with A, from the inside to
   the outside only."

4. **Derivation 5.1, "What it says", sentence "A reading that ignores one index (the row sums alone,
   say) is a state whatever the moves of that index do."** Read literally, this says the row sums
   alone are a state with no condition at all. In fact they are a state exactly when the row moves'
   rates depend on the row alone; it is only the ignored index's moves that are unrestricted (the
   wording recheck's computation was of this kind). *Replacement:* "A reading that ignores one index
   (the row sums alone, say) is a state, when the rates of the other index's moves depend on that
   index alone, whatever the moves of the ignored index do."

5. **`VERIFICATION/SurfaceStateLemmas.lean`, header comment, the list of theorems.** Seven of the
   eight theorems are described, and each description is correct. `answer_sign_eq_zero` (the equality
   case, used for "with equality only at a resting state") is not listed. *Replacement:* change the
   bullet to "`answer_sign`, `answer_sign_eq_zero`, `store_sign`: the two products whose signs make
   the quantity V of S9 never fall, and the case in which the first vanishes." Changing this comment
   changes the file's sha256, which is recorded in `VERIFICATION/README.md`.

## Line-by-line results

**Lemma B (5.3).** Sound in full generality. Lemma 0 gives some M with ΛQ = MΛ, by its (b) ⇒ (a)
construction. One fixed M is enough, even when the rows of Λ are dependent and M is not unique.
Column x of ΛQ is v_x = Σ_y r(x→y)(λ_y − λ_x) − κ(x)λ_x; I checked this against (0.1). For a deep x
every term of v_x lies in W_σ, so M carries each such λ_x, and hence W, into W_σ. For x ∈ σ with
λ_x ∈ W, v_x = Mλ_x ∈ W_σ. The terms with y ∈ σ and every multiple of λ_x lie in W_σ, so what is
left, Σ_{y∉σ} r(x→y)λ_y, lies in W_σ. The "in particular" clause is immediate.

My refutation attempt (`lemma_b.py`): 1485 random instances, each with 3 to 7 cells, random
directed moves and 1 to 4 count rows. In 770 of them the rows were dependent (a kernel in c ↦ Λᵀc).
The counts included repeated columns, zero columns and negative entries. Half the instances allowed
removal. The closing space was computed exactly, every subset σ was tested, and the conclusion was
checked on a basis of the closing space. That is 781,703 conclusions tested, with no counterexample.
With the hypothesis λ_x ∈ W dropped, the same test finds violations in 135 of 300 instances
(`lemma_b_plant_output.txt`), so the test can fail.

**Theorem 12 (S15).** The spanning fact holds. The graph joining i and j when |i − j| ≥ 2 is
connected for n ≥ 4 and has the odd cycle 0, 2, 4 once n ≥ 5. At n = 4 it is the path 2–0–3–1,
which is bipartite, so the rank is 3. Ranks computed: n = 3 gives 1; n = 4 gives 3; n = 5 to 9 give
n.

Which cells are deep, region by region:

- In the outside, the deep cells are those with i ≥ j+2. The cell (j+1, j) is not deep, because
  both surface cells it borders exist.
- In the outside together with the surface row, the deep cells are those with i > j. Every surface
  cell has at least one move into the inside, so none is deep.
- In the inside, the deep cells are those with j ≥ i+2.

In each case W = W_σ: the whole block of that side's count when n ≥ 5, and for the outside with
the surface row already when n ≥ 3. The independence claims hold modulo W_σ:

- D: the two surface vectors at (j, j) and (j+1, j+1) reduce to ½ε_j and ½ε_{j+1} in the other
  side's block.
- E: they are coordinates of their own.
- F: from a surface cell, the vectors ½(ε_{k−1} + ε_k) and ½(ε_k + ε_{k+1}) in the inside's block
  are independent of each other and of the outside's block. From (j−1, j), the targets ε_{j−1} and
  ε_j in the outside's block are independent of the inside's block.

Every move onto a surface cell starts at a cell (j+1, j) or its mirror image, so the cases are
complete. The last sentence of the theorem holds for rates of either sign: the surface entries,
then the other side's entries, solve linear equations with no inflow, so they stay zero.

My exact closing spaces (`t12_output.txt`; dimensions of D, E, F):

| n | conserving: D, E, F | removal allowed: D, E, F | named rates |
|---|---|---|---|
| 3 | 9, 24, 14 | 15, 33, 20 | non-zero (8, 8 and 4 of them), with and without removal |
| 4 | 3, 24, 15 | 8, 36, 22 | zero |
| 5 | 4, 24, 16 | 7, 39, 23 | zero |
| 6 | 5, 30, 20 | 7, 38, 22 | zero |

The descriptions of the closing laws match exactly at n = 5 and 6 (`families_output.txt`): the
family I built from the words of S15 and the computed space have equal dimension, and their sum has
the same dimension.

- D: dimension n − 1. One symmetric rate for each pair of neighbouring bands, for both indices and
  both halves, including moves out of a surface cell, with no move onto a surface cell. The reading
  in which a surface cell's outgoing moves are free instead is not in the space.
- E: dimension 6(n − 1). A symmetric rate for each pair of neighbouring bands on each half, and
  every move out of a surface cell free.
- F: dimension 4(n − 1). S1 at w = 1/2 on the cells with i ≥ j, a symmetric rate for each pair of
  neighbouring bands on the inside with no move onto the surface row, and nothing between.

At n = 4 the D family is still the whole space, while E and F have more (24 against 18, 15
against 12). The text claims the descriptions only for n = 5 and 6.

**Counts A, B, C (5.3 paragraph).** I re-implemented A, B and C in the owner's encodings. All the
computed claims hold at n = 4, 5, 6, conserving and with removal (`abc_counts_output.txt`):

- B and C: the only senders into the surface row are (1, 0), (n−1, n−2) and their mirror images,
  and all eight of their rates into it can be non-zero.
- A: from the surface row to the inside, only (0, 0) → (0, 1) and (n−1, n−1) → (n−2, n−1); from the
  inside to the surface row, only the senders (0, 1) and (n−2, n−1).

The corner cells are exactly the cells of each region with λ_x ∉ W, that is, where Lemma B is
silent. "Alone in its row or in its column on its side" is true with "side" meaning the strict
halves. For count C the corner's row on its side also carries half a surface cell; the operative
fact is λ_x ∉ W. On the wording, see finding 3.

**Theorem 13 (S16).**

- *First claim of (i).* Differentiating along kernel directions is valid. U = I^X is open, so
  e + sc ∈ F_y for small s, and Q is evaluated at Ke = y, which is fixed. This gives K(Q + D(e))c = 0
  on the kernel. Q + D(e) is the medium with removal κ − f′(e(x)), so "−f_x′(e(x)) added to the
  removal" is the right sign. A test with the opposite sign at the surface places fails to close
  for n = 3 to 6.
- *Lemma A(4) and the rich component.* Subtracting the conditions at e and e′ cancels Q, so Lemma
  A(4) applies to D(e) − D(e′). The rich-component step of Theorem 5 uses only the circuits of K,
  so it is valid with Q present. It gives one slope τ_x for each place, not one for each component.
- *J_x(y) is an interval*, as the coordinate image of a convex set.
- *The converse in (ii)* is direct, and does not need richness.

Exact tests (`trade_output.txt`; non-linear answers g_x(y) built from y_0², y_0·y_{n−1}² and a
constant, and rates that depend on the reading):

- (a), n = 3 to 6. With θ = 0 and with random θ, the summary closes with the stated paces, and the
  stated closed law holds. It does not close with one pace, with the opposite sign at the surface
  places, or with an answer that curves at one place.
- (b), n = 3 to 6, w = 1/2 and 1/3. One pace closes. A second pace at any one of three tested places
  does not close. A trade with its own removal κ and κ + τ constant closes.
- Validation of my code: it reproduces S1 (3(n−1)), S1b (5, 9, 12, 14, then 16 at n = 6) and S4
  (3n; 5 at n = 2). So at n ≤ 5 the closing space with removal is larger than Theorem 1 with one
  constant removal, and (b) correctly needs n ≥ 6.
- (c) follows from the first claim of (i) and from Theorem 12, which holds for any real removal:
  its proof never uses κ, and the removal runs above confirm it.
- (d), n = 5, with the counts taken as landings (my own matroid components):
  - D: one component of all 25 cells, nullity 15 (rich).
  - E: the outside (10 cells, nullity 5), the inside (10 cells, nullity 5), and 5 surface cells
    that lie in no circuit.
  - F: the outside with the surface row (15 cells, nullity 10), and the inside (10 cells, nullity 5).
  - With paces 2 on the outside and 7 on the inside (and a third pace for E's surface cells), E and
    F close and D does not.

  The step "no cell lands on both tallies ⇒ every circuit lies on one side" is correct: the blocks
  are disjoint coordinates, so Kc = 0 splits block by block, and minimality does the rest.
- (e). (b) at n ≥ 6 gives Theorem 1 rates with κ + τ = τ constant, so T^{1/2} is a state for the
  conserving trade alone, and Theorem 4 (n ≥ 3, ρ strictly increasing and positive, t > 0) applies.
  The hypotheses match. Computed with ρ_i = 2i+1, t = 1/2 and with ρ_i = (i+1)², t = 1/3:
  - n = 4: the trade is forced to zero, by an exact strictly positive certificate (Stiemke).
  - n = 5 and 6: the space of closing laws whose trade keeps π at rest has no trade at all, even
    with rates of either sign.
  - n = 3: there is a non-zero admissible trade, with paces that are not all equal (finding 2).

**Corrections to text reviewed earlier.**

- Theorem 10's dimension sentence: right. The 4(n−1) parameters are read off the rates.
- 5.1 "What it says": right, apart from finding 4.
- 5.2 "What it says": right. Restricted to patterns zero on the inside, the conditions of S14 with
  no share sent inward reduce to S1 at w = 1/2, and T restricted to those patterns is T^{1/2}.
- The picture at the top of 2.4 now matches consequence (4), which needs the bounds.
- The "Checks" line of 2.1 and the sentence in Theorem 5(i) ("up to a factor") now say exactly what
  is proved.

**Lean.**

- `git diff 48db34a6 986a23ff` on `SurfaceStateLemmas.lean` changes only the header comment (12 lines
  in, 9 out, all inside the opening comment).
- `sh VERIFICATION/leanc.sh` printed 8 lines, one per theorem, each `depends on axioms: [propext,
  Classical.choice, Quot.sound]`, for `multiple_of_circuit`, `diag_const_on_circuit`, `answer_sign`,
  `answer_sign_eq_zero`, `store_sign`, `ring_sign`, `single_circuit_example` and `whole_board_rows`.
  Exit code 0.
- sha256 `b20fd889a79df003d9a26325ca5eeb654fc3bf0b84f1874a381d76199d9d01f2`, which matches
  `VERIFICATION/README.md`.
- The header's descriptions match the theorem statements. The one exception is the omission in
  finding 5.

## What I ran

All runs use `/Users/will/Developer/obelisk/package/.venv/bin/python -B`, in
`reviews/closing_proofs/`. The outputs are saved next to the scripts.

- `t12.py`: closing spaces of D, E, F for n = 3 to 6, conserving and with removal, and the spanning
  fact for n = 3 to 9 (1.6 s).
- `families.py`: the descriptions of the closing laws.
- `abc_counts.py` and `abc_A_detail.py`: counts A, B, C.
- `lemma_b.py`: the random refutation attempt (14 s), and `lemma_b_plant.py`: the planted error.
- `trade.py`: (a), (b), (d), (e) and the validation of my code.
- `extra.py`: (a) with θ ≠ 0, and (e) at n = 3 with positive paces.
- Own library: `xla.py` (exact row reduction) and `closing.py` (the closing space from Lemma
  0(b)).
- At the end, the owner's checkers, read-only: `check_sides_apart.py` printed "55 of 55 checks
  pass; 2 of 2 planted errors caught", and `check_trade_and_answer.py` printed "40 of 40 checks
  pass; 2 of 2 planted errors caught".

## What I did not check

- n ≥ 7 for any computed claim of S15.
- Whether laws that cross through a corner under B or C can have non-negative rates.
- n ≥ 7 for corollary (e) by computation. It is proved there, by (b) with Theorem 4.
- Corollary (d) at n other than 5.
- Theorem 13 on landings other than the records' two and the counts D, E, F.
- The wording of `BREAKTHROUGH_RESULT.md`, `NEXT_DECISIVE_STEP.md` and `FAILURE_BOUNDARIES.md`,
  which is the wording reviewer's part.
- The prior art.
- The Lean proofs beyond compiling them and comparing them with the header.
- Whether the main checkout's prebuilt library is the pinned one.

STATUS: done
