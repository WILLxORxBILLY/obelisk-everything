# OB-PUB-3 cards: 25 Lean files

Across all 25 files: 0 `sorry`, 0 `axiom` declarations, 0 `native_decide` (word search). `Axiom H` in the code is a hypothesis (the guarded port law), not a Lean axiom. No `.obl` program, so no `other`/`change` words and no `expect` lines. Nothing was run. Statuses are the files' own.

## 3-studies/otherness/invariant-crosscheck: relative_scale
- **Files:** `Squares.lean`, `Window.lean`, `anonymous/LineProof.lean`, `anonymous/Read.lean`. Squares and Window import `Obelisk`, `Ratio`. LineProof imports `Obelisk`, `PrevReconstruct`, Mathlib. Read imports `Obelisk`, `Ladder`, `LineProof`.
- **Declared:** a guarded port table with room for a third port; a ladder of ports (`Rail`); exchanges as graph vertices, commuting ones joined; the rational projective line.
- **Judged:**
  - Squares (5 theorems): turning by `v` sends `W(i^2)` to `W(j^2)` exactly when `v = W(ij)`. The general form needs `u q^2 = t p^2`. [001, 002]
  - Window (2 theorems): for `i>j`, `k,n>0`, steps `2ijk^2` and `(i^2+j^2)(k^2+2n^2)` have different yes/no profiles. [003, 004]
  - LineProof (27 theorems): on the rational line, commutation alone recovers unique agreement, and the port operation up to relabeling. [005]
  - Read (9 theorems): if the graph is exact, the graph comparison equals equality of changes; on the line it says `j/i = l/k`. [006, 007]
- **Report:** `anonymous/README.md` states the Read results ("Equal Changes", "Rational Ratio") and calls LineProof 27 reused lemmas. Same content. It also says a positive comparison holds for all presentations; `compare_iff` states it only under `Exact`.
- **Shown but not reported:** I found no study report for Squares or Window; an audit ledger elsewhere lists them as "not explicitly named". My own deduction, not checked by Lean: Window's ratios `((i/j+j/i)/2)(1+2(n/k)^2)` are dense above 1. `fixed_bound/README.md` reports certificates for steps 2 to 17 and a few fractions only.
- **Not read:** logs, `verify.sh`, and imports outside the list except `Ratio.lean` and parts of `Ladder.lean`, `Panel.lean`.

## 3-studies/otherness/invariant-crosscheck: self-bearing
- **Files:** `Grid.lean` (2 theorems), imports `Self`, `Rook`.
- **Declared:** nine points; two relate if they share a row or column.
- **Judged:** any two positive pairs have overlapping gold sets; so the gold set is recoverable and no positive pair has a bearer. [008] Rests on `Rook.grid` (`by decide`).
- **Report:** `README.md`, "Bearer-Free Recovery Theorem": "Grid.lean proves recovery and absence of bearers together." Same.

## 3-studies/otherness/invariant-crosscheck: two_histories
- **Files:** `LoopStudy`, `Winding` (imports LoopStudy, Shared), `Residue` (Protection), `Service` (Residue, Winding), `Unnamed` (Service), `Probe` (Residue, Service, Concrete). LoopStudy also imports `Obelisk` and `ObeliskV6`.
- **Declared:** an integer line of ports with one common reply `p`; `n` sampled sites; `e` substitutions; transported actions.
- **Judged:**
  - No positive power of the two-exchange loop commutes with a primitive exchange; tags of the lap count must be injective. [010, 011, 019]
  - The loop is the shift of a line with one common reply. [018]
  - `n <= 2e`: only constants survive. `n = 2e+1`: only "was the line active". [013, 014]
  - The producing exchange, or a finite unnamed collection, needs `n >= 2e+2`. [015-017]
  - Rational instance. [012]
- **In Lean:** 39 theorems (24, 5, 5, 2, 2, 1).
- **Report:** `Synthesis.md` chapters 8 and 9 (Lost Shift, Winding Memory, Last Bit, Producer, Unnamed Exchange). Same content; the hypotheses match. "Diameter exactly two" is written, not a Lean theorem.
- **Shown but not reported:** `LoopStudy.third_link` [009]: finite readings on a triple force the only possible third commuting partner to be `seven(b,a,u)`. I found it in no report. `clock_free` and `single_change` are also there.
- **Not read:** `Protection.lean` (first 90 lines only), `Transfer.lean` (not on the list), the book, logs, scripts.

## 3-studies/outside-problems/public-record-magic-limit: lean-ceiling
- **File:** `StabilizerCeiling.lean` (1062 lines; 19 theorems, 31 lemmas; `decide +kernel` 6 times). Imports `Obelisk.Recovery`, `Obelisk.Primitives`, Mathlib.
- **Declared:** 8 charges; public law at error 1/5; signed Pauli stabilizer Kraus rows; any reader of norm at most 1.
- **Judged:**
  - Mean swap score at most `13148/78125`, any number of output qubits, no readback needed. [020]
  - A 3-qubit integer device scores above `0.2380078` on every pair. [021]
  - A matching mixture attains the ceiling at the LP level (`attained`).
  - `k` anticommuting twisted shifts force `k r^2 <= 1`. [022]
- **Report:** `README.md` "What Lean proves". Same.
- **Less than the parent report:** the parent `README.md` bound for every `n` and every noise, `4e^2 + 2e(1-2e)^(n-1)/(n-1) <= V <= 4e^2 + 2e(1-e)^(n-1)/(n-1)`, is not in this file. Lean covers only `n=8`, noise 1/5. Its score table (7th entry 55) is the exact `n=8` price, not the uniform price `2w(w-1)+[w=1]` (which gives 84). The parent's part B (all symmetric channels) has no Lean here.

## public-record-magic-limit: obelisk-ceiling-reduction
- **File:** `Reduction.lean` (16 theorems), imports StabilizerCeiling, `Obelisk.Recovery`.
- **Judged:** exact readback with `k` levels bounds pair score per row; under 3 qubits the mean is at most `3/28 < 13148/78125`, also with a perfect isometric decoder; two-input facts (common-branch bound, filter, `2t < 4t(1-t)`). [023, 024]
- **Report:** `README.md` table and "Audit and replay". Same for the 8-charge threshold. Less for the rest: the crossover intervals, the general-`n` table, the circuit reading and the spectral collapse proof are written there, not in this file.

## public-record-magic-limit: cocycle
- **File:** `Collapse.lean` (7 theorems), imports `Obelisk.Recovery`, Mathlib C*-algebras.
- **Built:** the signed count of paired words.
- **Judged:** averaging over signs gives that count; two-sided norm bounds; collapse iff a bounded integer test eventually passes (`collapse_iff`); exact closed threshold. [025, 026]
- **Report:** `README.md`: "Collapse.lean proves ... `collapse_iff` and ... `exactThreshold`". Same. The bounded-clique family that collapses is written only.

## public-record-magic-limit: cocycle/poly
- **File:** `Poly.lean` (13 theorems), imports Collapse.
- **Judged:** a sum-check game is complete, sound with loss at least `(q-d)^n`, exact when `q>d`, and sharp; collapse restated as this game. [027, 028]
- **Report:** `README.md` "Reproduction and proof boundary". Same: the graph compiler is written, and Lean takes the count identity (`encode`) as input. Independent-set counting and the product-graph collision are written; only its numerical inequality `powerGap` is checked.

## public-record-magic-limit: cocycle/poly/separation
- **File:** `Separate.lean` (14 theorems), imports Collapse, Mathlib.
- **Judged:** for every `k` there is a finite simple graph with a vector floor `W >= 1/2` and spectral threshold `k`. [029, 030]
- **Report:** `README.md`: "Lift.separation constructs, for every positive integer k..." Same. Exact `W = 1/2`, the clique number 4 and the `1/sqrt 2` endpoint are written only.

## public-record-magic-limit: complex-pair-shell
- **Files:** `Pair.lean` (15 theorems; imports Mathlib, `Obelisk.Recovery`), `Probe.lean` (no theorem; prints and checks library names). [033]
- **Judged:** on the doubled `r`-cube, mean incident correlation `x` has `x^4 r <= 3`; every weighting of all pair requests has vectors with squared mean at least `1/29`. [031, 032]
- **Report:** `README.md` "Verification and proof boundary". Same. The passage from the complex Pauli model, the padding to every `n` and the threshold `r > 2523` are written.

## public-record-magic-limit: hypercube-rate
- **Files:** `Probe.lean` (`mass_bound`), `Rate.lean` (3 arithmetic facts). Import `Obelisk`, Mathlib. [034, 035]
- **Report:** `README.md`: "Lean Rate.lean checks only the final three-mass calculation under the stated expectation hypotheses." Same. That README says the exponent is open; `sharp/` supersedes it.

## public-record-magic-limit: hypercube-rate/sharp
- **Files:** `Pauli`, `Sharp`, `Optimum`, `Signing`, `Probe`. Pauli imports Sharp; Optimum imports `Spin` (not on the list); Signing imports Optimum; Sharp and Probe import the registered `ObeliskV6...Pair`.
- **Built:** bitstring Pauli operators; a clipped dual matrix; three test states (in Spin).
- **Judged:** diagonal of the fourth power at most 3 [041]; mean at most `2/sqrt r` [040, 038]; `1/(4 sqrt D + 2) <= G2 <= 2/sqrt D` [036]; `G2 < 1/sqrt 29` for `D > 116` [037]; sign form `1/6 <= sqrt(D) G2 <= 2` [042]. `twoSigns` is a trivial two-case collision [039].
- **Report:** `README.md`: "Optimum.lean proves the two displayed finite inequalities and 1/6 <= sqrt(r) G2 <= 2". Same. Transfer to other representations is written.
- **Not read (study):** `Spin.lean` beyond its statements; scripts, logs, `verify.txt`; `shell/`, `leading/` and `drafts/` files.
