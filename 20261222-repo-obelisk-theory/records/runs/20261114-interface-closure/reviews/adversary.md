tracker #226

# Adversarial review: interface closure

**Role.** Independent mathematical adversary (starscream). I am the reviewer, not the owner, and wrote
none of the reviewed files. **Commit reviewed:** `221af3cd27c43c2842c58dafa35d7fab79f8e96e` on branch
`claude/obelisk-breakthrough-ff14e7`, run folder `records/runs/20261114-interface-closure/`. Lean file
sha256 `d566d9ca…a9c7`, the same as in the README. Agent-written, 2026-11-14.

REVIEW: pass with changes (11 findings)

None of the statements tagged **Proved** or **Lean** turned out false. I read every proof line by line
and attacked I4 (a), I4 (b), I4b, I5, I6 and I9 with my own exact code, and none of them broke. Four
sentences do say more than is true, and I have a counterexample for each. Two of them are "Computed"
claims that read as covering every law in a family. One is a gloss inside I6. One is a board corollary
of I4b with a hypothesis missing. The rest is wording and checker coverage.

## Findings, most severe first

**1. I9 (e) is false as a statement about every law of its kind, and so is the conclusion RESULTS draws
from it (medium-high).**
- STATEMENTS I9 (e): "For laws of links and paired moves the same all along the surface in how they
  change depth, the least is still 2n − 1 *(Computed, n = 4..7)*."
- RESULTS §6: "for paired-move laws that treat each diagonal alike the count is still 2n − 1 (computed)".
- The text printed by `check_lower_bound.py` at line 236 says the same.

*Counterexample* (`adversary/cex_depth_uniform.py`, case (C); output in `cex_depth_uniform.out`). Take
n = 4, links and paired moves, and a law the same all along the surface: the depth numbers are closed,
checked exactly. All 48 links have positive rates and no rate goes straight across. The law is
irreducible, amounts pass both ways through the surface row, and the two halves have different depth
totals. For this law the two sector masses close with **5 = 2D + 3** numbers, not 7. Case (B) of the
same file gives 6. The construction picks a column eigenvector v of the chain on depths with
χ_O·v = χ_I·v = 0, one supported on each half. For a fixed v the eigen-equations are linear in the depth
totals, and I solved them by hand.

This also undercuts the framing in I9 (e) and RESULTS §6 that the laws reaching 2D + 3 are "built for
the purpose" while laws treating each diagonal alike need 2n − 1. Some laws that treat each diagonal
alike reach the optimum too. The check only ever tried one random such law at each n.

*Replacement:* "For the one random law of this kind tried at each n = 4..7, the least was 2n − 1. It is
not 2n − 1 for every such law: at n = 4 a law the same all along the surface, with every link positive
and nothing straight across, reaches 2D + 3 = 5 (`reviews/adversary/cex_depth_uniform.py`)." Then drop
or rewrite the "built for the purpose" contrast in RESULTS §6 and STATEMENTS I9 (e).

**2. The computed sentence in I4b is false read as covering every law (medium).**
- STATEMENTS I4b: "*(Computed, n = 3..7:)* for laws the same all along the surface the outside's mass
  alone already needs all 2n − 1 depth numbers."
- RESULTS §1: "For the natural family above it needs all 2n − 1 (computed for three to seven bands)."

*Counterexample* (`cex_depth_uniform.py`, case (A)). Take n = 3 with links only, all 24 links positive,
an irreducible law, and the depth numbers closed. The outside's mass alone closes with **4** numbers,
not 5. Both masses together still need 5, as I4 (c) says. The check tried one random law per n.

*Replacement:* "for the random laws of this kind tried, all 2n − 1. Not for every such law: at n = 3
there is one where 4 suffice."

**3. The board corollary in I4b is missing "links only" (medium).**
- STATEMENTS I4b: "On the board with every link at a positive rate: at least n + 1 numbers, of rank at
  least n − 1 on the inside, one for each depth of the other half."
- RESULTS §1: "with every single move at a positive rate, the observer needs at least n + 1 numbers".

The proof uses L_O = n, and that holds only when no paired move is present. The general part of I4b
explicitly allows moves straight across, so a reader will take paired moves to be allowed here as well.

*Counterexample* (`adversary/cex_I4b_paired.py`, output in `cex_I4b_paired.out`). Take the I9 (b) laws
built by my own code: every link positive, irreducible.
- n = 5: the outside's mass alone needs 5 numbers, against the stated n + 1 = 6. The rank on the inside
  is 2, against the stated n − 1 = 4.
- n = 7: 7 numbers against 8, and rank 3 against 6.

*Replacement:* "On the board, for a law of links alone with every link at a positive rate: …"

**4. I6's gloss "that is, it determines the amount on every inside cell" is false (medium).**
Full rank of the observation restricted to the inside cells does not make each inside cell's amount
readable. A reading can equal the unit reading of an inside cell on the inside and still be nonzero on
the surface row or the outside. RESULTS §4 repeats the gloss: "the observer must in effect know the
amount on every cell of the other side".

*Counterexample* (`adversary/cex_I6_irreducible.py`, output in `cex_I6_irreducible.out`). Take n = 3, a
law of links with all present rates equal to 1, hypothesis (H) satisfied and the law irreducible. The
least closed observation containing the outside's band tally has 8 numbers, and its rank on the inside
is 3 = n(n−1)/2. Yet the amount on the inside cell (0, 1) cannot be read from it. Only (0, 2) and (1, 2)
can. `search_I6.py` found 11 such laws in 400 tried, at n = 3, 4 and 5. Neither the rank bounds of I6
nor the "plus n" ever failed in that search.

*Replacement:* "restricted to the inside cells it has rank n(n−1)/2, that is, every reading of the
inside cells alone is the inside part of some reading in the observation." Change RESULTS §4 to match,
for example "the observation restricted to the other side has full rank (it need not read every cell
there)".

**5. The headline wording drops hypotheses (medium-low).**
- RESULTS, "The answer": "If both cast points may also move at once, the least is about half of that:
  n numbers when n is odd, n + 1 when it is even." The table column "least, single and paired moves"
  says the same. Both leave out **"and no rate straight across"**, and with straight-across rates the
  least is open by the files' own account (REMAINING item 2). Add the condition to the sentence and to
  the table header.
- RESULTS, the picture: "And no observer who knows how much is on each side can keep fewer than 7,
  whatever the law." This needs "for every irreducible law of single moves with rates not negative". A
  middle cell that only receives gives 2 numbers, as RESULTS §2 itself says.
- RESULTS §1: "it is attained exactly by every law that treats the cells of each diagonal alike". Change
  this to "every irreducible law that …".
- STATEMENTS I4 (c): "over all laws". Change this to "over all irreducible laws with rates not
  negative".

**6. The prior-art sentence states the bound the wrong way round, and nearby prior art is not named
(low).** STATEMENTS §2 says: "the classical distance argument that bounds the number of distinct
eigenvalues of a graph by its diameter". The classical result is a *lower* bound, diameter + 1.
DERIVATION §4 states it correctly. Likely closest prior art for I4 and I4b, from my memory: I did not
check this, since I was not allowed network access. It is the distance-partition lower bound on the
dimension of controllable or observable subspaces of networked linear systems (Zhang, Cao and Camlibel,
IEEE Trans. Automatic Control, about 2014). That is the same argument, applied there to one set of
leader nodes. The files claim no novelty, and that is right. Name this line of work as something to
search before any novelty wording appears.

**7. I1: "the least addition to Λ is unique as a space" is wrong (low).** The least closed observation
K is unique. A complement of U(Λ) inside K, which is what "the addition" would be, is not. Say instead
"the least closed observation containing Λ is unique."

**8. I6's last sentence is outside its own hypotheses and is misworded (low).** "If no inside cell ever
moves toward the surface row, the rank is 0." This contradicts (H), which requires every inside cell to
lower its column index, that is, to move toward the surface. It also holds for the *least* closed
observation, not for "any closed observation". Reword it as a separate remark about the least closed
observation, outside (H).

**9. RESULTS §1 understates what the Lean theorem assumes (low).** RESULTS says the bound is "compiled
in Lean … with one standard fact taken as a hypothesis". The levels are also hypotheses: in
`interface_lower_bound` they enter as the `Graded` structure, not as D_O defined by distances. The Lean
header and DERIVATION §4 say this; RESULTS should too. Apart from that, the Lean statement matches I4 (a)
(see "Confirmed" below).

**10. Checker coverage (low).**
- I planted my own errors in a scratch copy of the suite (`adversary/plant_errors.py`, output in
  `plant_errors.out`). The suite does **not** notice when the band tally's weight on the column index
  is changed from ½ to ⅓ in `board.tally_rows`: everything passes at nmax = 5. So the I6 and I7 checks
  confirm properties that hold for generic weights, not the stated definition.
- Making `is_closed` always return True is caught by a single check, in `check_depth`. The "closed" and
  "exactly" checks in `check_lower_bound` and `check_minimal_state` still pass.
- Making `irreducible` always return True is caught only because `check_lower_bound` crashes.
- An off-by-one in `radius` is caught.
- `check_minimal_state.py` sets `closed = True` without checking for n ≥ 10, yet still prints "the level
  numbers are closed". This matters only for nmax ≥ 10.
- DERIVATION §6 says "(b), (c) for n = 3..12 with exact laws", but the documented run (`run_all.py 7`)
  covers n = 3..7.
- Every "exactly d" read off a rank modulo a prime that I traced does have an upper bound established
  separately (a closed observation checked exactly, or the whole space), as the README says.

**11. Part of the I9 (d) search proves nothing (low).** STATEMENTS I9 (d) and REMAINING item 2 cite "at
n = 3 and 4 no grouping … into fewer than 2D + 3 groups". At n = 3 that holds trivially: a grouping with
every group inside one sector has at least 3 = 2D + 3 groups. Only n = 4 carries information. My own
additions to the open question are listed under "What I ran".

## Confirmed

- **I4 (a), (b), I4b (general part), I8.** Lemmas 1, 2 and 3 and both independence arguments are
  correct, with the right off-by-ones: f_k = 0 on O_d for d ≥ k; g_k = 0 on O_d for k ≤ d + 1; the
  index m is evaluated on O_{m−1}. "Exit cell", D_O and L_O are the notions the proofs need. "Moves"
  means moves of positive rate, which is implicit in "bring an amount" (also note that taking allowed
  moves instead would only weaken the bound, not break it). The bound reads D_O + D_I + 3 the same way
  in STATEMENTS, DERIVATION, RESULTS and the README.
- **I9 (d), symmetric laws.** The step "g_k ≥ 0 on O_{k−1}" is terse but true: a cell of O_{k−1} is at
  least k moves from I, so only first arrivals at step k contribute.
- **I5.** The triangular W^(m), the peeling argument and the exchange-symmetric "exactly" all hold. My
  search set rates to zero wherever the hypothesis allows, with 600 laws at n = 2..5, and found no
  violation. The bound was attained.
- **I6.** E kills exactly the alternating vector and has rank n − 1. G has rank n − 1. The Sylvester
  bound gives n − m − 1 on depth −m. The single polynomial condition is z·v = 0, with both vectors
  built from cofactors; for equal rates z and v are both alternating and z·v = n ≠ 0. The "plus n"
  holds because the vectors ε_i + ε_j over i ≠ j span Rⁿ for n ≥ 3. The straight-across case holds.
- **I3.** The "if and only if" is the classical lumpability criterion. I recounted the free numbers
  independently: 6, 16, 30, 48 for n = 2..5, which equals 2n² − 2.
- **I4 (d).** I recounted the groupings: 74,759 tried, exactly 8 closable, all with 7 groups.
- **I2 (c).** Lemma C, the spanning fact (the graph joining bands at least 3 apart is connected, with an
  odd cycle 0, 3, 6, for n ≥ 7), the positive readings u for D, E and F, and both regions for F are all
  correct.
- **I9 (a), (b), (c).** I checked (a) by search for n = 3..40, and also that D_O = D when every move
  except straight across has a positive rate. I built the (b) law with my own code for n = 3..8: closed,
  irreducible, nothing straight across, and exactly 2D + 3 numbers. ⌈(n−3)/2⌉ = ⌊(n−2)/2⌋ holds.
- **Lean.** I rebuilt it with `sh leanc.sh`: exit 0, ten `#print axioms` lines, each naming only a
  subset of `propext`, `Classical.choice`, `Quot.sound`. There is no `sorry`, `admit` or `axiom`.
  - `interface_lower_bound` versus I4 (a). The hypotheses are satisfiable, so the theorem is not
    vacuous. Orientation is consistent: `Q y x` is the rate from x to y, columns sum to 0, `step` is hQ,
    and `hstat` is Qπ = 0. The theorem is more general than I4 (a) in one respect: it assumes no
    irreducibility, only a positive resting pattern and graded sectors.
  - Two bridges are not formalised: the existence of π, and the fact that levels defined by distance
    satisfy `Graded`. The header says both, truthfully.
  - The `level_*` theorems match I9 (a) for the outside half. `level_surface` omits k + 1 < n, which is
    harmless. The mirror half is not formalised, which is trivial.
- **Owner's suite.** `run_all.py 7`: all five checkers pass, 187 checks, 15 planted errors caught, about
  7 s.

## What I ran (all under `reviews/adversary/`, exact rationals unless marked "float")

- `la.py`, `board_mine.py`: my own linear algebra and board code, written from the statement sheet
  only. Nothing is imported from `VERIFICATION/`.
- `test_I4_random.py`: 7,453 irreducible random systems in total over 3 seeds. Kinds: sparse, dense,
  directed cycles, one-way rings, paths, and level-lumped chains with middle sets of 1 to 3 cells. Moves
  straight across were included or not, and sector sizes varied widely.
  - No violation of I4 (a), I4 (b) or I4b, including the bound on the rank off O.
  - Equality held in 3,621 cases. In every one of them the I8 basis checked out exactly.
- The counterexamples: `cex_depth_uniform.py` (findings 1, 2), `cex_I4b_paired.py` (finding 3), and
  `cex_I6_irreducible.py`, `cex_I6_readable.py`, `search_I6.py` (finding 4). Also `search_I5.py`,
  `check_I9_mine.py`, `check_I3_I4d_mine.py` and `count_I4d.out`.
- **Open question: rates straight across.**
  - `groupings_n5.py` is exhaustive at n = 5: 0 of the 1,038 groupings into at most 4 = 2D + 2 groups is
    closable for an irreducible law. This extends the owner's search, which covered n ≤ 4.
  - `probe_open_straight2.py` and `probe_open_straight3.py` (float) cover laws the same along the
    surface at n = 4. For a 4-number closure, the observation must be span{χ_O, χ_I, χ_S, χ_O Q}. The
    only zero-residual solutions found make the law reducible: nothing enters the surface row, or one
    half is absorbing. Once an exit from each half and an inflow to the surface row are forced, the
    residual stays at 0.004 or more.
  - `probe_open_straight.py` (float, singular values) was inconclusive because of stiff rates; I
    disregard it.
  - So I found no counterexample to 2D + 3 with straight-across rates. This is evidence, not proof.
- `plant_errors.py`: my own planted errors in a scratch copy, deleted afterwards (finding 10).

## What I did not check

- I did not recompute I2 (c) at n = 5, 6 or I2 (d), the computed cases, and I did not rerun I7 with my
  own code.
- I did not re-derive Lemma B of the first part. I read it and checked that its use here matches its
  statement, and that it needs neither r ≥ 0 nor any particular set of moves.
- I made no literature search, since network use was not allowed, so the prior-art sentence in finding
  6 is from memory.
- I did not run the repository's own Lean build (`lake build`). The file is standalone, and I compiled
  it only through `leanc.sh`.
- I did not search observations that are not groupings with straight-across rates, beyond the n = 4
  laws that treat each diagonal alike.
- I did not check any statement against the approved text or the theory's meaning. Beyond the
  "natural family" wording above, I found nothing that gives a meaning to Will's words or says which
  boundary law holds.
