# Referee check: `poly-lcs`, `stationary-transducers`, `lean-gauging`, `quadratic-boundary`

17 December. Read-only. All four packages were copied to scratch and their 201 files hashed. No `lean` or `lake` process ran (Wave 7 in progress); Lean was audited as source text against the saved compile and axiom logs, and only single-threaded Python was run. Four independent readers took one package each; the referee read the `poly-lcs` headline theorem personally.

## Verdict

- **`poly-lcs`: correct, and it closes the earlier v7 gap.** Both sides of 64ᵏ versus 128ᵏ are now proved with witnesses. One side theorem is overclaimed; the result should be recompiled after Wave 7.
- **`stationary-transducers`: the numbers are correct.** But the example is textbook (Galvão–Hardy), C_q and the L_min equality are not in Lean, and no single checked object carries all five quantities.
- **`lean-gauging` (C76): the mathematics is correct and recomputes.** But the Lean is narrower than "separation": the smaller-subgroup half is not in Lean, one quantifier is vacuous, and one witness covers only an explicit family.
- **`quadratic-boundary`: correct and fully in Lean for every m,** including both directions of the equality case and uniqueness.

## 1. `relationship-quotient/poly-lcs`

**Headline (read by the referee):** `Poly.signed_lcs_dimension_gap (k)`. The system has 1201k variables and 1290k + 1764·⌊k(k−1)/2⌋ equations. The least dimensions are:

- 64ᵏ for any operator solution (`Feasible`);
- 128ᵏ for central solutions (`CentralDim`);
- 128ᵏ for Pauli solutions (`PauliDim`).

Each is stated with `IsLeast`, so there is a witness and a lower bound over the whole class. Axioms: propext, Classical.choice, Quot.sound.

- **What this closes.** The earlier v7 `central_vs_pauli` had only the lower bound 128ᵏ, a 64ᵏ side that was a defined number, and no example satisfying its hypotheses. Now:
  - the 64ᵏ side is a construction from explicit matrices;
  - a 128ᵏ Pauli solution exists, and it is central;
  - 64ᵏ is a lower bound for every operator solution.
- **Semantics are standard.** Operators are Hermitian involutions; each equation's three operators commute pairwise and multiply to ±1. "Unitary" means any operator solution; the transfer to perfect strategies of the LCS game is not formalized and not claimed. "Zero states, zero Gram calibration" is accurate.
- **Independent checks for k = 1.**
  - The reader built both devices in its own code. The 64-dimensional device satisfies all 1,290 equations exactly and is non-central.
  - The 128-dimensional Pauli device satisfies all of them; its commutation rank 14 shows all 7 qubits are needed.
  - The variable and equation counts match for k = 1, 2, 3 and 8, as do the seed, the 42 triples and the bridge indices.
- **Gaps.**
  - **Provenance.** The logs (11:06) postdate the sources, but the imported v7 compiled modules were rebuilt at 11:08 to 11:16 during Wave 7. The only uncommitted v7 source change is a removed import line. Recompile after Wave 7.
  - **Counts.** The size counts are cardinalities of separately defined index types, not tied to `LCS` in Lean (closed in Python).
  - **Dependence on v7.** The 128ᵏ central lower bound rests on the guarded v7 `seed_alternative` and `active_flips`, not re-derived here.
  - **Not registered.** The theorem is not in the v7 registry.
  - **Scale.** The ratio 2ᵏ is exponential in the number of variables but 2^Θ(√M) in the number of equations M.
- **Overclaim.** The "One-Bit Context Repair Theorem" is, in Lean, a literal two-value table (128² versus 128); the "identities-only" system behind it is not defined in Lean.
- **Audit.** No forbidden tactics. `decide +kernel` includes a check over a 2¹⁰²⁴ bitmask. Heartbeats are raised up to 64 million.

## 2. `opposite-pooling/stationary-transducers`

**The example.** A qubit holds a sign read by random Z or X queries (idle 1/2, Z 1/4, X 1/4).

**Recomputed, all matching the README:**

| Quantity | Value |
|---|---|
| Stationary law | uniform on 4 states, unique |
| C_μ | 2 |
| ρ̄ | I/2 |
| C_q, D_q | 1, 1 |
| Word probabilities, quantum vs classical | equal (all words ≤ 5) |
| L per X/Y query state | 1 |

| Claim | In Lean? |
|---|---|
| D_q = 1 | yes |
| C_μ = 2 | by a hard-coded uniform distribution; the causal-state identification is written |
| C_q = 1 | no (ρ̄'s von Neumann entropy is never computed) |
| L_min = log₂ Ind_cp = 1 for this transducer | no (the general lower bound is; the equality takes the attaining value as a hypothesis) |
| exact quantum simulation of every finite word | yes |
| sign tables divisible | yes |
| emitted-output tables divisible | no (written plus Python) |

The README says these are "written deductions"; its headline does not. The entropies that are in Lean are genuine, not proxies.

**Overclaims**

- **No single checked object carries all five.** The Lean model (Z/X states) has mean L = 1/2; L = 1 needs a separate X/Y model checked only in Python.
- **The divisibility point is trivial.** The held sign keeps its value with probability 7/8 from every state.
- **L_min = 1 is forced** for two perfectly distinguishable states with flat diagonals, and is the maximum for a qubit.

**Novelty.** A qubit replacing a two-bit memory for sequential Pauli queries is Galvão and Hardy (2003). The same idea appears in the memory-cost literature and the quantum ε-machine and transducer framework (Gu et al. 2012; Binder, Thompson and Gu 2018). The reader is about 80% confident, from memory.

**Audit.** No forbidden tactics. The log was compiled with warnings as errors and standard axioms, after the source edit. One imported file (`IndexEntropy.lean`) has an uncommitted one-line change. `Rigidity` was rebuilt after the log.

## 3. `c76-fusion-2cat/lean-gauging`

- **C76 is explicit:** `def C76 := half4 om`, tied to the ambient cochain by `ambient_link`.
- **(i) Trivial on all 18 proper subgroups: in Lean, quantified over every proper subgroup.** It is not a hard-coded list, and completeness comes through the guarded subgroup census. Independently: 19 subgroups (orders 1, 2×3, 4×7, 8×7), and dψ = ω|_H is solvable for all 18 proper H.
- **(ii) Exact on every commuting two-flux slant: in Lean, and stronger than stated.** It is a rational identity for all arguments, with an explicit primitive. Independently: all 160 commuting pairs are closed and exact.
- **(iii-a) Loop obstruction on the 4 quaternion graph subgroups: in Lean,** value 4/8. The `∀ψ` in `LoopWitness` is vacuous, because `CosetLoops.loop` adds and subtracts ψ. The README's "quantifies over every rational ψ" presents this as strength. Independently the obstruction is choice-independent (the central element fixes ψ) and of order 2.
- **(iii-b) Lift square on the 3 C₄ × C₂ subgroups: narrower.** It is proved for one explicit parameter family; completeness is Python only in the package. The reader's independent computation over all admissible boundaries shows the obstruction is choice-independent: zero never fails, C76 always does, and its square is cohomologous to Z. That closes the gap, but in Python.
- **(iii-c) Endomorphism transport D₈ → Q₈:** a re-export of the guarded `CosetTransport.end_iff`, not recomputed.
- **"Separation" is not in Lean for the smaller half.** The headline iff reduces to "order 8 ↔ graph or axis" plus the witnesses. No theorem says the 11 smaller subgroups fail to detect C76; the 12→11 and 20→20 counts are Python, as the README says.
- **Mild overclaim.** "Detect C76 in the tested gauging data": the link to gauged fusion 2-category data (Lin–Wang–Zheng, Theorem 3.1) is a prose deduction, which the Scope section admits.
- **Audit.** No forbidden tactics; standard axioms throughout. `lean.txt` holds only the axiom output, with success inferred from `replay.sh`'s byte comparison. Timestamps are consistent. The largest `decide +kernel` has 24,576 instances.

## 4. `location-completion/quadratic-boundary`

**Statement.** On a symmetric 0/1 table whose rows span a symplectic space of dimension 2m (q = 2^m), a set of profiles in which no two profiles pairing to 1 sum to a profile has at most (q + 2)(q − 1)/2 members. Equality holds exactly when the profiles are the nonzero zeros of an Arf-0 quadratic form polarizing to the pairing, and that form is unique.

- **Registered for every m.**
  - The headline states the bound and both directions of the equality case.
  - Uniqueness is a separate theorem (`unique`), and sharpness is registered (`attain`).
  - Arf 0 is a genuine recursive split, not a zero count.
- **Hand proof re-derived** through a Walsh-transform identity. At equality the indicator is bent, which forces the form. The README's incidence-count argument also checks.
- **Exact search, independent:**

| m | True maximum | Claimed | Maximum families | All Arf-0 loci? |
|---|---|---|---|---|
| 1 | 2 | 2 | 3 | yes |
| 2 | 9 | 9 | 10 | yes |
| 3 | 35 | 35 | 36 | yes (complete branch-and-bound) |

- **Minor.**
  - The README's "independent" rank-6 census reduces to 128 candidates through a proof step rather than exhaustive enumeration.
  - The v7 cache was unstable during replay, so the main log comes from a scratch copy whose theorem body is byte-identical. The bound depends on v7 only through a decorative lemma.
  - `Origin.lean` and `Probe.lean` are unused add-ons.
- **Audit.** No forbidden tactics, no raised limits. All 65 theorems use standard axioms. Logs postdate the sources.
- **Novelty.** Equivalent to: the smallest sets blocking every hyperbolic line of the binary symplectic space are the complements of hyperbolic quadrics. The ingredients are classical finite geometry. No specific citation is known; confidence that it is new is low to moderate. The README makes no priority claim.

## Limits

- No Lean was compiled; kernel acceptance is taken from the saved logs.
- Imported v7 theorems were not re-derived: `seed_alternative`, `active_flips`, `CosetTransport.end_iff`, the subgroup census.
- Novelty judgements are from the readers' memory, without a literature search.
