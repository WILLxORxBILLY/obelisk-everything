# Source, meaning, dependency and custody

[Database](graph.sqlite) · [Counts and propagation tests](graph.json) · [Rebuild](joined/graph.py) · [Older bridge](../obl-settlement-20261220/bridge/README.md)

## Implemented projection

The new file is an edition-local private projection. It extends the previous 24,747 objects and 67,276 slots to **54,310 objects and 105,574 slots**. It keeps that edition’s 394 unique captured spans, 407 interpretations, 224 programs, 3,936 ordered questions with evidence, 99 reviews, and the earlier policy experiments. New records include 150 threads, 169 hashed prefixes, 24,075 message positions, 13 inherited prefixes in the 62-study roster, 184 source locators from Claude, Grok, Cursor and the October record, 62 study models, 766 translated questions, three more sets of executable handoff tests, owner revisions and the revised work orders. This is a worked instance of the architecture. The full filesystem inventory is a set of external indexes, not millions of implicit graph edges.

A node has an edition-local address, a kind and typed-by-convention JSON facts. An application owns a sequence of slots. Each slot has a role, position, target and a flag telling reverse dependency traversal whether to follow it. A relationship can itself be an object. This models an operation with repeated inputs and multiple roles without compressing it into an unordered pair. A slot points from consumer to prerequisite. Look in the opposite direction to find what would need review.

| Address | How to follow it |
|---|---|
| `msg.<thread>.<segment>.<line>` | Public message position. The parent range stores the path and prefix digest. Some older positions have only metadata in the prior reader. |
| `roster59` and `bank59` | Thread assignment and its finite ownership example. The association states motivation. Proving the example never proves that the entire session has that model. |
| `bank59#1` → `bank59#1.map` → `bank59#1.lean` | Source command, ordered references, extracted proposition, counterpair and checked declaration. Lookup polarity is part of the judgment. |
| `bank59.menu` → `bank59.store` → `bank59.contract` | Inputs to the release problem, generated storage computation and evidence join. Read `proof/storage.json` for all colors and label vectors. |
| `s…` → `c117` → `review117` → `work117` | Historical span, source interpretation, old obligation and current conditional construction. Old rows remain immutable. |
| `event4`, `right6`, `event6`, `event7`, `event9`, `restore` | A’s observation, licensed transfer to B, relay to C, repeated observation at C and the new continuation. `event8` is independent at D. |

The arrow sequences above give the human reading order. Use the slot table to inspect the actual prerequisites. A claim may depend on a definition, proof rule, data split, specific normalization, authority act or toolchain environment. Source-version association, topical similarity, historical quotation and evidence of causal use are different relations. Use separate review policies for truth, licensing, execution and credit. The implemented propagation flag represents one conservative review policy. A new finding raises a review obligation. It does not flip a downstream proposition to false.

The [decision links](grounds.tsv) connect the 20 recommendations with the register, role-delimited source blocks, test results, prior studies and interpretation records. The [expanded view](grounds.json) shows direct grounds and their immediate prerequisites. The 29 register items retain their own headings and digests. The four transcript blocks are addressed by starting line, ending line and digest after joining lines with LF. Their assertions were not all made by the same speaker. F23–F24 are represented by a withdrawal record.

## Two queries on the delivered database

~~~sql
SELECT role, pos, target, propagates
FROM arcs WHERE application='bank59#1' ORDER BY pos;

WITH RECURSIVE impact(id) AS (
  VALUES('right6')
  UNION
  SELECT application FROM operand JOIN impact ON target=impact.id
  WHERE propagates=1
)
SELECT id,kind FROM impact JOIN object USING(id) ORDER BY id;
~~~

The second query reaches the two grants, four revisions, two continuation checks and seven recommendations for review, counting the starting grant among the two grants. D’s event 8 is absent. All three of A, C and D can refer to the same body without sharing authority. A change to `bank59` reaches its own release contract and leaves bank 58 alone. Changing `edition.release` reaches all 62 contracts. Revising `reading.pair` leaves the executable counterexample intact. A revised interpretation may change what the example is evidence for. Foreign keys and SQLite integrity passed.

## Production record contract

1. **Source.** Assign a capture ID independent of provider IDs. Store provider, immutable version, physical locator, role envelope, speaker attribution and evidence, parent branch, exact raw digest, span coordinate convention, permitted readers and capture time. Preserve multiple occurrences even when bytes repeat. A digest is a lookup and integrity aid, never proof of origin or permission.
2. **Meaning.** Use the historical Grok span rule of one ruled claim with one status and authority. Split independent subclaims. Record definition, assertion, conjecture, protocol or correction, quantifiers, carrier, units, reference frame, alignment and excluded cases. Keep alternative interpretations alive. An alias requires a scope and equivalence witness. Do not infer identity from matching text, names, embeddings or a shared result.
3. **Execution.** Pin formulation and E, language version, compiler release, normalized inputs, decision and acquisition boundaries, ordered syntax occurrences, graph sharing, actual events, choices declined, refusal reasons, emitted certificate, proof object and exact hypotheses. Preserve each test’s exposure history. Static derivation and historical execution need separate edges.
4. **Revision.** Create a successor with causal parents and an explicit replacement scope. Retraction preserves the old utterance. Branch merge records the reconciliation operator and unresolved alternatives. For a proof transported through an equality, record both the equality and which exact predicate is invariant. Projection rebuilds must resolve dependencies as of the requested cut.
5. **Custody.** Use owner-scoped private storage. Persist intent, expected head, grant, request ID and result together where possible. For a remote operation keep an outbox and a durable receipt. On ambiguous completion query the recipient or reconcile before retry. A local receipt cannot ensure an external side effect occurred once. A public index exposes only authorized projections. An authority audit can itself reveal relationships, so do not expose all object IDs or hashes by default.
6. **Survival.** Export the transitive dependency closure, including raw bytes where allowed, source map, toolchain and format versions, exact evidence, proof obligations, revocation rules, restore procedure and promised future probes. Test on an independent host. A missing dependency is a typed gap. When retention rights expire, preserve only permitted evidence and account for the lost capability.

The implementation uses an immutable companion database and file manifests for this study. Production enforcement of permissions, durable external storage, proofs of parser fidelity, independent migration and indefinitely available custody remain outstanding.
