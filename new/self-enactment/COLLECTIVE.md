# Let every distinction act

## A simultaneous response with no chosen first edge

Grant the strongest local reading for this test. Every positive unordered pair contributes its own global F18 turn to one parallel update. At one cut form the increment other(turn(s,x),x) for each such pair with s=a+b. Combine those increments on the original x by other. This uses no event evidence, visit accounting, selected source, serial order, actor priority, starting charge, calibrated constants or external excitation. **Simultaneous addition of increments and the application of a round are trial assumptions.** If the aggregate increment as a function of an enabled subset is additive on disjoint subsets and agrees with each singleton, the formula is unique by partition into singletons. The static register alone does not impose that superposition law.

Index the resident columns by the vertices of a binary cube, writing B for their current comparison matrix and eᵢ for coordinate columns. The actor of edge ij has coefficient s=eᵢ+eⱼ. On the old basis the complete response is

    G = I + Σ_edges s sᵀ B = I + (Δ+B)B,

where Δ contains the degree parities. Each edge contributes one to both diagonal positions and both off-diagonal positions of ssᵀ. This calculation uses the same old bank for all summands. It is a parallel expression, not a composition of linear maps.

For the d-dimensional cube there are d length-two returns and either zero or two two-step paths between different vertices. Thus B²=(d mod 2)I. Substitution yields G=B for odd d and G=I for even d. For the original eight positions d=3. Here **the net response is the comparison matrix itself**. Each grade goes to the sum of its three neighbours. BᵀBB=B, so all contacts survive, and G²=I. Starting with any such bank X, both X and XB have twelve positive edges. Apply the same rule again and X returns. Index the two banks by the parity of an integer. Every round has all twelve contributions, all eight columns change and every round has a predecessor. There is no first round. This is a counterexample to deriving firstness even after imposing this stronger law of activity. It is a compatible family of finite windows, not an infinite word of F20.

[All.obl](data/All.obl) uses all twelve turn increments per output. [RoundTrip.obl](data/RoundTrip.obl) checks nonidentity and restoration. The original 64 contact judgements and 768 response bits drive the calculation in [collective.py](collective.py). No hypothetical occurrence column from Issue is used. The local versions matter.

* Restrict each edge's exchange to its two endpoints and add those increments. The resulting coefficients are I+Δ+B, again B on this cube. [Touch.obl](data/Touch.obl)
* Instead, use each neighbouring resident itself as the actor against the target. The result is I+B. This squares to zero and its eight outputs have no positive mutual comparisons. [Actors.obl](data/Actors.obl) This kills internal distinctions even though the individual turns were reversible. It changes the proposed composition rule.

## A rigidity result without assuming addition of increments

Take n=2^d labelled positions with the translation symmetries of the binary cube. Consider ANY deterministic response assigning one new grade per old position inside the span of an independent bank, using coefficients determined from the comparison table and respecting relabelling. The rule may be nonlinear in the input table. No surviving labels, selector, signed lift, extra directions, history or hidden context are available to the coefficient choice. The input table is invariant under translations. The output must respect that symmetry.

Let Tᵤ denote translation by the bit string u on the index set. If column zero has coefficients cᵤ, translation equivariance forces column v to be its translate by v. Thus the entire coefficient operator is M=Σ cᵤ Tᵤ. Translations commute and are symmetric involutions, and every mixed term in the square occurs twice. Consequently

    M² = (Σ cᵤ) I,                 Mᵀ B M = (Σ cᵤ) B.

The second identity uses commutation with the translation-invariant B. This proof also works for any translation-invariant binary comparison bank on this group. In odd parity the table survives unchanged. The same memoryless coefficient rule therefore repeats, and every grade is restored after two applications. In even parity the current output bank is internally silent. No claim of a second application on the same table is needed in that case. Neither case forces a new positive comparison geometry or an earliest hit. The argument does not cover arbitrary creation of positions, an independent operator on the ambient grades, or time-dependent external data.

At the eight-port cube, coordinate permutations further force cᵤ to depend only on distance from zero. The four distances give 16 possible masks. [Exact tables](data/shells.json) verify eight preserving and eight internally silent. If separation or internal positive comparison must persist, only the preserving side survives, including identity. Even excluding identity by fiat leaves two-sided alternating histories.

## Relation to prior work

The earlier [self-trigger study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e6e76344e8571d0040ebc1e24617973f3619bcb5/3-studies/memory-and-records/continuation-readout/self-trigger/README.md) updates a relation by squaring the operator on an even-degree domain. The present test updates resident grades by edge distinctions using the native F18 action. The algebra of the translation proof is elementary binary group algebra. The application to these specific primitive operations is the point of the calculation.
