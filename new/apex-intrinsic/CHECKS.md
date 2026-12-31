# Replay and evidence

[Main proof](README.md) · [Run output](evidence/replay.txt) · [SHA-256 inventory](SHA256SUMS)

The only project changes are under `new/apex-intrinsic` on a branch from `d92abba426b55635cc47e15e88d22c280556e9bf`. No other research branch or archive is merged. All links below are pinned.

## What was checked

| Layer | Input and command | Result |
|---|---|---|
| Independent proof | [README](README.md) ``2–5 | Eigenvalue proof of the sign, germ criterion, countermodels, asymptotics, solver and readout bounds. |
| Arithmetic | CPython 3.12.14, `python3 verify.py` | Exit 0. Exact fractions. Independent endpoint following and matrix transport on 714 ordered triples across banks of 3–6 directions. Exhaustion of 64 intertwiners' edge-data pairs, 4,096 public-head menus, 64 unmarked menus, 112 arity controls, 240 partition/demand combinations. |
| Symbolic | SymPy 1.14.0, `python3 algebra.py` | Exit 0. Rational identities, gap, leading constants, weighted defect, parameter substitution and recurrence. |
| Formal | Lean 4.36.0, commit `611c117`, `lean Seam.lean` | Exit 0. Eight declarations audited by `#print axioms`. No axiom dependencies or proof placeholders in those declarations. Imports Std. No claim of a formal real-analysis or physical law proof. |
| Native | Rust and Cargo 1.90.0, `cargo build --locked`, `python3 native_check.py "$B" "$ORIGIN_CONTROLS"` | Build and harness exit 0. Both `check` and `run` on seven new .obl files and five pinned Origin files. 80 new and 73 earlier proof/refutation judgments. Two additional intentional failures checked for exact cause and exit 2. |
| Browser | Playwright 1.62.0, Chromium 156.0.8078.79, `python3 browser_check.py` | Exit 0. Loaded standalone document into an offline context. Five widths from 320 to 1120 pixels, three panels, light and dark, 54 exact threshold comparisons on both sides, 16 response combinations, four partitions. |
| Plates | Matplotlib 3.10.8, `python3 plates.py` | Exit 0. Two print-size plates in PNG and SVG. Precision costs are computed with fractions. The interactive trace uses real logs for the curves, exact BigInt comparisons for every selected threshold and the Python implementation for independent validation. |

The new Rust checks use the actual collected 32-word compiler and interpreter with the archive's documented **replacement** for the unavailable original `obelisk-core`. This is a qualified native replay. The stand-in supplies Space and receipt functions. It is not the original v8 core. The script pins exact tree IDs before extracting into a fresh directory and uses the archived Cargo.lock. No old Python statement evaluator is used here. The only Lean audit claimed here concerns the new `Seam.lean` declarations. The earlier source theorems are credited below.

The interface controls matter. The Rust engine accepts `reuse` on the permission mismatch in [Geometry](native/Geometry.obl) but rejects `compile` with that partial action in [Partial](native/Partial.obl.reject). `compile` results in [Projection](native/Projection.obl) use total transforms. The graph calculation treats refusals as observable independently of what `compile` supports. [Zero](native/Zero.obl.reject) checks the one-ended line rejection, not a zero matrix evaluation. A receipt, all executable bindings and a complete audit trail generally reveal more than the stipulated cut.

## Reproduce

To read the experiment locally open `index.html`. The plots need no remote resources. The proof, formal, symbolic, browser and plate files are independent of the large collection. For native replay, use a clone containing the consolidated base or prepare one as below. Commands use Bash.

```bash
# From the directory containing this report. Supply installed lean, cargo, rustc and python3 on PATH.
python3 -m pip install sympy==1.14.0 matplotlib==3.10.8 playwright==1.62.0
sha256sum -c SHA256SUMS
python3 verify.py
python3 algebra.py
lean Seam.lean

# If inside the full repository, repo=$(git rev-parse --show-toplevel) also works.
work=$(mktemp -d "$PWD/../replay.XXXXXXXX")
repo="$work/source"
git clone --no-checkout --depth=1 --filter=blob:none --single-branch \
  -b codex/consolidated-20261228 https://github.com/WILLxORxBILLY/obelisk-everything.git "$repo"
base=d92abba426b55635cc47e15e88d22c280556e9bf
git -C "$repo" fetch --depth=1 --filter=blob:none origin "$base"
bash native-build.sh "$work/native" "$repo"
export B="$work/native/w/fundamental/rust/target/debug/obelisk-lang"
origin=18ed17433f9b8374c7626f80cf6386f1b56866ca
git -C "$repo" fetch --depth=1 --filter=blob:none origin "$origin"
export ORIGIN_CONTROLS="$work/source-controls"
mkdir -p "$ORIGIN_CONTROLS"
git -C "$repo" archive "$origin:new/relational-origin/junction" \
  Arity.obl Bypass.obl Contact.obl Trap.obl Live.obl | tar -xf - -C "$ORIGIN_CONTROLS"
# Set CHROMIUM to another executable if needed. Omit CHECK_UI to skip browser tests.
export CHROMIUM=/usr/bin/chromium
export CHECK_UI=1
bash replay.sh
```

A user already holding the built native interpreter can supply `B` and omit `ORIGIN_CONTROLS` to test just the new programs. The attached archive is a research checkpoint. The original interpreter, toolchains and reference repositories are not redistributed in it.

## Pinned evidence and scope

* **Rules.** [Framework 83, corrected 85 and 87](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/framework-20261223/STATUS.tsv#L137-L143), [F12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md), [F15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md), [F18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md), [F19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md), [F20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md), [F21](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md), [F22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md). No firing law or silent pooling is imported. Step 83's least-added-distinction setting does not mandate removing operands. Explicit observations and execution rights are part of this experiment.
* **Geometry.** [Primitives](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Primitives.lean#L27-L66), [Apex](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Apex.lean#L21-L35), [Contraction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Contraction.lean#L27-L45), [cell restriction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Contraction.lean#L134-L177), [form boundary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean#L10-L40), [ordered transport](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/PortTransport.lean#L9-L30), [free link scales](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/TransportScale.lean#L8-L30).
* **Dynamics.** [Conic flow](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/FlowShadow.lean#L8-L25), [selection map](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/Dynamics/Selection.lean#L8-L54), [Markov agents](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/Dynamics/Agents.lean#L4-L24), [exact reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/Dynamics/Closure.lean#L4-L24), [sealed apex](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/SealedApex.lean#L1-L21). The new combined map on magnitudes and scale is an admissible mathematical construction in a declared menu. The no-go for a universal preservation inference does not depend on treating it as compulsory.
* **Origin.** [24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18ed17433f9b8374c7626f80cf6386f1b56866ca/new/relational-origin/REPORT-24.md#L15-L63) tests reachable critical tails and every-cut persistence. [25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18ed17433f9b8374c7626f80cf6386f1b56866ca/new/relational-origin/REPORT-25.md#L5-L40) concerns terminal and reusable arity promises. [26](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18ed17433f9b8374c7626f80cf6386f1b56866ca/new/relational-origin/REPORT-26.md#L7-L49) proves the unmarked reversal obstruction and live intersection formula. [Control sources](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18ed17433f9b8374c7626f80cf6386f1b56866ca/new/relational-origin/JUNCTION.md). Their status is conditional on incident arms and actual menu access.
* **Observer.** [23.2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7f8450c42002bd95e392bfccb9df32a08dd70ba/new/observer-composition/REPORT-23.md#L64-L112) gives recomputed joint trial defects. [25.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7f8450c42002bd95e392bfccb9df32a08dd70ba/new/observer-composition/REPORT-25.md#L15-L39) distinguishes a greatest safe kernel from the least compelled identifications and checks physical implementation. [27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7f8450c42002bd95e392bfccb9df32a08dd70ba/new/observer-composition/REPORT-27.md#L20-L39) relates the compositional constraints and the area test. [28](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7f8450c42002bd95e392bfccb9df32a08dd70ba/new/observer-composition/REPORT-28.md#L1-L19) makes input rails and undo costs explicit.
* **Entropy.** [26](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05f968ac3ff4eae628b3183975ecf84b255c3e3a/new/entropy-geometric-frontier-20261228/triangle/README.md#L5-L25), [closure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05f968ac3ff4eae628b3183975ecf84b255c3e3a/new/entropy-geometric-frontier-20261228/triangle/Closure.md#L5-L18), [area/count pair criterion and covariance version](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05f968ac3ff4eae628b3183975ecf84b255c3e3a/new/entropy-geometric-frontier-20261228/triangle/Area.md#L5-L64). The four-row calculation here is a new small specialization. The full 512-phase results are source references, not claimed as independently replayed here.
* **Dec 21.** [G00580, 6:48 compression defect](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L245-L275). Multiplication by a sign is an involution. The rank claim concerns enlarged linear reuse, distinct from the number of raw scalar samples.
* **Interpreter.** [LineVal and witness](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L657-L736), [endogenous transforms](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L721-L768), [replacement crate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/obl-20261223/obl/obelisk-core-stand-in/src/lib.rs). A port name and a projective direction agree here because the selected bank has distinct slopes. `compare` on a line checks membership. `compare` on a profile uses the separately supplied alternating pairing.
