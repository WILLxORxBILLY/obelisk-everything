# OB-ROUT-5: Lean files of relationship-quotient

The list has one study folder, `3-studies/exchange-and-witnesses/relationship-quotient`. It is split below by sub-study. Paths are relative to it; `8/` means `obelisk-lcs-reduction/eight-rows/`. Evidence ids are `OB-ROUT-5-NNN`, written as numbers.

Common to all 27 files (all read in full): Lean only, no `.obl`, so none of the 32 dictionary words is used as `.obl`. There are no paid-step counts. My text count finds 0 `sorry`, 0 `axiom` declarations, 0 `native_decide`. Nothing was run or compiled. The system in each case: rows of commuting self-inverse operators (value +1 or -1), each row with a fixed signed product. The question is the smallest dimension with any operators, against signed Pauli words.

## poly-lcs
- **What the programs are:** Base, Upper, Lower, Exact, Bridge, Probe. All import Base; Probe imports the rest.
- **What is declared:** 1023 labels per copy, 38 extra pairs, 28 squares, 42 joining triples.
- **What is judged:** 52 theorems. The main one: 1201k variables; 1290k + 1764·k(k-1)/2 equations; least dimension 64^k for any operators, 128^k for central and for Pauli; ratio 2^k [1, 2]. Supporting: the square forces an anticommutation [3]; 42 triples generate all 1023 labels [6]; joining rows equal full cross-copy commutation [5]; lower bounds 64^k [7] and 128^k [8]; explicit attaining operators [9].
- **In Lean:** imports `ObeliskV6...TensorDevice` and `CalibratedBound`. The 1084 seed triples, the two devices, `flip_cost`, `seed_alternative` and the spectrum lemma live there, outside this list.
- **Report:** `poly-lcs/README.md`. Same dimensions and counts. The report also says row weights are three or six and 28k rows are odd; the main theorem does not state that.
- **Beyond the report:** the central lower bound needs only the `Core` hypotheses (no Hermiticity) [4], and centrality only on the original variables.
- **Not read:** imported modules.

## 8/finite-gap
- **Programs:** one file, 88 theorems.
- **Declared:** 25 variables, 8 rows [10]. A 64-dimensional signed-permutation assignment (6 qubits) and a 7-qubit Pauli one (128). Variables 2, 4, 6, 20, 21 are the identity in the first.
- **Judged:** 16 row checks; 49 XOR certificates for seven independent signs [11]; ranks 4, 12, 10, 16 of four tables; group identities; budget arithmetic.
- **Report:** `README.md`: minima 64 and 128, eight equations least possible. **The program states less.** No theorem states either minimum; the README says so. Lower bounds are prose plus certificates.
- **Beyond the report:** in `sectorBudget` the third case is the false inequality `14 ≤ 4+2` [12]. It records that the case is excluded; it proves nothing about operators. My text check: each of the 25 variables gets the same Pauli word in every row.

## 8/disjoint-01-23, 8/exterior-triangle, 8/review24, 8/session-synthesis, 8/coupled.lean
- **disjoint-01-23** (22 theorems): in any group the normalised relations forbid a central solution [13]; 8 row checks in dimension 64 [14]. Report: dimensions 64, 128, ...; no Pauli solution. Lean gives attainment and the obstruction, not the lower bound 64.
- **exterior-triangle** (44): abstract star contradiction [36]; 29 row checks. The impossible case checks five rows and three raw products [37], as the README says.
- **review24** (5): integer 2-bit matrices with AB = BC [38] and two anticommutations. This breaks a proof method, not the eight-row claim.
- **session-synthesis** (36): answers for every future exist exactly when fibres agree [39]; 16 sign tables fall under three masks [40]; 24 rows in 128 dimensions. README: no kernel proof of the full classification.
- **coupled.lean** (2): triangle margins force one common bit [35]. `Partial.md` says the general graph theorem is written only.

## 8/ case series: branching-29, five-site-path, four-edge-star, three-unmarked, unrestricted-split, partial-private, partial-private/prior, replacement, petersen
- **Programs:** nine `Probe.lean` files with one pattern: group or ring lemmas, a two-input recovery pair (not in petersen's repair form; petersen has only the failure), a `compiled` action lemma, and literal Pauli row checks.
- **Declared and judged** (theorems / row checks): branching 50/32 [15, 16]; five-site 37/24 [17, 18]; four-edge 57/40 [19, 20]; three-unmarked 53/40 [21, 22]; split 53/40 [23]; partial-private 46/32 [24, 25]; prior (three private rows) 47/32 [26, 27]; replacement 17/8 [28, 29]; petersen 16/8 [34]. Sizes: 3 qubits (replacement, petersen) to 6.
- **Report:** each folder's `README.md` states a replacement or equality theorem (for example four-edge star: minima are 8, 16, 32, 64). **The programs state much less.** Each README says the operator argument is written, not formalised.
- **Beyond the reports:**
  - The recovery theorems are true by definition. The "record" is a literal constant function and the two dimensions or flags are typed in [16, 18]. They do not show those numbers are minima.
  - Lean checks each row alone. It never ties a word to a named variable across rows. My text check: in every case each non-identity word occurs an even number of times in the five core rows, and their signs are odd. So the literals are consistent with the stated core. The extra rows' incidences were not compared with `data.json`.
- **Not read:** `prior/` copies not on the list; `adjacent-59`, `disconnected-31`, `shared-55` are not on the list.

## 8/overlap and 8/outside
- **overlap** (12): at least 16 auxiliary symbols are needed [30]; 31 sign tests rule out a six-coordinate compression even up to sign [31]. No row checks. Report: seven bits needed, minimum dimension eight in both models. The identification with the operator table is a Python check.
- **outside** (10): transfer identities [32]; six radical bits forced to zero [33]; graph bypass. Report: equality of minima. Lean has only these steps.

## free, incidence, seven-rows, triangle
- **free** (7): 19 rows, 27 variables. Each one-row deletion is solvable on 2 qubits [41]; the full system on 3 [42]; all 2048 listed assignments have a nonzero 6×6 Pfaffian [43]; 18-row hybrid contradiction. Report: minima 4 and 8. Lean does not prove the listed columns are all solutions; the README says so.
- **incidence** (5): 25 circuits cancel to the identity for any involutions with the listed commutations [44]. Report: up to eleven variables, no gap. Enumeration and lower-bound argument are outside Lean.
- **seven-rows** (9): seven 8-qubit rows [45]. Report: sharp bound 256. Lean shows attainment only.
- **triangle** (5): star identity [46], 128 masks [47]. Report: bound 128 for seven-row circuits of length seven; not formalised.

## Joint reading
- `finite-gap/README.md` joins its 8-row example to the seven-row theorem: eight is the least equation count for a gap. This rests on written proofs.
- The Drive note quotes the older bound of 10 variables from `BOUNDS.md`. `incidence/README.md` excludes gaps up to 11 variables. With finite-gap's 25, the variable minimum for a finite gap lies in 12 to 25 (my combination of the two reports).
