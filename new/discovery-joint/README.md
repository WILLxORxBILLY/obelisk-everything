# The joint minimax is exactly 25 operations

**Every exact adaptive controller has at least 16 signed states requiring both 19 or more readings and six or more turns on the same run.** One freshly synthesized controller achieves both bounds and has exactly 16 states at 25. In the original eight-actor model no 24-operation controller exists.

This settles the [remaining question from the adaptive frontier](../discovery-expend/REPEAT.md). The state is one stable member of the 4,320-state bank. Each scalar reading costs one, each original turn of the whole reader frame costs one, and the final frame need not be restored. All earlier answers, including signs, are available for steering. The theorem needs no prior, mean-cost assumption, depth cap, prescribed measurement order or supplied decision tree.

[Common-path proof](ADVERSARY.md) · [Short geometric proof](TWO.md) · [Concrete Lean instance](evidence/Joint.lean) · [Executable original controller](native/0/controller.json) · [Discovery bill](REPEAT.md) · [Vector figure](plate.svg)

![Joint adverse trace, first-hit delay, and the optional actor price curve](plate.png)

## Why 24 fails

1. Give an absent answer whenever some live support permits it. Otherwise give a compatible sign. A forced hit never removes a support. To fix the final support the controller must eliminate its fifteen neighbors. An absence eliminates at most one of them. Four independent hits are also required to fix the signs.
2. No three-turn word exposes every support. At least 192 signed states still see absence everywhere along any given prefix of that length. The first forced hit therefore requires at least four prior moves.
3. Two consecutive frames together expose at most three distinct grades on any support. A fourth independent sign requires at least two further moves after the first hit. This binds both costs to the same run. Each independent sign branches both ways, giving 16 adverse leaves.
4. The [fresh search](solve.py) meets the bounds. Its [original native trace](native/0/verify.log) includes states 928 and 957. Both yield the same first 24 ticks and differ only on the last sign. The [signed exclusion](direct.cpp) and [free-information relaxation](path.cpp) separately check the lower bound.

Consequently for **every coordinatewise nondecreasing cost of readings and turns**, the original worst-case optimum is that cost evaluated at (19,6). The universal lower bound supplies a single dominating run and the attaining program stays in the corresponding rectangle on all states. Linear prices r and t give 19r + 6t. The two [previous mean-optimal plans](../discovery-expend/SYNTHESIS.md) A and B also lie in that rectangle, so the joint guarantee need not sacrifice mean optimality. The fresh search here targets worst cost, without optimizing mean movement.

## Exactly what would buy one operation

The [menu theorem](MENU.md) classifies all 112 possible single charged additions. Nineteen reduce the minimax to **24** when the new move costs one. Even giving the player all 120 charged actors at unit price cannot reach 23. Each of the 19 effective extensions admits an optimal program with at most one new move per object.

| Hardware contract | Optimal worst operations | Minimum states needing extra actuation |
|---|---:|---:|
| Eight historical actors | 25 | None |
| Add grade 14, 39 or 49 at unit price | 24 | 576 of 4,320 |
| Grant all charged actors at unit price | 24 | 576 of 4,320 |

For any qualifying addition priced u ≥ t the sharp linear bill becomes **19r + min(6t, 4t + u)**. At twice the original move price, the advantage vanishes. [Activation proof and the other menus](ACTIVATION.md) · [Grade 14](native/14/controller.json) · [Grade 71](native/71/controller.json) · [Native checks and proof boundary](CHECKS.md)

## Deployment and replay

Use [dispatch.py](dispatch.py) with a loaded controller JSON, a move callback for zero-based actor indices and a read callback for zero-based slots. The grade menu begins 1,2,4,8,16,32,64,128. Only the corresponding extension supplies index 8. Start slots are 6,9,18,33,36,37,38,115,143,231 with zero reference sign. The caller returns 1 for absence and 0 or 2 for the two signs in the current frame. The controller retains the signed sequence. Conversion to the historical state index costs extra. [verify_clock.py](verify_clock.py) gives the exact reference implementation, including the frame update.

Use a full checkout with history on Linux x86-64. Tested with CPython 3.12.14, assertions enabled, GNU C++17 and libstdc++ 14.2, GNU tools, Lean 4.15.0, Swift and Cargo. Skip the build if the pinned engine and Core are already prepared.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-joint
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite"
bash verify.sh
python3 -B bill.py | diff -u bill.json -
```

[verify.sh](verify.sh) checks the manifest, replays 2,426 historical judgments with the documented [compatibility pass](../discovery-recursion/replay_port.py), compares all 583,200 coefficients and regenerates the exclusions, search outputs, conditional costs, Lean and native checks. The plot optionally uses Matplotlib 3.10.8 with DejaVu Sans.

```bash
p=$(mktemp -d)
OUT="$p" python3 -B plot.py
cmp plate.png "$p/plate.png"
cmp plate.svg "$p/plate.svg"
```
