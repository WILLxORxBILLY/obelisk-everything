# Adversarial review: the cost of the interface at finite accuracy

**tracker #226** (third part). Agent-written, 2026-11-14, by the independent adversary (starscream role). Not the
owner. Reviewed: `records/runs/20261114-finite-accuracy/` at commit `f6d0df17` on branch
`claude/obelisk-breakthrough-ff14e7`, read in the order of the brief. Every script I wrote is in `reviews/adversary/`
with its output (`*.out`); each runs with `/Users/will/Developer/obelisk/package/.venv/bin/python -B <script>` from
that folder.

**Verdict: pass with changes (15 findings).** The three theorems survive my attacks: F1 (a), (b), (c), F2 (a), (b),
(c) and F3 (a), (b), (c). I checked every index, inequality and constant in them and the arithmetic holds. One
computed claim is wrong as worded: "a coarser board of the same kind needs nearly all the numbers of the exact
state". A coarser board of the same kind needs 42 to 55 per cent of them. That error carries into the RESULTS
comparison of the three kinds of scheme, its central table included. The other findings are proof steps given only
for links, sentences that drop a hypothesis, and checks that would pass with a wrong statement.

What I reran: `run_all.py` (64 of 64 checks, 8 of 8 planted errors caught, 14 s). The owner's tables, compared
number by number with `tables.txt`: every number quoted in STATEMENTS and RESULTS matches `tables.txt` or the
checkers' output, apart from the rounding noted in finding 10. The Lean file of the second part, compiled with
`sh leanc.sh` (73 s): ten theorems, each depending only on `propext`, `Classical.choice` and `Quot.sound`; no
`sorry`, `admit` or `axiom`; sha256 `d566d9ca…a9c7`, unchanged since `221af3cd`.

## Findings, ranked

### 1. WRONG: "a coarser board of the same kind needs nearly all the numbers of the exact state"

- `STATEMENTS.md` F4 (a): "A coarser board of the same kind needs nearly all the numbers of the exact state (95 per
  cent of them at 5 per cent accuracy)."
- `RESULTS.md` section 2: a state without oscillation costs "in the computations nearly as much as the exact
  observer". Section 3, table row "State that runs by itself without oscillation": "95 to 100 per cent of the exact
  number in the computations".
- `DERIVATION.md` section 4: "The classical statements that say why a coarser board cannot do better are in
  `PRIOR_ART.md` (… Aldous and Shepp)".

*Why.* `compare_states.py` tries one family of coarser boards: g depths merged uniformly, the link totals divided
by g, the surface row unchanged, and a depth rounded to the level that contains it. That family gets the drift
right, but it has g times the true spread per unit time, and it coarse-grains the depths next to the surface row. So
its error near the surface does not depend on N: about 0.245 at g = 2 for every N tried. The 95 per cent describes
that family, not coarser boards.

*Counterexample* (`attack_nonoscillating.py`, `attack_nonoscillating_fine.py`). The same law (toward 2, away 1,
surface row 1 and 1), the same horizon (two crossing times) and the same test (the worst error per unit amount over
every depth and every sampled time). The observer is a law of links, the same all along the surface, on a board with
fewer bands. Its first K depths keep the true totals. Beyond them, g depths are merged into one level, with totals
chosen so that both drift and spread per unit time match: a′ − b′ = v/g and a′ + b′ = (a + b)/g². A deep amount is
split between the two neighbouring levels, so amounts are still encoded as amounts. Its chain on depths is a
birth-death chain, so it is a reversible Markov state without oscillation. At 5 per cent it needs:

| N | exact | owner's coarser board | calibrated coarser board | share of exact |
|---|---|---|---|---|
| 64 | 129 | 123 | 71 (K = 6, g = 2.0) | 55 % |
| 128 | 257 | 245 | 123 (K = 16, g = 2.5) | 48 % |
| 256 | 513 | 489 | 215 (K = 24, g = 2.8) | 42 % |

The share falls as N grows (the uniform part tends to 1/g ≥ 1/3 of the exact count). Both ingredients are needed
(`attack_coarse_which_part.py`): calibrated totals with the owner's rounding and no fine depths still give an error
of 0.24 (`attack_coarse_minimal_change.py`). Another kind of state without oscillation, the projection onto the
owner's encoding directions that is orthogonal for the inner product Σ ef/π, needs 21 of 33 numbers at N = 16 and 39
of 65 at N = 32, with every rate real. F2 (c) itself lists that kind of state. So the computations put states
without oscillation at about 40 to 60 per cent of the exact count and falling, not at "95 to 100 per cent".
Aldous and Shepp is consistent with this (coefficient of variation squared ≥ 1/k gives about m/3 levels for depth m).
It does not say a coarser board cannot do better.

*Repair.* Restrict the F4 (a) sentence to the family actually tried, and report the calibrated family next to it.
Correct the RESULTS row, the RESULTS bullet and the DERIVATION sentence. The qualitative order (oscillating states
cheaper than states without oscillation in these computations) survives: 15 against 39 at N = 32.

### 2. OVERSTATED: RESULTS states the lower bounds without their hypotheses

`RESULTS.md`, "The answer": "Over a stretch of time long enough for the far bands to reach the surface, yes … The
cost then grows without limit as bands are added". Then its bullets: the forecast table "at least like the
logarithm"; a state without oscillation "costs at least of the order of the square root of the number of bands".

*Why.* Both lower bounds are proved only for laws with steady transport toward the surface row (a > b, the same
totals at every depth), on a horizon of crossing times. F3 (c) needs in addition a surface row that keeps at least 95
per cent of what reaches it (η₀ ≤ 1/20). For no net transport and for transport away nothing is proved. The run's
own table B shows 6 numbers at every N from 16 to 128 for transport away, at horizon N². The conditions do appear in
the section 3 table ("same condition") and in section 8, but not where the claim is made.

*Repair.* Put the condition into "The answer" and into both bullets.

### 3. OVERSTATED: "a forecast good to 1 per cent … needs 27 numbers"

`RESULTS.md`, "A picture": "For the law of the tables with 129 bands (257 numbers), a forecast good to 1 per cent
over a time in which an amount makes about 12 moves needs 27 numbers; the proof guarantees 45. Neither number
changes if the board has a million bands."

*Why.* 27 is what the smaller board (the cut chain) needs (`tables.txt` E). At the same law, horizon and accuracy
per unit amount, the mean-square-best encoding needs 10 numbers. There are also 10 singular values above 0.01
(`attack_misc.py`, item 3). "Needs" reads as a least number, which it is not. "Neither number changes if the board
has a million bands" was computed only at 129 bands for the 27. It is plausible, but it is not computed.

*Repair.* "The smaller board needs 27 numbers (the encoding of table A's kind needs 10)". Mark the million-band
sentence as an expectation, or prove it.

### 4. UNPROVED: "by F3 it is not [the least], for boards large enough"; "far cheaper than its computed numbers suggest"

- `STATEMENTS.md` section 2: "That the least encoding at the sizes of F4 is the mean-square-best one. By F3 it is
  not, for boards large enough."
- `RESULTS.md` section 2 (heading): "A forecast table is far cheaper than its computed numbers suggest".
- `RESULTS.md` section 2, table A paragraph: "by F3 it is not the least for boards large enough".

*Missing step.* F3 (b) gives a polylogarithmic upper bound on the least encoding. To conclude that the mean-square-best
encoding is not the least, one needs a lower bound on the mean-square-best encoding that grows faster than
(log n)⁵. None is proved; its √N growth is computed up to N = 256 only. Even if that growth continued, the F3 (b)
bound would fall below 2.4·√N only from N = 2^82 depths at 5 per cent, and from 2^93 at 1 per cent
(`attack_crossover.py`).

*Repair.* "If the computed square-root growth of the mean-square-best encoding continued, F3 (b) would beat it beyond
about 2^82 depths". Drop "far cheaper than its computed numbers suggest", or say it is asymptotic and conditional.

### 5. UNPROVED (minor): the paired-move half of F1 (b)

`STATEMENTS.md` F1 (b) claims, for q = 2: "This is the chain of a law of the same kind on a board with L + 1 bands".
The proof in `DERIVATION.md` covers this for links only ("For links that is the chain … (by I3 …)").

*(i) Missing step for realisability.* On a board with L + 1 bands, a law the same all along the surface realises
every cut depth chain with steps −1, +1 and −2 (and 1 ↔ −1), because:
- every cell of depth ≥ 2 has a paired move toward the surface row;
- every cell of depth 1 has a move straight across;
- totals of +2 (and from the surface row to ±2) are zero for every law of this kind on every board, since the end
  cells of a layer have no such move (`PAIRED_AUDIT.md` item 5).

So the clamping never creates a total the small board cannot carry. This should be written.

*(ii) A false sentence in the coupling.* Section 0 counts the move straight across among the paired moves. With such
a move, "each walker stays on that side until it reaches depth 0" is false: a walker at depth 1 can cross to −1
without touching the surface row. The count survives, since ⌈(L − 1)/2⌉ + 1 ≥ ⌈L/2⌉ rings are still needed. I
checked that the bound holds on 20 random chains with fast moves straight across: largest excess 0
(`attack_misc.py`, item 1).

*Repair.* Write (i), and change the sentence of (ii) to "until it reaches depth 0 or crosses straight over".

### 6. UNCLEAR: F3 (d) puts the failure of order at "much faster"

`STATEMENTS.md` F3 (d): "it fails for a law whose paired move toward the surface row is much faster than its single
move. It holds for the paired law of F4 (d)." RESULTS section 4 has the same wording ("a fast paired move and a slow
single move").

*Fact.* The law of F4 (d) sits exactly on the edge. With single moves at rate 1, a paired rate of 1.05 already
breaks F3 (a): the inside's amount from depth −2 falls below that from depth −1 by 1.1·10⁻³ (`attack_order_edge.py`).
Massey's criterion, checked exactly, gives the same answer (`attack_misc.py`, item 2): the F4 (d) law is monotone at
N = 5, 10, 20 and 40, and a paired rate of 2 is not monotone (witness: depths −2 and −1, up-set {≥ 0}). The F3 (d)
check in `check_encoding.py` tests only the extreme case (0.05 against 5).

*Repair.* "(a) fails as soon as the paired rate toward the surface row exceeds the single rate onto it (for small
times). The F4 (d) law, with the two equal, is exactly at the boundary."

### 7. OVERSTATED (minor): "the rates that are zero … are exactly those a law the same all along the surface cannot have"

`STATEMENTS.md` F5 and `RESULTS.md` section 5.

*Why.* Of the totals that `usable_totals` counts as "forced" zero, two at every n are the moves straight across
(depth 1 to −1 and back). A law the same all along the surface can have those, since every depth-1 cell has the
move. They are zero because I9 excludes them. `PAIRED_AUDIT.md` item 5 has the right wording ("without a move
straight across"); the two summaries dropped it. The check is also of totals, not of single rates.

*Repair.* Restore "without a move straight across", and say "totals".

### 8. OVERSTATED (minor): "it is not sharp for laws with rates straight across"

`RESULTS.md` section 5.

*Why.* Nothing shows that the bound D + 2 is not attained. I9 (d) of the second part says the question is open.

*Repair.* "Not known to be sharp".

### 9. OVERSTATED (minor): reading levels of the prior art

- `RESULTS.md` section 6: "every decisive source opened twice".
- `PRIOR_ART.md`: "Every source below was opened by a scout".

*Why.* Alon 2009, which is decisive for F3 (c), was opened once, by the owner, and not by a scout. The Kalman form,
Hoeffding and the monotonicity of birth-death chains are from memory (no source opened). Kemeny and Snell, Aldous
and Shepp, and Buchholz were read secondarily. The table itself states these reading levels correctly; only the two
summary sentences say more. Apart from this, the verdicts of `PRIOR_ART.md` match the notes in `prior_art/`.
- The Borwein and Erdélyi reading matches `transport_check.md`.
- The Godsil lemma is restated in its corrected form.
- The CLUE relation for I8 follows the check's downgrade ("a tool").
- Zhang, Cao and Camlibel is marked "formulas lost".

*Repair.* Correct the two sentences.

### 10. UNCLEAR: the computed numbers of F2 (c)

`STATEMENTS.md` F2 (c): "with the amounts computed exactly and ε = 0.01 the right-hand side of (a) gives r ≥ 1.0,
1.2, 1.5, 2.0 at 65, 129, 257, 513 bands (Computed)". Three problems:
- The amounts come from `expm` in floating point, so "exactly" is wrong under the run's own tags.
- The sentence sits under "a horizon of two crossing times", but `check_delay.py` uses the horizon 2.4·(N − 6).
  `tables.txt` A, at horizon 2N, gives 0.97, 1.20 and 1.51 at 65, 129 and 257 bands, so the numbers barely move.
  The 2.0 at 513 bands exists only on the longer horizon.
- 0.97 is reported as "1.0", which rounds a lower bound up.

*Repair.* "Computed in floating point on the true amounts", name the horizon, and give 0.97.

### 11. UNCLEAR: n means two things in F3 (c)

In section 0, F4 and the F3 heading, n is the number of bands. In F3 (c), n = ⌊M/Δ⌋ − 1 is the size of the table;
at 20,021 bands that table has n = 9. RESULTS renames it n′. RESULTS then writes "at least (3/4)·log₂n′ − 2 … It too
is small: 4 numbers at 20,021 bands". The 4 comes from the k = 1 branch (r > n/4); the logarithmic formula gives
0.38 there.

*Repair.* Rename the table size in STATEMENTS and DERIVATION, and say which branch gives the 4.

### 12. UNCLEAR: level laws in F1 (b) and F4 (f)

- F1 (b): "For the level laws of I9 the same holds with levels in place of depths and q = 1." If "the same" includes
  "a law of the same kind on a board with L + 1 bands", it is wrong for levels: L + 1 levels per side belong to a
  board of about 2L + 2 bands. The error bound itself holds; upward jumps would not matter either.
- F4 (f) sits under "Computed", but nothing is computed for level laws. It is a remark from the proofs, and "(a) to
  (c)" does not say whether it means F3's parts or F4's. F4's tables do not carry over to level laws without being
  computed.

*Repair.* Say "the error bound holds". Move F4 (f) under F3 and name the parts.

### 13. UNCLEAR: projected states that grow, and the r values of table D

`STATEMENTS.md` F4 (a): "Built on three crossing times and run without correction to twelve, it keeps its accuracy."

*Why.* Table D uses r = ⌊c·√N⌋, which are not the r values of table A. At N = 32, r = 14 gives 5.8 per cent, and
the r of table A (15) was not run. Several of the projected states have a rate with positive real part (up to
+8·10⁻⁵ at N = 128, r = 22). Such a state can keep its accuracy on twelve crossing times, but it cannot be a state
good for all times.

*Repair.* Run table D at the r values of table A, and note the growing rates.

### 14. UNCLEAR (minor): b = 0 is excluded by the hypothesis that the law is irreducible

`STATEMENTS.md` F2 (b) and `DERIVATION.md`: "a > b ≥ 0 … the law irreducible", and "(zero if b = 0)".

*Why.* With links and b = 0, depths 2..N of the outside cannot be reached from depth 1, so the law is not
irreducible. The case b = 0 is vacuous as stated.

*Repair.* Write a > b > 0, or drop irreducibility and say what π₀ then means.

### 15. CHECK-GAP: checks that would pass with a wrong statement

- **Lemma A (`check_encoding.py`).** The examples are random Gram tables with θ between 0.53 and 0.84, so the bound is
  between 1.4 and 3.4 against ranks of 12 to 60. A wrong lemma with θ in place of θ² also passes (`attack_misc.py`,
  5a).
- **The Hoeffding constant.** The cross-over check ("cross > 30") passes with the constant halved, which puts the
  cross-over at 2^35 (5b).
- **The last step of F3 (c).** "The arithmetic of the last step" compares the inequality with its own least solution
  and tests only least r ≥ 0.38. A wrong sentence "r > n/2" would not be caught. I checked the two consequences myself
  for every n up to 2000 and at 10⁴, 10⁵ and 10⁶ (`attack_misc.py`, 4): both hold.
- **The F3 (c) table.** The bounds are loose by large margins: largest entry off the diagonal 0.0000 against 0.084;
  largest after the crossing 0.0213 against 0.084.
- **The F1 (c) limit (`check_horizon.py`).** "Counts below the stated limit" is vacuous (limits of about 73 against
  counts of at most 12). A wrong constant in place of 2.2 or 3.1 would pass.
- **`check_delay.py`.** The docstring still states the 1 − π₀ form of F2 (b), and that is the form tested. η₀ itself
  is never computed. The η₀ wording is implied by the tested facts, so nothing is broken, but the reworded statement
  has no check of its own.
- **The time grid.** `VERIFICATION/README.md` says 12 to 20 time points per 1/R, but tables A to D and F use 4. I
  re-judged table A's encodings on a grid 16 times finer: they still meet 5 and 1 per cent, and the least r moves by
  one at most (`attack_grid.py`). The numbers are robust; the README is wrong.

*Repair.* Lemma A examples with small θ (near-identity tables); a planted wrong constant for each of F1 (c) and
F3 (b); correct the docstring and the README.

## Verdicts

| Statement | Verdict |
|---|---|
| F1 | **Stands, with the corrections of findings 3, 5 and 12.** (a) and (c) checked line by line, including the constants 2.2 (4/(1 − e⁻²) ≤ 2.2² at 0.956) and 3.1 (9.25 ≤ 9.61), and the counts 2⌈·⌉ + 1 and 4⌈·⌉ − 1. The coupling of (b) is right for links; for paired moves it needs the step of finding 5. |
| F2 | **Stands, with the corrections of findings 10 and 14.** The Lemma (passage to repeated exponents by divided differences) is valid and uses the cited inequality within its hypotheses (real exponents, a₀ = 0, n = r). The free-walk comparison, Chebyshev, Doob, the gambler's ruin term, the strong Markov step and P₀(X_u = 0) ≥ π₀ for reversible chains are all correct. The constant ½ + π₀^{3/2}/76·√((a − b)m/(a + b)) follows (exactly 1/75.9). The η₀ rewording did not break (c) or the check. |
| F3 | **Stands, with the corrections of findings 2, 4, 6 and 11.** (a), both mixture formulas included, is correct. In (b), the dyadic split, the mean and range of Z_i (≤ L(L + 1)), Hoeffding (2·exp(−rε²/(2L²(L + 1)²))), the union over K² pairs, the "+1" and the extra number for the total are all right. In (c), the depths, times, η₁ ≤ 0.0478, η₂ ≤ 0.0917, β ≥ 0.8205, θ = 0.1605 ≤ 0.161, Lemma A, Lemma B, the symmetrisation (rank ≤ 2·C(r + k − 1, k)), the strict inequality (from the slack 0.1605 < 0.161), n ≤ 39, the (3/4)log₂n − 2 branch and the worked example (n = 9, r ≥ 4 at 20,021 bands, π₀ = 0.957) all hold. It binds every scheme, since every encoding has rank at most r. |
| F4 | **Does not stand in one sentence of (a)** (finding 1) and in the RESULTS rows built on it. The rest stands with findings 3 and 13: every number quoted matches `tables.txt`, and table A is robust to a finer grid. |
| F5 | **Stands, with the corrections of findings 7 and 8.** `audit_paired.py` checks every hypothesis of `interface_lower_bound` (`IsLaw`, `Graded` exit, inside and down, levels 0..D in each half, nothing straight between the halves, a positive pattern at rest: exact for n ≤ 6, exact irreducibility plus floats above). The grading is automatic for levels defined by distance; the content is that the largest level is D and that the pattern at rest is positive. The monotonicity step of item 1 (fewer moves can only lengthen the distances) is right. "No error was found" is justified within the scope listed. The Lean file builds as stated. |
| F6 | **Stands, with the correction of finding 9.** |

## What I tried that did not break anything

- **F1 (b) with moves straight across** at fast rates: the bound holds (finding 5 concerns the wording only).
- **F3 (c) arithmetic** for every n from 2 to 2000 and at 10⁴ to 10⁶. At n = 40 the k = 1 branch gives r > 9.95, so
  "r > n/4" fails there, consistent with "n ≤ 39".
- **Every step of F2 (b)** by hand, including the containments {τ > t₂} ⊂ {Y_{t₂} > 0} and
  {τ ≤ t₁} ⊂ {Y hits 0 by t₁} ∪ {Y reaches N first}.
- **The Borwein and Erdélyi reading** against `transport_check.md`. The E*_n index caveat there does not touch the
  Lemma, which goes through E_r directly.
- **The mean-square count of section 0**: the number of σ_i above ε is the least rank within ε in operator norm
  (Eckart, Young and Mirsky), as stated.
- **The encoding of section 4**: it is a legitimate encoding (readings vᵣ, a linear rule at each time) judged per unit
  amount. The projected state is autonomous with r numbers.
- **F5's planted errors**, the counts 35 / 2, and the 64 / 8 of `run_all.py`.
- **The Lean rebuild** and its hash.
- **Application leakage, adoption, novelty**: no boundary law is chosen, no meaning is given to a word of the theory,
  nothing is called adopted or new; "not found" carries its caveat throughout.

## What I did not examine

- The second part's exhaustive searches (I9 (d)) and the search that produced the eight examples. Like the owner's
  audit, I took them as given.
- The literature: I had no web access, so F6 was judged against the notes only.
- Tables B, C, E and F were not recomputed independently beyond reading `compare_states.py` and rerunning its parts
  through my scripts. The full `compare_states.py` was not rerun (I compared `tables.txt` with the code and with the
  checkers' output).
- A search for the least encoding or the least state at the sizes of F4. Finding 1 shows only that a better state
  without oscillation exists, not what the least is.
- Laws whose totals vary with depth, and level laws, numerically.
