# Three bits saved by two AND gates

Take five lower and five upper points, every lower below every upper. Translate the common ideal containing just the lower points to zero by XOR. The reachable vectors are then the two coordinate subspaces (u,0) and (0,v) of five bits each. There are 63 distinct inputs. Every ten-bit difference occurs. An injective affine record therefore needs all ten bits.

The new TwoFlags.lean construction in the parallel main-thread revision outputs u XOR v and two auxiliary bits. In its coordinate order x,y,z,w,t, write primes for v coordinates. Compute

    g = (y XOR z′) AND NOT(x XOR w′)
    h = (g XOR x XOR w) AND NOT(t XOR z′)
    flags = (g XOR x, h XOR t).

It separates both sides at each nonzero shared value. See checks.py for a separate evaluation on all 63 inputs and the ten-bit difference set.

## A direct lower bound for the seven-bit output

Suppose a seven-output encoder uses at most one AND with XOR and constants free. Its output is Lx XOR c XOR v g(x), for a linear map L, fixed vectors c and v, and one polynomial g of degree at most two. The kernel of L contains a three-dimensional subspace U. For every nonzero k = (a,b) in U, (a,0) and (0,b) are distinct legal states with equal linear outputs. Injectivity forces g(a,0) XOR g(0,b) = 1. At zero this expression vanishes. On three linear coordinates for U this is a polynomial of degree at most two with seven ones. Each monomial of degree at most two has even weight on the three-cube, so the whole polynomial has even weight. Contradiction.

Thus two gates are optimal for the seven-bit output, even without requiring the first five output coordinates to be the indicated XOR. This lower bound is a written argument. The local Lean source proves injectivity of the given construction. The general information minimum is six bits, since 32 < 63 ≤ 64. This direct argument covers seven bits. A separate missing-word parity proof in the main thread settles six bits at four AND gates. See R73 and its source gates.md.
