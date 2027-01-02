# A one-bit controller can remove 255 from all effective moves

The one-step theorem concerns a map on *all possible inputs*. How much hidden state does it take to reproduce its moving part by a stationary rule, without using its actor? This is an adversarial test of inference. No update, endpoint or target observation is used to derive the bare result.

## Comparison contract

Consider a deterministic controller respecting the full group of 48 cube symmetries. It has no start instruction, clock or schedule. Its public contexts are all 128 odd profiles, one context per profile. Its other contexts are an even profile paired with one of a specified number of memory symbols. Every transition changes the profile by one hot native turn. The next public context after any public x must be x+c. This is a counterfactual implementation contract for the action on odd inputs, not an observation of a past. The rule may take arbitrarily many hidden steps provided each return is finite. Once the parity convention is fixed, no further phase bit is needed.

A direct return has actor c. A hidden first step goes to some even y meeting x. Since B(c,y)=0, y also meets x+c and can return there immediately using another actor different from c. The question is whether the controller can know which x+c to return to.

## Exact reduction to matching

Let a finite group preserve the structure. A deterministic equivariant assignment of the first hidden contexts must be injective on the public inputs it routes indirectly. Otherwise two distinct starts reaching the same context would have the same continuation, contradicting distinct next public outputs. This argument also rules out saving memory by using longer hidden routes.

An equivariant injection of a public orbit to a hidden orbit is a bijection onto that orbit. To test it, fix public representative x. Try each hidden state (y,t) with B(x,y)=1. Its stabilizer must equal the stabilizer of x. Equality suffices: transport the assignment by each group element. The hot test and return then hold throughout that orbit. Different public orbits must take different hidden orbits. Conversely any such matching gives a total stationary return rule on its used contexts by sending each hidden state straight to the correct next public state. All other public inputs use c directly. Unused hidden storage is outside the viable contexts.

Hence maximizing avoided direct uses is maximum-weight bipartite matching with public orbit sizes as weights. A matching only connects equal sizes, so ordinary augmenting paths separately within each size suffice. With inert symbols and positive hidden capacity, the minimum alphabet size for zero direct uses is the maximum over nonempty sets S of public orbits of ceil(|S|/|N(S)|), by Hall's condition with replicated slots. A zero denominator means impossible. This computation enumerates stabilizers and uses polynomial time in the explicit orbit graph. The number of profiles is exponential in port rank.

## The eight-port result

The public orbits have representatives 1,22,107,127 (size eight) and 7,25,31,61 (size 24). With one inert symbol the only eligible even orbit for the first four is represented by 23. For the other four it is represented by 30. This follows from [the exhaustive stabilizer test](hidden.py) on the acquired table. Each independent copy routes at most one orbit of each size, a bound attained simultaneously.

| Available intermediate storage | Public inputs forced to use c directly, minimum | Used contexts |
|---|---:|---:|
| No intermediate context | 128 | 128 |
| Just the even profile, one implicit symbol | 96 | 160 |
| Even profile and one invariant bit | 64 | 192 |
| Even profile and three invariant symbols | 32 | 224 |
| Even profile and two invariant bits | 0 | 256 |
| Even profile and one bit distinguishing the two cube colours | **0** | 256 |

Numbers in the middle column count inputs across the whole bank. They do not identify a particular individual compelled to use c under all controllers.

### What the bit means

An invariant bit retains its value on every relabelling. A bit identifying a colour class is transported with the cube. The bipartition is intrinsic as an unordered pair, encoded by masks 105 and 150. On every odd x exactly one of these two profiles meets x, since their sum is c. Retain the meeting class across the first hidden step. The [original comparison](data/ColourGate.obl) supplies this bit. Exchanging the two names just exchanges codes. The controller needs no preferred colour. Storing a two-valued symbol in a physical frame or tracking the frame can cost more than one logical bit.

With only the even profile there are at most 127 possible intermediate states meeting an odd input. Zero is silent. Even counting c, which meets every odd input, 128 distinct starts do not fit even ignoring symmetry. Two colours suffice by the explicit matching. Thus one bit is sharp when such a transported tag is available. The [tag census](data/tags.json) enumerates all 256 equivariant colour choices on the eight public orbits. Both degree-one choices on the odd affine domain attain the bound. No nonlinear tag synthesis is needed. The routing still uses an installed table and the actual comparison, turn and memory resources.

## No distinguished point in the solution

For example, write the name of the selected colour in parentheses. A cycle of the [one-bit rule](data/hidden.json) is

    1 → 126 (150) → 254 → 23 (150) → 1

Here the colour is obtained from the preceding odd state. Tag 0 denotes 105 and tag 1 denotes 150. The actor is the XOR of successive profile masks. No actor is 255. Across the entire solution there are 64 disjoint four-cycles, so the rule can run in both directions forever without a distinguished first transition. Restricting to successive odd visits yields exactly the same two-cycles as direct application of T_c. No claim is made that a controller is realized by the primitive algebra alone.

The hidden step is deliberately **not** a contact-preserving one-step response on the full bank. It uses an extra state space, stores data and preserves the requested map only upon return. Tests on intermediate states can separate these implementations. The previous [six-actor replacement](../last-global-bit/LAYERS.md) instead used a commuting set of externally callable actors.

[Native return checks](data/Returnshore2.obl) · [Native memory check](data/Memoryshore2.obl) · [Swift Core](data/Coreshore2.json) · [Two inert bits](data/Coreplain4.json). The native suites check every transition and direct two-step composition. Core uses the fixed matching and tries to recover the next public state from the even profile with subsets of the tag coordinates. The general lower bounds are the counting and matching arguments above.
