# Lean import source routes

The module route ledger records where a direct project import could have found source in the *same Git tree* as the importing file. The ledger includes a file's introduction, revisions and deletion. It also records a changed candidate or ambiguity when the importing file itself stays unchanged. [Route summary](registry/current/module-routes.json) · [Compressed routes](registry/current/module-routes.tsv.gz)

## Generate the ledger

From the repository root run **python3 -B canonical/tools/module_routes.py** after the historical source inventory. An alternate inventory directory can be passed as the sole positional argument. Use **--fetch-missing** in a partial clone to retrieve only missing Lean objects from the verified origin. This does not fetch package dependencies or update research refs. The default run uses existing Git objects.

The input is the current manifest's commit tips. Read Git changes in reverse topological order using each commit's first-parent diff. Root commits start empty. File changes are applied to the first parent's Lean path map. The traversal checks the whole parent graph and compares Lean deltas and the distinct regular Lean blob set against the history and lineage ledgers. No source or build step is executed.

For each direct import A.B, try the file A/B.lean in the importing file's directory, then each enclosing directory up to the repository root. If this finds no candidate, try matching the suffix A/B.lean anywhere in the same tree. Search and resolution are case-sensitive. The first ancestor hit is encoded as ancestor. A unique fallback is suffix, two or more fallback candidates are ambiguous, and no candidate is missing. Duplicate candidate paths count as ambiguous even when their contents agree.

A row contains the commit, first parent, opaque source path key, event type, raw Git status, old and new modes, old and new blob IDs, then a JSON array of imports. A file event records the Git delta. A context event records a changed import resolution with the same importing blob and path. A first parent or raw status of dash indicates no parent or no path delta respectively. Each import contains the opaque module key, disposition and zero or more candidate pairs of opaque path key and Git blob ID. Path and module keys use the first 32 hexadecimal digits of SHA-256 over the raw path or normalized module spelling. The manifest and lineage hashes in the summary identify the exact inputs. Optional batch counts refer to the specific batch receipt hash also recorded there.

## Use the routes to recover a project

A complete direct route indicates a source candidate for every parsed project import at that commit. It can help select a checkout or reconstruct a candidate module root for a previously standalone failure. The summary joins source IDs to the published batch ledger and labels the earlier outcome. It includes earlier project rows because the standalone runner explicitly deferred local imports. Validate the full source closure, versions and toolchain before admitting a proof. Ambiguous rows require a package or project-root choice supported by the historical configuration.

This is an index of repository source candidates. It does not reconstruct Lake configuration, generated modules, lifted package paths, deleted dependencies outside the authorized history or exact historical Lean installations. A source candidate may itself have unresolved imports, a cycle, version-specific syntax or missing generated code. Imports in Init, Lean, Std and Mathlib are omitted because those namespaces are usually supplied by the toolchain or Mathlib, even when local copies exist. Other package modules may appear as missing when their dependencies lived outside the repository. The scanner recognizes ordinary leading directives, nested comments, and public, meta and all import spellings. It records module names and routes without preserving duplicate directives or their header modifiers. The resulting routes do not certify Lean parsing or elaboration.

A fixed team review can reproduce these candidates after the next manifest refresh without running archived code. Any later replay should preserve the route's source commit and proof evidence separately. [Proof replay](REPLAY.md) · [Intake](INTAKE.md)

## Check a deferred project

At commit 3ef4b16f, Population.lean (blob 000f146c) routes directly to Erasure.lean (f4f3c4fd) and Fan.lean (f7363120). The standalone batch deferred it as a project source. Fan's Device import has five suffix candidates. Inspection of the four distinct contents identifies the 60f0ce93 candidate as the one exposing Anon.Device and the corresponding response operations. The earlier disagreement-bridge build script establishes a further input root and v6 package build, including Bound.lean at 0761e826. This is a candidate reconstruction tied to that commit and those source bodies. It still requires a full closure replay.

The ExteriorBank1b.lean source (002b2f5f) provides a second example. At its named location the nearby ExteriorCheck.lean (91af307a) leads to ExteriorCover.lean (aea666cf). A renamed copy of the same bank lacks that ancestor context and finds both 91af307a and 6fc7371b as suffix matches. A local source's blob alone does not identify its historical environment. Use the path key and commit in the row to distinguish these cases.

## Same-tree compilation of the retention context

The fragment ledger contains 130 matches for 66 distinct fragments in 18 parent blobs. At the pinned tree 0b49eb63260b413613f7b46c55c70ae35fd457d9, the route traversal reaches the missing module **Obelisk.Readings.Seed** from 16 parent blobs that cover 62 distinct fragments. The other four occur in two C76 composites. Their StandardComplexity import leads through the exact PanelCost source to **ObeliskV6.Analysis.Record.PanelEntropy**, for which the tree has no module candidate. Other required release imports are also absent or ambiguous. [Fragment matches and pins](registry/recovery-context.json)

In a fresh module directory screened by a network-isolated runner, Lean 4.36.0 built unmodified PairingGram, PairingLoopSemantics and Recovery from the same Git tree. The PairingLoopSemantics suffix also matches a guard file. Its contents import that very module, so the test used the implementation at blob 6203ac9ccf4974a45863d390bcb30f1c01b7503f. The exact MutualRetention parent at blob 8bf2cbdf1c5f2d7b369d76c1587888946f7dc6be failed before its declarations at the missing Seed object. The module is absent at its expected suffix. The same tree's two Seed.lean basenames are generated native certificates and lack the Seed.rule and Seed.both used by the proof. AnchorUse, SharedReference, Synchronization, BoundaryLaw and RelationalBoundary also stopped at the same missing object when compiled directly. None of the 66 fragments has a successful full-parent replay in this pass.

The tree contains a Palomar Visibility.lean source at b0510c4e75d0924c8eb2b17e9402d56f1aeaa1d5 with the ConfinementClock declarations. It is a related source under a different module path. Isolated runs with 190-second and 900-second elapsed limits returned without an object file. The full visibility compile and its identity with the imported TwoPortVisibility module remain unverified.

### Reproduce the import boundary

Use an isolated working directory and the Lean 4.36.0 compiler. The three prerequisite modules use Lean core imports. The diagnostic stops before reading the parent's later missing packages.

~~~sh
set -eu
pin=0b49eb63260b413613f7b46c55c70ae35fd457d9
retention_work=$(mktemp -d)
core=2-core-and-proofs/20261222-repo-obelisk-v6/core
retention=3-studies/exchange-and-witnesses/SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/internal/first-event/mutual/emergence/relation/retention
mkdir -p "$retention_work/ObeliskV6/Bridges" "$retention_work/Obelisk"
for module in ObeliskV6/Bridges/PairingGram ObeliskV6/Bridges/PairingLoopSemantics Obelisk/Recovery; do
  git show "$pin:$core/$module.lean" > "$retention_work/$module.lean"
  test "$(git hash-object "$retention_work/$module.lean")" = "$(git rev-parse "$pin:$core/$module.lean")"
done
git show "$pin:$retention/MutualRetention.lean" > "$retention_work/MutualRetention.lean"
test "$(git hash-object "$retention_work/MutualRetention.lean")" = "$(git rev-parse "$pin:$retention/MutualRetention.lean")"
(
  cd "$retention_work"
  export LEAN_PATH="$retention_work"
  for module in ObeliskV6/Bridges/PairingGram ObeliskV6/Bridges/PairingLoopSemantics Obelisk/Recovery; do
    lean -j1 -s65536 --root=. -o "$module.olean" "$module.lean"
  done
  lean -j1 -s65536 --root=. -o MutualRetention.olean MutualRetention.lean
)
~~~

The last command reports that the object file for Obelisk.Readings.Seed does not exist. In the execution reported above, bubblewrap restricted network access and mounted the toolchain read-only. The diagnostic command preserved every extracted source byte. The missing object is dependency evidence. A separate harness checked the compiled support modules. It reports Classical.choice for Obelisk.recovery_iff_constant_on_fibres, and propext, Classical.choice and Quot.sound for PairingLoopSemantics.loops_counts_components.

### Guarded Seed compatibility port

[The retention replay](proofs/retention/README.md) supplies a new implementation of the three Seed theorem signatures recorded in the archived v7 theorem ledger. Lean 4.36.0 checked the Boolean identity and flip models, the fixed-point consequence with a third port, and generated-hull closure under the public exchange definitions. Four unchanged theorem bodies from AnchorUse then elaborated against the port. They are Return.seedCases, Anchors.hull, Anchors.still and Anchors.singleton. The seven declarations report propext, Classical.choice and Quot.sound, with no additional axioms.

The AnchorUse blob contains 52 distinct matched fragments verbatim, including the ones previously located in its five earlier composites. Their membership in this larger parent offers one build target. The other ten retention fragments occur in the encounter-origin New.lean and Probe.lean. Those sources use the v7 Obelisk environment and the concrete MixedWrites.Persistent, AgainQ and Encounter namespaces. The tracked v6 Obelisk.lean candidate has 477 direct imports and no direct MixedWrites or Encounter import. A declaration spelling scan across the 10,008 Lean blobs in the working lineage found no matching namespace declaration for MixedWrites, AgainQ, Encounter.Weave, Encounter.Export, or Encounter.Composition. Compound namespaces can be built through nested declarations, so the scan is a source lead. The archived encounter-origin Check.md explicitly requires the built v7 workspace and its local dependency cache. The referenced pin and environment files are absent in this tree. These ten fragments remain blocked on that source closure.

A separate [integer-line replay](proofs/retention/README.md#integer-line-fragments) compiled 13 of the matched fragments against exact selected prerequisites and standard Mathlib modules. It establishes the incidence fibre criterion, the rooted-domain recovery theorem, sharp finite label capacity and the adaptive history bound. The archived proof bodies in those spans are unchanged. The complete AnchorUse module remains a separate build target.

The [quantum-memory replay](proofs/retention/README.md#quantum-memory-fragment) checked a fourteenth complete fragment, using the original Budget and Seven declaration bodies. Its sharp dimension bound applies to normalized finite ensembles with an inner-product-preserving binary readout and zero error in each tested branch.

The later AnchorUse replay compiled the remaining 38 fragments available in that parent. It uses the Seed port, the integer-line declarations and Mathlib's countability instance for optional rationals. In all, 52 of the 62 retention fragments have compatible proof replays from verbatim source spans, and ten still require the encounter-origin dependencies. The four C76 fragments remain outside this retention replay. [Semantic replay](proofs/retention/README.md#projective-line-and-synchronization-fragments) · [Fragment and axiom receipt](proofs/retention/receipt.json)
