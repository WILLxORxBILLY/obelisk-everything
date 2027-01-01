# Reconstructing the Blueprint 25 word bank without supplying the word bank

[Generator](returns.py) · [Generated output](generated/model.json) · [Separate verifier](compare.py) · [Match](matched/match.json) · [Native sign check](matched/Parity.obl) · [Original generation][source] · [Original contract][contract] · [Atlas][atlas]

**All 44 accepted words, all 44 binary terminal signs, all 231 prefixes and their push and pop links agree.** The native Swift minimum machine has 60 live legality classes, 85 live signed classes and 231 history classes under pop. This is a conditional reconstruction. The experiment was designed with knowledge of the original controller. The generator imports only the Python standard library. The held-out comparison stage reads the old files and fixes the names of the roles.

## What is assumed

1. A finite independent set of moving roles spans a separating comparison space. Every permutation of the roles preserves the comparison. The moving roles themselves seed the occupied state space under [F18] turns.
2. A counted move must actually change the state. Require a closed excursion using every role. Keep the smallest attainable vector of role counts.
3. Include one nonzero marker fixed by all role permutations, silent at the start. Insert the marker once in a common slot invariant under reversal. The marker must be silent there.
4. A closed word carries the parity of crossings of the two occurrences of each role. Ask for the least permitted rank for which this binary statistic varies.

These assumptions replace several supplied constants in the original controller. They do not follow unconditionally from F2. In particular exchangeability, comprehensive return, the marker, and a varying crossing statistic are design choices. The original compiler took four moving axes, a fifth axis, nine positions, a fixed marker slot and a multiplicity limit. None of these numbers is an input to the shortest-path computation here.

## Derivation

**Interaction and occupied states.** Exchangeability forces one off-diagonal entry. Positivity makes it one. Self-comparisons vanish. With d roles the matrix is I+J over the binary field, J all ones. It is nonsingular exactly for even d. A role mask x has comparison B(x,y)=parity(|x||y|+|x∩y|). The only nonzero fixed marker is the sum of all roles.

There is a useful coordinate picture with a centre and d leaves. Send each role to the two-element set containing the centre and its leaf. These d vectors form a basis of the even subsets of the d+1 points. Dot product there gives the required pairing. Turning by a role swaps the centre with that leaf. These swaps generate all permutations. The occupied orbit is exactly the two-element subsets. The marker is the set of all leaves. Silence against it selects an initial pair of leaves, one orbit under role permutations. No particular pair is distinguished.

**The price of a return.** Each active turn adds its basis vector. Returning to the starting profile forces each count even. Coverage requires each count at least two. For d=2,4,6 the search finds a word with exactly two of each. It is cheapest for every strictly positive per-role price simultaneously. The BFS states are (current profile, set of roles used), without a prescribed length, count cap or ranking among equal-length words. All minimizing predecessors are retained.

**The marker.** Each moving turn toggles the marker comparison. Exactly the even gaps are silent. A single common slot preserved by word reversal must be the midpoint, which is even because d is even. At d=4 there would be five silent choices without reversal. The silent marker leaves the state unchanged. It need not be an occupied state itself.

**The sign.** Draw one chord per moving role between its two occurrences. Count alternating endpoints modulo two. For any total ordering of the role names this equals the inversion parity of the word. Each pair of names contributes an odd number of inversions exactly for alternating occurrences. Renaming cannot change the answer. This explains why the original compiler's final sign survives arbitrary order conventions. It does not require agreement on intermediate prefix phases. Among XOR sums of one common Boolean contribution per pair of chords, requiring zero on disjoint and nested pairs and a nonconstant result forces precisely this statistic. The pairwise and normalization hypotheses matter.

| Rank | Occupied | Moving length | Shortest returns per initial silent pair | Even | Odd | BFS states / productive arcs |
|---|---:|---:|---:|---:|---:|---:|
| 2 | 3 | 4 | 2 | 2 | 0 | 8 / 10 |
| 4 | 10 | 8 | 44 | 28 | 16 | 50 / 118 |
| 6 | 21 | 12 | 2,736 | 1,488 | 1,248 | 298 / 880 |

Rank four is the smallest case with a varying statistic. Rank six is an explicit control showing that the conditions without minimal rank do not select the same bank. The script repeats rank four for all six starts. Counts of tested arcs exclude silent attempts and are per start.

## Recovering the old interface

The verifier separately computes the comparison graph on the ten occupied grades of the [actual prefix atlas][atlas]. Its five four-cliques recover five unnamed points. Each grade belongs to two of them and all ten pairs occur. Adjacency is sharing exactly one point. The ten nontrivial generated turns preserving this occupied set act as swaps. The four independent original moving directions project to a star and the fifth is their sum. Among all 125 independent four-edge sets only the five stars are pairwise positive. A particular centre, the initial pair and the physical names remain unspecified by that graph.

The old root is silent to the marker. Its initial moving comparisons select A,C. For all 24 identifications of generated starts and role permutations with those initial responses the complete marked words and final signs match. On the original coordinates the verifier reconstructs every grade by successive addition of the moving axes from the supplied root, checks every guard, compares the successor and parent table, and recomputes the 85 signed IDs via the previous Swift core. Physical root, axes, implementation codes and commands of the host are verification data. No inference of physical enactment is made.

The [completion theorem](EXTENSION.md) also applies to the ten grade profiles alone. They have rank four. Six products suffice for all grade readings in one layer, giving a 16-dimensional alternating completion. Six is the dimension deficit. Since there are exactly six distinct pairs in a four-element basis and their span with the original readings is basis-independent, **every basis works in one layer**. This does not make the 231 history-dependent replies functions of grade.

## Replay

From this directory with the [same pinned exports](REUSE.md#native-replay) and historical Git objects available

```bash
tmp=$(mktemp -d)
python3 -I -B returns.py > "$tmp/model.json"
cmp generated/model.json "$tmp/model.json"
OUT="$tmp/check" python3 -B compare.py "$tmp/model.json"
diff -r matched "$tmp/check"
```

CPython 3.12.14, exit 0. Generation uses no imported solver, atlas or controller. It still uses an explicitly implemented breadth-first traversal, canonical bit packing, and the four stated hypotheses. The comparison stage includes the pinned native Rust and Swift checks.

[source]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/compiler/closure.py#L1-L48
[contract]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/contract.json
[atlas]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/evidence/atlas.json
[F18]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md
