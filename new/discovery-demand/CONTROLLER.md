# The controller needs its full state for any nonconstant view

[Theorem](FORCE.md) · [Transition table construction](machine.py) · [All-pair algorithm](graph.cpp) · [Checks](test.py) · [Results](evidence/report.json)

From the [44 accepted words][contract] build every prefix, A through E extensions, and pop (^). Check all resulting transitions against the [pinned atlas][atlas]. No answer columns, grades, input encoding, old circuit, preferred observation or handpicked pair enter the connectivity calculation. All six letters can be attempted in any order. We compare two different laws for denied requests, including pop at the root.

* **Stay** keeps the current prefix, modeling the state component of the [request handler][gate] on an unsuccessful attempt. There is no extra output for denial in this test.
* **Sink** maps any rejection to one extra absorbing state. This extends the earlier [denied context convention][contexts] to include pop. It is a second experiment.

Both permit every action word. Neither models a restriction to jointly legal words alone. In particular a constant view on all states always collapses the task under either totalization. No claim about the partial-word model is needed here.

## All views at once

| Transition law | States | Unordered pairs | Connected pair graphs | Smallest horizon for all pairs and views | Fixed-width bits |
|---|---:|---:|---:|---:|---:|
| Stay | 231 | 26,565 | 26,565 | 22 | 8 |
| Sink | 232 | 26,796 | 26,796 | 23 | 8 |

For **each** of the 2^231−2 nonconstant Boolean stay views separately, some continuation of length at most 22 distinguishes any given pair. The analogous statement holds for 2^232−2 sink views at 23. Every output type follows by dichotomizing two distinct values. Thus no particular demand has to be selected to determine the minimum reusable state alphabet once nonconstancy and this continuation law are retained. Identity achieves the bound. The 8-bit code has no timing, decoding or gate constraint.

The same four pairs attain the maximum in each law. Example ABCA and ABCC (indices 38 and 44) have 23 graph components one round before the threshold. The indicator of the component of state zero still agrees on every paired endpoint then. The [stay witness](evidence/stay-witnesses.json) separates them with EBDDA, eight pops, CBAAEBDDC. The [sink witness](evidence/sink-witnesses.json) needs nine pops in that word. The listed views are actual delayed demands. They differ between conventions.

## Remove the actions

Keeping the original state set fixed, every proper subset of the six letters admits a nonconstant view with a merged pair, in **both** laws. [Stay failures](evidence/stay-failures.json) and [sink failures](evidence/sink-failures.json) give all 126 examples. A masked law may make some states unreachable from the root. Shrinking the case set at the same time asks another question.

The discovery cases for [native force](evidence/Stay.obl) are all 64 action masks. Their target is the universal separation property already computed from the graphs. Native derive returns its expression. Covers refutes dropping any single letter availability bit. Swift minimum repair requires all six among these probes. The answer is exactly their conjunction. This tests necessity for the stated guarantee. It does not mandate offering those letters.

## Why the finite computation covers every word

For one starting pair keep a spanning forest of its same-word graph. Start with the empty word. Process retained edges in breadth-first order, applying every available action to both endpoints. Keep a new edge only when it joins distinct components. A discarded edge already has a path of retained edges of no greater depth. Its image under any one action has the mapped path of no greater next depth. Induction proves equality of components at each horizon. At most n−1 insertions are possible, including the seed. Once connected, the last insertion depth is sharp. If the queue empties earlier, the disconnected graph is closed under every action.

[Stay pairs](evidence/stay-pairs.json) and [sink pairs](evidence/sink-pairs.json) list x, y, component count and first connected depth. For proper masks enumeration stops on the first failure. Mask rows store mask, pairs tested, retained edges, failed x and y (−1 on success), and largest connected depth among the tested prefix. The full masks retained 6,109,950 and 6,189,876 edges in total.

An independent Python traversal without forest pruning checks both sides of the threshold for 42 stay and 44 sink pairs including all eight extremal cases. It checks every proper-mask counterexample to closure. Native Swift finite refinement matches the independently computed partitions for all extremal views and every nonempty proper mask. The generic theorem is Lean-checked. These concrete tables are finite computational evidence.

## Replay

Use the [pinned build](../force-discovery/build.sh), GCC 14.2.0 and CPython 3.12.14. From this directory

```bash
export CORE="$build/finite" OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
tmp=$(mktemp -d)
g++ -std=c++17 -Wall -Wextra -O3 graph.cpp -o "$tmp/graph"
OUT="$tmp/data" python3 -B test.py "$tmp/graph"
diff -r evidence "$tmp/data"
```

Exit 0. Initial computation and cross-checks took 1.400 s inside Python excluding compilation and startup. The native Rust engine uses the repository stand-in for v8 Space and receipts.

[contract]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/contract.json
[atlas]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/evidence/atlas.json
[gate]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/compiler/gate.in#L45-L67
[contexts]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/compiler/contexts.py#L1-L16
