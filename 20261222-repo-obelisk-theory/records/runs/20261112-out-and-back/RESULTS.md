# Results: out and back as a product (tracker #190)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream (not yet reviewed). Brief: `brief.md` in this folder. Nothing here is adopted, nothing is approved, and no reply of the cone is chosen. This record is about the case in which the two arms are told apart (down readings and across readings kept separate); whether arrivals add is an open item of the theory's owner and is not touched.

## The picture first

Take the staircase of places on three cells: row 0 has one place (0,0); row 1 has (1,0), (1,1); row 2, the far row, has (2,0), (2,1), (2,2). Put any positive amounts on these six places. Read them two ways: the down reading of a row is its row total; the across reading of a column is its column total (column j holds the places (i, j) with i ≥ j). Many patterns share those six numbers: you can add a unit square (+1, −1, +1, −1 round the four corners (1,1), (2,1), (2,0), (1,0)) without changing any reading.

Among all the patterns with those readings there is exactly one that is a product, "a number for the row times a number for the column". It is built by hand from the far corner inward. Row 2 holds every column, so its row number is its whole row reading (columns normalised to add to one). Column 2 is reached only by row 2, so its number follows. Then row 1, whose columns are 0 and 1, whose total is what is left of the column numbers; then column 1, reached by rows 1 and 2; then row 0 and column 0. Each step divides by a total already found, and every such total is positive when the pattern is positive.

Before and after: "out and back" sends the pattern to that product. The readings do not move; what is removed is a combination of unit squares; the result has no squares in its logarithm (every little square of four places has corner products equal across the diagonals). Done again, nothing more happens. A pattern that was already a product is left exactly as it was; any other positive pattern changes shape, keeping only what the readings see. In amounts: each row's reading is divided among its places in proportion to the column numbers, and each column's reading among its places in proportion to the row numbers.

The surviving shape is thus a genuine change, not a volume readout: the product is the one pattern of its reading-class whose logarithm is a row profile plus a column profile (`outBack_eq_self_iff`, `prod_of_minors`).

## The cut totals (the explicit form's ingredients)

For down readings `u` and across readings `v` and a cut `i`, let `Dt u i` be the total of `u` over cells `≥ i`. Two cut totals:

- `cutP i = Dt u i − Dt v (i+1)`: for a pattern's readings, its amount on the block of places with down cell `≥ i` and across cell `≤ i` (`cutP_eq`).
- `cutQ i = Dt u i − Dt v i`: its amount on the places with down cell `≥ i` and across cell `< i` (`cutQ_eq`).

For a product α(i)·β(j) these are `A(i)·B(i)` and `A(i)·B(i−1)`, with `A(i) = Σ_{i' ≥ i} α`, `B(i) = Σ_{j ≤ i} β` (`cutP_prodPat`, `cutQ_prodPat`). So `B(i−1)/B(i) = cutQ i / cutP i` is read off the readings: that is why the construction needs no fitting and no limit.

## Statements, in the brief's order

Lean module: `theory/proofs/lean/Obelisk/OutAndBack.lean` (namespace `Obelisk.OutAndBack`; outside the core build; header "ADDED candidate encoding, adopts nothing"). Setting throughout: `n` cells, places `ConeSwitch.Place n` (down cell i, across cell j, j ≤ i), readings `LandingKernel.dnL`, `acL` (as profiles `dnR e`, `acR e`), product pattern `prodPat α β (i, j) = α(i)·β(j)` (equal to `RectangleSplit.prod` on the places, `prodPat_eq_prod`).

### 1. Uniqueness — TRUE

- `prod_unique`. Hypotheses: α, β, α′, β′ positive at every cell; the products α·β and α′·β′ have the same down reading at every cell and the same across reading at every cell. Conclusion: the two products are equal at every place.
- `prod_factors_scale`. Same hypotheses. Conclusion: α′ = c·α and β′ = β / c at every cell, with c = (Σβ)/(Σβ′). `sum_pos_of_pos`: for n ≥ 1 and β positive, Σβ > 0, so c > 0. This is exactly the one common scale: the factors are fixed once Σβ (equivalently any one factor) is fixed.
- Core: `fitP_prodPat` (α, β positive): a product equals the product built from its own readings; `Bt_eq_Bh`, `fitA_prodPat` (built row factor = (Σβ)·α), `fitB_prodPat` (built column factor = β/(Σβ)).

### 2. Existence, by construction — TRUE, with the readings-only condition in clean form

Definitions (all ADDED): `Bh u v i = ∏_{m=i+1}^{n−1} cutQ m / cutP m` (so `Bh (n−1) = 1`), `fitA u v k = u(k)/Bh(k)`, `fitB u v k = Bh(k)·v(k)/cutP(k)`, `fitP u v = prodPat (fitA u v) (fitB u v)`.

`Good u v` (the condition on the readings alone): every down reading positive; every across reading positive; the two totals equal; and at every cut 1 ≤ i ≤ n−1, `cutQ i > 0`, i.e. the down total over cells ≥ i strictly exceeds the across total over cells ≥ i.

Under `Good u v`:
- `dnR_fitP`, `acR_fitP`: the built product has down reading u and across reading v at every cell.
- `fitA_pos`, `fitB_pos`: the factors are positive.
- Every denominator met is positive: `cutP_pos` (for every cell), `Bh_pos`, `Bt_fitB_pos` (running total of the column factors over cells ≤ i), `Dt_fitA_pos'` (running total of the row factors over cells ≥ i).
- `fitA_recursion`, `fitB_recursion`: the factors satisfy the check script's recursion exactly: row factor = down reading / (total of column factors over cells ≤ k); column factor = across reading / (total of row factors over cells ≥ k). `Bt_fitB`, `Dt_fitA` give those totals in closed form (`Bh k`, `cutP k / Bh k`). `sum_fitB` (n ≥ 1): the column factors add to one (the script's normalisation).
- `cutP_zero` (n ≥ 1): `cutP 0 = v(0)`; `cutP_eq_cutQ_add`, `cutP_eq_add_cutQ`: the two cut totals step by one reading.

The condition is necessary and sufficient:
- `good_of_pos`: hypothesis e positive at every place. Conclusion: `Good (dnR e) (acR e)` (the positive cut total `cutQ i` contains the place (i, 0)).
- `exists_prod_iff_good`: (u, v) are the readings of some product with positive factors iff `Good u v`.
- `exists_pos_iff_good`: (u, v) are the readings of some pattern positive at every place iff `Good u v`.
- `not_good_ones` (the brief's failing case, made formal): on three cells, readings (1,1,1) down and (1,1,1) across fail `Good` (at cut 1 both totals are 2), so no positive pattern and no positive product has them.

The brief's parenthetical "n ≥ 1" is not needed: at n = 0 every statement holds vacuously. It is needed only where noted (`sum_fitB`, `cutP_zero`, positivity of the scale c).

### 3. The map Π (`outBack e = fitP (dnR e) (acR e)`) — TRUE

Hypothesis for each of the following unless marked: e positive at every place.
- `dnR_outBack`, `acR_outBack`: Π(e) has e's down and across readings.
- `outBack_pos`: Π(e) is positive at every place.
- `outBack_outBack`: Π(Π(e)) = Π(e).
- `outBack_prodPat`: hypotheses α, β positive (no hypothesis on e): Π(α·β) = α·β.
- `outBack_eq_of_prod`: hypotheses α, β positive and α·β has e's readings (no positivity of e needed): Π(e) = α·β.
- `outBack_congr` (no hypothesis): if e and e′ have the same down and across readings, Π(e) = Π(e′). Π depends on e only through its readings, by definition.
- `sub_outBack_mem_ker`: e − Π(e) has both readings zero at every cell; `sub_outBack_mem_span`: so, by C-069 item 3 (`LandingKernel.ker_readings`), it is a combination of unit squares.

Note: as a Lean function Π is defined for every pattern (division by zero is zero in Lean); its properties are claimed only under the hypotheses stated.

### 5. Shared out in amounts — TRUE

Hypothesis `Good u v` (or, for the `outBack_` forms, e positive at every place).
- `fitP_share_dn`, `outBack_share_dn`: Π(e)(i, j) = (down reading of e at i) × β(j) / (Σ_{j′ ≤ i} β(j′)).
- `fitP_share_ac`, `outBack_share_ac`: Π(e)(i, j) = (across reading of e at j) × α(i) / (Σ_{i′ ≥ j} α(i′)).
- `shares_dn_sum`, `shares_ac_sum`: in each case the shares over the row (resp. column) add to one.

### 4. No squares in the logarithm — TRUE, with its converse

- `prodPat_minor` (no hypothesis): every product has every unit-square minor zero: f(c0)·f(c2) = f(c1)·f(c3) on every unit square (corners as in `LandingKernel.sq`).
- `outBack_minor` (no hypothesis): so does Π(e).
- `log_outBack` (e positive): log Π(e)(i, j) = log α(i) + log β(j).
- `prod_of_minors` (converse; hypotheses: e positive at every place and every unit-square minor of e zero): e is a product with positive factors. Proof: the logarithm then reads zero on every unit square, hence on the whole kernel of the readings (`ker_readings`), so by `LandingKernel.perp_ker_iff` (which goes through C-055 item 23's slice split by the change of coordinates `toSlice`) it is a down profile plus an across profile. C-055 item 24 (`slice_minors_iff_log_split`) is the same fact in slice coordinates; it was not called directly, because `perp_ker_iff` already does the change of coordinates.
- `outBack_eq_self_iff` (e positive): Π(e) = e iff every unit-square minor of e is zero.

### 6. The explicit form — TRUE (a closed form exists)

- `fitP_explicit` (hypothesis `Good u v`), `outBack_explicit` (e positive): at the place (i, j),

  Π(e)(i, j) = u(i) · v(j) / cutP(j) · ∏_{m=j+1}^{i} cutQ(m) / cutP(m).

  In words: the two readings at the place's row and column, divided by the amount on the block "down ≥ j, across ≤ j", times one ratio of cut totals for each step from j to i. On the surface (i = j) it is u(i)·v(i)/cutP(i). Cross-checked in exact fractions against the brief's recursion on 150 random positive patterns, `numerics/explicit_check.py` (output `numerics/explicit_check.log`: True).

### 7. A product round that conserves, uniform share — TRUE (the cheap part only)

`round σ e = fitP (σ·dnR e) (σ·acR e)` (ADDED; a map on patterns, not put forward as how the cone replies).
- `fitP_smul` (σ ≠ 0, no other hypothesis): profiles σ times as large give a product σ times as large; `Bh_smul`, `Dt_smul`. `outBack_smul` (c ≠ 0): Π(c·e) = c·Π(e). `round_eq` (σ ≠ 0): round σ e = σ·Π(e).
- `readings_round` (σ ≠ 0, e positive): the readings of the round are σ times the readings of e.
- `round_iterate` (σ ≠ 0, e positive): k+1 rounds give σ^(k+1)·Π(e): after the first round the shape no longer changes, only the size.
- `total_round_iterate` (σ ≠ 0, e positive): after k rounds the total amount is σ^k times the starting total; `total_eq_sum_dnR`: the total of a pattern is the total of its down readings. So for 0 < σ < 1 the size falls by exactly the factor σ per round and the total never grows.
- Not claimed: that no place grows. A single place of Π(e) can exceed the same place of e (the round reshapes before it scales). The uneven-surface numerics of the notes were not touched, as the brief says.

### 8. Anything false — corrections to the brief

- No statement of the brief is false. One wording to sharpen: "for a positive pattern … the construction goes through" is right, and the brief's request "what is needed of the readings alone" has the clean answer `Good` above, which is necessary and sufficient (items 2). Positivity and equal totals are not enough: the three-cell all-ones readings are positive and balanced but fail at cut 1 (`not_good_ones`).
- Item 2's "n ≥ 1" is not needed (vacuous at n = 0).
- Item 7: the brief's "no pattern grows" is proved in the sense of the total amount (σ^k), not place by place; place by place it is not claimed, and is not true in general for the first round.
- The hand-off brief (B7) expected existence to need the classical fitting theorem; on this staircase it does not (as the pre-brief check already said): the solution is the closed form of item 6.

## What this does not establish

- Nothing about how the cone replies: Π and the round are maps on patterns, stated for what they are.
- Nothing about patterns with zero or negative entries; nothing about the case in which arrivals add.
- Nothing about uneven shares (the notes' column C beyond a uniform share).
- Nothing about activation; no meaning is proposed for any held item. No definition is motivated by Canonicle or any other application.
- No carrier (`CLAIMS.jsonl`, `APPROVALS.jsonl`, `CURRENT-POSITION.md`) is changed; whether any of this becomes a conjecture record is for the lead and Will.

## Build receipt

- Checkout `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `f55fb1663103865711c95d696b322e1ef4c33005` at build time; the module, its axiom report and this folder's new files are uncommitted.
- Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit 293d5d0c), Mathlib pinned at `v4.34.0` by `lakefile.toml`; no download, no cache fetch, `OBELISK_FETCH_CACHE` not set.
- Command: `cd theory/proofs/lean && lake build Obelisk.OutAndBack` → `Build completed successfully (8988 jobs)`; `Built Obelisk.OutAndBack (4.6s)`. Log: `build.log`, sha256 `bad0d1008c786db5394abad236c0c6aeaba863d128064e0d5a3c2e9750b6058a`. The log has 61 lines containing "warning", all in existing modules replayed from cache (e.g. `BalancedOrDriven`, `CheckWavesInsideCone`); none in `OutAndBack.lean`.
- Axiom report: `lake env lean check/OutAndBackAxioms.lean` → `axioms.log`, sha256 `6868647873b926d002e305418056afc12faa5c0a933cde9d304b91b0ef4293fd`. It names all 234 declarations the module adds to the environment (from an environment scan of the built module; 98 written declarations plus 136 auxiliaries and equation lemmas; no private auxiliaries). Summary: 123 depend on `[propext, Classical.choice, Quot.sound]`, 44 on `[propext, Quot.sound]`, 66 on `[propext]`, 1 on none. No `sorryAx`, no other axiom.
- Source: no `sorry`, `admit`, `native_decide`, `axiom` or `instance` declaration in the module (no instances declared, so none to name); no line of any comment or docstring begins with the word `import`. File hashes (sha256): `OutAndBack.lean` `89acd55dae3edd6bc107450e24997e02e176d13331972b29f6dcd17ab271b9d3`, `check/OutAndBackAxioms.lean` `b8bc962b342bf3024c9ceef6360a441431b1e642ac42ef7e5ad17b0affea63f2`.
- Not done, by the brief's rule "edit no existing file": a step in `theory/proofs/reproduce.sh`. Proposed lines, after the RectangleSplit step:
  `echo "project-build: compiling out-of-root module OutAndBack (tracker #190)"`, `lake build Obelisk.OutAndBack`, `echo "axiom-report: check/OutAndBackAxioms.lean"`, `lake env lean check/OutAndBackAxioms.lean`.

## How to check

1. `cd theory/proofs/lean && lake build Obelisk.OutAndBack` (succeeds, no warnings from the module).
2. `lake env lean check/OutAndBackAxioms.lean` and confirm every line names only `propext`, `Classical.choice`, `Quot.sound` or none.
3. `grep -nE "sorry|admit|native_decide|^axiom" Obelisk/OutAndBack.lean` (empty).
4. `python3 -I numerics/before_brief.py` and `python3 -I numerics/explicit_check.py` in this folder (exact fractions).

STATUS: done
