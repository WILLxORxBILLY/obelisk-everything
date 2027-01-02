# Bootstrap an Obelisk checkout

Start with Git, Python 3.12, Rust and Cargo 1.88.0, and a system linker. The first build needs access to the locked crates or a warm Cargo cache.

```sh
git clone --branch main --filter=blob:none --sparse https://github.com/WILLxORxBILLY/obelisk-everything.git
cd obelisk-everything
git sparse-checkout set canonical 20261222-repo-obelisk-obl-foundations/fundamental-9d56c052
python3 -I canonical/tools/boot.py
```

The default command derives the [composed example](COMPOSITION.md) and compares both the generated program and the complete case receipt against the repository. It uses a temporary build. To retain the generated artifacts in a new directory and check the [transfer proof](fixture/Composition.lean), put Lean 4.15.0 on PATH and run

```sh
python3 -I canonical/tools/boot.py --lean --receipt ../obelisk-replay
cmp canonical/composition/composition.obl ../obelisk-replay/composition.obl
cmp canonical/composition/receipt.json ../obelisk-replay/receipt.json
```

The proof imports Guarded from this checkout. The check expects thirteen axiom-free reports, three using only propositional extensionality and two using propositional extensionality and quotient soundness. The Lean flag is optional. The receipt flag can be used independently.

The boot check also runs [continuous ports and higher fusion](PORTS-AND-FUSION.md) controls on thirteen native banks. These cover the cone, composition, phase, sector, wall and projective-spin readings. It reverses all 449 judgments individually. The separate historical Lean builds are optional.

If you manage Rust with rustup, select the pinned version for your shell before running the last line.

```sh
rustup toolchain install 1.88.0 --profile minimal
export RUSTUP_TOOLCHAIN=1.88.0
```

The bootstrap records the checkout commit, checks the local inputs and tool versions, and builds Fundamental with its archived lockfile in a temporary directory. It uses the shared replay driver to verify the two conformance tests, five archived example results and the four-case fixture. It also runs the [guarded return](DELIVERY.md) through three slots and eight further reversals. The expected fixture has collision `[2, 3]`, repair cost one and three successor classes. The interpreter rejects nine inverted judgments. The build uses the documented replacement for the archived v8 Space and receipt interfaces. The printed PASS applies to this build and these fixtures. [Read the example](fixture/closure.obl) · [Follow the derivation](ATLAS.md#four-cases) · [Review the build contract](REPLAY.md)

## Diagnose an existing checkout

```sh
python3 -I canonical/tools/boot.py --doctor
python3 -I canonical/tools/boot.py --sparse-paths
```

| Symptom | Action |
|---|---|
| `boot.py` is missing from a sparse clone | Run `git sparse-checkout add canonical` and retry. |
| The doctor reports missing inputs | Add both paths printed by `--sparse-paths` to your sparse checkout. |
| Rust or Cargo has a different version | Select 1.88.0 in the shell and rerun the doctor. |
| Cargo cannot resolve a locked crate | Check access to the configured registry or rerun with the needed crates already available in the Cargo cache. |
| The linker cannot run | Install the platform's C development tools so Cargo can link a native executable. |
| A verdict or reversal differs | Keep the checkout SHA and the first failing output. Compare it with the pinned fixture and replay instructions. |

The doctor checks inputs and versions. The smoke run establishes actual build and execution. For a reusable interpreter binary, the full registry checks, or a Lean replay, follow the additional checkout and tooling instructions. [Full replay](REPLAY.md)

## Pick up a research task

Read the task's claim entry and follow its prerequisite IDs to the pinned sources. Preserve the stated assumptions, the proof status and any countermodels. To prepare a contribution from the sparse clone, run `git sparse-checkout add provenance`, then follow the worktree and publication guidance. [Claim register](registry/THEOREMS.md) · [Branches](registry/LANES.md) · [Working instructions](../AGENTS.md)
