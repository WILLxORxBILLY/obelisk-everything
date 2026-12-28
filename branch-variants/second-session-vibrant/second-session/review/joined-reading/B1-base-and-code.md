# The Obelisk algorithm: formal base and code (builder B1)

Nobody ran any program or proof here. "Proved" means a source says so.

## Statement

In the register and the programs, "the Obelisk algorithm" is one exact check on a finite list of cases, plus the repair that follows a failed check. You state the cases, what is kept (the record), and what must be answerable (the target). The check groups cases by record. If two cases share a record and differ on the target, it returns that pair (a collision). Otherwise it returns a decoder [B1-base-and-code-003][B1-base-and-code-007][B1-base-and-code-017][B1-base-and-code-033].

## Parts

1. Language. Three constructors (input; other = XOR, free; change = AND, costs one) and one outside judgment, recover(record, query) [B1-base-and-code-001][B1-base-and-code-002][B1-base-and-code-005].
2. Formulation. Cases, questions, targets, permitted operations and cost are inputs. Every result is relative to them [B1-base-and-code-006][B1-base-and-code-027].
3. The check. Register D4, D7, F15. Theorem: Recovery.lean. Programs: Rust eval_covers, Swift Core "finite", Python "recovery" [B1-base-and-code-017][B1-base-and-code-020][B1-base-and-code-026][B1-base-and-code-030].
4. Force (F16). The same check for one record value: infeasible, forced false, forced true, undetermined. Rust eval_force [B1-base-and-code-008][B1-base-and-code-021].
5. Derivation (F17). If determined, a formula exists and is emitted. This needs the constant 1. Lean deriveFormula [B1-base-and-code-009][B1-base-and-code-010][B1-base-and-code-023].
6. Repair. On a collision: the fewest extra probes, or the fewest extra symbols. Swift and Python compute it [B1-base-and-code-026][B1-base-and-code-030][B1-base-and-code-035].
7. Repeat on futures (F20 to F22). A history is a question about its continuations. State is the smallest record that answers them. Rust and Swift refine a partition under supplied actions [B1-base-and-code-012][B1-base-and-code-024][B1-base-and-code-026].
8. Cost (F9, F11). Count distinct AND steps. Rust "build" searches for the count [B1-base-and-code-005][B1-base-and-code-025].
9. Method. The four questions (forced, supplied, minimum repair, next reduction) and the six steps are this loop said in words [B1-base-and-code-018][B1-base-and-code-019][B1-base-and-code-034][B1-base-and-code-036].

## Not in it

- What may happen (A1) and which step is taken next (A2). The author's amendment says so. The newest text says so. No program selects; actions are always supplied data [B1-base-and-code-004][B1-base-and-code-011][B1-base-and-code-037][B1-base-and-code-038].
- An efficient procedure. Deciding is one pass over listed cases. Formulas and cheapest costs are searches [B1-base-and-code-009][B1-base-and-code-039].
- Anything beyond the supplied finite cases, or about complexity classes [B1-base-and-code-029][B1-base-and-code-030][B1-base-and-code-032].
- A free constant 1 [B1-base-and-code-010].
- The memory items F23 and F24. They were rolled back [B1-base-and-code-014].

## Does not fit

- The name as an engine that "derives new maths" [B1-base-and-code-040]. The base decides, shows a pair, and sizes a repair. It does not invent.
- The 32-word dictionary as the language. The register removed dictionary items as not the author's. The repo calls it one implementation [B1-base-and-code-015][B1-base-and-code-016].
- "Undetermined" meaning "out of budget" in the dictionary. F16 calls that "unknown". Rust force has four results, not five [B1-base-and-code-008][B1-base-and-code-021][B1-base-and-code-022].
- Core's root is "binary x sign", not otherness [B1-base-and-code-028].
- Python still computes the rolled-back F24 number [B1-base-and-code-031][B1-base-and-code-014].
- "Every query enacts itself as a trace": open, and in conflict with the author's amendment [B1-base-and-code-013].
