## D6. What gets removed (author's item 5)

**Statement (author).** The following previously proposed primitives are not primitives.

| Previously proposed primitive | Disposition                           | Derivation status                               |
| ----------------------------- | ------------------------------------- | ----------------------------------------------- |
| Charge                        | Derived in the comparison model       | owed: not defined in workspace                  |
| Four distinctions             | Derived profiles with a chosen naming | owed: not defined in workspace                  |
| Fusion                        | Derived                               | owed: not defined in workspace                  |
| Neutrality                    | Derived                               | owed: not defined in workspace                  |
| Pairing                       | Derived                               | owed: not defined in workspace                  |
| Turn                          | Derived                               | owed: not defined in workspace                  |
| Crossing                      | Derived under factor preservation     | owed: not defined in workspace                  |
| Graph                         | Representation of comparison          | representation choice: must be canonical (O3.4) |
| Word                          | Construction or execution sequence    | = term / trace                                  |
| Formula                       | Expression                            | = query (D1)                                    |
| Derivation                    | Construction and justification        | = term + D4 judgement                           |
| Trace                       | Sequence of enacted interactions      | **new notion: interaction** (O6.1)              |
| State                         | Quotient under observable futures     | D4 table (Myhill–Nerode)                        |
| Memory                        | Retained distinctions                 | D4 table                                        |
| Force                         | Restricted preservation test          | D4 table                                        |
| Quantum operations            | Specialized realization               | owed: see O6.2                                  |
| Geometry                      | Specialized mathematical construction | library-level                                   |
| Complexity classes            | Properties of computational problems  | meta-level, not in language                     |
| Certificates                  | Verification machinery                | ≈ D4 counterexamples / checker output           |

**Amendment (author).** Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone. (So Trace/interaction, O6.1, cannot be derived from the core; it needs these two additional assumptions. See D7.)

**Reading.** The core stays: probes (supplied comparison), `other`, `change`, and the preservation judgement. Everything above is either a derived definition, a representation, or a meta-level notion.

**Open (raised by D6)**

- **O6.1 Interaction.** "Sequence of enacted interactions" is the first mention of _enacting_. It is where steps/successors (O4.3) enter. Is an interaction = applying a query to an argument and recording the outcome? If so, a Trace is a finite list of (probe/query, outcome) pairs and State is the quotient of such lists. This needs to be stated, since it is the only place time enters.
- **O6.2 Quantum operations as realization.** The mission requires quantum constructs that run against known results. "Specialized realization" means they must be _derived_: e.g. a query realized as a phase/bit oracle (D1, D2), `change` as a Toffoli (D5). Measurement and superposition are not yet derivable from anything stated; their realization must be written down.
- **O6.3 Owed derivations.** Seven items say "Derived" but their original definitions are not in this workspace. Each needs (a) its prior definition and (b) its derivation from the core, so the reduction can be checked.

**Determinism notes**

- Removing primitives only shrinks the surface that can vary. The risk moves into _chosen namings_ (Four distinctions) and _representations_ (Graph): both must be fixed canonically, or two implementations will name or encode the same thing differently.

***

