# Audit scope and evidence

[Search statements and source](index.html) · [Read the mathematical argument](README.md) · [Counts](data/summary.json) · [Per-checkout revisions](data/checkouts.csv)

Checked on December 11, 2026. Main v6 revision b52ee00427ee9f7ac1e694f1b616ac3aac4450c8. Lean 4.36.0. All new proof files and reports live here. The main checkout and its locked primitives were left intact.

## What was checked

| Layer | Scope | Evidence |
|---|---|---|
| Project sources | 11,157 Lean file appearances across seven checkouts, sibling projects, the new controls and 238 entries in top-level zip archives. Deduplication by SHA-256 leaves 1,734 byte-distinct sources, including seven new controls. | [Inventory](data/inventory.json) · [Every path](data/paths.csv) · [Source hits](data/source.ndjson) |
| Live v6 library | All 10,990 live names and their reported axiom lists matched the imported compiled environment. The repository audit, wall check and primitive checksum passed. The existing v6 build supplied the imports. | [Repository checks](data/repo.log) · [Statements](data/theorems.csv) |
| Supplementary proofs | 27 files in the original construction and 25 further modules, including seven new ones, rebuilt in a fresh temporary directory with warnings treated as errors. All nine files of the pooled development agree with the copies used here. | [Replay](data/replay.log) · [Additional modules](data/extra.log) |
| Lean declarations | 48,848 constant records, including generated helpers, from 741 contributing modules among 743 selected imports. The index merges repeated names and unions their references, yielding 48,798 distinct names. | [Kernel extraction](data/kernel.ndjson) · [Extractor](code/Walk.lean) |
| Archived claims | 6,751 archived statements and their listed axiom dependencies were read from the archived guard catalogue. Archive, other worktree variants and unselected supplementary projects received source checks. No independent kernel rebuild is claimed for these. | [Archive catalogue](../../obelisk-v6/archive/PROVED-archive.md) · [All statements](data/theorems.csv) |

The scan excludes dependency trees, caches, vendored code, symlink directories and this report's instrumentation. It includes the proof sources under control. Every copied file remains traceable through the hash table. Source classification uses a lexical pass over nested block comments, line comments and strings. It is a way to find leads. The independent Lean extraction checks elaborated types, proof references and axiom dependencies of the imported declarations. A catalogue comparison checks names and axiom lists, not byte equality of every elaborated statement against a clean rebuild.

## Admitted proofs and external assumptions

No active source occurrences of sorry, admit, sorryAx, axiom or native_decide were detected. The scanner counted 21 occurrences of sorry, 37 of admit, one of sorryAx and 66 of axiom in text. Four unsafe entry points serve the dependency and hypothesis inspectors. The skipKernelTC occurrence is a refusal to replay without kernel checking. [Token counts](data/vocabulary.csv) · [Source scanner](code/sources.py).

No selected declaration depended on sorryAx or a custom axiom. The only Lean axioms returned were propext, Classical.choice and Quot.sound. That says nothing about the truth of a theorem's hypotheses. [The external-input register](data/external.csv) has **82 distinct** live statements. Of these, 77 carry cited hypotheses, four carry an external conjecture and five carry external certificates. Tags overlap. An untagged modeling assumption can still be essential.

[Shortest reference paths](data/reach.csv) cover 34 selected results. For each, the traversal follows every local type or proof reference, including definitions, through the selected module set. [The root counts](data/reach-summary.csv) distinguish direct proof reachability from a source import. The four aligned roots use 205 distinct local declarations. Including the generalized criterion raises the union to 267. The criterion itself reaches 200. No external-tagged live theorem or automatically strengthened live theorem occurs in that union. Forcing.Recovers and Pooled.other occur in the criterion. The generic Cohen construction, the signed-charge derivation, an NP solver and a physical source of paired preparations are absent from that proof.

## Negations and removal tests

The indexed types contain explicit Not, Ne, False or Bool.not after elaboration. The input column concerns the domains of outer universal quantifiers and implications. The result column concerns what remains, including nested conditions. Input and result overlap in 185 live statements. The 1,000 live types with negative inputs and 838 with negative results thus cover 1,653 distinct statements. These counts concern syntactic occurrences. A theorem mentioning a negation can be an equivalence, and definitions can hide negation. The independent source index also includes Boolean false, inequality and exclusion notation, proof tactics, names and prose.

[Every recorded premise](data/premises.csv) includes a zero-based binder index counting all arguments, an occurrence flag for the proof term and a flag for the type that follows. [The 1,454 negative premises](data/negatives.csv) span live statements and 400 supplementary theorem entries. Their outcomes are exhaustive for this selection.

| Count | Result |
|---:|---|
| 13 | [Removed unchanged from proof bodies](data/removed-negative.csv) across eleven published statements, with bound variables reindexed. |
| 7 | A leading lambda could not be matched. [Seven explicit counterexamples](code/Witnesses.lean) refute deleting these entire premises while leaving the rest fixed. [Lean output](data/witnesses.log). |
| 5 | These occur on the fraction paths. [A new proof removes one and counterexamples refute the other four deletions](code/Five.lean). [Verdicts](data/fraction-negatives.csv). |
| 1,429 | The binder occurs in the current proof. Whether a different proof can avoid it is open in this audit. |

The first pass used the existing [Drop checker](../axiom-backend/Drop.lean). [The extended replay](code/DropProp.lean) includes proposition-valued instances and disables asynchronous checks. It creates fresh declarations in memory and checks that no new axiom is introduced. It verifies removal of **146 premises across 118 live theorems**, including 58 instances and the 13 negatives above. This count excludes the separate new proof for device_gain. [Original pass](data/drop.ndjson) · [All removals](data/removed.csv) · [New types and axiom lists](data/all-drops.ndjson). A used binder does not prove logical independence. Conjunctive hypotheses tested as a unit may admit partial weakening.

## Replay

Use this folder in its original location with the listed sibling projects and compiled v6 and Mathlib dependencies. Run the following from this directory.

```sh
bash code/run.sh
```

The extraction uses the snapshot's live-name and candidate lists. The report asserts that candidate indices, catalogue counts, module coverage and checked axiom lists still agree. The run writes temporary compiled objects outside the project. A different revision may require regenerating those lists. The local reader is self-contained. Links to source files outside this folder and full replay require the original checkout layout. The optional [browser smoke test](code/test-reader.cjs) accepts PW_PATH and CHROMIUM environment variables. [Reader checks](data/reader.log).
