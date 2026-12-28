# Does composition force both bits?

[Explore all 16 questions](Retention.html) · [Lean](Retention.lean) · [Kernel replay](retention.log) · [Finite checks](retention-finite.log)

## Countermodel

Grant even the completed binary algebra with a nondegenerate alternating pairing B. Let the carrier be V itself. Composition is addition. Every comparison is B, and every turn is Tq(x)=x+B(x,q)q. A compound has no further fields. Composition is associative, commutative, cancellative and reversible in either input. Every comparison and turn is well defined. This supplies a counterexample to compulsory extra state even under these additional laws.

For the audit only, take expressions in nonzero labels with pairs of equal labels cancelled. Their proposed summaries are charge s, internal comparison parity m, and P equal to length parity plus m. The expression language and both extra coordinates are bookkeeping for rival explanations. They are absent from the countermodel. Partitioning the internal pairs by which inputs contain them gives the candidate rule

    (s,m,P) ⋆ (t,n,Q) = (s+t, m+n+B(s,t), P+Q+B(s,t)).

Forgetting both bits commutes with this composition. Starting from equal charges, any common addition gives equal charges, any comparison gives equal responses and a common turn gives equal charges again. Induction preserves this through nested expressions and branching on those responses. Allowing the internal structure of an input to become an operand separately would change the interface. A separate argument is needed to justify such access.

## Three tests

In dimension at least four the following records occur. Codes use paired adjacent binary coordinates. Every label contributes (x,0,1).

| Name | Example | Charge | m | P | Length parity |
|---|---|---:|---:|---:|---:|
| E | empty | 0 | 0 | 0 | 0 |
| H | 1,2,3 | 0 | 1 | 0 | 1 |
| C | 1,4,5 | 0 | 0 | 1 | 1 |
| D | H and C with the two 1s cancelled | 0 | 1 | 1 | 0 |

Assume a deterministic record r of the candidate summary recovers charge. Require that equal records remain equal under any common composition. These are hypotheses for the conditional theorem. In particular r has no finer dependence on the expression than the candidate summary. Then r is injective exactly when E,H,C have three pairwise distinct records. The conclusion concerns the whole summary space.

For any equal-charge pair x,y, composing both with y gives their hidden difference and zero. Adding y back reverses the move. Thus all identifications are controlled by which of the three nonzero differences H,C,D collapse to zero. The third test H versus C excludes D. Keeping only charge and length parity passes both tests against empty but fails the third. A test on three chosen representatives would not suffice for arbitrary richer records unless the summary factorization is established.

The invisible differences form a subgroup of the four-element binary group. Its only possibilities are the whole group, one of its three order-two subgroups, or zero. The five corresponding equivalences retain charge alone, charge with one of m, P or their XOR, or charge with both. All five are compatible with the merge rule. Thus even this enriched composition does not select a unique memory cost.

## Can one question suffice?

For a Boolean question o on the zero-charge sector, allow alternative common additions t in that sector. The answer table at u is the function t ↦ o(u+t). Two rows coincide exactly when their difference is a translation preserving o everywhere. Lean checks witnessCriterion. Of the 16 Boolean questions, two constants distinguish one class and six balanced ones distinguish two. A balanced question has a two-element yes set, preserved by translation by their difference. The eight remaining questions have one exceptional value. Each distinguishes all four states across the alternatives, since a nonzero translation has only two-element orbits and cannot preserve an odd-sized set. One question means one reusable test across different arguments. A single returned bit cannot encode four states.

Any yes/no predicate of the charge alone is constant on this sector. Even permitting all possible external charge comparisons leaves the four records equal. An exceptional response would be an additional interaction sensitive to the decomposition. Supplying the answer to “is this the empty hidden state?” would already grant such access.

## Verification

Run bash verify-retention.sh with the environment in README.md. The 12 new theorem statements include the charge projection, composition and cancellation laws, the three tests, the length counterexample, triangle values, future comparison equality and the translation criterion. The subgroup classification and the induction over compound operations are written arguments. The existing replay excludes compiler-generated unsafe helpers and checks the theorem declarations.

Run python3 retention.py with the sibling Obelisk Core. Python enumerates all 32,768 supports on 15 nonzero labels and all 64³ associativity cases of the proposed summary. It interns record signatures and submits 21 finite recovery problems. Five use all 64 summaries and sixteen use the zero-charge sector. Core tests recovery from those signatures. No physical experiment is claimed.
