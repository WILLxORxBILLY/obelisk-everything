# What the port operation determines

**Claim under audit.** In every model of the Obelisk port axiom with three distinct ports, must every comparison defined entirely from exchange actions coincide with unique agreement?

**Verdict — refuted.** Two different rules survive even strong tests of symmetry, nontriviality and direct agreement. The operation determines exactly which agreements are indivisible and which come in returning pairs. Calling just the first kind positive remains a choice.

[Main statement](Signal.lean#L74) · [Interactive figure](index.html) · [8,640 × 6,144 still](agreement.png) · [Three plots in GLB](agreements.glb) · [Lean checks](verified.log)

## The Agreement Theorem

Let P carry the guarded [port operation](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean). Assume its one sentence and three distinct ports. Write S(a,b) for the exchange fixing a,b. The law gives the facts that these maps are involutions and, when a differs from b, have exactly the named anchors as fixed points. Participants here are the distinct-anchor maps as functions. Reversing anchor order gives the same function.

Take two different exchanges F,G. Use three descriptions.

1. They agree at exactly one input.
2. Among the nonempty agreement sets of distinct exchanges, theirs has no strictly smaller member.
3. They agree somewhere and no third exchange commutes with both.

**These three statements are equivalent.** In the third description a third exchange must be distinct from each input exchange. Commutation means that applying the two maps in either order gives the same result at every port. Quantification is over the exchanges in the given operation.

Write E(F,G) for the set of inputs with equal responses. If F(p) = G(p) = q then F(q) = G(q) = p. A moved agreement returns. If the common response is p itself, the contact law forces p to be the entire agreement set of a distinct pair. For every port p choose different q,r away from p. The agreement set of S(p,q) and S(p,r) is exactly {p}. Consequently every nonempty agreement set contains a realizable singleton. This proves the inclusion characterization without presupposing a size bound. [Proof](Choices.lean#L141)

The order characterization follows from the next theorem. If p and q are exchanged by both F and G, then S(p,q) commutes with both. Conversely any such third exchange supplies two exchanged ports. Thus the absence of a third exchange rules out precisely the returning agreements. [Proof](Probe.lean#L66)

No step assumes that an arbitrary comparison depends on fixed points. The fixed-point lemma is a consequence of the port sentence. No conclusion about restoration enters either direction. No proof that a general pair has at most two agreements is needed or claimed.

## The Commutation Theorem

For distinct c,d the following equation is the key [Lean equivalence](Probe.lean#L29).

$$
 F(c)=d
 \quad\Longleftrightarrow\quad
 F\ne S(c,d)\quad\text{and}\quad F S(c,d)=S(c,d) F.
$$

If F commutes with S(c,d), it maps the latter's two fixed ports back into that pair. Involutivity excludes a collapse. Fixing both would make F the same exchange, leaving only their interchange. Conversely if F sends c to d it sends d to c. The guarded transport law carries S(c,d) to S(d,c), which is the same map. The distinctness test is essential.

This gives a precise way to **read the whole operation from a Boolean table**. Retain the labels of the two anchors indexing each row and column. Mark a cell when the exchanges are distinct and commute. For a fixed row F and a port c, inspect only columns {c,d}. A mark gives F(c) = d. If there is no mark then F(c) = c. The coincident-anchor operation is the normalized identity by convention. The unobserved raw diagonal is outside the claim. [Decoder](Order.lean#L34)

The previous [Missing Fourth Port Theorem](prior/Loss.lean#L30) showed that the whole unique-agreement matrix on these same labels leaves every fourth port possible outside the triple. For a proposed fourth port d, one commutation entry settles whether the answer is d. That answers a single yes/no question. Finding the unknown answer can involve infinitely many columns. The decoder is extensional, with no claim of a finite search for an empty row.

## The Two Readings Theorem

Two comparisons are available on the same operation. Both reject self-comparison.

| Question about F,G | No agreement | Unique agreement | Returning agreement |
|---|---|---|---|
| Do they agree somewhere? | No | Yes | Yes |
| Is their agreement indivisible? | No | Yes | No |
| Is there a distinct exchange commuting with both? | No | No | Yes |

All three columns occur in **every** model having a triple. [Proof](Signal.lean#L26)

The first two rules pass each of the following deliberately stronger adversarial checks. They are symmetric. They each accept some distinct pair and reject some distinct pair. They are invariant under simultaneous transport of the two functions by any bijection, whenever the transported functions are available. They never accept in the absence of an agreeing input. They accept every pair S(p,q), S(p,r) for distinct p,q,r. Both rules use only equality of actual outputs and equality of functions. Their difference persists without any external labeling or observer. [Relabeling proof](Choices.lean#L14) · [Separation](Choices.lean#L89)

If a rule must respect the contact and shared-anchor checks above, it necessarily accepts every unique agreement and rejects every absence of agreement. Only its behavior on returning agreements remains unsettled. Those checks are optional stress tests, independent of the port axiom. The result does not presume that all returning agreements must get the same label. [Exact scope](Choices.lean#L118)

## The One Bit Theorem

Two different experiments illustrate the exact information cost. Each proof uses Obelisk.recovery_iff_constant_on_fibres directly.

* **Unknown distinct pair of exchanges, fixed operation.** Retain just the bit for agreement somewhere. The target is unique agreement. The single and paired cases collide. Every adequate supplementary record separates them within the positive fibre. The single bit for a common commuting third exchange attains that lower bound. This second bit alone fails on the absent and single cases. [Proof](Signal.lean#L41)
* **Unknown operation, fixed labels.** Retain the entire unique-agreement matrix. For fixed distinct a,b,c and a candidate d outside the triple, the target is whether S(a,b)c = d. The previous relabeling construction gives opposite answers with the same matrix. Every adequate tag must distinguish a change to the corresponding commutation entry. That entry itself is a one-bit repair. [Proof](Order.lean#L57)

These are static results with the indicated records. They add no assumption to the comparison theorem.

## The Rational Witness Theorem

The [model](prior/Concrete.lean#L69) is the rational projective line. With F(x) = 1/x the following pairs are [checked in Lean](Examples.lean#L33), including the points where a denominator vanishes.

| G(x) | Agreement inputs | Explanation |
|---|---|---|
| −x | Empty | Finite nonzero agreement would require x² = −1. |
| 2 − x | 1 | The equation reduces to (x − 1)² = 0. |
| 4/x | 0 and ∞ | The two exchanges swap 0 and ∞. The common commuting third exchange is T(x) = −x. |

In the viewer the angular coordinates are twice the arctangents of the input and output. Infinity is the seam. The curves interpolate the rational samples using real parameters. Purple spheres mark actual agreements. Apparent crossings in a 2D projection can be separated by rotation. In the GLB scene, the cases run from left to right in the same order as the table. The geometry is a plot and plays no role in the proof.

## Proof audit and replay

This is a self-review. [Exact file revisions](revision.txt) · [Prior replay](prior/verified.log) · [New dependency lists](verified.log) · [Counts](receipt.log).

| Obligation | Result | Dependency |
|---|---|---|
| Earlier uniqueness among overlap-only rules with a restoration condition | Passed within its stated scope | [Prior selection proof](prior/Selection.lean#L78) |
| Universal necessity for arbitrary operation-derived comparisons | Failed | Both rules above pass on the same rational line and differ for 1/x and 4/x |
| Commutation test and characterization of agreement | Passed | Port involution, fixed anchors, transport, contact and the witnessed triple |
| Every type of agreement occurs | Passed | Guarded fourth port, gap and the prior infinitude proof |
| Full reconstruction from labeled order comparisons | Passed | Switch equivalence and the normalized diagonal |
| Reconstruction after discarding the grouping of exchanges by ports | Not addressed | The decoder uses the columns through c |
| Numerical pictures prove a universal statement | Out of scope | All mathematical claims above have symbolic Lean proofs |

The replay of all eleven prior study files matched the saved dependency log, including the earlier negative controls. Three imports were renamed in the copied dependencies so the new study could have its own Probe module. The source proofs were unchanged. The external cache is read-only. All 33 new declarations passed Lean 4.36.0 one at a time by module, with one job, warnings as errors and only propext, Classical.choice and Quot.sound permitted. No Lake invocation.

* In this study, `sh verify.sh full` repeats the original fixture and proof replays from the sibling studies followed by the new verification.
* From the package, `sh rerun.sh` uses the copied dependencies and the same v7 cache. Adjust only the cache path in env.sh and prior/env.sh for another installation. The proof checks use the Lean toolchain. The diagram tests use Node and the GLB generator uses Python 3.
* [Diagram tests](diagram.log) cover both projections and every displayed choice of input, test pair and candidate, with additional rotations. [GLB checks](models.log) cover geometry indices, buffer lengths and the marked intersections. No generated image or external literature claim serves as evidence for a theorem.

**Next question.** If the vertices are exchanges alone and the only relation says whether distinct exchanges commute, must every isomorphism of that graph preserve unique agreement? This removes the grouping of columns by a common anchor. The present reconstruction uses exactly that grouping.
