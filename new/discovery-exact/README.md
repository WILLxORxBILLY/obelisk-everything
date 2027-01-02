# Exact movement under 24 operations

**2.8913224024236546 mean turns** is the optimum on the historical signed bank. An optimal controller needs a warm peak of **eight turns**. At this movement optimum, the least possible mean reading count is **11.500031588208754**. One paid controller attains all three numbers. The displayed values are rounded.

[Exact movement fraction](evidence/final.cost) · [Exact read fraction](evidence/invariant.log) · [Proof](THEOREM.md) · [Forced occupation and peak](GLOBAL.md) · [Controller image](evidence/packed.bin) · [Costs](COST.md) · [Handoff](HANDOFF.md)

![Bound closure, forced deferral and the joint expenditure distribution](plate.png)

The contract is one fresh, independent uniform member of 4,320 signed objects per trial. Identify it exactly before beginning the next. Keep the physical signed frame. One slot observation or one joint actor turn costs one operation. The first trial has 25 operations. Each warm trial has 24, including positioning for handoff. Both caps hold on every input. There is no separate turn deadline or prescribed order of observations.

The [previous bracket](../discovery-budget/BOUND.md) was 2.867179448 to 2.902100955. The new proof raises the floor by 0.024142955 turns and improves the feasible controller by 0.010778553. The optimum refers to the limiting expected mean. A faster CPU implementation is a separate question.

## Why the proof closes

1. [Charge the first visible frame](PREFIX.md). The all-absence path forces a three-turn covering word. A shortest-path calculation removes the previous finite horizon.
2. [Account for observations deliberately left unread](CUT.md). At four exceptional starts replay the possible surviving sets when the third movement occurs. These sets allow every legal reading order.
3. [Match prices to paid trees](THEOREM.md). The original finite Obelisk core repairs the 267 release decisions. Its probes drive the final controller. The original language checks the derived circuits. Exact integer optimization and the signed simulator check opposite sides of the bound.
4. [Force the price of equality](RIGIDITY.md). At types 759 and 2062 every tight policy leaves 60 supports, including 36 it could have detected sooner. The resulting extra misses are compulsory.
5. [Recover the recurrent matrix](GLOBAL.md). Propagating guaranteed exit counts through every tied movement proves that no optimal long-run policy can avoid those starts.

## Reproduce

Use a Git checkout with the pinned history, GCC 14, GMP C++ headers, Python 3.12 with assertions, Bash, GNU tools, Lean 4.15.0, Swift and Cargo. The engine build is reusable. The figure uses Matplotlib 3.10.8, DejaVu Sans and NumPy. Run from this directory. Allow about 10 GiB of free memory for optional full discovery.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite"
log=$(mktemp)
set -o pipefail
bash verify.sh | tee "$log"
export OUT=$(head -1 "$log")
bash rigidity.sh
PYTHONPATH=.:../discovery-budget:../discovery-average:../discovery-internal:../discovery-joint:../discovery-feedback:../discovery-37:../force-discovery \
  python3 -B independent.py "$OUT/ports/LocalGeometry0.obl" | diff -u evidence/independent.log -
python3 -B plot.py
cmp plate.png "$OUT/plate.png"
cmp plate.svg "$OUT/plate.svg"
```

The default [replay](verify.sh) accepts the proposed price vector and release partitions as hints and must prove both optimality and attainment from scratch. It reruns the signed system, native repairs, exact comparison at all 89 starts, Lean and the packed controller. Use `DISCOVER=1 bash verify.sh` in place of the default command to regenerate the initial relaxation and four improvement rounds as well. [rigidity.sh](rigidity.sh) uses the printed directory for the additional peak and reading theorems. Timing samples vary. All scientific checks use exact integers or rational numbers. The [manifest](SHA256SUMS) authenticates the recorded artifacts relative to the Git commit.
