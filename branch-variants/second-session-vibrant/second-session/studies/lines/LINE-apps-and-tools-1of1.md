# LINE apps-and-tools, part 1 of 1

Card file B001. Paths are under `3-studies/apps-and-tools/`. I opened the main file of every study in section 2. Statuses are the studies' own.

## The results in order

1. **The sign law as one product rule.** X exchanges positions. Z exchanges marks at position one. Crossing them once flips the mark, which gives a central minus sign. Normal form: (x,z,p) = i^p X^x Z^z. Product: (x XOR a, z XOR b, (p+q+2 parity(z AND a)) mod 4). The crossing is AND. With XOR and constants it writes every finite Boolean function. Studies: Obelisk-Core-1.0.0, obelisk-core. Status: kernel-checked by its account (BinarySign.lean, finite words). [ST-B001-006, ST-B001-007, ST-B001-010]
2. **The test, with its repair count.** A decoder exists exactly when equal records never carry different answers. The largest number of answers inside one record class is the least extra label. Study: obelisk-local. Status: Lean in v6 Recovery.lean by its account; tools tested, not proved. [ST-B001-030]
3. **The test on two cells.** Inputs P = (1,5),(3,7) and Q = (1,7),(3,5), in eighths, give the same radial list 1,3 and the same sorted vertical list 5,7. No decoder from the two lists separates them. The bit "is (1,5) present" does. Study: obelisk-3d-01a288d0. Status: kernel-checked by its account, for any schedule. [ST-B001-001, ST-B001-003]
4. **The sign is read only through composition.** On one cell there are 8 real signed words. Reading both masks gives 4 states. Reading one sign bit and allowing both composition slots gives all 8. On m cells the full word needs 2m+1 sign readings, and 2m+2 for the complex lift. Study: Self-Replay-1.0.0. Status: finite check by a program, reported; Lean for the product law. [ST-B001-025, ST-B001-026]
5. **What a search must keep.** Take the minimal conflict sets, each the set of probes that separates one colliding pair. Keep the sets that the selection has not yet hit. Two partial selections behave alike under every addition exactly when these kept sets agree. Counts: 16 selections need 10 states; eight required probes, 256 selections, need all 256, and that case is easy to solve. Study: obelisk-self-study. Status: kernel-checked by its account (Continuations.lean); encoding and counts are separate. [ST-B001-035]
6. **The order of the search sets the size.** Twelve independent equivalences: all x first gives a peak of 708,588 live states and 2,657,200 expansions; grouped by component, 4 and 120 (`earlier/obelisk-self-study/README.md` : 43). The shipped decider at 12 pairs stores 12,289 keys in the default order and 4 with the three-cycle first (`obelisk-core/replay/decision-audit/README.md` : 20). n equalities: 3(2^n−1) states blocked against 3n interleaved [ST-B001-028]. Grouping probes by connected component never raises peak or expansions. Status: finite checks by programs, reported; the grouping rule is written.
7. **A barrier for every fixed order.** A built family with m(2m+1) probes needs at least 2^m live records at one cut, whatever the fixed order. Status: written counting argument; the separating test is in Lean (read_bit). Limit: a fixed order that keeps every suffix decision. [ST-B001-036, ST-B001-038]
8. **3-SAT is the exchange test.** The law is that each thing has exactly one other: s(x)=y exactly when x differs from y. The test T(a,b,c) holds when s(a)=b, s(b)=c or s(c)=a. In bits it is (a XOR b) OR (b XOR c) OR (c XOR a). Each clause of three literals becomes six tests. The formula is satisfiable exactly when the tests have a realization. The replay agrees on all 4,161 ordered formulas of at most two clauses over two variables. Study: Original-Complexity-Replay. Status: kernel-checked by its account (OneOther.lean, Lean 4.36.0); the class-level steps are written. [ST-B001-020, ST-B001-021, ST-B001-024]
9. **The force switch.** A formula compiles to a three-colour graph with a switch. A completion with the switch false exists for every formula. The switch is false in every completion exactly when the formula is unsatisfiable. Two exact solvers decide it. The tree fold can carry 3^w entries at a cut of binary rank w. Each solver has a built family with 2^m work. Studies: Curvature and Native-Force packages, obelisk-core. Status: kernel-checked by its account (ForceSwitch.lean, a byte-for-byte copy). [ST-B001-011, ST-B001-013, ST-B001-016]
10. **P against NP as one bit.** Weigh a satisfiable and an unsatisfiable formula evenly. After a list of tests the answer keeps 1 bit if the two records agree and 0 if they differ. E_n is the worst case over all such pairs for the first n fast tests. P=NP iff some E_n=0. P≠NP iff every E_n=1. On one archived pair, 64 solutions against 0, prefixes 0 to 11 leave one bit and prefix 12 none (`obelisk-core/replay/entropy-chain/README.md` : 31). Status: a written composition of two Lean results; neither side is chosen. [ST-B001-044, ST-B001-022, ST-B001-023]
11. **The curvature bit on group tables.** For a Latin table of order q (each symbol once in each row and column), the flat reading exists exactly when there is a transversal: q cells that use every row, column and symbol once. For group tables this is decided in polynomial time through Hall–Paige. Deleting fewer than q cells keeps a transversal, and q is sharp. Study: obelisk-core, curvature-boundary. Status: written proof, Lean fixtures, enumeration on 63 reduced Latin squares (13 recognized, 50 declined). [ST-B001-012, ST-B001-040, ST-B001-041, ST-B001-043]

## The formulations that lead

1. **The exact record of a search.** "Two selections have identical success behavior under every future addition if and only if these retained records agree." [ST-B001-035]. It joins the test (3.7) to memory (3.9).
2. **A large memory is not a long time.** "This illustrates why exponential state count for a universal memory alone implies no general time lower bound." (`earlier/obelisk-self-study/README.md` : 37). It keeps 3.9 apart from 3.10.
3. **One law to 3-SAT.** "This is six tests per clause, including duplicates." [ST-B001-020]. The Lean line is `sat F ↔ realization s (compile F)` (`obelisk-core/replay/original-complexity/OneOther.lean` : 118). It joins the start to the cost question.
4. **Force as satisfiability.** "If the resulting forced field is true, the false reference and switch have equal color in every completion, so the original formula is unsatisfiable." [ST-B001-011]. The force table of 3.7, on one switch, is the question of 3.10.
5. **One bit that no finite list removes.** "Thus $P=NP$ iff some $E_n=0$, and $P\ne NP$ iff every $E_n=1$." [ST-B001-044]. It joins the full bit of 3.4 and 3.8 to 3.10.
6. **The curvature bit is not local.** "Thus even all pairwise marginals and the candidate-table entropy together leave the curvature bit ambiguous across this family." [ST-B001-042].
7. **The sign needs composition.** "Reading the masks alone loses the phase under every composition because the mask law depends only on the masks." [ST-B001-026].
8. **AND from the crossing, with no price.** "The crossing sign yields AND." [ST-B001-007]. And: "This is an expressibility statement and leaves the cost of a formula to be proved separately." (`obelisk-core/replay/self-v1/README.md` : 19).

## Routes that failed

- **Counts as the record.** After ¬x or after x the counts agree: 1 selected, 2 open. Adding ¬y succeeds from one and fails from the other.
- **The greedy order.** On 128 new formulas the peak improved on 55, tied on 5 and worsened on 68 [ST-B001-037].
- **Width-three resolution as a decider.** Zero errors on 128 held-out formulas. It failed on a built pair, 8 solutions against 0; width four separated it [ST-B001-034].
- **The eleven-probe panel.** All eleven agree on the pair 64 against 0. A twelfth, parity, separates it. "A finite collision defeats a proposed set of questions. A new question can separate the same pair." (`earlier/obelisk-local/docs/self-study.md` : 44).
- **12,289 as hardness.** Corrected in the same folder: "The earlier 12,289 was a count of memoized residual states visited by one implementation through its search, with all depths included." (`obelisk-core/replay/critical-binomial/README.md` : 22). The fixed instance has one semantic class.
- **Either force solver as a fast reader.** Both have 2^m families; whichever ends first is still superpolynomial (`obelisk-core/replay/native-force/README.md` : 35).
- **Local summaries for curvature.** The cyclic and XOR tables of order 4 refute them. Whole-number feasibility fails too: 12 triples with a fractional cover, an integer solution and no binary cover (Lean fixture).
- **A stochastic rule for the visible step.** The only candidate has the column [-1, 2] [ST-B001-033].

## The open step

No study here derives that something occurs, or which thing acts. They fix this much:

- **Dynamics are supplied.** "The steps reveal a construction. They imply no dynamics." [ST-B001-002]. Limit: one display study.
- **The next probe is chosen from outside.** Every order is given, and ties go to a name: "Break ties by the original probe number." (`earlier/obelisk-self-study/plan.md` : 3). Limit: one prototype.
- **The choice has an exact price.** Order alone moves the peak from 708,588 to 4. No fixed order beats 2^m on the built family. Adaptive choice is open [ST-B001-038].
- **Memory is exact only when every action stays on offer.** "This assumes all actions remain available at every step." (`earlier/obelisk-local/docs/memory.md` : 23). And: "A single actual history may reveal less." (`earlier/obelisk-local/docs/core.md` : 41).
- **The repair has no source.** "These codes are computed using the answer itself. A real instrument needs its own supply of extra information." (`earlier/obelisk-local/docs/core.md` : 11).

## What stays open

- "The finite panel, the native search-order bound, and the automaton control leave this universal condition open." [ST-B001-029]
- "Choosing the true hypothesis is the general P versus NP question." [ST-B001-023]
- No runtime bound for the flat reading on arbitrary triple lists [ST-B001-043]; no verdict when applicable is false [ST-B001-014].

## Changes to the thread

1. **3.10, silent.** Add before "P against NP in this structure": *The record reduces 3-SAT to its own start twice. From the law that each thing has exactly one other, six exchange tests per clause have a realization exactly when the formula is satisfiable [ST-B001-020, ST-B001-024]. In force logic, one switch is forced false exactly when the formula is unsatisfiable [ST-B001-011]. Both kernel-checked by their accounts.*
2. **3.10 and gap 8, too weak.** Add the entropy form: *P=NP iff some E_n=0; P≠NP iff every E_n=1 [ST-B001-044].*
3. **3.9, silent.** Add: *For a search, the state is exactly the minimal conflicts not yet hit [ST-B001-035]. A large state count gives no time bound. Every fixed order meets 2^m on a built family [ST-B001-036].*
4. **3.14, "A plain fact", too weak.** Add: *The programs take the order of work as given and break ties by number. Order alone moves a peak from 708,588 to 4. A greedy rule lost on a planned test [ST-B001-037].*
5. **3.10, status by date, 13 December.** Add: *the 12,289 count was corrected in the same record to one implementation's count; each force solver has a 2^m family.*
6. **3.8, silent.** After "Sums of single readings never see the second" add the witness: *the cyclic and XOR tables of order 4 share every pairwise marginal and differ in the curvature bit [ST-B001-042]; on group tables the bit is decided in polynomial time [ST-B001-012].*
7. **3.3, silent.** Add: *masks alone lose the sign under every composition; 2m+1 sign readings recover the word [ST-B001-025, ST-B001-026].*
8. **Section 8.** `earlier/Obelisk-Core-Frozen-1.0.0-arm64.zip` is in the collection. Its stored checksum equals that of the 1.0.0 zip. Whether it is the repository `obelisk-core-frozen` is not shown.

## Joins to other families

- **Depends on:** one-law/Other.lean and Words.lean; minimum-recovery entropy and asymptotic; inevitability/Inevitable.lean; gravity-complexity/hardness.md; v6 Recovery.lean; v7 SetpointPairing; the Hall–Paige theorem, an outside result.
- **Holds the files behind** the 13 December exchange on a fast reader of the forced switch [thread ids K-003, L05-force-and-complexity-013]: both readers are exact and exponential on built families.
- **Meets** the Lean theorem `ClassP_eq_ClassNP_iff_panel_entropy_zero` in the language repository [thread id L05-force-and-complexity-041]. By its name it is step 10.
- **Meets** the fork study's rule of no outside name or tie-break [thread id T-fork-07]: the search programs here use one.
- **Meets** the portfolio's question of who chooses the next task [thread id T-port-06]: steps 5 to 7.
- **Meets** the quantum rule (3.15): (1+t)/2 and (1+t³)/2 both fit the stated properties and differ at t=1/2, so a calibration is needed.
