# Line: outside-problems, part 3 of 3

Cards B097, B098, B100, B101. Card B099 is not on disk; it would be part 2 of 4 of `public-record-magic-limit`, and nothing from it is here. Each status is the study's own. Nobody rebuilt a proof. I opened the main file of every study named in section 2.

File shorthands, all under `3-studies/outside-problems/`: **CR** = `public-record-magic-limit/obelisk-ceiling-reduction/README.md`. **CO** = `cocycle/README.md` in CR's folder. **CD** = the `pressure/filters/conditional/README.md` file of [ST-B100-004]. **RD** = `lowrank-three-reduction/README.md`. **BR** = the `bands/REPORT.md` file of [ST-B097-001].

## The results in order

Three lines. Inside each, a step comes first when later steps need it.

**Line A. What a store must keep when a public record is fixed and the request comes later** (`public-record-magic-limit`).

1. **Setup, supplied.** An instrument stores first. It must publish a prescribed report on every input. A later choice asks for exact readback or for one swap [ST-B101-003].
2. **Row bound.** Exact readback forces distinct levels. A register with k levels gives pair score at most k−1, for any public law (CR:22-28). Lean for the recovery criterion and the degree bound, by its account (CR:193) [ST-B101-004].
3. **Least case.** Two charges, bit noise t: stabilizer storage (the kind built from Clifford steps and Pauli measurements) gives 2t, one qubit 4t(1−t), zero qubits 0. For any two report columns p, q: stabilizer Σ min(p,q), one qubit Σ √(pq) (CR:7, 36-41) [ST-B101-001].
4. **Eight charges, t = 1/5.** At most two qubits give at most 3/28. Unlimited stabilizer gives 13148/78125. Three qubits give at least 0.238076807. Erasure channels never violate (CR:8-10) [ST-B101-001].
5. **Limits.** Stabilizer contrast 4ε², unrestricted 4ε(1−ε). Written proof plus finite checks [ST-B098-001, ST-B098-005].
6. **Zero qubits, failure allowance δ.** δ·b(ε)^d·G ≤ V₀ ≤ G with b(ε) = 2√(ε(1−ε)). G is a signed operator norm. Visibility collapses exactly when G → 0 (CR:149-153). Written.
7. **G from the pairing alone.** For Hermitian involutions with pairwise signs B, Σ_σ H_σ^L = 2^m·C_L(B,a)·I, so C_L ≤ R(a)^L ≤ 2^m·C_L. C_L counts paired words by crossing parity (CO:37-44). Lean `collapse_iff`, by its account (CO:101) [ST-B101-002].
8. **Shell and cube.** On a doubled cube W₂ ≥ 1/√29 while G₂ ≤ min{1,(3/r)^(1/4)} [ST-B098-002]. Uniform edge weights are within 60/r of the best. e^(−1/2) ≤ liminf √r·G_r ≤ limsup √r·G_r ≤ √3 [ST-B100-002]. A later ceiling, odd cubes of dimension at least five: below 1.60576 [ST-B098-003].
9. **Pressure.** Every maximizing signing loses at least 0.028397 nats per site against the dimension bound. Written; not formalized end to end [ST-B100-001, ST-B100-003].
10. **Newest layer.** One signed sum is left [ST-B100-005].

**Line B. One inequality for fermion modes:** F = S(A) − S(B) − c(3 − ⟨H⟩) ≤ 0, c = (ln 2)·C_occ = 0.7472585281… [ST-B097-007, ST-B101-006].

11. **Local.** Near the reservoir optimum F ≤ 0 for each fixed n. For three pairs F ≤ −‖Y‖²/16. Written [ST-B097-006, ST-B097-009].
12. **Global: open.** Around it (RD): two fully stationary physical states with the same full B cannot collide (RD:13). Under quadratic tests both signs occur: surplus (0.15475, 0.15476) against (−0.02146, −0.02145) (RD:27). F ≤ −0.08 nats at overlap at least 4/5 (RD:63). The per-mode chain fails at the third mode: +0.15498970 against −0.16138732 (RD:100) [ST-B097-010, ST-B097-011].
13. **Case work at reservoir ranks (3,4).** Rank bound 26 + 2d₄. Corner (2,5) with a simple ground state is excluded, 28 < 29. Corner (4,4) forces d₄ = 3. Two loci remain [ST-B101-006, ST-B101-007, ST-B101-008]. Then five steps, named Pillars I to V, on the one-dimensional locus [ST-B097-020, ST-B097-023], and a claimed closure of (2,5), d₄ = 3 [ST-B101-015]. Written, with Lean for arithmetic steps; see section 3.
14. **A second inequality, eight Majorana modes,** D ≤ E. The scalar tests are feasible at b = 31/100, q = 41/200, with entropy above energy by more than 0.0018. A new cut is violated by more than 77/10000. Open [ST-B097-015, ST-B097-016, ST-B097-017].

**Line C. Stand-alone results.**

15. **Rank-six comparison tables with 36 profiles.** Minimum score 58, exactly six orbits A to F. With minimum Walsh coefficient at least −14 the minimum is 59. Kernel-checked by its account, 1,632 theorems [ST-B097-001, ST-B097-004]. E and F collide; two auxiliary symbols repair [ST-B097-003] (BR:152).
16. **Four filed problems.** No finite outer norm recovers Sibson's I_α; the repair is r = ∞; 43 Lean theorems by its account [ST-B097-025, ST-B097-026]. The easy-coefficients conjecture for every degree [ST-B097-027]. The gauging sum is the identity exactly when G is Abelian [ST-B097-028]. Carbon-helix: up to 6 cycles, 86.56% of 11,520 penalised [ST-B097-029].

## The formulations that lead

1. **Memory as a count of levels.** "Exact basis recovery forces distinct levels within each surviving row, and a row with $k$ levels supplies at most $k-1$ units of pair score per unit mass." (CR:200). It joins the test (thread 3.7) to memory (3.9) with a number in qubits, for any public law.
2. **Free against unrestricted, at the smallest size.** "a strict win occurs exactly when **some report has two unequal positive likelihoods**" (CR:41). Minimum against geometric mean. It replaces sampled trades by a classification of every channel at two inputs.
3. **One number for zero memory.** "collapse occurs iff $G(B_n,M_n)\to0$" (CR:153). It replaces the storage problem by a norm.
4. **The pairing is the whole record.** "The marked anticommutation graph suffices." [ST-B101-002]. "No information about how the requested involutions multiply beyond pairwise signs and their squares enters these tests." (CO:114). The pairing of thread 3.3 decides a spectral question.
5. **But not its rank.** "Rank and largest clique together do not determine even the finite five-test optimum." (CO:118). Five-cycle: G = √(5+2√5)/5. Two edges and an isolate: 1/√2. Same rank four, same clique number two.
6. **Where the loop stops.** "The individual collisions alone do not exclude alternative encoders. The row bound and the spectral arguments supply the necessary universal statements." (CR:204).
7. **The repair as a named quantity.** "on each original record fibre every successful refinement determines $D_i$ by subtraction, and adjoining $D_i$ attains exact recovery" (RD:104), with D_i = I(B_i:B_{<i}) − I(A_i:A_{<i}).
8. **An exact extremum on a comparison table.** "The minimum is 58, attained by exactly six symplectic orbits." [ST-B097-001].
9. **The scalar route is closed.** "Thus no refinement of a cover using only the stated scalar constraints can exclude the whole compact window." [ST-B097-017].

## Routes that failed

- A lower bound on G₂ from the vector floor W₂: false, by the doubled cube [ST-B098-002].
- A rank-only law: full-rank collapse, G ≤ 1/√k, against full-rank survival, G ≥ 3^(−d/2) (CR:174-175).
- Growing cliques as necessary for collapse: a family over the field of q elements has bounded cliques (99 for pairs) and G² ≤ (1+√q)/q (CO:69, 77).
- Two qubits at eight charges, and any four-level redesign (CR:208).
- The per-mode chain inequality: fails at the third mode [ST-B097-011].
- Quadratic stationarity as a decider: both signs occur. One positivity inequality rejects the signed witnesses; the determinant is −49727223250009/206379657446400 (RD:59).
- Eight-output rules: excluded. Nine are least on the sphere family, four on a great circle [ST-B097-013].
- Scalar stationarity tests in eight modes [ST-B097-015].
- Finite outer norms for Sibson [ST-B097-025]. The unnormalized gauging sum for non-Abelian G [ST-B097-028].
- **Statuses that overstate.** "zero caveats" rests on 5,000 trials and an empirical rank of 12 [ST-B097-020, ST-B097-022, ST-B097-024]. The split-corner Lean master theorem takes the positive deficit as a hypothesis, and the deficit values come from numerical optimization [ST-B101-013, ST-B101-014]. Card B098 notes one file that says a Lean check was running and another that says it failed and was fixed.

## The open step

No study here derives that an event occurs, or which one. Each fixes what must be kept once the later choice is supplied.

- **Who chooses, and when.** The store acts before the request [ST-B101-003]. Result: the k−1 bound and the minima of steps 3 and 4. Limit: "The record did not choose the system size, the channel, the permitted decoding error or the cocycle lifts." [ST-B101-005].
- **What the chooser may demand changes the answer.** Without exact readback, zero qubits beat 2/5 exactly for δ > (1−√21/5)/2 ≃ 0.04174243 (CR:60-62). Limit: two charges, t = 1/5.
- **A later choice as the target.** If the signing may change between prefix and continuation, the whole response as a function of the continuation gauge needs exactly 2M − 2 binary answers, odd r ≥ 5 (CD:50). Limit: "The switched experiment, the supplied record and the gauge menu are choices." [ST-B100-004]. These are record sizes only.
- **Selecting among actions.** A label selects one fixed laboratory matrix; nine labels are least on one sphere family [ST-B097-013]. Limit: the family is supplied.
- **Order.** The order of conditioning is a supplied choice [ST-B097-012].

## What stays open

- "Bound the signed sum $\sum_d p_d q_d/p_0$ by $(1/e+o(1))^M$ or produce a maximizing subsequence exceeding that base by a fixed amount." [ST-B100-005]. "Neither convergence nor equality with either endpoint has been established for unrestricted states." [ST-B100-002].
- Whether "a polynomial-size certificate can replace the multiset search" (CO:126).
- "The global mixed inequality is open." [ST-B097-010]. Also the sharp constant, the odd-rank multiplicities [ST-B097-014], the two loci [ST-B101-007, ST-B101-008], and a radius uniform in n [ST-B097-008].
- Eight modes: "Whether these tests exclude all maximizing violations remains unresolved." [ST-B097-019].
- The equality cases at 59 (BR:156).

## Changes to the thread

1. **3.9, silent.** Add: "One outside study measures memory in qubits. A store acts before the request, and a public report is fixed. A register with k levels gives pair score at most k−1 for any public law. The least case is two charges and one qubit. Eight charges at 20% noise need three. If exact readback is dropped, zero qubits suffice at two charges above a failure rate of 0.04174243." [ST-B101-001, ST-B101-003]
2. **Section 4, too weak.** After the sentence on a bare test of sufficient records, add: "One study states the limit of the loop itself: finite collisions do not exclude other encoders; a universal bound must be added." [ST-B101-005] (CR:204)
3. **3.3 and 3.14, silent.** Add: "The pairing table alone, as a marked graph, decides whether visibility collapses. Its rank and its largest clique do not." [ST-B101-002] (CO:114, 118)
4. **Section 1 (three kinds of step) and 3.10, silent.** Add, as a reading: "Stabilizer storage uses the steps this thread prices at zero. Under bit noise its exact ceiling is 4ε², against 4ε(1−ε) unrestricted." [ST-B098-001]. Limit: the study restricts the storage operation only [ST-B101-001].
5. **3.8, the second number.** Add the exact case: "The per-mode sum fails at the third mode. The missing term is D_i, a difference of two mutual informations." [ST-B097-011] (RD:102-104)
6. **3.7, "a least repair counted in bits": too narrow.** Add: on a continuous family "continuum many extra labels are necessary" (RD:104); a target that is a function of a later choice costs 2M − 2 bits (CD:50).
7. **3.14 and the section 5 row "Majorana operators".** Add: minimum 58 with six orbits, kernel-checked by its account [ST-B097-001, ST-B097-004]; the three-mode inequality is open after five studies [ST-B097-010]; the eight-mode scalar route is closed [ST-B097-017]; two closure claims overstate [ST-B097-022, ST-B101-014].
8. **Section 7, gap 8.** Add a second test that is exact and "still exponential in general" (CO:33): the paired-word count.
9. **Section 8.** Card B099 is missing.

## Joins to other families

- **Core proofs.** `Obelisk.recovery_iff_constant_on_fibres` is applied directly (BR:152; CR:22) [ST-B097-021]. `ObeliskSearch.memory_iff` is used in [ST-B097-021].
- **v7 research.** Line A rests on the `record-future` files. The top file says `Imperfect.md` "already contains the fixed-noise result" (`public-record-magic-limit/README.md`:5).
- **Otherness.** The object of step 15 is a symmetric zero-diagonal comparison table. Its score counts triples {x, y, x+y} with B(x,y) = 1 (BR:13). That is a crossing pair together with its sum, as in thread 3.11. My reading.
- **Ports.** The pair-shell file cites a "closed shared-port example" as a warning (`complex-pair-shell/README.md`:131).
- **This family.** Parts 1 and 2, and card B099.
- **Dossiers** in `4-outside-problems` on fermionic and Sibson problems may be the same lines. Not checked.
