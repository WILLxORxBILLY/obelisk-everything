# LINE outside-problems, part 2 of 3

Cards B091 to B096. Paths are under `3-studies/outside-problems/`. Short names: `crg` = `fourth-moment-all-n/contact-return-generation`, `ee` = `fourth-moment-all-n/endogenous-enactment`, `cro` = `fourth-moment-all-n/contact-rank-obstruction`, `sf` = `fourth-moment-all-n/session-foundations-01a283f2`, `audit` = `em-audit-2026-12-18`. I opened the main file of every study in section 2. Statuses are the studies' own.

## The results in order

1. **The test, imported.** A record fixes an answer exactly when equal records never differ. The P10, P12 and P13 probes and one paper import it as `Obelisk.recovery_iff_constant_on_fibres`. Pauli tomography becomes: no two pure states share a record (`em-p9-p11-bell-udp-selftest/p10-udp-uda/Probe.lean`:34-48). Status: Lean by the files' accounts.
2. **Collisions that refute.** (a) Correlation C=I4 with zero means does not fix four anticommuting involutions: commuting models exist from dimension 8. (b) A 36-Pauli set refutes the claim that T8-free implies universal UDP, at n=4. (c) KMS symmetry does not give strong L_p-regularity: a 2x2 generator at p=4, gap 1397624716/17853723. (d) The Sibson chain rule fails for all nine variants. (e) The fermionic bound M_2 <= N ln(4/3) - ln(16/9) is tight only at N=2. Status: Lean by own account, except (c), an exact-rational draft; for (e) see section 3. [ST-B095-010, ST-B095-009, ST-B094-006, ST-B094-009, ST-B096-007, ST-B095-001]
3. **Least repairs.** (a) A 4x8 Bell inequality, classical bound 12, quantum 16, restores the self-test (`p11-four-involutions/P11_FourInvolutions.lean`:33-40). (b) For n>=3, UDP and UDA agree for every omitted set of size up to 2^(n-1) (`local-paper-packages-2026-12-19/paper-08-udp-uda-obstruction/main.tex`:32-39); the 119-Pauli set Q⁻(7,2) is universally UDA. Status: Lean cores, by own account. [ST-B095-008]
4. **What one law forces.** A two-copy product law x(u)=x(Su)x(Tu) plus x(w)<1 for w≠0 forces T(Tu)=Tu on the support. So every quadratic Bell constraint on a pure state reduces to stabilizer and purity constraints. Status: Lean core; the quantum reduction is outside Lean. [ST-B095-006, ST-B095-007, ST-B096-010]
5. **n signs force n qubits.** Take one sign A and one reversible step T. If A commutes with its first n-1 delayed copies and anticommutes with the n-th, the operation algebra contains M_{2^n}(C). Supplied: the metric reading M=N* and a coherent, reusable switch. Status: induction in Lean by its account; the rest written. [ST-B096-001]
6. **The contact laws force no size.** Keep A, B and replace the switches by R'=B, S'=A: the algebra has one active qubit. The collision holds "for **all finite adaptive directed histories and every initial density**" (`crg/README.md`:31). Status: written. [ST-B096-002]
7. **The price, in coherent switch types** (calibrated family, n>=3; `crg/README.md`:39-43). Neither: every conditional output has rank at least d/2. R alone: one common vacuum from every input in exactly n binary reads. R and S: all 2n Clifford letters. With noise: d² >= 4^n(1 - 8n²·δ̄). Status: written.
8. **How much must be seen.** Joint neighbour counts of order k fix the binary rank when 2n < 3·2^k. For t>=7 and N_t <= N < 3·2^t, with N_t = 5·2^(t-1)+5t+24, the least order is t+1. A 379-participant pair agrees on every set of at most seven rows (`cro/README.md`:13-31). Status: written, with Lean parts.
9. **What equality remembers.** On nine modes at rank 16, S=64 forces P = I_16 ⊗ |ψ><ψ|: a four-mode matrix factor and one real parameter. Supplied: the physical inequalities of the earlier reduction. Status: written; one step Lean by its account. [ST-B096-003, ST-B096-004]
10. **Contacts that rewrite their own firing record.** Under a supplied unique-contact law, a 235-vertex graph has two 48-contact orbits; at each step exactly one ordered pair can act. After 42 contacts the whole distinction sits on one link; one bit there is needed and enough. Status: Lean on reduced masks; the graph-to-mask step is outside Lean (`ee/README.md`:5-39). [ST-B096-005]
11. **Witnesses for a posted gap.** Self-dual CSS codes: [[66,6,4]] realizes all 23,040 of O(6,F2); [[318,6]] all 1,451,520 of Sp(6,F2); [[319,7]] all of O(7,F2). For O(8,F2) generation is proved and the [[2478,8]] code is only named. The upper bounds are the outside paper's. [ST-B092-001, ST-B092-002, ST-B092-004, ST-B093-001, ST-B092-003]
12. **The audit sorts the claims.** P against NP: superpolynomial bounds only for query-mixing depth up to (3-ε)log₂m; at unrestricted depth only linear ones, (2/3)n+1 explicit, n+27 existential (`audit/wave2/audit_pnp_cycle3_5.md`:65-69, `audit/wave4/audit_pnp_cycle6_7.md`:56-60). Status: survey. [ST-B091-001, ST-B091-003]

## The formulations that lead

1. **A delayed sign change generates a matrix algebra.** "The unital operation algebra contains a copy of $M_{2^n}(\mathbb C)$ with the same identity. The carrier dimension is $2^n m$ for an integer $m\ge1$." [ST-B096-001] Replaces a supplied tensor decomposition.
2. **Existence without compulsion.** "Such contacts **exist at every finite size**. The isolated contact laws do **not** compel that size. The missing variable is how the same carrier is passed from one action to the next, including what remains coherent." [ST-B096-002] Joins the sign to the open step.
3. **Three capacities are one number.** "It is the largest number of internal qubits, the largest lag of an exact first reversal following commuting comparisons among internal devices, and the minimum power-of-two valuation among the simple block sizes." (`crg/README.md`:27) Joins a test, a count, an algebra.
4. **Commitment is in the rule.** "The rule includes commitment to take the unique admissible contact. Nothing in the construction selects two different histories from identical complete inputs. It gives no physical phase-access theorem." [ST-B096-005] The limit of every enactment result here.
5. **Rigidity from one law.** "Suppose `x : V → [0, 1]` satisfies: 1. Multiplicative two-copy Clifford law: `x(u) = x(S u) * x(T u)` for all `u ∈ V`, 2. Stabilizer-freeness: `x(w) < 1` for every `w ≠ 0`." [ST-B095-007] A Frobenius identity and a pigeonhole step give T²=T.
6. **A correlation record does not carry the sign.** "**Exact Refutation of Literal `(C = I_4, x = y = 0)` & Classical Dimension Floor (`d_min^comm = 8`):**" [ST-B095-010] Joins the thread's row 1.
7. **Collision first.** "a UDP/UDA separation exists for some support `T` iff there exists a UDA collision `A` whose minimal support `supp A` itself satisfies UDP." (`p10-udp-uda/Probe.lean`:62-63) Replaces a search over supports.
8. **Equality keeps a factor.** "**It forces an entire four-mode matrix factor to pass through unchanged.** The remaining five modes are a single parity line. Up to orthogonal rotations, that line has one real parameter." [ST-B096-003]

## Routes that failed

- **Multi-cut reuse to a superlinear bound.** "the hypothesis $\kappa / L = o(1/m^2)$ is false for unrestricted `{⊕, ∧, 1}` circuits" [ST-B091-004]. One `change` gate crosses C(2k,k)-2 of C(2k,k) balanced cuts (`audit/wave2/audit_pnp_cycle3_5.md`:78). Routes C1 to C6 are dead (`audit/wave4/audit_pnp_cycle6_7.md`:70-74). The bridge to P against NP is an if-then statement with an undischarged hypothesis [ST-B091-003].
- **Four outside implications** fall to exact counterexamples (step 2).
- **A charge record as a size witness.** Refuted in step 6.
- **Low-order counts as a rank witness.** Refuted by the 379-participant pair: the eight-row difference is one parity pattern. "Any missing bit cancels it." (`cro/README.md`:31)
- **Nine-mode entropy certificates.** "**233 of 283** stored auxiliary certificates fail when that normalization is corrected." (`sf/README.md`:19)
- **Lean claims against the audit.** The em-p4 and em-p5 drafts say Lean-verified [ST-B094-014, ST-B095-005]. The audit reports that both files fail to compile (`audit/audit_em_p4_p5_p6.md`:13-14). The cycle 5 file failed, then compiled [ST-B091-005].
- **Quadrics, Theorem 4.** The card reader's check: it assumes an upper bound on a section's violations where none is shown [ST-B094-013].

## The open step

- **What occurs, given the law.** Under the unique-contact law exactly one ordered pair can act at each step. "No outside record, sender schedule or reset enters the dynamics." (`ee/README.md`:5) The contact that changes the data writes the flag that a later contact needs. Limit: the law, the initial topology and one route bit are supplied; the law includes the commitment to act [ST-B096-005].
- **How a choice is carried.** By one kept link: one bit at the cut is necessary and sufficient "on the two natural cases" (`ee/README.md`:27). Limit: no minimum size for a graph or circuit.
- **What is not selected.** Two histories from identical complete inputs [ST-B096-005]. Every finite deterministic update table has a four-contact realization, with table-dependent wiring (`ee/README.md`:31).
- **What must stay coherent.** A classical branch log and a phase-preserving return can have the same recorded charge laws. One coherent switch closes the collision between resolved histories; both are needed for the whole frame on unknown inputs (`crg/README.md`:7, 64). Limit: the metric and the coherent use of the switch are "operational inputs" (`crg/README.md`:19). Undoing T is "a precise reuse assumption. Recording two isolated contact tables cannot supply it." (`crg/Proof.md`:19)
- **Who is the same across comparisons.** "**Can an allowed interaction bind the same candidate to several comparisons and subsequently reveal that binding without adding a named-edge read?**" In this model an anonymous histogram cannot (`cro/README.md`:49).

## What stays open

- Whether a specified physical interaction "**preserves the relative phase between its two directed outcomes**" (`crg/README.md`:64). The least number of directed outcomes in an exact calibration test; the echo gives 3n.
- "**formation of the wiring**" from a fixed initial family (`ee/README.md`:31).
- The smallest live rank collision at order t>=4: between 3·2^(t-1) and 5·2^(t-1)+5t+24 participants (`cro/README.md`:51).
- P against NP: a superpolynomial `PanelCost.J 1` bound for a language in NP. [ST-B091-001]
- The fermionic prefactor in [16/9, 8] and optima for N>=12; a Lean theorem that the [[2478,8]] code realizes O(8,F2). [ST-B095-003, ST-B095-004, ST-B092-002]
- UDP iff UDA beyond size 2^(n-1); mixed-state Bell constraints; the exact PPT optimum. [ST-B096-009]
- General O4; a correctly normalized nine-mode entropy envelope; the (4,4), Z_e=0 corner. [ST-B095-011]

## Changes to the thread

1. **3.11, "The least additions found", and section 7 gap 6.** Add: "Under a supplied unique-contact law, contacts regenerate their own firing record: the contact that changes the data writes the flag that selects the next sender. One kept bit at the cut is necessary and sufficient. The law includes the commitment to act; nothing selects between histories from identical inputs; forming the wiring is open." [ST-B096-005]
2. **3.11 "My reading" and section 7, last paragraph** ("I found no text that joins the three"). Add: "One study joins the sign to the next step. The same recorded contact laws fit one active qubit or nine. What decides is whether the switch stays coherent and may be reused. The price is exact: no coherent switch, one, or two." Limit: one calibrated family; R1 is not treated. [ST-B096-001, ST-B096-002]
3. **Section 1, bridge 1, and 3.4.** After "one full bit" add: "n delayed comparisons, n-1 commuting and the last anticommuting, force n qubits inside the operation algebra; the largest such n is the smallest exponent of two among the block sizes." Supplied: the metric reading and a coherent reusable switch. [ST-B096-001]
4. **3.10 status line and section 7 gap 8.** Replace "no bound above linear" with: "superpolynomial bounds hold for query-mixing depth up to (3-ε)log₂m; at unrestricted depth every bound is linear; the multi-cut reuse route is refuted." The cycle 5 file compiled in the next audit wave. [ST-B091-001, ST-B091-003, ST-B091-004, ST-B091-005]
5. **Section 8, "Not rebuilt".** Name the audit's failures: em-p1, em-p4, em-p5, A1, A2, A3 General ECC, em-p2 CarbonHelixProbe. Two drafts still claim Lean. [ST-B094-014, ST-B095-005]
6. **3.14, "On outside problems".** The line covers only the fifteen dossiers. Add the study folders: the P10, P12 and P13 probes, one paper and the cycle 7 bound import the theorem by name. Add steps 2 to 4 and 11. [ST-B095-009, ST-B092-001, ST-B094-006]
7. **3.7.** Add the graded case: order-k counts fix rank when 2n < 3·2^k; below that a collision survives. Add the collision-first equivalence.
8. **3.3, the sign answers.** Add: correlation C=I4 fits commuting models from dimension 8; a 4x8 test (12 against 16) repairs it. [ST-B095-010]

## Joins to other families

- **Core proofs (v6, v7).** The test, `LagrangianNotions`, `ExteriorPositivity` and `ExteriorSchatten` are imported. `sf/README.md`:57 ties the rank-16 step to `OneBitClifford`, where saturation forces PQP=P/2.
- **Otherness.** The contact N²=0, NL+LN=I with M=LNL comes from `gamma-half-01a2913b` (`crg/Proof.md`:7). `sf/README.md`:49 cites `axiom-return-1220`.
- **Force and complexity.** The audit fixes the status of cycles 2 to 7.
- **The language.** The enactment runs in the interpreter with 42,991 `change` and 35,668 `other` calls, "source counts, not minima" (`ee/README.md`:40).
- **This family.** `organization-from-contact`, `carry-descent`, `overlap-01a283f2` and `even.md` are needed here; not in my cards.
