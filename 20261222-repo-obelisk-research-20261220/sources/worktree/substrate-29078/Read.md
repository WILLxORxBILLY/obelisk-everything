# Obelisk · What the machine preserves

[32 definitions, types, results, costs and executed syntax](Words.md) · [20 complexity groups and scope](Complexity.md) · [Full local message reader](Reader.html) · [Earlier 15-thread map](../concord-29078/Threads.md) · [Earlier session chronology](../ground-29078/Map.txt)

## Which definition governs which inference?

The [ArkenOS register](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md) separates D1–D7 from F1–F22. D1 gives a query relative to an argument. D3 supplies probes, D4 requires preservation, D5 allows paid joint change, D6 removes proposed primitives and D7 states the grammar. F1 supplies the domain, F2–F8 construct comparison and profiles, F9–F11 extend computation. F12–F17 specify formulation, derivation, equality, preservation, force and derivability. F18–F22 concern the turn, ordered crossing, trace, future question and state. [Source order](../../../ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv).

The [Antigravity source](../../../.gemini/antigravity/brain/9d56c052-1524-4d4a-8978-4f14fe0b8b6e/.system_generated/logs/transcript_full.jsonl) at steps 378, 513 and 627 records the corrections about active ends, force logic and standard complexity. The later audits at steps 903, 1025 and 1033 concern the implementation. [Development chronology](../house-29203/continuation/concord/notes/agcore.md). The installed [Rust evaluator](../fundamental-9d56c052/rust/src/engine.rs) reports the v3-sovereign dictionary. [Lean locks its 32 unique names](../fundamental-9d56c052/lean/ForceDictionary.lean#L769). The rows of [Words.md](Words.md) are the executable's own claims with example locations. The rules below qualify how to read them.

The [Gemini source](</Users/will/Downloads/‎Google Gemini.md#L118>) requires a persistent private occurrence. The [subsequent Gemini account](../house-29203/gemini/Report.md#L10) reports a proposed removal of model as a session wrapper. The implementation retains model as a declaration. Nothing in its names or finite profiles authorizes reading or merging private contexts. On that same evidence branch is a pure formula on aligned answers. It gives no permission to call, suppress or roll back an effectful session. The separate [mission](../../../ArkenOS/qntm-oblsk/obelisk/project/MISSION.md) asks for reproducible outputs, traces and decisions across machines. This audit tests one installed build.

There are at least four different uses of state here. A line has distinct active ends. A trace class is defined by its future replies. An expression occurrence has an identity and may have private history. A dual-rail implementation has data rails and a spacer. No equivalence of these four follows from the shared noun. The existence heading in F1 supplies no 33rd word.

## Rules for a valid replacement

Fix the F12 data (X,S,T,A,C) and required F14 equality. For every case x and requested test t write q_t(x) for its typed answer. Two cases are equivalent if every q_t agrees. The tuple of answers W is sufficient by projection. Every sufficient R determines W because each component factors through R. This proves minimality up to relabeling of attained records. It does not prove that W is cheap to form.

For a deterministic partial step, first compare permission on equal R. When both are permitted compare the two successor records. This is reuse. Include refusal as an observable outcome where applicable. If the old record must also be determined by the successor under a given operation, test the converse on the admitted domain. For the total deterministic case use compile with the declared view and transformations. The [engine](../fundamental-9d56c052/rust/src/engine.rs#L1511) directs partial transforms to reuse. Totalizing with a sink is a deliberate change of model.

For a retained value r, take the set of answers q attained on that fibre. Empty, only zero, only one and both give the four force values. The [direct force RPC replay](Fibre.jsonl) checks all four with the same four input cases. Refuting that a bit is determined at r can mean free or empty. Use an explicit status. A missing computation has no force verdict. F5 charge names preserve positions on two probes. The answer set of either 01 or 10 is the same. The earlier [joint support proof](../concord-29078/Read.md) shows the consequence for multiple questions. Marginal force loses correlations. Support loses multiplicity, probability and phase.

An equality check for bit columns requires other(p,q) everywhere zero. covers(constant,other(p,q)) would also accept an everywhere-one difference. Run force on an attained constant fibre with the explicit answer zero. Check both directions of covers when comparing partitions. For example, raw panel equality and decoder equality differ in the hardware audit below.

## The new calculation · direct versus expanded encounter

The [single fusion study](../standing-cross-3e80/Report.md) supplies the starting example. Take a positive frame A,B, write C=A+B and x=uA+vB. A direct turn by C and the ordered turns B,A,B have the same final profile. Under B the coordinates become (u,v⊕u). Under A they become (v,v⊕u). Under B they become (v,u), also the result of C. The three positive-comparison bits are u, u⊕v, v. The direct bit is u⊕v. Thus the predicate that at least one step was positive is u OR v for the expanded route and u XOR v for the direct route. Their difference is uv. Compare x=C. Direct is silent while the expanded route has bits 1,0,1. Both agree on final profile and parity of positive steps.

Supply a bit r that chooses the expanded route at one and the direct route at zero. This bit is input data. It is not generated by comparison. For this calculation the mark records any positive comparison, not a timestamp, first actor identity or an arbitrary port effect.

    mark = other(other(u,v),change(r,change(u,v)))

[Fusion.obl](Fusion.obl) derives both paths and checks their endpoint and mark equations with explicit zero-error judgments. [Results](Fusion.json). The marker cannot be recovered from the endpoint alone. One extra bit ruv suffices to answer the present question. It does not recover r everywhere.

### What must survive when the same route is used again?

[Continuation.obl](Continuation.obl) embeds the eight cases as profiles on two alternating planes (A,B) and (R,S). Store x+rR and obtain r by comparing with S. Only the first plane is transformed. An external request first changes x by one allowed turn and then queries its coordinates and the route's prospective mark. The mark is a read, not a command to perform the route. The route remains fixed across requests. This is an explicit experimental interface.

For each input x, the two r values must stay separate exactly if some allowed finite word, including the empty word, takes x to C. If none does, every future mark is independent of r and the first plane evolves identically. If one does, the mark at C separates the routes. Distinct x are already distinguished by the present coordinate view. Therefore the minimal number of classes is four plus the size of the backward reachable set of C. With involutions this set is its orbit.

| View and requests | Inputs where r matters | Exact extra bit beyond u,v | Classes | Minimum shared products |
|---|---|---|---:|---:|
| Coordinates alone, A and B | none | none | 4 | 0 |
| Coordinates and mark, C | C | ruv | 5 | 2 |
| Coordinates and mark, A | B,C | rv | 6 | 1 |
| Coordinates and mark, A and B | A,B,C | r(u OR v) | 7 | 2 |
| Coordinates and route explicitly | all | r | 8 | 0 |

The fifth row is a control granting extra visibility. The first four are checked by [compile](Continuation.json). The [cost program](Cost.obl) tests both directions of covers for the displayed five-, six- and seven-class encodings. [Checks](Cost.json) · [comparison of class arrays and exhaustive pricing](price.py) · [output](price.log).

### Why the minimum holds even if one changes the encoding

Assume the free bank contains u,v,r and the constant one. Affine combinations are free. Count shared products, with unrestricted output width. Require the exact quotient, which forbids exposing additional distinctions. For any output bit f compare f(u,v,0) with f(u,v,1) by XOR. The set where at least one such difference is one must be exactly the set of inputs requiring r.

An affine bit has constant difference. With a single shared product of affine expressions, each output is affine plus zero or one copy of the same product. Its difference is a constant plus zero or one copy of the same affine function of u,v. A proper, nonempty union of such supports has size two. Indeed nonconstant supports are one common two-element set or its complement. Using both gives all four. This rules out one product for a singleton or a three-element set, and zero products for a two-element set. The displayed encodings attain all the bounds. The same proof works for any number of possible output bits.

A useful failed audit counted separately affordable columns as jointly affordable. For the seven-class record ru and rv each cost one. Together they distinguish all three nonzero cases by route. But they use different products. Exhaustively searching one common product gives at most six classes while preserving the required merge. [price.py](price.py) enforces that shared bank. These are costs of exact formation. If excess distinctions are permitted, retaining the entire three-bit input costs zero products. If the route is private, that encoder is inadmissible.

### How this composes with other threads

- [Single fusion](../standing-cross-3e80/Report.md) assumes full crossing compatibility and direct finiteness of port effects for its collapse result. Our route marker distinguishes the direct and expanded paths. It is excluded by identifying their full effects. This resolves the apparent conflict.
- [Frame covariance](../repair-lattice/primitive-lift/README.md) determines a positive update under its hypotheses. Selecting a partner remains a separate task. A frame transformation fixing an actor can move every positive partner. The route bit in this study supplies a choice, not a derivation of selection.
- [Inverse restriction](../../../ArkenOS/obelisk-v7-ship/palomar/.work/inverse-origin/README.md) shows a contact can lose permission to reverse. Here every specified request is a total involution. Substitute directed reachability for an orbit in the general mark test if permissions are route-independent and observable.
- [Recurrent transfer](../fourth-moment-all-n/recurrent-handoff/README.md) gives prepared repeated encounters. [Distributed orientation](../incidence-memory-01a2915b/) shows a joint decoder can require both ports. Neither claim licenses a decoder to inspect a sealed occurrence.
- The acquisition experiment at 01a285a9.1.21093 distinguishes the cost of collective dynamics from the cost of deciding which participant is responsible. Our mark distinguishes a different target from the endpoint. [Delay repair](../grounding-29199/README.md) prices a specified menu of observations. Its finite minimum is relative to that menu.
- For signed histories, numerical spectra, field geometry and physical readouts, the threshold bit is a target. Constructing the underlying amplitudes, order, distribution or measurement requires additional model data. For the research observatory, equal claims with different hypotheses are a collision whenever applicability matters. See [the other sessions individually](../concord-29078/Threads.md).

## What actually reaches the hardware descriptions

[Independent checker](wires.py) · [results](wire.log) · [OpenQASM](emitted/Fusion.qasm) · [Bristol](emitted/Fusion.bristol) · [dual rails](emitted/Fusion.prs) · [Stim](emitted/Fusion.stim).

For the compiled mark construction, the checker reads the generated text, supplies the three classical input bits to the input wires and compares all eight outputs to the formula and evaluator. It checks QASM basis gates with the two scratch inputs restored, Bristol logic and dual rails settled from spacer to data and back. Two Toffolis appear in the QASM block and two ANDs in Bristol. The Stim file marks this non-stabilizer block as omitted. It is not a fourth implementation of the predicate. We did not run a physical device or prove arbitrary timing or coherent equivalence.

For the earlier [joint program](../concord-29078/Proof.obl), the same check exercises three emitted blocks on four assignments. The width-two panel outputs (1⊕x,1⊕y), decoded by the indicator of 00. The width-one panel outputs 1⊕xy, decoded by inversion. See [decoder annotations](emitted/check.stim). A bare output wire is wrong for the requested product on all four cases if that inversion is forgotten. The earlier [negative budget issue](../concord-29078/Read.md) is independent. The compiler's negative encode payload had discarded width and budget.

## Scope of the standard definitions

[Complexity.md](Complexity.md) includes all 20 catalog groups. The [Lean definitions](../fundamental-9d56c052/lean/StandardComplexity.lean#L346) quantify a machine before all inputs for P and a verifier with polynomial witness bounds for NP. The [InFP predicate](../fundamental-9d56c052/lean/StandardComplexity.lean#L1278) combines a polynomial length bound with closure of P under precomposition. Ordinary FP requires one deterministic polynomial-time procedure computing the output. [CMU definition](https://www.cs.cmu.edu/~15455/pdf/160-counting.pdf#page=22). I have not established the converse from the local closure property. A downstream argument using local KarpReduces must account for this distinction. A finite decide replay checks the supplied tests. Similarly a finite sample cannot by itself establish the eventual quantifier of perp_inf.

## Coverage

[Totals](Totals.tsv) lists root, user-role records, commentary, final answers and whitespace-delimited words. [Source locations](ledger.tsv) give time, role, word count and message hash. [Cuts](final-cut.tsv) give segment, last full line, prefix hash and source path. [Obligation index](mapping.tsv) uses zero-based character offsets and rule indices in [reader.py](reader.py). The reader contains the original public message text and should remain local. Search is literal text or location. Select all roles to include steering and corrections.

The activity proxy is nonarchived interactive roots updated since December 19 UTC. At the two checks this selected the same fifteen roots with twenty files. The next older interactive thread dated December 18. I verified earlier prefixes and extended each file once. The final cut has 6,019 physical messages including 599 final answers. Text includes repeated material and injected user-role context. It excludes tool streams, private reasoning, image bytes, child jobs and linked sources unless quoted in a message. All 75,343 passages have source offsets. 36,226 matched a lexical rule. These matches suggest obligations for review and do not constitute semantic translation. The entire thread collection has not been formalized line by line.

## Certificate receipts

[Fusion Lean](Fusion.lean) · [Fusion receipt](Fusion.cert.json) · [Continuation Lean](Continuation.lean) · [Continuation receipt](Continuation.cert.json). Both completed successfully. The source and theorem-file hashes match. Cost.obl was evaluated with the separate finite bank enumeration, without an additional Lean certificate. The comparison of all possible recodings is the mathematical argument above. The compiler certificates concern the goals emitted for these finite programs.

