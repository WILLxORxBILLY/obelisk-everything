# Can an expression keep its identity while a positive distinction stays unresolved?

**Yes. It can even be uniquely identifiable while its partner is ambiguous. In the comparison interface below, this ambiguity has a sharp limit. At most two partner profiles can fit. If there are two, they compare positively, and a common expression can exchange them. Every common update preserving the state either fixes both or exchanges both.**

[Native example](OwnIdentity.obl) · [Lean instance](LinksSelf.lean) · [General bound](Limit.lean) · [Exchange proof](Exchange.lean) · [Checks](#verification)

## One example, one interface

In the two-port model set B(a,b) = 1. The diagonal is zero and B is symmetric. Write + for the profile operation `other`. The profile p = a+b is active. Treat p as having its fixed turn Tₚ available on any supplied profile. The ordered slots have the roles of self and partner. The initial alternatives are all six ordered positive pairs. The inputs a and b used to prepare the example are unavailable as individually named probes in the local test. A separate audit explicitly gives access to a.

```text
p = other(a,b)
case live = [a,b]
case moved = [turn(p,a),turn(p,b)]
read h = compare(p,live)
prove compile(live,h,[turn(p)],1)
```

The complete [program](OwnIdentity.obl) gives the following values. Each row groups two possible origins.

| Ordered inputs | B(p,first) | B(p,second) | Native braid class |
|---|---:|---:|---:|
| (p,a), (p,b) | 0 | 1 | 0 |
| (a,p), (b,p) | 1 | 0 | 1 |
| (a,b), (b,a) | 1 | 1 | 2 |

The local observer can read B(p,t) even if only Tₚ is callable. The existing [F18](../active-existence/sources/spec/F18.md) equation gives B(t,Tₚt) = B(p,t). Among active profiles in this plane only p returns zero. The pair therefore identifies p in slot one, even against alternatives in which a different profile occupies that slot. Zero fails the positive-pair test. The fixed turn is common across all six tests. If it were replaced by the varying first slot's turn, this identity test would fail.

Acting on slot two by slot one gives (p,a) → (p,b) → (p,a). Each step has B(p,target) = 1. Also B(a,b) = 1, so the partner really changes. The first profile and the entire local [F22](../active-existence/sources/spec/F22.md) class survive. The empty history and the one-step history differ under [F20](../active-existence/sources/spec/F20.md). A forward [F19](../active-existence/sources/spec/F19.md) crossing sends (p,a) to (b,p), changing this ordered class. The example uses the one-sided turn. The braid compiler in the first table checks a different continuation, and the proof below handles both.

One extra named mark m distinguishes a and b precisely when B(m,p) = 1, since B(m,a) XOR B(m,b) = B(m,p). Either named parent works. With a available, the native braid compilation separates all six cases. If the original parents remain directly addressable, this particular ambiguity is gone.

## Scope of the theorem

Work on the finite binary profile space modulo equal rows of B. An arbitrary symmetric, zero-diagonal binary dictionary is allowed. By [F12](../active-existence/sources/spec/F12.md), the cases and available readings are part of the question. No extra rule is imposed on Obelisk. This theorem considers the following interface, a specialization of the [prior orbit study](../order/README.md) to a stored turn.

* Both slots are reusable. The fixed Tₚ and any fixed named marks H are shared between alternatives. The observer may use arbitrary finite terms in `other`, `turn`, `produce`, and the stored turn. Compare any two terms. Any common function of equal comparison readings agrees, including [F15](../active-existence/sources/spec/F15.md) post-processing.
* The common updates are simultaneous pairs of these terms. This includes crossings and either one-sided turn. Choices and permissions based only on the observed answers agree in both alternatives. No additional raw coordinates, original names, orientation labels, unequal permissions or history tags are silently included.
* The actual pair is (p,a) with B(p,a) = 1. F22 equality means all of the specified readings agree after every allowed continuation. We also ask that every positive pair (t,y) with this same view has t = p on comparison rows. This stronger requirement is called identification of the first slot. A restricted universe of possible origins could change the bound.

### Why all finite tests reduce to one table

[Self.lean](Self.lean) proves an equivalence. Two ordered inputs give the same view exactly when the mutual bit agrees and each slot has the same comparisons to p and every m in H. Necessity uses the stored-turn identity above. For sufficiency all fixed-fixed readings already agree. Addition preserves the table by bilinearity. A turn and a production take the same branch in both cases because their guard comparisons agree. Induction covers any finite nesting. The theorem `future` proves agreement survives simultaneous replacements, hence every word of the allowed updates. A common adaptive procedure can follow the same branches by induction on its observations. Immediate comparisons are already among the tests.

### How much can remain hidden?

Let S be the span of p and H. Write K = S⊥, the directions silent to all fixed readings. Equal mark readings on two profiles mean their difference lies in K. The following implications are proved on rows in [Limit.lean](Limit.lean).

1. **Identification is equivalent to K ∩ a⊥ = {0}.** If a nonzero w in K is silent to a, (p+w,a) imitates (p,a) perfectly. Conversely, if no such w exists, the single bit B(a,·) is injective on K. Thus K has dimension at most one and B vanishes within K. An alternative looks like (p+w,a+z) with w,z in K. Equality of the mutual bit implies B(w,a) = 0, because B(p,z) and B(w,z) vanish. Hence w = 0.
2. **The only possible ambiguity is one positive pair.** With identification, K is either zero or {0,z} for a unique nonzero row z. In the latter case B(a,z) = 1. The two partners are exactly a and y = a+z, with B(a,y) = 1. The proof uses B(a,·) to count alternatives. It does not grant the observer a named copy of a.
3. **When is the expression's own turn invisible?** [Criterion.lean](Criterion.lean) proves that identification together with indistinguishability of (p,a) and (p,Tₚa) is equivalent to K = {0,p}. In effective dimension r this says S = p⊥, requiring r−2 independent marks beyond p. The dimension count is ordinary finite linear algebra. On the plane none are needed. With no extra marks in higher rank, the partners still look alike, but another first profile can imitate p.

### Why exchange is possible and reset is impossible

[Exchange.lean](Exchange.lean) proves both directions needed to determine the possible effects.

* If K = {0,z}, then z is silent to K by self-silence. Thus z belongs to S on comparison rows. The proof uses finite elimination to realize its row by a common sum of the first slot and fixed marks alone. This construction never names either hidden partner. Turning by that sum exchanges a and y. The proof gives existence of a term for the specified interface, without a scheduler or a procedure for learning the dictionary.
* Let a common update send the two partner alternatives to w and w′. If it stays in this state on one input, the continuation theorem gives the same state on the other. Both outputs are therefore in {a,y} on rows. Comparing the original partner to its updated value is itself an available reading. It must give B(a,w) = B(y,w′). The possible result pairs are exactly (a,y) and (y,a). Resetting both to a or both to y gives contradictory bits.

Consequently **if a change within this state is required**, the new partner row is forced. The update expression, occurrence, time, and absolute choice between the two labels do not follow. A program can express “the other one” while having no local test for “which one is a”. If raw names, other external readings or the ability to record hidden history are included, the interface must be analyzed afresh.

## Verification

* [Native run](evidence/OwnIdentity.json) and [commands](evidence/commands.log) cover 15 judgments. Each of 15 separate prove/refute reversals failed only at the reversed index.
* Lean 4.36.0 checked [32 proof reports and 23 generated certificate reports](evidence/verification.log). [LinksSelf.lean](LinksSelf.lean) connects the model, actions and readings to the general proofs, including the change upon naming either parent. The raw [certify command](evidence/OwnIdentity.certify.log) exited 2 because StandardComplexity was unavailable. The [checked source](evidence/OwnIdentity.lean) removes exactly its unused import from the [raw output](evidence/OwnIdentity.raw.lean). The earlier replay uses the collection's obelisk-core stand-in. This checks the stated dictionary and proofs, without certifying the missing dependency or compiler. No added axiom or proof placeholder. [Hashes](evidence/results.json).
* [Independent audit](audit.py) and [results](evidence/audit.json) enumerate all positive origins and spans S containing p on one and two independent planes. Of 1,932 contexts, 1,320 fail identification, 126 determine both slots, and 486 have exactly two partners. In the last group the audit closes all paired term evaluations under the operations and checks 122,976 simultaneous output pairs. The only preserving effects are fixation and exchange. This is a finite check, separate from the general Lean proofs.

### Replay

This is a local supplement to the [shared-boundary archive](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a633699f71fa0ee615bd8b0d62ae6daad56552aa) based on 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The ZIP includes the prior order package unchanged. Follow the [prior build instructions](../order/README.md#replay) through its verifier. Keep Lean 4.36.0 on PATH. The new verifier checks earlier proof source bytes against the builds and requires a fresh output directory. From identity/ use these commands, substituting your own paths as needed.

```sh
sha256sum -c MANIFEST.sha256
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/identity/release" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/order/release" "$base/turn/verified" "$base/orientation/verified"
python -B audit.py | diff - evidence/audit.json
```
