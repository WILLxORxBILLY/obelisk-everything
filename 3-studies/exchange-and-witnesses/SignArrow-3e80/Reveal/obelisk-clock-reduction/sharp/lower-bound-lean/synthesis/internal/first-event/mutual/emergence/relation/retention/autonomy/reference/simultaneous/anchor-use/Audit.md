# Proof and replay audit

[Report](Report.md) · [Combined Lean file](AnchorUse.lean) · [Axiom log](AnchorUse.log) · [Recheck output](recheck.log)

## Proof boundary

The exact constructor uses a rational port model of the guarded sentence. No classification of all models is assumed. Each record is specified explicitly. The only information test used for exact decoding is Obelisk.recovery_iff_constant_on_fibres, either directly or via a lemma using that equivalence. A positive result about one retained record does not quantify over the physical choice of all retained records.

The new [incremental source](Anchor.lean) adds 113 theorem or lemma declarations and 117 axiom reports, with four inspections of previous declarations. [AnchorUse.lean](AnchorUse.lean) joins the unchanged preceding study and these additions into a single source importing only the pre-existing project and Mathlib modules. Its total is 1,046 theorem or lemma declarations and 1,066 axiom reports. Log rows include repeated inspections. Each row is empty of axioms or lists a subset of propext, Classical.choice and Quot.sound. [Audit code](audit.py) checks these outputs and excludes proof placeholders, new axioms, unsafe declarations and native evaluation shortcuts from the sources.

The combined file was checked twice from source with Lean 4.36.0 using the local cache, one job and warnings as errors. Both runs used local output paths. The combined log equals the concatenation of the base log and the incremental log. No dependency build or write to a shared repository was required. The base is a local copy with SHA-256 baa2d6f126a46e42d31a023324df6a2cd5318eca594b1c4688210be4adf6010a. The parent study's two manifests produced 423 matching verification lines [before](before) and [after](after).

**Integrated SHA-256**  
9ca5e1728d2dea928d38dfd2a7b0c54a5404c3348fc5962adf5f504f28282f53

| Claim | Source |
|---|---|
| Exact criterion for the complete gate and the next record | [Axis](AnchorUse.lean#L10046) |
| Common gate from the earlier synchronized packets | [Shadow](AnchorUse.lean#L10197) |
| All rational probes and the exact local correction | [PulseBit](AnchorUse.lean#L10300) |
| Identification by two unordered orbit pairs | [Equalizer](AnchorUse.lean#L10395) |
| Finite constructor and application | [Build](AnchorUse.lean#L10527) |
| Order from joint inputs and the local collision | [Compass](AnchorUse.lean#L10638) |
| Exact twofold ambiguity of the pooled inputs | [Resolution](AnchorUse.lean#L10759) |
| Equivariant self-maps and point outputs | [OrbitLaw](AnchorUse.lean#L10872) |
| An involution that changes the visible record | [MotionTest](AnchorUse.lean#L10943) |
| Exact auxiliary alphabet on equivariant equality relations | [Alphabet](AnchorUse.lean#L10995) |
| Infinite collision, point selection and pair recovery | [Shared](AnchorUse.lean#L11058) |
| Unique common finite nonempty reference | [Unique](AnchorUse.lean#L11235) |
| Both call orders locally and one jointly | [Calls](AnchorUse.lean#L11330) |

## New finite calculations

[trial.py](trial.py) uses exact rational arithmetic. It checks 24 sample frames, a set of 48 mismatched worlds and 233 ports per world. That makes 11,184 comparisons of two live replies. The correction test also includes a family closed under the right reversal. Equality chains have 6, 16 and 34 rows. Every consecutive pair of rows agrees on alternating local inputs, so one common answer is forced throughout each chain. The finite tables use the same unordered root set for that common class.

For 28 fresh finite tables the native core receives binary probes encoding the within-fibre index of each target. The local recovery engine computes the alphabet requirement. The use of the index probes realizes the information-theoretic minimum on these tables. It makes no assertion that the probes can be selected by a physical controller. The replay compares both answers against direct enumeration, calls the core again with the expected digest and checks each byte of the input and output files. The standalone native core executable is pinned. Local recovery uses the Python API of the read-only local installation. The launcher checksum is recorded separately.

[Case counts](computation/table.json) · [Native receipt pins](computation/pins.json) · [Engine hashes](engines.sha256) · [Full results](results.txt) · [Interaction checks](visual.log)

The rational examples and native receipts check the finite instances only. The unrestricted quantifiers are proved by Lean. The graphical tests exercise changes of state and restoration at six widths using a DOM stub. They do not certify browser pixel layout.

## Reproduction

On the original host with its read-only dependencies available, run the following inside a fresh extraction.

```sh
shasum -a 256 -c SHA256SUMS
sh Recheck.sh
```

[Recheck.sh](Recheck.sh) runs the following single-file check after setting the paths in [cache.sh](cache.sh).

```sh
lean -j1 -DwarningAsError=true -o tmp/AnchorUse.olean AnchorUse.lean
```

Its local scratch directory receives all fresh outputs. The separate namespace files are readable pieces of the combined proof. They are assembled in order by [assemble.py](assemble.py). The diagrams show examples of the proved fibres. The adaptive word extension and interpretation of ordered requests as a device interface are explained separately in the report.
