# When retention forces an operation across Γ

[Explore the four states](Experiment.html) · [Lean proofs](proof/Probe.lean) · [Dependency report](proof/check.log) · [Checks](Evidence.md) · [Prior synthesis](../concordance-01a290db/Map.md)

**If a sign must remain usable through the next unreported placement on the same two leads, it must change what the next square does.** With reciprocal gluing the original wiring task forces the braid relation. If the receiving side must recover the sign without the old companion bit, the possible gluings are precisely the two official dualities. Preserving the blank selects the exchange. This holds even if the gluing initially allows many outputs per input.

The assertion is about the [exterior two-bit port reading](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) of a supplied encounter. [Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) alone allows an idle site. The results below derive the connection law from an explicit use of a single boundary record. They do not derive the existence of the encounter.

## 1. What makes the question nontrivial

An agreement may be stored indefinitely in an isolated record. The interesting case is when another expression must still be able to use it after an interaction with no separate archive of the interaction. In the [previous detour](../concordance-01a290db/Join.md), the same visible 211 requires different next moves. This fixes the need for the distinction independently of how we try to transport it.

Take the existing two-bit record (p,s). The first bit is the mark and the second the sign. Addition of bits means XOR. The [square law](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean#L51) with any nonzero charge and the marked seam give

    S(p,s) = (p,s+p)              M(p,s) = (p+1,s).

The seam difference is the official markBit. Use chronological order in words. One square and one mark can be joined in either order. Both pieces are their own reverses. Thus these are the two readings of the same path from opposite ends.

    W₀ = S M        W₁ = M S
    Wᵦ(p,s) = (p+1,s+p+b).

Their difference is the sign translation Z(p,s) = (p,s+1), already realized by M S M S. For example W₀ and W₁ from 10 produce 01 and 00. They write the sign while holding the resulting mark fixed. The sign can also be the one previously carried from the nested word. Only its present value is used.

**Failure in the old language.** S and M both commute with Z. Every word formed from them preserves the difference as Z. No such word sends it into the mark. Two alternatives can remain perfectly distinct forever while the displacement of every subsequent square is identical. [ClosureMemory](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean#L62) distinguishes eight word actions under its own full closure tests. Those tests answer a different question. This is a live counterexample to the unconditional claim even with ongoing nonidentity dynamics.

## 2. One unknown placement changes the result

Let G be any total relation from four records to four records. No linearity, functionality, determinism, invertibility or special behavior on the blank is needed yet. It represents the possible wiring between the old record and the two leads of the receiving encounter. G cannot consult the future choice b. Both b values must be accommodated at every possible output of G. We observe only the final pair after G followed by Wᵦ. There is no parallel sign store. No probability model or global time is used.

For a given pair (u,v) at the receiver, the possible endpoints are exactly

    {(1+u,0), (1+u,1)}.

**The unknown placement removes the entire second coordinate from the guaranteed reading.** This is the decisive calculation. A change of orientation masks the second bit even if it has been stored perfectly.

Write D(u,v) for the displacement of the second coordinate under S. By the guarded square law it is u. For W₁ the mark has already changed at the square, so its actual displacement is u+1. For either fixed placement, differences of displacement are differences of u.

There are two natural recovery requirements.

* **The receiver knows p.** It must distinguish (p,0) from (p,1) after every possible placement and realization of G. This holds exactly if all outputs satisfy u = s + f(p) for some Boolean function f.
* **The receiver has no other record.** It must distinguish s = 0 from s = 1 even as p varies. This holds exactly if all outputs satisfy u = s + k for one fixed bit k.

To prove both, take images of the two sign classes under projection to u. The two endpoint sets overlap if and only if these images overlap. Totality makes both images nonempty. Disjoint nonempty subsets of a binary set must be opposite singletons. Apply the argument separately at each p for the first requirement and jointly for the second. The decoder is s = 1 + first(output) + f(p), or the same expression with k. This proves necessity and sufficiency by the [Obelisk recovery criterion](../../obelisk-v7/core/Obelisk/Recovery.lean). In the first case retaining p as side information means it is available to the decoder, not to a new bypass around G.

**Operational meaning.** Hold p, placement and charge fixed. Changing only s complements the actual square displacement. As an action on a receiving variable r, the square is r ↦ r + u, so the two alternatives induce identity and complement in opposite order. This assertion concerns the action. A separate assertion about the final value of a receiver has to control its incoming r. Sections 4 and 5 supply that stronger test.

## 3. Reciprocity derives a braid and the two dualities

Require only that G is symmetric as a relation, the same reciprocity condition used for the square and the slip. If G relates (p,s) to (u,v), we already know u = s+f(p). Reverse the very same relation. It gives p = v+f(u). Therefore

    G(p,s) = (u, p+f(u)),      u = s+f(p).

**A total relation has become a uniquely determined reversible operation once f is fixed.** This is also an attaining construction for every f. There are just four functions on one bit. Each G is the conjugate of the coordinate exchange by (p,s) ↦ (p,s+f(p)). Each is a transposition between one state of mark zero and one state of mark one. The square S exchanges the two states of mark one. Hence their transpositions share exactly one state. They generate the permutations of three states while fixing the fourth. In particular

    G S G = S G S              (G S)³ = identity.

The braid relation and period three were never stipulated. Conversely among involutive permutations distinct from S, this braid relation means their product has order three. On four points the two involutions must then be transpositions sharing a single point. This is exactly the four possibilities above. This is an equality of transformations on the current record. It does not assert that arbitrary spatial braid diagrams can be realized.

For the stronger requirement f is constant. The two possibilities are

    d₁(p,s) = (s,p)             d₂(p,s) = (1+s,1+p).

These are exactly [FourStates.d1 and d2](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L63). Neutrality G(00,00) selects d₁. On the earlier route task alone, neutrality still permits (p+s,s). That second map loses the absolute sign once p is unavailable. Retention, reciprocity and neutrality are all doing identifiable work.

| Total four-state relations | Receiver knows p | Receiver lacks p |
|---|---:|---:|
| Pass among 50,625 | 324 | 162 |
| Functional | 64 | 32 |
| Reciprocal | 4 | 2 |
| Reciprocal and neutral | 2 | 1 |

There are 15 nonempty output sets at each of four inputs. After fixing f each row can use either one of the two outputs with the required first bit, or both. This explains the counts 4 × 3⁴ and 2 × 3⁴. [Complete enumeration](native/necessity.log)

## 4. A connection to the original two fields

The [Γ contact proof](../gamma-logic-01a2913b/Report.md) starts with a nonzero repeated-port operator N and an interior J, where N² = 0 and J² is a negative scalar times identity. The directions P = im N and JP are exchanged projectively. A Boolean question q on those two directions has row (q(P),q(JP)). Substituting J in that question sends its row to (q(JP),q(P)). This is precisely the d₁ just forced. The proof uses [OneLaw.twice](../../obelisk-v7/core/ObeliskV6/Bridges/UnaryOther.lean#L28). A linked pair itself has no shared real zero. The two entries here refer to the two-point orbit of the realized contact.

Thus two different constructions reach an identical operation. In one, the contact defines it on questions. In the other, the sign must survive uncertain placement and the only neutral reciprocal solution is that same operation. Identifying a question row with the two exterior leads is the explicit common representation. An arbitrary site in the locked two-field predicates need not support this representation.

An immediate consequence is that d₁ followed by the square acts as

    (p,s) ↦ (s,p+s).

It fixes zero and cycles 10 → 01 → 11 → 10. This is the binary reduction of the order-three handoff (a,b) ↦ (−b,a−b). In the [signed extension](../whole-map-1220/Bridge.md), retaining a nontrivial central commutator and requiring this rotation to act on the eight-state quotient already forces equal square exponents i = j = i+j+1, hence the quaternion choice. The rotation is supplied here by retention and reciprocal composition. The central extension and its compatibility are separate premises.

## 4a. The stronger reduction from one repeated triple

The need to recover an absolute sign might look stronger than the original recurrence problem. There is another route to uniqueness requiring only the two occurrences of 211 and the geometry of the named ports.

    110 → 211 → 101 → 211 → 110.

Here the graph center is site 1. The two visits both have p = 1 and have respective seam values 0,1. The requested successors are 101 and 110. Insert one receiving encounter with unreported placement. Require its connection G to be a permutation of the four port labels preserving the surface over each and fixing the neutral fusion label 1. The same restriction follows from preserving the harmonic quadruple as a set and fixing label 1. This is an additional structural condition on G. No reciprocity hypothesis is needed in this proof.

* The chart sends 00,01,10,11 to 1,2,0,3. Thus 1 and 3 are over Z, 0 and 2 over X. Fixing 1 forces 3 to stay fixed. The only freedom is whether to exchange 0 and 2.
* In the identity case the two possible input rows 10 and 11 yield identical endpoint sets {00,01}. The original successors disagree. In the exchange case their output sets are {10,11} and {00,01}. A decoder needs no placement bit.
* Therefore G **must** exchange is and is not. On the actual projective port representatives it is [Distinctions.exchIs](../../obelisk-v7/core/Obelisk/Distinctions.lean#L63). This is the original harmonic reflection with the odd direction and its interior quarter-turn as anchors. It agrees with d₁ under the declared chart. [Single-turn theorem and chart proof](proof/Probe.lean#L312) · [Obelisk collisions](native/ports.log)

The chart statement is checkable without a metric. Of the three pairings of the four directions only the partition into {0,2} and {1,3} is harmonic. Substitution in [Harmonic](../../obelisk-v7/core/Obelisk/Distinctions.lean#L115) gives zero for that partition and nonzero for the other two. Over the rationals the eight harmonic permutations preserve that partition, possibly interchanging its parts. Fixing 1 prohibits interchange. A projective automorphism of the four directions satisfies this test since the two bracket products scale by a common nonzero factor. The [actual boundary identification](../../obelisk-v7/core/Obelisk/Distinctions.lean#L212) of coincident ports with Γ₀ retains its depth, radius and sign hypotheses.

**Where a purely projective explanation fails.** On the same four labels S exchanges 0 and 3, so it changes the harmonic polynomial from zero to −3 on the chosen representatives. This is an exact obstruction to treating the square itself as a projective permutation of these four directions. The derived connection acts on the ports. The square is a relation on the two-lead record. Their composition uses the explicit chart at the interface.

## 4b. Where a sign can already be found

The [parallel order study](../gamma-order-01a2913b/Report.md) starts from 001 and compares the two possible orders of its neighboring double crossings. Both end at 023. The left double contact itself sees 00 in one case and 02 in the other. Write s for its local equality answer. The endpoint alone has lost s. I regenerated the two sequences with Bq, supplied their local answer to the two-lead record with an arbitrary mark, and passed them through the unreported placement. Straight transport fails. Exchange recovers the original contact order. [Inputs and procedure](native/ports.py) · [Recovered order](native/orderExchange.receipt.json)

This distinguishes an available source for the bit from a rule obliging the first contact to write it. The proof never consults the earlier history to reconstruct a sign once it has actually been lost.

## 5. A receiver that actually changes

The reverse crossing gives a direct operational test of the causal claim. Use an existing odd copied label y as actor. Pair it with the FourStates label for (p,s). Apply Bq, then S on the transformed record, then Bq inverse on the original two roles. For odd y, 2y = 2 modulo four, so the first crossing sends the partner z to 2−z. In the official chart this is d₁. Either odd label works. The actor moves through the crossing and returns exactly. With the chart at the boundary held fixed the result is

    (y, (p,s)) ↦ (y, (p+s,s)).

This supplies a concrete controlled operation with independently variable p and s. Changing only s changes what happens to p. The actor and s are both restored. There is no test of s by a separate classical selector. Every input uses the same word. The given square, addressable pair, identification of the record with a chart label and a supplied composition of contacts are required. The actor is an existing occurrence of the copy. Its temporary position changes. A protocol requiring each physical address to remain occupied by its original label during the operation is stronger.

For an even actor the same calculation gives d₂ at the first crossing and returns (p+s+1,s). With the marked seam included in unknown order, the odd-actor output instead reads (p+s+b,1+s). The first output alone is masked, while the second gives the old sign exactly. Thus controlling the action and successfully reading a particular final output remain experimentally distinguishable. [All inputs](native/borrow.log) · [Verified formulas](proof/Probe.lean)

**Direct test on the previous wiring.** I loaded all 48 changes from the original twelve [copy routes](../concordance-01a290db/native/paths.json). The companion p indicates whether the even label is at the graph center. The original graph and current triple remain visible. The target is the same next triple and original-charge receipt flag. I inserted the unreported W encounter between the old record and that target. This is the changed regime. Both values of b were allowed at every row. The receiver has no phase counter.

* Straight wiring fails on this 96-row test. Supplying b repairs it at a minimum of one bit.
* Exchanging the two leads succeeds with no additional probes. The actual square's response at fixed placement separates the required actions. Its incoming mark is already sufficient.
* In the returned implementation, using the changed receiver mark with the original graph and triple succeeds in the clean square experiment. Under unreported placement the changed mark alone requires one more bit. The other returned lead succeeds directly.

The original 48 rows contain conflicting targets at both 00 versus 01 and 10 versus 11. These are all the conflicts needed to establish the relative requirement in section 2. There is no assumption that the wiring task on its own demands absolute sign recovery.

## 6. A closed test with no calibrated input

There is an independent way to state the weak condition with no open input prepared or observed. Write Zᵃ for translation of the sign by a. Normalize Wᵦ by removing W₀, so only Zᵇ remains. For successive placements a,b take the closed path

    Zᵃ   G   Zᵇ   S   reverse(G).

Ask only whether any initial state can close. For actual words Wₐ G Wᵦ append W₀⁻¹ S reverse(G) W₀⁻¹ and use cyclicity of existential closure. The answer is precisely a = 0 for every b if and only if the relative retention test passes.

Indeed, a = 1 requires outputs of G at the same p and opposite s to have equal first coordinates, since Zᵇ and S preserve that coordinate. Whenever such a collision exists, one choice of b aligns the second coordinates too. When a = 0 choose an output with first coordinate b. Such an output exists by totality and separation. Then S cancels Zᵇ there. [Lean closed_failure and closed_read](proof/Probe.lean)

For a reversible connection, the old eight square-and-mark contexts alone cannot distinguish (a,b) from (1+a,1+b) by closure. The two words are conjugate by Z and every old context commutes with Z. One return through the connection suffices by the display above. Placing S after the reverse instead recovers b. Two binary tests recover both placements without knowing G. The lower bound is four possible pairs. [Blind first-order test](native/blindFirst.receipt.json) · [Both orders](native/blindPair.receipt.json)

The same separation has a group formulation. The eight old actions are precisely the permutations commuting with the two-pair swap Z. There are 2 × 2 × 2 such permutations. Every other permutation moves the Z pairing to a transverse pairing. Equivalently it is an old word, one exchange d₁ and another old word. The double coset contains 16 elements since the two pairing stabilizers have intersection of order four. Thus the minimum number of additional exchanges for reversible relative retention is one. The old eight plus any one of the sixteen generate all 24 permutations. [Enumeration](native/verify.py)

## 7. What cannot be removed

**Continuation.** If the next order is reported, the straight connection suffices. If an independent archive is allowed, retain s there and ignore it in the interaction. If the second charge is zero or there is only one possible placement, the masking argument disappears. Totality rules out vacuous refusal. Reciprocity is needed for the tight classification, while action dependence already follows without it.

**Duration.** Reuse the neutral exchange at each encounter. With hidden b the update is (p,s) ↦ (1+s,p+s+b). The latest incoming sign is always readable. Two consecutive unknown orders give all four possible endpoints from every start, so the original sign then becomes unrecoverable. Indeed no fixed reversible G protects the original sign for two such encounters. To pass the first it must take the sign pairing to a transverse pairing. The two possible outputs of that first encounter share the mark and differ in sign. The next G separates their marks, then the next hidden order fills both endpoint pairs. A straight second connection instead keeps the older sign at the cost of the newer one. [Controls](native/necessity.log)

**Existence.** The strongest unconditional conclusion is a separation. Retention in the old square-and-mark language leaves a central sign that cannot affect that square. Continued recovery through a genuinely unreported placement on the same two leads forces the sign to act. The proof specifies when the distinction changes a receiving variable. It leaves open why a particular boundary must offer this shared use in the first place. A primitive axiom supplying neither encounters nor observation cannot distinguish the inactive model.
