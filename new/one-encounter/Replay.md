# Reproduction and scope

Use the [version and verdict ledger](evidence/replay.txt). The ZIP includes the exact source trees of the Rust interpreter and the repository core stand-in, along with the research chain. This run used rustc and cargo 1.90.0. Install the external toolchains, locked Cargo dependencies, standard fonts, Chromium, Playwright, PyMuPDF, Pandoc and XeLaTeX with titlesec and fancyhdr. No browser network resources are needed. A compatible build platform and matching fonts are required for pixel comparison.

~~~bash
cd Obelisk-one-encounter
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/one-encounter
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

Alternatively, in the original full repository, run bash native-build.sh with a fresh absolute directory and export B to the reported absolute interpreter path. Run python3 bundle.py with a new ZIP name to package an already committed tree. The archive depends on the prior source objects being present in the Git repository used for packaging.

## What is checked

* [bank.py](bank.py) carries the original matrix, formulas and finite orbit generation. [verify.py](verify.py) regenerates the orbit, projected fibres, positive routes, subspaces, outward detours, split guards and the two-turn 80-bit example. The atlas is the generated orbit. Completeness relative to the historical ten-case installation is inherited from the [parent](../common-chart/Replay.md).
* [audit.py](audit.py) rebuilds polarity from incidence, follows actual grade vectors on every saved route and independently enumerates all 97,155 rank-three and 200,787 rank-four kernels by graphs of linear functionals. Rank four can isolate a stationary case's projected word against its large avoiding component at exactly 60 of 135 cases. None of the seven reference words admits this. The test uses finite integer bitsets and no distribution. The enumeration is exponential in general dimension.
* [orders.py](orders.py) checks both actor orders, 24 permutations, 16 reported subsets per permutation and the placement rule on 2,048 combinations of trace and reply windows. The emitted paths include actual decimal case masks. [Walk.obl](native/Walk.obl) tests each four-of-five omission on the same returning slot.
* [native.py](native.py) compiles eight source fixtures from the bank. Every one of their 60 declared judgments is separately reversed, requiring interpreter exit 2 with precisely that failure. Expected positives return 0. Another 90 charged and seven elementary split instances are run in memory. The [native receipt](evidence/native.json) includes source and returned-value digests. In Split the two truth labels are quoted from the independently checked paths. The native force and covers judgments test the resulting collision. The Rust compiler computes the actual comparisons and turns. It does not perform a laboratory experiment.
* [Lean](Encounter.lean) checks the historical hit, two-turn table, guard truth tables, pairing Boolean simplification, ordered diamond, component simulation induction, failure of factorization and the archive injectivity lemma. The large orbits, general lower bounds and physical interpretation remain outside Lean. The ledger prints all axiom dependencies. Three direct proofs have none. The others use standard Lean foundations. No sorry or native decision axiom is used.
* [render.py](render.py) embeds the data into the offline experiment. It exercises witness, order, grade, cut, guard and mobile controls, checks the two-order table, regenerates SVG downloads and prints the plates. Replays compare byte identities of regenerated data and interactive sources, then PDF page text and raster output. The file and bundle manifests check distributed bytes independently.

## Inputs and prior methods

The [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5cac119df8b72cd8a64168e90d304a7f189ae82/algorithm-20261223/ALGORITHM.md#41-the-protocol), [dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L53-L101), F2, F8, F12, F14–18 and F20–22 are pinned in the [file ledger](evidence/sources.tsv). See the [original register](../future-descent/LEDGER.md) for the 32 words and older source chain. The operative judgments are covers, force, cancel, reuse, compile, prove and refute. The operative constructors use model, case, port, compare, read, other, change and turn. No new intrinsic action is postulated. The peer ledger records source retrieval, including the v6 archived copy, separate from proof verification. No complete private session recovery is claimed.

This work uses standard indistinguishability, permutation ranking, finite reachability, binary polynomial weights and linear algebra. The visit condition is related to the single-operation snapshot question in Herlihy and Wing, *Linearizability* (1990), and Afek et al., *Atomic snapshots of shared memory* (1993). Their concurrent services and protocols have additional powers and obligations. Our impossibilities allow unobserved movement and grant no cooperating writer metadata. The main claims here are the exact bank reductions, replayable witnesses and interface-specific bounds. No external priority claim is made.
