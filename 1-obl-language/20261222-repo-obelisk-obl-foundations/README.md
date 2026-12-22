# Obelisk · The .obl language

**[Read the unified edition](obl-unified/output/pdf/Obelisk-Unified.pdf)** · **[Interaction](port-contact-29580/output/pdf/Obelisk-Interaction.pdf)** · **[Force](obl-forced-29580/output/pdf/Obelisk-Force.pdf)** · **[Is direction already there?](obl-direction-29580/output/pdf/Obelisk-Direction.pdf)**

[Main session and both forks](conversation/README.md) · [Development history](EDITIONS.md) · [Source and verification guide](ARCHIVE.md)

This private archive joins the 20 December 2026 research session, the implementation fork and the archive fork. The unified edition carries the argument through the language and its implementation. The interaction, force and direction studies extend it. On a phone, open a PDF and use the file’s download button if the GitHub preview hides internal links. For searchable prose, start with the [foundations](obl-complete-edition/Foundations.md) and [unified text](obl-unified/Read.md).

## What determines what?

### 1 · A distinction needs a frame

Take two items with positive comparison. In the symmetric, silent-diagonal setting, probe the two rows on that ordered pair. The rows give **IS** and **ISN’T**. Comparing the rows or comparing a row with itself yields the other two profiles.

| F5 expression | First probe | Second probe | Name in this frame |
|---|---:|---:|---|
| A | 0 | 1 | IS |
| B | 1 | 0 | ISN’T |
| [A,B] | 1 | 1 | IS BOTH |
| [A,A] | 0 | 0 | IS NEITHER |

The probe positions matter. For example, **IS BOTH** is positive at both positions. If these two positions are the compatible cases and the question asks for that profile’s value, every answer is 1. The F16 result is **forced true**. The same question about **IS** has two possible answers and is undetermined. This is why reading the four names as the four force outcomes would change the meaning.

[Author’s F5](sources/spec/F5/text.md) · [F16 and its proposed translation](sources/spec/F16/text.md) · [Four.obl](obl-unified/Four.obl) · [Correction in the implementation fork](conversation/implementation.md#turn-1288)

### 2 · A retained record constrains an answer

Fix a question. Collect every case that agrees with what was retained. No compatible case makes the record infeasible. Only 0 forces false, only 1 forces true, and both outcomes leave it undetermined. A checker that exhausts its resources can report unknown. This is a separate fact about the checker.

For a concrete example, learn that two hidden bits disagree. The possibilities are 01 and 10, so the answer to “are both 1?” is forced false. Learn only that they agree and the same question separates 00 from 11. That pair witnesses exactly why the answer cannot be recovered. Apply the same test to a future answer, a permitted operation or an entire response to a sequence of requests. Each target can require a different record.

[F15](sources/spec/F15/text.md) · [Recovery theorem](sources/obelisk-v7/core/Obelisk/Recovery.lean) · [Memory under future crossings](obl-settlement-20261220/contacts/Theorem.md) · [Promise about the next encounter](GrandRead/Duties.md)

### 3 · One launch, two owners, one shared port

The [author’s correction](conversation/main.md#turn-7158) settles the unit of participation for this design. One launch is one sovereign expression. A human and a model may participate in one launch. Two independently continuing expressions retain separate histories. Sharing an answer does not merge those histories.

AB and BC meet at B. In the two-port model, sharing exactly one port is symmetric. An ordered wire supplies an orientation. A probe asks what the chosen record can distinguish. The [interaction answer](conversation/main.md#turn-7204) works through boundaries, local algebras, fusion, wiring and the Markov condition. To test that condition, compare histories with the same retained state under the same admitted next input. A different visible reply or different retained successor defeats the proposed state description.

[Port graph](sources/obelisk-v7/core/Obelisk/Readings/Games/PortGraph.lean) · [Junction proof](port-contact-29580/Junction.lean) · [Sovereign runtime](house-29203/network/sovereign/Runtime.md) · [A1 and A2 derivation](obl-a1-a2-derivation/Findings.md)

### 4 · Determinism depends on the input being held fixed

[F19](sources/spec/F19/text.md) writes the crossing in factor order. A specified ordered call can determine its result. Whether the state before that call determines its sender is a separate recovery question. The [first witness](obl-forced-29580/Both.obl) keeps the same comparison graph while reversing the active order. The [follow-up](obl-direction-29580/Requests.obl) uses two owners and the same saved files for eight single-transfer requests.

| Question key | AB’s answer | BC’s answer | Admissible sender in this example | Whose answer would be new? |
|---|---|---|---|---|
| 00 | 1 | free | AB | AB |
| 01 | free | 0 | BC | BC |
| 10 | 1 | 1 | Either | Neither |
| 11 | 0 | 1 | Neither | Neither |

For an occupied binary question, the sender can supply a new answer exactly when it has a forced value and the receiver still allows both values. At key 10 even the key and message value together fail to identify the sender. At key 11 each proposed message conflicts with the recipient’s record. Removing the key lets the same pair teach in opposite directions on different questions.

This locates the limit of the determinism claim. A prior state can specify every conditional reply while admitting successful calls with different senders. A rule that selects the call, an already ordered call, or evidence leaving one direction possible can resolve that ambiguity. The example supplies no pair of different results for identical complete calls. The proof and the finite tests have distinct scopes.

[Saved-state experiment](obl-direction-29580/live.py) · [Eight requests](obl-direction-29580/run.json) · [Local force cases](obl-direction-29580/Local.obl) · [Order](obl-direction-29580/Order.obl) · [Lean statements](obl-direction-29580/Probe.lean) · [Axiom report](obl-direction-29580/proof.log)

The [last main-session answer](conversation/main.md#message-8233) withdraws the earlier general suggestion that a direction bit must be supplied independently. Existing asymmetry can already settle the direction. The full set of admissible transfers is determined in the tested model. Choosing a single next transfer from several admissible ones calls for a further distinction only if that single choice is the required output.

The [minimum-record proof](obl-direction-29580/Probe.lean#L182) makes this operational. For four binary questions, deciding whether an owner can give a **new** answer to any occupied partner requires the forced/free pattern, giving 16 classes and four bits. Deciding ordinary **admission** requires distinguishing free, forced 0 and forced 1 at each question, giving 81 classes and seven fixed-width bits when packed. The [calculation](obl-direction-29580/calc.log) also records eight tests for the separate value probes. These are one-step requirements. Preserving a full history or all later behavior is a different demand.

### 5 · From a formulation to a result that can be revisited

Start with [D7](sources/spec/D7/text.md) for the small query grammar. The [32-word reference dictionary](fundamental-9d56c052/DICTIONARY.md) and [Rust implementation](fundamental-9d56c052/rust/src/) belong to a particular implementation. [Lean](fundamental-9d56c052/lean/) states and checks mathematical obligations. Terms used for navigation and mathematical explanation here are adjacent prose. The programs show the actual executable spelling.

Preserve the occurrence, its exact source version, the proposed reading, ordered operands, program, check and scope of the result. A different reading of the same words can change what the proof establishes. Follow one concrete example through [Adder.obl](obl-complete-edition/Adder.obl), its [result](obl-complete-edition/Adder.json), [Lean proof](obl-complete-edition/Adder.lean) and [dependency record](obl-complete-edition/adder-graph.json). Then inspect [the implementation decisions](obl-implementation-edition/Decisions.md) and [the 99 historical translations](obl-settlement-20261220/authority/Residuals.md). Eight advanced within their recorded scope. Ninety-one still require review.

The [combined graph](obl-unified/graph_stats.json) has **68,658 objects and 147,244 ordered uses**. Change a retained read and follow only dependencies marked for review. Run `python3 -B verify_archive.py unified.read.flipmask` to see the three immediate operands and the review set without access to the original computer.

[Continue through the editions](EDITIONS.md) · [Read the source conversation](conversation/README.md) · [Verify the archive](ARCHIVE.md)
