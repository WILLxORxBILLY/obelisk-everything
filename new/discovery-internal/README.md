# Eight original actors suffice for 24N + 1 operations

The first identification costs at most **25 operations**. Every later one costs at most **24**, indefinitely, using the same eight historical actors. Keep the ten signed readers where they finish. Every turn needed to prepare the next identification is charged, including motion after the last informative answer.

This is exact for sequential access to N ≥ 1 arbitrary objects from the 4,320-state bank. Each object is stable until identified, and the last frame need not return home. The simultaneous worst-case optimum is **19N readings and 5N + 1 turns**. Even granting repeated cold starts a free fresh frame, this saves N − 1 operations. The earlier [25-operation theorem](../discovery-joint/README.md) still holds for one object. No ninth actuator, preloaded winning frame, extra sensor or free reset is involved.

[Common-path proof and discovery](STREAM.md) · [Lean scope](CHECKS.md) · [Signed transfer](SIGN.md) · [Resource bill](COST.md) · [Cross-session handoff](HANDOFF.md)

![Discovery by successive elimination of frames and the complete warm transition matrix](plate.png)

[Vector figure](plate.svg) · [Source counts](evidence/mean.json) · [Figure generator](plot.py)

## How the reduction works

An identification solves two demands at once. It separates every still-compatible signed state and leaves readers capable of doing it again. Requiring this of every outcome eliminates 10,464 of the 12,096 reader charts. All 1,632 survivors can sustain the five-turn cap, even after reinstating a 19-read allowance. A smaller closed system uses 696 warm charts and 15 warm templates. The remaining 16th template starts from the historical readers. At each identification the controller also attains the minimum uniform mean of 11.5 readings.

[Anonymous presentation theorem](BARE.md) gives a second reduction. With the original basis actions supplied as permutation tables, their eight movement bits determine the unsigned algebra directly, without building 120 conjugates. Seven complete maps cannot identify zero. The reconstruction regenerates the unsigned input to the search byte for byte, with the historical reader mark supplied. An equivariant choice of a viable frame requires 24 possible marks. A deterministic policy as well as a frame requires 48. The difference is one orientation bit.

[Two live writes](EDIT.md) solve the separate setup question for hardware that permits modification of the actors. Of 432 new rosters at distance two, 18 admit the saving. All 18 pass signed replay. The [native compiler](native/compile.log) converts the first into a 24-tick circuit using Core repair and the original language. This route retains a fresh-reader requirement. The perpetual controller above keeps the roster fixed instead.

## Run the instrument

Load the verified [little-endian image](evidence/packed.bin) with [dispatch.h](dispatch.h). Retain one actors::State per physical instrument across calls. Initialize it once at the historical sorted positive slots 6, 9, 18, 33, 36, 37, 38, 115, 143, 231. A device provides move(i) for the original actor of grade 2^i and read(k) for a physical slot returning 0, 1 or 2 for negative, absent or positive. Each call returns the historical state index. Slots and actor indices are zero-based. See the [instrument and examples](test.cpp). Corrupted images, lost orientation and observation noise are outside this exact model.

## Reproduce

Use a checkout with Git history, GCC and libstdc++ 14, CPython 3.12 with assertions, GNU tools, Lean 4.15.0, Swift and Cargo. The original engine build can be reused. The optional figure uses Matplotlib 3.10.8 with DejaVu Sans.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-internal
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite"
bash verify.sh
p=$(mktemp -d)
OUT="$p" python3 -B plot.py
cmp plate.png "$p/plate.png"
cmp plate.svg "$p/plate.svg"
```

[Replay](verify.sh) verifies the manifest, historical judgments, bank regeneration, register search, fixed point, two complete controllers, Lean, sign transport, runtime image, anonymous reconstruction, exact means and native clock. New timing samples go to the printed temporary directory. The saved measurements are historical observations.
