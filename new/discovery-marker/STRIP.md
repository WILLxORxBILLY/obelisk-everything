# Remove the support price and the terminal restriction

[Elimination](strip.py) · [All alternatives](strip/orders.json) · [Native discovery cases](strip/Policy.obl) · [Swift repair](strip/core.json)

The [previous derivation](SYMMETRY.md) asked for Q to vanish on terminal rows and minimized the number of rows it marks. Drop both choices. Keep a reversible increment Q(history) AND membership(committed letter, L), zero on E, invariant under root-preserving renaming. The initial bit is zero. The marker is omitted from L without loss because its actual increment is required to be zero. No condition on the value of Q at a terminal is imposed in generation.

## Elimination without a scalar price

First consider mathematical sufficiency for the signed returns alone. A component with zero contribution to every terminal is removable. On the remaining components solve the linear system directly over the binary field. Each kernel vector doubles the affine solution family. Discard solutions whose selected components strictly contain a sufficient proper subset. These are inclusion minima for a fixed L before testing circuit availability. This is a partial order on demands, with no weights, list of circuit factors or preferred role.

| Letter set | Productive components | Rank | Solutions after dropping null components | Inclusion minima |
|---|---:|---:|---:|---:|
| Initial pair | 17 | 11 | 64 | 28 |
| Outside pair | 14 | 10 | 16 | 6 |
| All active | 0 | 0 | 0 | 0 |
| Empty | 0 | 0 | 0 | 0 |

The zero columns for all-active follow from the two four-step blocks separated by E. In each block every selected edge lies in one connected component and the total parity along it vanishes. Linear elimination tests **80 solutions** across two consistent systems. The component generator derives signs from transported points. The independent [earlier dynamic program](symmetric.py) is used only for comparison.

## Turn force back on the choices

Take the 34 surviving possibilities as native cases. Construct two observations.

1. Can both the current accumulator and Q be read by XOR of pre-dispatch wires of the 208-product circuit? This is tested by exact elimination on the 231-state promise, without new state features.
2. Is Q zero at every terminal? This excludes using the terminal row of the corrective predicate.

Only three pass the first test. Their support sizes are 32, 71 and 40. Only six pass the second. Their intersection has **exactly one** element. It is the same outside-pair solution as before. No scalar price is needed to distinguish it. Native force finds ambiguity for each test alone, covers refutes both omissions and derive succeeds jointly. Swift minimum repair needs both of these two probes. The generator computes membership of each case in each set. The combination by conjunction is the declared joint requirement.

If terminal access really is unconstrained, three remain for this fixed circuit and form of minimality. Even the smaller solution of size 32 is feasible. Thus the early restriction is consequential. The 34 are not a count of all implementations, or even all solutions after imposing other constraints before minimization. Requiring an inclusion-minimal correction, giving the controller its word family, choosing a circuit language and requiring any signed answer at all are assumptions.

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B strip.py route invariant
diff -r strip "$tmp"
```

Use the [pinned environment](HISTORY.md) with the routed and invariant evidence. CPython 3.12.14, exit 0.
