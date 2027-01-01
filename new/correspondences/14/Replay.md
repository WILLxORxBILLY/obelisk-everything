# Verification, dependencies and scope

In the extracted Obelisk-14 directory or the Git directory use Python 3.10+ with assertions enabled.

```sh
sha256sum --quiet -c SHA256SUMS
python3 -IB replay.py
```

No network or packages needed for this baseline. It checks the manifest, regenerates the vector plates and offline atlas, repeats the finite proofs, compares exact logs, verifies the upstream controller table and regenerates all native source examples and corpus hashes. Open [atlas.html](atlas.html) locally. Optional browser validation uses Python Playwright and /usr/bin/chromium via `python3 -IB browser.py`.

For full replay use absolute paths. If building from a complete source repository, use a fresh output directory and the pinned Rust source plus the archived core stand-in. The Cargo build needs its dependencies.

```sh
bash native-build.sh /tmp/obl14-fresh /absolute/path/to/repo
export OBELISK=/tmp/obl14-fresh/w/fundamental/rust/target/debug/obelisk-lang
export LEAN=/absolute/path/to/lean-4.24.0-linux/bin/lean
export NODE="$(command -v node)"
python3 -IB replay.py
```

To check provenance too, set REPO to a checkout with the commits and trees of [inputs.tsv](inputs.tsv). If peer blobs are in a distinct object store set BLOBS to its absolute Git directory. Otherwise keep BLOBS unset. Columns are key, store, revision, path, Git blob and SHA-256. Optional checks are reported as skipped when omitted. The archive intentionally excludes external interpreters and repository history. Package with `python3 -IB package.py /tmp/rebuilt.zip` from a reviewed directory. The ZIP contains the top-level files plus their manifest and excludes release metadata and itself.

### What was actually checked

* [ForkIndex.lean](ForkIndex.lean) checks the general hidden-step theorem, arbitrary binary ancestry trees, observation factorization, fork timing, inverse transport, the linear functional dichotomy, overlap and rank lemmas, a five-position distance lemma and elementary leg implications. [negative.py](negative.py) requires rejection of three false mutations. This is a partial formalization. The orbit certificate, incidence frontier, graph coloring argument and physical interpretation use the written proofs and finite checks.
* [native.py](native.py) compiles a Boolean inverse for the promised 230 nonroot destinations. Each case supplies grade and rank via literal comparison inputs. Check all 17 output bits against the independent expected predecessor and label. The inverse fixture's coverage judgment is a control on a duplicate bit, not proof of its truth table. Separately compile 420 hybrid programs with actual product words, stationarity controls, inversion, syndrome decoding by Boolean expressions, addressed sign corrections and signed closure comparisons. For each bank and chosen panel cycle through the 44 routes across the corpus. [cross.py](cross.py) adds the two signed bypass controls. Each case is run twice, the second time inverting every prove/refute judgment and requiring individual failure. Correctness also checks returned values and source hashes. The unrolled inverse in a hybrid is selected by the host from the destination table. The host supplies program instances, faults, comparisons, expected answers and the committed occurrence interpretation. A native term or matrix is not an occupied source. The unsigned grade track and signed evaluation are separate.
* [panels.py](panels.py) exhausts sign orientations at the pulled-back cut. [joint.py](joint.py) covers all prefixes, panels and residuals with a varying orientation, linked to the full-orientation result by equivariance. [passage.py](passage.py) verifies the finite orbit bridge and protection basis. [seams.py](seams.py) covers actual footprint models and literal bypasses. [audit.py](audit.py) checks the peer controller and elementary counts. The eight realization patterns there are a counting control. Their realizability argument is in [Contract](Contract.md).
* [rollback-peer.js](rollback-peer.js) is exactly lines 38–51 of g2, with the peer Node run logged separately. [blueprint.tsv](blueprint.tsv) is the unmodified Blueprint 24 transition table g35. Its graded labelled trie is conjugate to ours on all 231 vertices and 230 transitions, with 219 different local addresses. Translate by the unique prefix, never reinterpret their code byte literally.

### Assumption and source ledger

The immutable file indexes are [inputs.tsv](inputs.tsv) and the Git head snapshots [initial](heads.tsv), [updated](final.tsv), [publication survey](publication.tsv). These track accessible Git branches, including Claude and Codex and the archived Drive index. No direct live Drive inspection or independent external priority claim is made. General coding, binary character algebra, finite graph reachability, linear extension, path ranking and observational equivalence are established methods. The claimed additions are the specific reductions, sharp menus and fixtures in this directory.

| Inputs | Scope |
|---|---|
| g1–7, g22–24 | Handoff, rollback, Pusey §12 and Fork.lean, Origin 71–73 and the continuation monitor. Actual working legs and supplied requests remain assumptions. |
| g8–14, fault | Entropy, Integration, Blueprint 23 and joint reference-fault prices. Distinguish finding phase, repairing the full residual and certifying the physical event. |
| g15–21, p1-0, pu8, j0, j2 | Contact, phase, framework and algorithm ledgers, joint audit and Drive index. No conditional scheduling, probability, charge or Hilbert postulate is imported as forced. |
| g25–33 | Updates including Origin 74 and 75 at d633ebf5, joint protected extension dd0e991a and framework e9d6e1c5. The extension is a linear relaxation. The exact positive reachability check is additional. |
| g34–38 | Entropy 41c at 631297a6 prices charge and history under its own source, Blueprint 24 at 69b4a440 supplies a typed service and control table, and e5cc3399 updates the framework audit. The actual Blueprint service grants custody by the Rust interface. Its two terminal errors are X and W only. The temporal X sign together with the W comparison repairs these two by XOR with formal parity. Its one-bit temporal price is compatible with our larger alphabet allowing every other resident to fail. We checked the table and restricted decoder, without claiming to have rerun that Rust service here. |
| README through native.py | Correspondences 13 at 04bfd887 supplies the original installation, calibration, seven-child bound, storage argument and code adapted in core.py and native.py. |
| l0–l31 | Pinned interpreter, F1–F22 texts, signed fixture. Actual engine.rs resolves values, operations on comparison profiles, and supplied signed words. A word sign is independent of a port unless joined by an additional interpretation. |

The 32 tokens in l3, in order, are

```
model port line case word bit read compare other change branch
turn braid produce witness compose compile enact covers force switch
perp cancel derive reuse reversible build encode decide perp_inf prove refute
```

F1–8 give comparison structure and profile distinctions. F9–11 support the finite receiver (compare, other, change, read). F12 does not commission a contact. F13–17 require every requested answer to descend through the retained distinctions. The compression failures here are grade to sign, sign to lineage, and equal endpoints to distinct reversals. F18–19 describe turns and exchange. A braid equation cannot identify the actual path. F20–22 supply no additional enforcement of this request boundary. Word and enact on supplied arguments calculate literal products, inverses and signs. Turn and produce on profiles calculate values. Witness, reuse, reversible and judgment machinery still operate on the supplied model. The [indistinguishability proof](Contract.md) grants the entire dictionary and trace, including operations not needed in the generated programs. This is the December 21 compression issue applied to a specific set of requested answers.

### Final peer cross-check

[Closing survey](closing.tsv) and g39–51 record the subsequent updates. Integration 24 (g41–46) already prices the protected hybrid receiver in a symmetric panel menu, including nonlinear storage and a more extensive accounting of interruptible release states. Its two-child, four-marker solution costs 15 signed reads. The added result here keeps the present actors indispensable as well, and attains 15 even for a vulnerable marker with a third child. We do not claim the protected hybrid frontier as a priority result. Our retained control counts refer to service cuts with grade visible, not Integration's whole interruptible receiver.

Blueprint 25 (g40) and the algorithm-first controller and rank updates (g47–49) explain how to derive the language partition from cases. Here the table is a comparison target after generation from the grade rule. These results do not supply the physical issuance map. The updated framework §12 (g50) distinguishes stability from the fork. The entropy hinge (g39) and Observer 44 (g51) distinguish a sign from a returned grade and full signed actions from a chosen representation. No multiplicative lift on the unrestricted word space is needed for the held right products here.
