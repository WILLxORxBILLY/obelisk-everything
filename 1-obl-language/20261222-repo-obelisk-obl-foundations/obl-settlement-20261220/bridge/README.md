# The source-to-proof join

The first [snapshot audit](../../obl-blueprint-20261220/audit.json) found zero exact program-source intersections between 224 registered programs and the existing 571 formal run rows. The present files give that exact 224-program edition a separate set of checkable witnesses. They leave the old database, receipts and statuses intact.

## Admission contract for this edition

1. [bind.py](bind.py) checks every full .obl file against its registered SHA-256, treats it as data and maps the finite fragment to ordered bit planes. The namespace S followed by all 64 digest digits plus j and the zero-based command ordinal identifies a check. The index binds path, byte digest, source line, mode, ordered inputs, scope, translation, witness and generated declaration. A source revision invalidates this join until correspondence is checked again.
2. [Kernel.lean](Kernel.lean) proves that its split-by-record procedure exactly tests equality of outputs for all pairs agreeing on record planes inside the mask. It also proves the fibre and support semantics and pointwise identities for XOR and AND. Row i occupies bit i in each plane. For multivalued records use enough planes to reconstruct the integer. Literal packing, term binding, alignment and profile calculations are host obligations.
3. [check.py](check.py) checks the shared module and all 23 banks with Lean 4.36.0. The individual declarations use `decide +kernel` and depend only on `propext` in the recorded environment. Some general lemmas use `Classical.choice` and `Quot.sound`. No blanket constructive claim. [Actual dependencies](checked.json) and [check log](check.log).
4. [verify.mjs](verify.mjs) separately reads the finite sources and matches the order, bit-plane definitions, operands, modes and goals to the generated modules. The two scripts use different parsing strategies. [Second receipt](second-check.json) covers 7,670 planes and rejects a changed polarity, argument, budget, identity and source byte. [Kernel negative controls](negative.json) give the unchanged zero-budget refutation, then actual Lean rejection when either polarity or budget is altered. The two readers still share a human specification. This is translation validation for one closed corpus, without a general parser theorem, historical execution or proof of the motivating prose.

| Operation | Checked commands | Exact scope |
|---|---:|---|
| covers | 2,380 | Equality on record fibres inside the declared domain. A decoder or colliding rows accompany the check. |
| force | 1,542 | Support at an indicated record. Codes 0,1,2,3 mean empty, only zero, only one, both. Empty is infeasible. Eight other status assignments make no requested prove/refute claim and are excluded. |
| build | 8 | Only ordered rows 00,01,10,11, free affine bank with unit, budgets zero or one shared product. A Boolean output is affine iff corner parity vanishes. XOR with xy toggles that parity, so one product suffices for every remaining output jointly. |
| derive | 3 | Total finite unital inputs. Fibre agreement is equivalent to construction by disjoint minterms. Here Lean checks the fibre predicate. The general minterm justification appears in the settlement. |
| reuse | 3 | For each named right-composition request the host supplies a refusal tag or tagged successor class. Lean checks factorization of this tuple. Correct formation of the tags is checked by the two readers. |

For example [Bank00](Bank00.lean#L2065) contains a refutation at budget zero. Changing its budget to one leaves the inputs alone and changes the truth of the requested refutation. This is why the graph binds a theorem to all command parameters. A correct theorem with the wrong budget is inadmissible for that question.

## Query the dependency graph

[graph.sqlite](../graph.sqlite) is a **private rebuildable projection**. [graph.py](../graph.py) joins all 407 registry rows back to exact decoded capture spans and retains their historical status and typed candidate associations. It stores 394 source occurrences identified by version and Unicode slice. The [99 residual decisions](../authority/residuals.tsv) attach to the corresponding interpretations. It records all source programs, ordered commands, translations, checked declarations and an independent parse check. For the second-pass experiment, it adds the 96 tasks and 57 chains with their own input, generator, source digest, evaluation and kernel references. Short IDs are scoped by the manifest. Source names are lexically indexed and repeat operands retain position. This is a conservative dependency projection. Proof-term dependencies inside Lean are represented by their checked units and axiom sets. Scope dependencies cover implicit case and pairing data.

The SQLite queries below run from the study root using `sqlite3 -readonly graph.sqlite`. The first walks to inputs, the second walks to consumers. A changed object requests reassessment. The exact old claim about the old revision is untouched. Analogy edges never propagate invalidation.

```sql
WITH RECURSIVE need(id) AS (
 VALUES('p0#0K') UNION
 SELECT a.target FROM need n JOIN arcs a ON a.application=n.id
 WHERE a.propagates=1
)
SELECT kind,count(*) FROM need JOIN object USING(id) GROUP BY kind;

WITH RECURSIVE affected(id) AS (
 VALUES('t63O') UNION
 SELECT a.application FROM affected n JOIN arcs a ON a.target=n.id
 WHERE a.propagates=1
)
SELECT id,kind FROM affected JOIN object USING(id);
```

[Recorded tests](../graph.json) distinguish changing a historical source, a single judgment, the kernel, a quote and a new policy. The analogue of a changed program stays outside the impact set. A deployed graph must also preserve every proof attempt, explicit evidence alternative, approval, fork and authorization event. The present edition is a projection over static inputs, not a transactional live service.

