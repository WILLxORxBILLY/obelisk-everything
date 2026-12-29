# Sources and verification

[Result](README.md) · [Earlier future study](../futures/INDEX.md) · [Parent index](../INDEX.md)

## Replay the entire study

Use a full clone with the pinned source commits available, Lean 4.36.0 on PATH, Lean 4.15.0 for the framework files and the [archived language build](../FIRST-SESSION.md).

~~~sh
python3 -IB replay_all.py /path/to/obelisk-lang /path/to/4.15/bin/lean
~~~

[The runner](replay_all.py) and [combined log](logs/replay.txt) cover the complete study. The runner starts with a clean dictionary build, checks all three Lean logs and four enumerations, and replays all six native programs using the fresh build. Each native runner checks the JSON receipt, the Lean export and the companion proofs. The 134 original judgments must pass. Each of the 134 individual reversals must fail at the changed index. The raw certification limitation below applies throughout.

## Original statements and scope

* [F13](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md) distinguishes a derivation from its meaning, preserves textual order and explicitly leaves operational disclosure open. [F14](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md) makes equivalence depend on the required observations. [F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) and [v6 recovery](../../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean#L6) test constancy on fibres.
* [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) and [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) concern profile transformations. In particular F19 explicitly qualifies mechanical equality by “as transformations”. [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) through [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) use the supplied view of a trace, initially with all finite continuations. Right congruence transports an existing equality. It cannot establish the antecedent for two different histories.
* The [recorded discussion](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L776) distinguishes a silent crossing from refusal. Its [three factorizations](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L3425) preserve a transformation. [D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md) and [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) leave execution and selection separate. [Crossings, continuity and admission](../../../obl-20261223/drive/CROSSINGS-CONTINUITY-AND-ADMISSION.md#L8) studies ordered slot passages and explicit coherence. None of our comparisons picks a history for an autonomous system.
* The historical [First Mark proof](../../../3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md#L11) assumes equality at every port under F19. Its [Lean source](../../../3-studies/exchange-and-witnesses/port-holonomy-3e80/Port.lean#L96) makes that hypothesis visible. Its permission example already gives the two-versus-one firing split in ten bits. The [Clock Correction Theorem](../../../3-studies/exchange-and-witnesses/clock-standing-3e80/Proof.md#L63) already obtains the dual space of parity corrections by an eight-step identity and conjugation in a restricted menu. This study derives the exact difference for every suffix in the dictionary model, a shortest uniform length of four in the full menu even for degenerate forms, and the fixed-start criterion for any view of this bit. No historical priority beyond the comparisons made here is claimed.
* Source base `e2caa82851b9fc2144d9d158049e333a03b44015`. All eight remote Claude tips matched the [prior snapshot](../futures/BRANCHES.tsv) on entry. Three advanced before the [second scan](BRANCHES.tsv), incorporated [below](live/README.md). The [parallel progress study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/35422478/new/open-exploration-20261228/progress/README.md) concerns recoverability for every admitted reply on a bank. It uses a different action from deterministic F18.

## Clean replay

[verify.py](verify.py) uses Lean 4.36.0 and Python 3.12. From this directory run

~~~sh
python3 -IB -u verify.py DictionaryFrame Views
python3 -IB native/crossed.py /workspace/scratch/leancheck/objs \
  /workspace/scratch/obltest/w/fundamental/rust/target/debug/obelisk-lang
~~~

Omit module names for all local proofs. The driver requires the base commit and [a633699](../FIRST-SESSION.md) in Git. It retrieves the 20 original dictionary sources from the base, checks them against the first session manifest, builds them with a fresh search path, builds [Future](../futures/Future.lean) at the base, then compiles each requested proof from source. It rejects placeholders in local proofs and compares axiom reports byte for byte. All local reports contain only standard Lean axioms or none. Source digests, exit status and version are in the logs.

| Proof | Scope | Reports |
|---|---|---|
| [Encounter](Encounter.lean) | Reversibility, exact suffix discrepancy and braid | [11](logs/Encounter.log) |
| [DictionaryFrame](DictionaryFrame.lean) | Original `pairD` and `turnProfile` for every symmetric zero-diagonal matrix | [12](logs/DictionaryFrame.log) |
| [Loops](Loops.lean) | Shortest identities and all comparison rows | [9](logs/Loops.log) |
| [Views](Views.lean) | Exact criterion for a fixed starting profile and future classes | [4](logs/Views.log) |

[Lean build](logs/encounter.txt) · [native scope](native/CROSSED.md) · [program](native/Crossed.obl) · [receipt](native/Crossed.json) · [certificate](native/Crossed.cert.lean) · [85 reports](native/Crossed.lean.log) · [dictionary census](native/CrossedRows.lean) · [3 reports](native/CrossedRows.lean.log) · [runner](native/crossed.py) · [log](native/crossed.log)

The native replay uses the [previously audited stand-in](../FIRST-SESSION.md). All 37 judgments pass and all 37 individually reversed judgments fail at their intended index. Raw `certify` exits 2 because StandardComplexity is unavailable. Exactly that unused import is removed in the checked export. A native finite example and a verified certificate do not prove correctness of the compiler.

## Retained worlds in the original framework

[Argument and scope](state/README.md) · [six-site classification](state/CENSUS.md) · [enumeration](state/census.py) · [output](state/census.txt)

Run `python3 -IB state/verify.py` with **Lean 4.15.0** on PATH. The [driver](state/verify.py) retrieves Bit, Start and State intact from `9e2ebc5e9f491490d55e74263c7b9d357b3c11b7`. This is the source's original release. Start uses an older `List.mem_cons_self` signature and does not compile unchanged on 4.36. The [clean log](state/build.txt) includes all eight source digests, statuses and dependency reports. No changes to the historical modules. The [retention theorem](state/Retained.lean) has [8 reports](state/Retained.log), [persistence](state/Persistence.lean) has [5](state/Persistence.log), and [one-step sufficiency](state/Active.lean) has [2](state/Active.log). Run `python3 -IB state/census.py` separately.

With Lean 4.36.0 restore the native command above substituting `native/worlds.py`. [Scope](native/WORLDS.md) · [program](native/Worlds.obl) · [receipt](native/Worlds.json) · [certificate](native/Worlds.cert.lean) · [33 reports](native/Worlds.lean.log) · [edge counts](native/WorldRows.lean) · [3 reports](native/WorldRows.lean.log) · [runner](native/worlds.py) · [log](native/worlds.log). All 17 pass and all 17 reversals fail. The same raw export limitation applies.

## Signed products and the four-positive restriction

[Argument and source comparison](WORDS.md) · [GroupCross](GroupCross.lean) and [12 reports](logs/GroupCross.log) · [SignedFutures](SignedFutures.lean) and [7 reports](logs/SignedFutures.log) · [Squares](SQUARES.md) and [proof](Squares.lean) with [12 reports](logs/Squares.log) · [clean build](logs/signed.txt) · [independent elimination](squares.py) and [output](logs/squares.txt). Run `python3 -IB verify.py SignedFutures Squares` and `python3 -IB squares.py`.

[Native scope](native/WORDCROSS.md) · [program](native/WordCross.obl) · [receipt](native/WordCross.json) · [certificate](native/WordCross.cert.lean) and [95 reports](native/WordCross.lean.log) · [GroupCross rebuild](native/WordCrossGroup.lean.log) · [bridge](native/WordCrossRows.lean) and [5 reports](native/WordCrossRows.lean.log) · [runner](native/wordcross.py) and [log](native/wordcross.log). Use the command above with `native/wordcross.py`. All 19 judgments pass and 19 individual reversals fail. The same raw export limitation applies. The rotation identity is checked separately with integer matrices.

## Including a silent initial comparison

[Exact test and scope](state/SILENT.md) · [proof](state/Silent.lean) and [6 reports](state/Silent.log) in the same [4.15 build](state/build.txt) · [all 3,375 triples](state/all_triples.py) and [output](state/all_triples.txt). Run `python3 -B state/all_triples.py`. This case includes the preparation of a carried actor even when the subsequent comparison is silent. The existing [native witness](native/WORLDS.md) concerns positive inputs.

## Classification on the transposition alphabet

[Argument and scope](NET.md) · [clean build](logs/net.txt). Run `python3 -IB verify.py Probes Support`. The earlier [Six.transposition](../six/Incidence.lean#L56) identifies the actor alphabet. The general theorem uses arbitrary sites and all unordered swaps.

| Proof | Result | Reports |
|---|---|---|
| [Net](Net.lean) | Common square and the two complete invariants | [10](logs/Net.log) |
| [TraceNet](TraceNet.lean) | Exact statement for arbitrary F21 views | [5](logs/TraceNet.log) |
| [Endpoint](Endpoint.lean) | Silent tests only at the start | [6](logs/Endpoint.log) |
| [Return](Return.lean) | Derive survival from initial squares | [8](logs/Return.log) |
| [Probes](Probes.lean) | Star reduction and one double | [6](logs/Probes.log) |
| [Support](Support.lean) | A crossing-invariant bit that loses distinctions | [6](logs/Support.log) |

[Native scope](native/NET.md) · [program](native/Net.obl) · [receipt](native/Net.json) · [certificate](native/Net.cert.lean) with [17 reports](native/Net.lean.log) · rebuilt [Future](native/NetFuture.lean.log) and [Net](native/NetTheorem.lean.log) · [bridge](native/NetRows.lean) and [3 reports](native/NetRows.lean.log) · [runner](native/net.py) and [log](native/net.log). Use the command above with `native/net.py`. All 14 judgments pass and all 14 reversals fail. The same raw export limitation applies.

## Minimum return families on the six sites

[Criterion and sharp bounds](RETURNS-LOWER.md) · [search](returns.py) · [log and explicit equalities](logs/returns.txt). The general family classification and lower bounds are proved by hand. Run `python3 -IB returns.py`. [Cover](Cover.lean) with [6 reports](logs/Cover.log) derives injectivity for letters occurring in an identity-permutation return that preserves the starting row. [Two](Two.lean) with [5 reports](logs/Two.log) propagates the result on these sites and proves the cancellation test. [Certificates](Certificates.lean) with [2 reports](logs/Certificates.log) proves the equivalence for each pair by checking ten word identities. Included in the [clean build](logs/all.txt) with `python3 -IB verify.py`.

[Native scope](native/TWORETURNS.md) · [program](native/TwoReturns.obl) · [receipt](native/TwoReturns.json) · [certificate](native/TwoReturns.cert.lean) with [118 reports](native/TwoReturns.lean.log) · [runner](native/tworeturns.py) and [log](native/tworeturns.log). Use the command above with `native/tworeturns.py`. All 37 judgments pass and all 37 reversals fail. The same raw export limitation applies.

## Bare pair, charged signs and the updated source branches

[Branch comparison](BRANCHES.tsv) · [source distinctions](live/README.md) · [bare-start proof](state/Bare.lean) and [3 reports](state/Bare.log) included in [the retained build](state/build.txt). The [integration replay](live/verify.py) builds unmodified OneOpposite, Order and Next at the new revisions. See the [combined receipt](live/build.txt), [charged result](live/Charged.lean) with [10 reports](live/Charged.log), [price obstruction](live/Price.lean) with [5 reports](live/Price.log) and [return tests in the exact machine](live/NextReturns.lean) with [3 reports](live/NextReturns.log).

The verification uses pinned Git objects as sources even where the underlying branch is newer than the consolidated base. Fetch the referenced branches in a full clone before replaying. From this directory run

~~~sh
PATH=/path/to/lean-4.15.0/bin:$PATH python3 -IB state/verify.py
LEAN415=/path/to/lean-4.15.0/bin/lean python3 -IB live/verify.py
~~~

The second command takes `lean` 4.36.0 from PATH. The three clean builds contain 121, 24 and 18 local axiom reports respectively, excluding upstream and repeated dependencies in the integration replay.

## The charged path

[Signed realization](native/PATH.md) · [program](native/Path.obl) · [receipt](native/Path.json) · [certificate](native/Path.cert.lean) and [20 reports](native/Path.lean.log) · [GroupCross rebuild](native/PathGroup.lean.log) · [bridge](native/PathRows.lean) and [3 reports](native/PathRows.lean.log) · [runner](native/path.py) and [log](native/path.log). The ten native judgments and ten reversals verify the same one-edge discrepancy with charged words throughout. The raw export limitation applies.
