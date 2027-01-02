# Charge the shared side of a collision

[Original F08 proof and construction](../../4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/gates.md) · [Lean](Depth.lean) · [Compiler](depth.py) · [Native](proof/Block.obl)

**Theorem.** Let a common Boolean straight-line encoder have m outputs, free affine operations, arbitrary reuse, k binary changes and multiplicative depth at most d ≥ 1. Evaluate on two arbitrary affine parametrizations of the inputs over a common Boolean cube. If equality of the two records has multilinear degree D, then, with f = 2^(d−1),

    D − m ≤ 2k − ceil(k/f).

This applies even when the circuit's behavior outside those two parametrizations is unconstrained. It prices formation from the input pins. The decoder may be arbitrary. For zero gates the right side is zero.

## Proof by following one surviving monomial

Equality is the product of the m complements of record differences. For each product wire keep formal Boolean variables for its right value and its difference. Initially the equality product uses only differences of gates and affine inputs. Its degree before substitution is at most m. Reduce squares on every multiplication.

Follow any final degree-D monomial with nonzero coefficient backwards to a contributing expansion path. Equivalently start with one contributing initial monomial and follow one summand at each reverse topological substitution. Cancellations can suppress paths but cannot create one. At a gate let A,B be its right operands and x,y their differences. A and B are affine in earlier right variables and raw parameters. The differences x,y use only earlier differences and raw parameters because both executions use the same wiring.

| Variables consumed from this gate | Substitution | Degree increase at most | Earlier right variables introduced at most |
|---|---|---:|---:|
| Difference only | xB + Ay + xy | 1 | 1 |
| Right only | AB | 1 | 2 |
| Both | AB(x + y + xy) | 2 | 2 |

The last identity uses Boolean idempotence. A right variable can be introduced even when its difference is already present. Count the emitting gate once as parent of that earlier gate when its right variable first appears. All right variables survive to their own substitution on this path since a repeated variable reduces to itself. Thus every visited gate with a right occurrence has one parent, and each remaining root uses its difference alone. Parent edges decrease depth strictly. A root has at most one child, any other node at most two. Each tree therefore contains at most 1 + 1 + 2 + … + 2^(d−2) = f gates, including the d=1 case of a singleton.

For n visited nodes and r roots, n ≤ k, n ≤ fr and D−m ≤ 2n−r. Hence f(D−m) ≤ (2f−1)k. This is a per-monomial argument. Charging every possible parent simultaneously would fail under reuse.

## Sharp depth-two tradeoff

Take the union of coordinate spaces of dimensions a ≥ b ≥ 1 intersecting only at zero. On independent side parameters, equality of an injective record holds only at the origin. Its degree is a+b. Set width m=a+c, saving s=b−c. The theorem forces **k ≥ ceil(2s/3)** at depth two and k ≥ s at depth one. It recovers the old 2k−1 ceiling for unbounded depth and k positive.

Write s=3q+r with 0 ≤ r < 3. **At depth two the minimum is exactly ceil(2s/3) whenever c ≥ 2q + [r>0].** Keep the a matched sums with zero padding. Use q disjoint copies of the original five-bit two-flag block. If r is positive, OR the next r+1 second-side bits into one flag. Keep each remaining second-side bit. There are c flags. No branch dispatch is given. On equal matched sums each block forces its word to zero. The leftover OR and direct flags do the same. This attains the bound including unequal levels. For example (a,b,c)=(10,10,4) costs exactly four with two layers. For (15,15,6) it costs six, where the old unrestricted lower bound gives five. The d-layer theorem also excludes one difference-only root supporting four paired descendants in its path tree at depth three. It does not settle arbitrary depth or every narrow c.

## Controls and scope

[112 instances](proof/depth.json), 299818 admitted states, CPython 3.12.14 exit 0. Rust proves covers and derive on the two flags and refutes deleting either. Swift minimum repair checks both are needed among those probes. The lower bound against arbitrary gates is the proof above. Lean 4.15 checks the local expansions, subtree arithmetic, final inequality and flag truth table. [Axiom output](Depth.log) includes propext and Quot.sound for arithmetic. No sorry. The global path argument is written mathematics.

A failed attempt to replace two growing groups by one shared OR wire is instructive. On matched words make both ORs one and every remaining input zero. If only the single OR result and remaining raw positions reach the flag generator, both sides give identical inputs forever. [Exploration](failed.py) cost [118.36 seconds](ledger/failed-search.json) in a restricted five-variable template. It had a no-op parity test and filtered to balanced masks. No lower bound relies on that enumeration. The two-line collision explains the failure without searching.

From here use PYTHONPATH=../discovery-marker:../force-discovery and the pinned OBL and CORE binaries as in [the previous run](../discovery-nonlinear/README.md). Run lean Depth.lean and OUT=destination python3 -B depth.py. [Lean cost](ledger/lean.json) · [native and search cost](ledger/depth.json).
