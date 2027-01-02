## F5. The four distinctions

For a positively related pair (`D(a,b)=1`), let `A = D(a,-)`, `B = D(b,-)`. On probes (a, b):

| Expression                                                                                                                        | a | b | Name under the chosen frame |
| --------------------------------------------------------------------------------------------------------------------------------- | - | - | --------------------------- |
| `A`                                                                                                                               | 0 | 1 | is                          |
| `B`                                                                                                                               | 1 | 0 | isn't                       |
| `[A,B]`                                                                                                                           | 1 | 1 | both                        |
| `[A,A]`                                                                                                                           | 0 | 0 | neither                     |
| Two items yield four distinguishable queries. The names require identifying the frame; the profiles follow from the construction. |   |   |                             |

**Verified (session cell 13, 1809 random D with a positive pair, |U| ≤ 7):** the four profiles always occur, i.e. restricted to  the queries span all of `{0,1}²`. Discharges the D6 row "Four distinctions" (O6.3).

**Notes**

- _Local constant._ On the frame , `[A,B]` is the constant 1. This resolves OF.1 **locally**: every positive pair supplies a constant within its frame. Globally `[A,B]` was constant on all of U in 453 of 1809 valid trials (25%), so a global constant remains an assumption.
- _Frame orientation._ Swapping a and b swaps _is_ and _isn't_; _both_ and _neither_ are invariant. Naming therefore needs an ordered frame. Determinism requires a canonical choice of (a, b) wherever names are output.
- _Consistency with F4:_ `[A,B]` yields 1 on both anchors (even count), as the lifted self-silence result requires.
- The names match Belnap–Dunn four-valued logic (true / false / both / neither) — background knowledge, not checked against sources.

