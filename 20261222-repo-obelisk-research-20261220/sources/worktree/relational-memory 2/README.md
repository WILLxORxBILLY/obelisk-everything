# Can a relationship remember?

[Interactive 3D experiment](index.html) · [8,160 pixel figure](joint.png) · [Lean log](check.log)

## The Relational Memory Theorem

The existing sixteen-state [instrument](input/Twist.lean) has two coordinates P and H. Here we treat them as participants with separate access to their own final values. This partition is a modeling choice. There is no claim of a physical separation, or that bare otherness singles out the partition. Use 0, X, Z, Y with X+Z=Y, every value its own additive inverse, and B equal to one for distinct nonzero arguments. Each incoming question i gives the same update in either history.

    P′ = P + i
    H′ = H + B(P,i)i

Compare F = XZ and G = XYX. Only one history occurs per trial. Inputs have the same law in either case. No history identifier, clock, retained initial value, extra register, readout or second execution enters the update. The two sequences are external alternatives. These are the same sequences that [coincide at the fresh origin](Reuse.lean). Here we vary the preparation before the encounter. The history bit cannot be restored after an origin collision.

Take P independently uniform on Z,Y and H independently uniform on 0,X. These are the positive and negative sides of the same X comparison. The selection and independent draws are supplied. They contain no information about which history will occur.

| Initial (P,H) | XZ | XYX |
|---|---|---|
| Z,0 | X,Y | X,X |
| Z,X | X,Z | X,0 |
| Y,0 | 0,X | 0,Z |
| Y,X | 0,0 | 0,Y |

Each row weighs one quarter. The P outputs have identical distributions. So do the H outputs. The two columns of pairs have no entry in common. Thus under equal priors each participant alone has zero information about the history, and the pair has one bit. A person who also knows the precise initial state has a different information set. No physical time duration or thermodynamic cost follows.

[Lean](JointBit.lean) proves the split for every permitted input. The joint answer is

    B(Z,P_final) XOR B(X,H_final).

It is 0 for F and 1 for G. Its existence follows by evaluating the old update. It was never written as a history field. The two local answer bits agree or disagree with certainty and each is unbiased. The direct bit B(P_final,H_final) alone is 1 with probability 1/2 under F and 0 under G. That gives 75% optimal success at equal priors. The perfect test uses named references. Access to the joint coordinates is stronger than the old primitive answer stream.

## The Transfer Theorem

One further ordinary Z step places the joint answer in B(X,H′). Indeed H′ = H + B(P,Z)Z and B(X,Z)=1. This holds for every state, without any distributional assumption. H alone could not tell the histories apart before the step. After it, a comparison with X suffices. [Proof](JointBit.lean). This is a mathematical reading of H. The original instrument emits answers from P alone. This extra step exhibits a consequence of the existing record, and is unnecessary for its formation.

## The Shear Theorem

[Lean](Shear.lean) · F and G are permutations. Their relative action G⁻¹F sends (p,h) to (p,h+p). Thus the joint output laws coincide exactly when the starting law is invariant under this map. For independently prepared coordinates this says the H law is invariant under addition of each possible P. Any two different active P values generate all four translations. Hence, if two such values occur, the joint laws agree **exactly when H starts uniform on all four values**. With any other H law a joint difference is forced. It may be partial or locally visible.

No perfect recovery requirement is used in this derivation. Within the displayed supports any positive input weights yield disjoint output pairs. Equality of the H laws then forces both independent coins to be fair. Uniformity over the four H values instead wipes out all history information, even with the same reversible updates. Identical individual states in two deterministic runs also give identical values of every function of that pair. An extra edge variable would be an additional state.

## The Circulation Theorem

[Lean](Current.lean) allows correlated starts. Draw an arrow x → y with the mass of starts giving H=x under F and H=y under G. These arrows compare alternatives mathematically. A trial never needs to evaluate both. The sixteen starts correspond bijectively to the sixteen possible arrows, including loops. For arrow x → y the final P is x+y+Y in both histories. At a fixed endpoint pair, switching histories therefore reverses the arrow.

* No H information is equivalent to equal incoming and outgoing mass at every vertex. P always has equal laws.
* No joint information is equivalent to every arrow matching its reverse in mass.

Consequently a record visible only in the pair is exactly a balanced flow with a nonzero net current. Subtract opposite arrows. A surviving positive edge can be followed onward by balance. Finiteness gives a directed cycle. The example has Y → X → Z → 0 → Y. This is a comparison of alternatives, with no physical current or time direction postulated. The natural-number proofs encode finite populations and thus rational laws. The same permutation and balance arguments apply directly to real probabilities.

## The Four Preparations Theorem

[Exhaustive support check](verify.py) · [Output](check.log)

For independent inputs with the same preparation under either history, exactly four product laws give perfect joint identification with both local distributions identical. This result is a finite enumeration with a written weight argument. The displayed case also has a Lean weight proof.

| Support of P | Possible supports of H |
|---|---|
| X,Y | 0,Z or X,Y |
| Z,Y | 0,X or Z,Y |

The script checks all 15 × 15 nonempty products. It first tests for disjoint pairs and identical local supports. Exactly the four shown remain. For each, indexing inputs in the displayed order with H varying fastest, the matching of H outcomes in the two histories permutes positions by [3,2,0,1] in zero-based indexing. This single four-cycle forces all four input masses equal. Conversely equal masses pass. The check also verifies that for exactly two possible active P values with no neutral and at most two H values, equality of the H supports alone already forces disjoint joint supports. These restrictions matter.

## Scope and replay

The unconditional claim fails even inside this model. The necessity is conditional on the rule and preparation. Otherness by itself specifies no interaction, input law or partition. The new calculation supplies neither the origin of that rule nor the reason the system would adopt a particular preparation.

Run `./check.sh` with Python 3 and the pinned Lean toolchain. Three new modules use the previous Reuse proof and 18 copied dependencies. The independent check also tests the circulation equivalence for all 65,536 subsets of the 16 starts. The viewer runs offline. `node viewer.cjs` uses Playwright with optional PW_PATH and CHROMIUM. ART=1 regenerates the figures. [Viewer checks](reader.log).
