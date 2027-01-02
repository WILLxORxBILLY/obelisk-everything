# Reproduce the integration

Use Git 2.56.1, Python 3.12 (standard library), Rust/Cargo 1.88.0 with the archived Cargo.lock, Lean 4.36.0 and 4.15.0, and Node 24.22.3. Rustup and elan are optional toolchain managers. Keep the full commit graph. Sparse checkout avoids downloading multi-gigabyte archives merely to run the compiler.

```sh
git clone --filter=blob:none --sparse https://github.com/WILLxORxBILLY/obelisk-everything.git
cd obelisk-everything
git switch main
git sparse-checkout set canonical provenance \
  20261222-repo-obelisk-obl-foundations/fundamental-9d56c052 \
  20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core \
  20261222-repo-obelisk-v6/core/Obelisk \
  20261222-repo-obelisk-v6/core/ObeliskV6/Forms
git rev-parse HEAD
sh provenance/git-identity-preflight.sh configure
rustup toolchain install 1.88.0 --profile minimal
export RUSTUP_TOOLCHAIN=1.88.0
python3 -I canonical/tools/replay.py
python3 -B canonical/tools/endpoints.py
python3 -B canonical/tools/support.py
python3 -B canonical/tools/support.py
B="$(git rev-parse --absolute-git-dir)/obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"
"$B" dict
"$B" check canonical/fixture/closure.obl
"$B" run canonical/fixture/closure.obl
```

[The Rust code](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) evaluates covers at 2071, force at 2140, derive at 2309, compile at 2393 and reuse at 2465. The stand-in implements Space (including the binary basis and pairing) and receipt wrapping, so these tests do not establish original v8 equivalence. No Python evaluator supplies the native verdict. The test driver independently checks the four-state quotient after native execution.

The dictionary order is `model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute`. See [the dictionary](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) for domains and costs. The earlier recursive surface, Fundamental, the refusal-aware fork and the five JSON engines have distinct contracts. Source parsing, formula synthesis, continuation compilation and circuit emission are separate operations.

## Longer checks

```sh
python3 -I canonical/tools/replay.py --concordance
python3 -I canonical/tools/recovered.py
python3 -I canonical/tools/phase.py
python3 -I canonical/tools/center.py
elan toolchain install leanprover/lean4:v4.36.0
elan toolchain install leanprover/lean4:v4.15.0
ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0 python3 -I canonical/tools/lean.py compass
ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0 python3 -I canonical/tools/lean.py prefix
ELAN_TOOLCHAIN=leanprover/lean4:v4.15.0 python3 -I canonical/tools/lean.py chain
python3 -B canonical/tools/check.py
git fsck --connectivity-only --no-dangling
```

Use the exact Lean binary on PATH when working without elan. The chain takes several minutes. View [the diagram](ATLAS.md) in GitHub Markdown or any Mermaid-enabled Markdown viewer. The [earlier visual atlas](https://github.com/WILLxORxBILLY/obelisk-everything/tree/211fd31ef3c88f340b6bf17109c31e2c51b58968/deep-pass-20261222/visual-atlas) is a separate historical visualization.

## Evidence ledger

| Scope | Integration run and limitation |
|---|---|
| finite-rust | Locked build, dictionary bijection and static-invariant tests passed. Five example results matched archived payloads after excluding the Lean field. Nine fixture verdicts ran and nine individual reversals were rejected for verdict mismatch. |
| finite-recovered | Nine extracted snippets gave 33 accepted judgments and 33 rejected inversions. Programs 1, 5, 6 and 8 needed model headers. The extractor itself completed definitions in 5 and 6. Separately, 58 numbered programs at bc00ef2a gave 3,758 accepted and 3,758 rejected reversals. |
| Concordance | Fourteen of 23 whole files passed. MovingAtlas contributed 960, PortConcordance 2,404 and the six XX, XXIII and XXV files 372. The six later product, trit and NAND fixtures added 98. All 470 individual inversions were rejected. Ten isolated model blocks contributed 314 more judgments. Blocks are checked separately, without claiming cross-block execution. |
| Known incompatibilities | Concordance, ConeCorrespondence, MatchingContinuum, PhaseControl and SimultaneousControl contain multiple models. Six isolated blocks still fail due to scalar versus case-vector typing, four-argument enact or a 70-case mask. SplitBridge also uses four arguments. StaticCharged, StaticEntire and StaticSingular require 120, 256 and 136 cases against a 64-case truth mask. Original sources are preserved unchanged. |
| finite-signed | Independent Python replay of XXV checked E and U, 65,536 reports each, deletion controls and signed paths. The 203-pulse result concerns this supplied compilation. |
| finite-phase | Node replay matched XXVI fixture fields and counts, XXVII computed fields, XXVIII GL and triangle/center fields, and XXIX matrices, spans, norms and coinvariants. Expanded sign lists are not stored in the XXVI receipt. Cyclic checks include deterministic samples. Finite verification does not kernel-check the general categorical proofs. |
| lean-dictionary | Lean 4.36.0 built the 20-module ForceDictionary closure with v7 first, v6 fallback. 53 printed axiom reports. The token uniqueness theorem uses no axioms. The reported formula and covers proofs use propext and Quot.sound. |
| lean-chain | The independent Chain.lean passed Lean 4.15.0 with warnings as errors. All 465 printed axiom reports matched the pinned log. Across both builds the printed dependencies were limited to propext, Classical.choice and Quot.sound, with no sorryAx. A 4.36 warning-strict trial rejects the old Chain syntax including deprecated if_true. Keep the pins separate. |
| Other statuses | Primitive and definition identify admitted semantics. Conditional means a written consequence under stated hypotheses. Reported, external-comparison and separate-model entries retain source status. Corrected or retired-rule preserves the former reading. Open entries and open equivalences are unresolved. Physical-model entries require the declared apparatus and are not hardware demonstrations. |

The full certificate route below passed all seven conformance tests. The five generated example certificates matched the archived bytes. The route imports a reconstructed panel module and Mathlib. The Lean checks concern particular declarations and instances. They give no general proof of compiler correctness. All builds ran locally. No device was used.

The XXIX bridge added 24 native judgments with 24 individual inversions and 238 binary basis deletion controls. Its supplied matrices come from the archived signed compiler. The .obl fragments verify observability and reconstruction under explicitly supplied read tables. The original grade logic does not automatically provide a phase read.

## Acquisition and signed programs

Run the initial build first. The release binary is needed for the large programs. Supply new output directories to retain generated schedules.

```sh
build="$(git rev-parse --absolute-git-dir)/obelisk-build"
(cd "$build/w/fundamental/rust" && cargo build --release --locked)
python3 -I canonical/tools/compat.py
python3 -I canonical/tools/acquisition.py
python3 -B canonical/tools/installation.py
python3 -B canonical/tools/carry.py
python3 -B canonical/tools/joint.py
python3 -B canonical/tools/slots.py
work="$(mktemp -d)"
python3 -B canonical/tools/signed.py "$work/signed"
python3 -B canonical/tools/pathcheck.py "$work/signed"
python3 -I canonical/tools/cyclic.py
python3 -B canonical/tools/dialects.py
python3 -B canonical/tools/sparse.py
python3 -B canonical/tools/controller.py
python3 -B canonical/tools/synchronized.py "$work/common"
python3 -B canonical/tools/wordslots.py
python3 -B canonical/tools/remap.py
for script in canonical/concordance/core39-*.js canonical/concordance/core4?-*.js canonical/concordance/core5?-*.js
do
  node --permission --disable-proto=throw "$script" || exit 1
done
python3 -B canonical/tools/realization.py
```

* **finite-acquisition** combines source arguments with finite host checks. The catalogue, panel ranks, deletion witnesses and 140 native judgments with 140 inversions passed. The archived XXXI and XXXII log digests equal the Git sources with **one extra trailing LF**. Their computed output fields match. No source bytes were edited to make those digests agree. XXXIII checks the restricted graph and menu bound. XXXVIII checks installation ranks and the fourteen synthesized settings in [the hyperplane proof](MIXED.md). No simulation proves the general quantum lower bound.
* **finite-carry** uses the published matrices. The 32 separate programs checked 2,048 outputs including inverse return, on 153 separating inputs each. The sixteen joint programs checked 1,024 outputs on 169 inputs each. Reversing requests together rejected every output while preserving its evidence. Fourteen unchanged and nine adapted concordance banks together cover 5,371 source requests. The 314 separate-block requests above overlap the 1,537 adaptations.
* **finite-signed** includes the stated signed host enumeration and separately the grade tests. The trit source checks 192 sign and input cases per chart. NAND replay rejects 124,256 short transport candidates. The signed generator writes 64 JSON arrays of chronological actor, recipient and inverse-bit triples. Indexing is zero-based. Inputs occupy 0 through 47, answers 48 through 111, temporaries 112 through 114 and references 115 through 122. The [path check](tools/pathcheck.py) expands the schedule for one input and preload per file and runs all 115 forward and 115 reverse slot comparisons in Rust. In total 14,720 comparisons and their joint inversions passed. This expansion projects away sign. The signed host calculation and [composition proof](SLOTS.md) handle sign.

The [common return construction](SYNCHRONIZED.md) emits the words and Shared.obl. The signed replay counts every attempted quarter on the two seed paths per carrier. The [chart selector](REMAP.md) checks all quotient labels and runs 56 native checks with joint inversions. For the twenty-five scripts from XXXIX through LXIII, XXXIX and XL use 1,024 and 2,048 sample pairs. XLI uses full transforms and bounds outside the exceptional subspace. XLII–XLV check finite menus, returns and control classes. XLVI tests 918 integer expressions. XLVII checks 983,040 generator actions. XLVIII checks square-zero ranks and cross pairings. XLIX–LI verify the chart correction, differential paths and signed adjoint action. LII checks 262,144 amplitudes. LIII checks 8,192 generator actions and the preparation prefixes. LIV enumerates unordered pairs for n from two through ten. LV tests all even supports on 4, 8 and 16 profiles. LVI checks monomial parity through ten bits. LVII enumerates dual distances through four bits. LVIII checks six small overlap families. LIX includes a floating spectral comparison. LX compares refinement and linear dimensions. LXI–LXIII test actual orbits, recover unsigned tables and build reciprocal extensions. The separate real matrix test checks all 1,024 columns including the scalar. The all-input proofs and conditional physical conclusions require the additional arguments in the linked sources.

## Formal variants and certificates

For the extended proofs use the Lean 4.36.0 binary and Mathlib at the following commit. With elan installed use the following commands in the same shell. Leave the repository checkout on the integration commit. The external Mathlib checkout is disposable.

```sh
export ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0
tmp="$(mktemp -d)"
mathlib="$tmp/mathlib4"
git clone --depth 1 --branch v4.36.0 https://github.com/leanprover-community/mathlib4.git "$mathlib"
(cd "$mathlib" && test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842 && lake exe cache get Mathlib)
python3 -I -B canonical/tools/certify.py "$mathlib"
lean -DwarningAsError=true canonical/proofs/Boundary.lean
python3 -B canonical/tools/recheck.py "$mathlib" > "$tmp/basic.log"
python3 -B canonical/tools/recheck.py "$mathlib" --extended > "$tmp/extended.log"
python3 -B canonical/tools/recheck.py "$mathlib" --corners > "$tmp/corners.log"
python3 -B canonical/tools/recheck.py "$mathlib" --framework > "$tmp/framework.log"
export ELAN_TOOLCHAIN=leanprover/lean4:v4.15.0
lean -DwarningAsError=true canonical/proofs/MidnightLabels.lean
lean -DwarningAsError=true canonical/proofs/SparseDecoder.lean
```

**lean-panel** uses the pinned [Fork Beal replay](proofs/standard/replay.py). The original PanelCost import chain was unavailable. PanelReplay independently proves the required collision statements with a binary score. The StandardComplexity source after its import line is preserved. A wrapper re-exports the reconstructed module to the certificate runner. The panel replay compiled 38 modules and printed 81 axiom reports. The example certificates and the new closure certificate passed with this dependency. Neither this substitution nor the Rust stand-in establishes equivalence to the unavailable original dependencies.

**lean-replay** refers to the exact named versions in the proof tables and the separate files above. Each project builds in a fresh module namespace. The driver checks the Lean version, Mathlib commit, compiler exit and the printed axiom reports. Absence of an explicit report for a particular declaration is weaker evidence. See [the audit](AUDIT.md) for historical conflicts and the separate instrumented probe. A partial status means specific contracts have answers while the general service remains open.

The four proof tables cover 242 distinct source blobs across separately versioned namespaces. The integration run reused successful modules with matching transitive inputs while repairing the dependency selection. The commands above start fresh. The [framework table](proofs/framework.json) includes 63 unchanged sources and eight ports. Compare the three earlier ports against the original [framework checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f2b192be668cde2f5475de1b3341c2349a4cbaef/framework-20261223/checks). GrowsFar imports the relocated Kronecker module and closes a remaining arithmetic goal with ring. SeesBoth uses complex norm, the ordered product lemma and a renamed bound variable. Unwritten imports the linear isometry theorem explicitly. These ports target 4.36. They establish the statements of the ported lemmas. The larger physical readings of the framework remain distinct.

The complete [Helix](tools/helix.py) tail failed in the reconstructed environment. The selected cyclic theorem passes with the port below. Run `python3 -B canonical/tools/helix.py` separately to investigate the [diagnostics](AUDIT.md#formal-evidence-and-historical-conflicts). The original umbrella import is reconstructed from three pinned modules. This does not reproduce the original complete project. [The independent Python enumeration](tools/cyclic.py) needs no such umbrella.


The [Join port](proofs/framework/Join.lean) targets [the expanded proof](registry/THEOREMS.md#e16). It updates the loopless graph argument, finite sum and list lemmas and the reduction of an odd coefficient modulo two. The separate Compass run builds the 20-module dictionary closure and compiles the original certificate with a larger recursion limit. Its 166 printed Compass reports are separate from the four proof tables. The original Forced collision checks used native proof dependencies. Trying grind in their place failed on the last two, so that file is excluded from the standard-axiom replay.

The [step 586 port](proofs/framework/NoFree.lean) changes the import Ring to Ring.Finset in original blob 365a6fa5d53a33e0515a346d2bb0d4bec6e10e1f. The framework table also includes the unchanged Endpoint, Signs, Gap, Sensor and Horizon scripts. Its proofs do not certify the full physical interpretation or the numerical extrapolation in [E12](registry/THEOREMS.md#e12).

For [H29](registry/THEOREMS.md#h29) and [M09](registry/THEOREMS.md#m09) install NumPy 2.3.5 in a disposable Python 3.12 environment and run `python3 -B canonical/tools/later.py`. The grid replay omits just the unused import of repair in prefix.py. It runs the neighbor tests, paired identities and longer windows in triple.py. The reset replay reads two pinned plans and checks the signed sensor, partial exchanges and 25,688 two-mode identities. Neither test measures a device.

### Supplemental proof and rank checks

[JoinModTwo](proofs/framework/JoinModTwo.lean) adapts list membership to implicit arguments. [StepWrites](proofs/framework/StepWrites.lean) proves that distinct singleton sets have empty intersection by extensionality. Both originals belong to [the same framework checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/1a10debc0e803f6ecffaef97ab612e7a4b099f82/framework-20261223/checks). [OneAfterOther](proofs/framework/OneAfterOther.lean) imports Finset.Basic and renames the lemma over to overlap_mod_two for Lean 4.36. Compare [the original](registry/THEOREMS.md#e19). The table builds the pairfold Pentagon file as FiveReturnPentagon to keep the unrelated relational-origin Pentagon file available under its own import name. LatestRect similarly separates two source versions. The Stream proof with native_decide and two archived import variants do not count as new standard-axiom replays.

The prefix command checks the version with only ForceDictionary imported. The certificate driver also regenerates Prefix with StandardComplexity imported and checks the exact bytes against the raw source. The default recursion limit fails at lines 67, 73, 100 and 106. For the added certificates the driver passes maxRecDepth 16384 and a 65536 KiB stack to the same Lean binary, preserving warning and kernel checks. Prefix and both generated three-bit endpoint programs passed with the reconstructed panel dependency. The supplied tables and the proof that their hypotheses describe an intended experiment remain separate. For the independent [rank calculation](registry/THEOREMS.md#h36), use Rust 1.88 from the repository root.

```sh
cross="$(mktemp -d)"
mkdir "$cross/data"
pin=2adf4494a39aeaca481f83d2729b99f9077fbb93
git show "$pin:new/hidden-return/31/checks/cross.rs" > "$cross/cross.rs"
git show "$pin:new/hidden-return/31/data/seeds.txt" > "$cross/data/seeds.txt"
(cd "$cross" && rustc --edition=2021 -O cross.rs && ./cross)
```

Expected ranks in order are 396, 50, 1100 and 1105. This is an exact field computation. It does not certify the density-operator inequalities.

## Charge and transport

After the Rust build at the top of this guide, run the following with Python 3.12 and Node 24.22.3.

```sh
python3 -B canonical/tools/sectors.py
python3 -B canonical/tools/plane.py
```

[sectors.py](tools/sectors.py) checks eleven pinned JavaScript companions. The native part generates four banks of 255 squarefree monomials using `change`. A native derivation and its inverted request test a singleton in each bank. Python independently checks every output column, the parity obstruction, and all 510 interpolations by substitution. [plane.py](tools/plane.py) supplies the two ten-port tables and uses native `turn` and `compare`. In each chart both force judgments pass and both individual flips fail. All ten readings match independently computed values after each of two turns for all 64 inputs. The host verifies the balanced-flat moments and chooses mask 191. These two tests verify supplied fixtures. See [the atlas](ATLAS.md#the-experiment-behind-the-degree-bound) for the distinction between acquisition and generation.

Use the toolchains and Mathlib checkout from [the formal build](#formal-variants-and-certificates). Run each block with the indicated Lean on PATH.

```sh
# Lean 4.15.0
python3 -B canonical/tools/charge_proofs.py
# Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842
python3 -B canonical/tools/lean.py charge
python3 -B canonical/tools/charge_proofs.py "$mathlib"
python3 -B canonical/tools/helix.py --cyclic
```

[Proof pins](proofs/charge.json) separate five standard-library sources, two dictionary clients, 23 fusion modules and eleven follow-up modules. Repeated module names belong to separate builds. The later Chern and Flow do not change the inputs used for NineLink. The new [tensor obstruction](proofs/TensorCharge.lean) needs no axioms. Report 35 Core and Relay use the same ForceDictionary and UnifiedDots bytes as the local dictionary build. A compiled certificate verifies the stated artifact. Its compilation alone does not reproduce the discovery process.

The 4.36 framework build retains the existing Join port and adds [three later results](proofs/framework/JoinLater.lean). [PlaceKeeps](proofs/framework/PlaceKeeps.lean) updates the filter cardinality lemma. [Weave](proofs/framework/Weave.lean) uses the relocated integer definitions. [ComesBack](proofs/framework/ComesBack.lean) and [NobodyGoes](proofs/framework/NobodyGoes.lean) use the current trace formula, nonnegative product inequalities and unitary conjugation API. The original files are pinned by E21–E23 and E27–E28. Check each port against its source when changing Mathlib.

The [cyclic port](tools/helix.py) starts from the pinned tail, retains the required earlier declarations and both decidable equality instances, closes a definitional equality by reflexivity, updates the list reversal lemma and explicitly specializes the four zero signs. Lean checks the selected statements from source. The change avoids the unrelated later cost theorem. The final axiom report for [I16](registry/THEOREMS.md#i16) must contain only the standard trio. This verifies a lift separately for each cyclic generator.

The second bank in plane.py checks [the seven-turn word](registry/THEOREMS.md#u14) in each chart on all ten basis vectors. It tests a collision for the old f reading and recovery after the correction. Two requests and two inverted controls per chart supplement the first bank. In total the two commands execute twelve native requests and twelve individual inversions.

### Fixed actuator menu

Run `python3 -B canonical/tools/menu.py` after the Rust build. This uses g++ 14.2 with C++17 and Node 24.22.3. Allow several GB of free memory. [U15](registry/THEOREMS.md#u15) compiles the pinned breadth-first search in a temporary directory. It checks both distance-ten ball sizes and passes the resulting actor lists to [the native generator](tools/plane.py). The first application must expose the hidden difference on f. The second applies the same 21-turn word again without using an e actuator. Four requests and four individual reversals pass across E and U. The separate [JavaScript verifier](concordance/core73-fixed-menu-verify.js) covers all 1,024 states per chart with the source witnesses. The [AloneCosts port](proofs/framework/AloneCosts.lean) in the 4.36 run replaces the four historical imports with Mathlib and retains the four statements and proofs.

### Three-party return

Run `python3 -I canonical/tools/cross_return.py` with SymPy 1.14.0 and assertions enabled. The [pinned script](concordance/core74-cross-return.py) checks the reflection, pair-only and coordinate signed permutation cases. The [additional check](tools/cross_return.py) builds the symmetric matrix using AB, BC and CA in cyclic order. It verifies positivity and the off-diagonal signs and computes the product of the three diagonal block determinants divided by the full determinant. Expect 15625/6561 for the reflection and 1 for the pair control. By equation (1) in the [Gaussian manuscript](registry/THEOREMS.md#g11) this is exp(4 GM₂). The calculation assumes that contraction identity and uses exact rational arithmetic.

### Joint actuator and party test

After the Rust build, run the [orbit reduction](concordance/core75-basis-orbits.js), the [exhaustive lower bound](concordance/core75-all-menu-bound.cpp) and the [combined fixture](tools/party.py) from the repository root.

```sh
node canonical/concordance/core75-basis-orbits.js
out="$(mktemp -d)"
g++ -O3 -std=c++17 canonical/concordance/core75-all-menu-bound.cpp -o "$out/bound"
"$out/bound"
python3 -B canonical/tools/party.py
```

Check 48 and 128 automorphisms, then compare the representative lists with the two C++ arrays. The depth-nine searches must print zero hits across 19,093,633 and 53,858,168 matrix placements. These counts sum separate searches. The upper witnesses are the words printed by menu.py. The combined fixture runs their frozen copies through Fundamental with inversions, decodes the six states, checks correction and computes both party choices using SymPy. Expect Σ equal to 0 and 32/27 respectively in each chart. Only the basis comparisons are native.

The charge build also compiles [SameAgain](proofs/framework/SameAgain.lean) with the seven historical imports replaced by Mathlib 4.36. The five printed axiom reports use subsets of propext, Classical.choice and Quot.sound. For [E35](registry/THEOREMS.md#e35), retrieve WhichNetScan.py, SameCubeScan.py and SameAgainScan.py together from the same pinned checks directory. Run WhichNetScan.py and SameAgainScan.py with Python in isolated mode, NumPy 2.3.5 and OPENBLAS_NUM_THREADS=1. Both outputs matched the corresponding .log files byte for byte.

### Coherent counts

Run `python3 -B canonical/tools/mixer.py` after the Rust build with SymPy 1.14.0 and Node 24.22.3. The [driver](tools/mixer.py) reconstructs two swaps from the native readings in each chart. It checks the externally supplied conjugation against the [symbolic source](concordance/core76-gaussian-mixer.py), then checks the path sum, purities and realignment trace modulo u²+v²=1. The endpoints have contraction ratio one and the balanced case gives 25/36. No native coherent addition is assumed.

The [integer search](concordance/core77-count-optimum.js) uses BigInt for ordering and floating point only for the displayed gaps. Independently the driver advances the bracketing integer monotonically with each total and checks all 14 reported cap results, including residuals. Expect counts 19723 and 16585 with quartic residual −71201809 at cap 100000.

The Lean 4.36 charge build checks [AllOrNone](proofs/framework/AllOrNone.lean) and [GetsHeavy](proofs/framework/GetsHeavy.lean). Both ports replace five imports with Mathlib. In the latter, field_simp closes the equality in stays so the port removes the trailing ring tactic. All six axiom reports use subsets of the standard three. The original files remain pinned at [E36](registry/THEOREMS.md#e36) and [E37](registry/THEOREMS.md#e37).

### Three-mode preparation and signal reuse

With SymPy 1.14.0 run `python3 -I canonical/concordance/core78-one-particle-count.py`. The [symbolic source](concordance/core78-one-particle-count.py) verifies the realignment and loss identities and twelve signed Pell errors. Expect 125/81 at equal populations. The field argument in [C78](registry/THEOREMS.md#c78) is a written proof.

The standard Lean 4.15 invocation of charge_proofs.py now checks [Reuse.lean](registry/THEOREMS.md#n14) unchanged. Its seven printed axiom lists are empty or contain only propext. The supplemental native run in [intake](INTAKE.md) checks the four banks at [N15](registry/THEOREMS.md#n15). Expect 11 requests for Plane, two for Gate and three each for RankFour and RankEight, with as many inverted controls.

### Uniform preparation and product acquisition

Use Python 3.12 with SymPy 1.14, Node 24.22.3 and the archived build from the beginning of this guide. From the repository root run

```sh
python3 -I canonical/concordance/core79-adaptive-count-obstruction.py
python3 -I canonical/concordance/core80-normalization-arity.py
python3 -I canonical/tools/replay.py
python3 -B canonical/tools/product.py
python3 -B canonical/tools/clauses.py
node canonical/concordance/core84-interface-width.js
```

* [C79](registry/THEOREMS.md#c79) samples primitive norms at five primes and checks exact branch probabilities. [C80](registry/THEOREMS.md#c80) checks ternary witnesses and uniform sizes through 256. The general arguments are in the [atlas](ATLAS.md#when-a-measurement-can-repair-the-three-way-preparation).
* [C81](registry/THEOREMS.md#c81) and [C82](registry/THEOREMS.md#c82) use the archived JavaScript companions for the orbit and choice of panels. Fundamental evaluates 24 product columns per chart on all 256 inputs in four banks. Every fixed-panel deletion loses a class. The host reconstructs the tree from the evaluated columns and checks depths 7, 8 and 9 on 64, 64 and 128 inputs respectively. All 16 individual request inversions reject.
* [C83](registry/THEOREMS.md#c83) checks 14 JavaScript fixtures with 186,368 grades. The two additional native cases use 80 banks of 64 rows. The host supplies basis, pairs and cases, then checks every product and the zero fibre. The standard Lean 4.15 command for charge_proofs.py checks [ProductClause](proofs/ProductClause.lean) without axioms. This verifies local Boolean statements. The scaling reduction remains a paper proof.
* [C84](registry/THEOREMS.md#c84) runs the JavaScript block with its final empty line omitted. It compares exact counts against 185,672 grade evaluations on 700 general test instances and 108,800 on 320 charged instances. Its bit masks are small. The worst-case bound depends on the supplied decomposition.
* The 4.36 Mathlib run of charge_proofs.py includes [NothingLost](proofs/framework/NothingLost.lean) with historical imports replaced. The skew premise belongs to [E40](registry/THEOREMS.md#e40). The two EachOnceScan runs in [E39](registry/THEOREMS.md#e39) reproduced the archived results under the prescribed weights.

### Standalone Mathlib elaboration

The [summary](registry/batch.json) and [receipts](registry/batch.tsv.gz) cover the original two Lean populations. Each row has Git blob, earlier disposition, body digest or exclusion, current disposition and an array of theorem records. Records contain a shortened digest of the constant name, a digest of the printed elaborated type, an axiom bit mask and shortened digests of referenced constants local to that environment. The mask uses 1 for propext, 2 for Classical.choice, 4 for Quot.sound and 8 for other dependencies. Names can repeat across environments. Generated declarations are included. Neither matching types nor matching names prove the equivalence of two arguments.

On Linux with bubblewrap, Python 3.12, Lean 4.36.0 and a built Mathlib checkout at fc4f59e577feb1a4956671bc04ac18aaaf8cd842, use a private temporary directory. Supply the installation roots in LEAN436 and MATHLIB436. The full historical Git objects must be local.

```sh
job="$(mktemp -d)"
python3 -B canonical/tools/batch.py prepare "$job"
python3 -B canonical/tools/batch.py run "$job" "$LEAN436" "$MATHLIB436"
python3 -B canonical/tools/batch.py collect "$job"
```

Use the optional `pending` action with the new job directory after preparation to focus on uncompleted entries. For a full refresh, collect all report directories as extra arguments to `collect`, including the original one. Collection replaces the table, so compare the resulting evidence before staging. The [driver](proofs/Batch.lean) gives each body a fresh copy of the same environment with Mathlib and Lean.Elab.Frontend. Original import lines are removed. An elaborated body succeeded in that environment only. A rejected body can depend on an earlier toolchain. A missing receipt, project dependency, excluded metaprogram or empty result carries no positive conclusion. This experiment does not import arbitrary user plugins or execute source from Drive.

### Signed comparison cuts

Run `node canonical/concordance/core85-signed-arithmetic-tensor.js` to compare 480 ordinary ranks and 1,920 modular valuation tests over ten parameter pairs. The extracted program has the same bytes as the source block in [C85](registry/THEOREMS.md#c85). Its tests concern signed matrices. Normalized quantum amplitudes are an additional model.

For the independent phase example [V92](registry/THEOREMS.md#v92), run the adjacent audit.py function main at the pinned source. The three x,z ranks are 3, 4 and 3. The observed single-packet weights are 0, 516947968/6103515625 and 7424/15625. The calculation in [M37](registry/THEOREMS.md#m37) uses its adjacent check.py and pressure.csv. The replay checked all sixteen support orders, including the nonzero deficit 4056/78125 from projecting before pooling.

Run `node canonical/concordance/core86-robust-signed-tensor.js` for the actual qubit packet. The three 4 by 8 matrices have 494 nonempty square minors apiece. Gaussian valuations at 1+i of the oriented sums are infinite, 24 and 12. The first precision at which the arithmetic rank profile separates reversal from replay is q=14. No such precision separates the phase mutation by Smith data alone.

### Native charge and connected packets

Run the extracted [C87 program](concordance/core87-native-cut.js) with Node and the independent [refinement controls](tools/refinements.py) with Python.

```sh
node canonical/concordance/core87-native-cut.js
python3 -I canonical/tools/refinements.py
```

The first checks 152 ordinary ranks by integer elimination. The second checks polarization on every pair of J8 grades, splits every perturbation on the overlapping cut, then compares coset constancy and the two descent conditions in 8,208 cases. The three lift ranks in the atlas follow from C85.

The following commands extract the additional proof files from their pinned branches into a new temporary directory. Use Lean 4.36.0 and the Mathlib environment specified above for Bank. Run from a Git checkout with access to the pinned objects. The last two Python tests need assertions enabled.

```sh
set -e
d=$(mktemp -d)
paper=b410f04abf2d871ec26e00b45b71d14447edc3b8:new/correspondences/29
band=6b95d72ddd61d5a2f312e72d66907878e45f682c:new/open-exploration-20261228/finster/packet32/band
git show "$paper/Cut.lean" > "$d/Cut.lean"
git show "$paper/chain.py" > "$d/chain.py"
git show "$band/Bank.lean" > "$d/Bank.lean"
git show "$band/check.py" > "$d/check.py"
git show b4df24bfcb4eca475de58e0bd8b12ad209a37b35:new/field-acquisition/Reach.lean > "$d/Reach.lean"
git show 0f64ea1994a42484e42f168ebba46490e523133a:new/peer-audit/Peer.lean > "$d/Peer.lean"
for f in Cut Peer Reach Bank; do lean "$d/$f.lean"; done
python3 -I "$d/chain.py"
python3 -I "$d/check.py"
```

All four files elaborated unchanged. The printed axiom lists use at most propext, Classical.choice and Quot.sound. [V99](registry/THEOREMS.md#v99) covers polynomial identities and the width sequence. [A56](registry/THEOREMS.md#a56) assumes the inequalities from the schedule argument. [M45](registry/THEOREMS.md#m45) covers the scalar estimates. [N22](registry/THEOREMS.md#n22) uses the declared comparison laws. The rank witness modulo 101 and three two-ray controls have separate finite receipts.

For [J03](registry/THEOREMS.md#j03) and [M48](registry/THEOREMS.md#m48), use the same environment and temporary directory. The ledger pins each source to a full commit. Only the eighteen-equation implication and the three scalar estimates are certified here.

```sh
git show 05813d2eddd6cabaa4643e2317c2d71d5e479f1c:new/correspondences/29/Incidence.lean > "$d/Incidence.lean"
git show f37776ff0566dde420664a92df12c34f18aefa99:new/open-exploration-20261228/finster/packet32/sixteen/Orbit.lean > "$d/Orbit.lean"
lean "$d/Incidence.lean"
lean "$d/Orbit.lean"
```

### Uniform preparation and common probes

Run `python3 -I canonical/concordance/core88-ternary.py` with assertions enabled. The [extracted program](concordance/core88-ternary.py) constructs all 4,096 recursive recipes, including 682 doublings. The maximum charged count is 4,248. It checks exact squared weights and the recursion. The coherent sign choice and the action on unused coordinates belong to the [proof](ATLAS.md#when-a-measurement-can-repair-the-three-way-preparation).

The native [Menu.obl](registry/THEOREMS.md#n30) adds four vector tests, covering all 15 nonzero formal readers on the path. See [N28](registry/THEOREMS.md#n28) for the distance law without free fusion and [N29](registry/THEOREMS.md#n29) for a shared list when fusion is allowed. To replay the four independent scalar lemmas of [M50](registry/THEOREMS.md#m50) under the same Mathlib setup, run the following from the checkout.

```sh
git show cb0ff8fee4359b35a71400401cde1b063cbfd9c3:new/open-exploration-20261228/finster/packet32/response/Response.lean > "$d/Response.lean"
lean "$d/Response.lean"
```

### Reader orbits and signed contact order

Run `node canonical/concordance/core89-reader-orbits.js` for the [orbit check](registry/THEOREMS.md#u25). It tests 67 rank-four subspaces and 250 seeded J8 cases. For the [common port order](registry/THEOREMS.md#j10) and the [matrix identities](registry/THEOREMS.md#j09) use Python 3.12 and Lean 4.36.0 from the repository root.

```sh
set -e
contact=$(mktemp -d)
pin=5b91444bc45e963bf6fa8af6c1248cf25177836c
for f in E8.obl U8.obl geometry.py native.py shared.py Triple.lean; do
  git show "$pin:new/oriented-contact/$f" > "$contact/$f"
done
(cd "$contact" && python3 -B shared.py && lean Triple.lean)
```

The eight-port frontier has one pair, (14,9). The sixteen-port frontier has three. The matrix replay reports five declarations with at most propext, Classical.choice and Quot.sound. The four E/U native panels have independent entries in the [recent native ledger](registry/current/native.json). See [J08](registry/THEOREMS.md#j08) for the distinct controller assumptions.

### Four-hit return experiment and Observer 54

Run `python3 -I canonical/tools/temporal_probes.py` in the sparse checkout. This derives the paths, complete response table, fixed lower bound and adaptive policy without loading a supplied tree. For the unchanged local lemmas use Lean 4.36.0 and the following Git objects.

```sh
set -e
work=$(mktemp -d)
observer=b38bbf4b5e0810a244b0318f0fef177d733b35aa:new/observer-composition/endure
git show "$observer/formal/Endure.lean" > "$work/Endure.lean"
git show "$observer/orbit/Unordered.lean" > "$work/Unordered.lean"
git show 19ab8cc41297a5f9447aee1e7796eae5e630b2e0:new/vacuum-continuum/descent/Echo.lean > "$work/Echo.lean"
for file in Endure Unordered Echo; do lean "$work/$file.lean"; done
```

The three files print 14, four and twelve axiom reports. Their lists use at most propext, Classical.choice and Quot.sound. [R35](registry/THEOREMS.md#r35), [R36](registry/THEOREMS.md#r36) and [N33](registry/THEOREMS.md#n33) retain separate paper arguments. The 23 native paths in those two updates contain 22 new distinct inputs. Across 4,396 requests the single unsatisfied assertion is the [deliberate collision control](registry/THEOREMS.md#u28).

### Charged orbit restriction

Run `python3 -I canonical/concordance/core90-charged-orbits.py` for [U30](registry/THEOREMS.md#u30). The replay produced the same JSON as the source report, with 1,792 cases, 152 high-rank cases and 48,255 two-turn pair checks. The test enumerates radical labels for comparison. The compact classification in [U29](registry/THEOREMS.md#u29) uses linear elimination on each queried fibre.

For [N35](registry/THEOREMS.md#n35), run the unchanged Lean 4.36.0 source. Its six local statements use at most propext.

```sh
set -e
work=$(mktemp -d)
git show 14fba842f7d5a2922c1644311ed7e6a6043e4104:new/forced-test/Enact.lean > "$work/Enact.lean"
lean "$work/Enact.lean"
```

### J8 block comparison

Run `python3 -I canonical/tools/charged_blocks.py`. It uses the original eight masks, odd axis squares and union of positive-turn endpoints. It checks complete orbit sizes grouped by reading for the empty record, both quaternionic blocks, the native triad and a single held axis. For the last case the zero reading has two fixed grades and two orbits of size 63. The other reading has one orbit each of sizes 56 and 72. For both quaternionic blocks the test also removes the charge constraint and verifies the merger from (1,5,10) to (1,15) separately on every reading.

## Further sources and replay

Start with the [historical examples and entropy bounds](FOUNDATION-REVIEW.md) or [signed controller and frame experiments](RECEIVERS.md). The [continuation guide](CONTINUATIONS.md#reproduce-the-checks) gives the original embedded programs and separate Lean replay. To locate a module at the correct point in its branch history, follow the [import routes](MODULES.md). A failed standalone check can have a successful [declared-import replay](RECOVERY.md). The original outcome remains attached to its original environment.
