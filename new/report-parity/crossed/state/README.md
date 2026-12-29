# The result under the framework's own retained-meaning view

The comparison-bit experiment in the [first result](../README.md) uses a chosen trace display. Here **even that bit is unnecessary**. Use the framework branch's [Step 83](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9e2ebc5e9f491490d55e74263c7b9d357b3c11b7/framework-20261223/CHAIN.md#L285) reading of an act as making and retaining a product, [Step 94](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9e2ebc5e9f491490d55e74263c7b9d357b3c11b7/framework-20261223/CHAIN.md#L404) on how the record is kept and [Step 97](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9e2ebc5e9f491490d55e74263c7b9d357b3c11b7/framework-20261223/CHAIN.md#L438) on the least view. The proofs import the unchanged [State.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9e2ebc5e9f491490d55e74263c7b9d357b3c11b7/framework-20261223/checks/lincoln/state/State.lean#L11), including its actual definitions of legal continuation, addition, observable state and equality of futures. `State.state_is_which` already proves that the future state is precisely which meanings are present.

This reading is important because it does not consult a clock, a hidden sign, an order log or a new probe. A view that exposes only the last target and one that exposes the current set of meanings ask different questions.

## Two constructions with all four target comparisons positive

Start with $X=XI$, $Y=ZZ$, $A=IX$ and $D=ZI$. The positive seed comparisons form the path $D-X-Y-A$. Take $Y$ as target. The actors $X,A$ are silent to each other, so F19 interchanges their order. Each route makes exactly two new meanings.

| Route | Retained intermediate | Final product | Intermediate compared with D | Active unordered pairs at end |
|---|---|---|---:|---:|
| X then A | $X+Y$ | $X+Y+A$ | 1 | 11 |
| A then X | $Y+A$ | $X+Y+A$ | 0 | 10 |

Each end contains six distinct meanings. The worlds differ by **one undirected comparison**, so no renaming can identify their internal comparison tables. This is minimal nonzero disagreement between symmetric, self-silent tables. It also changes which next comparisons can fire. The two intermediate meanings differ by $X+A$, silent to $X,Y,A$ and the common endpoint. With just these three seeds, every probe in their span misses this difference. A fourth, already present $D$ witnesses it. For four positive target steps the actors must be silent to each other, so this argument applies to every such pair of routes. This minimality concerns internal comparison tables with equal-length, fully active target paths.

## With a positive actor crossing, three seeds suffice

Use the same $X,Y,A$ and take $X$ as target. The two actors $Y,A$ now compare positively. On the left, make $X+Y$ and then $X+Y+A$. On the right $T_A X=X$ and preparing the actor $T_A Y$ makes $Y+A$. Using it on $X$ makes the same endpoint. Both histories have exactly two positive acts, including preparation. The retained sets differ. [Persistence.three_seeds](Persistence.lean) proves this for any three distinct meanings forming this path. A two-meaning start can never fail the active-input test below. In this three-seed example, retaining the set of **specified meanings** matters. The fourth seed in the first example removes even that reliance on names.

## Exact criterion for any starting world

Let $W$ be the meanings present. Choose $x,y,a\in W$ with $B(x,y)=1$ as in the original active maker question. Form
$P=T_y x$, $U=T_a x$, $V=T_a y$ and $E=T_a P=T_V U$.
The left computation uses the two target steps. The right computes both inputs $U,V$ of the final step and then that step. Only positive comparisons count as acts. Silence simply reuses a present input. [Retained.valid](Retained.lean) proves both histories satisfy `State.Can`. For every update satisfying `State.Adds`, their future states agree exactly when

$$ W\cup\{P,E\}=W\cup\{U,V,E\}.$$

**Theorem.** The following guarantees for $W$ are equivalent.

1. Every such crossing preserves the future state.
2. Every such crossing with $B(y,a)=1$ preserves the future state.
3. Every positive pair with a missing sum is an isolated two-vertex component of the comparison graph.
4. Every such crossing after every possible legal prefix preserves the future state.
5. After **each possible single firing**, every square with all four target comparisons positive preserves the future state. This includes a firing whose output was already present.

For necessity take a missing $y+a$ and a third neighbour $x$ of $y$. The right has $y+a$. This cannot be $P$ because $x\ne a$. It cannot be $E$ because undoing $T_a$ would give $y=T_y x$ despite the positive comparison. For sufficiency, whenever an actor meets a pair without repeating a member, the isolation condition forces the needed sums to be present already. If both actors are silent to the other inputs the common product suffices. [Retained.exact_test](Retained.lean) handles all coincidences as well.

Adding a missing sum can only complete an isolated pair to a closed triangle. Bilinearity keeps this triangle silent to every outsider. This proves persistence by induction in [Persistence](Persistence.lean). For the single-firing converse, first retain $d=x+y$ in the missing-sum example. It cannot equal $y+a$. Use target $y$ with actors $a$ and $x$ if they are silent, or $a$ and $d$ otherwise. These actors are distinct and silent to each other. The four target steps are positive, and the square would require $y+a$ already present. See [Active.one_step](Active.lean).

The [15-profile census](CENSUS.md) checks all 32,768 sets. Exactly **593** satisfy the theorem. Checking four positive target steps only at the current world instead admits **749**. Waiting for a strictly new product and testing only afterwards is weaker still.

## Scope

These are comparisons of two legal construction histories before selection. They do not imply that an autonomous law picks one, that simultaneous closure prefers one, or that their final closures differ. The test starts with a positive input pair. A silent input pair can create extra actor-preparation work on one side and lies outside this equivalence. If a crossed actor is already offered without retaining its preparation, the retained-set formula can change. The criterion is independent of multiplicities and of how repeated derivations are named.

[All initial comparisons](SILENT.md) gives the exact criterion if the first comparison may be silent and both inputs are still prepared. Only 263 sets pass.

## The bare pair

With the original `Start.two`, the first positive act fills `Start.three`. The latter is closed. [Bare.least](Bare.lean) proves equality in the all-triples test after every legal prefix. The four-input construction above uses a larger start. See [the live branch comparison](../live/README.md) for what remains true on charged words.
