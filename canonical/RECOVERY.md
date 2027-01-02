# Replaying failed Lean sources

The [standalone ledger](registry/batch.json) uses a common Mathlib environment. That environment can create ambiguity in previously valid code through additional notation, typeclasses or names. Some historical files also assume an earlier part of their project has already loaded definitions.

## Follow one of the 270 cases

The [source map](registry/repairs/sources.json) links each original failed blob to a public commit and path. The [audit](AUDIT.md) counts each once. These were the cases left after declared imports, compatibility aliases and the 52 selected sections. A successful compatibility port establishes the statement in the reconstructed input. An archived print list gives evidence about an earlier build. Neither closes a missing physical or mathematical premise.

```sh
python3 -I canonical/tools/explore.py proofs --show remaining --limit 10
python3 -I canonical/tools/repair_status.py --show unresolved
python3 -I canonical/tools/repair_status.py --show 1b4221d8
```

| Evidence | How to read it |
|---|---|
| [125 Mathlib sources](registry/repairs/mathlib-ports.json) | See [examples and assumptions](MATHLIB-PORTS.md). Compare the original body digest, the unified diff, patched bytes, declaration types and axiom sets. Definitions-only success is separate. Counts include generated declarations. |
| [84 direct imports](registry/repairs/direct.json) | 5 unchanged sources and 49 compatibility ports ran in ordinary Lean with 375 named axiom reports. The other 30 need a successful standalone build. |
| [61 retries](registry/repairs/contexts.json) | Separate original, context, added imports and proof edits. An excerpt uses the enclosing assumptions. The intentionally invalid bad.lean is a rejection control. A source with no axiom requests can elaborate without printing a report. |
| [Archived evidence](registry/repairs/history.json) | Across 196 logs on 171 distinct source blobs, 180 logs match every requested name. Six include errors, five have incomplete output and five have no receipt. Several logs can concern one source. The [sealed index](registry/repairs/sealed-index.json) is checked separately against the source and its manifest. |

The [capacity example](CAPACITY.md) compiled unchanged. Its 25 requested names agree with the sealed index. In the partial-trace construction, appending the maximally mixed factor and discarding it are postprocessings in opposite directions. Trace distance contracts in each direction. The rank and capacity separation uses the supplied dimensions and operational definitions. It makes no assertion about absent sibling modules.

In the retry set, the dictionary argument uses symmetry and a silent diagonal for involutivity. The two Boolean sector repairs use the supplied projection, splitting and XOR rules. In the [tetrahedron check](#finite-check-for-the-tetrahedron-sheet), the separate native-computation receipt for EllisSheet depends on Lean.ofReduceBool. The central and third excerpts share one enclosing run. The integer sum and index checks use the generated native_decide dependencies for sums and address. These three receipts add compiler trust. Run `python3 -I canonical/tools/third_finite.py` to recompute the 85 integer products and 2,048 routing cells separately from the Lean compiler. The other accepted axiom lists are restricted to propext, Classical.choice and Quot.sound. Missing project dependencies include MixedWrites, AgainQ, Encounter, Comp14 and Comp18. Matching excerpt text alone cannot supply them.

### Verify inputs or rerun the builds

The following checks require the referenced public Git history. The first validates pins, patch reconstruction and context membership. The second reads the actual archived log and index bytes. Neither invokes Lean.

```sh
python3 -B canonical/tools/repair_status.py --verify
python3 -I canonical/tools/direct_import_history.py canonical/registry/repairs/history.json canonical/registry/repairs/sealed-index.json
```

For compiler replay use Linux, bubblewrap, prlimit, Lean 4.36.0 and built Mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Set LEAN436 and MATHLIB to absolute installation and checkout directories. The tools run with read-only dependencies and no network. For the original 4.15.0 Mathlib revision `9837ca9d65d9de6fad1ef4381750ca688774e608` the cache request returned HTTP 403, and a sampled alternate returned 404. Core-only 4.15.0 replays are separate.

```sh
python3 -B canonical/tools/direct_import_replay.py canonical/registry/repairs/direct.json "$LEAN436" "$MATHLIB"
python3 -B canonical/tools/recheck_mathlib_ports.py canonical/registry/repairs/mathlib-ports.json --toolchain "$LEAN436" --mathlib "$MATHLIB"
```

## Original imports

The [recovery tool](tools/lean_recovery.py) uses Lean 4.36.0. It selects failed bodies from the standalone run, reopens the original Git objects and checks that they match the original body index. Its driver parses the retained headers with Lean and uses a fresh command state for each file. It inspects axioms and local references for each emitted theorem. A changed proof would have a different Git blob identifier.

From the repository root, point `LEAN436` at Lean 4.36.0. Supply the existing standalone preparation directory in `base` and the standalone receipt directories as separate arguments to `prepare`. Use a private work directory because the raw inputs and diagnostics can contain unreviewed historical material.

```sh
base=/path/to/standalone-preparation
recovery=$(mktemp -d)
python3 -B canonical/tools/lean_recovery.py prepare "$recovery/run" "$base" "$base" /path/to/additional-receipts
python3 -B canonical/tools/lean_recovery.py run "$recovery/run" "$LEAN436"
python3 -B canonical/tools/lean_recovery.py collect "$recovery/run" "$recovery"
```

The driver runs under bubblewrap with no network. An optional `--with-mathlib` during preparation includes files importing specific Mathlib modules. Use `run --mathlib` with the built checkout pinned in [REPLAY.md](REPLAY.md). The full `import Mathlib` cohort already received that import in the earlier run. The [direct import check](registry/recovery-mathlib-imports.json) identifies archived Mathlib module names absent from the pinned build. Its result identifies the missing inputs for an exact-import attempt.

[Recovery totals](registry/recovery-lean.json) count original source blobs. Each [receipt](registry/recovery-lean.tsv.gz) records source blob, baseline body digest, disposition, declared imports, first error line, theorem records and the driver digest. Each theorem record identifies its name, elaborated type, axioms and local dependencies by digest or bit mask. An error applies to the tested toolchain and import context. Pending entries lack a completed receipt.

The [coverage totals](registry/recovery-coverage.json) and [coverage rows](registry/recovery-coverage.tsv.gz) reconcile each error in the standalone ledger with these recovery receipts. The rows contain source blob, body digest, combined disposition, individual replay dispositions, matching containing blobs, direct Mathlib import availability and the reason for an absent recovery attempt. A successful replay takes precedence over errors and timeouts from other environments. `outside-recovery` includes failed full Mathlib sources outside the alias cohort and specific-import sources without a receipt. Context matches and available imports supply evidence for a subsequent replay.

A run with `--file-timeout` can defer a slow file at a stated wall-clock budget. Completed earlier receipts survive. The summary identifies cases that reached a deadline. An interrupted run can be resumed in a new directory. Pass earlier resume directories to both commands when collecting multiple attempts. The runner schedules smaller files within each import group first.

Use `collect --prepared` to include a verified preparation from a newer standalone replay in the same report. New eligible sources receive pending status until their recovery attempt finishes.

```sh
python3 -B canonical/tools/lean_recovery.py resume "$recovery/second" "$recovery/run"
python3 -B canonical/tools/lean_recovery.py run "$recovery/second" "$LEAN436"
python3 -B canonical/tools/lean_recovery.py collect "$recovery/run" "$recovery" "$recovery/second"
```

The `--legacy-core` preparation mode uses Lean 4.15.0 with the original core imports. See its separate [totals](registry/recovery-lean415.json) and [receipts](registry/recovery-lean415.tsv.gz). The `--mathlib-aliases` mode uses Lean 4.36.0 with the pinned Mathlib build. It compiles named compatibility aliases for additive cancellation, absolute-value triangle inequality, finite insertion cardinality and empty membership. It then elaborates the original bytes against that prelude and excludes the aliases from its theorem totals.

The [Mathlib compatibility totals](registry/recovery-ports.json) and [receipts](registry/recovery-ports.tsv.gz) record the prelude and result. One recovered theorem, `Stand.never_back` in blob `ca84ede7f489bf2b3e13732ad4b941eac2e3acd1`, concerns integer comparison and repeated addition in a module. If the scalar multiplier of the actor is nonzero and the actor has no integral torsion, returning to the same state would contradict additive cancellation. The compatibility proof uses the current name `add_eq_left` for the same cancellation rule. Its integer hypotheses distinguish the statement from the binary turn involution.

The late source `8f59d4ab050ad3cb30ccee6fe6bbd9fd85ed02ad` replays `ManyQ.cone_many`, `ManyQ.forced_balanced` and `ManyQ.forget_many` with its original imports. Over a linearly ordered commutative ring, the operations on the finite tables are symmetric involutions and distinct operations anticommute. With distinct operation indices, the sum of squared expectations is at most the squared total weight. Saturation by one index forces the expectations on the other indices to vanish. Adding the mix transformed by one operation preserves twice that operation's expectation and cancels the others. The unnormalized gap is four times the original gap plus the contributions from the cancelled squares inside that factor. These three constants and their local dependency digests are in the modern replay receipt.

## Source fragments

The [context totals](registry/recovery-context.json) and [rows](registry/recovery-context.tsv.gz) match fragments from the first-error category “unknown namespace” against Lean sources in the same historical directories. Each row gives fragment blob, containing blob, first line, number of lines and the containing source’s earlier queue disposition. Matching requires a unique occurrence on line boundaries after trimming surrounding whitespace.

The reported standalone failure in the `Domino` fragment can be traced to the matching retained text in `MutualRetention.lean`. The combined file declares project imports that must load before its local declarations can be checked. A matching span supplies the source location for that build. The ledger only records byte containment.

```sh
python3 -B canonical/tools/lean_recovery.py contexts "$recovery" \
  0b49eb63260b413613f7b46c55c70ae35fd457d9 "$base" "$base" /path/to/additional-receipts
```

## Finite check for the tetrahedron sheet

The sheet fixture in blob `9f298fd7555da7019dd6547bf61bdf7a26bd4631` is expensive under full kernel reduction. A separate enumeration applies the specified exchanges to the four labels. It checks the 24 vertices, 36 edges and all twelve six-cycles in the archived order, including the vertex and edge incidence constraints. Exactly four face patterns give even parity at every vertex. This is a checked finite result with its own [receipt](registry/recovery-sheet.json).

```sh
python3 -B canonical/tools/lean_recovery.py sheet "$recovery"
```

## Axis count in the split binary model

The `AxisCount` source is another substantial reduction in the deadline queue. On n binary coordinate pairs with n ≥ 1 its charge is q(x,z) = ∑ xᵢzᵢ, and the axes are singular grades with all distinct pairings equal to one. Every even subset of m axes is independent. Its Gram matrix is the sum of the identity and the all-ones matrix, whose square is the identity when m is even. The largest possible m is therefore 2n+1.

If there are 2n axes, they are a basis. A sum of k distinct axes has charge k(k−1)/2 modulo two. Summing its charge signs over subsets gives the real part plus the imaginary part of (1+i)²ⁿ, namely 2ⁿ(cos(nπ/2)+sin(nπ/2)). The split coordinate basis gives positive Gauss sum 2ⁿ. Hence n is congruent to zero or one modulo four. The sum of the basis axes pairs to one with every basis axis. Nondegeneracy forces any additional axis with these pairings to equal that sum. It is singular only if n is even. This gives the upper bounds 2n+1, 2n, 2n−1 and 2n−1 in residues zero through three.

The [finite check](registry/recovery-axis.json) verifies the archived one- through four-wire banks of sizes 2, 3, 5 and 9. In the four-wire bank, the sum of the first eight axes is singular and pairs to one with each of them. Append this sum to each old axis and add the eight new axes with zero on the old wires. Within the old group the appended self-pairing is zero. Across the two groups the appended pairing is one. Within the new group the original pairings remain one. All the new grades are singular because the wires are disjoint. The construction gives eight additional axes for every four additional wires and attains the upper bound. The argument uses the split quadratic refinement and applies to the symbolic comparison bank.

```sh
python3 -B canonical/tools/lean_recovery.py axis-base "$recovery"
```

## Quaternionic cohomology certificates

The archived source `9c1202db4aa1fc18d6ceb5e8ce2fe026caa8a09e` supplies a bar cycle for the quaternion group and another for the semidirect product of two cyclic groups of order four, where the second acts on the first by inversion. The first uses trivial coefficients in ℚ/ℤ. For the semidirect product, the coefficient action is inversion when the exponent of the first generator is odd. Lean 4.36.0 replays the original source, including the non-coboundary and abelian restriction theorems for both groups. The independent [certificate check](registry/recovery-quaternion.json) verifies each group law, coefficient action, cocycle equation, bar boundary and subgroup quarter table against those definitions and the archived cycle data.

The pairings of the half-valued cocycles with the cycles are −3/2 and 1/2, respectively. A coboundary pairs to zero with a cycle, and an integral adjustment of the cochain pairs to an integer. Each class is therefore nonzero. The quarter tables make each cocycle a coboundary modulo integers on its three listed abelian subgroups. Every commuting triple lies in one of the three subgroups. Any pairwise commuting subset outside all three would supply a commuting triple with a point outside each subgroup, a contradiction. This proves the vanishing on every abelian subgroup from the verified certificates.

```sh
python3 -B canonical/tools/lean_recovery.py quaternion "$recovery"
```

### Remaining failure groups

The 125 Mathlib cases include 63 source bodies with 2,246 kernel declaration reports, one file of definitions, 57 elaboration errors and four timeouts. Among the errors, 24 leave proof goals, ten concern obsolete names, six concern types or interfaces, eight concern constructors, fields or implicit arguments, and nine concern tactics or typeclasses. The timeouts are FreeRadius, expand, EllisObservers and Statement. All four need a completed replay.

The direct-import group has 62 outstanding builds. Of the other 61 retries, 44 passed ordinary elaboration, three used compiled evaluation, one is the expected rejection and 13 still lack full project dependencies. Ten of those 13 are encounter fragments, two are endpoint-depth sources and one concerns composition. Any successful section checks remain scoped to those sections.
