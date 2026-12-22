# Finite research problems

These 15 calculations take new inputs. Each link opens a complete example. In Claude, pass just the example's `input` object as the named tool's arguments. At the terminal use the entire example, for instance

```sh
./obelisk run < examples/science_xor.json
./obelisk schema science_tomography
```

Use zero-based indices. A rational value is an integer or a string like `"-3/5"`, up to six digits per part with a positive denominator. The tools return exact fractions as strings. The Bell-axis scores, Shannon and Wyner measures, and approximate interval endpoints use floating point. No calculation accepts code or a path.

## Games and correlations

| Tool | What to supply and how to read it | v6 source under `engine/games` |
|---|---|---|
| [science_replicator](../examples/science_replicator.json) | A symmetric game's 3×3 row-player payoff matrix and a probability mix. Compare replicator rest with the best response test for Nash equilibrium. All vertices are rests. A null interior point means there is no unique interior rest. | `three_strategy.py` |
| [science_ports](../examples/science_ports.json) | Up to 14 players, each an edge choosing between its ports. A share is the probability of the first endpoint. Compare congestion and coordination fields. Forced ports refer to global minima of squared load. | `port_graph.py` |
| [science_xor](../examples/science_xor.json) | Up to 64 binary masks on 14 variables. Each mask selects bits whose XOR should equal the corresponding target bit. The classical score counts satisfied equations. For pair masks, give real two-component Bell axes to evaluate normalized dot products. Alternatively supply equal-width Pauli words to test commuting signed identities. | `chsh.py`, `magic_square.py` |
| [science_parity](../examples/science_parity.json) | Between 2 and 12 agents. The probability of each binary string is (1 + bias × parity sign) / 2ⁿ, with sign +1 for even. The numerical lower convex envelope gives the Wyner estimate in bits. The source script separately constructs rigorous bounds on its fixed cases. | `parity_wyner.py` |
| [science_gluing](../examples/science_gluing.json) | Up to 16 edges on vertices 0–9, one weight r in [−1,1] per edge, and two terminal ports. Enumerate spins of weight ∏(1 + r sᵤsᵥ). Supply a second correlation for series and parallel results. Undefined quotients return null. | `two_port_gluing.py` |

The XOR example gives a classical optimum of 3/4 and a Bell score of about 0.85355. With Pauli contexts, `all_contexts_exact` tests operator identities including their signs. A score over contexts can differ from the win rate of a nonlocal game with a separate question distribution.

## Boundaries, composition and transport

| Tool | What to supply and how to read it | v6 source under `engine` |
|---|---|---|
| [science_boundary](../examples/science_boundary.json) | Up to 16 generators [a₁,a₂,b₁,b₂] over Z/4 with quadratic form a·b. Test isotropy and self-duality. For odd self-dual codes inspect the bosonic kernel's residual quotient, fusion and shadow. A second self-dual boundary gives the annulus count. Two odd ones also give the Ramond trace. | `sandwich/code_boundaries.py` |
| [science_cocycle](../examples/science_cocycle.json) | A group multiplication table of order ≤8 with identity 0 and the support of a degree 2–4 cochain. Uses trivial GF(2) coefficients. Returns a closure failure, a nontrivial class, or support of a primitive. Other coefficient groups need their own tests. | `sandwich/gapped_boundaries.py` |
| [science_pairing](../examples/science_pairing.json) | Enumerate noncrossing pairings through 10 endpoints or give up to 42 explicit partner permutations on ≤32 sites. The Gram entry is √2 to the power of the loop count. Rank uses exact quadratic arithmetic. | `sandwich/ising_pairing_gram.py` |
| [science_fusion](../examples/science_fusion.json) | Choose Fibonacci, Ising, Rep(S3), Rep(D4) or a square orthogonal character table through size 6. Each row begins with [1,0]. An entry [a,b] means a + b√d, default d = 2. Examine structure constants, the stochastic shadow and its inverse if available. Products accept up to 32 labels when multiplicities are nonnegative integers. | `dynamics/fusion_shadow.py` |
| [science_transport](../examples/science_transport.json) | Up to 10 ports with two complex coordinates each, written as [real,imaginary] pairs. Provide 3–12 cells in cyclic order without repeating the first. Consecutive cells must share one port. The output distinguishes holonomy ±I from a quarter turn whose square is −I. | `dynamics/cell_holonomy.py` |

## Information and emergence

| Tool | What to supply and how to read it | v6 source under `engine` |
|---|---|---|
| [science_information](../examples/science_information.json) | A joint count matrix up to 16×16. Compare Shannon information with exact χ² divergence from independent marginals and the sum of 2×2 permanents of the residual probability table. | `information/check.py` |
| [science_area](../examples/science_area.json) | n independent commuting Pauli generators of width n ≤32. Up to 128 cuts list retained sites. The pure stabilizer entropy is half the crossing rank. | `information/check.py` |
| [science_pencil](../examples/science_pencil.json) | Two rational 2×2 matrices A and B. Compare the memory invariant tr([A,B]²)/(2 det(B−A)) with the spectral action of AB. A zero denominator yields null. | `information/memory_vs_action.py` |
| [science_gram](../examples/science_gram.json) | Two inner products a,b between three real unit vectors. The third lies in an interval with exact center and squared radius. Supply c for an exact feasibility test. | `emergence/check.py` |
| [science_tomography](../examples/science_tomography.json) | Two identical real, complex or quaternionic cells. Default measurements are local products. Optional probes replace them with a list of joint Pauli words. Trace is always included. | `emergence/tomography.py` |

For example, local products span 9 of the 10 real joint observables. To close the gap, retain those products and include YY. The following request returns `complete_including_trace=true`.

```json
{"tool":"science_tomography","input":{"field":"real","probes":["IX","IZ","XI","XX","XZ","ZI","ZX","ZZ","YY"]}}
```

The adapters use arithmetic extracted or generalized from Obelisk v6 revision `b52ee004`. An answer applies to the supplied finite instance and model. It does not establish a universal result or check a Lean proof.
