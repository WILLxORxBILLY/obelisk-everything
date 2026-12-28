# Card OB-MULTI-5

No `.obl` program is in this list. All 34 files are Lean 4. Several use the Obelisk crossing (`BinarySign.crossing`, equal to AND) and the recovery theorem `recovery_iff_constant_on_fibres`. In the `.obl` words, `crossing` is `change` (the paid step), XOR is `other` (free), and "same record, different target, so no decoder" is a failed `covers`. Evidence ids are `OB-MULTI-5-nnn`; only `nnn` is shown.

## 3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5
- **What the programs are:** 32 Lean files, 638 theorems, 0 `sorry`, 0 `axiom`, 0 `native_decide`. 406 proofs use `decide +kernel`. All import `Obelisk`; some add Mathlib or `ObeliskV6.Analysis.Record.*`. Each file is a standalone namespace. Three are generated certificates.
- **What is declared:** Packed parity words as natural numbers. `Lines.lean`: 257 masks. `Middle.lean`: 630 rows `r<k>_<j>`, 35 offsets, 18 rows each. `Arithmetic.lean`: six named theorems, then 3 seeds with `orth` and three `fail` chunks. `four/Probe`: 64 witness lists.
- **What is built:** XOR and AND identities (`crossing` is AND, the paid step). `Full.lean` defines a cost recursion: budget k+1 picks two free readings and adds their crossing once. [008,009]
- **What is judged:** Kernel-decided finite certificates: `few` over swapped masks, 257 times [001,002]; 70 zero sums [003,004]; arithmetic masks [011,012]; plane charts [026,027]; H squared is the identity [028,029]. Collisions: same record, different target, no decoder, one bit repairs [033,049,054-056,062]. Counting: an 11-to-7 map has kernel dimension at least 4; the intersection keeps gap 4 [005,006,013]. Counterexamples [067-069].
- **In Lean:** `correction2709/Probe`: `fullBank`, `transported`, `cap`, `simultaneous`, `delta`. `Full`: `complete`, `costDual` [009,010]. `uniform/Probe`: `hit`, `defeat`, `pigeon` [072,073].
- **What result of the study this carries:** `correction2709/REPORT.md`: "Recursive cost completeness and the rank-five argument survive", with 256 plus one six-space exclusions. Lean carries less: rank-nullity, transport and packed arrays (the report says so, line 94). `slack/REPORT.md`: "111,072 additional raw five-spaces excluded"; Lean has only the intersection lemma [013] and selected arithmetic.
- **Shown by the programs, not said by the reports:** `cubic-kernel/Probe.lean` holds an earlier candidate the report does not name; the report's circuit matches `Outside.lean`. `joint83/REPORT.md` calls `Prior.lean` "Probe.lean". 4,644 masks per seed equals chunks 2000, 2000, 644. No contradiction found.
- **Not read:** `Lines`, `Middle`, `Arithmetic` between the first 200 and last 40 lines. Data lines of `four/Probe`, `four/Triangle`, `five/Projected` were cut at 300 characters.

## 3-studies/computation/multi-cut-complexity/multi-output-amortization
- **What the programs are:** One Lean file, `Width.lean`, 467 lines, 22 theorems, 0 `sorry`/`axiom`/`native_decide`. Imports `Mathlib.FieldTheory.Finiteness`, `Mathlib.Algebra.Field.ZMod`, `Mathlib.Tactic.Abel`. It does not import Obelisk.
- **What is declared:** The field of two elements; a finite binary space V; pools of functions; `Gates s S` (start with all affine functions, each step adds one product); `Panel f s w` (s ANDs, at most w affine outputs, any table decoder); `Optimal`.
- **What is built:** `raw`, `strict`, `splitPair` (one alternating pivot lowers polar rank by 2), `scalar`, `upper`, `coset_bound`, `operand_types`. Each AND is one paid step.
- **What is judged:** `lower`: width w below 2k forces at least k minus (w-1)/2 ANDs [075]. `quadratic_width`: that is exact [076]. `operand_types` [077].
- **In Lean:** Statements above, hypotheses `Quad f`, `Rank f (2k)`, `1 <= w < 2k`, aperiodic f. Nine axiom prints.
- **What result of the study this carries:** `REPORT.md`: "J_1(F_m)=J_2(F_m)=2m, J_3(F_m)=2m-1". The program states less: only the quadratic law and the operand-kernel bound, not the cubic theorem. The report says so ("separate verification status").
- **Shown by the programs, not said by the reports:** nothing found.
- **Not read:** nothing.

## 3-studies/computation/multi-cut-complexity/obelisk-sink-reduction
- **What the programs are:** One Lean file, `Sink.lean`, 258 lines, 12 theorems, 0 `sorry`/`axiom`/`native_decide`, 2 `decide +kernel`. Imports `Obelisk.Recovery` and Mathlib.
- **What is declared:** `Five` (five bits); two functions `family false/true`; Walsh sums over all 32 frequencies; the extra bit `extra`.
- **What is built:** `circuit mode` with two products and a third AND; the family is its output. `circuits` proves they agree (`rfl` over all 64 cases).
- **What is judged:** `signedRigid`: strict polar-row excess forces r active units [078]. `sameSpectrum` [079]. `collision_repair` and `actualPair`: no decoder, one bit repairs [080].
- **In Lean:** `polarBound`, `rigid`, `routed`. Nine axiom prints.
- **What result of the study this carries:** `REPORT.md` "Proof boundary": Lean proves the terminal-sink implication, the five-bit spectral equality, the circuit evaluations and the collision-repair result. The program matches that. The exact width theorem is a written proof, not in `Sink.lean`.
- **Shown by the programs, not said by the reports:** `actualPair` uses the bypass record `rawRecord`; the width formula of the report does not appear.
- **Not read:** nothing.
