# 4 · A perfect reading of the live signal can lose the count of successes

## What is forced

In the binary [signal theorem](SIGNAL.md) take all services available, M≤log g, and the greedy cap rule. Freeze immediately after the k-th root service. Ask for m, the number of expansions. Give the observer k, the exact terminal radius and even the entire **seed** event ideal. Hide attenuation amounts, transient controls and the chronological hit log. The initial radius is known. Fault-free decoded observations are meant. Define

    L = log(g/b),    W_k = Σ λ_d (k−1−b_d)₊     for k≥1.
    N_k = 1 + floor(W_k/L).

Then the largest number of m values at an identical observation is **exactly N_k**. The minimum supplementary alphabet with the gate's accumulated parity already present is **ceil(N_k/2)**. These are sharp even if the reader also knows the entire seed schedule, since the collisions are possible on one fixed schedule. A reader with only k and radius has the same worst case. For a fixed schedule replace W_k by the sum of the individual loss budgets on that schedule. No randomness is assumed.

## Supplied observations and derivation

Use z=−log R and B=log(1/b). At completed root cuts z lies in [0,L). Indeed it starts there. Between cuts the log loss δ is in [0,M]. Thus z+δ<L+log g. The next service adds B and subtracts L exactly when z+δ≥log g. This yields the representative in [0,L), including ties. In particular

    z_k = z₀+kB+E−mL,

where E is total realized log loss. At the fixed schedule every E from zero to its cost W is attainable by distributing it across the independent closed intervals, without changing the seed. At a fixed z_k the compatible m therefore form a consecutive interval of integers with at most 1+floor(W/L) members. Take E=0,L,2L,…,floor(W/L)L to attain them at one radius. By [the event bound](WINDOWS.md) the largest W through service k is W_k, attained by completing the upper vector at k−1 and firing the root. This argument uses the prior crossing, never a fictitious free radius read inside the F18 operation.

## Minimum repair and actual history

A supplementary counter modulo N_k separates each such interval. With parity already delivered, keep floor(m/2) modulo ceil(N_k/2), advancing when a positive hit changes parity from one to zero. The two fields determine m modulo twice that alphabet size. The worst fibre has a parity class that large, proving necessity. This is an online construction for a known horizon k. For every nonzero leakage budget W_k diverges as k grows, so no fixed finite supplementary state can answer all horizons under the same contract. With finite M and S>0, W_k=kS+O(1), hence the missing information grows as log₂ k+O(1) bits. If every loss is measured or fixed by authenticated counts, E is known and the equation instead identifies m exactly.

For a dense seed the [previous root inversion](../observable-act/regeneration/CLOCK.md) needs k+3 phase probes in the unrestricted frozen-prefix minimax problem. It remains a valid upper bound here. On a ray read the phase of the root and each successive even position. If even phases differ inspect the midpoint. Two up edges pin a virgin endpoint, two down edges count a drop, equal phases mean neither. For j advances and r drops before termination k=j+r. Convert u parity at d by XOR with floor(d/2) mod two first. The old lower bound need not hold when the cut or radius supplies additional evidence. k counts completed visits, m counts expansions and neither names the order of the seed events.

### A collision surviving even the restored controls

Take g=200/21 and only the first site of the right ray attenuating, by at most a factor two. This site acts exactly once between successive root visits. At visit 12 compare these executions on the **same** seed history.

| Loss divisors after the first service | Middle hits | Expansions |
|---|---|---:|
| All eleven equal one | 000100100100 | 3 |
| 2,2,2,2,25/16 repeated twice, then 1 | 001010101010 | 5 |

The extra attenuation divisor is 625 and two extra expansions supply (g/b)²=625. Both end with the same availability and cap bits, signed positive radius on the reference ray, restored control grades and T=209. At visit 26 the same block idea supplies six counts on one radius. [Native collision and ordinal reconstruction](data/Meter.obl) · [Core](data/meter.core.json) · [Lean interval arithmetic](Meter.lean). Including a chronological receipt changes the observation.

## Next reduction and combined replay

[compose.py](compose.py) runs the actual seed rule and computes each return from the middle F18 hit, using exact squared radii. It starts the seed with one erroneous bit per resident and disturbs each new seed write. Before **each** of the three contacts it flips two coordinates per gate resident and repairs by the stored F18 paths, conditional on the correct role and stage. It recovers k from actual phases at every visit, compares the accumulator to the realized hit count and checks the spacing-three bound. [288 visits](data/combined.json) cover 9,908 productive seed acts and 5,563 productive repair turns. Seed visits serialize the local service. They do not count individual micro-operations as further seed acts or leak events. The gain commands use the exact factors audited in scale.py. Faulty sensing, dropped actuation, disruption inside a repair, or a hidden exchange between occupants are outside this demonstration.
