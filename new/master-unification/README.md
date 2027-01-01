# Obelisk • Master unification 01

**What determines the price of preserving future answers?** The missing datum in a broad finite family is which commands fix each whole future profile and which relative signs survive on those commands. Two experiments match on every separate cyclic cost, classical width, counted entropy, unphased joint cost, algebra dimension and output generation rank. Their signed joint memory costs are **20 and 28**. Counting the difference over a succinctly selected bank computes a #P-complete function.

[Main theorem and proof](THEOREM.md) · [Interactive atlas](atlas.html) · [Three plates](plates.pdf) · [Proof map data](data/graph.json) · [Provenance and prior art](SOURCES.md) · [Replay log](logs/replay.log)

Download the folder and open atlas.html in a browser. It works offline. The fourth tab searches 139 statement nodes, 143 typed links and 540 additional ledger entries. Follow the arrows to inspect premises and consequences. Relative source links use the neighbouring files, and historical links use pinned GitHub revisions.

## Core dependency map

```mermaid
flowchart TD
  F["F15–22 · distinguish by future columns"] -->|successor refinement| P["Least record π"]
  P -->|all binary cuts| C["d bits force 2^d − 1 reports"]
  P -->|uniform input count| E["Entropy from fibre sizes"]
  P -->|free action and sharp generator tests| K["Twisted profile stabilizers"]
  K -->|sum simple sizes| D["Charged dimension D"]
  K -->|divide by multiplicities| R["Output ratio Q"]
  S["Dec 19–20 S1 and block extension"] -->|packet purification| R
  M["Five observers and trace"] -->|three inverse columns| B["Eight cases with f = t + ab"]
  T["F18 contact placement"] -->|compatible shifts only| B
  B -->|one signed shift| J["Four labels cost six dimensions"]
  D -->|quadratic specialization| J
  K -->|simultaneous scalar probes| G["Exactly s + 1 settings"]
  D -->|two-generator construction| H["20 or 28 by joint fixation"]
  H -->|circuit selector| N["D = 20 × 2^n + 8 × #SAT"]
  A["34-turn F18 audit"] -->|nine histories| U["Seven safe gate-only labels"]
  X["36-step signed route"] -->|prefix differences| Y["Minimum charge levels"]
  U -.->|needs permitted cleanup| Z["One clean routed program"]
  Y -.->|needs admitted local operations| Z
```

Solid arrows are under the indicated contracts. Dotted lines are open. The interactive graph has separate entries for the early foundations, December theorem families, independent manuscripts, overnight programs and later branch reports. A graph edge never upgrades the verification status of its endpoints.

## Results and stress tests

| Result | Exact claim and boundary | Evidence |
|---|---|---|
| [Orbit law](THEOREM.md#12-the-extra-quantum-demand) | For free finite action, arbitrary inputs and sharp spectral reads, each profile orbit O contributes blocks of size card(O)·a and multiplicity Na/card(K) for twisted stabilizer degree a. Total dimension sums sizes, generation uses the largest ratio. Colours alone need one dimension per profile. | Written proof and [direct matrix calculation](verify.py) |
| [Quadratic rule](THEOREM.md#13-explicit-nonlinear-family) | For h available translations, restricted polar radical dimension j and commutator rank 2s on it, D=2^h(2^(j−s)+2^s). The entropy is h+1 under equal counting. Exact m products for the explicit read and derivative outputs. | [Profile lemmas](proofs/Orbit.lean), [8,691 checks and compass replay](logs/check.log) |
| [Joint obstruction](THEOREM.md#14-matched-counting-obstruction) | Each single shift fixes one selector. Only one family has a selector fixed by both. This changes signed cost by eight. Evaluating the circuit wrapper is #P-complete under polynomial-time metric reductions. | [Native 128 cases](Joint.obl), [counterexamples](logs/Joint.log), [Lean counts](proofs/Orbit.lean) and written reduction |
| [Scalar sign settings](GAUSS.md) | Separate optima need exactly s+1 linear character settings with per-orbit selection. A single setting can miss 2^h(2^s−1) units of D. | Written proof and [direct sums](logs/gauss.log) |
| [Joint orientation answers](history/MaskSigns.md) | Exact width versus AND tradeoff for independent extra masks on the completed Pauli menu. An arbitrary free decoder and a full raw case bank are assumed. | Written proof and [finite controls](history/controls.log) |
| [One-contact shift criterion](native/Theorem.md) | Exactly 51,840 of 129,600 ordered codes pass on the six-dimensional 36-charge-one bank. A successful gate alone can fail a required input shift. | [Lean](native/Compatible.lean), [Rust and Swift](native/README.md) |
| [History](branches/Feedback.md) and [cleanup](CLEANUP.md) | Logging the placed gate gives nine classes and unavoidable full-channel error 8/9 if perfectly leaked. A narrower gate-and-panel service permits seven. One externally available Toffoli attains seven, affine operations allow only five. | [Hit lemmas](branches/Hit.lean), [program](branches/Gate.obl), [cleanup extension](Cleanup.obl.inc), [control](cleanup.py) |
| [Charge compensation](CHARGE.md) | Under supplied additive diagonal charge, the 36-step route needs the number of distinct start minus visited charges. Coherent logical reuse holds exactly for equal charges on 0 and 3. A sharp supply with unequal logical charges gives minimax error 2/3. | Written proof including the finite coherent bound, [prefix controls](logs/charge.log) |

## What ran

From this directory in a Git clone with sibling research branch objects, use Linux x86-64, Python 3.12.14 with SymPy 1.14.0, Git 2.56.1, Node 24.22.3, Lean 4.36.0, Cargo and Rust 1.89.0 and Swift 6.0.3. The .obl build uses the historical compiler and repository stand-in for the absent v8 Rust comparison and receipt dependency. The independent original Swift Core performs closure, minimum repair and graph evaluation. See [build details](native/README.md) and [source hashes](native/build.log).

```bash
bash replay.sh
python3 -B assemble.py
python3 -B atlas_check.py --pdf
```

The last command uses Python Playwright and Chromium at /usr/bin/chromium. [Rendering checks](logs/atlas.log) cover phone and desktop layouts. A full replay builds in temporary space. In the recorded session the binaries had already been built with [build.sh](native/build.sh), so the combined command was `bash replay.sh /workspace/scratch/n-build` with Lean on PATH. Supply any directory containing those two binaries as the optional argument. Exit 0. The 12 positive sources, 12 reversed-polarity challenges and the original negative specimen were each run twice. Expected rejection is part of the test. Additional controls exercise a placed 34-turn word and its false variants. The main joint script asks for verdicts, including intended collisions.

Lean checked 18 declarations in three files with warnings as errors and no admissions. The [log](logs/replay.log) prints axioms per theorem. Uses are confined to propext, Quot.sound and Classical.choice. These proofs cover the profile identity and stabilizer test, finite selector facts, aggregate prices conditional on the block rule, contact compatibility components and finite hit data. The full operator, entropy, optimization, conservation and complexity proofs are written arguments. The checks do not verify compiler correctness or physical execution.

## Review checkpoint and handoff

1. [Read boundary and snapshots](SOURCES.md) records coverage of the eight required entry texts and changes across 51 heads. [Native register](native/README.md) restores the exact source references and operational meanings. [Branch ledger](branches/README.md) pins inspected passages.
2. [Historical checkpoint](history/checkpoint.json) reconciles 301 selected rows with the 39,923-record library, distinguishes 64 ranked programs, 38 December families and 137 candidates, and retains separate source and correction metadata. Keep the key (collection, id) and row index. Bare IDs collide. [Manuscript notes](history/README.md) identify the nine December 19 and ten Wave8 source digests, HGP cutoff conflict, S2 correction and limits on the S6 and S10 checks.
3. The review remains partial. It does not independently audit each library record, manuscript, original P/NP cycle, historical program or branch proof. Continue with the two HGP cutoff arguments, paper 09 optimizer support, the new Gaussian equality case and unrecovered overnight witnesses. For new branches compare against [the last head snapshot](data/refs-3.tsv) and preserve both versions.
4. **Next theorem.** Price the finest permissible audit on a single routed F18 implementation when every cleanup contact also produces its own hit. Close under all future pullbacks of required signed tests. Merge precisely the hit labels joined by a nonzero required matrix element. The partition criterion is proved in [cleanup](CLEANUP.md). What remains is exact synthesis or a finite impossibility certificate with the installed actors, auxiliary charges, record access and schedule specified. The first discriminating test is whether the cleanup itself reintroduces a tag on the pair of rows 5 and 29. An inaccessible distinguishing tag there kills the required coherence.

The results neither resolve P versus NP nor derive a physical Jacobi law, a Hilbert space or occurrence from admissibility. They specify precisely where these supplies enter.
