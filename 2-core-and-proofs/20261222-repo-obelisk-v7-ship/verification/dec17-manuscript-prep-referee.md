# Manuscript-prep referee pass (seven-row lemmas, seven-mode dyadic, HC₄ splits / K₁₁, two LaTeX papers)

17 December. Read-only.
- **Method.** Files were copied to scratch and frozen (576 hashes). Nothing was written to obelisk-v7 or obelisk-v6-wt. No `lean`, `lake`, TeX or C++ process ran; only short single-threaded Python. Four independent readers took one item each.
- **Referee spot-checks.** The referee personally:
  - read `holonomy-cut.tex` lines 116, 189 and 499 and the `WALL.md` axiom entry of `sphereSys_twisted_punctured_sat`;
  - checked the parity-wyner section list;
  - read the HC₄ REPORT's split wording;
  - reran the all-arc-split circuit check (462/462);
  - reran the `BOUNDS.md` 5+1 counterexample;
  - checked the D values.
- **Integrity.** At the end, every frozen file matched the live copy except `WALL.md`, which governor regenerated during Wave 8. Its entries for the cited modules are identical to the snapshot: 21 CommutatorHolonomyCut, 69 HolonomyCut and 112 Wyner/wyner lines.

## Verdict

| Item | Verdict |
|---|---|
| 1 seven-row prose lemmas | (a)–(e) valid line by line. (f) in `BOUNDS.md` is false as written but repairable. ≤ 256 and E_min ≥ 8 hold, conditional on the unrerun search certificates. |
| 2 seven-mode dyadic | (a), (b), (c) pass. The certificates are exact, the transfer is sound, and the barrier is a genuine method obstruction. k = 2 for unrestricted frames at n = 7 remains open. |
| 3 HC₄ splits / K₁₁ | (a) ≥ 4 mixing ANDs holds for **one** linear split only; every arc-variable split needs at most 3. (b) The K₁₁ counts are exact. |
| 4 manuscripts | `holonomy-cut.tex` is **not ready**: the "choice-free" and "every result verified" claims are false, 12N is misleading, and 3K is wrong for K ≥ 2. `parity-wyner.tex` is sound, with small disclosure and citation fixes. |

## 1. Seven-row LCS prose lemmas (`seven-rows/README.md`, `../BOUNDS.md`)

- **(a) One-private-row ≤ 64, with equality: valid.** Delete the loose sentence "conjugation only changes signs of the selected components"; the explicit expansion after it is correct. The sign-complementarity rule and the forced cases re-derive, and the resulting matrix has rank ≤ 6, which gives ≤ 64 with matching lower bound.
- **(b) Shared-case homogenization and Triangle Flip: valid.** Every step re-derives. A mixed, non-homogeneous numerical instance outputs valid involutions with the required products.
- **(c) Small Sector and Two-Puncture Trace: valid.**
  - The star-product identity was checked in all 24 vertex orders.
  - Two-Puncture needs no irreducibility: tr Z = 0 and 16 | d.
  - The 3-dimensional exclusion holds, but its write-up is terse.
- **(d) Trace-rotation half of the Two-Family Trace Theorem: valid.** The margin bookkeeping is compressed.
- **(e) Necessity of the U/V/H tag table: valid.** An absent type becomes the identity, which falsifies the table condition in every role. `bound.cpp`'s `tag()` matches.
- **(f) `BOUNDS.md` five rows plus one extra row: GAP. The construction is false; the conclusion is true.**
  - **Failing step.** The construction puts every partially included class entirely outside the extra row. That leaves the extra row's product scalar only when the full classes are empty or a star.
  - **Counterexample (rerun by the referee).** A valid 8-dimensional pentagram solution makes the prescribed product nonscalar, and "negating one inside and one outside" does not help.
  - **Repair.** Put the selected partial classes inside, so the product is a whole star; or route through padding plus (a). E_min ≥ 8 does not depend on (f), but `BOUNDS.md`'s E_min ≥ 7 proof needs the repair if stated alone.
- **Conclusion.** d_unitary = d_Pauli ≤ 256 for every finite-dimensional solvable binary LCS with ≤ 7 equations, and so E_min ≥ 8. No lemma needs a new hypothesis, and none uses irreducibility of the original solution. The result is still conditional on certificates not re-run here:
  - `completion.cpp`;
  - `bound.cpp`, with the missing constraint from the previous pass restored;
  - `verify6.py` and `trace.py`;
  - the imported triangle and seven-circuit results.
- **Not checked:** the margin-feasibility half of the Two-Family theorem, the six-row graph-type list, and the wheel/switch/octahedron exclusions.

## 2. `fourth-moment-all-n/seven-mode-dyadic`

- **Definitions.** A and B are opposite-parity projections on 7 modes, and S = Tr(B H_A). For k = 2, D = rs/2 + 2R. "Excess" is the certified bound minus D, and half-integral S means S ∈ ½ℤ.
- **(a) Pass: the nine exact certificates hold.** Bounds recomputed exactly by independent row construction:

  | pair | bound | D | pass |
  |---|---|---|---|
  | (4,5) | 28.2175 | 28 | yes |
  | (4,6) | 32.1908 | 32 | yes |
  | (5,5) | 32.8445 | 32.5 | yes |
  | (5,6) | 37.3630 | 37 | yes |
  | (5,7) | 41.7890 | 41.5 | yes |
  | (6,6) | 42.3598 | 42 | yes (largest excess 0.3598) |
  | (6,7) | 47.3113 | 47 | yes |
  | (6,8) | 52.1162 | 52 | yes |
  | (7,7) | 52.7909 | 52.5 | yes |

  - All 15 certificate files give an exact zero residual with nonnegative multipliers, and every excess is below 3/8. With half-integral S this forces S ≤ D.
  - The PSD test in `modes.psd` is correct, and the optimal ideal constants re-derive (tight at R = 14: 22/7).
  - **Condition:** the u/t/s/a/g/b pencils and shadow rows come from the earlier `harper.md`, which was not re-proved. They held exactly on 63 explicit instances. Float tests of the u/t/s/a pencils are meaningless, because coefficients reach 6·10²².
- **(b) Pass: the n ≥ 8 split transfer is sound.**
  - The slack is at least 1 at every node with a nonempty sibling, more than the 2 × 3/8 it must absorb.
  - Splitting is binary, so three error leaves can never meet.
  - The minimum slack is exactly 1. 200,000 random recursion trees showed no violation.
  - The proof needs the universal k = 1 cap at internal nodes (stated in the README, though not prominently). It also relies on `seven.md` for the other pairs.
- **(c) Pass: the barrier is genuine.** Nine exact rational points satisfy every constraint of the specified relaxation with S > D, so no certificate built from those families can prove S ≤ D. They also satisfy all 15 reversal shadows and the mean-variance sign bound. The barrier is an obstruction to the method, not evidence that S > D occurs.
- **Minor.**
  - "Thus x ≤ Cq" does not follow from its preceding lines (which give 2Cq/(1+q)), though it holds directly by Cauchy and is used only as an assert.
  - "Strictly decrease the mask" is the reverse of what `chirality.py` does; the order is still acyclic.
- **Scope.** No natural non-split class with half-integral S is identified, so the gain is formal. k = 2 for unrestricted frames at n = 7 remains open, and the README's "Partial" label is accurate. The best actual S found is D − 2 to D − 4.

## 3. `multi-cut-complexity/hc4-mod16-and-hc5` and `.../overlap/five-walk`

- **(a) The bound holds for one linear split only (the request's premise "every 6×6 split" is false).**
  - **What the REPORT claims.** Only "A specified split of the inputs needs at least four mixing ANDs", and its §1 says "This supplies a split, it is not a property required of an unknown circuit". That split is a linear recombination of the arcs.
  - **Correct for that split:** rational rank 42 > 40, 13 surviving 2-adic Smith invariants, mixed ANF rank 13 > 6. The three rank-to-gate bounds (10 / 40 / 6) re-derive and were stress-tested on 30,000 random circuits; the bound of 10 is attained.
  - **Every split of the 12 arc variables needs at most 3 mixing ANDs.** There are explicit circuits for all 462 such splits (2 ANDs on 18, 3 on 444). Rerun by the referee: 462/462 verify on all 4,096 inputs. In the REPORT's own basis, 24 of 462 splits are certified (the REPORT says 22).
  - **"Mod-16 rank 13" is not a rank over ℤ/16.** It counts Smith invariants of W/16 surviving mod 8. The argument uses it correctly; the name misleads.
  - **The cyclic unique-fixed-point extension is a GAP.**
    - Verified: the expansion identity and the linear algebra, on 16,994 random cyclic systems.
    - Unverified: the transfer of HC₄ ≥ 9 and HC₅ ≥ 16. The prior proof uses triangular order at least once, and no test case reaches the nontrivial regime.
  - **Reproducibility.** `cross.py`, `cuts.py` and `cyclic.py` import a missing `../sink-rank-two` module and need Python ≥ 3.10.
- **(b) The K₁₁ five-walk counts are confirmed exactly.**
  - The linear assignment, rebuilt from its text description, equals `candidate.json` (rank 30).
  - It passes 886 / 1,023 cuts and 350 / 462 balanced cuts, with 6,678 Latin triples. The per-chart counts match and the scripts reproduce byte for byte.
  - **Overclaim.** 886 is the exact count for this assignment and the best only within a restricted family; that optimality rests on unrun C++, and only single changes were checked. "886-Cut Construction Theorem" names a computed count, "Latin triple" is undefined in Results.md, and "crossing labels" should be "patterns".

## 4. Manuscripts

### holonomy-cut.tex: not ready as a choice-free Lean paper

1. **Line 499, "linear F₂ cut-rank 12N": misleading.** A_N, B_N and cut-rank are undefined, and the claim is Python-only.
   - 12N counts the crossing copy equations; it is the same for both families and depends on how the system is written.
   - The F₂ connectivity, which does not, is **4N for A_N (satisfiable) and 2N for B_N (unsatisfiable)**, recomputed for N = 1–4. The families are not rank-matched.
   - **Fix:** define the measure, give both numbers, and mark the result as computed.
2. **The choice-free claim (lines 116, 189) is false.** Line 189 names "closed-form non-central gauge-conjugation punctured satisfiability on S²" as choice-free, but `sphereSys_twisted_punctured_sat` lists `Classical.choice` in `WALL.md` (checked by the referee). Only 29 of the 83 cited declarations avoid choice; Sections 2–3, Thm 4.2 and most of Thm 5.2 use it.
3. **"Every result formally verified" (lines 116, 148) is false.** Not formalized:
   - §6.1 (Q₈ polynomial time);
   - Remark 6.4 and Table 2;
   - the line-499 family;
   - the Dickson synthesis and staircase (lines 361–363);
   - the remark at line 402;
   - the "+1 becomes unsatisfiable" clause of Thm 5.1(3) (line 578).
4. **"3K via Dickson" (lines 118, 161) is wrong for K ≥ 2.** By Thm 3.2 the 12K-wire function needs ≥ 8 ANDs at K = 2 and ≥ 12 at K = 3; the Lean 3K bound is tight only at K = 1. Prop 3.3 presents "zero abelianization" as a hypothesis, but the Lean decider computes the unrestricted sign.
5. **`poly_circuit_escape` (line 293) has decorative hypotheses.** The panel hypotheses never reach the conclusion, and "ln 2 nats" is a constant conjunct. The "Non-Relativizing" heading (line 272) has no support.
6. **Undisclosed dependencies and cited private names.**
   - The paper says "self-contained" but imports Mathlib and internal modules (e.g. Q₈ is `ObeliskV6.Bridges.QuaternionClass.Q`).
   - Eleven cited names are `private` and absent from `WALL.md` (lines 344–684).
7. **Missing citations:**
   - Lean 4 and Mathlib;
   - Oum–Seymour and Bouchet (cut-rank);
   - Dickson;
   - Barrington–McKenzie–Moore–Tesson–Thérien and Horváth (equation satisfiability);
   - Atserias–Bulatov–Dawar 2009 (the cited Atserias–Dalmau, line 142, does not fit);
   - parity decision trees;
   - the Heawood/Császár torus;
   - van Kampen;
   - Goldmann–Russell for Q₈ single-equation solvability (line 699).
8. **Jargon:**
   - lines 794–818 (`ObeliskV6.*`, Guardrails, commit hashes, `engine/…`, `scripts/audit.py`);
   - "rival/null control" (148) and "panels" (272);
   - the Lean names `other`/`change` for XOR/AND (198, 216–217);
   - `AreaLawN.omega` (303);
   - the arXiv-category line in the body (127).
9. **References:** no undefined or duplicate labels. The hard-coded "Sec. x.y" references are fragile.

### parity-wyner.tex: sound mapping, small fixes

1. **Mapping.** All 9 cited names exist, the statements match, and only the standard axioms are used. The uniqueness of a_n is genuinely proved by two exists-unique theorems (`unique_tangent`, `wyner_explicit_unique`).
2. **Uniqueness wording.**
   - There is no §IV-E: §IV runs A–D (checked by the referee), and the README's "IV-E" is stale.
   - These claims are paper-only:
     - "unique slope minimum" and "only possibilities 0 and z_n" (IV-D, lines 389–399);
     - equal magnitudes "by strict convexity" (the Lean convexity is non-strict);
     - "unique minimizing chord" (IV-A, line 305).
   - The verification paragraph (line 509) should list IV-D with V-A as paper-only.
3. **Eq. (2).** Lean's W ranges over finite alphabets of any size, with conditionally independent sources, measuring I(S;W). This is the standard multivariate Wyner common information, and n = 2 gives Wyner's C(X;Y). Wyner does not require finite W, and the cardinality bound that makes this harmless is unstated: add one cited sentence, and write min rather than inf.
4. **Under-claim.** `per_variable_limit` and the κ limit theorems are proved but not cited.
5. **Missing citations:** Gács–Körner, Witsenhausen, Kumar–Li–El Gamal (lines 59–60), Watanabe (line 481), the journal version of [xu], and Lean/Mathlib.
6. **Minor.**
   - Remove the "Draft for IEEE Transactions" running head (line 17).
   - Line 40's "1.045 bits" reads as non-optimal but is the optimum.
   - All numbers reproduce, including Table I.

## Limits

- No Lean, TeX or C++ was run. The PDFs and the `WALL.md` snapshot could be stale relative to source; the cited entries are unchanged in the regenerated `WALL.md`.
- Not re-derived: `harper.md` (pencil validity, tested on instances only), `seven.md`, the HC₅ section and its Lean, the global optimality of the K₁₁ family, and the proof bodies of the cited Lean declarations.
