# 27 · A fixed deadline for an arbitrary stationary hidden qubit

**Yes. A uniform circuit uses at most 42 raw contacts, with no retries or postselection.** It preserves coherence within each parity on the named data ports. The four unknown conditional updates can be unrelated qubit unitaries. The answer assumes the same closed stationary performer and the discrete paired tools defined in [the theorem](Theorem.md). It does not follow from a native XOR table by itself.

[Full proof](Theorem.md) · [Physical assumptions and drift](Closure.md) · [Lean](Deadline.lean) · [Exact pulse check](factory.py) · [Sources](Sources.md) · [Handoff](Handoff.md) · [Replay](Replay.md)

![The separated match](pulses.svg)

The opening reports in the figure are 010. The first two live blocks disagree. The third must agree with one of them. Keep x,z and issue yY again twice, without ever learning the occupied bit y. Capital letters complement both queried occupations with a known inverse afterwards.

The key identity is $P[Q,P]P=\det(P)[Q,P]$. The two histories P and Q of the chosen block have equal determinants even with the intervening yY update attached. The new order therefore removes exactly the two-minus component. Three such exclusions let the [previous sign controller](../26/Construction.md) force a physically surviving positive block. It yields the exact parity projectors on arbitrary reference-entangled data.

| Question | Resolution |
|---|---|
| Does any finite deadline exist? | Yes. The three packets cost 6, 8 or 14 each. Maximum 42, mean 25.5. |
| Is 42 optimal? | Unknown. The previous nine-contact exclusion places the optimum between 10 and 42 inclusive. |
| What happened to the split obstruction? | It still holds for the two original live histories. A third live variable and replay of the intervening block change the hypotheses. |
| Is a hidden qubit the same as an arbitrary hidden device? | No. One explicit reversible qutrit causes this compiler to select the wrong sign with probability 29/32. |
| Is the operation robust? | With ideal free operations and one optional fair sign randomization, half diamond error is at most $249\epsilon^2$ for the stated coherent drift. An example forces at least $16\epsilon^2/625$. |
| Is the physical source authenticated? | No. Named-port recovery cannot observe a swap out and back inside an inaccessible interval. |

**Explore locally** with [the self-contained atlas](atlas.html), [five plates](Plates.pdf) or [the portable release](release/Obelisk-Correspondences-27.zip). The second panel compares the repaired word to a reversed replay and the earlier crossed failure. All figures show model predictions.

From [ff9e85d1](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ff9e85d17d46f61e53fd05c6384d541d89fcc422/new/correspondences/26). [Published proof checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/9639128b755247704740d903c4b766d9932f336b/new/correspondences/27).
