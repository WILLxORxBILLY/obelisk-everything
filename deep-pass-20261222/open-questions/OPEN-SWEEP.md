# Sweep of STATE's Open items against the collection (Dec 31)

Agent-written, 2026-12-31 (UTC). Billy: "Sweep Open items". Each Open item in `../STATE.md` was stated as a question and searched for in the whole collection (all top folders, the deep pass's extracted claims, and the Drive notes) by words, formulas and Lean names. This was done after the fair-law item turned out to be already answered (`FAIR-LAW.md`, audit N8). Three independent searches did the reading, and the main session checked every quote below in its file. This file goes to its own audit before it is reported.

## Summary
- **Answered in the deep pass, with a verdict** (Free with witnesses, or a result under named conditions): items 1 to 9, 12 and 16.
  - Most of them come down to one question: does anything force a law of enactment and a duty to act? That is answered Free by force over the register.
  - The register's D6 amendment: "Neither is a consequence of static comparison alone."
  - The Settlement: "Static comparison admits a model with a supplied menu and no occurrence."
  - The conversation record: "Whether an unresolved question obligates continuation | **Requires a foundational decision**" (`conversation/main.md` l.1025).
- **Already answered, or largely so, in the collection:** item 16 (the fair law, the charge-observer study); item 15 in its general form (the Settlement's progress test); item 12 (P1 is never derived anywhere, so it stays a premise).
- **Open in the collection as well as in the deep pass:**
  - item 13 (with 10): convergence to equal weight from every start, for the adding process;
  - item 14 (second part) with 18: a source for the Born-rule link that is not circular;
  - item 17: the identification of the two quarter-turn routes;
  - item 11: the overnight record's open boundaries, which need the Mac mini.

## Item by item
| # | STATE item | Status | Basis |
|---|---|---|---|
| 1 | Contracts as obligations | answered under declared duties; no duty is forced (Free) | `CONTRACTS.md`, audits N4 and N6 |
| 2 | The item reading with a bounded record | answered: Free | `ITEM-READING.md`, audit N7 |
| 3 | Symmetry along runs | answered under named conditions; the idea is the collection's Two-Matching Rigidity Theorem | `CURIE.md`, audit N3 |
| 4 | Forcing the dynamics from "no adopted laws" | attempt refuted; Free | `NOTHING-SUPPLIED.md`, audit N2 |
| 5 | Enlistment | whether anything acts is Free; admission conditional (the Palomar theorem) | `ENLISTMENT.md`, audit N1 |
| 6 | No adopted law | Free (D6, the Settlement) | `NO-ADOPTED-LAW.md` |
| 7 | A supplied tie-break | results given a supplied tie-break; .obl's order as that tie-break is a reading | `OBL-TIEBREAK.md` |
| 8 | The register's own traces | Free on the literal Blueprint reading | `SEQUENTIAL-TRACES.md` |
| 9 | D7's fixed tie-break | a recorded tension, not a question: any admitted selection carries a tie-break, while P2 is a premise | D7 l.39 |
| 10 | The round process as a law of readings | the same question as 13 | `reading_law_check.py` |
| 11 | The overnight record's open boundaries | open; needs the Mac mini's rollouts | `recovery-check/README.md` |
| 12 | Whether selection reads profiles only (P1) | answered: never derived in the collection, always a setup or an option, so a premise | see below |
| 13 | The start: convergence from every start | open in the collection; proved there for the turn version | see below |
| 14 | Joint readings, and the Born-rule tie above one qubit | partly: the full family's joint law is the collection's; the tie above rank 2 is not in the collection; consistency at rank 4 computed here | see below |
| 15 | How a formulation adds priorities and stops | partly answered in the collection in general form; the loop theorem for the adding round process is not there | see below |
| 16 | The process weights and the fair law | answered in the collection (charge-observer) | `FAIR-LAW.md`, audit N8 |
| 17 | The Beal route and the operator route to a quarter turn | open in the collection; the deep pass's non-conjugacy result is the sharpest statement | see below |
| 18 | The Born-rule routes rest on their own premises | answered as stated: every route names its key premise as supplied; a non-circular source is open | see below |

## The items that needed the search
**12. P1.**
- Never derived. Always a setup: "The only state available to a policy is the current graph." (`1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/selector/README.md` l.11), stated as that study's setup.
- History appears as a real alternative to a priority: "The pending set is extra state." (`admissible-operations/Interference.md` l.7).
- A note records the requirement of "purely Markovian dynamics and no global clock" (`3-studies/memory-and-records/context-1220/notes/H09.md` l.3).
- The Settlement's Authority file reads such a requirement as relative to the state: "The Markov requirement applies relative to a specified present state and admitted contact. A deliberately coarsened public view need not be a Markov state." (`obl-settlement-20261220/authority/Authority.md` l.41).
- This supports STATE's line that F22's state can hold any history, so "selection reads the present state" restricts nothing, and P1 (profiles only) is a premise.

**13 (with 10). Convergence to equal weight from every start.**
- **Open for the adding process.** No proof and no disproof in the collection. The deep pass's own line stands: "Still open: convergence from every start is checked, not proved."
- **Proved for the turn version.** The Redrawing Theorem: "Draw two independent charges from the current population, let one turn the other, and repeat using the new target law. For full initial support the system approaches the uniform law if finite." (`3-studies/gravity-and-charge/Obelisk-Charge-Persistence/README.md` l.5). Its map is \(w_{n+1}(x)=\sum_{q\in D}w_n(q)\,w_n(T_qx)\) (l.35), and its Lean theorem is `finiteLaw` (`FiniteLaw.lean` l.9), for an alternating, nondegenerate comparison.
- **The general orbit version is written only:** "The full-support transvection case has fresh Lean replay. The general orbit argument is a written extension." (`4-outside-problems/20261222-repo-obelisk-research-20261220/programs/U1.md` l.11).
- **Why it does not carry over directly.** The theorem's key step is that the sum of the largest k masses "decreases wea[kly]" (l.55). That fails for the adding process. At one qubit, shares 0.6, 0.3 and 0.1 go to 0.11, 0.22 and 0.67, so the largest share rises. The two processes also differ at one qubit, where the turn version settles and the adding version swings.
- The deep pass had extracted both results (claims E-studies-015-038, F-outside-017-030) but never brought them to this question.

**14. Joint readings, and the Born-rule tie above one qubit.**
- **The full family's joint law** is the charge-observer study's Complete Record Theorem (`FAIR-LAW.md`).
- **The tie is worked out only at rank 2 in the collection:** "Composition, available joint transformations and measurements remain open here" (`3-studies/memory-and-records/earlier/minimum-recovery/from-otherness/README.md` l.93).
- **Computed here** (not from the collection; script `born_own/rank4_tie.py` in the session's scratch). Assume the Born rule at rank 4 (two qubits, 15 charges).
  - The qubit tie as stated fails: a pooled statistic of 0 gives a direct rate of 1/4, not 1/2.
  - Requiring the pooled rate to be a straight-line function of the direct rate forces equal weight, 1/15 per charge. That is the process's equal weight on the full family.
  - This is the standard identity that the 15 nontrivial Pauli products, weighted equally, sum the two Bloch vectors' products to 4 × overlap − 1. Like the rank-2 agreement, it is consistency, not a removed premise, because the Born rule is assumed.

**15. How a formulation adds priorities and stops.**
- **The collection has the general progress test:** "For all schedules, the exact general progress test is well-foundedness of the reversed silent-step relation after including hidden control state and representing an idle termination by a silent self-loop. In a finite reachable live graph, this means there is no reachable cycle of silent steps." (`obl-settlement-20261220/foundations/FOUNDATIONS.md` l.17).
- **It also has:** the equivariant selector (Settlement l.111, "This is why ID order is never a hidden universal tie-break"); the ways out of a symmetric tie (`conversation/main.md` l.999 to 1004); relays that always stop and relays that never stop exactly on a cycle (`admissible-operations/Onset.md`); priority rules that no strict order satisfies (`admissible-operations/compulsory/RESULT.md`); and that performing each response once is "an extra assumption" (`admissible-operations/Branch.md` l.42).
- The deep pass's loop theorem, for the round process that adds new items, is not in the collection. It follows the shape of the Settlement's progress test.

**17. The Beal route and the operator route to a quarter turn.**
- **Open in the collection.** The newest notes keep them apart:
  - "compatible, but the bridge identifying their measures and carriers is not yet proven" (`drive:THE-OPERATIONAL-SPINE.md` l.50);
  - "a common proof method, not an equality of their carriers" (`drive:FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md` l.55).
- The deep pass's `BRIDGE.md` (different, non-conjugate operators, except with the trivial record) is the sharpest statement in the collection, and agrees with it.

**18 (and 14, second part). A non-circular source for the Born-rule link.**
- **Open, in the collection's own words:**
  - "In the pooled crossed-charge experiment the general implication is false" (`minimum-recovery/tie/README.md` l.3);
  - "Treating that law as a consequence of unmixed ties would be circular." (`minimum-recovery/falsification/README.md` l.35);
  - "Quadratic pooling is a substantial premise." (`3-studies/otherness/earlier/forcing/reconstruction/README.md` l.47).
- Every route names its key premise as supplied.

## What this leaves
Four items are open in the collection as well as in the deep pass:
- convergence from every start (adding process);
- a non-circular source for the Born-rule link;
- the identification of the two quarter-turn routes;
- the overnight boundaries, which need the Mac mini.

Of these, convergence is the most concrete mathematical question, and the collection has a proved template for the turn version (the Redrawing Theorem).
