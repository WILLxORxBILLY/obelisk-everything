# What was checked

[Argument](Concordance.md) · [Interactive reader](Reader.html) · [Dictionary](Words.md) · [Proof](Proof.md) · [Audit output](proof/audit)

## Source boundary

The local criterion for live work was an open Codex rollout file. At 05:52:03 CST on 20 December 2026, [the capture](proof/census.log) covered 58 such files, 15 root threads and 43 child files. Five earlier files with the same root identifiers were also included. All complete lines up to the recorded byte limits were streamed and hashed. The message extraction included 6,104 user and assistant messages, of which 5,959 belonged to root histories with 598 final answers. Source indices, lines and hashes are in [the local ledger](live/messages.tsv). The [refresh](proof/refresh) at 06:08:30 included another 15-answer thread and six subsequent answers on the original roots. The reader contains 619 entries across 16 roots. These counts refer to records and can include repeated material in continuations. This is a local snapshot. Closed and compressed archives outside these lineages and later activity are outside the count.

I used automated extraction and targeted reading of source passages, final answers, corrections, studies, and proofs. I did not manually read every line of every file. [The linked source register](live/files-read.json) records 2,285 source reads and hashes. The reader gives an executable example per thread and a chronological index. The [lineage table](Concordance.md#the-whole-lineage-of-the-present-session) separates historical claims from their current executable projections. No claim of a lossless translation of all prior prose into a formally checked program is intended. The local records contain private paths and excerpts.

## Computation and proof

* The [dictionary](dictionary.json) matched a fresh invocation of the local obelisk-lang dict command, schema v3-sovereign. [Core.obl](Core.obl) exercises all 32 entries. All 31 requested judgments [succeeded](Core.json), including negative tests. For example, hit = change(x,y) is forced false on x = 0, free on x = 1, infeasible on x = 2, and forced true when hit itself reads 1. These are four judgments about fibres of declared readings.
* Of the 217 distinct .obl paths directly linked in the initial root-answer set, 216 ran successfully. [The first audit](live/checked.json) and [the additional audit](live/recent.json) together include 389 distinct paths, including 22 programs here. They record 11,162 prove and 1,770 refute judgments. Aggregated counts include related or duplicated sources. [Retry](proof/retry) recovered the Update timeout. [Lines.obl](../gamma-compose-01a2913b/Lines.obl) was refused because compile requires total enabled maps. [Refusals.obl](Refusals.obl) tests partial availability with reuse. The original files are unchanged.
* The five certificates [Pair](Pair.cert.json), [Incidence](Incidence.cert.json), [LocalCut](LocalCut.cert.json), [Autonomous](Autonomous.cert.json) and [Study](Study.cert.json) cover 100 requested judgments and report 398 checked theorems including generated auxiliaries. The audit compares source and certificate digests, verdicts, and axiom reports. Study combines eight calculations and checks their named readings against the individual runs. These counts do not certify the whole interpreter. Core and Endpoint are evaluator runs. [Readout.lean](Readout.lean) separately proves the endpoint criterion on every allowed choice of images and the heterogeneous partner law. See [axioms](proof/readout.log).
* [Probe.lean](Probe.lean) checks the actual shared incidence, reciprocal example, failures and recovery facts against the frozen library. [Log](proof/lean.log). [Machine.lean](Machine.lean) proves the uniform decision bound for the binary cut language using the project DTM definition. [Log](proof/machine.log). The machine counts computational steps. Its clock supplies no primitive time to an encounter. A machine on examples alone would give a weaker result.
* [The native run](nativecheck.py) and other study generators produced seven pinned requests under native/. [Replay](proof/replays) covers another 499 previously pinned requests. The original algorithm runs on the specified finite readings. The formula derivation and general proofs are separate. [Endpoint circuit](emit/endpoint.bristol) contains two Boolean decoders. The audit evaluated every input combination of both. [PRS output](emit/endpoint.prs) is emitted code. No physical circuit was run.
* [The independent reader test](reader-test.cjs) recomputes the two placements for all 576 ordered pairs. The 72 positive single placements include 40 with neither law good. Four ordered pairs pass both placements, since two charts qualify independently on each side. The [3D view](index.html) uses axes to show declared readings and cases. Its drawing coordinates supply no distance to the algebra.

## Two compiler issues

The [rejected certificate diagnostic](proof/encoder-diagnostic.txt) exposed an attempted one-gate impossibility statement for a zero-budget width-one encode refutation. A one-gate realization exists. The combined proof uses an independent zero-budget build obstruction, an affine cancellation witness and the nonconstant target argument. It does not rely on the rejected certificate.

In the [engine](../fundamental-9d56c052/rust/src/engine.rs#L2731), a positive build-budget refutation can be passed to BuildRefutedOne. A one-product obstruction alone cannot exclude two. The [Cubic calculation](Cubic.obl) handles that gap for the four-input update. With Boolean variables u,v,s,b, its targets are u OR sb and v OR (b XOR sb). In algebraic normal form the independent cubic terms are usb and vsb. Each coefficient is the XOR over its three-dimensional face with the other variable zero. A first product of affine forms has degree at most two. A second product adds at most one direction modulo degree at most two, even when the first is reused. Two independent directions require at least three products. Computing p = sb, up, and v(b XOR p) attains three. This lower bound is a written proof with checked face values.

## Local verification

Run from this directory with the existing local toolchain. The following checks run the study sources and compare the stored evidence. The proof commands recheck against existing Lean libraries and can take longer. No library rebuild is required.

```sh
export PYTHONDONTWRITEBYTECODE=1
python3 audit.py
node reader-test.cjs
node test.cjs
bash lean.sh
bash readout.sh
bash machine.sh
bash certify.sh Pair Incidence LocalCut Autonomous Study
```

[Source inventory](live/sources.json) · [Initial exceptions](live/exceptions.json) · [Interpreter and complexity groups](Complexity.md) · [Scope of the 54 paired searches](canon.sh)
