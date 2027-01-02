# Which act survives removal of the selector?

**Removing the chosen tree leaves one global activity bit under agreement of all native descriptions.** The two consistent fields are zero and identity. A fully active beginningless tree exists as an additional choice. On an unmarked countably infinite connected family it cannot be selected by an invariant law with finitely many parents per act.

[All-route theorem](COLLAPSE.md) · [Infinite histories](INFINITE.md) · [Finite exception](PLANE.md) · [Unique invisible turn](TURN.md) · [Nine versus ten](LAST.md)

[Interactive lab](Lab.html) · [Reproduction and handoff](HANDOFF.md) · [Lean](Collapse.lean) · [Run log](Replay.txt) · [ZIP](Obelisk-No-Selector.zip)

![Nine and ten sources, loop checks, budgets and anonymous updates](Preview.png)

## Which data are retained?

A beginningless assignment is possible [once parents have been chosen](../separate-ancestry/ACT.md). Its uniqueness statement fixes the assigned graph. Here the graph itself is unknown. We require an intrinsic answer to respect every relabelling of the available structure. We separately test the original ports as an unordered set, the unmarked algebra, and additional named profiles. An invariant rule is a test of what the data determine. Asymmetric solutions can still exist.

The finite experiment starts with the [original masks](../physical-bridge/source.py). The [native routine](../intrinsic-order/swap.py) asks force for 64 port contacts and 2,048 changes against basis probes. It checks comparison rows on all 255 nonzero probes. [cube.py](cube.py) uses the answers to generate the carrier, the symmetry group and possible positive productions. No earlier tree, chosen route, time order, starting profile or list of sources is loaded.

## Exact finite reduction

Let G preserve the supplied data. Call x a source if no selected positive product explains it. A production a,b → x requires B(a,b)=1, x=a+b and arrows from both inputs. Demand a G-invariant acyclic set of these products. We allow reuse, and either leave the pair unordered or distinguish the actor from the input. The budget K caps the number of explanations per output. It does not demand even one. We study the least possible number of sources, separately from the acts which must be sources in **every** such graph. The empty graph is allowed.

1. No arrow can join two points of the same orbit. Iterating the symmetry along that arrow gives a cycle. Even the quotient on orbits is acyclic. A quotient path lifts from any representative of its first orbit by transporting each successive arrow.
2. At representative x compute the stabilizer orbits on candidate parent pairs. Selecting one pair forces the whole orbit at x. Conversely choose one such orbit and transport it to every copy of x. This is independent of the transport used. A possible explanation therefore needs a parent orbit of pairs of size at most K with both parents outside the output orbit. An act failing this test is mandatory as a source. An act passing it can be explained with all other orbits left as sources.
3. Close proposed source orbits under these admissible rules, firing only when both input orbits are already present. Success is necessary by topological induction. It suffices by choosing one eligible stabilizer orbit per new output orbit and transporting as above. The firing levels prove acyclicity. They do not represent physical times.
4. Minimize the total cardinality of the initial orbits. The search starts with mandatory orbits. It prunes supersets over the incumbent and never adds an already reachable orbit, since doing so would give a strictly redundant generator. Every minimum is therefore visited. With h orbits and M rules the subset search admits the loose bound O(2^h h M) word operations with h-bit masks. Group discovery in this small experiment checks 8! permutations. The 48 accepted permutations extend linearly because the ports are a basis.

## Measured frontier

Full denotes all 255 nonzero generated binary profiles under unrestricted other. Ports denotes only the 120 profiles closed under positive production from the ports. A cell gives mandatory sources / minimum total sources. The exact [ledger](data/cube.json) includes all minimum sets and derivation levels. Budgets above the final threshold have the same numbers.

| K | Full unordered | Full ordered | Ports unordered | Ports ordered |
|---:|---:|---:|---:|---:|
| 1 | 47 / 55 | 95 / 103 | 0 / 16 | 48 / 64 |
| 2 | 15 / 23 | 15 / 23 | 0 / 16 | 0 / 16 |
| 3 | 15 / 23 | 15 / 23 | 0 / 8 | 0 / 8 |
| 4–7 | 1 / 9 | 1 / 9 | 0 / 8 | 0 / 8 |
| 8 or more | 0 / 9 | 0 / 9 | 0 / 8 | 0 / 8 |

**A particular source emerges conditionally.** At budgets four through seven, exactly one profile must be a source on the full carrier. It is 255, the sum of the ports. At eight explanations this necessity disappears. At every budget at least four, all four minimum sets still contain 255 and their intersection is exactly that singleton. Each consists of 255 and one eight-element orbit represented by 1, 22, 107 or 127. The ports-only carrier omits 255 altogether.

The [prior result](../act-identity/SOURCES.md) gives a minimum of nine with arbitrary choice on the full cube and identifies the only fixed label if a unique equivariant first is demanded. The new question allows *many* sources and no ordering. This singles out a common necessary source under explicit conditions. It gives no reason for 255 to fire, precede the other sources or even be available in a ports-only formulation.
