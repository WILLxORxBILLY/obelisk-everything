# Price the choice of policy as well as the policy

[Price calculation](choose.py) · [Native selection](selector/Prices.obl) · [All orderings](selector/orders.json) · [Lean](Frontier.lean) · [Axiom report](evidence/lean.log)

For linear mean prices r per read and t per turn, use **11.5r + (398/135)t**. A and B tie. For a movement penalty g, take a,b,c,d to be its nonnegative successive increments at turns five through eight. Omit the common first four terms and subtract the common bill 576a + 224b. Dividing the remaining bank totals by 32 gives the exact scores below.

| Policy | Score to minimize | An example of winning increments (a,b,c,d) |
|---|---|---|
| A | 2a | (1,4,2,2) |
| B | 2b | (4,1,2,2) |
| C | b + 4c | (5,5,1,4) |
| D | b + 2c + d | (5,5,1,1) |

The four programs also minimize both reading objectives. Thus no added nonnegative price on mean or worst readings can change this comparison. Charge any implementation overhead separately.

## What has to be learned to select

With the four scores available only by pairwise ternary comparisons, **three adaptive comparisons or six fixed comparisons** are necessary and sufficient to recover the full minimizing set. An adaptive tournament keeps all ties for the running minimum. Fewer than three comparisons on the all-equal history leave a disconnected comparison graph, allowing the components to move independently. A fixed menu omitting pair i,j cannot distinguish swapping the bottom two distinct scores at i,j. All of these orders really occur for positive increments. For any four ranks w,x,y,z from 0 through 3, take

    a = 40+4w,  b = 40+4x,  c = 10+2y−x,  d = 20+8z−2x−4y.

The resulting scores are 80 plus eight times the respective ranks. Thus there is no forced tie-breaker in this model. The source price function and these comparison costs are assumptions. This is a comparison bound, not a bound on arbitrary arithmetic reading the increments.

The original Swift finite Core finds a unique minimum of six fixed comparisons. The Rust reader checks covers and each deletion, derives a four-bit selector, and tests forced and free fibres. Running the resulting 336 nodes (149 changes) on all 75 weak orders recovers all 15 nonempty winner sets. The two binary indications for each comparison are functions of the same ternary observation.

## Proof boundary

Lean proves sound elimination under union and independent sums, the finite-to-infinite horizon argument, the linear price bound, the restrictions at equality and the price identities including the realization of every order. The game enumeration, graph isomorphism, translation of the original bank, solver output and executable controls are separate computations. The numerical tail inequalities are inputs to the Lean arithmetic lemmas. The previous [Lean five-turn obstruction](../discovery-feedback/GAME.md) is reused.
