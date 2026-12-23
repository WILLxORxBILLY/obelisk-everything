# obl-foundations, chunk 2 of 2: what it holds that the thread lacks

Agent-written, 2026-12-23. The register is `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`. Its text is dated 18 to 19 December. "Verified" there means random or brute-force trials in a session cell, not a kernel proof. Nothing was rerun or rebuilt here. Items are listed most important first.

1. **Fixed equals buildable only with conditions** (holds wrongly: 3.7 gives none). F17 needs finite cases, finitely many readings, a constant 1 and controlled placement (R1). Without the constant, other and change fell short of the determined queries in 324 of 400 random cases.
   ids: R1-register-013, A-obl-003-026, mp-register-012, R2-code-033 | 12-18/19 | result | 3.7
2. **Exact reach without a constant** (lacks). other and change over probes give exactly the functions g of the probes with g(0,...,0)=0. No constant 1, no negation (300 of 300 trials). With a constant-1 probe: every function of the probes.
   ids: R1-register-051 | 12-18/19 | result | 3.3
3. **The constant is local, not global** (lacks). F4: constant 1 is buildable on a complete graph K_n for n even, not n odd. F5: on each positive pair's own frame, *both* is the constant 1. It was constant everywhere in only 453 of 1809 trials.
   ids: A-obl-003-015, mp-peer-016, R1-register-062 (same file, F5 notes) | 12-18/19 | counter-model | 3.3, 3.10
4. **A sufficient memory need not be updatable** (lacks). Memory R(h)=(state(h), [length of h = 3]) determines every future, yet histories of length 1 and 2 in one state share it while their one-step extensions differ. A maintained memory must be sufficient and update-closed.
   ids: A-obl-003-033, B1-base-and-code-014 | 12-18 | counter-model | 3.9
   Note: F23 was withdrawn from the register on 18 December. The counter-model is plain mathematics and is not refuted anywhere I saw.
5. **Keeping the old record can cost more than re-encoding** (holds partly: 3.7 gives only the supplement). Supplement to a frozen record R: ceil(log2 K) bits. Re-encoding the pair (R(x), q(x)) was strictly cheaper in 84 of 400 cases. A formulation must say which is allowed.
   ids: CRITIC-002, R1-register-024, R5-rival-022 | 12-18 | result | 3.7
   Note: in the withdrawn F24.
6. **Minimality builds a fresh record** (holds partly). The coarsest sufficient record for a set of questions is the partition by their joint answers; every sufficient record refines it. It does not start from a record already kept, so it differs from the least repair.
   ids: R1-register-022, CRITIC-001, R4-history-040 | 12-18/19 | formulation | 3.7
7. **Checking the probes is enough** (lacks). If a record determines p and q, it determines other(p,q) and change(p,q). So the determinable queries are closed, and checking the supplied probes checks every program.
   ids: R1-register-057 (change case: D5 text, same folder) | 12-18/19 | result | 3.7
8. **The laws sit inside each problem statement** (holds partly). A formulation is (cases, available queries, required outcomes, permitted constructions and interactions, cost). Constant availability, R1, finiteness, the execution law and selection are its components. A result holds only relative to it.
   ids: R5-rival-062, R1-register-014, A-obl-003-020 | 12-18/19 | formulation | 3.11, section 4
9. **The register's account of the whole** (holds partly: only the first sentence is quoted). After "Everything begins with otherness": the fundamental operation is comparison; the fundamental problem is preservation; the fundamental resource is the ability to construct a distinction that was previously expensive or inaccessible.
   ids: R1-register-047, mp-register-007, R5-rival-018 | 12-18/19 | account of the whole | section 4, 3.12
10. **State, memory and reuse are the rule plus supplied data** (holds partly). They need successors and an observation map "view", which belong to the formulation. Until an execution law says which continuations are admitted, equivalence is taken over all words. Whether the law supplies "view" is open.
    ids: R1-register-038, R5-rival-023, R1-register-002, R4-history-041 | 12-18/19 | formulation | 3.9
11. **One canonical counterexample** (lacks). When recover fails it must return the least pair of cases, in a fixed order, with equal records and different required answers. Choice of counterexample is one of the two places where variation could leak into the check.
    ids: B1-base-and-code-007, X-code-obl-012 | 12-18/19 | named thing | 3.7, 3.12
12. **A fifth force status, unknown** (lacks). It reports that the checker ran out of resources. It is a fact about the checker, not about the question; the bound is counted in steps, not clock time. The Rust force result has only four values and no bound.
    ids: A-obl-003-024, B1-base-and-code-008, X-code-obl-061 | 12-18/19 | named thing | 3.7
13. **Meaning and derivation are kept apart** (lacks). A query's answer profile is its meaning; its derivation is its trace. a and [[a,b],b] mean the same and differ in trace. No silent rewriting. The difference becomes observable only once interactions consume, disclose or alter permissions.
    ids: A-obl-003-021 | 12-18/19 | formulation | 3.12
14. **Six equalities** (holds partly). Syntactic, extensional, mechanical (same under every authorized continuation), trace, resource, contextual. A compiler must establish the one the formulation requires. Mechanical and contextual are undecidable in general once unbounded continuations are admitted.
    ids: A-obl-003-022, L07-obl-language-003 | 12-18/19 | named thing | 3.12
15. **Where determinism is at stake** (lacks). The static core is deterministic by construction. The law and the selection are not unless made so: selection must be a total function with a fixed tie-break; chance is allowed only as an explicit seed in the record.
    ids: L07-obl-language-008 | 12-18/19 | formulation | 3.11
16. **What was removed as primitive** (holds partly). Charge, the four distinctions, fusion, neutrality, pairing, turn, crossing (only under factor preservation), graph, word, state, memory, force: derived. Seven "derived" rows were marked owed; later F items claim several.
    ids: mp-register-004, R1-register-007, R1-register-037, A-obl-003-009 | 12-18/19 | result | 3.3, 3.12
17. **Quantum constructs are owed** (lacks). The mission requires them as derived realizations. Measurement and superposition are not yet derivable from anything stated.
    ids: R1-register-009, R5-rival-060 | 12-18/19 | route that failed (open) | 3.12, 3.15
18. **The oracle reading** (lacks). other is sequential composition of two phase or bit oracles, with no ancilla or garbage. change needs a Toffoli-class step, so counting change counts the costly fault-tolerant gates.
    ids: R1-register-010 (change part: D5 and F9 text) | 12-18/19 | join | 3.3, 3.10
    Note: D2 calls it exact; D5 and F9 mark the cost reading as background, not source-checked.
19. **The charge table is the Pauli table** (lacks). is = X, isn't = Z, both = Y, neither = I, with 1 meaning anticommute; fusion is Pauli multiplication up to phase. Marked background, not source-checked. The turns are then the single-qubit Cliffords permuting X, Y, Z.
    ids: R4-history-042 | 12-18/19 | join | 3.3, 3.4
20. **The pairing is evaluation** (lacks). B between generated queries is alternating and non-degenerate: pairing u with the generator of probe x gives u(x). So (V,B) is a symplectic space over two elements. The pairing needs no constructor of its own.
    ids: L07-obl-language-011, REG-F8b (F8 text) | 12-18/19 | result | 3.3
21. **Count of queries** (lacks). With recursion, distinct queries number exactly 2^rank(D), and the rank is even and at least 2: 4, 16, 64, ... Finite rank does not follow from the axioms; it comes from finitely many items or is assumed.
    ids: A-obl-003-017 (count: F4 and F7 text) | 12-18/19 | result | 3.3, 3.9
22. **The literal grammar has two meanings** (holds partly). If input is just the argument bit, every tree means either the identity or 0. So all nonlinearity and all variety enter through the supplied probes.
    ids: A-obl-003-004 (D3 text) | 12-18/19 | counter-model | 3.3
23. **One change, eight functions** (holds partly). Two-input functions: XOR with constants gives 8, one shared product gives all 16. Each of the other 8 costs exactly 1, so AND, OR, NAND or implication could stand in for change.
    ids: A-obl-003-007 (D5 text) | 12-18/19 | result | 3.3
24. **"Force logic" names the whole judgment layer** (lacks). The layer "V. Force logic" holds F15 (preservation), F16 (force) and F17 (derivability).
    ids: R5-rival-019 | 12-18/19 | account of the whole | 3.7
25. **Complexity classes are outside the language** (lacks). The register calls them properties of problems, meta-level. Geometry is library-level, "specialized mathematical construction", not listed as derived.
    ids: R2-code-031, R1-register-008 | 12-18/19 | formulation | 3.10, 3.12
26. **The register carries no Lean and no tests** (lacks; bears on status). All 29 items have empty lean and tests lists, although the README says each item folder holds them.
    ids: X-code-obl-013, R1-register-020, R1-register-018 | 12-19 | route that failed | section 8

## Names that the section 5 tables of the thread lack
Formulation (X,S,T,A,C); A1 execution law; A2 selection mechanism; R1 controlled placement; constant availability (OF.1); derivability; force logic (the layer); preservation principle; canonical counterexample; unknown status; derivation and trace; no silent rewriting; the six equalities (mechanical, contextual, ...); witnessed positivity; memory is state (F23) and minimum memory (F24, withdrawn); frozen against re-encodable record; view (observation map); owed derivations.

## Not read
- The chunk file and the thread: read in full.
- Register text opened: D3 to D7, F1, F4, F5, F7, F8, F9, F12 to F18, F20 to F22, the README, the foundation preamble, the F23/F24 archive. Not opened: D1, D2, F2, F3, F6, F10, F11, F19, the status files, the force layer preamble.
- Code entries (SharedPort.lean, check.py) and obl-unified/Read.md: summaries only.
- Records: printed only for the ids used above and a few near them.
