# Every theorem in the frozen study replay

## Result

The original plan names **460 study modules**. Its unchanged build produced 457 passing objects. The audit read **10,672 constant records** from those objects, including **6,992 theorem records**. All 6,992 were checked for transitive axiom dependencies irrespective of whether the author requested a printout. No checked record used an axiom outside `propext`, `Classical.choice` and `Quot.sound`. None of the checked study modules introduced an axiom. No theorem was marked unsafe. The other three inputs remain recorded as failures under their original import selection.

- [modules.tsv](modules.tsv) gives one row per frozen key, source and object digests, original path, counts and status. Seven passing modules contain zero theorem entries.
- [constants.tsv](constants.tsv) contains all constant records, including private and generated declarations. The key is the pair of frozen module key and Lean name. A declaration can recur in different studies. The theorem count includes 574 private and 2,174 internal names, with overlap. It measures checked theorem records, including generated lemmas, rather than distinct mathematical results.
- [summary.json](summary.json) gives machine-readable counts, the checkout and compiler versions and the auditor digests. [flagged.tsv](flagged.tsv) contains its header only. All 22 records marked unsafe are generated `ctorIdx._impl` definitions. Their status is visible in the inventory.
- [differences.tsv](differences.tsv) records every discrepancy between a compiler export and a fresh traversal. All fresh results matched the separately computed graph closure.
- [log-summary.json](log-summary.json) accounts for 2,213 explicit `#print axioms` lines from the passing inputs. The audit matched 2,202 outputs in the logs and 11 outputs captured by passing `#guard_msgs` checks. Of those, 2,188 were study queries and 25 queried 21 [external v6 declarations](external.tsv). In 67 printouts Lean shortened `Classical.choice` to `choice`. The comparison confirms the full name against compiler records and an open Classical namespace. [log-exceptions.tsv](log-exceptions.tsv) contains its header only.

## Three readings of one proof

Axiom dependencies are properties of a formal proof or definition as submitted. A smaller set might suffice for a different proof. Hypotheses in the statement remain hypotheses. An axiom audit cannot establish that a physical interpretation is true.

1. **Compiler export.** The auditor reads each object's own axiom table and checks it against Lean's `collectAxioms` on the imported name. It verifies the resolved object path, direct study imports, constant count and unique entries per object. Mutually incompatible versions of a module run in separate Lean environments.
2. **Fresh Lean traversal.** For every root separately, [ObeliskAuditEntries.lean](ObeliskAuditEntries.lean) starts Lean's collector with a new state and disables the exported shortcuts for all study names in the batch. This retains the compiler's axiom tables for external dependencies.
3. **Graph closure.** [collect.lean.in](collect.lean.in) also extracts direct references from each constant's type and, as applicable, its body or constructors. [audit.py](audit.py) resolves 41,708 directed references among the passing studies, with zero ambiguous references. Write \(B(x)\) for the axioms of external dependencies of \(x\), including \(x\) itself if it is an axiom. On the study graph solve

   \[
   A(x)=B(x)\cup\bigcup_{x\to y}A(y).
   \]

   Initialize every set to \(B(x)\) and propagate additions to predecessors until no set changes. Every inserted element has a finite witness path. Conversely, induction on the length of a path shows every reachable element is present at termination. The graph and axiom labels are finite, so the algorithm terminates with the least solution even for cycles.

**Why preserve all three columns?** Lean 4.36 stores intermediate results while traversing cyclic references between inductive types and constructors. A shared traversal can record a smaller set for an intermediate declaration. In this replay the exported table and the two fresh calculations differ for 12 constructors, three inductive declarations, one generated definition and two generated theorems. The theorem names are `Forcing.Bridges.Interactions.Coefficients.diag` and `.even`, projections of the structure at `input/939c2a33daa4ec5e/Interactions.lean`, lines 87–90. The exports are empty. Both fresh calculations include `propext`. Thus 956 theorem records have an empty set under the fresh method, compared with 958 in the export table. None of these differences introduces a nonstandard axiom.

The collectors share the pinned Lean installation, object format and external dependency tables. The graph calculation independently checks propagation within the study selection. It leaves the external libraries at their compiler-reported dependencies. This procedure inspects compiled declarations. It does not independently re-elaborate the original study inputs or replay the whole dependency library from an empty kernel. The upstream source replay and the extra kernel work have separate records.

## Reproduction

Use Lean 4.36.0 with the built checkout at commit `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`. Use a working copy of the package, since `replay.py` refreshes its local logs. Run from the directory containing `plan.json`. The example assumes this directory is installed as `extended`. The environment variable `V6` selects the reference checkout, defaulting to `~/Developer/obelisk-v6`.

```sh
export CACHE="$(mktemp -d)"
export REPORT="$(mktemp -d)"
python3 replay.py
python3 extended/audit.py --checks "$PWD" --objects "$CACHE" --output "$REPORT" --fresh
python3 extended/compare_logs.py --checks "$PWD" --output "$REPORT"
python3 extended/repaired.py --checks "$PWD" --objects "$CACHE" --output "$REPORT"
```

Run each line even if the original replay exits 1. That exit is expected for the three original failures. The audit returns 2 for incomplete coverage, 1 for an inspection error or a flagged declaration and 0 for complete clean coverage. The recorded original run returned 2. Reusing a populated cache makes updates incremental. The auditor's own cache keys include the compiler, checkout commit, auditor sources, study source and object hashes and dependency fingerprints. Use `--fresh` whenever external builds change. For the reported run, rechecking the entire original selection with a fresh auditor cache and `--batch 32` produced byte-identical module, constant, discrepancy, flag and summary files. Set `--batch 1` for one study root per process.

## Separate dependency selection and repairs

The initial failure of `0ae3842dec2d73a6/Kernel.lean` involved two versions of the same module names. The first import path supplied a `FourPoint.Rules` declaration, which collided with the draft's own declaration. It also selected variants of `Scalar` and `Discriminant` missing definitions used inside the draft of `Singular`. Renaming `Rules` alone leaves that dependency inconsistency unresolved.

[repaired.py](repaired.py) gives each Kernel variant one coherent set of dependencies. It selects the frozen draft versions `8862383c5a75a0b4/Scalar.lean`, `1947b254254595a6/WordLaw.lean` and `496dae3ed5aacd2b/Discriminant.lean`, then recompiles the unchanged `Predict`, `Attain` and `Singular` sources against that selection. It builds the original Kernel and the separately renamed copy under the same prerequisites in distinct object directories. It also compiles the two proof-script corrections in `FiniteTorsion` and `Sixteen`. No study source or reference object is modified.

[ReplayRepairs.lean](ReplayRepairs.lean) reads each coherent group of compiled objects, imports only its prerequisites and checks that none of the targets is already loaded. Before submitting the declarations to Lean's kernel replay, it rejects every unsafe or partial constant and every pre-existing name. After replay it verifies that each declaration is present. The Python driver compares the kernel counts with the independent object inventory. This check starts above the resolved imports. It covers the repaired targets and the three rebuilt intermediates, while their remaining prerequisites come from the pinned dependency builds.

With that selection the **unchanged** draft Kernel passes. Its frozen key and digest remain identical to the original failed row. The distinction is the import graph. One can therefore report 457 successes under the original plan and a further unchanged source under a documented alternative dependency selection. Only the two context files in this selection needed source corrections. The renamed draft is retained for comparison and must not be double-counted as a second recovered original.

| Separate record | Scope | Result |
|---|---|---|
| [Re-selected original](reselected/constants.tsv) | Unmodified Kernel | 8 constants, 5 theorem records, no flags or disagreements |
| [Repaired copies](repaired/constants.tsv) | FiniteTorsion, Sixteen and renamed Kernel | 19 constants, 14 theorem records, no flags or disagreements |
| [Kernel replay](repair-context/kernel.tsv) | Seven rebuilt objects, including the two distinct Kernel variants | 83 constants, 69 theorem records, all accepted |
| [Combined dependency context](repair-context/summary.json) | 85 objects in isolated import groups | 1,532 constants, 1,154 theorem records, zero flags, one inductive export difference and 228 matched print checks |

These rows overlap. [The resolved plan](repair-context/plan.json) records every selected dependency and [the module table](repair-context/modules.tsv) records its hashes. The [execution log](repairs-run.log) contains all seven replay outcomes. [Repeat digests](repeat.tsv) document the two full passes over the original inventory.
