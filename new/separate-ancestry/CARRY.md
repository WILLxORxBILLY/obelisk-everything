# One moving probe, one final reading

There is a way around pooling the readings. It uses the **same unknown profile** as a carrier. This is an explicit resource. We price it separately from obtaining ancestral answers. It is not permission to assume that the probe travels by itself.

## The one-step identity

For B(a,b)=1, let z=produce(a,b). With qₐ(v)=B(a,v), the original F18 rule gives

    qₐ(turn(b,v)) = B(a,v) XOR B(b,v) = q_z(v).

Only the final comparison at a is read out. The intermediate operation is a turn of the physical or mathematical input, not a message containing the separately measured value qᵦ. The local response has acquired exactly the distinction missing from that site. [Carry.obl](data/Carry.obl) verifies the equation on a separating basis and rejects both omitting the turn and substituting a's own turn. A reversed query suite must fail in its entirety.

This follows from the more general identity B(a,T_b v)=B(T_b a,v), including silent inputs. In particular this method needs no mixed Boolean data gate after the one output. The F18 interaction itself has a comparison-dependent effect. Its cost cannot be counted as zero merely because it produces no separate readout.

## Exact local obstruction, even with active control

Let S be the profiles available at one site. Suppose d is silent on S and B(z,d)=1. Even if the site may use all their linear combinations, perform adaptive comparisons and turns from their span, and do arbitrary local postprocessing, it cannot determine q_z on every input. Run its protocol on v and v+d. The local readings agree and every local turn preserves that exact difference. Induction gives the same transcript, same next instruction and same final output. The desired answers differ. The argument also holds with independent randomness coupled to the same coins. Under equal prior weight on the paired cases no such protocol beats half success. This model keeps the unknown input opaque except for the specified comparisons and turns.

Conversely, a target in the finite linear span can be recovered if pooling within the site is granted. The obstruction is exact in finite dimensions under that contract. Under the stricter one-reading contract even within-site pooling may be unavailable. On the permanently separated tree in [Limits](LIMITS.md), each site across a sibling split has a fixed obstruction d for all of its own local operations. The single crossing above therefore costs **exactly one foreign turn** for perfect recovery using that parent as the final read. This prices a transformation, not the preparation, spatial transit or physical realization of a probe.

## Positive-tree compilation

Take a finite binary expression all of whose internal produce gates are positive. Make each leaf occurrence an available probe-turn label. Intermediate produced labels need not be stored or callable. Choose **any** one leaf occurrence for the final read. A word of exactly n−1 leaf turns suffices on one common input for n leaf occurrences. No intermediate ancestor answer is required by the reader.

Proof by constructive linearization. First operate on the *label* of the designated reader. Build the subtree containing it recursively. To append the sibling subtree with value t to the current label s, we know B(s,t)=1. If t is a leaf, its turn adds it. If t=x+y is an internal product, exactly one of x,y meets s. Choose that one, say x. Recursively append x. Now B(s+x,y)=0 XOR 1=1, so recursively append y. This uses every leaf except the designated one once, giving the root as the final label. Move the word to the probe argument of B by reversing its order, using the one-step identity. This proves the claim. The ordering may use structural comparison bits and is independent of the unknown case.

With independent leaves n−1 is also necessary, even if repetitions are allowed. A turn by a leaf can only toggle the coefficient of that leaf. The root has every coefficient one and the designated reader starts with just its own coefficient one. Every other leaf must be used. This lower bound is for leaf-turn access and a fixed terminal leaf, without a free intermediate-label oracle. It is not a claim about wall time, gate complexity of all possible machines or movement of matter.

## Finding shorter words from dependencies

When leaves are dependent, the exact optimization is a shortest path problem. Start at the read label and for each available leaf b offer the edge x→T_b x. These maps are involutions. By separation two final readings agree on all probes exactly when their labels agree. Thus a shortest path to the root reversed gives an optimal travelling word. Breadth-first search costs at most O(m·2^r) transition tests for m available labels and rank r. The reference code retains explicit path lists. Standard predecessor pointers would use O(2^r) entries.

[probe.py](probe.py) runs that search on the native movement table. It checks both the constructive and optimized words on a basis for all 1,574 choices of read location and expansion. Direct native replays include all designated leaves of the two small alternatives and the first leaf at each larger frontier. All 256 probe cases then follow by linearity. [Word ledger](data/routes.json).

| Final frontier | Leaf count | Constructive turns | Chosen reader | Shortest travelling word in application order |
|---|---:|---:|---:|---|
| [Hidden fork](data/RouteHidden.obl) | 8 | 7 | 17 | 7, 21 |
| [Shortcut fork](data/RouteLeaky.obl) | 8 | 7 | 8 | 11 |
| [Earlier port tree](data/RoutePorts.obl) | 34 | 33 | 64 | 211, 48 |
| [Earlier full tree](data/RouteFull.obl) | 51 | 50 | 1 | 11, 218, 3 |

In the last row the target is mask 211. The three paid turns use leaves from the available frontier. A single isolated site is not being granted that routing for free. The improvement uses dependencies at rank eight.
