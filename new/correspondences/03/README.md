# Correspondences 03 · Which comparisons must a Clifford layer acquire?

[Interactive atlas](atlas.html) · [Analysis of the two papers and CAN](Sources.md) · [Proofs](Acquisition.md) · [Hidden operands](Hidden.md) · [Obelisk bridge](Bridge.md) · [Experiment](Experiment.md) · [Replay](Replay.md)

**CAN can implement a certified Obelisk measurement layer under a declared interface.** The sparse rule alone does not tell us which future answers survive. The central construction accepts terminal questions, available source comparisons, prices and supplied dynamics. It returns a sufficient panel of minimum price in the stated linear model, its decoder and reduced updates, or a pair that remains indistinguishable to every permitted panel. [Source](panel.py) · [Example certificate](certificate.json)

The deciding resource is what the next operation actually retains. Put $w_{ij}=u_i v_j-u_j v_i$. The table counts requested determinant entries, excluding the cost of supplied side information, selection and dense output. All pairs are available in this table, n ≥ 2.

| Initial access | Exact worst-case cost for the entire oriented wedge |
|---|---:|
| Known nonzero u, panel chosen after seeing it | n−1 |
| Neither vector retained, one row known live, adaptive choice | 2n−3 |
| Neither vector retained, every row live, fixed pairs | n(n−1)/2 |
| Neither vector retained, arbitrary zero rows, adaptive choice | n(n−1)/2 |
| Complete unordered rank-one PairFold table and a nonzero wedge | One sign after pivot selection |

![Two-row reconstruction](pivot.svg)

## Main deductions

1. **The geometric fold has an exact measurement cost.** On the specified real Clifford chart the compression defect is the squared wedge area times the projector. With known unit u, learning only that energy from wedge probes still needs enough edges to determine every wedge. A largest-coordinate pivot recovers the energy in linear work. [Proof](Bridge.md) · [Batched PyTorch](adaptive.py)
2. **Continuation changes the selected graph.** Pull future questions back through the issued actions and close their row span. With u retained, a graph works precisely when each required row balances on every active component and avoids unseen zero coordinates after accounting for any retained dot. There is an exact tree algorithm for full acquisition and a finite weighted search for general linear menus. [Theorems A and B](Acquisition.md)
3. **Grouping has a sharp width obstruction.** Recovering all signed comparisons through one fixed axis on unrestricted inputs needs exactly $\lceil(n-1)/(k-1)\rceil$ groups of width k under a shared linear embedding, even with activated diagonal features and an arbitrary decoder. Copying the anchor across groups attains the bound. Different learned input maps and a shortcut require the separate tests in [Theorem C](Acquisition.md).
4. **Hidden inputs change the kernel.** With known nonzero diagonals, each measured wedge gives a two-root equation. Generic ambiguity is one bit per edge class containing no odd cycle, plus independent scales between connected components. A rolling directed product with an invertible activation can resolve the two roots directly. These are different measurement models. [Proofs R and G](Hidden.md)

![Graph certificate](aperture.svg)

## Controlled comparison

Six channels, 64 signed contexts, an anchored state and a reversible five-arm command. Each implementation uses 150 dense parameter slots, 144 projection MACs and identical counts of interaction multiplications, subtractions and SiLUs. At all three tested scales the full future was recovered on 4/64 inputs by identity-projected one-shift CAN, 8/64 by identity-projected triples, 64/64 by the selected panel and **64/64 by unmodified CAN with a task-specific state projection**. The projections are constructed, not trained. This is a proof of implementability and a comparison of fixed records. It establishes no general benchmark advantage. The grouped implementation follows the equations because no matching grouped source was found at the supplied repository pin.

![Six-sign continuation experiment](states.svg)

A second control establishes an architecture-wide invariance of the actual pre-normalized CAN blocks. A channel-common offset at every spatial site survives every shortcut and is erased by the normalized head. A collision in one interaction therefore cannot stand in for a network-wide impossibility theorem.

![Exchange and orientation](exchange.svg)

## Research frontier for the next intake

1. Determine minimal **independently** projected overcomplete widths for several simultaneous contracted wedge duties. The present optimum is for shared projection. Square-width independent maps have an additional obstruction when the scalar is required.
2. Develop a noise-aware selector under an explicit error budget, including pivot and diagonal conditioning. The resistance expression in Theorem A prices linear reconstruction error but does not jointly optimize topology, clipping and finite precision.
3. Test compilation inside a trained backbone with frozen preprocessing first, recording the attained input set and the actual retained bypass. A training-distribution margin is weaker than a uniform proof. Conditional local geometry supplies no autonomous clock or authenticated source.

[Dependency ledger](dependencies.tsv) inherits the 00–02 graph. [Source pins](inputs.tsv) include the recent selective-aperture and continuation work. All results here concern declared models. The paper authors already propose adaptive shifts. The additional contribution is the test of which comparisons suffice, when they are necessary and how to replay a witness.
