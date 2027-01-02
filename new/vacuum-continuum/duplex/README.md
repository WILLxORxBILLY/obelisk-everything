# Vacuum, Thermodynamics and Continuum · IX
## The eight turns

[Animated atlas](atlas.html) · [Vector plate](duplex.svg) · [Source and cost ledger](SOURCES.md) · [Handoff](HANDOFF.md) · [Complete archive](duplex.zip)

**One ordinary comparison before and after the eight original port turns decides charge on all 256 grades.** No internal gate observation is needed. The proof uses the actual positive-production panel and the native turn operation. The original order is supplied, and its combined map $T$ satisfies

$$T^2+T+I=0,\qquad Q(x)=B(x,Tx).$$

Eight turns are necessary in this direct comparison class. Of 40,320 orders, 7,296 work directly, giving 38 distinct maps. Every order permits a second route by solving for the input that produces a specified total change. This also gives a directed comparison with the correct square and exchange law. [Sweep theorem](SWEEP.md).

![Direct charge results and exact repair thresholds](duplex.svg)

### The three questions from VIII

| Earlier choice | Result | Residual assumption or obstruction |
|---|---|---|
| Observe the first phase | [Ordinary comparison](SWEEP.md) supplies the signed response without a transient sensor. Independently, the [minimum reusable two-order table](RECIPROCAL.md) forces XOR and a directed split of ordinary F8. | Reversing orientation preserves the undirected result. F12 allows a device to return only that result. |
| Minimize a linear bypass | [Six delayed neutral tests](DELAY.md) force its disappearance at four products, even against adaptive selection of the tests. Each omitted test has a countermodel. | Static product price alone cannot choose between tied circuits. The tests compare pulse responses when one input is neutral. |
| Choose an end-relative clock | [Serial composition](DELAY.md) forces position addition. A response at the current tick pairs earlier positions whose indices sum to that tick. No periodic lookup or exceptional pulse pattern is needed. | Linear composition of delayed responses and the request for the current coefficient are added. Pointwise evaluation also obeys ordinary scalar Obelisk. |

### A finite geometry and two measurement bounds

The successful sweep makes the existing 256 grades a four-dimensional space over the four-element field. There are 40 charged and 45 silent scalar lines. The 38 maps give 19 inverse pairs. Their charge readings cannot distinguish the orientation. Seven fixed scalar tests or six adaptive tests determine the action in this family. [Proof, exact sensor class and decision tree](FOUR.md).

On the 18-hit returns to 85 the single response now distinguishes all 207,251,920,759 histories using five repeated-edge futures and at most 17 extra hits. Both bounds are sharp in their stated classes. On four-hit returns, repeating edges 2 through 5 leaves 105 classes. Adding edge 1 gives all 109. The [native counterexample](data/Lost.obl) pairs 3322 and 4422. [History theorem](FUTURES.md).

These are capabilities of specified computations. The original algorithm does not enact the program, select a preferred port orientation, require a device to expose a particular output, or assign seconds to a formal delay. The results do not identify a physical vacuum or put a probability law on the grades.

### Reproduce

From the extracted ZIP root run

```sh
sha256sum --quiet -c MANIFEST.sha256
cd duplex
bash check.sh ../inputs ../check-out > ../run.txt
cmp Replay.txt ../run.txt
python3 test_atlas.py > ../visual.txt
cmp Atlas-check.txt ../visual.txt
python3 bundle.py ../inputs ../check-out/duplex.zip
```

Compare the digest with [ZIP.sha256](ZIP.sha256) in the checkout. The archive includes all nine studies with relative layout preserved and the staged native inputs. Nested ZIP files and external digests are omitted. In a git checkout use [stage.sh](../stage.sh) with the earlier pins or the extracted inputs. The atlas runs offline.

Tested on Linux with GNU coreutils, Bash, Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, Rust/Cargo 1.85.1, Lean 4.19.0 Std, Playwright 1.62.0 and Chromium on PATH. Cargo needs cached locked dependencies or registry access. Versions and fonts affect graphic bytes. Fourteen native programs run twice. Only the deliberate negative control exits 2 at judgment index 1. Eleven [Lean components](Roles.lean) checked without holes. The general theorems have written proofs and explicitly bounded computational assistance. [Replay](Replay.txt) · [UI checks](Atlas-check.txt).
