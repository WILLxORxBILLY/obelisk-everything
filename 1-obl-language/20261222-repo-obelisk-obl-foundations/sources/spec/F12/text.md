## F12. Formulation

A formulation specifies the problem being asked: `𝓕 = (X, S, T, 𝒜, C)`.

| Element                                      | Meaning                                  | Where it already lives                                                  |
| -------------------------------------------- | ---------------------------------------- | ----------------------------------------------------------------------- |
| X                                            | Admissible cases                         | the probe set U (F1); finiteness assumption (OF.2)                      |
| S                                            | Available queries                        | the readings / anchors `D(a,-)` (F3); constant 1 if supplied (OF.1)     |
| T                                            | Required outcomes                         | the `query` side of `recover` (D7)                                      |
| 𝒜                                           | Permitted constructions and interactions | `[·,·]`, `*` with R1; **home of A1 (execution law) and A2 (selection)** |
| C                                            | Resource accounting                      | changes = distinct `*` nodes (F9, F11)                                  |
| Changing any element can change the problem. |                                          |                                                                         |

**Consequence.** Assumptions are no longer global: constant availability, R1, finiteness, the execution law and selection are _components of a formulation_. A result holds relative to its 𝓕. `recover(record, T)` is decided over X: every t ∈ T factors through the record on X.

