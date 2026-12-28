# Referee check: Obelisk reduction pass (LCS, transducer, C76 joint, clock horizon)

17 December. Read-only. The four parent folders were copied to scratch so relative manifests resolve, and the package files were hashed. No `lean` or `lake` process ran (governor's post-gate SAT run in progress); Lean was audited as source text against saved logs, and only single-threaded Python was run. Four independent readers took one package each; the referee read `Finite.rankCeiling` personally.

## Verdict

- **LCS reduction: every computation reproduces; both systems are row-minimal.** Global bounds are hand proofs; Lean is decorative, which the README says.
- **Transducer: the numbers check, but the result is not new.** The two headline claims are written proofs only. The Lean has no quantum objects, its headline theorem is vacuous in substance, and the brief's "classical finite-memory error floor" does not exist in the package.
- **C76 joint: the Borromean flip is correct and gauge-invariant, but Python only.** The 64 Lean theorems are a generic decision-tree reduction with no C76 content.
- **Clock horizon: H(d) = 2d + 1 holds numerically, and the lower bound and d = 2 example are exact.** The upper bound for every d is a written proof only. The "Restricted Inflow Theorem" is close to a tautology.

## 1. `relationship-quotient/obelisk-lcs-reduction/free`

Operator solution: each variable a Hermitian involution; the variables in a row commute pairwise and multiply to (−1)^b·I. d_unitary, d_Pauli, d_central are the least dimensions over all, Pauli-word, and central (commutators central) solutions.

| Claim | How proved | Independent check |
|---|---|---|
| 27 variables, 19 rows: d_unitary = 4 | exact witness plus hand argument (no classical solution; odd dimensions excluded by determinants; dimension 2 by shared eigenframes) | witness re-checked in exact integer arithmetic; argument re-derived |
| d_Pauli = d_central = 8 | enumeration of commutation patterns (Python); tables in Lean | exhaustive over all 2¹² patterns: every 1- or 2-qubit pattern infeasible, rank counts match exactly; an 8×8 witness checks; central solutions obey the same sign conditions |
| each of the 19 row deletions has Pauli dimension ≤ 4 | Python plus Lean tables | 19/19 checked, each failing exactly its deleted row |
| 24 variables, 18 rows (Peres rays): d_unitary = 4, no Pauli or central solution in any dimension | exact reflections; sign-constraint XOR | the witness uses the 24 Peres rays (non-Pauli); no feasible pattern of any rank; 18/18 deletions checked |
| 10 ≤ V_min, 7 ≤ E_min | hand proof plus small enumerations | variable bound re-derived; equation bound partly (the five-row-plus-extra case not line by line) |

- **Arkhipov's theorem is used but not cited.** Both bounds rest on Arkhipov (2012): systems with every variable in two rows have Pauli solutions exactly when nonplanar. `BOUNDS.md` sketches it without citing it, and does not say its K₃,₃ and K₅ cases are the Mermin–Peres square and the Mermin pentagram.
- **"18 rows minimum, all 24 rays needed"** holds within the fixed Peres set only, as the README states.
- **Lean is decorative.** It checks literal tables by kernel computation (standard axioms, no warnings), but nothing ties the tables to the systems, nothing proves its multiplication is Pauli multiplication, and the 4-dimensional witnesses are not in Lean. The README says so.
- **Novelty.** The magic square, pentagram, Peres rays and the reflection construction are known. The two explicit systems are plausibly new (low to moderate confidence). The result is not implied by the magic square, whose Pauli dimension is 4.

## 2. `opposite-pooling/obelisk-transducer-reduction/sync/floor/finite`

A real qubit is driven by 5 fixed commands (one a rotation with cos α = 3/5). The causal states form a nonatomic distribution, so C_μ = ∞ (supremum of partition entropies). The exhibited qubit has D_q = C_q = 1.

- **Recomputed and matching.**
  - Exact completeness and unitality; stationary mean I/2.
  - Partition entropy grows about 0.7 bit per step, with no atoms seen.
  - Cone and contraction bounds hold on long random words.
  - The mean contraction rate is 1281/5125 exactly.
  - The trace-distance bound is 0.9803 < 63/64.
- **The brief's "classical finite-memory error floor" is not in the package.** The 1/128 floor is about distinguishing two histories of the quantum memory from future outputs. It holds (true value ≥ 0.0099), but only if the observer cannot measure the qubit before the first W command, a restriction the REPORT states only implicitly.
- **The load-bearing claim is a written proof only.** L_min = 1 over all finite-dimensional rivals (rank ≤ D/2) is long and measure-theoretic. The reader followed every step without finding an error, but it is unreviewed and not formalized.
- **Lean.**
  - `Finite.lean` has no matrices, entropy, stationarity, C_μ, divisibility or L_min.
  - The headline `rankCeiling` is vacuous in substance (read by the referee). Its certificate hypothesis requires err < am, am ≤ c + err and c − err ≤ −am, which together force am ≤ err, a contradiction. So the hypothesis holds only where no k meets the count condition, which is the conclusion 2r ≤ d.
  - `errorFloor` assumes the physical bound.
- **Overclaims.**
  - "This proves the minimum over stationary finite-dimensional instruments" sits next to a "Lean lemmas" link.
  - "Divisible visible transitions" is trivial: the untagged output stream is independent and uniform.
- **Not new** (high confidence). A qubit with infinitely many causal states and unbounded classical memory is established: Garner et al. 2017; Elliott and Gu 2018; Venegas-Li, Jurgens and Crutchfield 2020; Elliott et al. 2020. The REPORT has no literature positioning.
- **Audit.** No forbidden tactics, no `decide`, standard axioms; the log postdates the source. `model.py` reproduces its log; `engines.py` calls binaries and was not run.

## 3. `c76-fusion-2cat/obelisk-gauging-reduction/joint`

- **Borromean flip.**
  - The reader built Q₈ and the twisted quantum double from scratch with exact phases; every structural check passed.
  - At spin +1 the trace is +8 for the zero cocycle and −8 for C76.
  - It is unchanged across 12 random coboundary shifts, so it is gauge-invariant.
  - It is computed only in the parent study's `experiments.py`, and is not in Lean; the parent README says so.
  - It needs both flux labels and the spin choice: over all 64 spin triples both theories have the same value counts.
- **The 64 Lean theorems** never mention Q₈, ω, braiding, spin or Borromean rings. The count is 63 + 1: 33 copied verbatim from a sibling file, several aliases, and a two-element toy.
- **What they do prove, correctly:**
  - the optimal worst-case joint protocol cost equals the minimum over decision trees of max (depth + dim W), over all adaptive deterministic protocols in a stipulated query model (binary line tests and sign readings);
  - fixed-action minimum = dim W;
  - signs determine the class iff 2L = 0;
  - the accounting identity.
- **Python only.** The four worked costs (4, 9, 3, 3) and the separate-run baselines (12, 8, 4, 2) are Python, as the README says; all reproduce independently. "Joint beats separate runs" takes the individual costs as arbitrary inputs.
- **Audit.** No forbidden tactics, standard axioms. `lean.txt` holds only axiom output.
- **Novelty** (medium confidence). Detecting 4-cocycles by dimensional reduction and Borromean probes is known (Wang–Levin 2014; Jiang–Mesaros–Ran 2014; Putrov–Wang–Yau 2017). The Q₈ × C₂ instance is the new part. Labeled Hopf data already separate the two theories.

## 4. `SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp`

Model: a hexagon of 6 vertices with rank-d fibres, a unitary step split by edge colour, E_n summing over length-n words that escape every 3-vertex arc, and S the sum of the arc traps. Claim: ker E_{2d+1} = S for every d, with 2d + 1 least (previously 4d − 1).

| d | least t found | 2d + 1 |
|---|---|---|
| 1 | 3 | 3 |
| 2 | 5 | 5 |
| 3 | 7 | 7 |
| 4 | 9 | 9 |
| 5 | 11 | 11 |
| 6 | 13 | 13 |

- **Stress test.** Random and structured fair devices never exceeded 2d + 1: 24,653 plus 3,246 exhaustive at d = 2; 5,871 at d = 3; 1,392 at d = 4.
- **The d = 2 example is confirmed.** Escape probability is 256/625 = (4/5)⁴ at move 5, via the word BAABA through the 3-4-5 rotation coin twice.
- **The upper bound for every d is a written proof only.** `Horizon.lean` never uses the imported device module; `bondSeparation`, `split` and `separate` take the spectral and positivity steps as hypotheses. The reader re-derived each prose step (invariance of the four-site space, the dimension balance, the timing 1 + (2r − 1) + 2(d − r) + 1 = 2d + 1, the feedback identity, the series expansion) and found no error. `Proof.md` admits there is no end-to-end Lean declaration.
- **Lower bound.** Lean covers d = 2 here and d = 3 in the parent; all d rests on the symbolic argument and a Python check for d = 2 to 100.
- **The "Restricted Inflow Theorem" is close to a tautology, and it is from the parent package.**
  - It says N = S iff every branch keeps N ∩ S⊥. Given S ≤ N, the right side is just N ∩ S⊥ = 0.
  - Its progress premise holds automatically for routed instruments, so the "restriction" is not needed; no counterexample without it exists in the package or was found.
  - 600 random instruments and 15 unfair ones all agree.
- **Logs.**
  - `verified.log` is Python replay; the Lean evidence is the 31-line `audit`.
  - `werr` and `wordlog` are stale logs of an absent file that contained `sorryAx`.
  - `closure/` was modified after `verified.log` and is not covered by `SHA256SUMS`.
  - The imported compiled modules predate the compile.
- **Audit.** No forbidden tactics; `decide +kernel` on small data only; standard axioms.

## Limits

- No Lean was compiled; kernel acceptance is taken from saved logs and audits.
- Native and engine binaries were not run.
- The written proofs of L_min = 1 (transducer) and of the upper horizon bound were followed step by step but not formalized.
- Novelty judgements are from memory, without a literature search.
