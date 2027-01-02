# Verified continuation

## Current causal cut handoff

Start with [Cut](CUT.md) and [the evidence ledger](CUT-SOURCES.md). [The branch](https://github.com/WILLxORxBILLY/obelisk-everything/tree/frontier/quaternionic-descent/new/quaternionic-descent) was advanced from [41571466](https://github.com/WILLxORxBILLY/obelisk-everything/commit/41571466d918317f49a88803018160c29530c177). The last index and log commit follows [the one-device proof and interactive checks](https://github.com/WILLxORxBILLY/obelisk-everything/commit/534f7f8eae78606a70825310309d57e5ecb067c5). The changes are isolated in new/quaternionic-descent. No merge to main.

### Reproduction

Follow [the sparse retrieval instructions](#resume-without-this-machine) to enter the research directory. With the listed tool versions and Cargo dependencies available, use

~~~sh
unset OBELISK_LANG
work=$(mktemp -d)
sh replay.sh "$work/current" > "$work/stdout"
cmp replay.log "$work/stdout"
cmp acquisition.json "$work/current/generated/receipts.json"
python3 -B test_cut.py
~~~

The two full runs below came from a separate GitHub checkout in the same cloud environment. Both rebuilt the Rust release binary in fresh scratch with the cached locked dependencies and no supplied binary. Both exited 0 and the receipts matched. The [published stdout](replay.log) is the second run. Tools were Python 3.12.14 with SymPy, Node 24.22.3, Lean 4.36.0, g++ 14.2.0 and rustc 1.101.0. See [native scope](NATIVE.md) for the archived comparison stand-in used in place of the missing v8 crate. The historical v6 check below is separate.

| GitHub retrieval | Last addition to replay | SHA-256 of stdout |
|---|---|---|
| 3378bab5031f88f693d448ff627cd2c665760575 | 38 Lean files, finite relations, disclosure, translated and recurrent grades, two-copy closure | `93f864c02f73f824a31f09d8285f1ff636289a786f06310a11c136d7024e2d15` |
| c8362b56de081233adec6e8db6f58e814fe54932 | 40 Lean files, unknown causal graph, sequential signs and classical counterdeployment | `ff8621dd5459f7ee3d52bb115bd714d74973a674c585bd3ac1ce2a4f4f3b7532` |

The last command is separate and uses Python Playwright with /usr/bin/chromium. It passed in both the working tree and at retrieved revision 534f7f8e. At widths 375 and 1260 the [offline lab](cut.html) exercised the interface and graph reversal. Its generated table matched all 65,536 compiled scripts and 65,536 native signs. The 135 question grades, 17 effective capacity settings and nine advance budgets matched. HTML SHA-256 `e5419f1c0ef70eb00fe5be5c18b6cf7f2af10fdf27fbbda6dd4d43c0744f8c8c`.

The complete run includes all five new Lean files. Printed dependencies contain no axioms or subsets of propext, Quot.sound and Classical.choice. No sorryAx appeared. The support and graph implications, numerical moments, orbit and threshold arithmetic, square cancellation and edge propagation are checked at the scopes stated in each file. The graph model, channel proofs, limit argument and analytic estimates are written mathematics. Neither the replay nor an issued ticket is a physical observation.

### Transfer the actual premises

1. [Causal front](CAUSAL-FRONT.md) requires independent localized inputs and the herald secured at the question event or its trusted predecessor. Do not supply any external decoder hint to R. The forced 16-bit capacity belongs to a future boundary, and a direct bypass can carry most of it. [Advance disclosure](OUTSIDE.md) has its own question-only timing model.
2. [One stream](SEQUENCE-CUT.md) has no size cap and requires nonselective output support. Keep the 257-level defect and the entire classical stabilizer machine as controls. A faithful input by itself does not ensure full support after a measurement.
3. [Overlap](CLOSURE-CUT.md) has no size cap or full-support premise. Test independent copies including all persistent memory. The trusted comparator is stronger access than a classical stop answer. If relying only on the [earlier cut](FINITE-CUT.md), see [the finite extension](THRESHOLD.md) for the 511-level upper premise and the 512-level counterexample. Its logical tensor action survives.
4. No hardware trials were conducted. Next mathematical target is a dimension-independent stability bound on high-weight states from approximate closure and diagonal returns. A global operator norm claim on arbitrarily weakly populated states would require additional evidence. For material occurrence keep the [transported duplicate](WORDS-ANCHOR.md) and require a supplied intervention that stays put.

## Previous grounded interface handoff

Read [Ground](GROUND.md) for the conclusions, [sources](GROUND-SOURCES.md) for the evidence ledger and [the earlier anchor](ANCHOR.md) for the original 16-level restriction. The [branch](https://github.com/WILLxORxBILLY/obelisk-everything/tree/frontier/quaternionic-descent/new/quaternionic-descent) was advanced from [b84c4eef](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b84c4eef7eb3814eacf2364d138c9019d543bf6c). All changes in this pass are confined to new/quaternionic-descent. The final index and stdout commit follows [the finite relation replay](https://github.com/WILLxORxBILLY/obelisk-everything/commit/cc6fae44d86b1ba84229a9651259c92a2e13f30c).

### Reproduce from the published code

Use [the sparse checkout recipe](#resume-without-this-machine) below. The original algorithm and dictionary are also linked in [the ledger](GROUND-SOURCES.md). A minimal checkout covers the executable inputs. From this research directory use the following.

~~~sh
unset OBELISK_LANG
work=$(mktemp -d)
sh replay.sh "$work/current" > "$work/stdout"
cmp replay.log "$work/stdout"
cmp acquisition.json "$work/current/generated/receipts.json"
python3 -B finite_rigidity.py
~~~

Four full replays were made in a second checkout retrieved from GitHub, each with a fresh scratch directory, an offline Cargo release build with cached locked dependencies, and exit 0. The final [published stdout](https://github.com/WILLxORxBILLY/obelisk-everything/blob/41571466d918317f49a88803018160c29530c177/new/quaternionic-descent/replay.log) is the fourth run at that historical checkpoint. Building elsewhere needs the crates or a populated cache. Versions were Python 3.12.14 with SymPy, Node 24.22.3, Lean 4.36.0, g++ 14.2.0 and rustc 1.101.0. The [archived comparison stand-in](NATIVE.md) supplies the missing v8 dependency to the original Rust implementation. The historical v6 build described further down is separate.

| Retrieved revision | Last addition to full run | SHA-256 of stdout |
|---|---|---|
| 3c80e1a8353ddde1f3fd09086e753d49e47e2ac2 | 31 Lean files, reachable echo, masks and tracial bounds | `35551118b4e32623403dfc22b870c15680276020c157219afcd031ef2f4f083a` |
| 1e5415d8451ff74701a185803ca440dc36c03adb | 33 Lean files, order experiment, packed reader and positive compiler | `9916a411d607211057384e0339ece2e481b06d24f0d280a0728c2447a40c2dfd` |
| e5867b1487afb0a7b00fafb35edb188d1e5ac4ab | 34 Lean files, active and fixed-data memory | `4e11eabb9ae7156f0e8142f408fe72e626efd2cf63caa4730318cf57c4a63ae3` |
| d4b6e59975480632226395d18b1ba60c377d4ecf | 35 Lean files, one-bit leakage, 39-call cut and trial scorer | `c021f6534df1a886d58e3c82b2846d54ee4dee66409de31feb6448e1cf4aec80` |

The last command above is a separate check added at cc6fae44. The retrieved copy exited 0. It checked all 176 distinct added words on 270 signs, maximum prefix 157, ranks 2, 4, 6, 8, 14, 16 and common conjugation dimension 16. The full run compares the pinned upstream outputs, regenerated sources and receipts. Printed Lean dependencies were empty or subsets of propext, Classical.choice and Quot.sound. There was no sorryAx in the log. The additional Lean files check support, induction, signed-square, dimension, programming and scalar implications. The analytic, channel extraction and physical identification theorems are written proofs with finite components replayed. The published checkout checks reproduction by the same implementation.

### Offline labs and negative controls

At 2b6dceb69ee5ab2be40e17de649258bb44868f46 the second checkout ran the following four commands successfully. The labs use Python Playwright with /usr/bin/chromium at widths 1260 and 375.

* `python3 -B test_buttons.py` compares 6,300 questions against the Python controller and tests paired interventions. [buttons.html](buttons.html) SHA-256 `82543e474ebb2b006748f6aed1c95511d3ebb905661f251a183e268bf0e0a89d`.
* `python3 -B test_ground.py` checks 63 clocks, 5,985 geometric and 8,064 cutoff scores, 63 heavy tails, 65,536 signs and 6,720 hot pairs. [ground.html](ground.html) SHA-256 `1a8ad105b3c88095ba3ef6fa60f613336ca0899e4252eb39af67e36ae7f87f45`.
* `python3 -B test_trial.py` generates 320 simulated tickets and checks losses, missing or reordered records, invalid bytes and prevention of plan overwrite.
* `python3 -B leakage.py` checks all fourteen excluded 13-setting classes, the two feasible classes and 28 uniform four-bit distributions. This and the trial scorer are included in the fourth full run.

### Preserve the distinction on transfer

* [Two buttons](BUTTONS.md) has no hidden dimension ceiling. It needs separate endpoints, unmarked commands, private choices and an exact population law over all finite prefixes. [One leaked bit](LEAKAGE.md) and the [fixed-data apparatus](PROGRAM-PRICE.md) are mandatory controls for different claims.
* [Finite cut](FINITE-CUT.md) uses different private choices. Charge all records crossing the cut. [Finite rigidity](FINITE-RIGIDITY.md) requires the independently justified minimum active size and common dynamics. Keep the delayed-clock counterexample if relaxing that premise. A useful open mathematical target is quantitative stability for the finite channel identification with noise.
* [One installed bank](REACHABLE.md) uses a Bell echo, and [its noise theorem](TRACIAL.md) assumes a tracial hidden input or an explicit population comparison. [The split-order test](GROUND-CAUSAL.md) depends on what a proposed split can learn about interleaving.
* Zero physical trials were performed. A future field record would need the actual endpoint assignments, information-flow constraints, trial accounting and substitution controls. Neither archived program occurrences nor repeated software replays establish those facts. Preserve [the transported bearer counterexample](WORDS-ANCHOR.md) and [the separate phase conditions](LIFT.md).

## Previous physical anchor handoff

**Published branch** [frontier/quaternionic-descent](https://github.com/WILLxORxBILLY/obelisk-everything/tree/frontier/quaternionic-descent/new/quaternionic-descent). Start with [the answer](ANCHOR.md), [the one-call proof](RESET.md), [the exchange proof](EMERGENT.md) and [the duplicate](WORDS-ANCHOR.md). [Ledger](ANCHOR-SOURCES.md) separates the source assumptions and prior art. The pass begins at [e8ca33bc](https://github.com/WILLxORxBILLY/obelisk-everything/commit/e8ca33bcb0f8849e9e7a863d6ada888de12b01eb). All changes are confined to new/quaternionic-descent. The final documentation commit after [tested code](https://github.com/WILLxORxBILLY/obelisk-everything/commit/8e49a4b0776094fd98054d4b6f46b5505afc621c) adds the manuscript, ledger, indexes and [full stdout](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/replay.log).

### Independent retrieval

A separate sparse checkout retrieved each of the following revisions from GitHub. Each run used fresh scratch space, no supplied executable and an offline Rust release rebuild from the locked crate cache. All three exited 0.

| Tested revision | Scope | SHA-256 of stdout |
|---|---|---|
| 8dd62d379e1c5b874c65e7b2ce1fe12bdba44d27 | 27 Lean files through the scalar center tests | `8e3f12ef1122dbb807f3db09843a0f6bea40d096ec5cf241e1dcbf4f8382ce98` |
| de1e079dfb3f1213c41d23a2d973239c57622a9d | 28 Lean files through hidden coupling, echo and forward witness | `63d9159e8fd2964be1858986cd2b7b314ded69293a5fd6cbbad91e7a84280859` |
| 8e49a4b0776094fd98054d4b6f46b5505afc621c | 29 Lean files including reset, polar error and stream price | `c58b0fc4663e9d0bb640b935f72cb82d6a5004dea516e6a26bc927d958af471e` |

Use [the sparse retrieval instructions](#resume-without-this-machine) below. In the research directory run the following with the versions in replay.log. Choose a writable scratch parent. A first build requires the dependencies or a populated Cargo cache.

~~~sh
unset OBELISK_LANG
work=$(mktemp -d)
sh replay.sh "$work/current" > "$work/stdout"
cmp replay.log "$work/stdout"
cmp acquisition.json "$work/current/generated/receipts.json"
python3 -B test_anchor.py
~~~

The final independent run used Python 3.12.14, Node 24.22.3, Lean 4.36.0, g++ 14.2.0 and rustc 1.101.0. The original Rust parser and engine ran with the [archived stand-in for the unavailable v8 dependency](NATIVE.md). The pinned upstream checker outputs and native receipts matched. The historical v6 build below is earlier evidence. The seven additional Lean files check the duplicate and policy argument, finite separation, probe costs, center collisions and algebraic, statistical and spectral inequalities. Printed axiom dependencies were empty or subsets of propext, Classical.choice and Quot.sound. The continuous operator, dimension and matrix identity arguments remain written proofs. This is independent retrieval of the same code, not an independent physical experiment.

The last command is a separate optional offline browser check with Python Playwright and /usr/bin/chromium. It passed at widths 1260 and 375 in both checkouts. The four panels checked 7,967 erasure limits, 12,880 correlation budgets, 2,570 bypass scores and 16,388 coupling settings. [Explorer](anchor.html) SHA-256 `2e9ca6207430631ad2503edec9615e6521180fcc70e23149893a08bfc478b251`.

### Transfer the assumptions with the result

* For actual intervention use [the seven erasure controls](ERASE-CIRCUIT.md). The local simulation checks 3,072 grade windows. Score only data acquired under the matching protocol. Echo, charged reset and two-handle erasure have different null ceilings. There were zero hardware trials in this pass.
* For physical occurrence preserve the moving duplicate, the sealed seventeenth level, the partial exchange and the reused mask as mandatory counterexamples to stronger inferences. A uniform average supplied to the software is insufficient if the device can see the setting. No device score establishes its own upper memory bound.
* For transfer to the core acquisition question read [Center](CENTER-ANCHOR.md). Price the high-character coupling and its inverse. Reusing the same label does not prove restoration of a hidden state. For the geometry keep [Lift](LIFT.md) and [Higher](HIGHER.md) separate. The exchange test discards central phases.
* Further work can target the best robust constants for the minimal connected real menu under drifting hidden states. For an actual installation the first missing evidence is the trusted placement of the local randomization and detector, all participating memory and the behavior under removal or movement of that installation. Published handoffs are evidence of prior analyses only.

## Previous physical boundary handoff

**Earlier branch checkpoint** [frontier/quaternionic-descent](https://github.com/WILLxORxBILLY/obelisk-everything/tree/frontier/quaternionic-descent/new/quaternionic-descent). [Tested code at 3687bb54](https://github.com/WILLxORxBILLY/obelisk-everything/commit/3687bb54eaa0ff327680ab4bec2ffc8454e1ddfb). The following documentation and receipt commit adds the explanatory manuscripts, indexes and the byte-identical final stdout. This pass starts from [06033b58](https://github.com/WILLxORxBILLY/obelisk-everything/commit/06033b58de07ffcb795ec04b4839f4b693fdc947). All branch changes in this pass are confined to new/quaternionic-descent. No other branch was merged or edited.

## Physical boundary verification

Read [Boundary](BOUNDARY.md), then [Handles](HANDLES.md), [Mixer](MIXER.md), [Loop](LOOP.md) and [Lift](LIFT.md). [Sources](BOUNDARY-SOURCES.md) lists the cross-branch evidence, assumptions and prior art. Rebuild from a new destination by the [sparse retrieval instructions](#resume-without-this-machine) below. Run the current replay with OBELISK_LANG unset and compare stdout with [the earlier log](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e8ca33bcb0f8849e9e7a863d6ada888de12b01eb/new/quaternionic-descent/replay.log) at that historical checkpoint.

| GitHub code revision | Independent full run in separate checkout | SHA-256 of stdout |
|---|---|---|
| 98bc101efa050e4caf54cbd1fbd3361cdb5d3b3a | 19 Lean files, through location, timing, remote execution, two uses and persistent memory | `2955f78297f2501ce6c87ec034725bdcbff12be5c39f1615b7c20ba0f5848428` |
| fb883008371bdbc26edab260ac67d68bcdf993c3 | 21 Lean files, adds common handle test, 12-wire circuits and loop checks | `ae82750a5793f0616ee6e037520f4eaa6262e80edf6b0c68b77be17c7b7a25a0` |
| 3687bb54eaa0ff327680ab4bec2ffc8454e1ddfb | 22 Lean files, adds raw physical lift classification | `3a8038fe6c16847050847b13dfdb286d03cafff6c4ab6c8a4f5cd5437867f47a` |

All three exited 0. The final command was `sh replay.sh /workspace/bd-run3 > /workspace/bd3.log 2> /workspace/bd3.err` from this directory in the second checkout. The two preceding runs used indices 1 and 2. Each rebuilt the archived Rust implementation in fresh scratch, offline with the cached locked crates and [documented stand-in](NATIVE.md). Tool versions were Python 3.12.14, Node 24.22.3, Lean 4.36.0, g++ 14.2.0 and rustc 1.101.0. The original pinned outputs, native receipts and comparison logs matched. The new finite Lean arguments include rank and count consequences, trace inequalities, list rigidity, loop parity, projector arithmetic and the query slack. Printed dependencies contain only propext, Quot.sound and Classical.choice or no axioms. No sorryAx was reported. The general circuit, analytic and operator proofs remain mathematical arguments. The historical v6 build is a prior result listed below, separate from these replays.

Browser tests use Python Playwright and local Chromium at /usr/bin/chromium. Both exited 0 at desktop and mobile widths.

* `python3 -B test_handles.py` verified 65,536 polar and signed entries, five scenarios, and both angular cutoffs. [handles.html](handles.html) SHA-256 `2c2eddfc05646fa693b3b66c56cf2d6b9dd8c5a8918bb90447f1e27dc6ebb75d`.
* `python3 -B test_boundary.py` checked 8,687 site routes, 1,515 two-use settings, 1,536 memory limits and 3,003 entropy values. [boundary.html](boundary.html) SHA-256 `bf9cfacb2421b35cd4c60ae2474d2d5f51db7c8af60df19245ae8636f848e68c`.

### Transfer and falsification controls

1. **Protected realization.** Run [the five local controls](MIXER-CIRCUIT.md) before interpreting any scores. A rerouted verifier can pass under substitution. Independent preparation of the named complement and the reference is a physical obligation. There is no apparatus connection, pilot verdict or empirical occurrence claim in this handoff.
2. **Master and entropy.** Keep the same two independent Choi inputs and count every persistent classical or quantum cause in [Memory cut](MEMORY-CUT.md). If a hidden setting persists, the conditional first-use law may change over time. Master VII now gives separate bypass and action results, cited in the ledger. A useful next question is the joint tradeoff for a partially controlled complement and bounded persistent memory.
3. **Physical lifts.** Replay `python3 -B lift.py "$OBELISK_LANG"` after pointing the variable at the built executable. Controlled skips, inverse queries or externally fixed sign conventions change the 45/62 converse. Validate the common antiunitary promise separately from classifying it. Compare [the original cell split](MEMORY.md) before interpreting a phase-redefined command bank.
4. **Higher coherence.** Separate the grade, central and scalar associator questions. Preserve the negative-center triangle and the partial hidden twist in later tests. The material frame result gives no common tensorator for the higher fusion problem.

## Previous occurrence handoff

**Branch** [frontier/quaternionic-descent](https://github.com/WILLxORxBILLY/obelisk-everything/tree/frontier/quaternionic-descent/new/quaternionic-descent) in WILLxORxBILLY/obelisk-everything. **Tested code** [d592841289647c48be7c56ea5fe7274cec4a9ca5](https://github.com/WILLxORxBILLY/obelisk-everything/commit/d592841289647c48be7c56ea5fe7274cec4a9ca5). The following receipt commit updates documentation, source indexes and replay.log. All changes from d86d4614 are confined to this directory. No merges to other lanes.

### Physical occurrence

Start with [CONTACT](CONTACT.md). The main result concerns **counts among the trials actually performed** under a specified physical absence law. Read [OCCURRENCE](OCCURRENCE.md) before applying any of the thresholds. The [offline lab](port.html) contains different test modes. All evidence is proof or simulation. No commands were sent to a laboratory.

A separate sparse checkout pulled the published branch from GitHub and passed a full fresh release rebuild and replay at each of the following revisions. No prebuilt engine was passed. Cargo used the locked crate cache in offline mode. These checks are independent of the working tree, not independent experimental replications.

| Tested revision | Contents at the check | SHA-256 of stdout |
|---|---|---|
| 804a457f0 | 12 Lean files through the three control algebras and retained records | `b4107243e83014cce2f5fe45337845090296cb8af07ce70a9c290f0df6160369` |
| 959ac9f6c | Added the contact instrument and thirteenth Lean file | `23b7a4423bf9524ad96feb5a9b1a78f8eedf339cc47ecd671484c1fdf0b8f969` |
| d59284128 | Added common E/U midpoint replay and lab | [log](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/replay.log) `1417e398739c071a2284641e93301071e9124ac3b37bc3eb0cc9507104c00432` |

The full command was `sh replay.sh /workspace/occ-run3` with OBELISK_LANG unset, in this directory in the independent checkout. Choose an unused absolute path on a new machine. See the sparse retrieval and build instructions below. The earlier historical v6 selection was not rebuilt in this pass. The six new Lean files verify arithmetic, the route filter on arbitrary lengths, finite implications, junction identities and count thresholds. General operator proofs and physical hypotheses are in the manuscripts. The log reported no sorryAx. Thirty QASM fixtures are tracked across five circuit families. Browser validation is separate. Run `python3 -B test_port.py` with Python Playwright and Chromium installed at /usr/bin/chromium. At 1260 and 375 pixels it checked all 6,720 closed pairs, three fields and all 202 contact-count inputs against the exact Python scorer. Lab SHA-256 `1be50249ca943a7a4170402666b487f05fb4bd12bf154859142a30f6b250f64a`.

### Next physical transfers

* **Entropy and source continuity.** [Record identity](CONTACT.md) is the bridge from a counterfactual decoder to observed trial counts. Test the blind absence law by independently removing the source input on randomly assigned control trials. Do not infer the law from the score. Quantifying count guarantees under calibrated departures from subchannel independence remains open beyond the conditional allowances.
* **Master and acquisition.** [Balanced](BALANCED.md) prices source influence on both active orders and tolerates coherent route changes. Its decoder fixes the repeated input arm. It is not a claim about arbitrary switching inputs. [Bracket](BRACKET.md) allows those with a stronger calibrated supply.
* **Protected realization.** [Midpoint](MIDPOINT.md) adds a process test to the proposed state pilot. Keep the two shot sets and rejection rules distinct. For the U chart, the native transport and mask identities are checked. A physical calibrated circuit export would still be needed there. The circuit fixtures use E.
* **Higher closure.** [Junction](JUNCTION.md) gives an active moving pair test and an independent local challenge. Keep the pair-phase supply separate from a physical realization of the ordered Clifford pulses. No list of interpreter successes identifies a material source.
* **Cross-platform context.** [Head snapshots](occurrence-heads.tsv) and [source objects](occurrence-sources.tsv) bind the retrieved updates through the two reads, including Master VI and Core XVI. They do not index private live dialogue. Do not identify a source with a branch, its commit author or a software opcode.

## Earlier matching results and restoration

Start at [MATCHING](MATCHING.md) and [the lab](matching.html). The current original-Rust adaptation of the six upstream files is [CONCORDANCE](CONCORDANCE.md). The exact hidden, noisy, and physical interfaces are [ERASURE](ERASURE.md), [ROBUST](ROBUST.md) and [BYPASS](BYPASS.md). The classification, execution and coherence results are [FLAT](FLAT.md), [ENACT](ENACT.md) and [HIGHER](HIGHER.md). Read [SESSION](SESSION.md) with [SOURCES](SOURCES.md) for the context and retrieval limits.

An independent sparse checkout fetched the published GitHub branch at 004f66e7, 98c3b74c6 and 4a520ed79, each in turn. Each revision passed its full replay with a fresh release build of the Rust compiler, exit 0. No prebuilt executable was supplied to those three runs. Locked crate downloads were already cached. At the last revision the command from this directory was `sh replay.sh /workspace/full-r5` with Cargo in offline mode. [Historical output](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d86d4614f8e997cd71b7040b6a6c8c600d117fcf/new/quaternionic-descent/replay.log) SHA-256 `2c6dfd0d70e0e4b65a71841f747c92d5df5d225274b5c6f28f4ec40f3587a410`. It includes all three pinned JavaScript checks, seven Lean files, matching reconstruction, adaptive and fixed searches, all Rust replay equivalences, the controlled junction and the deletion search. No general Rust compiler correctness claim follows.

Test the new HTML without a server using `python3 test_matching.py` with Python Playwright and Chromium installed at /usr/bin/chromium. It passed at 1260 and 375 pixels including all 480 paths on both menus across the four local sign classes. The lab computes real vectors and every sign in the browser. It uses no network or external dataset. For portable viewing download the raw HTML. The HTML SHA-256 is `a6721a4253c750741a6d959cfc6503919d79aeab27225fb06b899d084ff86161`.

## Resume without this machine

In the first pass a separate checkout was fetched from GitHub at 3d1d3a8c and independently replayed, then fast-forwarded to 3c14d742 and fully replayed again with a fresh Rust build. Both exited 0. This tests restoration from the remote. No running session or remembered tool state is necessary.

For a minimal checkout with all executable inputs, use an unused destination.

```sh
git clone --no-checkout --filter=blob:none --depth=1 --single-branch \
  --branch frontier/quaternionic-descent \
  https://github.com/WILLxORxBILLY/obelisk-everything.git quaternion-replay
cd quaternion-replay
git sparse-checkout set --no-cone '/AGENTS.md' '/START-HERE.md' '/FRONTIER.md' '/provenance/' \
  '/new/quaternionic-descent/' '/new/joint-acquisition-frontier/quaternionic*.js' \
  '/new/joint-acquisition-frontier/QUATERNIONIC*.md' \
  '/new/joint-acquisition-frontier/algorithm-derived-controller.cjs' \
  '/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/' \
  '/obl-20261223/obl/obelisk-core-stand-in/' '/2-core-and-proofs/20261222-repo-obelisk-v6/core/'
git checkout
git rev-parse HEAD
cd new/quaternionic-descent
work=$(mktemp -d)
sh replay.sh "$work/current"
cmp acquisition.json "$work/current/generated/receipts.json"
sh historical.sh "$work/historical"
```

Use Python 3.12 with SymPy 1.14, Node 24, Lean and Lake 4.36.0, a C++17 compiler and Rust/Cargo with access to the locked dependencies. The tested versions are in [replay.log](replay.log). The copied historical Cargo manifest is pointed at the supplied v8 stand-in in scratch. Set OBELISK_LANG to an already built compatible executable to skip that build. [historical.sh](historical.sh) copies the v6 core into the requested scratch path. For the full source and Analysis links use a full checkout. Before future commits follow the repository identity preflight.

[atlas.html](atlas.html) is self-contained. Download the raw HTML and open locally. Optional regression check on Linux with Python Playwright and Chromium at /usr/bin/chromium runs as `python3 test_atlas.py acquisition.json`. It exercises desktop and 375-pixel controls, checks both double turns and the return after four, changes the cycle gauge and bypass, and compares every acquisition witness. It passed here. No network is used by the atlas.

## Evidence and limits

* [Pinned outputs](pinned.log) and [native manifest](native-replay.json) compare byte-for-byte. The 54 native judgments in native.py are separate from the batch cycle checks. [acquisition.json](acquisition.json) contains all 160 signed pulls, with 72 minus signs. The additional compulsory tests include every single missing bar and every deleted actor from the twelve-label query design.
* [New Lean file one](SignedDescent.lean) checks the two concrete signed parity contradictions for arbitrary sign functions. It also passed Lean 4.22.0. [File two](CycleGauge.lean) checks normalized integer gauge cancellation and the local pairing. All seven Lean files from that earlier pass have no sorry, bespoke axiom or native_decide. PairPivot covers the common intermediate bound and Pasch identity, FlatArithmetic and FlatWalsh the dimension and Walsh arithmetic, enact the elementary gates, and higher the mixed test and pentagon. The 4.36.0 axiom outputs list only propext, Quot.sound and Classical.choice. The larger classification, orbit, Smith and information arguments are written mathematics with finite checks where indicated.
* The [historical target selection](historical.sh) built with **257 Lake jobs** and exit 0 in isolation, including QuaternionClass, QuaternionFourClass, QuaternionFiveClass, NappeSpinLift, WilsonLift, QuaternionShaExact and LocalTomography. The [filtered log](historical.log) records selected lines and the four checked axiom outputs. Historical linter and deprecation warnings were left alone. This was neither a whole-library axiom audit nor a build of the Mathlib Analysis layer. [Source ledger](SOURCES.md) records the missing direct conversation and the verified v6 blob identities.
* The index lower bound in [COMMON](COMMON.md) depends on the cited maximal-subgroup classification. Its 61,440-state upper construction is executable without that classification. Reported physical costs are model-specific. We did not establish device occurrence, unrestricted measurement optimality, a scalar action on arbitrary non-pointed defects, an optimal noisy memory curve, or full geometric gluing.

## Checkpoints

| Revision | Recoverable milestone |
|---|---|
| 108cb936 | Inputs, actual closure and pinned results |
| 102a4038 | Full H³ blindness, twisted obstruction and Lean parity proof |
| 0d37e63c | Relative Smith calculations, fourth and fifth degree, phase tables and calibration |
| b9a7f362 | Native executable bank, sign algorithm and manifest |
| 3befb170 | Real memory, full normal link and normalized cycle oracle |
| 3d1d3a8c | Replay harness, atlas and Lean gauge certificate |
| 3c14d742 | Sharp common reference, pure states, historical checks and fourth atlas panel |
| b5eb1066 | Complete flat locus, two shells, scalar restrictions |
| 08df83a6 | Mixed obstruction, scalar threshold and moving covariance |
| eb7e4573 | Reversible charged-register classification and concrete gates |
| 004f66e7 | Imperfect hidden game, exact erasures and balanced order reference |
| 98c3b74c6 | Cancellation-derived matching, four exact query prices and Rust compatibility |
| 4a520ed79 | Common eight-grade fixed optimum for all 1,024 fibers and interactive inversion |
| 4d96c31bd | Eight positive probes and fifteen two-port settings |
| 161ccb59a | Carrier continuity and adaptive reuse |
| 558935d0c | Circuit faults and anomalous junction contacts |
| bca8a4fbb | Six active calls, grouped blind command test, information price |
| 804a457f0 | Arbitrary targets, three field-dependent optima, joint leakage law |
| 959ac9f6c | Actual contact counts and adaptive scorer |
| d59284128 | Two midpoints, calibrated Clifford-only verifier and contact-count lab |

## Earlier cross-session transfers

* **Joint acquisition and language.** The six pinned case files remain byte-identical in cases/. To rerun just the interpreter transfer use `python3 concordance.py "$OBELISK_LANG"`. Respect the one-model rule, binary product grouping and parity composition. The matching addresses use the volume order of §1. Recompute sign conventions on changing the axis ordering.
* **Integration and entropy.** The grade-only challenge supports the explicit loss-to-entropy proof. For T writes the exact integer plateau uses the stated full service and a sufficiently small positive noise bound. The general optimal dimension curve remains open. The erasure results concern surviving equations at zero error.
* **Master, protected realization and observer.** Do not reuse the 30-bit joint price for sharp adjoint histories, coupled price roots or nonorthogonal program states. The 13-turn program exposes one bit in its full hit log. Test visibility after record cleanup. The order test and the identity bypass have different phase freedoms.
* **Higher and geometry.** Test dependent silent menus, including the Master III quartet, against the cocycle and stabilizer obstruction of HIGHER §6. A second target is the minimum moving register for gauge-invariant cycle responses, in place of all fixed-convention mixed scalar values. The scalar extension proof gives no automatic resolution of the unpointed defect theory or physical occurrence.

Keep the free character action, actual nine normalized bars and axis-versus-full-link comparison as falsification controls. No messages or merges to other research lanes were made.
