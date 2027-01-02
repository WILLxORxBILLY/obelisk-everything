# The complete adaptive expenditure frontier

**398/135 turns is the unrestricted minimum mean.** Extra readings cannot buy any mean movement saving, even when readings are free and long paths are allowed. Every mean-optimal controller must finish by the sixth turn. Two distinct movement distributions attain the bound.

The experiment uses the original eight positive actors turning the ten readers together, an unchanged unknown among 4,320 signed states, exact scalar answers and no required return. Feedback can use all earlier answers, including their signs. There is no panel, motion word, sign-independent steering rule or deadline supplied to the lower-bound search. Means use the uniform bank.

| Quantity | Exact minimum | Attainment |
|---|---:|---|
| Mean readings | 23/2 | A, B, C, D |
| Worst readings | 19 | A, B, C, D |
| Mean turns | 398/135 | A, B |
| Worst turns | 6 | A, B |

For these four objectives the entire Pareto frontier is **one cost vector**. With price r per reading and t per turn, the optimal expected bill is 11.5r + (398/135)t for all nonnegative r and t. Against the [fixed minimum-width walk](../discovery-walk/README.md) the savings average 26.5 reads and 1,222/135 turns per object. The [previous conditional optimum](../discovery-feedback/MEAN.md) already attained the number. This work removes both conditions, derives the distributional alternatives, and synthesizes them from the original bank.

![Exact horizon bounds, movement options and forced reading law](plate.png)

## When individual turns have different prices

Count the states needing each successive turn. The first four counts for every efficient plan are 4,320, 4,320, 2,080 and 1,152. There are exactly four nondominated distributions, even allowing unbounded routes. Each admits a controller at both reading minima. These are all efficient deterministic combinations of mean reads, worst reads and the entire turn distribution under first-order stochastic dominance.

| Program | Turn 5 | Turn 6 | Turn 7 | Turn 8 | Mean turns |
|---|---:|---:|---:|---:|---:|
| [A](compiled/A/native/controller.json) | 640 | 224 | 0 | 0 | 2.94815 |
| [B](compiled/B/native/controller.json) | 576 | 288 | 0 | 0 | 2.94815 |
| [C](compiled/C/native/controller.json) | 576 | 256 | 128 | 0 | 2.97037 |
| [D](compiled/D/native/controller.json) | 576 | 256 | 64 | 32 | 2.96296 |

A and B exchange 64 fifth turns for 64 sixth turns. For arbitrary nonnegative marginal turn charges a,b,c,d at turns five through eight, compare **2a, 2b, b+4c, b+2c+d** in row order. Retain all minima. [Proof and native selector](PRICES.md) · [All four trees](evidence/trees.jsonl) · [Per-state costs](evidence/runs.json) · [Vector figure](plate.svg)

## Why this is conclusive

1. [Relaxed horizon proof](HORIZON.md). Give away every chart reading and reveal the identity for free after seven moves. Even this easier game costs 12,736 turns across the signed bank. Actual identification attains that total without the reveal. The [direct ternary calculation](RAW.md) uses no support quotient.
2. [Full tail proof](TAILS.md). Retain all incomparable count vectors. With nine charged turns every surviving minimum has zero ninth turn. Hence no continuation, however long, improves the set. This computation uses 7,138,074 cached signed subproblems.
3. [Fresh synthesis](SYNTHESIS.md). Restrict the next expenditure by both the open sign distinctions and the residual attainable turn counts. All four full signed lower-bound vectors have economical realizations. [Native executions](NATIVE.md) replay each actual response history.
4. [Rigidity](RIGID.md). Every minimum-mean reading policy has the same reading histogram. Exhaustion uses 25 canonical nonterminal membership games. It allows every grade, suppresses forced signs and treats all orderings consistent with equality.
5. [Lean](Frontier.lean) checks the general elimination rules, closure of the unbounded projection and price algebra. The large enumerations are executable proofs outside Lean. [Discovery cost, qualifications and handoff](REPEAT.md).

## Replay and deployment

Use Linux x86-64, CPython 3.12.14 with assertions, GNU C++17 (tested GCC 14.2 and libstdc++), GNU utilities and Lean 4.15.0. Use a checkout with history. The pinned engine build needs Cargo and Swift. Skip it if OBL and CORE already point to the verified original binaries. igraph is used for the additional histogram theorem. Matplotlib 3.10.8 and DejaVu Sans are optional for the plot.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-expend
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite"
python3 -m pip install igraph==0.11.9 texttable==1.7.8
bash verify.sh
python3 -B bill.py | diff -u bill.json -
p=$(mktemp -d)
OUT="$p" python3 -B plot.py
cmp plate.svg "$p/plate.svg"
cmp plate.png "$p/plate.png"
```

[verify.sh](verify.sh) checks historical hashes, replays 2,426 original judgments with the [model and product compatibility adapter](../discovery-recursion/replay_port.py), compares all 583,200 coefficient entries, regenerates both lower-bound routes, the four trees, compiled formulas, native receipts, price selector and Lean output. [Runtime and callback conventions](../discovery-feedback/README.md) apply separately to each controller linked above. Keep the signed answers for identification. Steering only needs presence and the clock.
