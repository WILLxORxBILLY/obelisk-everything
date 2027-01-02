# Vacuum, Thermodynamics and Continuum · VII
## One run, one end

[Animated atlas](atlas.html) · [Vector plate](local.svg) · [Sibling handoff](HANDOFF.md) · [Source ledger](SOURCES.md) · [Complete ZIP](local.zip)

**One extra surviving distinction forces an entire multiplication law at minimum size.** The test uses a fixed suffix of ordinary appends. It specifies no doubled inputs, rejection policy, sign, preferred order, quadratic form or second history.

![Signed word orbit, delay and a pair of returns](local.svg)

### What replaces the three earlier premises

| Previous demand | What suffices now | Boundary |
|---|---|---|
| Unmarked repetition | [A single finite suffix](FINITE.md) visits all directed arcs of the grade cube. Some equal-grade pair remains distinct after that suffix. The record supports the shortest letterwise spellings of frame changes. | The [minimum theorem](THEOREM.md) forces the square on every word. It gives no mechanism that sends a word twice. |
| Rejection of nonclosed inputs | One spatial comparison and the permitted frame changes separate every grade. | Zero-grade recognition is available. Execution of a rejection remains an F12 choice. |
| Independent comparison histories | [One causal rule](TIME.md) acts repeatedly on a single tape. Only the last comparison is read. | The clock, access to adjacent operands and future stopping options are substantive. A constant rule loses the past. |

At J8 the fixed suffix has 2,048 letters. An image size of 256 admits an XOR recorder. Requiring **at least 257 after that suffix** forces 512 reachable states and the exact signed quotient at minimum. A machine with 257 reachable states before the suffix can still lose every distinction in one step. Even a split at all 256 grades can fail. Both countermodels are explicit.

Write $Z$ for the common exchange flip. Every minimum has $A_i^2=Z$ and $A_i A_j=Z A_j A_i$ for distinct letters. A frame change twice adds $B(e_j,x)$ to the hidden bit. Thus the grade involution acquires a four-step lift. This conclusion is about re-expressing a word, independently of its physical scheduling.

### One run and the cost of a missing hit

For 18 accepted hits from 85 to 85, use disagreement with the grade three places back. The first tape position is time 1. Earlier inputs are padded by zero. Allow repeated passes and stop after a common continuation of any permitted length. The counts below use the complete spatial tests of the time theorem.

| Maximum extra hits | Time rank | Distinct answer classes | Fixed bits |
|---:|---:|---:|---:|
| 0 | 5 | 1,783,278 | 21 |
| 1 | 11 | 2,068,468,024 | 31 |
| 2 | 17 | 207,251,920,759 | 38 |

For adjacent disagreement the first 17 passes already suffice at the original stop. [Three native probes](READINGS.md) recover the path from 51 binary answers. With exactly 17 independent time rows every fixed design needs at least 51 such scalar answers. Delete any one of the exhibited answers and a pair of legal returns becomes indistinguishable. The atlas animates each such pair. The 38-bit storage minimum, 51 restricted readings, 18 hit preparations and circuit work have different units.

The original register still allows pure XOR, an endpoint-only recorder, a source that never repeats and a controller that reports nonclosure without rejecting it. No outcome inside the two formulations selects a physical vacuum or fixes an energy or time unit. The [dimensional and measure ledgers](../LEDGERS.md) remain applicable.

### Reproduce

From an extracted ZIP root run

```sh
sha256sum --quiet -c MANIFEST.sha256
cd local
bash check.sh ../inputs ../check-out > ../run.txt
cmp Replay.txt ../run.txt
python3 test_atlas.py > ../visual.txt
cmp Atlas-check.txt ../visual.txt
python3 bundle.py ../inputs ../check-out/local.zip
```

Compare the archive digest with [ZIP.sha256](ZIP.sha256) in the repository. The archive contains all seven studies, staged native inputs and proofs, omitting nested delivery ZIPs and their external digests. In a checkout use [stage.sh](../stage.sh) with the earlier pins. The atlas runs offline. The test script uses Chromium on PATH.

Checked on Linux with GNU coreutils, Bash, Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, z3-solver 4.13.4.0, Lean 4.19.0 Std, Rust/Cargo 1.85.1, Playwright 1.62.0 and Chromium. Graphic bytes depend on fonts and versions. Cargo needs locked crates cached or registry access. See [replay](Replay.txt) and [browser checks](Atlas-check.txt). Only the negative native control exits 2 at judgment index 1. All remaining checks exit zero. [Seven Lean components](Tables.lean) have no holes. General proofs and finite tests are distinguished in the [ledger](SOURCES.md).
